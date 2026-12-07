local Creator = require(script.Parent.Parent.Core.Creator)

local Util = {}
Util.Creator = Creator

function Util.Card(context, parent, height)
	local colors = context.Colors
	local frame = Creator.New("Frame", {
		BackgroundColor3 = colors.Card,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, height),
		Parent = parent,
	})
	Creator.Corner(frame, 10)
	context:Bind(frame, "BackgroundColor3", "Card")
	return frame
end

function Util.Label(context, parent, text, properties)
	local props = properties or {}
	props.BackgroundTransparency = 1
	props.Font = props.Font or Enum.Font.GothamMedium
	props.Text = text or ""
	props.TextColor3 = props.TextColor3 or context.Colors.Text
	props.TextSize = props.TextSize or 13
	props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
	props.TextYAlignment = props.TextYAlignment or Enum.TextYAlignment.Center
	props.Parent = parent
	local label = Creator.New("TextLabel", props)
	context:Bind(label, "TextColor3", props.Muted and "Muted" or "Text")
	return label
end

function Util.ActionButton(context, parent, text, callback, size)
	local button = Creator.New("TextButton", {
		AutoButtonColor = false,
		BackgroundColor3 = context.Colors.Surface,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamMedium,
		Size = size or UDim2.fromOffset(100, 34),
		Text = text or "",
		TextColor3 = context.Colors.Text,
		TextSize = 12,
		Parent = parent,
	})
	Creator.Corner(button, 8)
	Creator.Stroke(button, context.Colors.Border)
	context:Bind(button, "BackgroundColor3", "Surface")
	context:Bind(button, "TextColor3", "Text")
	button.Activated:Connect(function()
		if callback then
			Util.ApplyCallback(callback)
		end
	end)
	return button
end

function Util.ApplyCallback(callback, ...)
	if callback then
		local ok, err = pcall(callback, ...)
		if not ok then
			warn("[VortexUI] Callback failed:", err)
		end
	end
end

return Util
