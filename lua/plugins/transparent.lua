--return nil
return {
    "xiyaowong/transparent.nvim",

    groups = {
    'Normal', 'NormalNC', 'Comment', 'Constant', 'Special', 'Identifier',
    'Statement', 'PreProc', 'Type', 'Underlined', 'Todo', 'String', 'Function',
    'Conditional', 'Repeat', 'Operator', 'Structure', 'LineNr', 'NonText',
    'SignColumn', 'CursorLineNr', 'EndOfBuffer', 'NormalFloat',
    }, -- table: default group

    extra_groups = {
        "NormalFloat", -- plugins which have float panel such as Lazy, Mason, LspInfo
        "Float",
        "Neotree", -- Neotree
        "NvimTreeNormalNC",
        "NvimTreeWinSeparator",
        "TelescopeNormal",
        "TelescopeBorder",
        "FloatBorder",
        "WhichKeyFloat",
    }, -- table: additional groups that should be cleared

    exclude_groups = {}, -- table: groups you don't want to clear
}
