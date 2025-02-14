return {
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true, -- Enable inline Git blame
      current_line_blame_opts = {
        virt_text = true,
        virt_text_pos = "eol", -- Display blame at the end of the line
        delay = 100, -- Delay before blame appears (in ms)
        ignore_whitespace = false, -- Include blame even for whitespace-only changes
      },
      current_line_blame_formatter = '<author>, <author_time:%Y-%m-%d> - <summary>',
    },
  },
}
