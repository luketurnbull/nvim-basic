local gh = require('config.pack').gh

vim.g.rustaceanvim = {
  server = {
    cmd = function()
      local mason_registry = require 'mason-registry'
      if mason_registry.is_installed 'rust-analyzer' then
        local package = mason_registry.get_package 'rust-analyzer'
        local receipt = package:get_receipt():get()
        local binary = receipt.links and receipt.links.bin and receipt.links.bin['rust-analyzer']
        return { ('%s/%s'):format(package:get_install_path(), binary or 'rust-analyzer') }
      end

      return { 'rust-analyzer' }
    end,
  },
}

vim.pack.add { { src = gh 'mrcjkb/rustaceanvim', version = vim.version.range '^9' } }
