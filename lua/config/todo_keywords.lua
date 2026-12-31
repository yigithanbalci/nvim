-- Keywords for todo comments, shared by:
--   plugins/util/todo-comments.lua: highlighting, search and jumping
--   plugins/coding/blinkcmp.lua: a snippet for each keyword
local M = {}

-- Group (sets the color and icon) = other keywords in that group, same as todo-comments.nvim's defaults
M.groups = {
  TODO = {},
  NOTE = { "INFO" },
  FIX = { "FIXME", "BUG", "FIXIT", "ISSUE" },
  WARN = { "WARNING", "XXX" },
  HACK = {},
  PERF = { "OPTIM", "PERFORMANCE", "OPTIMIZE" },
  TEST = { "TESTING", "PASSED", "FAILED" },
}

-- { "TODO" } -> { "TODO", "todo", "Todo" }
function M.with_cases(keywords)
  local ret = {}
  for _, kw in ipairs(keywords) do
    vim.list_extend(ret, { kw, kw:lower(), kw:sub(1, 1) .. kw:sub(2):lower() })
  end
  return ret
end

-- Every keyword in uppercase, sorted
function M.all()
  local ret = {}
  for group, others in pairs(M.groups) do
    ret[#ret + 1] = group
    vim.list_extend(ret, others)
  end
  table.sort(ret)
  return ret
end

return M
