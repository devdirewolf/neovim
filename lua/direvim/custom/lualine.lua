-- local function get_error_count()
-- 	local error_count = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.ERROR })
-- 	return error_count > 0 and "󰅚 " .. error_count or ""
-- end
--
-- local function get_warning_count()
-- 	local warning_count = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.WARN })
-- 	return warning_count > 0 and "󰀪 " .. warning_count or ""
-- end

local my_theme = require("lualine.themes.ayu_dark")

-- my_theme.normal.a.bg = "#0077ff" -- Blue background
-- my_theme.insert.a.bg = "#ff0000" -- Red background
-- my_theme.visual.a.bg = "#aa00ff" -- Purple background
-- my_theme.replace.a.bg = "#00aa00" -- Green background

my_theme.normal.a.bg = "#447DD6"
my_theme.insert.a.bg = "#EF5350"
my_theme.visual.a.bg = "#A86ED4" -- Using a complementary purple since ayu_dark lacks one
my_theme.replace.a.bg = "#76C153"

-- Return the complete Lualine configuration table
return {
	options = {
		theme = my_theme,
		section_separators = "",
		component_separators = "",
	},
	sections = {
		lualine_a = {
			{
				"mode",
				color = {
					Normal = { bg = "#0077ff", fg = "#ffffff" },
					Insert = { bg = "#ff0000", fg = "#ffffff" },
					Visual = { bg = "#aa00ff", fg = "#ffffff" },
					Replace = { bg = "#00aa00", fg = "#ffffff" },
				},
			},
		},
		lualine_b = { "branch", "diff" },
		lualine_c = {
			{
				"filename",
				path = 1,
				color = { fg = "#F2F2F2" },
			},
			"diagnostics",
			"location",
		},
		lualine_x = {
			-- {
			-- 	get_error_count,
			-- 	color = { fg = "#ff5555" },
			-- },
			-- {
			-- 	get_warning_count,
			-- 	color = { fg = "#ffaa55" },
			-- },
			{
				"encoding",
				color = { fg = "#F2F2F2" },
			},
			{
				"fileformat",
				color = { fg = "#F2F2F2" },
			},
			{
				"filetype",
				color = { fg = "#F2F2F2" },
			},
		},
		-- lualine_y = {},
		lualine_z = {},
	},
}
