local builtin = require('telescope.builtin')
local actions = require('telescope.actions')
local state = require('telescope.actions.state')

-- Keep prior prompts available after a picker is closed. In a Telescope
-- prompt, <C-k>/<C-j> move backward/forward through that history.
require('telescope').setup({
    defaults = {
        mappings = {
            i = {
                ['<C-k>'] = actions.cycle_history_prev,
                ['<C-j>'] = actions.cycle_history_next,
            },
        },
    },
})

vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Find files' })
vim.keymap.set('n', '<C-p>', builtin.git_files, { desc = 'Git files' })
-- Install the following dependency for grep search to work: https://github.com/BurntSushi/ripgrep#installation
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Live grep' })
vim.keymap.set('n', '<leader>fr', builtin.resume, { desc = 'Resume latest Telescope search' })

-- Render the README preview in the shortcut picker instead of showing raw
-- Markdown. Telescope loads preview contents before emitting this event.
vim.api.nvim_create_autocmd('User', {
    pattern = 'TelescopePreviewerLoaded',
    callback = function(event)
        local data = event.data or {}
        if data.filetype ~= 'markdown' or vim.fn.fnamemodify(data.bufname or '', ':t') ~= 'README.md' then
            return
        end

        vim.schedule(function()
            if vim.api.nvim_buf_is_valid(event.buf) then
                require('markview').render(event.buf, { enable = true, hybrid_mode = false })
            end
        end)
    end,
})

-- Search the documented keymap table by either the key sequence or its purpose.
-- Telescope opens as a floating picker and previews the matching README entry.
vim.keymap.set('n', '<leader>?', function()
    builtin.live_grep({
        prompt_title = ' Shortcuts',
        layout_strategy = 'horizontal',
        layout_config = {
            width = 0.9,
            height = 0.8,
            preview_width = 0.55,
        },
        search_dirs = { vim.fn.stdpath('config') },
        glob_pattern = 'README.md',
    })
end, { desc = 'Search documented shortcuts' })

-- Modal buffer picker: centered float, most-recently-used order,
-- <C-x> deletes the buffer under the cursor.
vim.keymap.set('n', '<leader>fb', function()
    builtin.buffers({
        prompt_title = ' Buffers',
        sorting_strategy = 'ascending',
        show_all = true,
        layout_config = {
            width = 0.6,
            height = 0.4,
            prompt_position = 'top',
        },
        mappings = {
            i = {
                ['<C-x>'] = function(prompt_bufnr)
                    local entry = state.get_selected_entry()
                    actions.close(prompt_bufnr)
                    vim.api.nvim_buf_delete(entry.bufnr, {})
                end,
            },
            n = {
                ['x'] = function(prompt_bufnr)
                    local entry = state.get_selected_entry()
                    actions.close(prompt_bufnr)
                    vim.api.nvim_buf_delete(entry.bufnr, {})
                end,
            },
        },
    })
end, { desc = 'Buffer list' })

