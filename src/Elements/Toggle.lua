local Util = require(script.Parent.Util)
local Creator = Util.Creator

local Toggle = {}

function Toggle.Create(context, parent, options)
	local opts = options or {}
	local value = opts.Default == true
	local card = Util.Card(context, parent, 54)
	local title = Util.Label(context, card, opts.Title or "Toggle", {
		Position = UDim2.fromOffset(14, 0),
		Size = UDim2.new(1, -82, 1, 0),
		Font = Enum.Font.GothamBold,
	})
	local track = Creator.New("TextButton", {
		AutoButtonColor = false,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.fromOffset(42, 24),
		BackgroundColor3 = value and context.Colors.Accent or context.Colors.Border,
		BorderSizePixel = 0,
		Text = "",
		Parent = card,
	})
	Creator.Corner(track, 12)
	local knob = Creator.New("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = value and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
		Size = UDim2.fromOffset(18, 18),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Parent = track,
	})
	Creator.Corner(knob, 9)
	local function set(nextValue, silent)
		value = nextValue == true
		Creator.Tween(track, 0.22, { BackgroundColor3 = value and context.Colors.Accent or context.Colors.Border })
		Creator.Tween(knob, 0.22, { Position = value and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0) })
		if not silent then Util.ApplyCallback(opts.Callback, value) end
	end
	track.Activated:Connect(function() set(not value) end)
	return { Frame = card, Get = function() return value end, Set = function(_, nextValue) set(nextValue) end }
end

return Toggle
