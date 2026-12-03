vim.pack.add {
  'https://github.com/rcarriga/nvim-notify',
}

require('notify').setup {
  merge_duplicates = true,
}

vim.notify = require 'notify'
