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

vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    -- on_yank was renamed to hl_op in Neovim 0.13 and is deprecated there
    (vim.hl.hl_op or vim.hl.on_yank)({ timeout = 200 })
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
