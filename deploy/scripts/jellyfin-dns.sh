#!/bin/sh
set -eu

name=jellyfin.dominikmatic.com
hetzner_ip=78.18.42.56
dddns_ns=3.73.187.39
dddns_api=https://ns1.dominikmatic.com:53535

pi_ip=$(kubectl get configmap jellyfin-path -o jsonpath='{.data.pi_ip}' 2>/dev/null || true)

if [ -n "$pi_ip" ] && curl -fsS -o /dev/null --max-time 5 \
    --resolve "$name:443:$pi_ip" "https://$name/health"; then
  target=$pi_ip
else
  target=$hetzner_ip
fi

current=$(nslookup -type=A "$name" "$dddns_ns" 2>/dev/null \
  | awk '/^Address/ && $2 !~ /#|:53$/ {print $2}' | tail -n1)

if [ "$current" = "$target" ]; then
  echo "probe pi_ip=${pi_ip:-none}: $name -> $target, unchanged"
  exit 0
fi

curl -fsS --max-time 10 -X POST "$dddns_api" \
  -H "Authorization: Bearer $(cat /run/secrets/dddns/token)" \
  -H "Content-Type: application/json" \
  -d "{\"name\":\"$name\",\"type\":\"A\",\"value\":\"$target\"}"
echo "probe pi_ip=${pi_ip:-none}: $name ${current:-none} -> $target"
