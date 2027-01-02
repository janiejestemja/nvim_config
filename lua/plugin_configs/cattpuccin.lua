return function()
  require("catppuccin").setup({
    flavour = "mocha", -- latte, frappe, macchiato, mocha
    background = { -- :h background
        light = "latte",
        dark = "mocha",
    },
    transparent_background = true, -- disables setting the background color.
    float = {
        transparent = true, -- enable transparent floating windows
        solid = false, -- use solid styling for floating windows, see |winborder|
    }, term_colors = false, -- sets terminal colors (e.g. `g:terminal_color_0`)
    dim_inactive = {
        enabled = false, -- dims the background color of inactive window
        shade = "dark",
        percentage = 0.15, -- percentage of the shade to apply to the inactive window
    },
    no_italic = false, -- Force no italic
    no_bold = false, -- Force no bold
    no_underline = false, -- Force no underline
    styles = { -- Handles the styles of general hi groups (see `:h highlight-args`):
        comments = {}, -- Change the style of comments
        conditionals = {},
        loops = {},
        functions = {},
        keywords = { "bold" },
        strings = { },
        variables = {},
        numbers = {},
        booleans = {},
        properties = {},
        types = {},
        operators = {},
        -- miscs = {}, -- Uncomment to turn off hard-coded styles
    },
    lsp_styles = { -- Handles the style of specific lsp hl groups (see `:h lsp-highlight`).
        virtual_text = {
            errors = { "italic" },
            hints = { "italic" },
            warnings = { "italic" },
            information = { "italic" },
            ok = { "italic" },
        },
        underlines = {
            errors = { "underline" },
            hints = { "underline" },
            warnings = { "underline" },
            information = { "underline" },
            ok = { "underline" },
        },
        inlay_hints = {
            background = true,
        },
    },
    color_overrides = {},
    custom_highlights = function(colors)
      return {
        NormalNC = {
          bg = "NONE",
        },
        LspInlayHint = {
          fg = colors.overlay1,
          bg = "NONE",
          style = { "italic" }
        },
        ["@type.rust"] = { fg = colors.teal },
        ["@number.rust"] = { fg = colors.yellow },
        ["@lsp.type.number.rust"] = { fg = colors.yellow },
        ["@variable.rust"] = { fg = colors.lavender },
        ["@string.rust"] = { fg = colors.rosewater },
        ["@lsp.type.string.rust"] = { fg = colors.rosewater },
        ["@module"] = { fg = colors.sky, style = {} },
        ["@lsp.type.struct.rust"] = { fg = colors.teal },
        ["@lsp.type.interface.rust"] = { fg = colors.pink },
        ["@lsp.type.enum.rust"] = { fg = colors.sapphire },
        ["@lsp.type.enumMember.rust"] = { fg = colors.green },
        ["@punctuation.bracket.rust"] = { fg = colors.mauve },
        ["@punctuation.delimiter.rust"] = { fg = colors.green },
        ["@operator.rust"] = { fg = colors.green },
        ["@lsp.type.operator.rust"] = { fg = colors.green },
        ["@function.macro.rust"] = { style = { "bold" } },
      }
    end,
    auto_integrations = true,
    integrations = {
      cmp = true,
      gitsigns = true,
      nvimtree = true,
      bufferline = true,
      notify = false,
      telescope = {
        enabled = false,
      },
      mini = {
        enabled = true,
        indentscope_color = "",
      },
      dropbar = {
        enabled = true,
        color_mode = true, -- enable color for kind's texts, not just kind's icons
      },
      -- For more plugins integrations please scroll down (https://github.com/catppuccin/nvim#integrations)
    },
  })
  -- setup must be called before loading
  vim.cmd.colorscheme "catppuccin-nvim"
end
