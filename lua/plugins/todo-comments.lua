---@type LazySpec
return {
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      keywords = {
        SAFETY = {
          icon = "󰒡",
          color = "#edb900",
        },
      },
    },
  },
}
