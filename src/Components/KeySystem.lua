local GuiService = game:GetService("GuiService")
local Util = require(script.Parent.Parent.Elements.Util)
local Creator = Util.Creator

local KeySystem = {}

function KeySystem.Show(options)
	local opts = options or {}
	local screenGui = Creator.NewScreenGui(opts.Name or "VortexKeyGate")
	local colors = require(script.Parent.Parent.Core.Theme).Get()
	local backdrop = Creator.New("Frame", {
		BackgroundColor3 = colors.Background,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		Parent = screenGui,
	})
	local panel = Creator.New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = colors.Surface,
		BorderSizePixel = 0,
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(380, 250),
		Parent = backdrop,
	})
	Creator.Corner(panel, 14)
	Creator.Stroke(panel, colors.Border)
	Util.Label({ Colors = colors, Bind = function() end }, panel, opts.Title or "Access verification", {
		Position = UDim2.fromOffset(22, 20),
		Size = UDim2.new(1, -44, 0, 28),
		Font = Enum.Font.GothamBold,
		TextSize = 18,
	})
	Util.Label({ Colors = colors, Bind = function() end }, panel, opts.Description or "Enter your access key to continue.", {
		Position = UDim2.fromOffset(22, 52),
		Size = UDim2.new(1, -44, 0, 34),
		TextSize = 12,
		TextColor3 = colors.Muted,
		Muted = true,
		TextWrapped = true,
	})
	local input = Creator.New("TextBox", {
		BackgroundColor3 = colors.Card,
		BorderSizePixel = 0,
		ClearTextOnFocus = false,
		Font = Enum.Font.Gotham,
		PlaceholderText = "Paste your key",
		Position = UDim2.fromOffset(22, 98),
		Size = UDim2.new(1, -44, 0, 40),
		Text = opts.SavedKey or "",
		TextColor3 = colors.Text,
		TextSize = 13,
		Parent = panel,
	})
	Creator.Corner(input, 8)
	local status = Util.Label({ Colors = colors, Bind = function() end }, panel, "", {
		Position = UDim2.fromOffset(22, 144),
		Size = UDim2.new(1, -44, 0, 20),
		TextSize = 11,
		TextColor3 = colors.Danger,
	})
	local continueButton = Util.ActionButton({ Colors = colors, Bind = function() end }, panel, "Continue", nil, UDim2.fromOffset(116, 34))
	continueButton.Position = UDim2.new(1, -138, 1, -20)
	continueButton.AnchorPoint = Vector2.new(0, 1)
	local getKeyButton = Util.ActionButton({ Colors = colors, Bind = function() end }, panel, "Get key", nil, UDim2.fromOffset(100, 34))
	getKeyButton.Position = UDim2.new(0, 22, 1, -20)
	getKeyButton.AnchorPoint = Vector2.new(0, 1)
	local busy = false
	local function validateKey()
		if busy then return end
		local key = input.Text
		if key == "" or type(opts.Validate) ~= "function" then
			status.Text = key == "" and "Enter a key to continue." or "A Validate callback is required."
			return
		end
		busy = true
		continueButton.Text = "Checking..."
		local ok, valid = pcall(opts.Validate, key)
		if not ok then
			status.Text = "Validation could not be completed."
			warn("[VortexUI] Key validation callback failed:", valid)
		elseif valid == true then
			screenGui:Destroy()
			if opts.OnSuccess then Util.ApplyCallback(opts.OnSuccess, key) end
			return
		else
			status.Text = opts.InvalidMessage or "That key is not valid."
		end
		busy = false
		continueButton.Text = "Continue"
	end
	continueButton.Activated:Connect(validateKey)
	getKeyButton.Activated:Connect(function()
		if type(opts.OnGetKey) == "function" then
			Util.ApplyCallback(opts.OnGetKey, opts.GetKeyUrl)
		elseif type(opts.GetKeyUrl) == "string" and opts.GetKeyUrl ~= "" then
			local ok, err = pcall(function() GuiService:OpenBrowserWindow(opts.GetKeyUrl) end)
			if not ok then
				status.Text = "Open this URL in your browser: " .. opts.GetKeyUrl
				warn("[VortexUI] Could not open the key URL:", err)
			end
		else
			status.Text = "No key link was configured."
		end
	end)
	if opts.SavedKey and opts.SavedKey ~= "" and type(opts.Validate) == "function" then
		task.defer(function()
			if screenGui.Parent and input.Text == opts.SavedKey then
				validateKey()
			end
		end)
	end
	return {
		ScreenGui = screenGui,
		Input = input,
		Destroy = function() screenGui:Destroy() end,
	}
end

return KeySystem
