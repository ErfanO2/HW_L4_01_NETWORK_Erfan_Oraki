#!/bin/bash
set -e
IF=$(ip route show default | awk '{print $5; exit}')
LAN=$(ip -4 route show dev "$IF" proto kernel scope link | awk '{print $1; exit}')
[ -n "$LAN" ] || { echo "LAN subnet not found"; exit 1; }

ufw --force reset
ufw default deny incoming
ufw default allow outgoing
ufw allow from "$LAN" to any port 22 proto tcp
ufw allow 80/tcp
ufw allow 443/tcp
ufw --force enable
ufw status verbose > firewall_rules.txt
