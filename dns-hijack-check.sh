#!/bin/sh
# DNS hijack check — compares your network's DNS answer with Cloudflare DNS-over-HTTPS.
# usage: sh dns-hijack-check.sh <domain>
d="$1"
case "$d" in ''|*[!A-Za-z0-9.-]*) echo "usage: sh dns-hijack-check.sh <domain>"; exit 2 ;; esac

local_ips=$( (getent ahostsv4 "$d" 2>/dev/null || ping -c 1 -W 2 "$d" 2>/dev/null) | grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' | sort -u )
doh_ips=$(curl -s --max-time 8 -H 'accept: application/dns-json' "https://1.1.1.1/dns-query?name=$d&type=A" | grep -oE '"data":"([0-9]{1,3}\.){3}[0-9]{1,3}"' | grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' | sort -u)

echo "domain      : $d"
echo "your DNS    : $(echo "$local_ips" | tr '\n' ' ')"
echo "DoH (1.1.1.1): $(echo "$doh_ips" | tr '\n' ' ')"

if echo "$local_ips" | grep -q '^10\.10\.34\.'; then
  echo "RESULT: filtered - your DNS returns the block-page range 10.10.34.x"; exit 1
fi
[ -z "$local_ips" ] && { echo "RESULT: your DNS gave no answer"; exit 1; }
[ -z "$doh_ips" ] && { echo "RESULT: could not reach DoH, no comparison possible"; exit 3; }
if echo "$local_ips" | grep -qE '^(10\.|127\.|0\.|192\.168\.)'; then
  echo "RESULT: suspicious - your DNS returns a private address for a public domain"; exit 1
fi
echo "RESULT: no obvious hijack (different public IPs are normal behind a CDN)"
