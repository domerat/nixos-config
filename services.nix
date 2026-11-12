{ pkgs, config, ... }:

{
	services.syncthing = {
  		enable = true;
 		openDefaultPorts = true; # Open ports in the firewall for Syncthing. (NOTE: this will not open syncthing gui port)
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

