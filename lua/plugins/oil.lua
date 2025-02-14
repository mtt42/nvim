return {
  "stevearc/oil.nvim",
  config = function()
    require("oil").setup({
      default_file_explorer = false,
      columns = { "icon" },
      keymaps = {
        ["C-h"] = false,
        ["M-h"] = "actions.select.split",
      },
      view_options = {
        show_hidden = true,
      },

      vim.keymap.set("n", "#", "<CMD>Oil<CR>", { desc = "Open parent directory" }),
    })
  end,
}
