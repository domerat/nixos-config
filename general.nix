{ config, pkgs, ... }:

{
  	nix.settings.experimental-features = [ "nix-command" "flakes" ];

    #i18n.defaultLocale = "ja_JP.UTF-8";

    #i18n.extraLocaleSettings = {
    #    LC_ADDRESS = "ja_JP.UTF-8";
    #    LC_IDENTIFICATION = "ja_JP.UTF-8";
    #    LC_MEASUREMENT = "ja_JP.UTF-8";
    #    LC_MONETARY = "ja_JP.UTF-8";
    #    LC_NAME = "ja_JP.UTF-8";
    #    LC_NUMERIC = "ja_JP.UTF-8";
    #    LC_PAPER = "ja_JP.UTF-8";
    #    LC_TELEPHONE = "ja_JP.UTF-8";
    #    LC_TIME = "ja_JP.UTF-8";
    #};

    i18n.inputMethod = {
        enable = true;
        type = "fcitx5";
        fcitx5 = {
            addons = with pkgs; [
                fcitx5-mozc # Japanese input method
            ];
        
            waylandFrontend = true; # Enable if you are using Wayland
        };
    };

	nixpkgs.config.allowUnfree = true;
  	hardware.enableAllFirmware = true;
	system.stateVersion = "26.05";
}
