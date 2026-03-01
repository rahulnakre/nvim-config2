vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require('nvim-tree').setup()

vim.keymap.set('n', '<C-e>', ':NvimTreeFindFileToggle<CR>', { silent = true, noremap = true })

require('nvim-tree').setup({
  view = {
    relativenumber = true, -- or number = true for absolute line numbers
  },
})
