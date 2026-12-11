-- personal configs
vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

-- moving between splits
vim.keymap.set("n", "<C-j>", "<C-w><C-j>")
vim.keymap.set("n", "<C-k>", "<C-w><C-k>")
vim.keymap.set("n", "<C-l>", "<C-w><C-l>")
vim.keymap.set("n", "<C-h>", "<C-w><C-h>")

-- move selected lines up/down in visual mode
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- buffers
vim.keymap.set("n", "<leader>ca", function()
    local abs_path = vim.api.nvim_buf_get_name(0)
    if abs_path == "" then return end
    vim.fn.setreg("+", abs_path)
    vim.notify("Copied absolute path: " .. abs_path, vim.log.levels.INFO)
end, { desc = "Copy absolute file path to clipboard" })
vim.keymap.set("n", "<leader>cp", function()
    local rel_path = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":.")
    if rel_path == "" then return end
    vim.fn.setreg("+", rel_path)
    vim.notify("Copied relative path: " .. rel_path, vim.log.levels.INFO)
end, { desc = "Copy relative file path to clipboard" })
vim.keymap.set("n", "<leader>da", ':silent! execute "%bd|e#|bd#"<CR>')
vim.keymap.set("n", "<leader>ls", ':ls<CR>')
-- end buffers
vim.keymap.set("n", "<leader>f", vim.lsp.buf.format)

-- toggle line wrapping in the current window
vim.keymap.set("n", "<leader>tw", function()
    vim.wo.wrap = not vim.wo.wrap
    vim.notify("Line wrapping " .. (vim.wo.wrap and "enabled" or "disabled"), vim.log.levels.INFO)
end, { desc = "Toggle line wrapping in current window" })

-- reload config safely (never source a .lua file as vimscript)
vim.keymap.set("n", "<leader><leader>", function()
    for _, mod in pairs(package.loaded) do
        if mod:match("^vini%.") then
            require("plenary.reload").reload_module(mod, true)
        end
    end
    vim.cmd("Lazy load")
end)

-- Terminal shortcuts
vim.keymap.set('t', '<Esc>', "<C-\\><C-n>") -- exit terminal-mode with ESC
vim.keymap.set('n', '<leader>nt', ":edit term://zsh <CR> i") -- nt: new HORIZONTAL terminal entering insert mode
vim.keymap.set('n', '<leader>nvt', ":vsplit term://zsh <CR> i") -- nvt: new VERTICAL terminal entering insert mode

-- search word under cursor / selection with telescope
vim.keymap.set("n", "<leader>s", function()
    require("telescope.builtin").grep_string({ word = true })
end, { desc = "Search word under cursor" })
vim.keymap.set("v", "<leader>s", "y/<C-r>h<CR>cnoiw", { desc = "Search selection" })

-- quickfix list navigation
vim.keymap.set("n", "<leader>qf", "<cmd>cfirst<CR>zz")
vim.keymap.set("n", "[q", "<cmd>cprevious<CR>zz")
vim.keymap.set("n", "]q", "<cmd>cnext<CR>zz")

-- Resize panel
vim.keymap.set('n', '<leader>=', ":resize +5 <CR>") -- nt: new terminal
vim.keymap.set('n', '<leader>-', ":resize -5 <CR>") -- nt: new terminal

