#!/bin/bash
set -e
U=${1:-$NEXUS_URL}
[ -n "$U" ] || { echo "usage: $0 URL"; exit 1; }
U=${U%/}/
H=${U#*://}
H=${H%%/*}
F=/etc/apt/sources.list.d/ubuntu.sources
C=/etc/apt/apt.conf.d/99proxy-noverify
cp -n $F $F.bak
sed -Ei "s#^URIs:.*#URIs: $U#" $F
printf 'Acquire::https::%s::Verify-Peer "false";\n' $H > $C
printf 'Acquire::https::%s::Verify-Host "false";\n' $H >> $C
grep -E '^URIs' $F
apt-get update 2>&1 | tail -5
