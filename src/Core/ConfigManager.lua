local HttpService = game:GetService("HttpService")

local ConfigManager = {}
local configs = {}

local function copyTable(value)
	local result = {}
	for key, item in pairs(value) do
		if type(item) == "table" then
			result[key] = copyTable(item)
		else
			result[key] = item
		end
	end
	return result
end

function ConfigManager.Save(name, data)
	assert(type(name) == "string" and name ~= "", "Config name is required")
	assert(type(data) == "table", "Config data must be a table")
	local ok, encoded = pcall(function()
		return HttpService:JSONEncode(data)
	end)
	if not ok then
		return false, tostring(encoded)
	end
	configs[name] = encoded
	return true
end

function ConfigManager.Load(name)
	local encoded = configs[name]
	if not encoded then
		return nil, ("Config '%s' was not found in this session"):format(tostring(name))
	end
	local ok, decoded = pcall(function()
		return HttpService:JSONDecode(encoded)
	end)
	if not ok then
		return nil, tostring(decoded)
	end
	return decoded
end

function ConfigManager.List()
	local result = {}
	for name in pairs(configs) do
		table.insert(result, name)
	end
	table.sort(result)
	return result
end

function ConfigManager.Delete(name)
	if configs[name] == nil then
		return false, ("Config '%s' does not exist"):format(tostring(name))
	end
	configs[name] = nil
	return true
end

function ConfigManager.Clone(data)
	assert(type(data) == "table", "Config data must be a table")
	return copyTable(data)
end

return ConfigManager
