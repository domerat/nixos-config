{
	description = "domerat's NixOS";

  	inputs = {
    		nixpkgs = {
			url = "github:nixos/nixpkgs/nixos-unstable";
		};

        	nix-vscode-extensions = {
            		url = "github:nix-community/nix-vscode-extensions";
        	};

    		sops-nix = {
      			url = "github:Mic92/sops-nix";
      			inputs.nixpkgs.follows = "nixpkgs";
    		};

		home-manager = {
			url = "github:nix-community/home-manager/master";
			inputs.nixpkgs.follows = "nixpkgs";
		};
  	};

  	outputs = {self, nixpkgs, home-manager, nix-vscode-extensions, sops-nix, ...}@inputs:
	let
		sharedModules = [
			sops-nix.nixosModules.sops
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
			./containers.nix
			./secrets.nix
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
