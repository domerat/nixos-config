{ config, ... }:

{
  sops = {
    defaultSopsFile = ./secrets/secrets.yaml;
    age.keyFile = "/var/lib/sops-nix/key.txt";

    secrets = {
      pgadmin4_password = {
        owner = "thereactivemouse";
        mode = "0400";
      };
    };
  };
}
