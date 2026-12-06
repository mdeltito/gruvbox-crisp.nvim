# gruvbox-crisp.nvim

A Neovim port of the **Gruvbox Crisp Highest Contrast** theme for
[Zed](https://github.com/comphy-lab/comphy-zed-themes): gruvbox's bright accents
on a pure black background with white text. It also includes matching themes for
[Rex](https://www.superlogical.com/rex) (or Ghostty), the fish shell and
[glow](https://github.com/charmbracelet/glow).

It is built on [gruvbox.nvim](https://github.com/ellisonleao/gruvbox.nvim). The
gruvbox palette is swapped for Zed's backgrounds and greys, and every highlight
whose color differs from Zed's is overridden. gruvbox.nvim's support for other
plugins (blink.cmp, snacks, gitsigns, mini, telescope, …) is kept.

## Install

### LazyVim

```lua
-- lua/plugins/colorscheme.lua
return {
  { "mdeltito/gruvbox-crisp.nvim" },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "gruvbox-crisp-highest-contrast" },
  },
}
```

### lazy.nvim

```lua
{
  "mdeltito/gruvbox-crisp.nvim",
  config = function()
    vim.cmd.colorscheme("gruvbox-crisp-highest-contrast")
  end,
}
```

The repository's `lazy.lua` adds `gruvbox.nvim` as a dependency and sets
`lazy = false, priority = 1000`, so you don't need to list either yourself.

### lualine

lualine's `auto` theme (LazyVim's default) loads the matching statusline theme
automatically. To set it yourself, use `theme = "gruvbox-crisp-highest-contrast"`.

## Extras

The files in `extras/` are generated from the same palette as the Neovim theme.

| Tool | File | Install |
| --- | --- | --- |
| Rex (macOS) | `extras/rex/Gruvbox Crisp Highest Contrast` | Settings > Themes > Import Theme, or with Remote Control on: `rex do client.theme.import path="$PWD/extras/rex/Gruvbox Crisp Highest Contrast"` |
| Rex (iOS) | same file | Settings > Themes > Custom Themes > import, or paste the file's contents |
| Ghostty | same file | Copy it to `~/.config/ghostty/themes/`, then set `theme = Gruvbox Crisp Highest Contrast` |
| fish ≥ 3.4 | `extras/fish/gruvbox-crisp-highest-contrast.theme` | Copy it to `~/.config/fish/themes/`, then add `fish_config theme choose gruvbox-crisp-highest-contrast` to `config.fish` |
| glow | `extras/glow/gruvbox-crisp-highest-contrast.json` | `glow -s path/to/gruvbox-crisp-highest-contrast.json`, or set `style:` to that path in glow's config file (`glow config` opens it) |

## How the port works

- Every color is in `lua/gruvbox_crisp/init.lua`, tagged with its Zed key.
- Neovim, Ghostty and fish can't draw transparency. Zed's `#rrggbbaa` colors are
  blended onto the background they appear on.
- Zed uses font weights from 400 to 700, but terminals only have normal and bold.
  Weight 700 is bold; everything lighter is normal.
- glow draws code blocks with 256 colors only (chroma's `terminal256` formatter,
  which glow doesn't let you change), so code colors are approximate there. Blue
  and aqua look the same in glow code blocks. Everything else in glow uses the
  exact colors.
- Zed has no equivalent for some things, such as statusline mode colors, shell flags
  and fish prompt segments. Those use Zed's accent colors, and each choice is
  commented where it is made.

## Development

After changing the palette, regenerate the extras:

```sh
nvim -l scripts/build-extras.lua          # rewrite extras/
nvim -l scripts/build-extras.lua --check  # exit 1 if extras/ is out of date
```

## License

MIT. Colors come from comphy-lab/comphy-zed-themes (MIT, © 2024 Vatsal Sanjay).
See [LICENSE](LICENSE).
