{config, ...}:
{
  	networking.hostName = "thereactivemouse-laptop";
  	networking.wireless.enable = true;
  	networking.networkmanager.enable = true;

    hardware.bluetooth = {
        enable = true;
        powerOnBoot = true;
    };

  	time.timeZone = "Asia/Almaty";
}
