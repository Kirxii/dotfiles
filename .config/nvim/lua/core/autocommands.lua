local on_attach = require("utils.lsp").on_attach

-- on attach function shortcuts
local lsp_on_attach_group = vim.api.nvim_create_augroup("LspMappings", {})
vim.api.nvim_create_autocmd("LspAttach", {
	group = lsp_on_attach_group,
	callback = on_attach,
})

vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "*",
	callback = function()
		-- Pull the existing hex color from your active colorscheme
		local normal = vim.api.nvim_get_hl(0, { name = "Normal" })
		local normal_float = vim.api.nvim_get_hl(0, { name = "NormalFloat" })

		-- Re-apply the background with a 20% alpha transparent blend (80% opaque)
		if normal and normal.bg then
			vim.api.nvim_set_hl(0, "Normal", { fg = normal.fg, bg = normal.bg, blend = 20 })
		end
		if normal_float and normal_float.bg then
			vim.api.nvim_set_hl(0, "NormalFloat", { fg = normal_float.fg, bg = normal_float.bg, blend = 20 })
		end
	end,
})
