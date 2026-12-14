-- configure rust-analyzer
vim.lsp.config("rust_analyzer", {
  cmd = { "/home/jnja/.cargo/bin/rust-analyzer" },

  -- for custom toolchains where rustup is confused...
  cmd_env = {
    RUSTUP_TOOLCHAIN = "nightly",
  },

  filetypes = { "rust" },
  settings = {
    ["rust-analyzer"] = {
      cargo = { targetDir = true },
      check = { command = "clippy" },
      inlayHints = {
        bindingModeHints = { enabled = true },
        closureCaptureHints = { enabled = true },
        closureReturnTypeHints = { enable = "always" },
        maxLength = 30,
      },
      rustc = { source = "discover" },
    },
  },
})

local has_cmp, cmp_lsp = pcall(require, "cmp_nvim_lsp")
if has_cmp then
  local caps = vim.lsp.protocol.make_client_capabilities()
  caps = cmp_lsp.default_capabilities(caps)
  vim.lsp.config["rust_analyzer"].capabilities = caps
end

-- enable it globally
vim.lsp.enable("rust_analyzer")
