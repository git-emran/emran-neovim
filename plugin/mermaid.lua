local add_on_file_type = require('vim-pack').add_on_file_type

add_on_file_type({ 'mermaid', 'markdown' }, {
    {
        src = 'kevalin/mermaid.nvim',
        opts = {
            format = {
                shift_width = 4,
            },
            lint = {
                enabled = true,
                command = 'mmdc',
            },
            preview = {
                port = 0,
                renderer = 'mermaid.js',
                theme = 'default',
            },
        },
        on_setup = function()
            local function set_keymaps(buf)
                vim.keymap.set('n', '<leader>mp', '<cmd>MermaidPreview<CR>', { buffer = buf, desc = 'Mermaid Preview' })
                vim.keymap.set('n', '<leader>mf', '<cmd>MermaidFormat<CR>', { buffer = buf, desc = 'Mermaid Format' })
                vim.keymap.set('n', '<leader>mr', '<cmd>MermaidRender<CR>', { buffer = buf, desc = 'Mermaid Render' })
                vim.keymap.set('n', '<leader>mc', '<cmd>MermaidCopyURL<CR>', { buffer = buf, desc = 'Mermaid Copy URL' })
                vim.keymap.set('n', '<leader>mx', '<cmd>MermaidPreviewStop<CR>', { buffer = buf, desc = 'Mermaid Stop Preview' })
            end

            if vim.bo.filetype == 'mermaid' then
                set_keymaps(vim.api.nvim_get_current_buf())
            end

            vim.api.nvim_create_autocmd('FileType', {
                pattern = 'mermaid',
                callback = function(args)
                    set_keymaps(args.buf)
                end,
            })
        end,
    },
})
