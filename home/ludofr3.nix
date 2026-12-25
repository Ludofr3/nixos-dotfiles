{ config, pkgs, inputs, ... }:

{
  home.username = "ludofr3";
  home.homeDirectory = "/home/ludofr3";

  # Première version de Home Manager utilisée
  home.stateVersion = "26.11";

  xdg.enable = true;

  xdg.configFile = {
    "hypr".source =
      "${inputs.hyprland-dotfiles}/hypr";

    "waybar".source =
      "${inputs.hyprland-dotfiles}/waybar";

    "wofi".source =
      "${inputs.hyprland-dotfiles}/wofi";

    "kitty".source =
      "${inputs.hyprland-dotfiles}/kitty";
  };
}