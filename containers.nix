{inputs, config, ...}:
{
  	sops.secrets.pgadmin4_password = {
    		owner = "thereactivemouse";
    		mode = "0400";
  	};

	networking.nat = {
		enable = true;
		internalInterfaces = ["ve-+"];
		externalInterface = "enp4s0";

		enableIPv6 = true;
	};

	containers.postgresql = {
  		autoStart = true;
  		privateNetwork = true;
  		hostAddress = "192.168.100.10";
  		localAddress = "192.168.100.11";
  		hostAddress6 = "fc00::1";
  		localAddress6 = "fc00::2";
    		bindMounts = {
      			"/run/secrets/pgadmin4_password" = {
        			hostPath = config.sops.secrets.pgadmin4_password.path;
        			isReadOnly = true;
      			};
		};
  		config = { config, pkgs, lib, ... }: {
			services.postgresql = {
    				enable = true;
				enableTCPIP = true;
    				ensureDatabases = [ "nekostore" "developer" ];
				port = 5432;
				ensureUsers = [
					{
						name = "developer";
						ensureDBOwnership = true;
					}
				];
    				authentication = pkgs.lib.mkOverride 10 ''
					#type database DBuser origin-address auth-method
				    	local all      all     trust
				    	# ... other auth rules ...

				    	# ipv4
				    	host  all      developer     192.168.0.0/16   trust
				    	# ipv6
				    	host  all      developer     fc00::/64        trust
    				'';
  				initialScript = pkgs.writeText "backend-initScript" ''
    					CREATE ROLE developer WITH LOGIN PASSWORD 'localdeveloper' CREATEDB;
    					CREATE DATABASE developer;
   		 			GRANT ALL PRIVILEGES ON DATABASE developer TO developer;
					GRANT ALL PRIVILEGES ON DATABASE nekostore TO developer;
  				'';
  			};

			services.pgadmin = {
				enable = true;
				package = pkgs.pgadmin4;
				initialEmail = "developer@localhost.com";
				initialPasswordFile = "/run/secrets/pgadmin4_password";
				port = 5050;
				settings = {
    					DEFAULT_SERVER = "0.0.0.0"; # Optional explicit IPv4 bind address
  				};
			};

    			networking = {
      				firewall.allowedTCPPorts = [ 5432 5050 ];

      				# Use systemd-resolved inside the container
     	 			# Workaround for bug https://github.com/NixOS/nixpkgs/issues/162686
      				useHostResolvConf = lib.mkForce false;
    			};
    
    			services.resolved.enable = true;
    			system.stateVersion = "26.05";
  		};
	};
}
