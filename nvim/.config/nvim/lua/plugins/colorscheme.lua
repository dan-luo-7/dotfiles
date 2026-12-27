-- Colorscheme: tokyonight "night" style (ported from previous config).
-- tokyonight ships with LazyVim; we just set the style and make it the default.
return {
  { "folke/tokyonight.nvim", opts = { style = "night" } },
  { "LazyVim/LazyVim", opts = { colorscheme = "tokyonight-night" } },
}
