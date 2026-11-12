{inputs, pkgs, ...}: {
    programs.vscode = {
        enable = true;

        profiles = {
            default = {
                extensions = with inputs.nix-vscode-extensions.extensions.${pkgs.system}.vscode-marketplace; [
			pinage404.nix-extension-pack
                    	llvm-vs-code-extensions.vscode-clangd
                    	rust-lang.rust-analyzer
                    	vscodevim.vim
                    	oven.bun-vscode
                    	dustypomerleau.rust-syntax
                    	vscode-icons-team.vscode-icons
                    	vscjava.vscode-java-pack
                    	vscjava.vscode-spring-initializr
                    	redhat.java
                	mkhl.direnv
			arrterian.nix-env-selector
		];
            };
        };
    };
}
