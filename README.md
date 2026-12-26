# NixOS dotfiles

Configuration NixOS modulaires pour la machine `nixos`.

## Structure

- `flake.nix` : entrée principale du flake et Home Manager.
- `configuration.nix` : configuration système commune et imports des modules.
- `hardware-configuration.nix` : matériel généré par NixOS.
- `users.nix` : comptes locaux.
- `modules/system/` : boot, réseau, sécurité et audio.
- `modules/desktop/` : Hyprland, gestionnaire d'affichage, Bluetooth et polices.
- `modules/development.nix` : outils de développement.
- `modules/virtualization.nix` : libvirt et QEMU.
- `home/ludofr3.nix` : profil Home Manager.
- `home/modules/` : paquets, Wayle, services et applications utilisateur.

## Appliquer la configuration

```bash
sudo nixos-rebuild switch --flake .#nixos
```
