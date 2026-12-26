# NixOS dotfiles

Configuration NixOS modulaire pour la machine `nixos`, avec NixOS comme source
de vérité pour le système et les services, et Home Manager comme gestionnaire
du profil utilisateur.

## Organisation

- `flake.nix` : flake principal, entrées Nix, Home Manager et configuration NixOS.
- `configuration.nix` : configuration système commune.
- `hardware-configuration.nix` : matériel généré par NixOS.
- `users.nix` : comptes locaux.
- `modules/system/` : boot, réseau, sécurité et audio.
- `modules/desktop/` : Hyprland, affichage, Bluetooth et polices.
- `modules/development.nix` : outils de développement.
- `modules/virtualization.nix` : libvirt et QEMU.
- `home/ludofr3.nix` : profil Home Manager.
- `home/modules/packages.nix` : paquets utilisateur.
- `home/modules/services.nix` : services utilisateur gérés par Home Manager.
- `home/modules/applications.nix` : dotfiles statiques déployés avec
  `xdg.configFile`.

## Dotfiles Hyprland

Le dépôt [Ludofr3/hyprland-dotfiles](https://github.com/Ludofr3/hyprland-dotfiles)
reste une entrée Flake non-évaluée (`flake = false`) dans `flake.nix`.
Home Manager déploie ses répertoires `hypr`, `waybar`, `wofi`, `kitty` et
`rofi` depuis le Nix Store.

Les fichiers Waybar sous `$XDG_CONFIG_HOME/waybar` sont immuables. Le script
`~/.config/hypr/scripts/waybar-session.sh` du dépôt Hyprland utilise les liens
modifiables suivants :

- `$XDG_STATE_HOME/waybar/config`
- `$XDG_STATE_HOME/waybar/style.css`

Les scripts de sélection remplacent uniquement ces liens vers les ressources
statiques de Waybar. Home Manager utilise `backupFileExtension = "backup"` pour
préserver les fichiers locaux qui entreraient en conflit lors du déploiement.

## AWWW

AWWW est installé dans l'environnement système. Son daemon est déclaré comme
unique service systemd utilisateur dans `modules/desktop/hyprland.nix`.
Le hook `hyprland.start` du dépôt Hyprland met à jour l'environnement systemd
puis exécute `systemctl --user start awww.service`. Le service utilise
`${pkgs.awww}/bin/awww-daemon` et ne dépend pas de `default.target`.

## Mettre à jour les dotfiles Hyprland

Après une modification publiée sur la branche `main` du dépôt externe :

```bash
nix flake lock --update-input hyprland-dotfiles
nix flake check
```

Ne lance pas une mise à jour globale des autres entrées sauf nécessité.

## Reconstruire

```bash
nix eval .#nixosConfigurations.nixos.config.system.build.toplevel.drvPath
sudo nixos-rebuild build --flake .#nixos
# Le basculement reste une action explicite :
sudo nixos-rebuild switch --flake .#nixos
```
