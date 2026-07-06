return {
  {
    "gbprod/yanky.nvim",
    event = "VeryLazy",
    opts = {
      ring = {
        history_length = 100,
        storage = "shada",
        sync_with_numbered_registers = true,
      },
    },
    keys = {
      { "p", "<Plug>(YankyPutAfter)" },
      { "P", "<Plug>(YankyPutBefore)" },

      { "<C-p>", "<Plug>(YankyPreviousEntry)" },
      { "<C-n>", "<Plug>(YankyNextEntry)" },

      {
        "<leader>fy",
        "<cmd>YankyRingHistory<CR>",
        desc = "Yank History",
      },
    },
  },
}
