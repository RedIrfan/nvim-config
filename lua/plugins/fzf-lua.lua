return {
    "ibhagwan/fzf-lua",
    -- optional for icon support
    dependencies = { "nvim-tree/nvim-web-devicons" },
    -- or if using mini.icons/mini.nvim
    -- dependencies = { "nvim-mini/mini.icons" },
    ---@module "fzf-lua"
    ---@type fzf-lua.Config|{}
    ---@diagnostic disable: missing-fields
    opts = {},
    ---@diagnostic enable: missing-fields
    config = function()
        require('fzf-lua').setup{
            keymap={
                builtin={
                    ['<C-y>'] = 'preview-page-up',
                    ['<C-o>'] = 'preview-page-down',
                },
            },
            winopts={
                border='single',
                -- fullscreen=true,
                preview={
                    border='single',
                    layout="flex",
                },
            },
        }
    end,
    keys = {
        {"<leader>ff", "<cmd>FzfLua files<CR>", desc="find files"},
        {"<leader>fg", "<cmd>FzfLua git_files<CR>", desc="find files in git project"},
        {"<leader>fs", "<cmd>FzfLua grep_project<CR>", desc="find strings in files"},
        {"<leader>fb", "<cmd>FzfLua buffers<CR>", desc="list buffers"},
        {"<leader>fd", "<cmd>FzfLua lsp_document_symbols<CR>", desc="list symbols in this file"},
    }
}
