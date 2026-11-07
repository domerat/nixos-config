{
	description = "domerat's NixOS";

  	inputs = {
    	nixpkgs = {
			url = "github:nixos/nixpkgs/nixos-unstable";
		};

		nvim-configuration = {
			url = "github:domerat/nvim-repo";
			flake = false;
		};

        nix-vscode-extensions = {
            url = "github:nix-community/nix-vscode-extensions";
        };

		home-manager = {
			url = "github:nix-community/home-manager/master";
			inputs.nixpkgs.follows = "nixpkgs";
		};
  	};

  	outputs = {self, nixpkgs, home-manager, nix-vscode-extensions, ...}@inputs:
	let
		sharedModules = [
			./general.nix
			./hardware-configuration.nix
			./fonts.nix
			./networking.nix
			./boot.nix
			./sound.nix
			./users.nix
			./swap.nix
			./system_pkgs.nix
			./services.nix
			home-manager.nixosModules.default 
			{
				home-manager = {
					useGlobalPkgs = true;
					useUserPackages = true;
					extraSpecialArgs = {inherit inputs;};
					users.thereactivemouse = ./home.nix;
				};
			}
		];
	in {
		nixosConfigurations.lomiri = nixpkgs.lib.nixosSystem {
			specialArgs = {
				inherit inputs;
			};

			modules = sharedModules ++ [
				./lomiri/configuration.nix
			];
		};

		nixosConfigurations.kde = nixpkgs.lib.nixosSystem {
			specialArgs = {
				inherit inputs;
			};
	
			modules = sharedModules ++ [
				./kde/configuration.nix
			];
		};
	};
}
