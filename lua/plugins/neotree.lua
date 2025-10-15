-- --------------------------  neo-tree (file explorer like)  -----------------------------
return{
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons", -- optional, but recommended
    },
    lazy = false, -- neo-tree will lazily load itself,
    config= function()
      require('neo-tree').setup({
  -- options go here
      })
      vim.keymap.set('n','<leader>e',':Neotree filesystem toggle reveal left<CR>',{desc ='Neotree filesys toggle'}) 
    end
 
} 
}
