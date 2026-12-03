return {
  'zbirenbaum/copilot.lua',
  config = function()
    require('copilot').setup {
      server = {
        type = 'binary',
      },
      filetypes = {
        markdown = true,
        sh = function()
          if string.match(vim.fs.basename(vim.api.nvim_buf_get_name(0)), '^%.env.*') then
            return false
          end
          return true
        end,
      },
    }
  end,
}
