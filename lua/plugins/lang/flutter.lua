-- NOTE: LazyVim has a Dart extra (lang.dart), but nothing for Flutter itself, so flutter-tools is used here.
-- Don't enable both without checking, each one sets up the Dart language server
if not _G.yeet.plugins.langs.flutter.enabled then
  return {}
elseif _G.yeet.plugins.langs.flutter.config == "flutter-tools" then
  return {
    {
      "nvim-flutter/flutter-tools.nvim",
      lazy = false,
      dependencies = {
        "nvim-lua/plenary.nvim",
      },
      opts = {
        lsp = {
          settings = {
            enableSnippets = true,
          },
        },
      },
    },
  }
end
return {}
