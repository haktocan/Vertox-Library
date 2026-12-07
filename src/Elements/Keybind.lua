local UserInputService = game:GetService("UserInputService")
local Util = require(script.Parent.Util)
local Creator = Util.Creator

local Keybind = {}

function Keybind.Create(context, parent, options)
	local opts = options or {}
	local keyCode = opts.Default or Enum.KeyCode.Unknown
	local listening = false
	local card = Util.Card(context, parent, 54)
	Util.Label(context, card, opts.Title or "Keybind", {
		Position = UDim2.fromOffset(14, 0),
		Size = UDim2.new(1, -110, 1, 0),
		Font = Enum.Font.GothamBold,
	})
	local button = Util.ActionButton(context, card, keyCode.Name, nil, UDim2.fromOffset(90, 30))
	button.AnchorPoint = Vector2.new(1, 0.5)
	button.Position = UDim2.new(1, -12, 0.5, 0)
	local beganConnection
	beganConnection = UserInputService.InputBegan:Connect(function(input, processed)
		if not card.Parent then
			beganConnection:Disconnect()
			return
		end
		if listening then
			if input.UserInputType == Enum.UserInputType.Keyboard then
				keyCode = input.KeyCode
				listening = false
				button.Text = keyCode.Name
				Util.ApplyCallback(opts.Changed, keyCode)
			elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
				keyCode = Enum.UserInputType.MouseButton1
				listening = false
				button.Text = "Mouse1"
				Util.ApplyCallback(opts.Changed, keyCode)
			end
			return
		end
		if not processed and input.KeyCode == keyCode and keyCode ~= Enum.KeyCode.Unknown then
			Util.ApplyCallback(opts.Callback, keyCode)
		end
	end)
	card.AncestryChanged:Connect(function(_, parentInstance)
		if not parentInstance and beganConnection.Connected then beganConnection:Disconnect() end
	end)
	button.Activated:Connect(function()
		listening = true
		button.Text = "Press key..."
	end)
	card.Parent = parent
	return {
		Frame = card,
		Get = function() return keyCode end,
		Set = function(_, value)
			assert(typeof(value) == "EnumItem" and value.EnumType == Enum.KeyCode, "Keybind.Set expects Enum.KeyCode")
			keyCode = value
			button.Text = value.Name
		end,
	}
end

return Keybind
