local HttpService = game:GetService("HttpService")

local Icons = {}
-- ID mappings are from Footagesus/Icons; attribution and license are in THIRD_PARTY_NOTICES.md.
local imageIds = {
	["house"] = "rbxassetid://98755624629571",
	["settings"] = "rbxassetid://80758916183665",
	["search"] = "rbxassetid://121018724060431",
	["x"] = "rbxassetid://110786993356448",
	["check"] = "rbxassetid://93898873302694",
	["plus"] = "rbxassetid://111774323017047",
	["minus"] = "rbxassetid://118026365011536",
	["user"] = "rbxassetid://81589895647169",
	["users"] = "rbxassetid://115398113982385",
	["bell"] = "rbxassetid://97392696311902",
	["info"] = "rbxassetid://124560466474914",
	["triangle-alert"] = "rbxassetid://125920361880643",
	["circle-alert"] = "rbxassetid://83898160590116",
	["circle-check"] = "rbxassetid://85262178816537",
	["circle-check-big"] = "rbxassetid://93202927221730",
	["circle-x"] = "rbxassetid://76821953846248",
	["copy"] = "rbxassetid://78979572434545",
	["chevron-down"] = "rbxassetid://134243273101015",
	["chevron-right"] = "rbxassetid://92473583511724",
	["menu"] = "rbxassetid://77021539815611",
	["play"] = "rbxassetid://135609604299893",
	["pause"] = "rbxassetid://74873705394436",
	["refresh-cw"] = "rbxassetid://138133190015277",
	["heart"] = "rbxassetid://116559368303288",
	["star"] = "rbxassetid://136141469398409",
	["lock"] = "rbxassetid://134724289526879",
	["eye"] = "rbxassetid://100033680381365",
	["eye-off"] = "rbxassetid://135928786788378",
	["link"] = "rbxassetid://131607023382430",
	["save"] = "rbxassetid://126116963775616",
	["folder"] = "rbxassetid://80846616596607",
	["folder-open"] = "rbxassetid://76018996254888",
	["file"] = "rbxassetid://74748492079329",
	["file-text"] = "rbxassetid://90496405707281",
	["clock"] = "rbxassetid://121808839832144",
	["calendar"] = "rbxassetid://114792700814035",
	["globe"] = "rbxassetid://114238209622913",
	["target"] = "rbxassetid://87563802520297",
	["zap"] = "rbxassetid://130551565616516",
	["activity"] = "rbxassetid://94212016861936",
	["chart-bar"] = "rbxassetid://105389816384108",
	["chart-line"] = "rbxassetid://101833156055618",
	["sliders-horizontal"] = "rbxassetid://85538382643347",
	["arrow-left"] = "rbxassetid://102531941843733",
	["arrow-right"] = "rbxassetid://113692007244654",
	["arrow-up"] = "rbxassetid://89282378235317",
	["arrow-down"] = "rbxassetid://98764963621439",
	["volume"] = "rbxassetid://103236289817396",
	["image"] = "rbxassetid://112751259236831",
	["camera"] = "rbxassetid://79950339943067",
	["shield"] = "rbxassetid://110987169760162",
	["shield-check"] = "rbxassetid://87354736164608",
	["key-round"] = "rbxassetid://83619031955390",
	["terminal"] = "rbxassetid://106783148545356",
	["code"] = "rbxassetid://107380207681249",
	["external-link"] = "rbxassetid://129331830773832",
	["minimize"] = "rbxassetid://121304296213645",
	["maximize"] = "rbxassetid://76045941763188",
	["ellipsis"] = "rbxassetid://140019550645825",
	["trash"] = "rbxassetid://106723740584310",
	["pencil"] = "rbxassetid://137986121120732",
	["send"] = "rbxassetid://127751956873796",
	["download"] = "rbxassetid://134814648082393",
	["upload"] = "rbxassetid://138212042425501",
	["log-out"] = "rbxassetid://84895399304975",
	["sun"] = "rbxassetid://110150589884127",
	["moon"] = "rbxassetid://83380517901735",
	["monitor"] = "rbxassetid://72664649203050",
	["smartphone"] = "rbxassetid://96623008834511",
	["wifi"] = "rbxassetid://104669375183960",
	["battery"] = "rbxassetid://70765800346189",
	["cpu"] = "rbxassetid://77549309870247",
	["database"] = "rbxassetid://126791525623846",
	["server"] = "rbxassetid://92188766517878",
	["map"] = "rbxassetid://95107167260947",
	["compass"] = "rbxassetid://115123411028382",
	["bookmark"] = "rbxassetid://121093149326239",
	["flag"] = "rbxassetid://78183383236196",
	["tag"] = "rbxassetid://129104970103940",
	["list"] = "rbxassetid://113179976918783",
	["grid-2x2"] = "rbxassetid://99050491897640",
	["panel-left"] = "rbxassetid://97419752870313",
	["panel-right"] = "rbxassetid://116365035443156",
	["arrow-up-right"] = "rbxassetid://129280608535523",
	["arrow-down-left"] = "rbxassetid://102899325237364",
	["chevrons-up-down"] = "rbxassetid://131833120209646",
	["loader-circle"] = "rbxassetid://116535712789945",
	["sparkles"] = "rbxassetid://138635884129147",
	["wand-sparkles"] = "rbxassetid://82546429942392",
	["palette"] = "rbxassetid://86350350950064",
	["paintbrush"] = "rbxassetid://125572663700289",
	["mouse-pointer"] = "rbxassetid://72322454962935",
	["hand"] = "rbxassetid://130703864968637",
	["move"] = "rbxassetid://116138709011735",
	["scissors"] = "rbxassetid://118665510911274",
	["map-pin"] = "rbxassetid://84279202219901",
	["navigation"] = "rbxassetid://79308213542922",
	["thumbs-up"] = "rbxassetid://111137070767020",
	["thumbs-down"] = "rbxassetid://87794009914015",
	["message-circle"] = "rbxassetid://127255077587058",
	["messages-square"] = "rbxassetid://97532166733358",
	["phone"] = "rbxassetid://128804946640049",
	["mail"] = "rbxassetid://103945161245599",
	["at-sign"] = "rbxassetid://79059152889146",
	["hash"] = "rbxassetid://82890331678520",
	["percent"] = "rbxassetid://130155041032013",
	["square-check"] = "rbxassetid://134682053539509",
	["square-plus"] = "rbxassetid://114713264461873",
	["circle-plus"] = "rbxassetid://113157136350384",
	["square-minus"] = "rbxassetid://116764432015770",
	["circle-minus"] = "rbxassetid://133556159576809",
	["expand"] = "rbxassetid://137492887754537",
	["shrink"] = "rbxassetid://90953687918880",
	["share"] = "rbxassetid://87340985053299",
	["share-2"] = "rbxassetid://71210767962065",
	["paperclip"] = "rbxassetid://92088291163453",
	["thermometer"] = "rbxassetid://106546011492311",
	["gauge"] = "rbxassetid://110273524101447",
	["scan"] = "rbxassetid://123104789658180",
	["scan-line"] = "rbxassetid://126544908146540",
	["arrow-down-to-line"] = "rbxassetid://87050478931254",
	["arrow-up-from-line"] = "rbxassetid://95777664626453",
	["cloud"] = "rbxassetid://121226497050352",
	["cloud-download"] = "rbxassetid://121435581993566",
	["cloud-upload"] = "rbxassetid://93307473217005",
	["gamepad-2"] = "rbxassetid://92483947987410",
	["keyboard"] = "rbxassetid://121474456068237",
	["mouse"] = "rbxassetid://73096068864710",
	["command"] = "rbxassetid://93648221906330",
	["timer"] = "rbxassetid://85473888890506",
	["hourglass"] = "rbxassetid://86160434939203",
	["badge-check"] = "rbxassetid://76078495178149",
	["circle-user-round"] = "rbxassetid://95489465399880",
	["user-round"] = "rbxassetid://136485052187963",
	["user-cog"] = "rbxassetid://92795491530865",
	["file-plus"] = "rbxassetid://78881710800060",
	["file-minus"] = "rbxassetid://111014798459222",
	["settings-2"] = "rbxassetid://135684703553372",
	["circle-dot"] = "rbxassetid://82947033619201",
	["dot"] = "rbxassetid://137321056643916",
	["fullscreen"] = "rbxassetid://77793665526178",
	["panels-top-left"] = "rbxassetid://79858853850600",
	["panel-top"] = "rbxassetid://75838479462875",
	["square-x"] = "rbxassetid://125136183850190",
	["circle-off"] = "rbxassetid://97923456918886",
	["rotate-cw"] = "rbxassetid://84183336178654",
	["rotate-ccw"] = "rbxassetid://110116685948665",
	["redo"] = "rbxassetid://116150342119054",
	["undo"] = "rbxassetid://111258459077271",
	["refresh-ccw"] = "rbxassetid://117913330389477",
	["list-check"] = "rbxassetid://72374358471156",
	["list-filter"] = "rbxassetid://103321376129527",
	["list-plus"] = "rbxassetid://112384738137814",
	["list-x"] = "rbxassetid://113025303988861",
	["maximize-2"] = "rbxassetid://73085922906397",
	["circle-play"] = "rbxassetid://120408917249739",
	["circle-pause"] = "rbxassetid://139337739700879",
	["circle-stop"] = "rbxassetid://87400503942659",
	["square-play"] = "rbxassetid://108186325238481",
	["square-pause"] = "rbxassetid://86608552787615",
	["square-arrow-out-up-right"] = "rbxassetid://91221896066807",
	["bolt"] = "rbxassetid://102881251417484",
	["check-check"] = "rbxassetid://95183312173858",
	["house-plus"] = "rbxassetid://118495165208309",
	["house-wifi"] = "rbxassetid://126495519725698",
	["send-horizontal"] = "rbxassetid://111734392411664",
	["clipboard"] = "rbxassetid://89601995828423",
	["copy-check"] = "rbxassetid://91177247988892",
}
local extraImageIds = {
	lucide = imageIds,
	solar = {},
	geist = {},
	craft = {},
	sf = {},
	sfsymbols = {},
	gravity = {},
}
local loadedUrls = {}

