local mainMod = "SUPER" -- touche Windows
local noctCall = "noctalia msg " -- préfixe des commandes Noctalia
local launchPrefix = "uwsm app -- " -- lance les applications via UWSM (mettre "" sans UWSM)

-- Rangée des chiffres : liaison par keycode (touche physique),
-- valable quelle que soit la disposition du clavier (ici QWERTY US).
-- Chiffre d -> keycode evdev : 1..9 => 10..18, 0 => 19
local function digitCode(d)
    return "code:" .. (d == 0 and 19 or (9 + d))
end

---------------------------
---- GESTION DES FENETRES ----
---------------------------

-- Actions sur les fenêtres
hl.bind(mainMod .. " + SHIFT + Escape",      hl.dsp.exec_cmd("hyprctl kill")) -- tuer une fenêtre au clic
hl.bind(mainMod .. " + Q",           hl.dsp.window.close()) -- fermer la fenêtre
hl.bind(mainMod .. " + CONTROL + Space", hl.dsp.window.float({ action = "toggle" })) -- basculer flottant / tuilé
hl.bind(mainMod .. " + R",         hl.dsp.layout("colresize 1.0")) -- colonne à 100 % de largeur
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized", layout_aware = true })) -- maximiser
hl.bind(mainMod .. " + SHIFT + F",         hl.dsp.window.fullscreen({ mode = "fullscreen", layout_aware = true })) -- plein écran

-- Changer de fenêtre
hl.bind("ALT + Tab",           hl.dsp.window.cycle_next()) -- fenêtre suivante
hl.bind(mainMod .. " + Tab",   hl.dsp.exec_cmd(noctCall .. "window-switcher")) -- sélecteur de fenêtres

-- Envoyer la fenêtre : moniteur (Ctrl+Alt, molette Alt+Shift) ou espace (Ctrl)
hl.bind(mainMod .. " + CONTROL + ALT + " .. digitCode(1),     hl.dsp.window.move({ monitor = MONITOR1 })) -- fenêtre vers le moniteur 1
hl.bind(mainMod .. " + CONTROL + ALT + " .. digitCode(2),     hl.dsp.window.move({ monitor = MONITOR2 })) -- fenêtre vers le moniteur 2
hl.bind(mainMod .. " + CONTROL + ALT + " .. digitCode(3),     hl.dsp.window.move({ monitor = MONITOR3 })) -- fenêtre vers le moniteur 3
hl.bind(mainMod .. " + ALT + SHIFT + mouse_up",             hl.dsp.window.move({ monitor   = "-1" })) -- fenêtre vers le moniteur précédent
hl.bind(mainMod .. " + ALT + SHIFT + mouse_down",           hl.dsp.window.move({ monitor   = "+1" })) -- fenêtre vers le moniteur suivant
hl.bind(mainMod .. " + CONTROL + SHIFT + mouse_up",   hl.dsp.window.move({ workspace = "m-1" })) -- fenêtre vers l'espace précédent
hl.bind(mainMod .. " + CONTROL + SHIFT + mouse_down", hl.dsp.window.move({ workspace = "m+1" })) -- fenêtre vers l'espace suivant
for i = 1, NUM_WPM do
    local key = i % 10
    hl.bind(mainMod .. " + CONTROL + " .. digitCode(key), hl.dsp.window.move({ workspace = "m~" .. i })) -- envoyer la fenêtre et la suivre
end
for i = 1, NUM_WPM do
    local key = i % 10
    hl.bind(mainMod .. " + CONTROL + SHIFT + " .. digitCode(key), hl.dsp.window.move({ workspace = "m~" .. i, follow = false })) -- envoyer la fenêtre sans la suivre
end

-- Souris : Super + clic maintenu
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag()) -- clic gauche : déplacer
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize()) -- clic droit : redimensionner

-- Zoom autour du curseur (de x1 à x3)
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

-- Zoom avec le pavé numérique (- et +)
hl.bind(mainMod .. " + code:82", function() zoomfunction(-0.3) end, { repeating = true }) -- dézoomer
hl.bind(mainMod .. " + code:86", function() zoomfunction(0.3) end, { repeating = true }) -- zoomer


------------------
---- LANCEURS ----
------------------

