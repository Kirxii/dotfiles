return {
	settings = {
		["rust-analyzer"] = {
			check = {
				command = "clippy",
			},
			diagnostics = {
				disabled = { "unlinked-file" },
			},
			inlayHints = {
				closingBraceHints = { enable = false },
				typeHints = { enable = true },
			},
		},
	},
}
