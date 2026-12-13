return {
	cmd = { "qml-language-server" },
	filetypes = { "qml" },
	root_markers = { { "qmldir", "shell.qml" }, ".git" },
	on_init = function(client)
		client.server_capabilities.documentFormattingProvider = false
		client.server_capabilities.documentRangeFormattingProvider = false
	end,
}
