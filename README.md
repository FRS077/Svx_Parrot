# Svx_Parrot – parrot public pour SvxReflector (TG99)

🇫🇷 Français · [🇬🇧 English below](#english)

Un parrot (écho) public pour [SvxReflector](https://github.com/sm0svx/svxlink) : tout ce qui est dit sur le **TG99** est enregistré puis rejoué pour toutes les stations connectées au reflecteur.

**Auteur :** FRS077 Romuald
**Réseau :** RNFA – Réseau Nord France Analogique · <https://rnfa.fr>
**Licence :** MIT (voir `LICENSE`)

## Principe

Le SvxReflector ne sait pas faire d'écho : il relaie seulement l'audio entre les nœuds d'un même talkgroup. Ce projet ajoute un second SvxLink (service séparé `svxlink-parrot`) qui :

- se connecte au reflecteur avec l'indicatif `PARROT` ;
- reste en permanence sur le TG99 ;
- porte le module Parrot de SvxLink, activé automatiquement au démarrage (équivalent de `1#`, via `COMMAND_PTY`) : aucun DTMF n'est nécessaire.

Votre passerelle et votre reflecteur existants ne sont pas modifiés.

## Contenu

| Fichier | Rôle | Destination |
|---|---|---|
| `svxlink_parrot.conf` | configuration du nœud PARROT | `/etc/svxlink/` |
| `svxlink-parrot.service` | service systemd | `/etc/systemd/system/` |
| `svxlink-parrot.logrotate` | rotation du log (hebdo, 4 archives) | `/etc/logrotate.d/svxlink-parrot` |
| `install_parrot.sh` | installation | – |

Le module utilise le fichier existant `/etc/svxlink/svxlink.d/ModuleParrot.conf` (un seul fichier). L'installation le sauvegarde en `.bak_avant_parrot`, supprime la ligne `TIMEOUT` (sinon le module se désactive) et règle `MUTE_LOGIC_LINKING=0` et `REPEAT_DELAY=2000`.

## Installation

1. Copier le dossier sur le serveur, puis, en root : `sh install_parrot.sh`
2. Test à la main (Ctrl+C pour arrêter) :
   ```
   svxlink --config=/etc/svxlink/svxlink_parrot.conf
   ```
   `PARROT` doit apparaître sur le reflecteur. Parler sur le TG99, relâcher : le parrot rejoue.
3. Si tout est bon : `systemctl enable --now svxlink-parrot`

## À adapter

- `HOSTS` et `AUTH_KEY` dans `svxlink_parrot.conf` (serveur et clé de votre reflecteur) ;
- `DEFAULT_LANG` si la langue `fr_FR` n'existe pas (ex. `en_US`).

## Dépannage et retour arrière

- Logs : `/var/log/svxlink_parrot.log`
- Retour arrière : `systemctl disable --now svxlink-parrot`, puis restaurer `ModuleParrot.conf` depuis le `.bak_avant_parrot` si besoin.

> Validé par l'auteur sur SvxLink 1.9.99.36 (Debian, VPS OVH), reflecteur SvxReflector ReflectorV2.

## Points importants (retour d'expérience)

- **Une seule instance par indicatif.** Si le reflecteur répond `Already connected` / `Access denied`, un autre `PARROT` est encore connecté (un essai lancé à la main resté ouvert, par exemple). Faire `systemctl stop svxlink-parrot`, `pkill -f svxlink_parrot.conf`, vérifier avec `pgrep -a svxlink`, puis relancer le service.
- **Lancer depuis `/`** pour un essai à la main : `cd /` puis `svxlink --config=…`. Si le dossier courant disparaît, le Tcl de SvxLink plante (`error getting working directory name`).
- **Activation du module** : elle se fait automatiquement par le service, via `COMMAND_PTY` et la commande `EVENT ::injectDtmf 1# 100` (équivalent d'un `1#`). Pour la faire à la main : `echo "EVENT ::injectDtmf 1# 100" > "$(readlink -f /dev/shm/parrot_cmd)"` (en root, il faut écrire dans la cible du lien, pas dans le lien).
- **`TIMEOUT`** : ne pas le mettre dans `ModuleParrot.conf` (`TIMEOUT=0` désactive le module au bout de 0 seconde).
- **`MUTE_LOGIC_LINKING=0`** : indispensable, sinon la liaison avec le reflecteur est coupée dès que le module est actif et rien n'est rejoué.
- **`REPEAT_DELAY=2000`** : délai avant le rejeu (2 s ; plus long = rejeu plus tardif).
- **Rythme de l'audio** : avec un émetteur `Dummy`, le parrot renvoie tout d'un coup et seules 1 à 3 secondes sont entendues. Le nœud utilise donc un émetteur `Local` vers `udp:127.0.0.1:5999` (sans carte son) pour cadencer l'audio.

---

<a id="english"></a>
# Svx_Parrot – public parrot for SvxReflector (TG99)

A public parrot (echo) for [SvxReflector](https://github.com/sm0svx/svxlink): everything said on **TG99** is recorded and played back to all stations connected to the reflector.

**Author:** FRS077 Romuald
**Network:** RNFA – Réseau Nord France Analogique · <https://rnfa.fr>
**License:** MIT (see `LICENSE`)

## How it works

SvxReflector cannot do an echo by itself: it only relays audio between nodes on the same talkgroup. This project adds a second SvxLink (separate `svxlink-parrot` service) that:

- connects to the reflector with the callsign `PARROT`;
- stays permanently on TG99;
- runs SvxLink's Parrot module, activated automatically at startup (same as `1#`): no DTMF needed.

Your existing gateway and reflector are not modified.

## Files

| File | Purpose | Destination |
|---|---|---|
| `svxlink_parrot.conf` | PARROT node configuration | `/etc/svxlink/` |
| `svxlink-parrot.service` | systemd service | `/etc/systemd/system/` |
| `svxlink-parrot.logrotate` | log rotation (weekly, 4 archives) | `/etc/logrotate.d/svxlink-parrot` |
| `install_parrot.sh` | installation | – |

The module uses the existing `/etc/svxlink/svxlink.d/ModuleParrot.conf` (a single file). The installer backs it up as `.bak_avant_parrot` removes the `TIMEOUT` line (otherwise the module deactivates) and sets `MUTE_LOGIC_LINKING=0` and `REPEAT_DELAY=2000`.

## Installation

1. Copy the folder to the server, then, as root: `sh install_parrot.sh`
2. Manual test (Ctrl+C to stop):
   ```
   svxlink --config=/etc/svxlink/svxlink_parrot.conf
   ```
   `PARROT` should appear on the reflector. Talk on TG99, release: the parrot plays it back.
3. If everything works: `systemctl enable --now svxlink-parrot`

## To adapt

- `HOSTS` and `AUTH_KEY` in `svxlink_parrot.conf` (your reflector's server and key);
- `DEFAULT_LANG` if the `fr_FR` language does not exist on your system (e.g. `en_US`).

## Troubleshooting and rollback

- Logs: `/var/log/svxlink_parrot.log`
- Rollback: `systemctl disable --now svxlink-parrot`, then restore `ModuleParrot.conf` from `.bak_avant_parrot` if needed.

## Important notes (lessons learned)

- **One instance per callsign.** If the reflector answers `Already connected` / `Access denied`, another `PARROT` is still connected (e.g. a manual test left open). Run `systemctl stop svxlink-parrot`, `pkill -f svxlink_parrot.conf`, check with `pgrep -a svxlink`, then restart the service.
- **Start from `/`** for a manual test: `cd /` then `svxlink --config=…`. If the current directory disappears, SvxLink's Tcl fails (`error getting working directory name`).
- **Module activation** is done automatically by the service, through `COMMAND_PTY` and the `EVENT ::injectDtmf 1# 100` command (same as typing `1#`). By hand: `echo "EVENT ::injectDtmf 1# 100" > "$(readlink -f /dev/shm/parrot_cmd)"` (as root, write to the link's target, not to the link).
- **`TIMEOUT`**: do not set it in `ModuleParrot.conf` (`TIMEOUT=0` deactivates the module after 0 seconds).
- **`MUTE_LOGIC_LINKING=0`** is required, otherwise the link to the reflector is muted as soon as the module is active and nothing is played back.
- **`REPEAT_DELAY=2000`** : delay before playback (2 s; longer = later playback).
- **Audio pacing**: with a `Dummy` transmitter the parrot sends everything at once and only 1–3 seconds are heard. The node therefore uses a `Local` transmitter to `udp:127.0.0.1:5999` (no sound card) to pace the audio.

> Validated by the author on SvxLink 1.9.99.36 (Debian, OVH VPS), SvxReflector ReflectorV2.