local aliases = { sf = "sfsymbols" }
local iconAliases = {
	home = "house",
	close = "x",
	refresh = "refresh-cw",
	filter = "list-filter",
	chart = "chart-bar",
	grid = "grid-2x2",
	sidebar = "panel-left",
	sliders = "sliders-horizontal",
}
local defaultPack = "lucide"

local names = {
	home = "⌂", settings = "⚙", search = "⌕", close = "×", check = "✓",
	plus = "+", minus = "−", user = "◉", bell = "♢", info = "i",
	warning = "!", success = "✓", error = "×", copy = "▣", chevronDown = "⌄",
	chevronRight = "›", menu = "☰", play = "▶", pause = "Ⅱ", refresh = "↻",
	heart = "♡", star = "☆", lock = "▣", unlock = "▢", eye = "◉",
	eyeOff = "◎", link = "↗", save = "↓", folder = "▱", file = "▤",
	clock = "◷", calendar = "▦", globe = "◎", target = "◎", zap = "ϟ",
	activity = "⌁", chart = "▥", sliders = "☷", filter = "▽", sort = "↕",
	arrowLeft = "←", arrowRight = "→", arrowUp = "↑", arrowDown = "↓",
	volume = "◖", image = "▧", camera = "◎", shield = "⬡", key = "⚿",
	terminal = ">_", code = "</>", help = "?", externalLink = "↗",
	minimize = "−", maximize = "□", more = "···", trash = "⌫",
	edit = "✎", send = "➤", download = "↓", upload = "↑", logout = "↪",
	sun = "☼", moon = "☾", monitor = "▣", smartphone = "▯", wifi = "⌁",
	battery = "▰", cpu = "▦", database = "▤", server = "▥", map = "▧",
	compass = "⊙", bookmark = "▮", flag = "⚑", tag = "◇", filterX = "▽",
	list = "☷", grid = "▦", layout = "▤", sidebar = "▥", maximize2 = "□",
	arrowUpRight = "↗", arrowDownLeft = "↙", chevronsUpDown = "↕",
	circleHelp = "?", circleCheck = "✓", circleAlert = "!", circleX = "×",
	loader = "◌", sparkles = "✦", wand = "✧", palette = "◉",
	paintbrush = "✎", mousePointer = "↖", hand = "☝", move = "✥",
	scissors = "✂", pin = "⌖", mapPin = "⌖", navigation = "➤",
	thumbsUp = "↑", thumbsDown = "↓", message = "▤", messages = "▤",
	phone = "▯", mail = "✉", atSign = "@", hash = "#", percent = "%",
}

