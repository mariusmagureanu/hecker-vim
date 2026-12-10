-- Only the active theme (see lazy.lua) loads at startup. The others are
-- `lazy = true`: they load on `:colorscheme <name>` and still show up in the
-- colorscheme picker.
return {
  {
    "wtfox/luna.nvim",
    main = "luna",
    lazy = true,
    opts = {},
  },
  { "Shatur/neovim-ayu", lazy = true },
  { "bluz71/vim-moonfly-colors", name = "moonfly", lazy = true },
  {
    "everviolet/nvim",
    name = "evergarden",
    main = "evergarden",
    lazy = true,
    opts = {
      theme = {
        variant = "fall", -- 'winter'|'fall'|'spring'|'summer'
        accent = "green",
      },
      editor = {
        transparent_background = false,
        sign = { color = "none" },
        float = {
          color = "mantle",
          solid_border = false,
        },
        completion = {
          color = "surface0",
        },
      },
    },
  },
  {
    "thesimonho/kanagawa-paper.nvim",
    main = "kanagawa-paper", -- the repo also ships a lualine module, so lazy.nvim cannot guess
    lazy = false,
    priority = 1000,
    opts = {},
  },

  {
    "vague-theme/vague.nvim",
    lazy = true,
    opts = {},
  },
}
