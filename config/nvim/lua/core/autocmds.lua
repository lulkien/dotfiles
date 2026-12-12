-- File types
vim.filetype.add({
	extension = { slint = "slint" },
	pattern = { ["hypr.*%.conf"] = "hyprlang" },
})

vim.api.nvim_create_autocmd("FileType", {
	desc = "Don't continue comments on new lines",
	pattern = "*",
	command = "setlocal formatoptions-=cro",
})

vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
	desc = "Reset C/C++ tabbing because of editorconfig.lua is an ass.",
	pattern = { "*.c", "*.cpp", "*.h", "*.hpp" },
	callback = function()
		vim.bo.shiftwidth = 4
		vim.bo.tabstop = 4
	end,
})
