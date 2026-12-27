#!/bin/sh
set -eu

ip=$(curl -fsS -4 --max-time 10 https://ifconfig.me)
kubectl create configmap jellyfin-path --from-literal=pi_ip="$ip" \
  --dry-run=client -o yaml | kubectl apply -f -
echo "pi_ip=$ip"
