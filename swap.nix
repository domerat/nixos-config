{config, ...}: 

{
	swapDevices = [{
		device = "/var/lib/swapfile";
		size = 48 * 1024;
	}];

	zramSwap = {
		enable = true;
		priority = 100;
		algorithm = "lz4";
		memoryPercent = 75;
	};
}
