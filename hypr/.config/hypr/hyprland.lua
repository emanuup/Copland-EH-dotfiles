---@module 'hl'

-- Arranque
hl.on("hyprland.start", function()
    hl.exec_cmd(os.getenv("HOME") .. "/.config/hypr/initial-boot.sh")
    hl.exec_cmd("awww-daemon")
end)

-- Orden de carga: primero los valores por defecto, luego los del usuario
package.loaded["wallust.wallust-hyprland"] = nil
require("wallust.wallust-hyprland")
require("configs.Keybinds")
require("configs.Startup_Apps")
require("UserConfigs.Startup_Apps")
require("configs.ENVariables")
require("UserConfigs.ENVariables")
require("configs.Laptops")
require("UserConfigs.Laptops")
require("UserConfigs.LaptopDisplay")
require("configs.WindowRules")
require("UserConfigs.WindowRules")
require("configs.SystemSettings")
require("UserConfigs.UserDecorations")
require("UserConfigs.UserAnimations")
require("UserConfigs.UserKeybinds")
require("UserConfigs.UserSettings")
require("UserConfigs.01-UserDefaults")
require("monitors")
require("workspaces")
