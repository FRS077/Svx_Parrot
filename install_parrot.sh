#!/bin/sh
# A lancer en root depuis ce dossier : sh install_parrot.sh
set -e
D=$(dirname "$0")
cp "$D/svxlink_parrot.conf" /etc/svxlink/svxlink_parrot.conf
M=/etc/svxlink/svxlink.d/ModuleParrot.conf
if [ -f "$M" ]; then
  cp -n "$M" "$M.bak_avant_parrot"
  sed -i '/^TIMEOUT=/d' "$M"                       # pas de timeout : module toujours actif
  sed -i 's/^#\?MUTE_LOGIC_LINKING=.*/MUTE_LOGIC_LINKING=0/' "$M"
  grep -q '^MUTE_LOGIC_LINKING' "$M" || echo 'MUTE_LOGIC_LINKING=0' >> "$M"
  grep -q '^REPEAT_DELAY' "$M" || echo 'REPEAT_DELAY=2000' >> "$M"
else
  printf '[ModuleParrot]\nNAME=Parrot\nID=1\nFIFO_LEN=60\nREPEAT_DELAY=2000\nMUTE_LOGIC_LINKING=0\n' > "$M"
fi
cp "$D/svxlink-parrot.service" /etc/systemd/system/svxlink-parrot.service
cp "$D/svxlink-parrot.logrotate" /etc/logrotate.d/svxlink-parrot
touch /var/log/svxlink_parrot.log; chown svxlink:svxlink /var/log/svxlink_parrot.log 2>/dev/null || true
systemctl daemon-reload
echo "Installe. Test manuel : cd / ; svxlink --config=/etc/svxlink/svxlink_parrot.conf"
echo "Puis : systemctl enable --now svxlink-parrot"
