local M = {}

function M.setup()
  vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('custom-lsp-keymaps', { clear = true }),
    callback = function(event)
      local builtin = require 'telescope.builtin'
      local buf = event.buf

      local function map(keys, func, desc, mode) vim.keymap.set(mode or 'n', keys, func, { buffer = buf, desc = 'LSP: ' .. desc }) end

      -- Navigation. Telescope jumps directly for one result and opens a picker for many.
      map('gD', vim.lsp.buf.declaration, 'Go to declaration')
      map('gd', builtin.lsp_definitions, 'Go to definition')
      map('gi', builtin.lsp_implementations, 'Go to implementation')
      map('gr', builtin.lsp_references, 'Go to references')
      map('<leader>D', builtin.lsp_type_definitions, 'Go to type definition')

      -- Actions and diagnostics.
      map('<leader>ra', vim.lsp.buf.rename, 'Rename symbol')
      map('<leader>ca', vim.lsp.buf.code_action, 'Code action', { 'n', 'x' })
      map('<leader>ls', vim.lsp.buf.signature_help, 'Signature help')
      map('<leader>lf', vim.diagnostic.open_float, 'Floating diagnostic')

      -- Workspace folders.
      map('<leader>wa', vim.lsp.buf.add_workspace_folder, 'Add workspace folder')
      map('<leader>wr', vim.lsp.buf.remove_workspace_folder, 'Remove workspace folder')
      map('<leader>wl', function() print(vim.inspect(vim.lsp.buf.list_workspace_folders())) end, 'List workspace folders')

      -- Symbol pickers.
      map('gO', builtin.lsp_document_symbols, 'Document symbols')
      map('gW', builtin.lsp_dynamic_workspace_symbols, 'Workspace symbols')

      local client = vim.lsp.get_client_by_id(event.data.client_id)
      if client and client:supports_method('textDocument/inlayHint', buf) then
        map('<leader>th', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = buf }) end, 'Toggle inlay hints')
      end
    end,
  })
end

return M
