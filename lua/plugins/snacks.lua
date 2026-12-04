---@type LazySpec
return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {},
  keys = {
    { "<Leader>nz", function() Snacks.zen.zoom() end, desc = "Toggle zoom" },
  },
}
