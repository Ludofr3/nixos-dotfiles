{ ... }:
{
  imports = [
    ./modules/packages.nix
    #./modules/wayle.nix
    ./modules/services.nix
    ./modules/applications.nix
  ];

  home.username = "ludofr3";
  home.homeDirectory = "/home/ludofr3";
  home.stateVersion = "26.11";
}
