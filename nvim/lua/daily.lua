vim.api.nvim_create_user_command("Daily", function()
    local date = os.date("%Y-%m-%d")
    local path = string.format(
        "%s/Documents/notebook/fleeting/%s.md",
        vim.env.HOME,
        date
    )

    vim.cmd("edit " .. vim.fn.fnameescape(path))
end, {})

-- ユーザーコマンド名の制約を避け、単独の `:daily` だけを展開する
vim.cmd([[
    cnoreabbrev <expr> daily getcmdtype() == ':' && getcmdline() =~# '^\s*daily\s*$' ? 'Daily' : 'daily'
]])
