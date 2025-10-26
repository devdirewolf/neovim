--
-- DIREVIM
--

require("direvim.settings")
require("direvim.mappings")
require("direvim.lazy")
require("direvim.commands")
require("direvim.utils")




-- A list of servers to set up
local servers = { 'vtsls', 'gopls', 'rust_analyzer', 'tailwindcss', 'marksman' }

-- Enable LSP 
vim.lsp.enable(servers)


-------------------------------------------------------
-- ⚠️ Diagnostic Display Configuration
-- This sets how LSP diagnostics (errors, warnings, etc.)
-- are visually displayed in Neovim.
--
-- `virtual_text` controls inline or virtual-line diagnostics.
-- Setting `virtual_lines = true` makes diagnostics appear as
-- separate lines *below* the affected code instead of inline
-- at the end of the line. This provides a cleaner look,
-- especially for long messages.
--
-- Uncomment `current_line = true` to show virtual lines only
-- for the line where your cursor is currently located.
-------------------------------------------------------
vim.diagnostic.config({
	virtual_text = {
		virtual_lines = true,
		-- current_line = true
	},
})

