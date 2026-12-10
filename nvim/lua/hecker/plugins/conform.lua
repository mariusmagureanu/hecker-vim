return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      go = { "gofmt" },
      python = { "black" },
      sh = { "shfmt" },
      bash = { "shfmt" },
      yaml = { "yamlfmt" },
      terraform = { "terraform_fmt" },
      ["terraform-vars"] = { "terraform_fmt" },
      javascript = { "prettier" },
      typescript = { "prettier" },
      json = { "prettier" },
      css = { "prettier" },
      html = { "prettier" },
      markdown = { "prettier" },
    },
    -- Filetypes without a formatter above fall back to the language server
    -- (rust-analyzer, clangd, ...).
    format_on_save = { timeout_ms = 1000, lsp_format = "fallback" },
  },
}
