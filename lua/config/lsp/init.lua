local gh = require('config.pack').gh

vim.pack.add { gh 'j-hui/fidget.nvim' }
require('fidget').setup {}

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('nvim-basic-lsp-keymaps', { clear = true }),
  callback = function(event)
    local builtin = require 'telescope.builtin'
    local buf = event.buf
    local function map(keys, func, desc, mode) vim.keymap.set(mode or 'n', keys, func, { buffer = buf, desc = 'LSP: ' .. desc }) end

    map('gD', vim.lsp.buf.declaration, 'Go to declaration')
    map('gd', builtin.lsp_definitions, 'Go to definition')
    map('gi', builtin.lsp_implementations, 'Go to implementation')
    map('gr', builtin.lsp_references, 'Go to references')
    map('<leader>D', builtin.lsp_type_definitions, 'Go to type definition')

    map('<leader>ra', vim.lsp.buf.rename, 'Rename symbol')
    map('<leader>ca', vim.lsp.buf.code_action, 'Code action', { 'n', 'x' })
    map('<leader>ls', vim.lsp.buf.signature_help, 'Signature help')
    map('<leader>lf', vim.diagnostic.open_float, 'Floating diagnostic')

    map('<leader>wa', vim.lsp.buf.add_workspace_folder, 'Add workspace folder')
    map('<leader>wr', vim.lsp.buf.remove_workspace_folder, 'Remove workspace folder')
    map('<leader>wl', function() print(vim.inspect(vim.lsp.buf.list_workspace_folders())) end, 'List workspace folders')

    map('gO', builtin.lsp_document_symbols, 'Document symbols')
    map('gW', builtin.lsp_dynamic_workspace_symbols, 'Workspace symbols')

    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client:supports_method('textDocument/inlayHint', buf) then
      map('<leader>th', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = buf }) end, 'Toggle inlay hints')
    end
  end,
})

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('nvim-basic-lsp-attach', { clear = true }),
  callback = function(event)
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client:supports_method('textDocument/documentHighlight', event.buf) then
      local highlight_augroup = vim.api.nvim_create_augroup('nvim-basic-lsp-highlight', { clear = false })
      vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.document_highlight,
      })
      vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.clear_references,
      })
      vim.api.nvim_create_autocmd('LspDetach', {
        group = vim.api.nvim_create_augroup('nvim-basic-lsp-detach', { clear = true }),
        callback = function(event2)
          vim.lsp.buf.clear_references()
          vim.api.nvim_clear_autocmds { group = 'nvim-basic-lsp-highlight', buffer = event2.buf }
        end,
      })
    end
  end,
})

vim.pack.add {
  gh 'neovim/nvim-lspconfig',
  gh 'mason-org/mason.nvim',
  gh 'mason-org/mason-lspconfig.nvim',
  gh 'WhoIsSethDaniel/mason-tool-installer.nvim',
}

require('mason').setup {}
require('mason-lspconfig').setup { automatic_enable = false }

local servers = require 'config.lsp.servers'
local ensure_installed = vim.tbl_keys(servers)
vim.list_extend(ensure_installed, {
  'goimports',
  'golangci-lint',
  'markdownlint',
  'rust-analyzer',
})
require('mason-tool-installer').setup { ensure_installed = ensure_installed }

for name, server in pairs(servers) do
  vim.lsp.config(name, server)
  vim.lsp.enable(name)
end
