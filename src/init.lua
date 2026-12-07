local Window = require(script.Components.Window)
local Theme = require(script.Core.Theme)
local Creator = require(script.Core.Creator)
local Icons = require(script.Core.Icons)
local ConfigManager = require(script.Core.ConfigManager)
local KeySystem = require(script.Components.KeySystem)
local Notification = require(script.Components.Notification)

return {
	Window = Window,
	Theme = Theme,
	Creator = Creator,
	Icons = Icons,
	ConfigManager = ConfigManager,
	KeySystem = KeySystem,
	Notification = Notification,
	Version = "1.0.0",
}
