local Util = require(script.Parent.Util)
local Creator = Util.Creator

local Input = {}

function Input.Create(context, parent, options)
	local opts = options or {}
	local multiLine = opts.Multiline == true
	local card = Util.Card(context, parent, multiLine and 96 or 72)
	Util.Label(context, card, opts.Title or "Input", {
		Position = UDim2.fromOffset(14, 6),
		Size = UDim2.new(1, -28, 0, 18),
		Font = Enum.Font.GothamBold,
	})
	local box = Creator.New("TextBox", {
		BackgroundColor3 = context.Colors.Surface,
		BorderSizePixel = 0,
		ClearTextOnFocus = false,
		Font = Enum.Font.Gotham,
		MultiLine = multiLine,
		PlaceholderText = opts.Placeholder or "Type here...",
		Position = UDim2.fromOffset(12, 30),
		Size = UDim2.new(1, -24, 0, multiLine and 54 or 30),
		Text = opts.Default or "",
		TextColor3 = context.Colors.Text,
		PlaceholderColor3 = context.Colors.Muted,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = multiLine and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center,
		Parent = card,
	})
	Creator.Corner(box, 7)
	context:Bind(box, "BackgroundColor3", "Surface")
	context:Bind(box, "TextColor3", "Text")
	box.FocusLost:Connect(function(enterPressed)
		Util.ApplyCallback(opts.Callback, box.Text, enterPressed)
	end)
	return {
		Frame = card,
		TextBox = box,
		Get = function() return box.Text end,
		Set = function(_, value) box.Text = tostring(value) end,
	}
end

return Input