hl.bind(mainMod .. " + Return",     hl.dsp.exec_cmd(launchPrefix .. TERMINAL)) -- terminal
hl.bind(mainMod .. " + SHIFT + Return",     hl.dsp.exec_cmd(launchPrefix .. TERMINAL2)) -- second terminal
hl.bind(mainMod .. " + E",          hl.dsp.exec_cmd(launchPrefix .. FILE_MANAGER)) -- gestionnaire de fichiers
hl.bind(mainMod .. " + T",          hl.dsp.exec_cmd(launchPrefix .. EDITOR)) -- éditeur de texte
hl.bind(mainMod .. " + SHIFT + C",          hl.dsp.exec_cmd(launchPrefix .. CALCULATOR)) -- calculatrice
hl.bind(mainMod .. " + C",          hl.dsp.exec_cmd(launchPrefix .. VSCODE)) -- VS Code
hl.bind("XF86Calculator",           hl.dsp.exec_cmd(launchPrefix .. CALCULATOR)) -- touche calculatrice
hl.bind(mainMod .. " + B",          hl.dsp.exec_cmd(launchPrefix .. BROWSER)) -- navigateur
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(launchPrefix .. TERMINAL .. " -e btop")) -- btop dans un terminal
hl.bind(mainMod .. " + P",          hl.dsp.exec_cmd(noctCall .. "settings-toggle")) -- réglages Noctalia
hl.bind(mainMod .. " + X",          hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center")) -- centre de contrôle
hl.bind(mainMod .. " + Space",      hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher")) -- lanceur d'applications
hl.bind(mainMod .. " + period",     hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher /emo")) -- sélecteur d'emojis
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd(noctCall .. "panel-toggle session")) -- menu de session
hl.bind(mainMod .. " + L",         hl.dsp.exec_cmd(noctCall .. "session lock")) -- verrouiller la session

---------------------------
---- CONTROLES MATERIELS ----
---------------------------

-- Audio
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(noctCall .. "volume-up"),   { locked = true, repeating = true }) -- monter le volume
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(noctCall .. "volume-down"), { locked = true, repeating = true }) -- baisser le volume
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd(noctCall .. "volume-mute"), { locked = true }) -- couper le son
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd(noctCall .. "mic-mute"),    { locked = true }) -- couper le micro

-- Multimédia
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd(noctCall .. "media toggle"),   { locked = true }) -- lecture / pause
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(noctCall .. "media toggle"),   { locked = true }) -- lecture / pause
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd(noctCall .. "media next"),     { locked = true }) -- piste suivante
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd(noctCall .. "media previous"), { locked = true }) -- piste précédente
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(noctCall .. "media toggle"), { locked = true }) -- lecture / pause
hl.bind(mainMod .. " + U", hl.dsp.exec_cmd("playerctl position 10-"), { locked = true }) -- reculer de 10 s
hl.bind(mainMod .. " + I", hl.dsp.exec_cmd("playerctl position 10+"), { locked = true }) -- avancer de 10 s

-- Luminosité
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(noctCall .. "brightness-up"),   { locked = true, repeating = true }) -- augmenter la luminosité
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(noctCall .. "brightness-down"), { locked = true, repeating = true }) -- baisser la luminosité

-------------------
---- UTILITAIRES ----
-------------------

-- Capture d'écran
hl.bind(mainMod .. " + SHIFT + P",     hl.dsp.exec_cmd("hyprpicker -a -n")) -- pipette de couleur
hl.bind("Print",               hl.dsp.exec_cmd(noctCall .. "screenshot-region")) -- capturer une zone
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd(noctCall .. "screenshot-fullscreen")) -- capturer l'écran

-- Thème et fond d'écran
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exec_cmd(noctCall .. "panel-toggle wallpaper")) -- choisir le fond d'écran

-- Presse-papiers
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(noctCall .. "panel-toggle clipboard")) -- historique du presse-papiers

-- Notifications
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center notifications")) -- notifications

-------------------------------
---- ESPACES DE TRAVAIL ET MONITEURS ----
-------------------------------

