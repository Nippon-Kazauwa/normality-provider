#!/bin/bash
set -e
R=freelensapp/freelens
A=https://api.github.com/repos/$R/releases/latest
U=$(curl -fsSL $A \
 | grep -oE '"browser_download_url": *"[^"]+"' \
 | grep -iE 'amd64.*\.deb"|\.deb".*amd64' \
 | head -1 | cut -d'"' -f4)
[ -n "$U" ] || { echo "deb not found"; exit 1; }
echo $U
curl -fL -o /tmp/fl.deb $U
sudo apt install -y /tmp/fl.deb
rm /tmp/fl.deb
