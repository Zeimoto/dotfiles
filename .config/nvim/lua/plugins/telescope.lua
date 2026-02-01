return {
  {
    'nvim-telescope/telescope.nvim', tag = '0.1.8',
    dependencies = {
      'nvim-lua/plenary.nvim'
    },
    config = function()
      --Load builtin modules from telescope
      local builtin = require("telescope.builtin")
      --Map Control+P to use fuzzyfind function to find files in projects 
      vim.keymap.set('n', '<leader>p', builtin.find_files, {})
      --Map live grep which allows to grep throughout our projects
      vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})

    end
  },
  {
    'nvim-telescope/telescope-ui-select.nvim',
    config = function()
      require("telescope").setup({
        extesions = {
          ["ui-select"] = {
            require("telescope.themes").get_dropdown{
            }
          }
        }
      }) 
      require("telescope").load_extension("ui-select")
    end
  },
}