local function normalizePack(packName)
	local normalized = string.lower(packName or defaultPack)
	return aliases[normalized] or normalized
end

local function normalizeName(name)
	return name:gsub("%-(%a)", string.upper)
end

local function getAssetId(value)
	if type(value) == "number" and value > 0 then
		return "rbxassetid://" .. tostring(math.floor(value))
	end
	if type(value) == "string" then
		local embeddedId = value:match("^rbxassetid://(%d+)$")
		if embeddedId and tonumber(embeddedId) > 0 then return value end
		if value:match("^%d+$") and tonumber(value) > 0 then
			return "rbxassetid://" .. value
		end
	end
	return nil
end

local function resolve(value)
	if type(value) == "number" then
		local image = getAssetId(value)
		return image and { Image = image } or { Text = "◇" }
	end
	if type(value) ~= "string" or value == "" then
		return { Text = "" }
	end
	local directId = getAssetId(value)
	if directId then return { Image = directId } end

	local prefix, name = value:match("^([%w]+):(.+)$")
	local selectedPack = normalizePack(prefix)
	local iconName = prefix and name or value
	local normalizedName = normalizeName(iconName)
	local lookupName = iconAliases[iconName] or iconAliases[normalizedName] or iconName
	local packIcons = extraImageIds[selectedPack]
	local image = packIcons and (packIcons[lookupName] or packIcons[normalizedName])
	if image then
		return { Image = image, Name = iconName, Pack = selectedPack }
	end
	return {
		Text = names[normalizedName] or names[iconName] or "◇",
		Name = iconName,
		Pack = selectedPack,
	}
