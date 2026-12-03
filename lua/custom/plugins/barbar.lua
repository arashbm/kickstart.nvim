vim.g.barbar_auto_setup = false

vim.pack.add {
  'https://github.com/romgrk/barbar.nvim',
}

require('barbar').setup {
  -- animation = true,
  -- insert_at_start = true,
}

if vim.g.neovide then
  vim.keymap.set({ 'n', 'v' }, '<C-Tab>', '<Cmd>BufferNext<CR>', { silent = true })
  vim.keymap.set({ 'n', 'v' }, '<C-S-Tab>', '<Cmd>BufferPrevious<CR>', { silent = true })
end
