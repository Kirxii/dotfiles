local M = {}

M.on_attach = function(event)
	if not event.data then
		return
	end

	local ok, client = pcall(vim.lsp.get_client_by_id, event.data.client_id)

	if not ok or not client then
		return
	end
	local bufnr = event.buf
	local keymap = vim.keymap.set

	local function opts(desc)
		return {
			desc = desc,
			noremap = true, -- prevent recursive mapping
			silent = true, -- don't print the command to the cli
			buffer = bufnr, -- restrict the keymap to the local buffer number
		}
	end

	-- native neovim keymaps
	keymap("n", "<leader>k", "<cmd>Lspsaga peek_definition<CR>", opts("Peek Definition"))
	keymap("n", "<leader>lk", "<cmd>Lspsaga goto_definition<CR>", opts("To Definition"))
	keymap("n", "<leader>lK", "<cmd>vsplit | Lspsaga goto_definition<CR>", opts("To Definition (vsplit)"))
	keymap("n", "<leader>la", "<cmd>Lspsaga code_action<CR>", opts("Code Actions"))
	keymap("n", "<leader>lr", "<cmd>Lspsaga rename<CR>", opts("Rename"))
	keymap("n", "<leader>ld", "<cmd>Lspsaga show_cursor_diagnostics<CR>", opts("Show Diagnostic (cursor)"))
	keymap("n", "<leader>lD", "<cmd>Lspsaga show_line_diagnostics<CR>", opts("Show Diagnostic (line)"))
	keymap("n", "<leader>lh", "<cmd>Lspsaga diagnostic_jump_prev<CR>", opts("Next Diagnostic"))
	keymap("n", "<leader>ll", "<cmd>Lspsaga diagnostic_jump_next<CR>", opts("Prev Diagnostic"))
	keymap("n", "K", "<cmd>Lspsaga hover_doc<CR>", opts("Hover Documentation"))

	-- Order Imports (if supported by the client LSP)
	if client:supports_method("textDocument/codeAction", bufnr) then
		keymap("n", "<leader>li", function()
			vim.lsp.buf.code_action({
				context = {
					only = { "source.organizeImports" },
					diagnostics = {},
				},
				apply = true,
				bufnr = bufnr,
			})
			-- format after changing import order
			vim.defer_fn(function()
				vim.lsp.buf.format({ bufnr = bufnr })
			end, 50) -- slight delay to allow for the import order to go first
		end, opts("Reorder Imports"))
	end

	-- === DAP keymaps ===
	--[[ if client.name == "rust-analyzer" then -- debugging only configured for Rust
		local dap = require("dap")
		keymap("n", "<leader>dc", dap.continue, opts) -- Continue / Start
		keymap("n", "<leader>do", dap.step_over, opts) -- Step over
		keymap("n", "<leader>di", dap.step_into, opts) -- Step into
		keymap("n", "<leader>du", dap.step_out, opts) -- Step out
		keymap("n", "<leader>db", dap.toggle_breakpoint, opts) -- Toggle breakpoint
		keymap("n", "<leader>dr", dap.repl.open, opts) -- Open DAP REPL
	end ]]
end

return M
