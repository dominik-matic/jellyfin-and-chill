#!/bin/bash
sudo docker compose -f /home/pi/jellyfin/docker-compose.yml down
sudo docker compose -f /home/pi/jellyfin/docker-compose.yml up -d
