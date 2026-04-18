-- Highlight yanked text with custom group
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.highlight.on_yank({
			higroup = "Search",
			timeout = 200,
		})
	end,
})

vim.g.netrw_banner = 0
