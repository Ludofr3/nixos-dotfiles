{ inputs, ... }:
{
  xdg.configFile = {
    "waybar".source = "${inputs.hyprland-dotfiles}/waybar";

    "wofi".source = "${inputs.hyprland-dotfiles}/wofi";

    "kitty".source = "${inputs.hyprland-dotfiles}/kitty";
  };
}
