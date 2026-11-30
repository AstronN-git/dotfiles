return {
    { 
        "neovim/nvim-lspconfig",
        dependencies = {
            'saghen/blink.lib'
        },
        config = function() 
            local capabilities = require('blink.cmp').get_lsp_capabilities()
            vim.lsp.config("clangd", {
                cmd = {
                    "clangd",
                    "--background-index",
                    "--clang-tidy",
                    "--header-insertion=never", 
                    "--completion-style=detailed",
                    "--query-driver=/opt/homebrew/bin/g++-15", 
                },
            })

            vim.lsp.enable("clangd")
        end
    }
}
