local aliases = {
  W = 'w',
  Q = 'q',
  Wq = 'wq',
  WQ = 'wq',
  Wa = 'wa',
  WA = 'wa',
  Qa = 'qa',
  QA = 'qa',
  Wqa = 'wqa',
  WQa = 'wqa',
  WQA = 'wqa',
  X = 'x',
}

for alias, cmd in pairs(aliases) do
  vim.api.nvim_create_user_command(alias, cmd .. '<bang>', {
    bang = true,
    desc = 'Alias for :' .. cmd,
  })
end
