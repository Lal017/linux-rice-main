#!/bin/sh
out=$(protonvpn status 2>/dev/null)

if ! echo "$out" | grep -q 'Status: Connected'; then
    echo '{"text":""}'
    exit 0
fi

server=$(echo "$out" | sed -n 's/^Server: //p')
load=$(echo "$out" | sed -n 's/^Load: //p')
proto=$(echo "$out" | sed -n 's/^Protocol: //p')

printf '{"text":"󰌆","tooltip":"%s\\nLoad: %s\\nProtocol: %s"}\n' "$server" "$load" "$proto"