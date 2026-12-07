local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Creator = require(script.Parent.Parent.Core.Creator)
local Theme = require(script.Parent.Parent.Core.Theme)
local Notification = require(script.Parent.Notification)
local Icons = require(script.Parent.Parent.Core.Icons)
local Window = {}

local elementModules = {
	Section = require(script.Parent.Parent.Elements.Section),
	Paragraph = require(script.Parent.Parent.Elements.Paragraph),
	ProfileBanner = require(script.Parent.Parent.Elements.ProfileBanner),
	StatGrid = require(script.Parent.Parent.Elements.StatGrid),
	Button = require(script.Parent.Parent.Elements.Button),
	Toggle = require(script.Parent.Parent.Elements.Toggle),
	Slider = require(script.Parent.Parent.Elements.Slider),
	Dropdown = require(script.Parent.Parent.Elements.Dropdown),
	Input = require(script.Parent.Parent.Elements.Input),
	Keybind = require(script.Parent.Parent.Elements.Keybind),
	ColorPicker = require(script.Parent.Parent.Elements.ColorPicker),
}

local function makeTabMethods(tab, context, page)
	for name, module in pairs(elementModules) do
		local createElement = module.Create
		tab[name] = function(_, options)
			return createElement(context, page, options or {})
		end
	end
	tab.AddSection = tab.Section
	tab.AddParagraph = tab.Paragraph
	tab.AddButton = tab.Button
	tab.AddToggle = tab.Toggle
	tab.AddSlider = tab.Slider
	tab.AddDropdown = tab.Dropdown
	tab.AddInput = tab.Input
	tab.AddKeybind = tab.Keybind
	tab.AddColorPicker = tab.ColorPicker
	tab.AddStatGrid = tab.StatGrid
	tab.AddProfileBanner = tab.ProfileBanner
	return tab
end

