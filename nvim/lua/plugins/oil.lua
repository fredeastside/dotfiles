return {
  'stevearc/oil.nvim',
  ---@module 'oil'
  ---@type oil.SetupOpts
  opts = {
    -- Disable oil's <C-hjkl> defaults so they fall through to the global
    -- smart-splits maps (split/pane navigation) inside the oil buffer.
    keymaps = {
      ['<C-h>'] = false,
      ['<C-l>'] = false,
      ['<C-j>'] = false,
      ['<C-k>'] = false,
    },
  },
  -- Optional dependencies
  -- dependencies = { { 'echasnovski/mini.icons', opts = {} } },
  dependencies = { 'nvim-tree/nvim-web-devicons' }, -- use if prefer nvim-web-devicons
  vim.keymap.set('n', '-', '<CMD>Oil<CR>', { desc = 'Open parent directory' }),
}
