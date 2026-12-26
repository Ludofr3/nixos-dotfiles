{ config, inputs, lib, pkgs, ... }:

let
  homeDir = config.home.homeDirectory;

  # Version épinglée dans flake.lock
  storeRoot = toString inputs.hyprland-dotfiles;

  # Dépôt Git local
  localRoot = "${homeDir}/hyprland-dotfiles";

  # Emplacement du sélecteur
  stateDir = "${homeDir}/.local/state/hyprland-dotfiles";

  selector = "${stateDir}/current";

  # Génère un lien vers la source sélectionnée
  selected = directory:
    config.lib.file.mkOutOfStoreSymlink
      "${selector}/${directory}";

  switcher = pkgs.writeShellApplication {
    name = "hyprland-config-source";

    runtimeInputs = with pkgs; [
      coreutils
      hyprland
      procps
      libnotify
    ];

    text = ''
      set -euo pipefail

      STORE_ROOT=${lib.escapeShellArg storeRoot}
      LOCAL_ROOT=${lib.escapeShellArg localRoot}
      STATE_DIR=${lib.escapeShellArg stateDir}
      CURRENT="$STATE_DIR/current"

      usage() {
        echo "Usage: hyprland-config-source {local|store|status}"
      }

      mode="''${1:-}"

      case "$mode" in
        local)
          target="$LOCAL_ROOT"
          label="LOCAL"
          ;;

        store)
          target="$STORE_ROOT"
          label="NIX STORE"
          ;;

        status)
          active="$(readlink -f "$CURRENT" 2>/dev/null || true)"

          if [ "$active" = "$STORE_ROOT" ]; then
            echo "Source active : NIX STORE"
          elif [ "$active" = "$LOCAL_ROOT" ]; then
            echo "Source active : LOCAL"
          else
            echo "Source active : $active"
          fi
          exit 0
          ;;

        *)
          usage
          exit 1
          ;;
      esac

      # Vérifier que la source possède une configuration Hyprland.
      if [ ! -d "$target/hypr" ]; then
        echo "Erreur : dossier hypr introuvable dans $target"
        exit 1
      fi

      # Créer le dossier du sélecteur.
      mkdir -p "$STATE_DIR"

      # Remplacement atomique du lien symbolique.
      tmp="$STATE_DIR/.current.$$"
      rm -f "$tmp"

      ln -s "$target" "$tmp"
      mv -Tf "$tmp" "$CURRENT"

      # Recharger Hyprland.
      hyprctl reload

      # Recharger Waybar si elle est en cours d'exécution.
      if pgrep -x waybar >/dev/null 2>&1; then
        pkill -USR2 -x waybar || true
      fi

      # Notification.
      notify-send \
        --app-name="Hyprland" \
        "Configuration changée" \
        "Source active : $label" || true

      echo "Configuration active : $label"
    '';
  };

in
{
  xdg.configFile = {
    "hypr".source = selected "hypr";
    "waybar".source = selected "waybar";

    "hyprland-source-switch.conf".text = ''
      bind = SUPER, F12, exec, hyprland-config-source local
      bind = SUPER_SHIFT, F12, exec, hyprland-config-source store
      bind = SUPER_CTRL, F12, exec, hyprland-config-source status
    '';

    "hyprland-source-switch.lua".text = ''
      hl.bind(
        "SUPER + F12",
        hl.dsp.exec_cmd("hyprland-config-source local")
      )

      hl.bind(
        "SUPER + SHIFT + F12",
        hl.dsp.exec_cmd("hyprland-config-source store")
      )
      
      hl.bind(
        "SUPER + CTRL + F12",
        hl.dsp.exec_cmd("hyprland-config-source status")
      )
    '';
  };

  # Installation de la commande.
  home.packages = [
    switcher
  ];

  # Revenir à la version Nix Store après chaque
  # activation Home Manager.
  home.activation.resetHyprlandSource =
    lib.hm.dag.entryAfter [ "linkGeneration" ] ''
      mkdir -p ${lib.escapeShellArg stateDir}

      ln -sfnT -- \
        ${lib.escapeShellArg storeRoot} \
        ${lib.escapeShellArg selector}
    '';

}

