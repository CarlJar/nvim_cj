vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.smartindent = true

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true
vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.clipboard = "unnamedplus"

vim.opt.completeopt = { "menu", "menuone", "noselect" }

vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "markdown",
    "text",
    "gitcommit",
    "tex",
    "plaintex",
  },
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.spelllang = { "de", "en_us" }
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
  end,
})

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<cr>", {
  desc = "Suchmarkierungen entfernen",
})

vim.keymap.set("n", "<leader>us", function()
  vim.opt.spell = not vim.opt.spell:get()

end, {
  desc = "Rechtschreibprüfung umschalten",
})


local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins", {
  rocks = {
    enabled = false,
  },
})
vim.cmd.colorscheme("catppuccin")

vim.lsp.enable("pyright")
