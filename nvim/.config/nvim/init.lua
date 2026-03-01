vim.o.number = true
vim.o.relativenumber = true
vim.o.wrap = false
vim.o.tabstop = 4
vim.o.swapfile = false
vim.o.signcolumn = "yes"
vim.o.winborder = "rounded"

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.keymap.set("n", "<leader>o", ":update<CR> :restart<CR>")
vim.keymap.set("n", "<leader>q", ":q<CR>")
vim.keymap.set("n", "<leader>w", ":w<CR>")
vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format)
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float)
--lua 
-- vim.keymap.set('n', '<leader>x', ':w<CR>:split | term npx tsc % && node %:r.js<CR>', { desc = 'Compile and Run TS' })
vim.keymap.set("n", "<leader>x", function()
	vim.cmd("write") -- Save
	-- Run in a floating terminal or a split
	vim.cmd("split | term npx tsc " .. vim.fn.expand("%") .. " && node " .. vim.fn.expand("%:r") .. ".js")
	-- Automatically enter insert mode so you can see the output and quit easily
	vim.cmd("startinsert")
end, { desc = "Build and Run" })



-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out,                            "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
require("lazy").setup({
	spec = {
		{ "folke/lazydev.nvim",               ft = "lua",   opts = {} },
		{ "neovim/nvim-lspconfig" },
		{ "williamboman/mason.nvim",          config = true },
		{ "williamboman/mason-lspconfig.nvim" },
		{ "vague2k/vague.nvim",               config = true },
		{
			"saghen/blink.cmp",
			-- optional: provides snippets for the snippet source
			dependencies = { "rafamadriz/friendly-snippets" },

			-- use a release tag to download pre-built binaries
			version = "1.*",
			-- AND/OR build from source, requires nightly: https://rust-lang.github.io/rustup/concepts/channels.html#working-with-nightly-rust
			-- build = 'cargo build --release',
			-- If you use nix, you can build from source using latest nightly rust with:
			-- build = 'nix run .#build-plugin',

			opts = {
				-- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
				-- 'super-tab' for mappings similar to vscode (tab to accept)
				-- 'enter' for enter to accept
				-- 'none' for no mappings
				--
				-- All presets have the following mappings:
				-- C-space: Open menu or open docs if already open
				-- C-n/C-p or Up/Down: Select next/previous item
				-- C-e: Hide menu
				-- C-k: Toggle signature help (if signature.enabled = true)
				--
				-- See :h blink-cmp-config-keymap for defining your own keymap
				keymap = { preset = "default" },

				appearance = {
					-- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
					-- Adjusts spacing to ensure icons are aligned
					nerd_font_variant = "mono",
				},

				-- (Default) Only show the documentation popup when manually triggered
				completion = { documentation = { auto_show = false } },

				-- Default list of enabled providers defined so that you can extend it
				-- elsewhere in your config, without redefining it, due to `opts_extend`
				sources = {
					default = { "lsp", "path", "snippets", "buffer" },
				},

				-- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
				-- You may use a lua implementation instead by using `implementation = "lua"` or fallback to the lua implementation,
				-- when the Rust fuzzy matcher is not available, by using `implementation = "prefer_rust"`
				--
				-- See the fuzzy documentation for more information
				fuzzy = { implementation = "lua" },
			},
			opts_extend = { "sources.default" },
		},
	},
	checker = { enabled = true },
})

require("mason-lspconfig").setup({
	ensure_installed = { "lua_ls", "ts_ls" },
})

-- Configuring LSP settings
-- local capabilities = require('blink.cmp').get_lsp_capabilities()
local lspconfig = require("lspconfig")

lspconfig.lua_ls.setup({
	-- capabilities = capabilities
})

lspconfig.ts_ls.setup({})


vim.opt.termguicolors = true
vim.cmd.colorscheme('vague')

-- auto complete
-- vim.api.vim_create_autocmd('LspAttach', {
-- 		callback = function(ev)
-- 				local client = vim.lsp.get_client_by_id(ev.data.client_id)
-- 				if client:supports_method('textDocument/completion') then
-- 						vim.lsp.completion.enable(true,client.id,ev.bug, {autotrigger = true })
-- 				end
-- 		end,
-- })
-- vim.cmd("set completeopt+=noselect")

-- require("config.lazy")

-- vim.pack.add({
-- 		{src = "https://github.com/vague2k/vague.nvim"},
-- 		{src = "https://github.com/stevearc/oil.nvim"},
-- 		{src = "https://github.com/echasnovski/mini.pick"},
-- 		{src = "https://github.com/neovim/nvim-lspconfig"},
-- 		{src = "https://github.com/chomosuke/typst-preview.nvim"}
-- })

-- -- 1. Bootstrap lazy.nvim (This installs the manager if you don't have it)
-- local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
-- if not vim.loop.fs_stat(lazypath) then
--   vim.fn.system({
--     "git", "clone", "--filter=blob:none",
--     "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
--   })
-- end
-- vim.opt.rtp:prepend(lazypath)
--
-- -- 2. Load your plugins
-- require("lazy").setup({
--     "vague2k/vague.nvim",
--     "stevearc/oil.nvim",
--     "echasnovski/mini.pick",
--     "neovim/nvim-lspconfig",
--     "chomosuke/typst-preview.nvim",
-- })
--
-- -- 3. Setup the LSP (Standard way)
-- local lspconfig = require('lspconfig')
-- lspconfig.lua_ls.setup({})
--
-- vim.lsp.enable({"lua_ls"})

-- vim.cmd("colorscheme vague")
-- vim.cmd(":hi statusline guibg=NONE")
