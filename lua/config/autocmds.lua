-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
--
--
-- 创建一个专用于 LeetCode C++ 模板的自动命令组，方便统一管理和清理。
local group = vim.api.nvim_create_augroup("LeetCodeTemplate", {
  clear = true,
})

-- 新建 LeetCode C++ 题解文件时自动写入的基础代码模板。
local leetcode_template = {
  "#include <algorithm>",
  "#include <iostream>",
  "#include <queue>",
  "#include <stack>",
  "#include <string>",
  "#include <unordered_map>",
  "#include <unordered_set>",
  "#include <vector>",
  "",
  "using namespace std;",
  "",
  "class Solution {",
  "public:",
  "  ",
  "};",
  "",
  "int main() {",
  "  Solution solution;",
  "",
  "  ",
  "",
  "  return 0;",
  "}",
}

-- 在 leetcode-hot-100-cpp 目录下新建 .cpp 文件时，写入模板并把光标放到 class Solution 的 public 区域。
vim.api.nvim_create_autocmd("BufNewFile", {
  group = group,
  pattern = "*/leetcode-hot-100-cpp/*.cpp",
  callback = function()
    vim.api.nvim_buf_set_lines(0, 0, -1, false, leetcode_template)
    vim.api.nvim_win_set_cursor(0, { 14, 2 })
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true -- 开启软折行（屏幕边缘自动换行）
    vim.opt_local.linebreak = true -- 避免在单词或中文标点中间折断
    vim.opt_local.conceallevel = 2 -- 隐藏 Markdown 标记（例如隐藏链接的 URL 仅显示文本，隐藏 ** 等）
    vim.opt_local.spell = false -- 关闭英文拼写检查的红波浪线（根据个人喜好决定）
  end,
})
