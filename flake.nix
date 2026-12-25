{
  description = "A simple NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland-dotfiles = {
      url = "github:Ludofr3/hyprland-dotfiles";
      flake = false;
    };

    hyprpanel.url = "github:Jas-SinghFSU/HyprPanel/3332d309e4bdac156d383f26a5e2320dbcf8a7d3"; # Apl 23 2026 Archived
    matugen.url = "github:InioX/Matugen";
    # FIXME: utiliser une version plus recente de flatpak
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=5e54c3c"; # unstable branch. Use github:gmodena/nix-flatpak/?ref=<tag> to pin releases.
    nixos-generators.url = "github:nix-community/nixos-generators";
    nixos-generators.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs@{ self, nixpkgs, nix-flatpak, nixos-generators, ... }: let
    system = "x86_64-linux";
    pkgs-unstable = import inputs.nixpkgs-unstable {
      inherit system;
      config.allowUnfree = true;
    };
  in {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = {
        inherit inputs pkgs-unstable;
      };
      modules = [
        {
	        nixpkgs.config.allowUnfree = true;
	        nixpkgs.overlays = [
	          inputs.hyprpanel.overlay
	        ];

          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            backupFileExtension = "backup";

            extraSpecialArgs = {
              inherit inputs pkgs-unstable;
            };

            users.ludofr3 = import ./home/ludofr3.nix;
          };
	      }
        nix-flatpak.nixosModules.nix-flatpak
        inputs.home-manager.nixosModules.home-manager

        ./hardware-configuration.nix
	      ./update-config.nix
        ./configuration.nix
        ./development.nix
        ./virtualization.nix
        ./desktop.nix
        ./users.nix
        #./dotfiles.nix
        #./cachix # FIXME: unused file, check cachix 
      ];
    };
  };
}
