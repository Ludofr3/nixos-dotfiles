{ config, pkgs, ... }:
{
  imports = [
    ./modules/system/boot.nix
    ./modules/system/networking.nix
    ./modules/system/security.nix
    ./modules/system/audio.nix
    ./modules/desktop/hyprland.nix
    ./modules/desktop/display-manager.nix
    ./modules/desktop/bluetooth.nix
    ./modules/desktop/fonts.nix
    ./modules/development.nix
    ./modules/virtualization.nix
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  time.timeZone = "Europe/Paris";

  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocales = [
    "en_US.UTF-8/UTF-8"
    "fr_FR.UTF-8/UTF-8"
  ];

  i18n.extraLocaleSettings = {
    LC_ALL = "en_US.UTF-8";
    LC_CTYPE = "en_US.UTF8";
    LC_ADDRESS = "es_VE.UTF-8";
    LC_IDENTIFICATION = "es_VE.UTF-8";
    LC_MEASUREMENT = "es_VE.UTF-8";
    LC_MESSAGES = "en_US.UTF-8";
    LC_MONETARY = "es_VE.UTF-8";
    LC_NAME = "es_VE.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "es_VE.UTF-8";
    LC_TELEPHONE = "es_VE.UTF-8";
    LC_TIME = "es_VE.UTF-8";
    LC_COLLATE = "es_VE.UTF-8";
  };

  services.xserver.xkb = {
    layout = "fr";
    variant = "azerty";
  };

  console.keyMap = "fr";

  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;
  programs.zsh.ohMyZsh = {
    enable = true;
    theme = "robbyrussell";
    plugins = [ "direnv" ];
  };

  programs.git.enable = true;

  environment.interactiveShellInit = ''
    alias update='curl -sSL https://raw.githubusercontent.com/Ludofr3/nixos-dotfiles/main/install.sh | nix-shell -p git --run "sh -s -- laptop"'
  '';

  system.stateVersion = "24.11";
}
