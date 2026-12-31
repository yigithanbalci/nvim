if not _G.yeet.plugins.coding.blink.enabled then
  return {}
end
return {
  {
    "saghen/blink.cmp",
    opts = function(_, opts)
      local ls = require("luasnip")
      local s = ls.snippet
      local t = ls.text_node
      local f = ls.function_node

      -- get Git username
      local function git_username()
        local handle = io.popen("git config user.name")
        if handle then
          local result = handle:read("*a")
          handle:close()
          return result:gsub("\n", "")
        end
        return "unknown"
      end

      -- get current date
      local function current_date()
        return os.date("%Y-%m-%d")
      end

      -- get line comment string for current filetype
      local function line_comment()
        local commentstring = vim.bo.commentstring
        if commentstring == "" then
          return "// " -- fallback
        end
        return commentstring:gsub("%%s", "")
      end

      -- A snippet for each todo comment keyword: todo -> "-- TODO(<git username> <date>): "
      local snippets = {}
      for _, keyword in ipairs(require("config.todo_keywords").all()) do
        table.insert(
          snippets,
          s(keyword:lower(), {
            f(line_comment, {}), -- dynamic comment prefix
            t(keyword .. "("),
            f(git_username, {}),
            t(" "),
            f(current_date, {}),
            t("): "),
          })
        )
      end
      ls.add_snippets("all", snippets)

      return opts
    end,
  },
}
