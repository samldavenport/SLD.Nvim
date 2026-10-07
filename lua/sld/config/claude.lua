local function open_claude()
    vim.cmd("terminal pwsh.exe -NoLogo -NoExit -Command claude")

    local opts = { buffer = 0, silent = true }

    vim.bo.scrollback = 100000

    -- terminal mode sends every key to claude, so leave it to scroll the buffer
    vim.keymap.set("t", "<PageUp>", [[<C-\><C-n><C-b>]], opts)
    vim.keymap.set("t", "<S-Up>", [[<C-\><C-n><C-y>]], opts)

    -- jump back to the prompt
    vim.keymap.set("n", "<PageDown>", function()
        if vim.fn.line("w$") >= vim.fn.line("$") then
            vim.cmd("startinsert")
        else
            vim.cmd([[execute "normal! \<C-f>"]])
        end
    end, opts)

    vim.cmd("startinsert")
end

vim.keymap.set("n", "<leader>ai", open_claude, {
    desc = "Open Claude",
})
