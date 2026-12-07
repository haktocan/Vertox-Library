local Util = require(script.Parent.Util)
local Creator = Util.Creator

local Dropdown = {}

function Dropdown.Create(context, parent, options)
	local opts = options or {}
	local choices = opts.Options or {}
	local multiple = opts.Multiple == true
	local selected = {}
	if multiple then
		for _, item in ipairs(opts.Default or {}) do selected[item] = true end
	elseif opts.Default ~= nil then
		selected[opts.Default] = true
	end
	local open = false
	local card = Util.Card(context, parent, 76)
	Util.Label(context, card, opts.Title or "Choose an option", {
		Position = UDim2.fromOffset(14, 6),
		Size = UDim2.new(1, -28, 0, 18),
		Font = Enum.Font.GothamBold,
	})
	local trigger = Creator.New("TextButton", {
		AutoButtonColor = false,
		BackgroundColor3 = context.Colors.Surface,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(12, 30),
		Size = UDim2.new(1, -24, 0, 34),
		Font = Enum.Font.Gotham,
		Text = "",
		TextSize = 12,
		Parent = card,
	})
	Creator.Corner(trigger, 7)
	context:Bind(trigger, "BackgroundColor3", "Surface")
	local summary = Util.Label(context, trigger, "", {
		Position = UDim2.fromOffset(10, 0),
		Size = UDim2.new(1, -32, 1, 0),
		TextSize = 12,
	})
	Util.Label(context, trigger, "⌄", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -6, 0, 0),
		Size = UDim2.fromOffset(22, 34),
		TextSize = 17,
		TextColor3 = context.Colors.Muted,
		Muted = true,
	})
	local popover = Creator.New("Frame", {
		BackgroundColor3 = context.Colors.Surface,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 1, 5),
		Size = UDim2.new(1, 0, 0, 0),
		Visible = false,
		ZIndex = 5,
		Parent = card,
	})
	Creator.Corner(popover, 8)
	Creator.Stroke(popover, context.Colors.Border)
	context:Bind(popover, "BackgroundColor3", "Surface")
	local search = Creator.New("TextBox", {
		BackgroundColor3 = context.Colors.Card,
		BorderSizePixel = 0,
		ClearTextOnFocus = false,
		Font = Enum.Font.Gotham,
		PlaceholderText = "Search...",
		Position = UDim2.fromOffset(8, 8),
		Size = UDim2.new(1, -16, 0, 30),
		Text = "",
		TextColor3 = context.Colors.Text,
		TextSize = 11,
		ZIndex = 6,
		Parent = popover,
	})
	Creator.Corner(search, 6)
	local list = Creator.New("ScrollingFrame", {
		Active = true,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(6, 44),
		Size = UDim2.new(1, -12, 1, -50),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 3,
		ZIndex = 6,
		Parent = popover,
	})
	Creator.New("UIListLayout", { Padding = UDim.new(0, 2), Parent = list })
	local optionButtons = {}
	local function summaryText()
		local chosen = {}
		for _, item in ipairs(choices) do
			if selected[item] then table.insert(chosen, tostring(item)) end
		end
		if #chosen == 0 then return opts.Placeholder or "Select..." end
		return table.concat(chosen, ", ")
	end
	local function notify()
		if multiple then
			local result = {}
			for _, item in ipairs(choices) do if selected[item] then table.insert(result, item) end end
			Util.ApplyCallback(opts.Callback, result)
		else
			for _, item in ipairs(choices) do
				if selected[item] then Util.ApplyCallback(opts.Callback, item); break end
			end
		end
		summary.Text = summaryText()
	end
	local function rebuild()
		for _, button in ipairs(optionButtons) do button:Destroy() end
		table.clear(optionButtons)
		local needle = string.lower(search.Text)
		for _, item in ipairs(choices) do
			local choice = item
			local text = tostring(choice)
			if needle == "" or string.find(string.lower(text), needle, 1, true) then
				local button = Creator.New("TextButton", {
					AutoButtonColor = false,
					BackgroundColor3 = selected[choice] and context.Colors.Card or context.Colors.Surface,
					BorderSizePixel = 0,
					Size = UDim2.new(1, -2, 0, 30),
					Font = Enum.Font.Gotham,
					Text = (selected[choice] and "✓  " or "") .. text,
					TextColor3 = context.Colors.Text,
					TextSize = 11,
					TextXAlignment = Enum.TextXAlignment.Left,
					ZIndex = 7,
					Parent = list,
				})
				Creator.Corner(button, 5)
				button.Activated:Connect(function()
					if multiple then
						selected[choice] = not selected[choice]
					else
						table.clear(selected)
						selected[choice] = true
						open = false
						popover.Visible = false
						popover.Size = UDim2.new(1, 0, 0, 0)
					end
					rebuild()
					notify()
				end)
				table.insert(optionButtons, button)
			end
		end
	end
	search:GetPropertyChangedSignal("Text"):Connect(rebuild)
	trigger.Activated:Connect(function()
		open = not open
		popover.Visible = open
		Creator.Tween(popover, 0.2, { Size = UDim2.new(1, 0, 0, open and 190 or 0) })
		if open then rebuild() end
	end)
	summary.Text = summaryText()
	rebuild()
	card.Parent = parent
	return {
		Frame = card,
		Get = function()
			if multiple then
				local result = {}
				for _, item in ipairs(choices) do if selected[item] then table.insert(result, item) end end
				return result
			end
			for _, item in ipairs(choices) do if selected[item] then return item end end
			return nil
		end,
		Set = function(_, value)
			table.clear(selected)
			if multiple and type(value) == "table" then
				for _, item in ipairs(value) do selected[item] = true end
			elseif not multiple and value ~= nil then
				selected[value] = true
			end
			summary.Text = summaryText()
			rebuild()
		end,
	}
end

return Dropdown
