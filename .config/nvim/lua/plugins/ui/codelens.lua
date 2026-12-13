return {
	{
		"wansmer/symbol-usage.nvim",
		event = "BufReadPre",

		opts = {
			vt_position = "end_of_line",
			vt_priority = 1,
		},
		config = function(_, opts)
			local function h(name)
				return vim.api.nvim_get_hl(0, { name = name })
			end

			-- hl-groups can have any name
			vim.api.nvim_set_hl(0, "SymbolUsageRounding", { fg = h("CursorLine").bg, italic = true })
			vim.api.nvim_set_hl(
				0,
				"SymbolUsageContent",
				{ bg = h("CursorLine").bg, fg = h("Comment").fg, italic = true }
			)
			vim.api.nvim_set_hl(0, "SymbolUsageRef", { fg = h("Function").fg, bg = h("CursorLine").bg, italic = true })
			vim.api.nvim_set_hl(0, "SymbolUsageDef", { fg = h("Type").fg, bg = h("CursorLine").bg, italic = true })
			vim.api.nvim_set_hl(0, "SymbolUsageImpl", { fg = h("@keyword").fg, bg = h("CursorLine").bg, italic = true })

			local function text_format(symbol)
				local res = {}

				local round_start = { "", "SymbolUsageRounding" }
				local round_end = { "", "SymbolUsageRounding" }

				-- Indicator that shows if there are any other symbols in the same line
				local stacked_functions_content = symbol.stacked_count > 0 and ("+%s"):format(symbol.stacked_count)
					or ""

				if symbol.references then
					local usage = symbol.references <= 1 and "usage" or "usages"
					local num = symbol.references == 0 and "no" or symbol.references
					table.insert(res, round_start)
					table.insert(res, { "󰌹 ", "SymbolUsageRef" })
					table.insert(res, { ("%s %s"):format(num, usage), "SymbolUsageContent" })
					table.insert(res, round_end)
				end

				if symbol.definition then
					if #res > 0 then
						table.insert(res, { " ", "NonText" })
					end
					table.insert(res, round_start)
					table.insert(res, { "󰳽 ", "SymbolUsageDef" })
					table.insert(res, { symbol.definition .. " defs", "SymbolUsageContent" })
					table.insert(res, round_end)
				end

				if symbol.implementation then
					if #res > 0 then
						table.insert(res, { " ", "NonText" })
					end
					table.insert(res, round_start)
					table.insert(res, { "󰡱 ", "SymbolUsageImpl" })
					table.insert(res, { symbol.implementation .. " impls", "SymbolUsageContent" })
					table.insert(res, round_end)
				end

				if stacked_functions_content ~= "" then
					if #res > 0 then
						table.insert(res, { " ", "NonText" })
					end
					table.insert(res, round_start)
					table.insert(res, { " ", "SymbolUsageImpl" })
					table.insert(res, { stacked_functions_content, "SymbolUsageContent" })
					table.insert(res, round_end)
				end

				return res
			end

			opts = vim.tbl_deep_extend("keep", { text_format = text_format }, opts)
			require("symbol-usage").setup(opts)
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-context",
		event = "BufReadPre",

		opts = {
			max_lines = 2,
		},
	},
	--[[ {
		"felpafel/inlay-hint.nvim",
		event = "LspAttach",

		opts = {
			virt_text_pos = "inline",
			highlight_group = "Comment",
			display_callback = function(line_hints, options, bufnr, winid)
				if options.virt_text_pos == "inline" then
					local lhint = {}
					for _, hint in pairs(line_hints) do
						local text = ""
						local label = hint.label
						if type(label) == "string" then
							text = label
						else
							for _, part in ipairs(label) do
								text = text .. part.value
							end
						end
						if hint.paddingLeft then
							text = " " .. text
						end
						if hint.paddingRight then
							text = text .. " "
						end
						lhint[#lhint + 1] = { text = text, col = hint.position.character }
					end
					return lhint
				elseif options.virt_text_pos == "eol" or options.virt_text_pos == "right_align" then
					local k1 = {}
					local k2 = {}
					table.sort(line_hints, function(a, b)
						return a.position.character < b.position.character
					end)
					for _, hint in pairs(line_hints) do
						local label = hint.label
						local kind = hint.kind
						local text = ""
						if type(label) == "string" then
							text = label
						else
							for _, part in ipairs(label) do
								text = text .. part.value
							end
						end
						if kind == 1 then
							k1[#k1 + 1] = text:gsub("^:%s*", "")
						else
							k2[#k2 + 1] = text:gsub(":$", "")
						end
					end
					local text = ""
					if #k2 > 0 then
						text = "<- (" .. table.concat(k2, ",") .. ")"
					end
					if #text > 0 then
						text = text .. " "
					end
					if #k1 > 0 then
						text = text .. "=> " .. table.concat(k1, ",")
					end

					return text
				end
				return nil
			end,
		},
	}, ]]
	{
		"andersevenrud/nvim_context_vt",
		event = "BufReadPre",

		opts = {
			prefix = "->",
			highlight = "DiagnosticVirtualTextHint",
		},
	},
}
