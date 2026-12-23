vim.opt.guicursor = "i:block"
vim.opt.termguicolors = vim.env.TERM_PROGRAM ~= "Apple_Terminal"

vim.opt.nu = true
vim.opt.relativenumber = false

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.linespace = 2

vim.opt.smartindent = true
vim.opt.wrap = false

vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.smartcase = true
vim.opt.ignorecase = true
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

vim.opt.backspace = "indent,eol,start"

vim.opt.showcmd = true
vim.opt.showmode = false
vim.opt.wildmenu = true

vim.opt.colorcolumn = "80,100,120"
vim.opt.title = true
vim.opt.updatetime = 250
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.g.mapleader = " "
vim.g.maplocalleader = ","

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help TextYankPost`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.hl_op()
  end,
})

vim.api.nvim_create_autocmd('TextPutPost', {
  desc = 'Highlight when pasting text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-put', { clear = true }),
  callback = function()
    vim.hl.hl_op()
  end,
})

vim.api.nvim_create_autocmd("BufReadCmd", {
  pattern = "zipfile://*",
  callback = function(args)
    local zip_uri = args.match:gsub("^zipfile://", "zip://"):gsub("::", "/")
    local existing_buf = vim.fn.bufnr(zip_uri)

    if existing_buf ~= -1 and existing_buf ~= args.buf then
      vim.api.nvim_buf_delete(existing_buf, { force = true })
    end

    vim.api.nvim_buf_set_name(args.buf, zip_uri)
    vim.api.nvim_exec_autocmds("BufReadCmd", {
      buffer = args.buf,
      modeline = false,
    })
  end,
})
