return {
    {
        "folke/tokyonight.nvim",
        config = function()
            vim.cmd.colorscheme "tokyonight"
            vim.api.nvim_set_hl(0, "Normal", { bg = "none" })

            -- Herdr does not render curly underlines (SGR 4:3) and hides the cursor on them.
            -- Use a straight underline for diagnostics instead.
            for _, kind in ipairs({ "Error", "Warn", "Info", "Hint", "Ok" }) do
                local name = "DiagnosticUnderline" .. kind
                local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
                hl.undercurl = nil
                hl.underline = true
                hl.cterm = { underline = true }
                vim.api.nvim_set_hl(0, name, hl)
            end
        end
    },
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = { -- ← inside lualine spec now
            options = {
                theme = 'tokyonight',
                icons_enabled = true,
                globalstatus = false,
            },
            sections = {
                lualine_a = { 'mode' },
                lualine_b = { 'branch', 'diff', 'diagnostics' },
                lualine_c = { 'filename' },
                lualine_x = { 'encoding', 'fileformat', 'filetype' },
                lualine_y = { 'progress' },
                lualine_z = { 'location' }
            },
        },
    },
}
