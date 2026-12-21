#!/bin/bash

HOST=${1:-192.168.64.6}

echo "Port check for $HOST - $(date)"
echo "--------------------------------"

for p in 80:HTTP 22:SSH 3306:MySQL; do
    port=${p%:*}
    name=${p#*:}

    if nc -z -w 3 "$HOST" "$port" 2>/dev/null; then
        result="OPEN"
    else
        result="NOT ACCESSIBLE"
    fi

    echo "$name ($port): $result"
done
