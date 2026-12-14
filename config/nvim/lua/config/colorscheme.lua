-- Dark: nordfox. Light: dayfox (both from nightfox.nvim).
local function apply_colorscheme()
    vim.cmd.colorscheme(vim.o.background == "light" and "dayfox" or "nordfox")
end

vim.api.nvim_create_autocmd("VimEnter", { callback = apply_colorscheme })

-- Follow the terminal: nvim updates 'background' from the terminal (OSC 11 /
-- mode 2031), re-apply so the scheme switches.
vim.api.nvim_create_autocmd("OptionSet", {
    pattern = "background",
    callback = apply_colorscheme,
})
