return {
	-- Colorscheme
	{
		"rose-pine/neovim",
		name = "rose-pine",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("rose-pine-moon")
		end,
	},

	-- File tree
	-- {
	--   'nvim-neo-tree/neo-tree.nvim',
	--   branch = 'v3.x',
	--   dependencies = {
	--     'nvim-lua/plenary.nvim',
	--     'nvim-tree/nvim-web-devicons',
	--     'MunifTanjim/nui.nvim',
	--   },
	--   config = function()
	--     require('neo-tree').setup {}
	--     vim.keymap.set('n', '<leader>e', ':Neotree action=show toggle=true<CR>', { noremap = true, silent = true })
	--   end,
	-- },

	-- Render markdown nicely in buffer
	{
		"MeanderingProgrammer/render-markdown.nvim",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		opts = {
			anti_conceal = { enabled = false },
			buf_filter = function(buf)
				return vim.bo[buf].filetype == "markdown"
			end,
		},
	},
}
