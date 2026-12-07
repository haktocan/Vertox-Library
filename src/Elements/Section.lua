local Util = require(script.Parent.Util)
local Creator = Util.Creator

local Section = {}

function Section.Create(context, parent, options)
	local opts = options or {}
	local expanded = opts.Collapsed ~= true
	local root = Creator.New("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 38),
	})
	local header = Creator.New("TextButton", {
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 32),
		Text = "",
		Parent = root,
	})
	local title = Util.Label(context, header, string.upper(opts.Title or "SECTION"), {
		Font = Enum.Font.GothamBold,
		Position = UDim2.fromOffset(2, 0),
		Size = UDim2.new(1, -28, 1, 0),
		TextSize = 11,
		TextColor3 = context.Colors.Muted,
		Muted = true,
	})
	local mark = Util.Label(context, header, expanded and "⌄" or "›", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -4, 0.5, 0),
		Size = UDim2.fromOffset(20, 20),
		TextSize = 17,
		TextColor3 = context.Colors.Muted,
		Muted = true,
	})
	local content = Creator.New("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, 34),
		Size = UDim2.new(1, 0, 0, 0),
		Visible = expanded,
		Parent = root,
	})
	local layout = Creator.New("UIListLayout", {
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = content,
	})
	local function update()
		local height = expanded and (layout.AbsoluteContentSize.Y) or 0
		content.Visible = expanded
		content.Size = UDim2.new(1, 0, 0, height)
		root.Size = UDim2.new(1, 0, 0, 34 + height)
		mark.Text = expanded and "⌄" or "›"
	end
	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(update)
	header.Activated:Connect(function()
		expanded = not expanded
		update()
	end)
	root.Parent = parent
	return {
		Frame = root,
		Content = content,
		SetCollapsed = function(_, collapsed)
			expanded = not collapsed
			update()
		end,
	}
end

return Section
