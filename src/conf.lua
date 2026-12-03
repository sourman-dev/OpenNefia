function love.conf(t)
    local is_portmaster = os.getenv("PORTMASTER") == "1"

    t.identity = "OpenNefia"
    t.appendidentity = false
    t.version = "11.3"
    t.console = not is_portmaster

    t.window.title = "OpenNefia"
    t.window.icon = "data/icon.png"
    if is_portmaster then
        t.window.width = 0
        t.window.height = 0
        t.window.minwidth = 0
        t.window.minheight = 0
        t.window.fullscreen = true
        t.window.fullscreentype = "desktop"
        t.window.resizable = false
    else
        t.window.minwidth = 800
        t.window.minheight = 600
        t.window.resizable = true
    end
    t.window.vsync = true
end
