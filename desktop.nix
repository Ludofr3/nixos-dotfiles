{ config, pkgs, pkgs-unstable, inputs, ... }:
{

  environment.systemPackages = with pkgs; [
    # NOTE: Fournit les outils DNS et réseau, notamment dig et nslookup.
    bind
    # NOTE: Affiche rapidement les informations système dans le terminal.
    fastfetch
    # NOTE: Formate les fichiers Nix.
    nixfmt
    # NOTE: Affiche l'arborescence des dossiers dans le terminal.
    tree
    # NOTE: Charge automatiquement les environnements via les fichiers .envrc.
    direnv
    # NOTE: Fournit une interface graphique pour gérer les appareils Bluetooth.
    blueman
    # NOTE: Extrait les couleurs d'un fond d'ecran et genere les palettes Matugen.
    inputs.matugen.packages.${pkgs.stdenv.hostPlatform.system}.default
    # NOTE: Fournit le theme SDDM configuré pour utiliser Qt 5.
    (where-is-my-sddm-theme.override {
        variants = ["qt5"];
    })
    # NOTE: Fournit l'interprete Python et les outils associés.
    python3
    # NOTE: Grave les images systeme sur les cartes SD Raspberry Pi.
    rpi-imager
    # NOTE: Fournit l'agent graphique de polkit pour les demandes d'autorisation.
    polkit_gnome
    # NOTE: Fournit l'intégration Qt 6 avec Wayland.
    qt6.qtwayland
    # NOTE: Fournit l'intégration Qt 5 avec Wayland.
    libsForQt5.qtwayland
    # NOTE: Fournit le correcteur de curseur XCB utilise sur certains environnements.
    libxcb-cursor
  ];

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };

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

  fonts.packages = with pkgs; [
    # NOTE: Police sans-serif Inter pour l'interface.
    inter
    # NOTE: Police Monaspace pour les applications monospace.
    monaspace
    # NOTE: Police JetBrains Mono avec les glyphes Nerd Fonts.
    nerd-fonts.jetbrains-mono
  ];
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
  # NOTE: Installe l'interface TLPUI pour configurer et surveiller l'alimentation. Utiliser: flatpak run com.github.d4nj1.tlpui
  services.flatpak.packages = [
    "com.github.d4nj1.tlpui"
  ];
}
