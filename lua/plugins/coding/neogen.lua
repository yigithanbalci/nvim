if not _G.yeet.plugins.coding.neogen.enabled then
  return {}
end
-- Neogen, generates documentation comments with <leader>cn
-- NOTE: LazyVim's neogen extra does the setup, enabled by coding.neogen in plugins/config.lua through
-- MAPS in plugins/spec.lua. This file only adds custom overrides, they are merged with the extra.
return {
  { "danymat/neogen" },
}
