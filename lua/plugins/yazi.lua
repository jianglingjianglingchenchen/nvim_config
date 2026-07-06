return {
  {
    "mikavilpas/yazi.nvim",
    keys = {
      {
        "<leader>e",
        "<cmd>Yazi<CR>",
        desc = "Yazi (current file)",
      },
      {
        "<leader>E",
        "<cmd>Yazi cwd<CR>",
        desc = "Yazi (cwd)",
      },
      {
        "<leader>fe",
        "<cmd>Yazi<CR>",
        desc = "Yazi (current file)",
      },
      {
        "<leader>fE",
        "<cmd>Yazi cwd<CR>",
        desc = "Yazi (cwd)",
      },
    },
    opts = {
      open_for_directories = true,
    },
    init = function()
      vim.g.loaded_netrwPlugin = 1
      vim.api.nvim_create_autocmd("User", {
        pattern = "VeryLazy",
        callback = function()
          vim.schedule(function()
            vim.keymap.set("n", "<leader>e", "<cmd>Yazi<cr>", { desc = "Yazi (current file)" })
            vim.keymap.set("n", "<leader>E", "<cmd>Yazi cwd<cr>", { desc = "Yazi (cwd)" })
            vim.keymap.set("n", "<leader>fe", "<cmd>Yazi<cr>", { desc = "Yazi (current file)" })
            vim.keymap.set("n", "<leader>fE", "<cmd>Yazi cwd<cr>", { desc = "Yazi (cwd)" })
          end)
        end,
      })
    end,
  },
}
