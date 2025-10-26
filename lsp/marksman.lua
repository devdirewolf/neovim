return {
    on_attach = function(client, bufnr)
        -- Optional: disable certain diagnostics if you find them too intrusive
        -- vim.diagnostic.disable(bufnr)
    end,

    settings = {
        -- Minimal configuration to reduce intrusive diagnostics
        marksman = {
            -- Link definition settings
            links = {
                enable = true
            },
            -- You can disable other features you don't want
            diagnostics = {
                enable = true,
                -- Tweak which diagnostics are shown
                ignoredDiagnostics = {
                    -- Add diagnostic codes you want to ignore
                }
            }
        }
    }
}
