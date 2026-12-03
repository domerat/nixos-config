{ inputs, config, pkgs, ... }:

{
	home.packages = with pkgs; [
		fastfetch
		age
        telegram-desktop
        direnv
        man-pages
        man-pages-posix
        unzip
    	sops
	    imsprog
        vlc
        winbox
        btop
        pw3270
        alacritty
        mpv
        cloudflare-warp
        qbittorrent
        mkp224o
        appimage-run
    ];

    home.file."wallpapers".source = inputs.wallpapers-gitrepo-1;

	imports = [
        inputs.noctalia.homeModules.default
		inputs.umbriel.homeModules.default
        inputs.luciole.homeModules.default
        ./packages/git.nix
		./packages/firefox.nix
	    ./packages/vscode.nix
        ./packages/nvim.nix
    	./packages/zsh.nix
	    ./packages/noctalia.nix
        ./packages/umbriel.nix
        ./packages/luciole.nix
    ];
	
	home.stateVersion = "26.05";
}
