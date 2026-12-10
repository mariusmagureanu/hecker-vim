return {

  { "HiPhish/rainbow-delimiters.nvim" },

  { --* Makes hover window prettier *--
    "Fildo7525/pretty_hover",
    opts = {},
    keys = {
      {
        "K",
        function()
          require("pretty_hover").hover()
        end,
        desc = "Hover",
      },
    },
  },

  { --* Beautiful markdown previewer *--
    "OXY2DEV/markview.nvim",
    lazy = false, -- markview lazy-loads itself
    opts = { -- Do not render text on the line you are on
      preview = {
        hybrid_modes = { "n" },
        callbacks = {
          on_enable = function(_, win)
            vim.wo[win].conceallevel = 2
            vim.wo[win].concealcursor = "c"
          end,
        },
      },
    },
  },

  { --* toggle booleans, increment date & months via <C-a> & <C-x> *--
    "nat-418/boole.nvim",
    keys = { "<C-a>", "<C-x>" },
    opts = { mappings = { increment = "<C-a>", decrement = "<C-x>" } },
  },
  {
    "lewis6991/gitsigns.nvim",
    lazy = false,
    opts = {
      current_line_blame = true,
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local function map(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
        end
        map("]h", function()
          gs.nav_hunk("next")
        end, "Next hunk")
        map("[h", function()
          gs.nav_hunk("prev")
        end, "Previous hunk")
        map("<leader>hs", gs.stage_hunk, "Stage/unstage hunk")
        map("<leader>hr", gs.reset_hunk, "Reset hunk")
        map("<leader>hp", gs.preview_hunk, "Preview hunk")
        map("<leader>hb", function()
          gs.blame_line({ full = true })
        end, "Blame line")
        map("<leader>hB", gs.toggle_current_line_blame, "Toggle inline blame")
      end,
    },
  },
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = true,
  },

  {
    "preservim/tagbar",
  },
  {
    "kylechui/nvim-surround",
    version = "*",
    event = "VeryLazy",
    config = function()
      require("nvim-surround").setup({})
    end,
  },
}
