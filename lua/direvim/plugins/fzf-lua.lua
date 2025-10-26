return {
  "ibhagwan/fzf-lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {},
  config = function() 

      local keymap = vim.keymap.set
      vim.keymap.set("n", "<leader>ff", "<cmd>FzfLua files<cr>", { desc = "Find files" })
      vim.keymap.set("n", "<leader>fb", "<cmd>FzfLua buffers<cr>", { desc = "Find buffers" })
      vim.keymap.set("n", "<leader>fo", "<cmd>FzfLua oldfiles<cr>", { desc = "Find Old Files" })
      vim.keymap.set("n", "<leader>fg", "<cmd>FzfLua live_grep<cr>", { desc = "Live grep" })
      
      vim.keymap.set("n", "<leader>fl", "<cmd>FzfLua lines<cr>", { desc = "Find lines" })
      vim.keymap.set("n", "<leader>fL", "<cmd>FzfLua blines<cr>", { desc = "Find buffer lines" })
      vim.keymap.set("n", "<leader>ft", "<cmd>FzfLua tags<cr>", { desc = "Find tags" })
      vim.keymap.set("n", "<leader>fh", "<cmd>FzfLua help_tags<cr>", { desc = "Find help tags" })
      vim.keymap.set("n", "<leader>fc", "<cmd>FzfLua commands<cr>", { desc = "Find commands" })
      
      vim.keymap.set("n", "<leader>gc", "<cmd>FzfLua git_commits<cr>", { desc = "Git commits" })
      vim.keymap.set("n", "<leader>gs", "<cmd>FzfLua git_status<cr>", { desc = "Git status" })

      vim.keymap.set("n", "<leader>dc", "<cmd>FzfLua dap_commands<cr>", { desc = "DAP commands" })
      vim.keymap.set("n", "<leader>db", "<cmd>FzfLua dap_breakpoints<cr>", { desc = "DAP breakpoints" })
  end
}