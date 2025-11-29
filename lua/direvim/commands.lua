-- Load your custom Lualine configuration
local lualine_config = require("direvim.custom.lualine")

-- Create separate autocmd groups for organization and cleanup
-- `Direvim` will contain your general custom commands
-- `HighlightYank` can later be used for yank highlighting behavior
local direvim_group = vim.api.nvim_create_augroup("Direvim", {})
local yank_group = vim.api.nvim_create_augroup("HighlightYank", {})

-------------------------------------------------------
-- 🧹 Auto-remove trailing whitespace before saving
-------------------------------------------------------
-- This autocmd triggers before any buffer is written (`BufWritePre`).
-- It runs a substitution command that deletes all trailing whitespace
-- at the end of lines (`\s\+$`), silently (`e` flag ignores errors).
-- Helps keep your code clean and avoids unnecessary Git diffs.
vim.api.nvim_create_autocmd({ "BufWritePre" }, {
	group = direvim_group,
	pattern = "*",
	command = [[%s/\s\+$//e]],
})

-------------------------------------------------------
-- 🎨 Apply colorscheme and Lualine theme on buffer enter
-------------------------------------------------------
-- This runs every time a buffer is entered (`BufEnter`).
-- 1. Forces your preferred colorscheme (`rose-pine-moon`).
-- 2. Re-initializes Lualine with your custom configuration so it
--    always matches the active theme, avoiding mismatched highlights.
-- 3. It defines helper functions for diagnostics (error/warning counts),
--    though they aren’t currently used in the setup below.
vim.api.nvim_create_autocmd("BufEnter", {
	group = direvim_group,
	callback = function()
		-- 1. Set your main colorscheme
		vim.cmd.colorscheme("rose-pine-moon")

		-- 2. Force lualine to use your desired theme immediately afterward
		-- This overrides Lualine's auto-adjust behavior

		local function get_error_count()
			local error_count = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.ERROR })
			return error_count > 0 and "󰅚 " .. error_count or ""
		end

		local function get_warning_count()
			local warning_count = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.WARN })
			return warning_count > 0 and "󰀪 " .. warning_count or ""
		end

		require("lualine").setup(lualine_config)
	end,
})

