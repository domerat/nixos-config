{inputs, pkgs, ...}:
{
    services.displayManager.noctalia-greeter = {
      enable = true;
      settings = {
        cursor.size = 24;
        keyboard.layout = "us";
      };
      cursorTheme = {
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Ice";
      };
    };

    home-manager.users.youruser = {
      imports = [
        ../home.nix
        ({ inputs, pkgs, ... }: {
            programs.noctalia = {
              enable = true;

              settings = { # This may also be a string or path to a .toml file.
                theme = {
                  mode = "dark";
                  source = "builtin";
                  builtin = "Catppuccin";
                };

                wallpaper = {
                  enabled = false;
                  #default.path = "/path/to/wallpapers/wallpaper.png";
                };
              };
            };
        })
      ];
    };
}
