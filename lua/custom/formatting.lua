local M = {}

function M.setup(opts)
  opts.formatters_by_ft = vim.tbl_extend('force', opts.formatters_by_ft, {
    lua = { 'stylua' },
    javascriptreact = { 'prettier' },
    typescript = { 'prettier' },
    javascript = { 'prettier' },
    json = { 'prettier' },
    python = { 'ruff' },
  })

  local format_on_save = {
    lua = true,
    javascriptreact = true,
    typescript = true,
    javascript = true,
    json = true,
  }
  opts.format_on_save = function(bufnr)
    if format_on_save[vim.bo[bufnr].filetype] then return { timeout_ms = 500 } end
  end

  require('conform').setup(opts)
end

return M
