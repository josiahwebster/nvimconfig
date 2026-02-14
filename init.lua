-- Set leader key FIRST
vim.g.mapleader = " "
-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
vim.opt.rtp:prepend(lazypath)

-- Plugins
require("lazy").setup({
	{
		"nvim-telescope/telescope.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
	},
	{
		"neovim/nvim-lspconfig",
	},
	{
		"mason-org/mason.nvim",
		opts = {
			registries = {
				"github:mason-org/mason-registry",
				"github:Crashdummyy/mason-registry",
			}, 
		}
	},
	{
		"seblyng/roslyn.nvim",
		opts = { 
			config = {
				capabilities = lsp_capabilities, }
			},
		},
		{
			"hrsh7th/nvim-cmp",
		},
		{
			"hrsh7th/cmp-nvim-lsp",
		},
		{
			{
				"stevearc/oil.nvim",
				opts = {},
				dependencies = { "nvim-tree/nvim-web-devicons" }, -- optional icons
			}
		},
	})


-- Autocomplete bindings
local lsp_capabilities = require('cmp_nvim_lsp').default_capabilities() 
local cmp = require'cmp'

cmp.setup({
  completion = {
    autocomplete = { cmp.TriggerEvent.TextChanged },
    completeopt = "menu,menuone,noselect",
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
    ["<Tab>"] = cmp.mapping.select_next_item(),
    ["<S-Tab>"] = cmp.mapping.select_prev_item(),
  }),
  sources = {
    { name = "nvim_lsp" },
  },
})

-- Basic settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 2;
vim.opt.shiftwidth = 2;
vim.opt.expandtab = true;
vim.opt.smartindent = true;

-- Telescope keymaps
vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>")
vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<cr>")
vim.keymap.set("n", "<leader>e", "<cmd>Oil<cr>", { desc = "Explorer (Oil)" })

	vim.api.nvim_create_autocmd('LspAttach', {
		callback = function(event)
			local bufmap = function(mode, rhs, lhs)
				vim.keymap.set(mode, rhs, lhs, {buffer = event.buf})
			end

			-- These keymaps are the defaults in Neovim v0.11
			bufmap('n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>')
			bufmap('n', 'grr', '<cmd>lua vim.lsp.buf.references()<cr>')
			bufmap('n', 'gri', '<cmd>lua vim.lsp.buf.implementation()<cr>')
			bufmap('n', 'grn', '<cmd>lua vim.lsp.buf.rename()<cr>')
			bufmap('n', 'gra', '<cmd>lua vim.lsp.buf.code_action()<cr>')
			bufmap('n', 'gO', '<cmd>lua vim.lsp.buf.document_symbol()<cr>')
			bufmap({'i', 's'}, '<C-s>', '<cmd>lua vim.lsp.buf.signature_help()<cr>')

			-- These are custom keymaps
			bufmap('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>')
			bufmap('n', 'grt', '<cmd>lua vim.lsp.buf.type_definition()<cr>')
			bufmap('n', 'grd', '<cmd>lua vim.lsp.buf.declaration()<cr>')
			bufmap({'n', 'x'}, 'gq', '<cmd>lua vim.lsp.buf.format({async = true})<cr>')
		end,
	})

 vim.diagnostic.config({
   virtual_text = true,
 })
