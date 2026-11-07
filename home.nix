{ inputs, config, pkgs, ... }:

{
	home.packages = with pkgs; [
		fastfetch
		neovim
		bat
		age
        spotify
        blink
        telegram-desktop
        himalaya
        bind
        thunderbird
        direnv
        man-pages
        man-pages-posix
    ];

	imports = [
		./packages/git.nix
		./packages/firefox.nix
	    ./packages/vscode.nix
    ];

	xdg.configFile."nvim".source = inputs.nvim-configuration; 

	home.stateVersion = "26.05";
}
