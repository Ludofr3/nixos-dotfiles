{ ... }:
{
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.powersave = true;

  services.tailscale.enable = true;
  networking.firewall = {
    enable = true;
    logReversePathDrops = true;
  };
  services.tlp.enable = true;
}
