vim.api.nvim_set_keymap('', '<C-S-V>', '"+P', { noremap = true, silent = true })
vim.api.nvim_set_keymap('!', '<C-S-V>', '<Cmd>:set paste<CR><C-R>+<Cmd>:set nopaste<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('t', '<C-S-V>', '<C-R>+', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', '<C-S-V>', '<C-R>+', { noremap = true, silent = true })

local terminal = vim.api.nvim_create_augroup('custom-terminal', { clear = true })
vim.api.nvim_create_autocmd('TermOpen', {
  group = terminal,
  callback = function()
    vim.cmd.startinsert()
    vim.opt_local.number = false
  end,
})
vim.api.nvim_create_autocmd('TermEnter', {
  group = terminal,
  callback = function() vim.opt_local.signcolumn = 'no' end,
})

vim.o.laststatus = 3
