return {
  "esmuellert/codediff.nvim",
  cmd = "CodeDiff",
  opts = {
    diff = {
      layout = "side-by-side",
      disable_inlay_hints = true,
      jump_to_first_change = true,
      cycle_next_hunk = true,
      cycle_next_file = true,
      disable_diagnostics = true,
    },

    explorer = {
      position = "left",
      width = 40,
      view_mode = "tree",
    },

    keymaps = {
      view = {
        quit = "q",
        next_hunk = "]c",
        prev_hunk = "[c",
        next_file = "]f",
        prev_file = "[f",
        toggle_layout = "t",
        toggle_compact = "gc",
      },
    },
  },

  keys = {
    {
      "<leader>gv",
      "<cmd>CodeDiff<cr>",
      desc = "View CodeDiff current changes",
    },
    {
      "<leader>gV",
      "<cmd>CodeDiff HEAD<cr>",
      desc = "View the difference between cur and main",
    },
  },
}
