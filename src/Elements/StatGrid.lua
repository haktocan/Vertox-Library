local Util = require(script.Parent.Util)
local Creator = Util.Creator

local StatGrid = {}

function StatGrid.Create(context, parent, options)
	local opts = options or {}
	local items = opts.Items or {}
	local columns = math.clamp(opts.Columns or 2, 2, 3)
	local root = Creator.New("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 72),
	})
	local grid = Creator.New("UIGridLayout", {
		CellPadding = UDim2.fromOffset(8, 8),
		CellSize = UDim2.new(1 / columns, -8, 0, 72),
		FillDirectionMaxCells = columns,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = root,
	})
	local values = {}
	for index, item in ipairs(items) do
		local card = Util.Card(context, root, 72)
		card.LayoutOrder = index
		local value = Util.Label(context, card, tostring(item.Value or "—"), {
			Position = UDim2.fromOffset(12, 12),
			Size = UDim2.new(1, -24, 0, 26),
			Font = Enum.Font.GothamBold,
			TextSize = 20,
		})
		local label = Util.Label(context, card, tostring(item.Title or item.Label or "Stat"), {
			Position = UDim2.fromOffset(12, 41),
			Size = UDim2.new(1, -24, 0, 18),
			TextSize = 10,
			TextColor3 = context.Colors.Muted,
			Muted = true,
		})
		values[item.Title or item.Label or tostring(index)] = value
		if item.Color then
			Creator.Gradient(card, item.Color, context.Colors.Card, 0)
		end
		label.Parent = card
	end
	root.Parent = parent
	return {
		Frame = root,
		SetValue = function(_, key, value)
			if values[key] then values[key].Text = tostring(value) end
		end,
	}
end

return StatGrid
