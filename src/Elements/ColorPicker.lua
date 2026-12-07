local UserInputService = game:GetService("UserInputService")
local Util = require(script.Parent.Util)
local Creator = Util.Creator

local ColorPicker = {}

function ColorPicker.Create(context, parent, options)
	local opts = options or {}
	local color = opts.Default or context.Colors.Accent
	local h, s, v = color:ToHSV()
	local card = Util.Card(context, parent, 60)
	Util.Label(context, card, opts.Title or "Color", {
		Position = UDim2.fromOffset(14, 0),
		Size = UDim2.new(1, -110, 1, 0),
		Font = Enum.Font.GothamBold,
	})
	local swatch = Creator.New("TextButton", {
		AutoButtonColor = false,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.fromOffset(76, 32),
		BackgroundColor3 = color,
		BorderSizePixel = 0,
		Text = "",
		Parent = card,
	})
	Creator.Corner(swatch, 8)
	local panel = Creator.New("Frame", {
		BackgroundColor3 = context.Colors.Surface,
		BorderSizePixel = 0,
		Position = UDim2.new(1, -218, 1, 6),
		Size = UDim2.fromOffset(204, 0),
		Visible = false,
		ZIndex = 8,
		Parent = card,
	})
	Creator.Corner(panel, 9)
	Creator.Stroke(panel, context.Colors.Border)
	local spectrum = Creator.New("Frame", {
		BackgroundColor3 = Color3.fromHSV(h, 1, 1),
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(10, 50),
		Size = UDim2.new(1, -20, 0, 112),
		Parent = panel,
		ZIndex = 9,
	})
	Creator.Corner(spectrum, 5)
	local whiteLayer = Creator.New("Frame", {
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		Parent = spectrum,
		ZIndex = 10,
	})
	Creator.Corner(whiteLayer, 5)
	Creator.New("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 1),
		}),
		Parent = whiteLayer,
	})
	local darkLayer = Creator.New("Frame", {
		BackgroundColor3 = Color3.new(0, 0, 0),
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		Parent = spectrum,
		ZIndex = 11,
	})
	Creator.Corner(darkLayer, 5)
	Creator.New("UIGradient", {
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(1, 0),
		}),
		Parent = darkLayer,
	})
	local spectrumHit = Creator.New("TextButton", {
		Active = true,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Text = "",
		Parent = spectrum,
		ZIndex = 12,
	})
	local marker = Creator.New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		Position = UDim2.new(s, 0, 1 - v, 0),
		Size = UDim2.fromOffset(10, 10),
		Parent = spectrum,
		ZIndex = 13,
	})
	Creator.Corner(marker, 5)
	Creator.Stroke(marker, Color3.new(1, 1, 1))
	local hueBar = Creator.New("TextButton", {
		Active = true,
		AutoButtonColor = false,
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(10, 170),
		Size = UDim2.new(1, -20, 0, 12),
		Text = "",
		Parent = panel,
		ZIndex = 10,
	})
	Creator.Corner(hueBar, 6)
	local hueSequence = {}
	for index = 0, 6 do
		table.insert(hueSequence, ColorSequenceKeypoint.new(index / 6, Color3.fromHSV(index / 6, 1, 1)))
	end
	Creator.New("UIGradient", {
		Color = ColorSequence.new(hueSequence),
		Parent = hueBar,
	})
	local field = Creator.New("TextBox", {
		BackgroundColor3 = context.Colors.Card,
		BorderSizePixel = 0,
		ClearTextOnFocus = false,
		Font = Enum.Font.Gotham,
		Position = UDim2.fromOffset(10, 10),
		Size = UDim2.new(1, -20, 0, 30),
		Text = "",
		TextColor3 = context.Colors.Text,
		TextSize = 12,
		PlaceholderText = "#RRGGBB",
		Parent = panel,
		ZIndex = 9,
	})
	Creator.Corner(field, 6)
	local function set(nextColor, notify)
		color = nextColor
		h, s, v = color:ToHSV()
		swatch.BackgroundColor3 = color
		spectrum.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
		marker.Position = UDim2.new(s, 0, 1 - v, 0)
		field.Text = string.format("#%02X%02X%02X", math.floor(color.R * 255 + 0.5), math.floor(color.G * 255 + 0.5), math.floor(color.B * 255 + 0.5))
		if notify then Util.ApplyCallback(opts.Callback, color) end
	end
	local draggingSpectrum = false
	local draggingHue = false
	local connections = {}
	local function updateSpectrum(input)
		local alphaX = math.clamp((input.Position.X - spectrum.AbsolutePosition.X) / spectrum.AbsoluteSize.X, 0, 1)
		local alphaY = math.clamp((input.Position.Y - spectrum.AbsolutePosition.Y) / spectrum.AbsoluteSize.Y, 0, 1)
		s = alphaX
		v = 1 - alphaY
		set(Color3.fromHSV(h, s, v), true)
	end
	local function updateHue(input)
		h = math.clamp((input.Position.X - hueBar.AbsolutePosition.X) / hueBar.AbsoluteSize.X, 0, 1)
		set(Color3.fromHSV(h, s, v), true)
	end
	table.insert(connections, spectrumHit.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			draggingSpectrum = true
			updateSpectrum(input)
		end
	end))
	table.insert(connections, hueBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			draggingHue = true
			updateHue(input)
		end
	end))
	table.insert(connections, UserInputService.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			if draggingSpectrum then updateSpectrum(input) end
			if draggingHue then updateHue(input) end
		end
	end))
	table.insert(connections, UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			draggingSpectrum = false
			draggingHue = false
		end
	end))
	card.AncestryChanged:Connect(function(_, newParent)
		if not newParent then
			for _, connection in ipairs(connections) do connection:Disconnect() end
			table.clear(connections)
		end
	end)
	field.FocusLost:Connect(function()
		local hex = field.Text:gsub("#", "")
		if #hex == 6 and hex:match("^%x+$") then
			local red = tonumber(hex:sub(1, 2), 16)
			local green = tonumber(hex:sub(3, 4), 16)
			local blue = tonumber(hex:sub(5, 6), 16)
			set(Color3.fromRGB(red, green, blue), true)
		else
			field.Text = string.format("#%02X%02X%02X", math.floor(color.R * 255 + 0.5), math.floor(color.G * 255 + 0.5), math.floor(color.B * 255 + 0.5))
		end
	end)
	swatch.Activated:Connect(function()
		panel.Visible = not panel.Visible
		Creator.Tween(panel, 0.2, { Size = UDim2.fromOffset(204, panel.Visible and 194 or 0) })
	end)
	set(color, false)
	card.Parent = parent
	return {
		Frame = card,
		Get = function() return color end,
		Set = function(_, value)
			assert(typeof(value) == "Color3", "ColorPicker.Set expects Color3")
			set(value, true)
		end,
	}
end

return ColorPicker
