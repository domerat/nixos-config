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
            blink-cmp                           # Added: Native fuzzy completion & signature help [1, 2]
            nvim-treesitter.withAllGrammars
            nvim-jdtls
            rustaceanvim                        # Keep this! It manages rust-analyzer automatically
            barbar-nvim
            nvim-web-devicons
        ];

        extraLuaConfig = ''
	vim.opt.expandtab = true
    vim.opt.tabstop = 4
   	vim.opt.shiftwidth = 4
    vim.opt.softtabstop = 4

	-- ============================================================
	-- COMPLETION & SIGNATURE ENGINE (BLINK.CMP)
	-- ============================================================

	local blink = require('blink.cmp')

	blink.setup({
	    -- Replicates your exact nvim-cmp keymaps using blink's format
	    keymap = {
		preset = 'none', -- clearing default to map custom keys below
		['<C-Space>'] = { 'show', 'show_documentation', 'hide_documentation' },
		['<CR>'] = { 'accept', 'fallback' },
		['<Tab>'] = { 'select_next', 'fallback' },
		['<S-Tab>'] = { 'select_prev', 'fallback' },
	    },

	    -- Replicates nvim-cmp's visual configuration
	    completion = {
		menu = { border = 'rounded' },
		documentation = { window = { border = 'rounded' } },
	    },

	    -- REPLACES LSP_SIGNATURE-NVIM: Built-in inline & floating argument hints
	    signature = { 
		enabled = true,
		window = { border = 'rounded' }
	    },

	    sources = {
		default = { 'lsp', 'path', 'snippets', 'buffer' },
	    },
	})

	-- Fetch native capabilities directly from blink.cmp [2]
	local capabilities = blink.get_lsp_capabilities()

	-- ============================================================
	-- STANDARD LSP SERVERS
	-- ============================================================

	local standard_servers = {
	    'lua_ls',
	    'pyright',
	    'gopls',
	    'ts_ls',
	}

	for _, server in ipairs(standard_servers) do
	    vim.lsp.config(server, {
		capabilities = capabilities,
	    })

	    vim.lsp.enable(server)
	end

	-- ============================================================
	-- CLANGD
	-- ============================================================

	vim.lsp.config('clangd', {
	    capabilities = capabilities,

	    cmd = {
		'clangd',
		'--query-driver='
		    .. vim.fn.exepath('gcc') .. ','
		    .. vim.fn.exepath('clang') .. ','
		    .. vim.fn.exepath('cc') .. ','
		    .. '/nix/store/*',

		'--background-index',
	    },
	})

	vim.lsp.enable('clangd')

	-- ============================================================
	-- JAVA / JDTLS
	-- ============================================================

	local jdtls_config = {
	    cmd = {
		'jdtls',
		'-data',
		vim.fn.stdpath('cache')
		    .. '/jdtls/workspace/'
		    .. vim.fn.fnamemodify(vim.fn.getcwd(), ':p:h:t'),
	    },

	    capabilities = capabilities,

	    root_dir = require('jdtls.setup').find_root({
		'.git',
		'mvnw',
		'gradlew',
	    }),
	}

	vim.api.nvim_create_autocmd('FileType', {
	    pattern = 'java',

	    callback = function()
		local root = require('jdtls.setup').find_root({
		    '.git',
		    'mvnw',
		    'gradlew',
		})

		if root then
		    jdtls_config.root_dir = root
		    require('jdtls').start_or_attach(jdtls_config)
		end
	    end,
	})

	-- ============================================================
	-- RUST / RUST-ANALYZER
	-- Managed exclusively by rustaceanvim
	-- ============================================================

	vim.g.rustaceanvim = {
	    server = {
		capabilities = capabilities,
	    },
	}
        '';
    };
}

