local Util = require(script.Parent.Util)
local Creator = Util.Creator

local Button = {}

function Button.Create(context, parent, options)
	local opts = options or {}
	local card = Util.Card(context, parent, opts.Description and 68 or 54)
	local button = Creator.New("TextButton", {
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Text = "",
		Parent = card,
	})
	local resolvedIcon = opts.Icon and require(script.Parent.Parent.Core.Icons).Resolve(opts.Icon)
	local iconText = resolvedIcon and (resolvedIcon.Text or "◇") or "›"
	if resolvedIcon and resolvedIcon.Image then
		Creator.New("ImageLabel", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			Image = resolvedIcon.Image,
			ImageColor3 = context.Colors.Accent,
			Position = UDim2.new(1, -26, 0.5, 0),
			Size = UDim2.fromOffset(18, 18),
			Parent = card,
		})
	else
		Util.Label(context, card, iconText, {
			Position = UDim2.new(1, -38, 0, 0),
			Size = UDim2.fromOffset(24, 54),
			TextSize = 18,
			TextColor3 = context.Colors.Accent,
		})
	end
	local title = Util.Label(context, card, opts.Title or "Action", {
		Position = UDim2.fromOffset(14, opts.Description and 10 or 0),
		Size = UDim2.new(1, -58, 0, opts.Description and 22 or 54),
		Font = Enum.Font.GothamBold,
	})
	if opts.Description then
		Util.Label(context, card, opts.Description, {
			Position = UDim2.fromOffset(14, 34),
			Size = UDim2.new(1, -58, 0, 18),
			TextSize = 11,
			TextColor3 = context.Colors.Muted,
			Muted = true,
		})
	end
	button.Activated:Connect(function()
		Creator.Tween(card, 0.16, { BackgroundColor3 = context.Colors.Surface })
		task.delay(0.18, function()
			if card.Parent then Creator.Tween(card, 0.22, { BackgroundColor3 = context.Colors.Card }) end
		end)
		Util.ApplyCallback(opts.Callback)
	end)
	return { Frame = card, Button = button, SetTitle = function(_, value) title.Text = tostring(value) end }
end

return Button
