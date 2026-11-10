{config, pkgs, ...}:

{
  	users.users."thereactivemouse" = {
    		isNormalUser = true;
    		description = "Stanislav Ivanov";
   		extraGroups = [ "networkmanager" "wheel" ];
  		hashedPassword = "$y$j9T$3DfPNTPd5spE3Q/.fXvov.$FivJyaHeeCnOH2gcaUvAwQLygw/XoRH4Bu91DGcDfsB";
	};
}
