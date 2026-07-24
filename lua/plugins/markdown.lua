return {
  -- 关闭 nvim-lint 对 markdown 的语法检查
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters_by_ft = {
        markdown = {}, -- 将其设置为空列表，直接停用检查
      },
    },
  },
}
