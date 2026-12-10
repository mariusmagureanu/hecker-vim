local opt = vim.opt

-- Decrease update time
opt.updatetime = 250
opt.timeoutlen = 500

opt.number = true

opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true

-- line wrapping
opt.wrap = true

-- search settings
opt.ignorecase = true
opt.smartcase = true

opt.cursorline = true

opt.background = "dark"
opt.signcolumn = "yes"

opt.clipboard:append("unnamedplus")

opt.splitright = true
opt.splitbelow = true

opt.undofile = true
opt.scrolloff = 8

-- Disable netrw (using snacks explorer)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.diagnostic.config({
  virtual_text = true,
  underline = true,
  update_in_insert = false,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = " ",
      [vim.diagnostic.severity.WARN] = " ",
      [vim.diagnostic.severity.HINT] = "☭ ",
      [vim.diagnostic.severity.INFO] = " ",
    },
  },
})

vim.lsp.log.set_level("error")

-- Treat "-" as a word character only in filetypes where identifiers contain it
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "css", "scss", "html", "yaml", "sh", "bash", "terraform", "hcl", "dockerfile" },
  callback = function()
    vim.opt_local.iskeyword:append("-")
  end,
})

-- Format on save. When none-ls provides a formatter, use only that one so it
-- does not run on top of the language server's own formatter.
vim.api.nvim_create_autocmd("BufWritePre", {
  callback = function(args)
    local null_ls = vim.lsp.get_clients({ bufnr = args.buf, name = "null-ls", method = "textDocument/formatting" })
    vim.lsp.buf.format({
      bufnr = args.buf,
      async = false,
      filter = #null_ls > 0 and function(client)
        return client.name == "null-ls"
      end or nil,
    })
  end,
})

vim.keymap.set("n", "<leader>ca", function()
  vim.lsp.buf.code_action()
end, { desc = "Code action" })

-- Neovim detects an empty *.tf file as "tf" (a different language) until it has
-- terraform content, so the terraform LSP would not attach to new files.
vim.filetype.add({
  extension = {
    tf = "terraform",
    tfvars = "terraform-vars",
  },
})
