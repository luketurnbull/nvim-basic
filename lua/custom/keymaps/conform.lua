local M = {}

function M.setup()
  vim.keymap.set({ 'n', 'v' }, '<leader>fm', function() require('conform').format { async = true } end, { desc = 'Format buffer' })
end

return M