-------------------------------------------------------
-- 🧠 Setup keymaps and completion when LSP attaches
-------------------------------------------------------
-- This autocmd runs when an LSP client attaches to a buffer (`LspAttach`).
-- It ensures buffer-specific keymaps are set for LSP features
-- and enables built-in completion if supported by the server.
--
-- Keybindings:
--   gd           → Go to definition
--   K            → Hover documentation
--   <leader>vws  → Workspace symbols
--   <leader>vd   → Show diagnostics (float)
--   <leader>vca  → Code action
--   <leader>vrr  → References
--   <leader>vrn  → Rename symbol
--   [d / ]d      → Navigate diagnostics
--   <C-h> (insert) → Signature help
--   <leader>gr   → Search references via fzf-lua
vim.api.nvim_create_autocmd("LspAttach", {
	group = direvim_group,
	callback = function(e)
		local opts = { buffer = e.buf }
		local client = vim.lsp.get_client_by_id(e.data.client_id)

		-- -- Enable builtin completion
		-- if client:supports_method('textDocument/completion') then
		-- 	vim.lsp.completion.enable(true, client.id, e.buf, { autotrigger = true })
		-- end

		-- Show Documentation
		vim.keymap.set("n", "K", function()
			vim.lsp.buf.hover()
		end, opts)

		-- Go to Definition
		vim.keymap.set("n", "gd", function()
			vim.lsp.buf.definition()
		end, opts)

		-- Go to Declaration
		vim.keymap.set("n", "gD", function()
			vim.lsp.buf.declaration()
		end, opts)

		-- Go to Implementation
		vim.keymap.set("n", "gi", function()
			vim.lsp.buf.implementation()
		end, opts)

		-- Show References
		vim.keymap.set("n", "<leader>rf", function()
			vim.lsp.buf.references()
		end, opts)

		-- Rename
		vim.keymap.set("n", "<leader>rn", function()
			vim.lsp.buf.rename()
		end, opts)

		-- Workspace Symbol
		vim.keymap.set("n", "<leader>ws", function()
			vim.lsp.buf.workspace_symbol()
		end, opts)

		-- Workspace Symbol
		vim.keymap.set("n", "<leader>ws", function()
			vim.lsp.buf.workspace_symbol()
		end, opts)

		-- Show Diagnostics in Quickfix
		vim.keymap.set("n", "<leader>q", function()
			vim.diagnostic.setloclist()
		end, opts)

		-- Code Action
		vim.keymap.set("n", "<leader>ca", function()
			vim.lsp.buf.code_action()
		end, opts)

		-- Show References
		vim.keymap.set("n", "<leader>rr", function()
			vim.lsp.buf.references()
		end, opts)

		-- Signature Help
		vim.keymap.set("i", "<C-h>", function()
			vim.lsp.buf.signature_help()
		end, opts)

		vim.keymap.set("n", "<leader>dn", function()
			vim.diagnostic.goto_next()
		end, opts)

		vim.keymap.set("n", "<leader>dp", function()
			vim.diagnostic.goto_prev()
		end, opts)

		vim.keymap.set("n", "<leader>gr", require("fzf-lua").lsp_references, { desc = "Search references" })

		-- Set up the keymap for LSP references with fzf-lua
		-- vim.keymap.set('n', '<leader>gr', function()
		--   require('fzf-lua').lsp_references({
		--    -- Optional: Jump directly if only one result
		--    jump_to_single_result = true,
		--
		--    -- Optional: Customize fzf-lua appearance
		--    winopts = {
		--      width = 0.9,
		--      height = 0.6,
		--    },
		--  })
		-- end, { desc = '[G]oto [R]eferences (fzf-lua)' })
	end,
})

-- Copy absolute file path with line number
vim.api.nvim_create_user_command("CopyFullPath", function()
	local absolute_path = vim.fn.expand("%:p")
	local line_num = vim.fn.line(".")
	local output = absolute_path .. ":" .. line_num

	vim.fn.setreg("+", output)
	vim.fn.setreg("*", output)
	vim.notify("Copied to clipboard: " .. output, vim.log.levels.INFO)
end, {})

-- Copy project-relative file path with line number
vim.api.nvim_create_user_command("CopyProjectPath", function()
	local absolute_path = vim.fn.expand("%:p")
	local line_num = vim.fn.line(".")

	-- Try to find project root (Git repository by default)
	local project_root = vim.fn.systemlist("git rev-parse --show-toplevel 2>/dev/null")[1]

	if project_root and #project_root > 0 then
		-- Get path relative to project root
		local relative_path = vim.fn.fnamemodify(absolute_path, ":p:." .. project_root .. ":.")
		local output = relative_path .. ":" .. line_num

		vim.fn.setreg("+", output)
		vim.fn.setreg("*", output)
		vim.notify("Copied to clipboard: " .. output, vim.log.levels.INFO)
	else
		vim.notify("Not in a Git project - using absolute path instead", vim.log.levels.WARN)
		vim.cmd("CopyFullPath")
	end
end, {})

-- Enable Inlay Hints (Rust)
vim.api.nvim_create_user_command("InlayHintToggle", function()
	-- Get the current buffer number. This is important for buffer-specific toggling.
	local bufnr = vim.api.nvim_get_current_buf()

	-- Check the current state of inlay hints for the active buffer
	local is_enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })

	-- Toggle the state
	vim.lsp.inlay_hint.enable(not is_enabled, { bufnr = bufnr })

	-- Optional: Provide feedback to the user
	local status_message = (not is_enabled) and "enabled" or "disabled"
	vim.notify("Inlay hints " .. status_message .. " for current buffer.")
end, {
	-- Add options for the user command
	desc = "Toggle LSP Inlay Hints for current buffer", -- Description for `:h :UserCommand`
	bang = false, -- Prevent the command from taking a '!' suffix
})
