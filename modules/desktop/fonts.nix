{ pkgs, ... }:
{
  fonts.packages = with pkgs; [
    inter
    monaspace
    nerd-fonts.jetbrains-mono
  ];
  fonts.enableDefaultPackages = true;
  fonts.fontconfig.defaultFonts = {
    sansSerif = [ "Inter" ];
    serif = [ "Inter" ];
    monospace = [ "Monaspace Neon" ];
  };
}