-- Focus sur les moniteurs : Super+Alt+chiffre
hl.bind(mainMod .. " + ALT + " .. digitCode(1), hl.dsp.focus({ monitor = MONITOR1 })) -- focus moniteur 1
hl.bind(mainMod .. " + ALT + " .. digitCode(2), hl.dsp.focus({ monitor = MONITOR2 })) -- focus moniteur 2
hl.bind(mainMod .. " + ALT + " .. digitCode(3), hl.dsp.focus({ monitor = MONITOR3 })) -- focus moniteur 3

-- Focus par numéro d'espace
-- Super+chiffre : numéro absolu
for i = 1, NUM_WPM do
    local key = i % 10
    hl.bind(mainMod .. " + " .. digitCode(key), hl.dsp.focus({ workspace = i })) -- aller à l'espace n° i (absolu)
end
-- Super+Shift+chiffre : relatif au moniteur
for i = 1, NUM_WPM do
    local key = i % 10
    hl.bind(mainMod .. " + SHIFT + " .. digitCode(key), hl.dsp.focus({ workspace = "m~" .. i })) -- aller au i-ème espace du moniteur
end


-- Molette : moniteurs (Alt), espaces (Shift), colonnes (seul)
hl.bind(mainMod .. " + ALT + mouse_down",   hl.dsp.focus({ monitor = "+1" })) -- moniteur suivant
hl.bind(mainMod .. " + ALT + mouse_up",     hl.dsp.focus({ monitor = "-1" })) -- moniteur précédent
hl.bind(mainMod .. " + SHIFT + mouse_up",   hl.dsp.focus({ workspace = "m-1" })) -- espace précédent
hl.bind(mainMod .. " + SHIFT + mouse_down", hl.dsp.focus({ workspace = "m+1" })) -- espace suivant
hl.bind(mainMod .. " + mouse_up",           hl.dsp.layout("focus l")) -- focus colonne de gauche
hl.bind(mainMod .. " + mouse_down",         hl.dsp.layout("focus r")) -- focus colonne de droite


-- Espace spécial (scratchpad)
hl.bind(mainMod .. " + CONTROL + Z", hl.dsp.window.move({ workspace = "special" })) -- envoyer au scratchpad et suivre
hl.bind(mainMod .. " + CONTROL + SHIFT + Z",           hl.dsp.window.move({ workspace = "special", follow = false })) -- envoyer au scratchpad sans suivre
hl.bind(mainMod .. " + Z",                   hl.dsp.workspace.toggle_special()) -- afficher / masquer le scratchpad


-----------------------------------
---- SCROLLING : A/S/W/D ----------
-----------------------------------

-- Super : focus (A/D = colonnes, W/S = fenêtres dans la colonne)
hl.bind(mainMod .. " + A", hl.dsp.layout("focus l")) -- focus colonne de gauche
hl.bind(mainMod .. " + D", hl.dsp.layout("focus r")) -- focus colonne de droite
hl.bind(mainMod .. " + W", hl.dsp.focus({ direction = "up" })) -- focus fenêtre du dessus
hl.bind(mainMod .. " + S", hl.dsp.focus({ direction = "down" })) -- focus fenêtre du dessous

-- Super+Ctrl : déplacer (A/D = colonne, W/S = fenêtre)
hl.bind(mainMod .. " + CONTROL + A", hl.dsp.layout("swapcol l")) -- colonne vers la gauche
hl.bind(mainMod .. " + CONTROL + D", hl.dsp.layout("swapcol r")) -- colonne vers la droite
hl.bind(mainMod .. " + CONTROL + W", hl.dsp.window.move({ direction = "up" })) -- fenêtre vers le haut
hl.bind(mainMod .. " + CONTROL + S", hl.dsp.window.move({ direction = "down" })) -- fenêtre vers le bas

-- Largeur de la colonne
hl.bind(mainMod .. " + SHIFT + R",           hl.dsp.layout("colresize -conf")) -- largeurs prédéfinies
hl.bind(mainMod .. " + Y",   hl.dsp.layout("fit expand")) -- remplir l’espace libre
hl.bind(mainMod .. " + CONTROL + R", hl.dsp.layout("inhibit_scroll")) -- geler / dégeler le défilement
hl.bind(mainMod .. " + minus",     hl.dsp.layout("colresize -0.05"), { repeating = true }) -- colonne plus étroite
hl.bind(mainMod .. " + equal",     hl.dsp.layout("colresize +0.05"), { repeating = true }) -- colonne plus large

