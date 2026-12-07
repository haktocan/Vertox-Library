local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VortexUI = require(ReplicatedStorage:WaitForChild("VortexUI"))

local function createDemo()
	local window = VortexUI.Window.new({
		Title = "VortexUI",
		ToggleKey = Enum.KeyCode.RightShift,
	})

	local overview = window:Tab({ Title = "Overview", Icon = "lucide:home" })
	overview:ProfileBanner({
		Greeting = "Welcome back",
		Detail = "Studio preview · Responsive layout",
	})
	overview:StatGrid({
		Columns = 3,
		Items = {
			{ Title = "FPS", Value = "60" },
			{ Title = "Players", Value = #game:GetService("Players"):GetPlayers() },
			{ Title = "Mode", Value = "Studio" },
		},
	})
	overview:Section({ Title = "Components" })
	overview:Paragraph({
		Title = "A modular interface",
		Content = "VortexUI is a client-side UI toolkit for Roblox experiences. It does not execute or inject game scripts.",
	})
	overview:Button({
		Title = "Show notification",
		Description = "Preview the stacked toast component.",
		Icon = "bell",
		Callback = function()
			window:Notify({ Title = "All set", Content = "The notification system is working." })
		end,
	})

	local controls = window:Tab({ Title = "Controls", Icon = "sliders" })
	controls:Toggle({ Title = "Enable feature", Default = true, Callback = function(value) print("Toggle:", value) end })
	controls:Slider({ Title = "Volume", Min = 0, Max = 100, Default = 65, Callback = function(value) print("Volume:", value) end })
	controls:Dropdown({
		Title = "Display mode",
		Options = { "Compact", "Comfortable", "Spacious" },
		Default = "Comfortable",
		Callback = function(value) print("Display mode:", value) end,
	})
	controls:Input({ Title = "Nickname", Placeholder = "Enter a display label" })
	controls:Keybind({ Title = "Shortcut", Default = Enum.KeyCode.G, Callback = function() print("Shortcut pressed") end })
	controls:ColorPicker({ Title = "Accent color", Default = VortexUI.Theme.Get().Accent })

	local settings = window:Tab({ Title = "Settings", Icon = "settings" })
	settings:Section({ Title = "Appearance" })
	settings:Dropdown({
		Title = "Theme",
		Options = VortexUI.Theme.List(),
		Default = VortexUI.Theme.GetName(),
		Callback = function(themeName) window:SetTheme(themeName) end,
	})
	settings:Button({
		Title = "Save demo config",
		Description = "Stores this sample config in memory for the current client session.",
		Callback = function()
			local ok, err = VortexUI.ConfigManager.Save("demo", { Theme = VortexUI.Theme.GetName() })
			window:Notify({ Title = ok and "Saved" or "Could not save", Content = ok and "Demo config saved for this session." or tostring(err) })
		end,
	})
	settings:Button({
		Title = "Load demo config",
		Description = "Restores the saved theme from this client session.",
		Callback = function()
			local config, err = VortexUI.ConfigManager.Load("demo")
			if not config then
				window:Notify({ Title = "Could not load", Content = tostring(err) })
				return
			end
			if config.Theme then window:SetTheme(config.Theme) end
			window:Notify({ Title = "Loaded", Content = "Demo settings restored." })
		end,
	})
	settings:Button({
		Title = "Show key verification",
		Description = "Demonstrates optional app-level validation, without saving secrets.",
		Callback = function()
			VortexUI.KeySystem.Show({
				Title = "Demo verification",
				Validate = function(key) return key == "VORTEX-DEMO" end,
				OnSuccess = function() window:Notify({ Title = "Verified", Content = "The demo key was accepted." }) end,
				GetKeyUrl = "https://create.roblox.com/",
			})
		end,
	})

	return window
end

VortexUI.KeySystem.Show({
	Title = "VortexUI demo access",
	Description = "Enter VORTEX-DEMO to preview the component showcase.",
	Validate = function(key) return key == "VORTEX-DEMO" end,
	GetKeyUrl = "https://create.roblox.com/",
	OnSuccess = function() createDemo() end,
})
