{ pkgs, config, ... }:

{
    services.cloudflare-warp.enable = true;
    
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

    services.tor = {
      enable = true; 

      # Disable GeoIP to prevent the Tor client from estimating the locations of Tor nodes it connects to
      enableGeoIP = false;

      # Enable Torsocks for transparent proxying of applications through Tor
      torsocks.enable = true;

      # Enable the Tor client
      client = {
        enable = true;
      };

      # Enable and configure the Tor relay
      relay = {
        enable = false;
      };

      # Configure Tor settings
      settings = {
        # Performance and security settings
        CookieAuthentication = true;  
        AvoidDiskWrites = 1; 
        HardwareAccel = 1;  
        SafeLogging = 1; 
        NumCPUs = 3;   
      };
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

