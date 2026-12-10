require('gitsigns').setup {
    signs = {
        add = { text = '+' }, ---@diagnostic disable-line: missing-fields
        change = { text = '~' }, ---@diagnostic disable-line: missing-fields
        delete = { text = '_' }, ---@diagnostic disable-line: missing-fields
        topdelete = { text = '‾' }, ---@diagnostic disable-line: missing-fields
        changedelete = { text = '~' }, ---@diagnostic disable-line: missing-fields
    },
    on_attach = function(bufnr)
        local gs = package.loaded.gitsigns

        local function map(mode, l, r, opts)
            opts = opts or {}
            opts.buffer = bufnr
            vim.keymap.set(mode, l, r, opts)
        end

        -- Navigation
        map('n', ']c', function()
            if vim.wo.diff then
                vim.cmd.normal({']c', bang = true})
            else
                gs.nav_hunk('next')
            end
        end)

        map('n', '[c', function()
            if vim.wo.diff then
                vim.cmd.normal({'[c', bang = true})
            else
                gs.nav_hunk('prev')
            end
        end)

        -- Actions
        map('n', '<leader>hs', gs.stage_hunk, { desc = "Stage hunk" })
        map({ 'n', 'v' }, '<leader>hr', gs.reset_hunk, { desc = "Reset hunk" })
        map('v', '<leader>hs', function()
            gs.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
        end, { desc = "Stage hunk" })
        map('v', '<leader>hr', function()
            gs.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
        end, { desc = "Reset hunk" })
        map('n', '<leader>hS', gs.stage_buffer, { desc = "Stage buffer" })
        map('n', '<leader>hu', gs.undo_stage_hunk, { desc = "Undo stage hunk" })
        map('n', '<leader>hR', gs.reset_buffer, { desc = "Reset buffer" })
        map('n', '<leader>hp', gs.preview_hunk, { desc = "Preview Hunk" })
        map('n', '<leader>hi', gs.preview_hunk_inline, { desc = "Preview Hunk Inline" })
        map('n', '<leader>hb', function() gs.blame_line { full = true } end, { desc = "Show blame commit details" })
        map('n', '<leader>hd', gs.diffthis, { desc = "Show line diff" })
        map('n', '<leader>hD', function() gs.diffthis('~') end, { desc = "Show file diff" })
        map('n', '<leader>hq', gs.setqflist)
        map('n', '<leader>hQ', function() gs.setqflist('all') end)

        -- Toggles
        map('n', '<leader>tb', gs.toggle_current_line_blame, { desc = "Toggle current line blame" })
        map('n', '<leader>td', gs.toggle_deleted, { desc = "Toggle deleted" })
        map('n', '<leader>tw', gs.toggle_word_diff)

        -- Text object
        map({'o', 'x'}, 'ih', gs.select_hunk)
    end
}
