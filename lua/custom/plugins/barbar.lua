vim.g.barbar_auto_setup = false

vim.pack.add {
  'https://github.com/romgrk/barbar.nvim',
}

require('barbar').setup {
  -- animation = true,
  -- insert_at_start = true,
}
