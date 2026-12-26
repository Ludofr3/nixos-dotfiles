{ pkgs, inputs, ... }:

let
  # Patch a build-time copy so the pinned upstream dotfiles remain untouched.
  hyprConfig = pkgs.runCommand "hyprland-config-with-wayle" { } ''
    cp -r ${inputs.hyprland-dotfiles}/hypr "$out"
    chmod -R u+w "$out"

    substituteInPlace "$out/hyprland.lua" \
      --replace-fail '    hl.exec_cmd("waybar")' ""

    substituteInPlace "$out/keybinds.lua" \
      --replace-fail '-- HyprPanel' '-- Toggle Wayle through its Home Manager user service' \
      --replace-fail \
        'hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("hyprpanel toggleWindow bar-0"))' \
        'hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("systemctl --user is-active --quiet wayle && systemctl --user stop wayle || systemctl --user start wayle"))' \
      --replace-fail \
        'hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("~/.config/hypr/scripts/toogleWaybar.sh"))' \
        "" \
      --replace-fail '-- Toggle waybar' ""
  '';
in
{
  services.wayle = {
    enable = true;
    settings = {
      bar = {
        location = "top";
        background-opacity = 0;
        inset-edge = 0.2;
        inset-ends = 0.2;
        rounding = "sm";

        layout = [
          {
            monitor = "*";
            left = [
              "dashboard"
              "clock"
              "systray"
              "notifications"
            ];
            center = [ "media" ];
            right = [
              "custom-hyprpicker"
              "volume"
              "brightness"
              "battery"
              "network"
              "netstat"
              "cpu"
              "ram"
              "storage"
              "cava"
            ];
          }
        ];
      };

      modules = {
        clock.format = "%a %d | %H:%M:%S";
        media.format = "{{ status_icon }} {{ title }} - {{ artist }}";
        volume.scroll-up = "wayle audio output-volume +5";
        volume.scroll-down = "wayle audio output-volume -5";
        netstat.poll-interval-ms = 1000;
        netstat.format = "↑ {{ up_auto }} ↓ {{ down_auto }}";
        cpu.poll-interval-ms = 1000;
        ram.poll-interval-ms = 10000;
        ram.format = "{{ used_gib }} GiB";
        storage.mount-point = "/";
        storage.format = "{{ percent }}%";
        cava.bars = 16;
        cava.framerate = 30;
        cava.input = "pipe-wire";
        cava.source = "auto";
        custom = [
          {
            id = "hyprpicker";
            command = "printf ''";
            format = "{{ output }}";
            left-click = "hyprpicker | wl-copy";
            tooltip-format = "Hyprpicker";
          }
        ];
      };

      styling = {
        theme-provider = "matugen";
        matugen-scheme = "tonal-spot";
        matugen-light = false;
        rounding = "sm";
      };

      osd.enabled = true;
    };
  };

  xdg.configFile."hypr".source = hyprConfig;
}
