{ config, pkgs, pkgs-unstable, inputs, ... }:
{

  environment.systemPackages = with pkgs; [
    bind
    fastfetch
    kitty # required for the default Hyprland config
    wl-clipboard
    nixfmt
    wofi
    tree
    hyprlock
    jq # necessary for hyprland focus.sh
    direnv
    firefox
    brightnessctl
    pipewire
    wireplumber # check if the two are necessary
    grim # recheck
    slurp # recheck
    waybar # recheck
    hyprpaper
    blueman
    pavucontrol
    webcord
    hyprpanel
    hyprpicker
    pkgs-unstable.brave
    # hyprswitch failed for now
    inputs.matugen.packages.${pkgs.stdenv.hostPlatform.system}.default
    # TODO wireguard
    (where-is-my-sddm-theme.override {
        variants = ["qt5"];
    })
    vscode.fhs # fhs allows for extensions to use internal binaries

    python3
    rpi-imager
    polkit_gnome
    qt6.qtwayland
    libsForQt5.qtwayland
    libxcb-cursor
  ];

  systemd.user.services.swww = {
    description = "Simple Wayland Wallpaper";
    serviceConfig = {
      ExecStart = "${pkgs.swww}/bin/swww-daemon";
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

  fonts.packages = with pkgs; [ inter monaspace nerd-fonts.jetbrains-mono ];
  fonts.enableDefaultPackages = true;
  fonts.fontconfig = {
    defaultFonts = {
      sansSerif = [ "Inter" ];
      serif = [ "Inter" ];
      monospace = [ "Monaspace Neon" ];
    };
  };

  services.upower = {
    enable = true;
    percentageLow = 15;
    percentageCritical = 5;
    percentageAction = 3;
    criticalPowerAction = "Hibernate";
  };

  services.flatpak.enable = true;
  # run with flatpak run (full package name)
  services.flatpak.packages = [
    # TODO - does not detect tlp...
    "com.github.d4nj1.tlpui"
  ];
}
