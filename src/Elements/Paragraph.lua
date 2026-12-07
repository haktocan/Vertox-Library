local Util = require(script.Parent.Util)
local Creator = Util.Creator

local Paragraph = {}

function Paragraph.Create(context, parent, options)
	local opts = options or {}
	local card = Util.Card(context, parent, opts.Title and 74 or 54)
	local titleHeight = opts.Title and 22 or 0
	local titleLabel
	if opts.Title then
		titleLabel = Util.Label(context, card, opts.Title, {
			Position = UDim2.fromOffset(14, 8),
			Size = UDim2.new(1, -28, 0, 20),
			Font = Enum.Font.GothamBold,
		})
	end
	local body = Util.Label(context, card, opts.Content or opts.Description or "", {
		Position = UDim2.fromOffset(14, 8 + titleHeight),
		Size = UDim2.new(1, -28, 1, -(16 + titleHeight)),
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
		TextSize = 12,
		TextColor3 = context.Colors.Muted,
		Muted = true,
	})
	return {
		Frame = card,
		SetContent = function(_, value)
			body.Text = tostring(value)
		end,
		SetTitle = function(_, value)
			if titleLabel then titleLabel.Text = tostring(value) end
		end,
	}
end

return Paragraph
