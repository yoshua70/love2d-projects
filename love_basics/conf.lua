function love.conf(t)
    t.window.title = 'Ball Game'
    -- Note that the icon path is relative
    -- t.window.icon = 'icon/gam_icon.jpg'

    t.window.width = 800
    t.window.height = 600

    -- t.window.minwidth = 800
    -- t.window.minheight = 600

    t.window.resizable = false
    -- Should be optional for the user
    -- t.window.borderless = true

    -- t.window.fullscreen = true
    t.window.vsync = 1
end