-- Hauteur de la fenêtre dans la colonne
hl.bind(mainMod .. " + CONTROL + minus", hl.dsp.window.resize({ x = 0, y = -50, relative = true }), { repeating = true }) -- fenêtre moins haute
hl.bind(mainMod .. " + CONTROL + equal", hl.dsp.window.resize({ x = 0, y = 50,  relative = true }), { repeating = true }) -- fenêtre plus haute

-- Super+Ctrl+Shift : intégrer / sortir une fenêtre d’une colonne
hl.bind(mainMod .. " + CONTROL + SHIFT + A", hl.dsp.layout("consume_or_expel prev")) -- intégrer / sortir, côté précédent
hl.bind(mainMod .. " + CONTROL + SHIFT + D", hl.dsp.layout("consume_or_expel next")) -- intégrer / sortir, côté suivant



-----------------------------------
---- SHIFT : ESPACES / ALT : MONITEURS ----
-----------------------------------

-- Super+Shift : W/S = haut/bas, A = dernier visité, D = espace vide
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.focus({ workspace = "m-1" })) -- espace au-dessus
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.focus({ workspace = "m+1" })) -- espace en dessous
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.focus({ workspace = "previous_per_monitor" })) -- dernier espace visité
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.focus({ workspace = "emptym" })) -- premier espace vide

-- Super+Ctrl+Shift : envoyer la fenêtre vers l'espace du dessus / dessous
hl.bind(mainMod .. " + CONTROL + SHIFT + W", hl.dsp.window.move({ workspace = "m-1" })) -- fenêtre vers l'espace du dessus
hl.bind(mainMod .. " + CONTROL + SHIFT + S", hl.dsp.window.move({ workspace = "m+1" })) -- fenêtre vers l'espace du dessous

-- Super+Alt : focus moniteur
hl.bind(mainMod .. " + ALT + A", hl.dsp.focus({ monitor = "l" })) -- focus moniteur de gauche
hl.bind(mainMod .. " + ALT + D", hl.dsp.focus({ monitor = "r" })) -- focus moniteur de droite

-- Super+Ctrl+Alt : envoyer la fenêtre vers un moniteur
hl.bind(mainMod .. " + CONTROL + ALT + A", hl.dsp.window.move({ monitor = "l" })) -- fenêtre vers le moniteur de gauche
hl.bind(mainMod .. " + CONTROL + ALT + D", hl.dsp.window.move({ monitor = "r" })) -- fenêtre vers le moniteur de droite


-----------------------------------
---- FLECHES : FENETRES FLOTTANTES ----
-----------------------------------

local floatStep = 40 -- pixels par pression

-- Super+flèches : déplacer
hl.bind(mainMod .. " + left",  hl.dsp.window.move({ x = -floatStep, y = 0, relative = true }), { repeating = true }) -- déplacer à gauche
hl.bind(mainMod .. " + right", hl.dsp.window.move({ x = floatStep,  y = 0, relative = true }), { repeating = true }) -- déplacer à droite
hl.bind(mainMod .. " + up",    hl.dsp.window.move({ x = 0, y = -floatStep, relative = true }), { repeating = true }) -- déplacer en haut
hl.bind(mainMod .. " + down",  hl.dsp.window.move({ x = 0, y = floatStep,  relative = true }), { repeating = true }) -- déplacer en bas

-- Super+Ctrl+flèches : redimensionner
hl.bind(mainMod .. " + CONTROL + left",  hl.dsp.window.resize({ x = -floatStep, y = 0, relative = true }), { repeating = true }) -- rétrécir en largeur
hl.bind(mainMod .. " + CONTROL + right", hl.dsp.window.resize({ x = floatStep,  y = 0, relative = true }), { repeating = true }) -- agrandir en largeur
hl.bind(mainMod .. " + CONTROL + down",    hl.dsp.window.resize({ x = 0, y = -floatStep, relative = true }), { repeating = true }) -- rétrécir en hauteur
hl.bind(mainMod .. " + CONTROL + up",  hl.dsp.window.resize({ x = 0, y = floatStep,  relative = true }), { repeating = true }) -- agrandir en hauteur
