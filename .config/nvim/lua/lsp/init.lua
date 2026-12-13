local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd
local methods = vim.lsp.protocol.Methods
local virtual_lines_enabled = false

local function inlay_hint_hl()
	vim.api.nvim_set_hl(0, "LspInlayHint", { link = "Comment" })
end

vim.lsp.inlay_hint.enable()
inlay_hint_hl()

local inlay_hint = vim.api.nvim_create_augroup("LspInlayHint", {})
vim.api.nvim_create_autocmd("ColorScheme", {
	group = inlay_hint,
	callback = inlay_hint_hl,
})

-- Configures the LSP servers with (optionally) their configuration and keybinds
autocmd({ "BufReadPre", "BufNewFile" }, {
	once = true,
	callback = function()
		local servers = {
			clangd = {},
			lua_ls = require("lsp.servers.lua_ls"),
			html = {},
			emmet_language_server = {},
			css_ls = {},
			tailwindcss = {},
			vtsls = {},
			rust_analyzer = require("lsp.servers.rust_analyzer"),
			qmlls = require("lsp.servers.qmlls"),
			["qml-language-server"] = require("lsp.servers.qml-language-server"),

			stylua = {},
			clang_format = {},
		}

		for server, config in pairs(servers) do
			if config then
				vim.lsp.config(server, config)
				if config.keys then
					for _, key in ipairs(config.keys) do
						vim.keymap.set("n", key[1], key[2], { desc = key.desc })
					end
				end
			end
		end

		local server_names = {}
		for server, _ in pairs(servers) do
			table.insert(server_names, server)
		end
		vim.lsp.enable(server_names)
	end,
})
