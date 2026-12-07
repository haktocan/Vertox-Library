local Util = require(script.Parent.Parent.Elements.Util)
local Creator = Util.Creator

local Notification = {}

function Notification.Create(context, screenGui)
	local holder = Creator.New("Frame", {
		AnchorPoint = Vector2.new(1, 1),
		BackgroundTransparency = 1,
		Position = UDim2.new(1, -22, 1, -22),
		Size = UDim2.fromOffset(320, 300),
		Parent = screenGui,
	})
	Creator.New("UIListLayout", {
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		VerticalAlignment = Enum.VerticalAlignment.Bottom,
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = holder,
	})
	local order = 0

	local function show(options)
		local opts = options or {}
		local duration = math.max(1, opts.Duration or 4)
		order = order + 1
		local card = Util.Card(context, holder, 68)
		card.LayoutOrder = -order
		card.ClipsDescendants = true
		local resolvedIcon = require(script.Parent.Parent.Core.Icons).Resolve(opts.Icon or "•")
		local icon
		if resolvedIcon.Image then
			icon = Creator.New("ImageLabel", {
				BackgroundTransparency = 1,
				Image = resolvedIcon.Image,
				ImageColor3 = opts.Color or context.Colors.Accent,
				Position = UDim2.fromOffset(16, 15),
				Size = UDim2.fromOffset(20, 20),
				Parent = card,
			})
		else
			icon = Util.Label(context, card, resolvedIcon.Text or "•", {
				Position = UDim2.fromOffset(13, 9),
				Size = UDim2.fromOffset(28, 28),
				Font = Enum.Font.GothamBold,
				TextSize = 17,
				TextColor3 = opts.Color or context.Colors.Accent,
			})
		end
		local heading = Util.Label(context, card, opts.Title or "Notification", {
			Position = UDim2.fromOffset(48, 9),
			Size = UDim2.new(1, -62, 0, 20),
			Font = Enum.Font.GothamBold,
		})
		local message = Util.Label(context, card, opts.Content or opts.Message or "", {
			Position = UDim2.fromOffset(48, 31),
			Size = UDim2.new(1, -62, 0, 18),
			TextSize = 11,
			TextColor3 = context.Colors.Muted,
			Muted = true,
		})
		icon.Parent = card
		heading.Parent = card
		message.Parent = card
		local progress = Creator.New("Frame", {
			BackgroundColor3 = opts.Color or context.Colors.Accent,
			BorderSizePixel = 0,
			Position = UDim2.new(0, 0, 1, -2),
			Size = UDim2.new(1, 0, 0, 2),
			Parent = card,
		})
		Creator.Tween(progress, duration, { Size = UDim2.new(0, 0, 0, 2) })
		Creator.Tween(card, 0.25, { BackgroundTransparency = 0 })
		task.delay(duration, function()
			if card.Parent then
				Creator.Tween(card, 0.2, { BackgroundTransparency = 1 })
				task.delay(0.22, function()
					if card.Parent then card:Destroy() end
				end)
			end
		end)
		return card
	end

	return { Show = show, Destroy = function() holder:Destroy() end }
end

return Notification
