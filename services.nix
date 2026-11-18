{ pkgs, config, ... }:

{
	services.syncthing = {
  		enable = true;
 		openDefaultPorts = true;
	};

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

    services.upower = {
        enable = true;
    };

    services.tuned = {
        enable = true;
    };

	services.i2pd = {
    		enable = true; 

    		settings = {
      			httpproxy = {
        		enabled = true;      # Note: 'enabled', not 'enable'
        		address = "127.0.0.1";
        		port = 4444;
      		};

		socksproxy = {
        		enabled = true;      # Note: 'enabled', not 'enable'
        		address = "127.0.0.1";
        		port = 4447;
      		};

      		http = {
        		auth = false;
        		address = "127.0.0.1";
        		port = 7070;
        		user = "i2pd"; 
        		pass = "i2pd";
      		};
    	};
    };
}

