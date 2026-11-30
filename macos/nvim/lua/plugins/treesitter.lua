return {
  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    config = function() 
       require("nvim-treesitter").install { 'java', 'kotlin', 'asm', 'c', 'cpp', 'css', 'dockerfile', 'gitignore', 'json', 'lua', 'nasm', 'make', 'proto', 'sql', 'typst', 'yaml', 'swift' }
    end
  }
}
