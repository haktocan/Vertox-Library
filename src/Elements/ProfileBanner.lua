local Players = game:GetService("Players")
local Util = require(script.Parent.Util)
local Creator = Util.Creator

local ProfileBanner = {}

function ProfileBanner.Create(context, parent, options)
	local opts = options or {}
	local player = Players.LocalPlayer
	local card = Util.Card(context, parent, 86)
	local avatar = Creator.New("ImageLabel", {
		BackgroundColor3 = context.Colors.Surface,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(14, 15),
		Size = UDim2.fromOffset(54, 54),
		Image = player and ("rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=150&h=150") or "",
		Parent = card,
	})
	Creator.Corner(avatar, 16)
	local greeting = opts.Greeting or ("Welcome, %s"):format(player and player.DisplayName or "Player")
	Util.Label(context, card, greeting, {
		Position = UDim2.fromOffset(80, 18),
		Size = UDim2.new(1, -94, 0, 22),
		Font = Enum.Font.GothamBold,
	})
	local detail = Util.Label(context, card, opts.Detail or ("User  ·  " .. (player and player.Name or "Studio")), {
		Position = UDim2.fromOffset(80, 42),
		Size = UDim2.new(1, -94, 0, 20),
		TextSize = 11,
		TextColor3 = context.Colors.Muted,
		Muted = true,
	})
	if opts.ServerInfo then
		detail.Text = tostring(opts.ServerInfo)
	end
	card.Parent = parent
	return { Frame = card, Avatar = avatar, Detail = detail }
end

return ProfileBanner
