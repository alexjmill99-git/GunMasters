local module = require(game:GetService("ServerScriptService"):WaitForChild("DataSave"))
local modulePrices = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemValues"))

local remote = game:GetService("ReplicatedStorage"):WaitForChild("PurchaseArmorRemote")
local unlockRemote = game:GetService("ReplicatedStorage"):WaitForChild("UnlockNextArmor")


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
	
	if value == "ArmorUpgrade1" and Player.Stats.Money.Value >= Cost then
		module.ChangeStat(1, Player, value, true, "ArmorMenu")
		Player.Character.Humanoid.MaxHealth = Max
		Player.Character.Humanoid.Health = Max
		Player.Stats.Money.Value = Player.Stats.Money.Value - Cost
		module.ChangeStat(1, Player, "HealthUpgrades", 1, "dailyMissionData", "Amount")
		unlockRemote:FireClient(Player)
	else
		if Data["ArmorMenu"][newValue] and Player.Stats.Money.Value >= Cost then
			module.ChangeStat(1, Player, value, true, "ArmorMenu")
			Player.Character.Humanoid.MaxHealth = Max
			Player.Character.Humanoid.Health = Max
			Player.Stats.Money.Value = Player.Stats.Money.Value - Cost
			module.ChangeStat(1, Player, "HealthUpgrades", 1, "dailyMissionData", "Amount")
			unlockRemote:FireClient(Player)
		end
	end
end)

