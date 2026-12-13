return {
	cmd = {
		"qmlls",
		"-E",
	},
	filetypes = { "qml", "qmljs" },
	root_markers = { ".git", "qmlls.ini" },
	on_init = function(client)
		client.server_capabilities.documentFormattingProvider = true
		client.server_capabilities.documentRangeFormattingProvider = true

		client.server_capabilities.completionProvider = false
		client.server_capabilities.hoverProvider = false
		client.server_capabilities.definitionProvider = false
		client.server_capabilities.referencesProvider = false
		client.server_capabilities.renameProvider = false
	end,
	handlers = {
		["textDocument/publishDiagnostics"] = function() end,
	},
}
