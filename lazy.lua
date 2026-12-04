-- lazy.nvim package spec: installing this plugin also installs gruvbox.nvim,
-- which the colorscheme is built on.
return {
  "mdeltito/gruvbox-crisp.nvim",
  lazy = false,
  priority = 1000,
  dependencies = { "ellisonleao/gruvbox.nvim" },
}
