local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")

local Creator = {}

function Creator.New(className, properties, children)
	local instance = Instance.new(className)
	for property, value in pairs(properties or {}) do
		instance[property] = value
	end
	for _, child in ipairs(children or {}) do
		child.Parent = instance
	end
	return instance
end

function Creator.Corner(parent, radius)
	return Creator.New("UICorner", {
		CornerRadius = UDim.new(0, radius or 10),
		Parent = parent,
	})
end

function Creator.Stroke(parent, color, transparency)
	return Creator.New("UIStroke", {
		Color = color,
		Transparency = transparency or 0,
		Thickness = 1,
		Parent = parent,
	})
end

function Creator.Gradient(parent, first, second, rotation)
	return Creator.New("UIGradient", {
		Color = ColorSequence.new(first, second),
		Rotation = rotation or 0,
		Parent = parent,
	})
end

function Creator.Tween(instance, duration, properties, style, direction)
	local tween = TweenService:Create(instance, TweenInfo.new(
		duration or 0.2,
		style or Enum.EasingStyle.Quint,
		direction or Enum.EasingDirection.Out
	), properties)
	tween:Play()
	return tween
end

function Creator.GetPlayerGui()
	local player = Players.LocalPlayer
	if not player then
		return nil
	end
	return player:FindFirstChildOfClass("PlayerGui") or player:WaitForChild("PlayerGui")
end

function Creator.NewScreenGui(name)
	local playerGui = Creator.GetPlayerGui()
	assert(playerGui, "VortexUI must be created from a client context")
	local screenGui = Creator.New("ScreenGui", {
		Name = name or "VortexUI",
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets,
		Parent = playerGui,
	})
	return screenGui
end

return Creator
