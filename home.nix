{ inputs, config, pkgs, ... }:

{
	home.packages = with pkgs; [
		fastfetch
		bat
		age
        	spotify
        	blink
        	telegram-desktop
        	bind
        	direnv
        	man-pages
        	man-pages-posix
        	unzip
    		sops
	];

	imports = [
		./packages/git.nix
		./packages/firefox.nix
	    	./packages/vscode.nix
        	./packages/nvim.nix
    		./packages/zsh.nix
	];
	
	home.stateVersion = "26.05";
}
