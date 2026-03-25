local M = {}

M.palette = require("banana-blueberry.palette").colors

--- Load the banana-blueberry colorscheme
function M.load()
	vim.cmd.colorscheme("banana-blueberry")
end

return M
