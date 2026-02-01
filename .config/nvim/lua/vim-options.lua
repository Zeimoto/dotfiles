vim.cmd("set termguicolors")
vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.opt.number = true
vim.opt.relativenumber = true
-- set the space as "leader"
vim.g.mapleader = " "

-- fold code by setting manual folds usgin zf%, looks for brackets for example to collapse
vim.o.foldmethod = 'manual'
-- vim.o.foldexpr = 'nvim_treesitter#foldexpr()'


-- Better identation in visual mode
vim.keymap.set("v", ">", ">gv", {desc = "Indent right and reselect"})
vim.keymap.set("v", "<", "<gv", {desc = "Indent left and reselect"})

-- identation with <tab>
vim.keymap.set("v", "<tab>", ">gv", {desc = "indent right and reselect"})
vim.keymap.set("v", "<s-tab>", "<gv", {desc = "indent left and reselect"})

-- Move lines up/down
vim.keymap.set("n", "<A-j>", ":m +1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-k>", ":m -2<CR>==", { desc = "Move line up" })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-k>", ":m '>-2<CR>gv=gv", { desc = "Move selection up" })

-- Remove any existing { or } mapping

-- Re‑set it to a simple pass‑through

-- curly braces using 
