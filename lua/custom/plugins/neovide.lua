if not vim.g.neovide then return end

vim.g.neovide_refresh_rate_idle = 20
vim.g.neovide_floating_blur = true
vim.g.neovide_floating_blur_amount_x = 2.0
vim.g.neovide_floating_blur_amount_y = 2.0

vim.g.neovide_floating_shadow = true
vim.g.neovide_floating_z_height = 10
vim.g.neovide_light_angle_degrees = 45
vim.g.neovide_light_radius = 5

vim.g.neovide_cursor_animation_length = 0.05

vim.keymap.set({ 'n', 'v' }, '<C-S-C>', '"+y')
vim.keymap.set({ 'n', 'v', 'i', 'c' }, '<F2>', '<Cmd>:enew<CR>', { silent = true })
vim.keymap.set({ 'n', 'v', 'i', 'c' }, '<C-F2>', '<Cmd>:vnew<CR>', { silent = true })
vim.keymap.set({ 'n', 'v', 'i', 'c' }, '<S-F2>', '<Cmd>:new<CR>', { silent = true })
