vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking text',
  group = vim.api.nvim_create_augroup('nvim-basic-highlight-yank', { clear = true }),
  callback = function() vim.hl.hl_op() end,
})
