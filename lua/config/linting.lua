local gh = require('config.pack').gh

vim.pack.add { gh 'mfussenegger/nvim-lint' }

local lint = require 'lint'
lint.linters_by_ft = {
  go = { 'golangcilint' },
  markdown = { 'markdownlint' },
}

vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
  group = vim.api.nvim_create_augroup('nvim-basic-lint', { clear = true }),
  callback = function()
    -- Missing optional linters must not abort buffer autocommands.
    if vim.bo.modifiable then lint.try_lint(nil, { ignore_errors = true }) end
  end,
})
