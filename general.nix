{ config, pkgs, ... }:

{
  	nix.settings.experimental-features = [ "nix-command" "flakes" ];

	nixpkgs.config.allowUnfree = true;
  	hardware.enableAllFirmware = true;
	system.stateVersion = "26.05";
}
