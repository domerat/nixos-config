{config, pkgs, ...}: 

{
	boot = {
		loader = {
			systemd-boot = {
				enable = true;
			};

			efi = {
				canTouchEfiVariables = true;
			};
		};

		plymouth = {
			enable = true;
			theme = "ibm";
		      	themePackages = with pkgs; [
				# By default we would install all themes
				(adi1090x-plymouth-themes.override {
			  		selected_themes = [ "ibm" ];
				})
		      	];
	    	};

	    	consoleLogLevel = 3;
	    	kernelParams = [
	      		"quiet"
	      		"rd.udev.log_level=3"
	      		"rd.systemd.show_status=auto"
			"snd_intel_dspcfg.dsp_driver=3"
	    	];

	    	loader.timeout = 3;
	};
}
