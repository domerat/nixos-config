{ pkgs, inputs, ...}:
{
    programs.neovim = {
        enable = true;
        defaultEditor = true;
        viAlias = true;
        vimAlias = true;
        vimdiffAlias = true;
    
        plugins = with pkgs.vimPlugins; [
            nvim-lspconfig
	    neo-tree-nvim
            nvim-treesitter.withAllGrammars
            rustaceanvim
            barbar-nvim
            blink-cmp
	    nvim-web-devicons
        ];
    };
}
