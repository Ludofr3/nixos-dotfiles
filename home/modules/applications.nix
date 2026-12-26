{ inputs, ... }:
{
  xdg.configFile = {
    # "hypr".source = "${inputs.hyprland-dotfiles}/hypr";

    # "waybar".source = "${inputs.hyprland-dotfiles}/waybar";

    "wofi".source = "${inputs.hyprland-dotfiles}/wofi";

    "kitty".source = "${inputs.hyprland-dotfiles}/kitty";

    "rofi".source = "${inputs.hyprland-dotfiles}/rofi";
  };
}
