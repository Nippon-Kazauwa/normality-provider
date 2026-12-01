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
apt-get install --reinstall -y libasound2t64
ldconfig

D=~/.local/share/applications
mkdir -p $D
cp /usr/share/applications/freelens.desktop $D/
sed -i '/^Exec=/ s#^Exec=/opt/Freelens/freelens#& --no-sandbox#' \
 $D/freelens.desktop
grep ^Exec $D/freelens.desktop
update-desktop-database $D
