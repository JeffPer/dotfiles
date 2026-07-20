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
	vim.cmd("write")
	vim.cmd("split | term npx tsc " .. vim.fn.expand("%") .. " && node " .. vim.fn.expand("%:r") .. ".js")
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
			dependencies = { "rafamadriz/friendly-snippets" },
			version = "1.*",
			opts = {
				keymap = { preset = "default" },
				appearance = {
					nerd_font_variant = "mono",
				},
				completion = { documentation = { auto_show = false } },
				sources = {
					default = { "lsp", "path", "snippets", "buffer" },
				},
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

local capabilities = require("blink.cmp").get_lsp_capabilities()
vim.lsp.config("lua_ls", { capabilities = capabilities })
vim.lsp.config("ts_ls", { capabilities = capabilities })
vim.lsp.enable({ "lua_ls", "ts_ls" })


vim.opt.termguicolors = true
vim.cmd.colorscheme("vague")
