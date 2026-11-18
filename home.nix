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
	    imsprog
        uefitool
        vlc
        steam
        winbox
        proton-vpn
        gparted
        btop
        vifm
        pw3270
        handbrake
        tor-browser
        hugo
        dart-sass
        alacritty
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
