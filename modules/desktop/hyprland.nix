{
  pkgs,
  pkgs-unstable,
  inputs,
  ...
}:
{
  programs.hyprland.enable = true;
  services.displayManager.defaultSession = "hyprland";

  environment.systemPackages = with pkgs; [
    bind
    fastfetch
    nixfmt
    tree
    direnv
    blueman
    inputs.matugen.packages.${pkgs.stdenv.hostPlatform.system}.default
    (where-is-my-sddm-theme.override {
      variants = [ "qt5" ];
    })
    python3
    rpi-imager
    polkit_gnome
    qt6.qtwayland
    libsForQt5.qtwayland
    libxcb-cursor
    awww
  ];

  systemd.user.services.awww = {
    description = "Simple Wayland Wallpaper";
    serviceConfig = {
      ExecStart = "${pkgs.awww}/bin/awww-daemon";
      Restart = "always";
      RestartSec = 1;
    };
    wantedBy = [ "default.target" ];
  };

  systemd.user.services.polkit-gnome-authentication-agent-1 = {
    description = "polkit-gnome-authentication-agent-1";
    serviceConfig = {
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "always";
      RestartSec = 1;
    };
    wantedBy = [ "default.target" ];
  };

  services.flatpak.enable = true;
  services.flatpak.packages = [ "com.github.d4nj1.tlpui" ];
}
