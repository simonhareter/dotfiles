hl.config({
    general = {
        layout = "scrolling",
    },
    dwindle = {
        preserve_split = true, 
        force_split = 2
    },
    scrolling = {
        explicit_column_widths = "0.7, 0.3, 0.5, 0.5",
        direction = "right",
    },
    ecosystem = { 
        no_update_news = true,
        no_donation_nag = true,
    },
    misc = {
        col = {
            splash = CACHYLGREEN,
        },
        middle_click_paste = false,
        enable_swallow = true,
        swallow_regex = "(kitty|ghostty|[Kk]onsole|Alacritty|gnome-terminal|xfce[0-9]?-terminal)",
        vrr = 3,
    },
    render = {
        direct_scanout = 2,
    },
    xwayland = {
        force_zero_scaling = true
    },
})
