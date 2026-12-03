local M = {}

function M.setup(opts)
  vim.pack.add {
    'https://github.com/rafamadriz/friendly-snippets',
    'https://github.com/fang2hou/blink-copilot',
    'https://github.com/zbirenbaum/copilot.lua',
  }
  require('luasnip.loaders.from_vscode').lazy_load()

  require('copilot').setup {
    server = { type = 'binary' },
    suggestion = { enabled = false },
    panel = { enabled = false },
    filetypes = {
      markdown = true,
      sh = function() return not vim.fs.basename(vim.api.nvim_buf_get_name(0)):match '^%.env' end,
    },
  }

  opts.appearance.nerd_font_variant = 'normal'
  for _, source in ipairs { 'buffer', 'copilot' } do
    if not vim.tbl_contains(opts.sources.default, source) then table.insert(opts.sources.default, source) end
  end
  opts.sources.providers = opts.sources.providers or {}
  opts.sources.providers.copilot = {
    name = 'copilot',
    module = 'blink-copilot',
    score_offset = 100,
    async = true,
    opts = { max_completions = 3 },
  }

  require('blink.cmp').setup(opts)
end

return M
