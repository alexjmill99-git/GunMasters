local module = require(game:GetService("ServerScriptService"):WaitForChild("DataSave"))
local modulePrices = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemValues"))

local remote = game:GetService("ReplicatedStorage"):WaitForChild("PurchasePrecisionRemote")
local unlockRemote = game:GetService("ReplicatedStorage"):WaitForChild("UnlockNextPrecision")


remote.OnServerEvent:Connect(function(Player, value)
	local playerUserId = "Player_" .. Player.UserId
	local Data = module.sessionData[playerUserId]
	
	if not modulePrices.items[value] then
	    error("incorrct value: " .. tostring(value))
	end
	
	local Cost = modulePrices.items[value].Cost
	local Max = modulePrices.items[value].Max
	local name, num = value:match("(%a+)(%d+)$")
	local newValue = name .. num - 1
	
	if value == "PrecisionUpgrade1" and Player.Stats.Money.Value >= Cost then
		module.ChangeStat(1, Player, value, true, "PrecisionMenu")
		Player.Stats.MaxPrecision.Value = Max
		Player.Stats.Money.Value = Player.Stats.Money.Value - Cost
		module.ChangeStat(1, Player, "PrecisionUpgrades", 1, "dailyMissionData", "Amount")
		unlockRemote:FireClient(Player)
	else
		if Data["PrecisionMenu"][newValue] and Player.Stats.Money.Value >= Cost then
			module.ChangeStat(1, Player, value, true, "PrecisionMenu")
			Player.Stats.MaxPrecision.Value = Max
			Player.Stats.Money.Value = Player.Stats.Money.Value - Cost
			module.ChangeStat(1, Player, "PrecisionUpgrades", 1, "dailyMissionData", "Amount")
			unlockRemote:FireClient(Player)
		end
	end
end)

