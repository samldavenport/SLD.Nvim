vim.lsp.log.set_level("ERROR")

local errors_only = { severity = { min = vim.diagnostic.severity.ERROR } }

vim.diagnostic.config({
    virtual_text     = errors_only,
    signs            = errors_only,
    underline        = errors_only,
    update_in_insert = false,
    severity_sort    = true,
    float = {
        border = "rounded",
        source = "if_many",
    },
})
