require('render-markdown').setup({
    heading = {
        enabled = true,
        icons = { '# ', '## ', '### ', '#### ', '##### ', '###### ' },
    },
    checkbox = {
        enabled = true,
        unchecked = { icon = '󰄱 ' },
        checked = { icon = ' ' },
    },
})
