{ inputs, config, pkgs, ... }:

{
	home.packages = with pkgs; [
		fastfetch
		neovim
		bat
		age
	];

	imports = [
		./packages/git.nix
		./packages/firefox.nix
	];

	xdg.configFile."nvim".source = inputs.nvim-configuration; 

	home.stateVersion = "26.05";
}