end

function Icons.Resolve(selfOrValue, value)
	if selfOrValue == Icons then return resolve(value) end
	return resolve(selfOrValue)
end

function Icons.Register(selfOrName, nameOrImageId, imageIdOrPack, maybePack)
	local name, imageId, packName
	if selfOrName == Icons then
		name, imageId, packName = nameOrImageId, imageIdOrPack, maybePack
	else
		name, imageId, packName = selfOrName, nameOrImageId, imageIdOrPack
	end
	assert(type(name) == "string" and name ~= "", "Icon name is required")
	assert(type(imageId) == "number" or type(imageId) == "string", "Icon ID must be a number or string")
	local assetId = getAssetId(imageId)
	if not assetId then return false, "Icon ID must be a positive numeric Roblox asset ID" end
	if packName ~= nil and type(packName) ~= "string" then
		return false, "Icon pack must be a string"
	end
	local pack = normalizePack(packName)
	if not extraImageIds[pack] then return false, ("Unsupported icon pack '%s'"):format(pack) end
	extraImageIds[pack][name] = assetId
	return true
end

local function loadFromUrl(url, packName)
	if type(url) ~= "string" or not url:match("^https://") then
		return false, "Icon dictionary URL must use HTTPS"
	end
	local pack = normalizePack(packName)
	if not extraImageIds[pack] then return false, ("Unsupported icon pack '%s'"):format(pack) end
	local cacheKey = pack .. "|" .. url
	if loadedUrls[cacheKey] then return true end
	local ok, response = pcall(function() return HttpService:GetAsync(url) end)
	if not ok then return false, tostring(response) end
	if #response > 1024 * 1024 then return false, "Icon dictionary exceeds the 1 MiB limit" end
	local decodedOk, dictionary = pcall(function() return HttpService:JSONDecode(response) end)
	if not decodedOk then return false, tostring(dictionary) end
	if type(dictionary) ~= "table" then return false, "Icon dictionary must be a JSON object" end
	local count = 0
	for name, imageId in pairs(dictionary) do
		if type(name) ~= "string" or (type(imageId) ~= "string" and type(imageId) ~= "number") then
			return false, "Icon dictionary entries must map names to numeric asset IDs"
		end
		local id = tostring(imageId)
		local embeddedId = id:match("^rbxassetid://(%d+)$")
		if not (embeddedId and tonumber(embeddedId) > 0) and (not id:match("^%d+$") or tonumber(id) <= 0) then
			return false, ("Invalid asset ID for icon '%s'"):format(name)
		end
		count = count + 1
		if count > 1000 then return false, "Icon dictionary exceeds 1000 entries" end
	end
	for name, imageId in pairs(dictionary) do
		local registered, registerError = Icons.Register(name, imageId, pack)
		if not registered then return false, registerError end
	end
	loadedUrls[cacheKey] = true
	return true
end

function Icons.LoadJson(selfOrUrl, urlOrPack, packName)
	if selfOrUrl == Icons then return loadFromUrl(urlOrPack, packName) end
	return loadFromUrl(selfOrUrl, urlOrPack)
end

Icons.LoadFromUrl = Icons.LoadJson

function Icons.SetIconsType(selfOrPack, packName)
	local selectedPack = selfOrPack == Icons and packName or selfOrPack
	selectedPack = normalizePack(selectedPack)
	assert(extraImageIds[selectedPack], ("Unsupported icon pack '%s'"):format(selectedPack))
	defaultPack = selectedPack
end

function Icons.List(selfOrPack, packName)
	local selectedPack = selfOrPack == Icons and packName or selfOrPack
	local result = {}
	if selectedPack then
		local pack = normalizePack(selectedPack)
		assert(extraImageIds[pack], ("Unsupported icon pack '%s'"):format(pack))
		for name in pairs(extraImageIds[pack]) do result[name] = true end
	else
		for _, icons in pairs(extraImageIds) do
			for name in pairs(icons) do result[name] = true end
		end
		for name in pairs(names) do result[name] = true end
	end
	local list = {}
	for name in pairs(result) do table.insert(list, name) end
	table.sort(list)
	return list
end

return Icons
