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
      hyprpaper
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
      socat
    ]
    ++ [
      pkgs-unstable.brave
    ];
}
