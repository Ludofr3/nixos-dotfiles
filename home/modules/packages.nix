{ pkgs, pkgs-unstable, ... }:
{
  home.packages =
    with pkgs;
    [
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
      pavucontrol
      webcord
      hyprpanel
      hyprpicker
      vscode.fhs
      cava
      playerctl
      pamixer
      networkmanagerapplet
      swaynotificationcenter
      rofi
      nautilus
      btop
      nvtopPackages.full
      networkmanager
      libnotify
      power-profiles-daemon
    ]
    ++ [
      pkgs-unstable.brave
    ];
}
