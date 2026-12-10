local PARSERS = {
  "bash",
  "c",
  "lua",
  "vim",
  "vimdoc",
  "query",
  "markdown",
  "markdown_inline",
  "rust",
  "python",
  "dockerfile",
  "regex",
  "go",
  "hcl",
  "terraform",
  "yaml",
}

-- Targets the nvim-treesitter `main` branch (see lazy-lock.json).
-- Highlighting is no longer a module there, it is started per buffer.
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install(PARSERS)

    -- Start treesitter only when a parser and a base highlights query exist.
    -- Colorscheme plugins ship `after/` queries that would otherwise count, and
    -- a started highlighter with no base query turns regex syntax off and
    -- leaves the buffer uncolored.
    local function has_highlights(lang)
      for _, f in ipairs(vim.api.nvim_get_runtime_file("queries/" .. lang .. "/highlights.scm", true)) do
        if not f:find("/after/", 1, true) then
          return true
        end
      end
      return false
    end

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match)
        if lang and has_highlights(lang) then
          pcall(vim.treesitter.start, args.buf, lang)
        end
      end,
    })
  end,
}
