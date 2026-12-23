-- Monitor wiki https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Example: output can be found with hyprctl monitors. Edit variables.lua for the monitor outputs instead of here directly

-- scan monitors : hyprctl monitors
-- dupliquer ecran : mirror = MONITOR1

hl.monitor({
    output    = MONITOR1,
    mode      = "1920x1080@60",
    position  = "0x0",
    scale     = "1",
})

-- Ecran plat maison
hl.monitor({
	output = MONITOR2,
	mode = "1920x1080@60",
	position = "auto-left",
	scale = 1.0,
	-- mirror = MONITOR1,
})

-- Others
hl.monitor({
    output    = "",
    mode      = "preferred",
    position  = "auto",
    scale     = "auto",
})
