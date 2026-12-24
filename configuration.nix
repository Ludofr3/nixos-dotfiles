{ config, pkgs, inputs, ... }:
{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  boot.loader.systemd-boot.configurationLimit = 5;  

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernel.sysctl."net.ipv4.ip_unprivileged_port_start" = 80;

  nixpkgs.config.allowUnfree = true;   

  networking.hostName = "nixos"; # Define your hostname.

  time.timeZone = "Europe/Paris";
  

  nixpkgs.config.permittedInsecurePackages = [
    "electron-39.8.10"
  ];
  

  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.powersave = true;

  programs.hyprland.enable = true;

  services.displayManager.defaultSession = "hyprland";
  services.fail2ban.enable = true; # block repeated ssh login attemps
  services.tlp.enable = true; # power gestion/savings

  services.autoUpdateConfig.enable = false; # auto uplaod nixos config on github after a 'sudo nixos-rebuild switch'
  security.polkit.enable = true;

  services.tailscale.enable = true;
  #services.tailscale.package = pkgs.unstable.tailscale;
  networking.firewall = {
   enable = true;
   # if packets are still dropped, they will show up in dmesg
   logReversePathDrops = true;
 #  trustedInterfaces =  [ config.services.tailscale.interfaceName ];
 #  allowedUDPPorts = [ config.services.tailscale.port ];
  };

  #systemd.services.tailscaled.serviceConfig.Environment = [
  #  "TS_DEBUG_FIREWALL_MODE=nftables"
  #];

  #systemd.network.wait-online.enable = false;
  #boot.initrd.systemd.network.wait-online.enable = false;
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  # Select internationalisation properties.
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

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "fr";
    variant = "azerty";
  };

  # Configure console keymap
  console.keyMap = "fr";

  # enable oh my zsh
  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;
  programs.zsh.ohMyZsh = {
    enable = true;
    theme = "robbyrussell";
    plugins = [ "direnv" ];
  };

  # enable ssh
  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
      AllowUsers = [ "ludofr3" ];
      #PubkeyAuthentication = true;
    };
  };

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    theme = "where_is_my_sddm_theme_qt5";
  };

  programs.git.enable = true;

  environment.interactiveShellInit = ''
    alias update='curl -sSL https://raw.githubusercontent.com/Ludofr3/nixos-dotfiles/main/install.sh | nix-shell -p git --run "sh -s -- laptop"'
  '';

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.11"; # Did you read the comment?
}
