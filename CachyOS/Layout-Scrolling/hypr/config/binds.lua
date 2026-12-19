local mainMod = "SUPER"
local noctCall = "noctalia msg "
local launchPrefix = "uwsm app -- " -- if you are not using UWSM, make this empty (e.g. "")

-- AZERTY fix: the number-row keys emit symbols (& é " ' ...) without Shift, so
-- binding to the digit characters fails. Bind by physical keycode instead.
-- Digit d -> evdev keycode: 1..9 => 10..18, 0 => 19
local function digitCode(d)
    return "code:" .. (d == 0 and 19 or (9 + d))
end

---------------------------
---- WINDOW MANAGEMENT ----
---------------------------

-- Window manipulation
hl.bind(mainMod .. " + Escape",      hl.dsp.exec_cmd("hyprctl kill"))
hl.bind(mainMod .. " + Q",           hl.dsp.window.close())
hl.bind(mainMod .. " + ALT + Space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F",         hl.dsp.layout("colresize 1.0"))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "maximized", layout_aware = true }))
hl.bind(mainMod .. " + M",         hl.dsp.window.fullscreen({ mode = "fullscreen", layout_aware = true }))

-- Change focus
hl.bind("ALT + Tab",           hl.dsp.window.cycle_next())
hl.bind(mainMod .. " + Tab",   hl.dsp.exec_cmd(noctCall .. "window-switcher"))

-- Move active window around workspaces & monitors
hl.bind(mainMod .. " + ALT + SHIFT + " .. digitCode(1),     hl.dsp.window.move({ monitor = MONITOR1 }))
hl.bind(mainMod .. " + ALT + SHIFT + " .. digitCode(2),     hl.dsp.window.move({ monitor = MONITOR2 }))
hl.bind(mainMod .. " + ALT + SHIFT + " .. digitCode(3),     hl.dsp.window.move({ monitor = MONITOR3 }))
hl.bind(mainMod .. " + ALT + SHIFT + mouse_up",             hl.dsp.window.move({ monitor   = "-1" }))
hl.bind(mainMod .. " + ALT + SHIFT + mouse_down",           hl.dsp.window.move({ monitor   = "+1" }))
hl.bind(mainMod .. " + CONTROL + SHIFT + mouse_up",   hl.dsp.window.move({ workspace = "m-1" }))
hl.bind(mainMod .. " + CONTROL + SHIFT + mouse_down", hl.dsp.window.move({ workspace = "m+1" }))
for i = 1, NUM_WPM do
    local key = i % 10
    hl.bind(mainMod .. " + SHIFT + " .. digitCode(key), hl.dsp.window.move({ workspace = "m~" .. i }))
end
for i = 1, NUM_WPM do
    local key = i % 10
    hl.bind(mainMod .. " + CONTROL + SHIFT + " .. digitCode(key), hl.dsp.window.move({ workspace = "m~" .. i, follow = false }))
end

-- Move & Resize with mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag())
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize())

-- Zoom
local function zoomfunction(value)
    local zoomvalue = hl.get_config("cursor:zoom_factor")
    if (zoomvalue + value) > 3.0 then
        hl.config({ cursor = { zoom_factor = 3.0 } })
    elseif (zoomvalue + value) < 1.0 then
        hl.config({ cursor = { zoom_factor = 1.0 } })
    else
        hl.config({ cursor = { zoom_factor = zoomvalue + value } })
    end
end

--# Zoom with keypad
hl.bind(mainMod .. " + code:82", function() zoomfunction(-0.3) end, { repeating = true })
hl.bind(mainMod .. " + code:86", function() zoomfunction(0.3) end, { repeating = true })


------------------
---- LAUNCHER ----
------------------

