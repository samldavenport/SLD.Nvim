return {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    dependencies = { "gruvbox-material" },
    ---@module "ibl"
    ---@type ibl.config
    opts = {
        indent = {
            char = "│", -- The vertical separator character
            tab_char = "│",
        },
        scope = {
            enabled = true, -- Highlights the current code block scope
            show_start = true, -- Underline the line that opens the scope
            show_end = false, -- ibl skips closing lines level with the guide, so config below draws it
        },
    },
    config = function(_, opts)
        local hooks = require("ibl.hooks")

        -- Runs on setup and on every colorscheme change. ibl takes the underline
        -- color from this group's fg, so it has to be a color and not a link.
        hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
            local colors = require("gruvbox-material.colors").get(vim.o.background, "hard")
            vim.api.nvim_set_hl(0, "IblScope", { fg = colors.yellow})
        end)

        -- Underline the scope's closing line, from its first character to the end of the scope.
        local ns = vim.api.nvim_create_namespace("sld_ibl_scope_end")

        -- Called on every render, including when the cursor has left all scopes.
        hooks.register(hooks.type.SCOPE_ACTIVE, function(bufnr)
            vim.api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)
            return true
        end)

        hooks.register(hooks.type.SCOPE_HIGHLIGHT, function(_, bufnr, scope, scope_index)
            local start_row, _, end_row, end_col = scope:range()
            local line = vim.api.nvim_buf_get_lines(bufnr, end_row, end_row + 1, false)[1] or ""
            local first_col = #line:match("^%s*")
            if end_row > start_row and end_col > first_col then
                vim.api.nvim_buf_set_extmark(bufnr, ns, end_row, first_col, {
                    end_col = end_col,
                    hl_group = "@ibl.scope.underline.1",
                    priority = 1024,
                    strict = false,
                })
            end
            return scope_index
        end)

        -- ibl only draws guides on a whitespace-only line up to its own length. Extend them
        -- to the deeper of the surrounding lines, the same as it does for empty lines.
        local indent_width = function(bufnr, row, step)
            local count = vim.api.nvim_buf_line_count(bufnr)
            row = row + step
            while row >= 0 and row < count do
                local line = vim.api.nvim_buf_get_lines(bufnr, row, row + 1, false)[1]
                if line:find("%S") then
                    return vim.fn.strdisplaywidth(line:match("^%s*"))
                end
                row = row + step
            end
            return 0
        end

        hooks.register(hooks.type.WHITESPACE, function(_, bufnr, row, whitespace_tbl)
            local line = vim.api.nvim_buf_get_lines(bufnr, row, row + 1, false)[1]
            if line == "" or line:find("%S") or vim.fn.winsaveview().leftcol > 0 then
                return whitespace_tbl
            end

            local whitespace = require("ibl.indent").whitespace
            local shiftwidth = vim.fn.shiftwidth()
            local width = math.max(indent_width(bufnr, row, -1), indent_width(bufnr, row, 1))
            for col = #whitespace_tbl, width - 1 do
                whitespace_tbl[col + 1] = col % shiftwidth == 0 and whitespace.INDENT or whitespace.SPACE
            end
            return whitespace_tbl
        end)

        require("ibl").setup(opts)
    end,
}
