{inputs, ...}: {
    programs.umbriel = {
        enable = true;

        settings = {
            general.autostart = [ "noctalia" ];
            general.mod_key = "Super";
            layout.gap = 0;
            input.keyboard.layout = "us";

            keybinds = {
                "Mod+Q" = "window-close";
                "Mod+L" = "spawn noctalia msg panel-toggle launcher";
                "Mod+F" = "window-set-primary-extent 1.0";
                "Mod+Left" = "window-focus-left";
                "Mod+Right" = "window-focus-right";
                "Mod+Prior" = "workspace-previous";
                "Mod+Next" = "workspace-next";
                "Print" = "spawn noctalia msg screenshot-region --no-save-to-file --copy-to-clipboard --freeze-screen --show-cursor --quality 100";
                "XF86AudioRaiseVolume" = "spawn wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%+";
                "XF86AudioLowerVolume" = "spawn wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%-";
            };
        };
    };
}