hl.bind(mainMod .. " + Return",     hl.dsp.exec_cmd(launchPrefix .. TERMINAL))
hl.bind(mainMod .. " + SHIFT + Return",     hl.dsp.exec_cmd(launchPrefix .. TERMINAL2))
hl.bind(mainMod .. " + E",          hl.dsp.exec_cmd(launchPrefix .. FILE_MANAGER))
hl.bind(mainMod .. " + T",          hl.dsp.exec_cmd(launchPrefix .. EDITOR))
hl.bind(mainMod .. " + SHIFT + C",          hl.dsp.exec_cmd(launchPrefix .. CALCULATOR))
hl.bind(mainMod .. " + C",          hl.dsp.exec_cmd(launchPrefix .. VSCODE))
hl.bind("XF86Calculator",           hl.dsp.exec_cmd(launchPrefix .. CALCULATOR))
hl.bind(mainMod .. " + B",          hl.dsp.exec_cmd(launchPrefix .. BROWSER))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(launchPrefix .. TERMINAL .. " -e btop"))
hl.bind(mainMod .. " + P",          hl.dsp.exec_cmd(noctCall .. "settings-toggle"))
hl.bind(mainMod .. " + X",          hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center"))
hl.bind(mainMod .. " + Space",      hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher"))
hl.bind(mainMod .. " + period",     hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher /emo"))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd(noctCall .. "panel-toggle session"))
hl.bind(mainMod .. " + L",         hl.dsp.exec_cmd(noctCall .. "session lock"))

---------------------------
---- HARDWARE CONTROLS ----
---------------------------

-- Audio
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(noctCall .. "volume-up"),   { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(noctCall .. "volume-down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd(noctCall .. "volume-mute"), { locked = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd(noctCall .. "mic-mute"),    { locked = true })

-- Media
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd(noctCall .. "media toggle"),   { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(noctCall .. "media toggle"),   { locked = true })
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd(noctCall .. "media next"),     { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd(noctCall .. "media previous"), { locked = true })
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(noctCall .. "media toggle"), { locked = true })
hl.bind(mainMod .. " + U", hl.dsp.exec_cmd("playerctl position 10-"), { locked = true })
hl.bind(mainMod .. " + I", hl.dsp.exec_cmd("playerctl position 10+"), { locked = true })

-- Brightness
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(noctCall .. "brightness-up"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(noctCall .. "brightness-down"), { locked = true, repeating = true })

-------------------
---- UTILITIES ----
-------------------

-- Screen Capture
hl.bind(mainMod .. " + SHIFT + P",     hl.dsp.exec_cmd("hyprpicker -a -n"))
hl.bind("Print",               hl.dsp.exec_cmd(noctCall .. "screenshot-region"))
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd(noctCall .. "screenshot-fullscreen"))

-- Theming and Wallpaper
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exec_cmd(noctCall .. "panel-toggle wallpaper"))

-- Clipboard
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(noctCall .. "panel-toggle clipboard"))

-- Notifications
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center notifications"))

-------------------------------
---- WORKSPACES & MONITORS ----
-------------------------------

-- Focus on monitors
hl.bind(mainMod .. " + ALT + " .. digitCode(1), hl.dsp.focus({ monitor = MONITOR1 }))
hl.bind(mainMod .. " + ALT + " .. digitCode(2), hl.dsp.focus({ monitor = MONITOR2 }))
hl.bind(mainMod .. " + ALT + " .. digitCode(3), hl.dsp.focus({ monitor = MONITOR3 }))

-- Focus on workspace number
-- Absolute
for i = 1, NUM_WPM do
    local key = i % 10
    hl.bind(mainMod .. " + " .. digitCode(key), hl.dsp.focus({ workspace = i }))
end
-- Relative
for i = 1, NUM_WPM do
    local key = i % 10
    hl.bind(mainMod .. " + CONTROL + " .. digitCode(key), hl.dsp.focus({ workspace = "m~" .. i }))
end


-- Scroll through existing workspaces & monitors
hl.bind(mainMod .. " + ALT + mouse_down",   hl.dsp.focus({ monitor = "+1" }))
hl.bind(mainMod .. " + ALT + mouse_up",     hl.dsp.focus({ monitor = "-1" }))
hl.bind(mainMod .. " + SHIFT + mouse_up",   hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + SHIFT + mouse_down", hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + mouse_up",           hl.dsp.layout("focus l"))
hl.bind(mainMod .. " + mouse_down",         hl.dsp.layout("focus r"))


-- Special workspace (scratchpad)
hl.bind(mainMod .. " + CONTROL + SHIFT + Z", hl.dsp.window.move({ workspace = "special" }))
hl.bind(mainMod .. " + SHIFT + Z",           hl.dsp.window.move({ workspace = "special", follow = false }))
hl.bind(mainMod .. " + Z",                   hl.dsp.workspace.toggle_special())


-----------------------------------
---- SCROLLING : A/S/W/D ----------
-----------------------------------

-- Focus : A/D = colonnes, W/S = fenêtres dans la colonne
hl.bind(mainMod .. " + A", hl.dsp.layout("focus l"))
hl.bind(mainMod .. " + D", hl.dsp.layout("focus r"))
hl.bind(mainMod .. " + W", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + S", hl.dsp.focus({ direction = "down" }))

-- Déplacer : Ctrl+Shift+A/D = la colonne entière, Ctrl+W/S = la fenêtre dans sa colonne
hl.bind(mainMod .. " + CONTROL + SHIFT + A", hl.dsp.layout("swapcol l"))
hl.bind(mainMod .. " + CONTROL + SHIFT + D", hl.dsp.layout("swapcol r"))
hl.bind(mainMod .. " + CONTROL + W", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + CONTROL + S", hl.dsp.window.move({ direction = "down" }))

-- Largeur de la colonne
hl.bind(mainMod .. " + R",           hl.dsp.layout("colresize -conf"))
hl.bind(mainMod .. " + SHIFT + R",   hl.dsp.layout("fit expand"))
hl.bind(mainMod .. " + CONTROL + R", hl.dsp.layout("inhibit_scroll"))
hl.bind(mainMod .. " + minus",     hl.dsp.layout("colresize -0.05"), { repeating = true })
hl.bind(mainMod .. " + equal",     hl.dsp.layout("colresize +0.05"), { repeating = true })

-- Hauteur de la fenêtre dans la colonne
hl.bind(mainMod .. " + SHIFT + minus", hl.dsp.window.resize({ x = 0, y = -50, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + equal", hl.dsp.window.resize({ x = 0, y = 50,  relative = true }), { repeating = true })

-- Mettre la fenêtre dans la colonne voisine / la sortir de sa colonne
hl.bind(mainMod .. " + CONTROL + A", hl.dsp.layout("consume_or_expel prev"))
hl.bind(mainMod .. " + CONTROL + D", hl.dsp.layout("consume_or_expel next"))



-----------------------------------
---- SHIFT : ESPACES / ALT : MONITEURS ----
-----------------------------------

-- Espaces de travail verticaux (Super+Shift) : W/S = haut/bas, D = dernier visité, A = espace vide
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.focus({ workspace = "previous_per_monitor" }))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.focus({ workspace = "emptym" }))

-- Envoyer la fenêtre vers l'espace du dessus / du dessous (Super+Ctrl+Shift)
hl.bind(mainMod .. " + CONTROL + SHIFT + W", hl.dsp.window.move({ workspace = "m-1" }))
hl.bind(mainMod .. " + CONTROL + SHIFT + S", hl.dsp.window.move({ workspace = "m+1" }))

-- Moniteurs (Super+Alt) : A/D = gauche/droite
hl.bind(mainMod .. " + ALT + A", hl.dsp.focus({ monitor = "l" }))
hl.bind(mainMod .. " + ALT + D", hl.dsp.focus({ monitor = "r" }))

-- Envoyer la fenêtre vers un moniteur (Super+Alt+Shift)
hl.bind(mainMod .. " + ALT + SHIFT + A", hl.dsp.window.move({ monitor = "l" }))
hl.bind(mainMod .. " + ALT + SHIFT + D", hl.dsp.window.move({ monitor = "r" }))


-----------------------------------
---- FLECHES : FENETRES FLOTTANTES (optionnel) ----
-----------------------------------

local floatStep = 40 -- pixels par pression

-- Déplacer une fenêtre flottante
hl.bind(mainMod .. " + left",  hl.dsp.window.move({ x = -floatStep, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + right", hl.dsp.window.move({ x = floatStep,  y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + up",    hl.dsp.window.move({ x = 0, y = -floatStep, relative = true }), { repeating = true })
hl.bind(mainMod .. " + down",  hl.dsp.window.move({ x = 0, y = floatStep,  relative = true }), { repeating = true })

-- Redimensionner une fenêtre flottante
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.resize({ x = -floatStep, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.resize({ x = floatStep,  y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + down",    hl.dsp.window.resize({ x = 0, y = -floatStep, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + up",  hl.dsp.window.resize({ x = 0, y = floatStep,  relative = true }), { repeating = true })
