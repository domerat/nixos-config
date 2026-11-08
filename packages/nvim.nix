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
            cmp-nvim-lsp
            nvim-cmp
            nvim-treesitter.withAllGrammars
            nvim-jdtls
	    rustaceanvim  # Keep this! It manages rust-analyzer automatically
            barbar-nvim
            nvim-web-devicons
        ];

        extraLuaConfig = ''
            -- 1. Setup Autocompletion Engine
            local cmp = require('cmp')
            cmp.setup({
                mapping = cmp.mapping.preset.insert({
                    ['<C-Space>'] = cmp.mapping.complete(),
                    ['<CR>'] = cmp.mapping.confirm({ select = true }),
                }),
                sources = cmp.config.sources({
                    { name = 'nvim_lsp' },
                })
            })

            -- 2. Base LSP Capabilities Configuration
            local lspconfig = require('lspconfig')
            local capabilities = require('cmp_nvim_lsp').default_capabilities()
    
	    -- ============================================================
	    -- Java configuration.
	    -- ============================================================

		local jdtls_config = {
  			cmd = {
    				'jdtls',
    				'-data', vim.fn.stdpath('cache') .. '/jdtls/workspace/' .. vim.fn.fnamemodify(vim.fn.getcwd(), ':p:h:t')
  			},
  			root_dir = require('jdtls.setup').find_root({'.git', 'mvnw', 'gradlew'}),
		}
		require('jdtls').start_or_attach(jdtls_config)

            -- ============================================================
            -- LIST OF STANDARD SERVERS
            -- Just append standard server names to this list as you go!
            -- ============================================================
            local standard_servers = { 
                'lua_ls',     -- Lua (Language Server Name)
                'pyright',    -- Python
                'gopls',      -- Go
                'ts_ls',      -- TypeScript/JavaScript
		'jdtls'	      -- Java
            }

            -- Automatically initialize all standard servers
            for _, lsp in ipairs(standard_servers) do
                lspconfig[lsp].setup({
                    capabilities = capabilities
                })
            end

            -- ============================================================
            -- EXCEPTIONS (Servers that need custom Nix or special flags)
            -- ============================================================
            
            -- Clangd (Needs the custom Nix query-driver)
            lspconfig.clangd.setup({
                capabilities = capabilities,
                cmd = {
                    "clangd",
                    "--query-driver=" .. vim.fn.exepath("gcc") .. "," .. vim.fn.exepath("clang") .. "," .. vim.fn.exepath("cc") .. ",/nix/store/*",
                    "--background-index",
                }
            })

            -- ============================================================
            -- RUST CONFIGURATION (rustaceanvim)
            -- ============================================================
            -- Do NOT add 'rust_analyzer' to standard_servers.
            -- rustaceanvim configures it dynamically behind the scenes.
            vim.g.rustaceanvim = {
                server = {
                    capabilities = capabilities,
                },
            }
        '';
    };
}