function Window.new(options)
	local opts = options or {}
	local screenGui = Creator.NewScreenGui(opts.Name or "VortexUI")
	local colors = Theme.Get()
	local bindings = {}
	local context = { Colors = colors }
	function context:Bind(instance, property, themeKey)
		table.insert(bindings, { Instance = instance, Property = property, Key = themeKey })
	end

	local panel = Creator.New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = colors.Background,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.new(0.86, 0, 0.84, 0),
		Parent = screenGui,
	})
	Creator.Corner(panel, 13)
	Creator.Stroke(panel, colors.Border)
	local launcher = Creator.New("TextButton", {
		AutoButtonColor = false,
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundColor3 = colors.Accent,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.fromOffset(42, 42),
		Text = "V",
		TextColor3 = Color3.new(1, 1, 1),
		TextSize = 15,
		Visible = false,
		Parent = screenGui,
		ZIndex = 20,
	})
	Creator.Corner(launcher, 14)
	context:Bind(launcher, "BackgroundColor3", "Accent")
	local constraint = Creator.New("UISizeConstraint", {
		MinSize = Vector2.new(300, 260),
		MaxSize = Vector2.new(960, 660),
		Parent = panel,
	})
	local topbar = Creator.New("Frame", {
		BackgroundColor3 = colors.Surface,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 48),
		Parent = panel,
	})
	local title = Creator.New("TextLabel", {
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Position = UDim2.fromOffset(18, 0),
		Size = UDim2.new(1, -130, 1, 0),
		Text = opts.Title or "VortexUI",
		TextColor3 = colors.Text,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = topbar,
	})
	local minimize = Creator.New("TextButton", {
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		Position = UDim2.new(1, -88, 0, 0),
		Size = UDim2.fromOffset(40, 48),
		Text = "−",
		TextColor3 = colors.Muted,
		TextSize = 20,
		Parent = topbar,
	})
	local maximize = Creator.New("TextButton", {
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		Position = UDim2.new(1, -50, 0, 0),
		Size = UDim2.fromOffset(40, 48),
		Text = "□",
		TextColor3 = colors.Muted,
		TextSize = 14,
		Parent = topbar,
	})
	local close = Creator.New("TextButton", {
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		Position = UDim2.new(1, -34, 0, 0),
		Size = UDim2.fromOffset(34, 48),
		Text = "×",
		TextColor3 = colors.Muted,
		TextSize = 20,
		Parent = topbar,
	})
	context:Bind(panel, "BackgroundColor3", "Background")
	context:Bind(topbar, "BackgroundColor3", "Surface")
	context:Bind(title, "TextColor3", "Text")
	context:Bind(minimize, "TextColor3", "Muted")
	context:Bind(maximize, "TextColor3", "Muted")
	context:Bind(close, "TextColor3", "Muted")

	local sidebar = Creator.New("Frame", {
		BackgroundColor3 = colors.Surface,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(0, 48),
		Size = UDim2.new(0, 194, 1, -48),
		Parent = panel,
	})
	context:Bind(sidebar, "BackgroundColor3", "Surface")
	local nav = Creator.New("ScrollingFrame", {
		Active = true,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(10, 12),
		Size = UDim2.new(1, -20, 1, -100),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 2,
		Parent = sidebar,
	})
	Creator.New("UIListLayout", {
		Padding = UDim.new(0, 5),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = nav,
	})
	local profile = Creator.New("Frame", {
		BackgroundColor3 = colors.Card,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 10, 1, -76),
		Size = UDim2.new(1, -20, 0, 64),
		Parent = sidebar,
	})
	Creator.Corner(profile, 9)
	context:Bind(profile, "BackgroundColor3", "Card")
	local player = Players.LocalPlayer
	local avatar = Creator.New("ImageLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(9, 9),
		Size = UDim2.fromOffset(42, 42),
		Image = player and ("rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=150&h=150") or "",
		Parent = profile,
	})
	Creator.Corner(avatar, 12)
	local playerName = player and player.DisplayName or "Local player"
	local profileName = Creator.New("TextLabel", {
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Position = UDim2.fromOffset(58, 12),
		Size = UDim2.new(1, -66, 0, 18),
		Text = playerName,
		TextColor3 = colors.Text,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = profile,
	})
	local profileStatus = Creator.New("TextLabel", {
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		Position = UDim2.fromOffset(58, 32),
		Size = UDim2.new(1, -66, 0, 16),
		Text = "●  Online",
		TextColor3 = colors.Success,
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = profile,
	})
	context:Bind(profileName, "TextColor3", "Text")

	local contentRoot = Creator.New("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 194, 0, 48),
		Size = UDim2.new(1, -194, 1, -48),
		Parent = panel,
	})
	local function updateResponsiveLayout()
		local sidebarWidth = math.clamp(panel.AbsoluteSize.X * 0.31, 112, 194)
		sidebar.Size = UDim2.new(0, sidebarWidth, 1, -48)
		contentRoot.Position = UDim2.new(0, sidebarWidth, 0, 48)
		contentRoot.Size = UDim2.new(1, -sidebarWidth, 1, -48)
		local compact = sidebarWidth < 150
		avatar.Size = compact and UDim2.fromOffset(34, 34) or UDim2.fromOffset(42, 42)
		avatar.Position = compact and UDim2.new(0.5, -17, 0, 10) or UDim2.fromOffset(9, 9)
		profileName.Visible = not compact
		profileStatus.Visible = not compact
	end
	updateResponsiveLayout()
	local responsiveConnection = panel:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateResponsiveLayout)
	local tabs = {}
	local selectedTab
	local function select(tab)
		selectedTab = tab
		title.Text = (opts.Title or "VortexUI") .. (tab.Title ~= "" and "  /  " .. tab.Title or "")
		for _, other in ipairs(tabs) do
			other.Page.Visible = other == tab
			other.Button.BackgroundColor3 = other == tab and context.Colors.Card or context.Colors.Surface
			other.Button.TextColor3 = other == tab and context.Colors.Text or context.Colors.Muted
		end
	end

	local window = {
		ScreenGui = screenGui,
		Frame = panel,
		Launcher = launcher,
		Theme = Theme,
	}
	function window:Tab(tabOptions)
		local tabOpts = tabOptions or {}
		local tabTitle = tabOpts.Title or "Tab"
		local icon = tabOpts.Icon and Icons.Resolve(tabOpts.Icon)
		local iconPrefix = icon and icon.Image and "        " or "   "
		local button = Creator.New("TextButton", {
			AutoButtonColor = false,
			BackgroundColor3 = colors.Surface,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, 38),
			Font = Enum.Font.GothamMedium,
			Text = icon and (iconPrefix .. (icon.Image and "" or ((icon.Text or "◇") .. "  ")) .. tabTitle) or ("   " .. tabTitle),
			TextColor3 = colors.Muted,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = nav,
		})
		Creator.Corner(button, 8)
		if icon and icon.Image then
			Creator.New("ImageLabel", {
				BackgroundTransparency = 1,
				Image = icon.Image,
				ImageColor3 = colors.Muted,
				Position = UDim2.fromOffset(13, 10),
				Size = UDim2.fromOffset(18, 18),
				Parent = button,
			})
		end
		context:Bind(button, "BackgroundColor3", "Surface")
		context:Bind(button, "TextColor3", "Muted")
		local page = Creator.New("ScrollingFrame", {
			Active = true,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(1, 1),
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollBarThickness = 3,
			Visible = false,
			Parent = contentRoot,
		})
		Creator.New("UIPadding", {
			PaddingTop = UDim.new(0, 16),
			PaddingBottom = UDim.new(0, 16),
			PaddingLeft = UDim.new(0, 18),
			PaddingRight = UDim.new(0, 18),
			Parent = page,
		})
		Creator.New("UIListLayout", {
			Padding = UDim.new(0, 9),
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = page,
		})
		local tab = makeTabMethods({ Title = tabTitle, Page = page, Button = button }, context, page)
		table.insert(tabs, tab)
		button.Activated:Connect(function() select(tab) end)
		if not selectedTab then select(tab) end
		return tab
	end
	function window:Notify(notificationOptions)
		return self.Notifications.Show(notificationOptions)
	end
	function window:SetTheme(name)
		Theme.Set(name)
	end
	function window:SetVisible(visible)
		panel.Visible = visible == true
		launcher.Visible = not panel.Visible
	end
	function window:Toggle()
		self:SetVisible(not panel.Visible)
	end
	local minimized = false
	local maximized = false
	local normalSize = panel.Size
	minimize.Activated:Connect(function()
		minimized = not minimized
		sidebar.Visible = not minimized
		contentRoot.Visible = not minimized
		constraint.MinSize = minimized and Vector2.new(300, 48) or Vector2.new(300, 260)
		Creator.Tween(panel, 0.24, { Size = minimized and UDim2.new(0, 300, 0, 48) or normalSize })
		minimize.Text = minimized and "+" or "−"
	end)
	maximize.Activated:Connect(function()
		maximized = not maximized
		Creator.Tween(panel, 0.24, { Size = maximized and UDim2.new(0.96, 0, 0.94, 0) or normalSize })
	end)
	close.Activated:Connect(function() window:SetVisible(false) end)
	launcher.Activated:Connect(function() window:SetVisible(true) end)
	local dragging, dragInput, dragStart, startPosition
	local dragConnections = {}
	table.insert(dragConnections, topbar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPosition = panel.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end))
	table.insert(dragConnections, topbar.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end))
	table.insert(dragConnections, UserInputService.InputChanged:Connect(function(input)
		if dragging and input == dragInput then
			local delta = input.Position - dragStart
			panel.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
		end
	end))
	local inputConnection = UserInputService.InputBegan:Connect(function(input, processed)
		if not processed and opts.ToggleKey and input.KeyCode == opts.ToggleKey then
			window:Toggle()
		end
	end)

	window.Notifications = Notification.Create(context, screenGui)
	window._inputConnection = inputConnection
	window._themeConnection = Theme.Subscribe(function(nextColors)
		context.Colors = nextColors
		colors = nextColors
		for index = #bindings, 1, -1 do
			local binding = bindings[index]
			if binding.Instance.Parent then
				binding.Instance[binding.Property] = nextColors[binding.Key]
			else
				table.remove(bindings, index)
			end
		end
		if selectedTab then select(selectedTab) end
	end)
	function window:Destroy()
		for _, connection in ipairs(dragConnections) do connection:Disconnect() end
		self.Notifications.Destroy()
		if self._themeConnection then self._themeConnection:Disconnect() end
		if self._inputConnection then self._inputConnection:Disconnect() end
		if responsiveConnection.Connected then responsiveConnection:Disconnect() end
		screenGui:Destroy()
	end
	return window
end

Window.Create = Window.new

return Window
