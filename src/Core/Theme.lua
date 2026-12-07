local Theme = {}

local palettes = {
	Dark = {
		Background = Color3.fromRGB(14, 15, 18),
		Surface = Color3.fromRGB(19, 20, 24),
		Card = Color3.fromRGB(25, 27, 32),
		Border = Color3.fromRGB(38, 41, 48),
		Text = Color3.fromRGB(238, 240, 244),
		Muted = Color3.fromRGB(145, 151, 163),
		Accent = Color3.fromRGB(116, 135, 255),
		Success = Color3.fromRGB(87, 181, 133),
		Danger = Color3.fromRGB(218, 104, 112),
	},
	Light = {
		Background = Color3.fromRGB(246, 247, 249),
		Surface = Color3.fromRGB(255, 255, 255),
		Card = Color3.fromRGB(240, 242, 246),
		Border = Color3.fromRGB(222, 225, 231),
		Text = Color3.fromRGB(35, 38, 45),
		Muted = Color3.fromRGB(105, 111, 123),
		Accent = Color3.fromRGB(82, 102, 220),
		Success = Color3.fromRGB(44, 142, 94),
		Danger = Color3.fromRGB(193, 72, 81),
	},
	Midnight = {
		Background = Color3.fromRGB(12, 16, 25),
		Surface = Color3.fromRGB(17, 23, 35),
		Card = Color3.fromRGB(23, 31, 46),
		Border = Color3.fromRGB(37, 49, 68),
		Text = Color3.fromRGB(235, 240, 249),
		Muted = Color3.fromRGB(143, 157, 179),
		Accent = Color3.fromRGB(102, 159, 232),
		Success = Color3.fromRGB(87, 181, 133),
		Danger = Color3.fromRGB(218, 104, 112),
	},
	Rose = {
		Background = Color3.fromRGB(22, 16, 20),
		Surface = Color3.fromRGB(29, 21, 26),
		Card = Color3.fromRGB(39, 28, 35),
		Border = Color3.fromRGB(56, 39, 49),
		Text = Color3.fromRGB(246, 236, 241),
		Muted = Color3.fromRGB(174, 148, 162),
		Accent = Color3.fromRGB(220, 126, 164),
		Success = Color3.fromRGB(104, 184, 142),
		Danger = Color3.fromRGB(224, 112, 132),
	},
}

local current = "Dark"
local listeners = {}

function Theme.Get(name)
	local palette = palettes[name or current]
	assert(palette, ("Unknown theme '%s'"):format(tostring(name)))
	return palette
end

function Theme.GetName()
	return current
end

function Theme.Set(name)
	assert(palettes[name], ("Unknown theme '%s'"):format(tostring(name)))
	current = name
	for listener in pairs(listeners) do
		listener(palettes[name], name)
	end
end

function Theme.Subscribe(callback)
	assert(type(callback) == "function", "Theme.Subscribe expects a function")
	listeners[callback] = true
	local connected = true
	return {
		Disconnect = function()
			if connected then
				listeners[callback] = nil
				connected = false
			end
		end,
	}
end

function Theme.List()
	return { "Dark", "Light", "Midnight", "Rose" }
end

return Theme
