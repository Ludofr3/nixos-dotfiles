{ pkgs, ... }:

let
  repoUrl = "https://github.com/Ludofr3/nixos-dotfiles.git";

  updateScript = pkgs.writeShellScriptBin "update-nixos-config" ''
    set -euo pipefail

    if [ "$#" -ne 1 ]; then
      echo "Usage: update-nixos-config <path-to-nixos-dotfiles-repo>" >&2
      exit 2
    fi

    repo_path="$(${pkgs.coreutils}/bin/realpath -- "$1")"
    if [ ! -d "$repo_path" ]; then
      echo "Error: repository directory does not exist: $repo_path" >&2
      exit 1
    fi

    git_bin="${pkgs.git}/bin/git"
    repo_root="$("$git_bin" -C "$repo_path" rev-parse --show-toplevel 2>/dev/null)" || {
      echo "Error: $repo_path is not a Git repository." >&2
      exit 1
    }
    repo_root="$(${pkgs.coreutils}/bin/realpath -- "$repo_root")"
    if [ "$repo_root" != "$repo_path" ]; then
      echo "Error: provide the Git repository root, not a subdirectory: $repo_root" >&2
      exit 1
    fi

    if ! "$git_bin" -C "$repo_path" rev-parse --verify HEAD >/dev/null 2>&1; then
      echo "Error: repository has no initial commit." >&2
      exit 1
    fi

    origin_url="$("$git_bin" -C "$repo_path" remote get-url origin)" || {
      echo "Error: repository has no origin remote." >&2
      exit 1
    }
    case "$origin_url" in
      "${repoUrl}"|"git@github.com:Ludofr3/nixos-dotfiles.git"|"ssh://git@github.com/Ludofr3/nixos-dotfiles.git")
        ;;
      *)
        echo "Error: unexpected origin URL: $origin_url" >&2
        echo "Expected the HTTPS or SSH URL for Ludofr3/nixos-dotfiles." >&2
        exit 1
        ;;
    esac

    if ! "$git_bin" -C "$repo_path" diff --cached --quiet; then
      echo "Error: the Git index already contains staged changes. Commit or unstage them first." >&2
      exit 1
    fi

    "$git_bin" -C "$repo_path" add -u -- .
    if "$git_bin" -C "$repo_path" diff --cached --quiet; then
      echo "No tracked changes to commit."
      exit 0
    fi

    if [ -n "$("$git_bin" -C "$repo_path" ls-files --others --exclude-standard)" ]; then
      echo "Note: untracked files are not included. Add only the files you have reviewed." >&2
    fi

    "$git_bin" -C "$repo_path" diff --cached --check
    echo "Changes to be committed:"
    "$git_bin" -C "$repo_path" diff --cached --stat
    "$git_bin" -C "$repo_path" --no-pager diff --cached --no-ext-diff

    if [ ! -t 0 ]; then
      echo "Error: an interactive terminal is required to confirm the commit and push." >&2
      exit 1
    fi
    read -r -p "Commit these changes and push to origin? [y/N] " answer
    case "$answer" in
      y|Y|yes|YES) ;;
      *) echo "Canceled; no commit or push was made."; exit 0 ;;
    esac

    "$git_bin" var GIT_AUTHOR_IDENT >/dev/null
    commit_message="Update NixOS configuration - $(${pkgs.coreutils}/bin/date "+%Y-%m-%d %H:%M:%S")"
    "$git_bin" -C "$repo_path" commit -m "$commit_message"
    "$git_bin" -C "$repo_path" push -u origin HEAD
    echo "Configuration update pushed successfully."
  '';

in
{
  environment.systemPackages = [ updateScript ];
}
