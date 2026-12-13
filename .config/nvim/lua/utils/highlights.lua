local M = {}

-- NOTE: Highlight extraction/transformations

---@param ... string?
---@return vim.api.keyset.get_hl_info, integer, string?
function M.get_hl(...)
	for index, hl in ipairs({ ... }) do
		if type(hl) ~= "string" then
			goto continue
		end

		local hl_value = vim.api.nvim_get_hl(0, { name = hl, link = false })
		if type(hl_value) == "table" and not vim.tbl_isempty(hl_value) then
			return hl_value, index, hl
		end

		::continue::
	end

	return vim.empty_dict(), -1, nil
end

---@param hl_or_color hl_color|hl_color[]
---@param attribute hl_color_attribute
function M.get_color(hl_or_color, attribute)
	-- TODO: Strict type checking here

	local hls
	for index, hl in ipairs(hls) do
	end
end

-- NOTE: Color format conversions
function M.dec_to_rgb(dec_color)
	-- Strict type checking
	local type = type(dec_color)
	if type ~= "number" then
		local msg = string.format("`color` type expected `number`, got `%s` instead", type)
		error(msg, 2)
	end

	local rgb = {}
	rgb.r = math.floor(dec_color / 0x10000) % 256
	rgb.g = math.floor(dec_color / 0x100) % 256
	rgb.b = dec_color % 256

	return rgb
end

function M.rgb_to_dec(rgb_color)
	-- Strict type checking
	local type = type(rgb_color)
	if type ~= "table" then
		local msg = string.format("`color` type expected `table`, got `%s` instead", type)
		error(msg, 2)
	end

	local dec = rgb_color.r * 0x10000 + rgb_color.g * 0x100 + rgb_color.b

	return dec
end

-- NOTE: Color transformations
function M.blend_colors(color1, color2, percentage)
	-- Clamp percentage between 0 and 1
	local t = math.max(0, math.min(1, percentage))

	-- Linear interpolation formula: a + (b - a) * t
	-- 1. Square the values to convert to linear space
	-- 2. Interpolate
	-- 3. Take the square root to convert back to gamma space
	-- 4. Round the number to the nearest integer
	local rgb = {}
	rgb.r = math.floor(math.sqrt((color1.r ^ 2) + ((color2.r ^ 2) - (color1.r ^ 2)) * t) + 0.5)
	rgb.g = math.floor(math.sqrt((color1.g ^ 2) + ((color2.g ^ 2) - (color1.g ^ 2)) * t) + 0.5)
	rgb.b = math.floor(math.sqrt((color1.b ^ 2) + ((color2.b ^ 2) - (color1.b ^ 2)) * t) + 0.5)

	return rgb
end

return M

-- NOTE: Type Definitions

---@alias hl_color integer|string|vim.api.keyset.get_hl_info
---@alias hl_color_attribute "fg"|"bg"|"sp"|"ctermfg"|"ctermbg"
