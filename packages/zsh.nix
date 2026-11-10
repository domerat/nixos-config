{inputs, ...}:

{
	programs.zsh = {
		enable = true;
		enableCompletion = true;

  		shellAliases = {
    			ll = "ls -l";
    			edit = "sudo -e";
   	 		update = "sudo nixos-rebuild switch";
  		};

  		autosuggestion.enable = true;
  		syntaxHighlighting.enable = true;
	
  		oh-my-zsh = {
    			enable = true;
    			plugins = [
      				"git"
      				"z"
    			];
   	 		theme = "robbyrussell";
  		};
	};
}
