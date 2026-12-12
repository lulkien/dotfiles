-- Native OSC 52 copy; paste from the local register (terminal paste query is slow/unsupported on many terminals)
local osc52 = require("vim.ui.clipboard.osc52")

local function paste()
	return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") }
end

vim.g.clipboard = {
	name = "osc52",
	copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
	paste = { ["+"] = paste, ["*"] = paste },
}
