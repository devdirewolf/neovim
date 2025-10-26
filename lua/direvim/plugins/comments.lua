return {
  "numToStr/Comment.nvim",
  config = function()
    require("Comment").setup({
      toggler = {
        line = "<leader>/", -- Toggle line comment
        block = "<leader>?", -- Toggle block comment
      },
      opleader = {
        line = "<leader>/", -- Line comment operator (for motions)
        block = "<leader>?", -- Block comment operator
      },
    })
  end
}
