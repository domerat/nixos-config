{pkgs, ...}: {
	fonts.packages = with pkgs; [
		noto-fonts
		material-design-icons
		font-awesome
		noto-fonts-cjk-sans
		noto-fonts-color-emoji
		liberation_ttf
		fira-code
		fira-code-symbols
		font-awesome_4
		jetbrains-mono
		nerd-fonts.fira-code
	    noto-fonts-cjk-serif
        ipaexfont
    ];

	fonts.fontconfig = {
		enable = true;
		useEmbeddedBitmaps = true;

		defaultFonts = {
			emoji = [ "Noto Color Emoji" ];
			sansSerif = [ "Noto Sans" "DejaVu Sans" ];
			serif = [ "Noto Serif" "DejaVu Serif" ];
			monospace = [ "Fira Code" "DejaVu Sans Mono" ];
		};
	};
}
