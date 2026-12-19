local waywall = require("waywall")
local helpers = require("waywall.helpers")

return function(config)
    -- Add any extra code here
   for i = 0, 3, 1 do
    helpers.res_mirror( -- mob_spawner
        {
            src = { x = 1827, y = 859 + 8 * i, w = 33, h = 9 },
            dst = { x = 1618, y = 720, w = 33 * 8, h = 9 * 8 },
            depth = 3,
            color_key = { input = "#4de1ca", output = "#FFFFFF" }
        },
        0, 0
    )
    helpers.res_mirror( -- mob_spawner
        {
            src = { x = 1827, y = 859 + 8 * i, w = 33, h = 9 },
            dst = { x = 1618 + 8, y = 720 + 8, w = 33 * 8, h = 9 * 8 },
            depth = 2,
            color_key = { input = "#4de1ca", output = "#000000" }
        },
        0, 0
    )


        -- DIFFICULTY MIRROR
    helpers.res_mirror( -- local difficulty
        {
            src = { x = 251, y = 519, w = 60, h = 21 },
            dst = { x = 935, y = 950, w = 50, h = 18 },
            depth = 3,
            color_key = { input = "#DDDDDD", output = "#00FFFFFF" },
        },
        0,
        0
    )
end
   	    -- lksdjafhlk

local crosshair_image = nil
local crosshair_active = nil

local cfg = {
    -- Change your resolution here to your playing resolution, e.g. this is 1080p:
    resx = 1920,
    resy = 1080,

    size = 100,
    key = "Shift-I",
    path = os.getenv("HOME") .. "/.config/waywall/resources/oneshot crosshair.png",
}
config.actions[cfg.key] = function()
    if crosshair_image then
        crosshair_image:close(); crosshair_image = nil
    end
    if crosshair_active then
        crosshair_active = false
    else
        crosshair_active = true
        crosshair_image = waywall.image(cfg.path, {
            dst = {
                x = (cfg.resx - cfg.size) / 2,
                y = (cfg.resy - cfg.size) / 2,
                w = cfg.size,
                h = cfg.size,
            }
        })
    end
end

-- ksldjfh
return config -- make sure the code is placed BEFORE return config. do not include this if you're adding it to the ~/.config/waywall/extras.lua (add only the code between the first 2 comments)






    -- END
end
