vim.o.mouse = "a"

vim.o.number = true
vim.o.relativenumber = true
vim.o.numberwidth = 3

vim.schedule(function()
	vim.o.clipboard = "unnamedplus"
end)

vim.o.cursorline = true
vim.o.cursorlineopt = "number"

vim.o.wrap = false

vim.o.smartindent = true
vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.expandtab = true

vim.o.scrolloff = 15
vim.o.sidescrolloff = 15

vim.o.pumheight = 10

vim.o.showtabline = 2

vim.o.signcolumn = "yes"
vim.o.splitbelow = true
vim.o.splitright = true
vim.o.timeoutlen = 400
vim.o.undofile = true
vim.o.swapfile = false

vim.opt.whichwrap:append("bs<>[]hl")

---------------------------------- vim.g ----------------------------------

vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
