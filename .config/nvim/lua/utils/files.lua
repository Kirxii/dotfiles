local M = {}

function M.import_lua_returns(dotPath)
	dotPath = vim.fn.stdpath("config") .. "/lua/" .. dotPath
	local dirPath = dotPath:gsub("%.", "/")

	local results = {}

	local isWindows = package.config:sub(1, 1) == "\\"
	local cmd = isWindows and ('dir /b "' .. dirPath .. '" 2>nul') or ('ls -1 "' .. dirPath .. '" 2>/dev/null')

	local handle = io.popen(cmd)
	if not handle then
		return results
	end

	vim.print(handle:lines()())
	for filename in handle:lines() do
		-- Process only files ending with .lua
		if filename:match("%.lua$") then
			vim.print("lua file found: " .. filename)
			local filePath = dirPath .. "/" .. filename
			vim.print("lua path found: " .. filePath)

			-- Compile the Lua file safely
			local chunk, _ = loadfile(filePath)
			if chunk then
				-- Execute chunk safely and collect all return values
				local returns = { pcall(chunk) }
				local success = table.remove(returns, 1) -- Remove pcall's success status

				-- Condition: Execution succeeded AND returned exactly 1 value (and not nil)
				if success and #returns == 1 and returns[1] ~= nil then
					-- Extract module name without .lua extension as key
					local moduleName = filename:sub(1, -5)
					results[moduleName] = returns[1]
				end
			end
		end
	end

	handle:close()
	return results
end

return M
