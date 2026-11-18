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

            wallpapers-gitrepo-1 = {
                url = "github:D3Ext/aesthetic-wallpapers?dir=images";
                flake = false;
            };

		    home-manager = {
			    url = "github:nix-community/home-manager/master";
			    inputs.nixpkgs.follows = "nixpkgs";
		    };

            noctalia = {
                url = "github:noctalia-dev/noctalia";
                inputs.nixpkgs.follows = "nixpkgs";
            };

            luciole = {
                url = "github:noctalia-dev/luciole";
                inputs.nixpkgs.follows = "nixpkgs";
            };

            umbriel = {
                url = "github:noctalia-dev/umbriel";
            };
    };

  	outputs = {self, nixpkgs, home-manager, nix-vscode-extensions, sops-nix, umbriel, luciole, ...}@inputs:
	let
		sharedModules = [
			sops-nix.nixosModules.sops
            umbriel.nixosModules.default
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
		nixosConfigurations.kde = nixpkgs.lib.nixosSystem {
			specialArgs = {
				inherit inputs;
			};
	
			modules = sharedModules ++ [
				./kde/configuration.nix
			];
		};

        nixosConfigurations.noctalia = nixpkgs.lib.nixosSystem {
            specialArgs = {
                inherit inputs;
            };

            modules = sharedModules;
        };
	};
}
