{ ... }:
{
  imports = [
    ./modules/packages.nix
    ./modules/services.nix
    ./modules/applications.nix
    ./modules/cursor.nix
    ./modules/hyprland-source.nix
  ];

  home.username = "ludofr3";
  home.homeDirectory = "/home/ludofr3";
  home.stateVersion = "26.11";
}
