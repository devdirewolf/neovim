return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local lualine_config = require("direvim.custom.lualine")
		require("lualine").setup(lualine_config)
	end,
}
