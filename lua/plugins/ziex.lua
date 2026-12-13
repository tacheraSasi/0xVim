-- Ziex: .zx/.mdzx syntax, LSP, and file icons.
-- The Neovim package lives in the repo's ide/neovim directory, so load that
-- directory explicitly before requiring the module.
return {
  'ziex-dev/ziex',
  dependencies = {
    'nvim-treesitter/nvim-treesitter',
    'nvim-tree/nvim-web-devicons',
  },
  lazy = false,
  config = function(plugin)
    vim.opt.runtimepath:prepend(plugin.dir .. '/ide/neovim')
    vim.cmd('runtime! plugin/zx.lua')
    require('zx').setup {
      zls_settings = { inlay_hints_show_builtin = true },
    }
  end,
}
