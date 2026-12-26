{ config, pkgs, pkgs-unstable, inputs, ... }:

{
  # imports = [
  #   ./wayle.nix
  # ];

  home.username = "ludofr3";
  home.homeDirectory = "/home/ludofr3";

  # Première version de Home Manager utilisée
  home.stateVersion = "26.11";

  xdg.enable = true;

  home.packages = with pkgs; [
    # Applications et outils utilisés par la session Hyprland.
    kitty
    wl-clipboard
    wofi
    hyprlock
    jq
    firefox
    brightnessctl
    grim
    slurp
    waybar
    hyprpaper
    pavucontrol
    webcord
    hyprpanel
    hyprpicker
    vscode.fhs

    # Dépendances des scripts Wayland et Hyprland.
    cava
    playerctl
    pamixer
    networkmanagerapplet
    swaynotificationcenter
    rofi
    socat
  ] ++ [
    pkgs-unstable.brave
  ];

  xdg.configFile = {
    "hypr".source =
      "${inputs.hyprland-dotfiles}/hypr";

    "waybar".source =
      "${inputs.hyprland-dotfiles}/waybar";

    "wofi".source =
      "${inputs.hyprland-dotfiles}/wofi";

    "kitty".source =
      "${inputs.hyprland-dotfiles}/kitty";
  };
}