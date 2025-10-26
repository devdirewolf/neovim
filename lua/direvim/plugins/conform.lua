return {
	"stevearc/conform.nvim",
	-- Make sure to event on BufWritePre, and not BufReadPost or BufNewFile.
	-- Conform will run on save this way.
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	config = function()
		require("conform").setup({
			-- Add custom formatters to respect config files
			-- formatters = {
			-- 	prettierd = {
			-- 		-- This is the crucial part that tells Conform to use stdin
			-- 		-- stdin = true,
			-- 		-- This ensures prettierd knows the file path to find the correct
			-- 		-- .prettierrc.yaml and .prettierignore files.
			-- 		args = {
			-- 			"--stdin-filepath",
			-- 			"$FILENAME",
			-- 			"--config",
			-- 			".prettierrc.yaml",
			-- 			"--ignore-path",
			-- 			".prettierignore",
			-- 		},
			-- 	},
			-- 	-- You can still keep your other formatters defined here if needed
			-- 	prettier = {
			-- 		prepend_args = {
			-- 			"--config",
			-- 			".prettierrc.yaml", -- Use .prettierrc from project root
			-- 			"--ignore-path",
			-- 			".prettierignore", -- Use .prettierignore
			-- 		},
			-- 	},
			-- },

			-- Formatter configuration with explicit args
			formatters_by_ft = {
				javascript = { "prettierd", stop_after_first = true },
				typescript = { "prettierd", stop_after_first = true },
				typescriptreact = { "prettierd", stop_after_first = true },
				css = { "prettierd", stop_after_first = true },
				scss = { "prettierd", stop_after_first = true },
				json = { "prettierd", stop_after_first = true },
				markdown = { "prettierd", stop_after_first = true },
				lua = { "stylua" },
				rust = { "rustfmt" },
				go = { "gofumpt", "goimports-reviser" },
			},

			-- Enable format-on-save explicitly
			format_on_save = {
				timeout_ms = 3000,
				async = false, -- not recommended to change
				quiet = false, -- not recommended to change
				lsp_format = "fallback",
			},
		})

		-- Force disable HTML formatting (even if LSP tries to format)
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "html",
			callback = function()
				vim.b.disable_autoformat = true
			end,
		})

		vim.api.nvim_create_autocmd("BufWritePre", {
			pattern = "*",
			callback = function(args)
				require("conform").format({ bufnr = args.buf })
			end,
		})

		-- Override LSP format to use conform instead
		vim.keymap.set("n", "<leader>fm", function()
			require("conform").format({ async = true, lsp_fallback = false })
		end, { desc = "Format buffer" })
	end,
}
