vim.lsp.config("rust_analyzer", {
    cmd = { "/usr/local/lib/nvim/lsp/rust-analyzer" },
    filetypes = { "rust" },
    root_markers = { "Cargo.toml", "rust-project.json", ".git" },
})
vim.lsp.enable("rust_analyzer")
