-- leader key
vim.g.mapleader = " "

-- window splitting and navigating
vim.keymap.set("n", "<leader>sv",
    function()
        vim.cmd("vsplit")
        local buf = vim.api.nvim_create_buf(false, true)
        vim.api.nvim_win_set_buf(0, buf)
    end
)

vim.keymap.set("n", "<leader>sh",
    function()
        vim.cmd("split")
        local buf = vim.api.nvim_create_buf(false, true)
        vim.api.nvim_win_set_buf(0, buf)
    end
)

vim.keymap.set("n", "<leader>sh", ":split<CR>")
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-l>", "<C-w>l")

-- page up/down and search centering
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- auto format
vim.keymap.set("n", "<leader>f", function()
    vim.lsp.buf.format({ async = true })
end, { desc = "Format buffer" })

-- tabs
vim.keymap.set("n", "<Tab>", ">>")
vim.keymap.set("n", "<S-Tab>", "<<")
vim.keymap.set("i", "<S-Tab>", "<C-o><<")
vim.keymap.set("v", "<S-Tab>", "<gv")
vim.keymap.set("v", "<Tab>", ">gv")

-- move line up/down
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==")
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==")
vim.keymap.set("i", "<A-k>", "<Esc>:m .-2<CR>==gi")
vim.keymap.set("i", "<A-j>", "<Esc>:m .+1<CR>==gi")
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv")
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv")

-- no recording
vim.keymap.set("v", "Q", "<nop>")
vim.keymap.set("v", "q", "<nop>")
vim.keymap.set("n", "Q", "<nop>")
vim.keymap.set("n", "q", "<nop>")

-- hex
vim.keymap.set("n", "<leader>vh", ":%!xxd<CR>");
vim.keymap.set("n", "<leader>vt", ":%!xxd -r<CR>");

-- replace all whole-word instances of a word in the file: :%s/\<\(WORDA\)\>/WORDB/g
vim.keymap.set("n", "<leader>rw", function()
    local from = vim.fn.input("Replace: ", vim.fn.expand("<cword>"))
    if from == "" then return end
    local to = vim.fn.input("Replace '" .. from .. "' with: ")
    from = vim.fn.escape(from, [[\/.*$^~[]])
    to = vim.fn.escape(to, [[\/&~]])
    vim.cmd("%s/\\<\\(" .. from .. "\\)\\>/" .. to .. "/ge")
end, { desc = "Replace all instances of word in file" })
