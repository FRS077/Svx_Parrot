# Svx_Parrot – parrot public pour SvxReflector (TG99)

🇫🇷 Français · [🇬🇧 English below](#english)

Un parrot (écho) public pour [SvxReflector](https://github.com/sm0svx/svxlink) : tout ce qui est dit sur le **TG99** est enregistré puis rejoué pour toutes les stations connectées au reflecteur.

**Auteur :** FRS077 Romuald
**Réseau :** RNFA – Réseau Numérique Francophone Amateur · <https://rnfa.fr>
**Licence :** MIT (voir `LICENSE`)

## Principe

Le SvxReflector ne sait pas faire d'écho : il relaie seulement l'audio entre les nœuds d'un même talkgroup. Ce projet ajoute un second SvxLink (service séparé `svxlink-parrot`) qui :

- se connecte au reflecteur avec l'indicatif `PARROT` ;
- reste en permanence sur le TG99 ;
- porte le module Parrot de SvxLink, activé automatiquement au démarrage (équivalent de `1#`) : aucun DTMF n'est nécessaire.

Votre passerelle et votre reflecteur existants ne sont pas modifiés.

## Contenu

| Fichier | Rôle | Destination |
|---|---|---|
| `svxlink_parrot.conf` | configuration du nœud PARROT | `/etc/svxlink/` |
| `svxlink-parrot.service` | service systemd | `/etc/systemd/system/` |
| `svxlink-parrot.logrotate` | rotation du log (hebdo, 4 archives) | `/etc/logrotate.d/svxlink-parrot` |
| `install_parrot.sh` | installation | – |

Le module utilise le fichier existant `/etc/svxlink/svxlink.d/ModuleParrot.conf` (un seul fichier). L'installation le sauvegarde en `.bak_avant_parrot` et met `TIMEOUT=0` (sinon le module se désactive après inactivité).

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

> Testé uniquement par l'auteur sur sa propre installation. Compatible avec les versions récentes de SvxLink (ReflectorV2).

---

<a id="english"></a>
# Svx_Parrot – public parrot for SvxReflector (TG99)

A public parrot (echo) for [SvxReflector](https://github.com/sm0svx/svxlink): everything said on **TG99** is recorded and played back to all stations connected to the reflector.

**Author:** FRS077 Romuald
**Network:** RNFA – Réseau Numérique Francophone Amateur · <https://rnfa.fr>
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

The module uses the existing `/etc/svxlink/svxlink.d/ModuleParrot.conf` (a single file). The installer backs it up as `.bak_avant_parrot` and sets `TIMEOUT=0` (otherwise the module deactivates after inactivity).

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

> Tested only by the author on his own setup. Works with recent SvxLink versions (ReflectorV2).
