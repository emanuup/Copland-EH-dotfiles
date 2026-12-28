-- Regla genérica: sirve para cualquier pantalla
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

-- Ajustes personales (opcional): crea monitors_local.lua para tus pantallas
local personal = os.getenv("HOME") .. "/.config/hypr/monitors_local.lua"
local f = io.open(personal)
if f then
    f:close()
    dofile(personal)
end
