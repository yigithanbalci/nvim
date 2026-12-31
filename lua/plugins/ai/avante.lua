if not _G.yeet.plugins.ai.avante.enabled then
  return {}
end
-- NOTE: LazyVim's avante extra does the setup, enabled by ai.avante in plugins/config.lua through MAPS in
-- plugins/spec.lua. This file only adds custom overrides, they are merged with the extra.
-- To change the model, set it under providers.openai, Avante has its own default.
return {
  {
    "yetone/avante.nvim",
    opts = { provider = "openai" },
    keys = {
      { "<leader>ac", false }, -- claudecode.nvim owns <leader>ac, use :AvanteChat
    },
  },
}
