#!/bin/bash
set -e
A=${1:-Freelens-2.1.0-linux-amd64.deb.tar.gz}
[ -f "$A" ] || { echo "no file: $A"; exit 1; }
D=$(mktemp -d)
tar -xzf "$A" -C $D
P=$(find $D -name '*.deb' | head -1)
[ -n "$P" ] || { echo "deb not found"; exit 1; }
sudo apt-get update -qq
sudo apt-get install -y "$P"
rm -rf $D
dpkg -s freelens | grep -E '^(Status|Version)'
