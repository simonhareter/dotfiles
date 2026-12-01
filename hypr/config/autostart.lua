-- Auto-start config
-- if you dont use UWSM add your auto start programs here, otherwise use XDG autostart https://wiki.archlinux.org/title/XDG_Autostart

hl.on("hyprland.start", function ()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("noctalia")
    hl.exec_cmd("xhost +SI:localuser:root")
    hl.exec_cmd("xrandr --output DP-1 --primary")
    --hl.exec_cmd("linux-wallpaperengine --fps 60 --screen-root DP-1 --bg 1932433918")
    --hl.exec_cmd("linux-wallpaperengine --fps 60 --screen-root DP-2 --bg 1932433918")
    hl.exec_cmd("helium-browser & discord")
    end)
