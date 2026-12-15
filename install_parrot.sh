#!/bin/sh
# A lancer en root depuis ce dossier : sh install_parrot.sh
set -e
D=$(dirname "$0")
cp "$D/svxlink_parrot.conf" /etc/svxlink/svxlink_parrot.conf
M=/etc/svxlink/svxlink.d/ModuleParrot.conf
if [ -f "$M" ]; then
  cp -n "$M" "$M.bak_avant_parrot"
  sed -i 's/^TIMEOUT=.*/TIMEOUT=0/' "$M"
else
  printf '[ModuleParrot]\nNAME=Parrot\nID=1\nTIMEOUT=0\nFIFO_LEN=60\nREPEAT_DELAY=1000\n' > "$M"
fi
cp "$D/svxlink-parrot.service" /etc/systemd/system/svxlink-parrot.service
touch /var/log/svxlink_parrot.log; chown svxlink:svxlink /var/log/svxlink_parrot.log 2>/dev/null || true
cp "$D/svxlink-parrot.logrotate" /etc/logrotate.d/svxlink-parrot
systemctl daemon-reload
echo "Installe. Test manuel : svxlink --config=/etc/svxlink/svxlink_parrot.conf"
echo "Puis : systemctl enable --now svxlink-parrot"
