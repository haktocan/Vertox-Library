local UserInputService = game:GetService("UserInputService")
local Util = require(script.Parent.Util)
local Creator = Util.Creator

local Slider = {}

function Slider.Create(context, parent, options)
	local opts = options or {}
	local minimum, maximum = opts.Min or 0, opts.Max or 100
	assert(maximum > minimum, "Slider Max must be greater than Min")
	local precision = math.max(0, math.floor(opts.Decimals or 0))
	local value = math.clamp(opts.Default or minimum, minimum, maximum)
	local card = Util.Card(context, parent, 70)
	local title = Util.Label(context, card, opts.Title or "Slider", {
		Position = UDim2.fromOffset(14, 8),
		Size = UDim2.new(1, -100, 0, 20),
		Font = Enum.Font.GothamBold,
	})
	local valueLabel = Util.Label(context, card, "", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -14, 0, 8),
		Size = UDim2.fromOffset(80, 20),
		TextXAlignment = Enum.TextXAlignment.Right,
		TextColor3 = context.Colors.Muted,
		Muted = true,
	})
	local bar = Creator.New("Frame", {
		Position = UDim2.new(0, 14, 0, 43),
		Size = UDim2.new(1, -28, 0, 5),
		BackgroundColor3 = context.Colors.Border,
		BorderSizePixel = 0,
		Parent = card,
	})
	Creator.Corner(bar, 3)
	local fill = Creator.New("Frame", {
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundColor3 = context.Colors.Accent,
		BorderSizePixel = 0,
		Parent = bar,
	})
	Creator.Corner(fill, 3)
	local hit = Creator.New("TextButton", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 0, 0, -10),
		Size = UDim2.new(1, 0, 1, 20),
		Text = "",
		Parent = bar,
	})
	local dragging = false
	local connections = {}
	local function set(nextValue, silent)
		local scale = 10 ^ precision
		value = math.clamp(math.floor(nextValue * scale + 0.5) / scale, minimum, maximum)
		local alpha = (value - minimum) / (maximum - minimum)
		fill.Size = UDim2.new(alpha, 0, 1, 0)
		valueLabel.Text = tostring(value)
		if not silent then Util.ApplyCallback(opts.Callback, value) end
	end
	local function updateFromX(x)
		local alpha = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
		set(minimum + (maximum - minimum) * alpha)
	end
	table.insert(connections, hit.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			updateFromX(input.Position.X)
		end
	end))
	table.insert(connections, UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			updateFromX(input.Position.X)
		end
	end))
	table.insert(connections, UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end))
	card.AncestryChanged:Connect(function(_, newParent)
		if not newParent then
			for _, connection in ipairs(connections) do connection:Disconnect() end
			table.clear(connections)
		end
	end)
	set(value, true)
	return { Frame = card, Get = function() return value end, Set = function(_, nextValue) set(nextValue) end }
end

return Slider
