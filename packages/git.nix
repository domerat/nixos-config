{
	programs.git = {
		enable = true;

		settings = {
			user = {
				name = "domerat";
				email = "315075542+domerat@users.noreply.github.com";
			};

			init = {
				defaultBranch = "main";
			};

			pull = {
				rebase = true;
			};

			push = {
				autoSetupRemote = true;
			};

			core = {
				editor = "nvim";
				whitespace = "trailing-space,space-before-tab";
			};
		};
	};
}
