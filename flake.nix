{
  description = "A simple NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";   
    hyprpanel.url = "github:Jas-SinghFSU/HyprPanel/3332d309e4bdac156d383f26a5e2320dbcf8a7d3"; # Apl 23 2026 Archived
    matugen.url = "github:/InioX/Matugen";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=5e54c3c"; # unstable branch. Use github:gmodena/nix-flatpak/?ref=<tag> to pin releases.
    nixos-generators.url = "github:nix-community/nixos-generators";
    nixos-generators.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs@{ self, nixpkgs, nix-flatpak, nixos-generators, ... }: let
    system = "x86_64-linux";
  in {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = {
	      inherit inputs;
      	pkgs-unstable = import inputs.nixpkgs-unstable {
	        inherit system;
	        config.allowUnfree = true;
        };
      };
      modules = [
        {
	        nixpkgs.config.allowUnfree = true;
	        nixpkgs.overlays = [
	          inputs.hyprpanel.overlay
	        ];
	      }
        nix-flatpak.nixosModules.nix-flatpak
        
        ./hardware-configuration.nix
	      ./update-config.nix
        ./configuration.nix
        ./development.nix
        ./virtualization.nix
        ./desktop.nix
        ./users.nix
        ./dotfiles.nix
        #./cachix # FIXME: unused file, check cachix 
      ];
    };

#     packages.${system}.iso = nixos-generators.nixosGenerate {
#       inherit system;
#       modules = [
#         inputs.nix-flatpak.nixosModules.nix-flatpak
#         ./configuration.nix
#         ./development.nix
#         ./virtualization.nix
#         ./desktop.nix
#         ./users.nix
#         ./dotfiles.nix
#         # Add any ISO-specific overrides here if needed
#       ];
#       specialArgs = {
#         inherit inputs;
#         pkgs-unstable = import inputs.nixpkgs-unstable {
#           inherit system;
#           config.allowUnfree = true;
#         };
#       };
#       pkgs = import nixpkgs {
#         inherit system;
#         config.allowUnfree = true;
#         overlays = [
#           inputs.hyprpanel.overlay
#  #         inputs.hyprswitch.overlays
#         ];
#       };
#       format = "iso";
#     };
  };
}
