{
	programs.firefox = {
		enable = true;

		profiles.default = {
			id = 0;
			name = "Default";
		};

		policies = {
			ExtensionSettings = {
				"uBlock0@raymondhill.net" = {
					installation_mode = "force_installed";
					install_url = "https://addons.mozilla.org/firefox/downloads/file/4981431/ublock_origin-1.74.0.xpi";
				};

				"{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
					installation_mode = "force_installed";
					install_url = "https://addons.mozilla.org/firefox/downloads/file/4970633/bitwarden_password_manager-2026.8.0.xpi";
				};
			};
		};
	};
}
