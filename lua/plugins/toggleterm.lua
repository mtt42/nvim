return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        shading_factor = "0",
        direction = "float",
        float_opts = {
          border = "curved",
        },
      })

      -- Set key mappings for ToggleTerm
      vim.api.nvim_set_keymap("t", "<c-t>", '<Cmd>exe v:count1 .. "ToggleTerm"<CR>', { noremap = true, silent = true })
      vim.api.nvim_set_keymap("n", "<c-t>", '<Cmd>exe v:count1 .. "ToggleTerm"<CR>', { noremap = true, silent = true })
      vim.api.nvim_set_keymap(
        "i",
        "<c-t>",
        '<Esc><Cmd>exe v:count1 .. "ToggleTerm"<CR>',
        { noremap = true, silent = true }
      )

      -- Set autocmd for TermEnter event
      vim.cmd([[
        autocmd TermEnter term://*toggleterm#* tnoremap <silent><c-t> <Cmd>exe v:count1 .. "ToggleTerm"<CR>
      ]])
    end,
  },
}
