local todo = require("config.todo_keywords")

-- The plugin only knows the exact spellings it is given, so add lowercase and Pascalcase as well
local keywords = {}
for group, others in pairs(todo.groups) do
  keywords[group] = { alt = todo.with_cases(vim.list_extend({ group }, others)) }
end

local keys = {}
if _G.yeet.search == "snacks" then
  -- Same as LazyVim's, but with all the cases
  keys = {
    {
      "<leader>sT",
      function()
        Snacks.picker.todo_comments({ keywords = todo.with_cases({ "TODO", "FIX", "FIXME" }) })
      end,
      desc = "Todo/Fix/Fixme",
    },
  }
end

return {
  {
    "folke/todo-comments.nvim",
    keys = keys,
    opts = {
      keywords = keywords,
      -- NOTE: both patterns match a keyword at the start of a comment, followed by one of these:
      --   a colon, like in this note
      --   brackets and a colon, the common KEYWORD(context): form. My snippets in blinkcmp.lua write this
      --   anything that ends with a date and a colon, which is what my snippets wrote before
      -- Without these limits, lowercase words like test, fix or note would match in normal sentences.
      highlight = {
        -- vim regex (very magic). Start of a comment: first word of the line, or after a comment marker
        -- The outer ( ) returns the keyword up to the colon, e.g. "bug:" and not only "bug". The plugin
        -- looks for the first place on the line with that text, and in `debug(x) -- bug: y` a plain "bug"
        -- is found inside debug, so the comment was not highlighted. It also colors all of TODO(name):
        pattern = [[%(^\W*|.*%(--|//|#|;|\*)\s*)(<(KEYWORDS)>%(\s*%(\([^)]*\))?\s*:|[^:]*\d+-\d+-\d+\s*:))]],
      },
      search = {
        -- ripgrep regex. It also reads code, so the comment marker is required here
        pattern = [[(?:--|//|#|;|\*)\s*\b(KEYWORDS)\b(?:\s*(?:\([^)]*\))?\s*:|[^:]*\d+-\d+-\d+\s*:)]],
      },
    },
  },
}
