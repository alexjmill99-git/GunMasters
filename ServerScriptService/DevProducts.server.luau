local MarketplaceService = game:GetService("MarketplaceService")
local module = require(game:GetService("ServerScriptService"):WaitForChild("DataSave"))

local remote = game:GetService("ReplicatedStorage"):WaitForChild("DevGUI")
local gunremote = game:GetService("ReplicatedStorage"):WaitForChild("DevGun")

local unlockRemote = game:GetService("ReplicatedStorage"):WaitForChild("UnlockNextGui")
local PurchaseAdd = game:GetService("ReplicatedStorage"):WaitForChild("PurchaseAdd")

local dataLog = {}

local function unlockALL(player, wepTable, GunType)
	for GunName, Tab in pairs(wepTable) do
		if type(Tab) ~= "boolean" then
			for Upgrade, Bool in pairs(Tab) do
				if Upgrade ~= "Order" then
					module.ChangeStat(1, player, Upgrade, true, "Guns", GunType, GunName)
				end
			end
		end
	end
end
 
local function processReceipt(receiptInfo)
	
	local player = game:GetService("Players"):GetPlayerByUserId(receiptInfo.PlayerId)
	
	if not player then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	
	print(receiptInfo.PlayerId .. " just bought " .. receiptInfo.ProductId)
	
	-- 499 Demon Shark

	if receiptInfo.ProductId == 965229916 then
		local playerKey = "Player_"..receiptInfo.PlayerId
		local Counter = player:WaitForChild("Stats").CurrentPets
		
		local data  = module.sessionData[playerKey]["Pets"]
		
		data["Demon Shark"] = data["Demon Shark"] + 1
		
		PurchaseAdd:FireClient(player, "Demon Shark")
		Counter.Value = Counter.Value + 1
	end
	
	-- 50 Cost Cash

	if receiptInfo.ProductId == 869329062 then
		player.Stats.Money.Value = player.Stats.Money.Value + 350
	end

	-- 150 Cost Cash

	if receiptInfo.ProductId == 869329801 then
		player.Stats.Money.Value = player.Stats.Money.Value + 2500
	end

	-- 250 Cost Cash

	if receiptInfo.ProductId == 869330219 then
		player.Stats.Money.Value = player.Stats.Money.Value + 10000
	end

	-- 500 Cost Cash

	if receiptInfo.ProductId == 869331566 then
		player.Stats.Money.Value = player.Stats.Money.Value + 30000
	end

	-- 800 Cost Cash

	if receiptInfo.ProductId == 869332130 then
		player.Stats.Money.Value = player.Stats.Money.Value + 65000
	end

	-- 1500 Cost Cash

	if receiptInfo.ProductId == 869332625 then
		player.Stats.Money.Value = player.Stats.Money.Value + 125000
	end
	
	-- 25 Cost Gems
	
	if receiptInfo.ProductId == 869386401 then
		player.Stats.Gems.Value = player.Stats.Gems.Value + 150
	end	
	
	-- 50 Cost Gems
	
	if receiptInfo.ProductId == 869387550 then
		player.Stats.Gems.Value = player.Stats.Gems.Value + 500
	end	
	
	-- 150 Cost Gems
	
	if receiptInfo.ProductId == 869387803 then
		player.Stats.Gems.Value = player.Stats.Gems.Value + 1500
	end	
	
	-- 500 Cost Gems
	
	if receiptInfo.ProductId == 869388276 then
		player.Stats.Gems.Value = player.Stats.Gems.Value + 10000
	end	
	
	-- 800 Cost Gems
	
	if receiptInfo.ProductId == 869388499 then
		player.Stats.Gems.Value = player.Stats.Gems.Value + 20000
	end	
	
	-- 2,000 Cost Gems
	
	if receiptInfo.ProductId == 869388750 then
		player.Stats.Gems.Value = player.Stats.Gems.Value + 100000
	end	
	
	-- Autosell, 15
	
	if receiptInfo.ProductId == 945810334 then
		player.Boosts.SellTime.Value = player.Boosts.SellTime.Value + 15
	end	
	
	-- Autosell, 1 hr
	
	if receiptInfo.ProductId == 945810353 then
		player.Boosts.SellTime.Value = player.Boosts.SellTime.Value + 60
	end	
	
	-- Autosell, 5 hr
	
	if receiptInfo.ProductId == 945810406 then
		player.Boosts.SellTime.Value = player.Boosts.SellTime.Value + 300
	end	
	
	-- Money, 15
	
	if receiptInfo.ProductId == 945810497 then
		player.Boosts.MoneyTime.Value = player.Boosts.MoneyTime.Value + 15
	end	
	
	-- Money, 1 hr
	
	if receiptInfo.ProductId == 945810507 then
		player.Boosts.MoneyTime.Value = player.Boosts.MoneyTime.Value + 60
	end	
	
	-- Money, 5 hr
	
	if receiptInfo.ProductId == 945810522 then
		player.Boosts.MoneyTime.Value = player.Boosts.MoneyTime.Value + 300
	end	
	
	-- Health, 15
	
	if receiptInfo.ProductId == 945810535 then
		player.Boosts.HealthTime.Value = player.Boosts.HealthTime.Value + 15
		player:LoadCharacter()
	end	
	
	-- Health, 1 hr
	
	if receiptInfo.ProductId == 945810549 then
		player.Boosts.HealthTime.Value = player.Boosts.HealthTime.Value + 60
		player:LoadCharacter()
	end	
	
	-- Health, 5 hr
	
	if receiptInfo.ProductId == 945810562 then
		player.Boosts.HealthTime.Value = player.Boosts.HealthTime.Value + 300
		player:LoadCharacter()
	end
	
	-- Damage, 15
	
	if receiptInfo.ProductId == 945810610 then
		player.Boosts.DamageTime.Value = player.Boosts.DamageTime.Value + 15
	end	
	
	-- Damage, 1 hr
	
	if receiptInfo.ProductId == 945810623 then
		player.Boosts.DamageTime.Value = player.Boosts.DamageTime.Value + 60
	end	
	
	-- Damage, 5 hr
	
	if receiptInfo.ProductId == 945810635 then
		player.Boosts.DamageTime.Value = player.Boosts.DamageTime.Value + 300
	end	
	
	-- Small Pack
	
	if receiptInfo.ProductId == 946062465 then
		player.Boosts.DamageTime.Value = player.Boosts.DamageTime.Value + 15
		player.Stats.Gems.Value = player.Stats.Gems.Value + 1500
		player.Stats.Money.Value = player.Stats.Money.Value + 500
		module.ChangeStat(1, player, "SmallPack", true, "Misc")
	end	
	
	-- Large Pack
	
	if receiptInfo.ProductId == 946062471 then
		player.Boosts.DamageTime.Value = player.Boosts.DamageTime.Value + 60
		player.Stats.Gems.Value = player.Stats.Gems.Value + 4500
		player.Stats.Money.Value = player.Stats.Money.Value + 5000
		module.ChangeStat(1, player, "LargePack", true, "Misc")
	end	
	
	-- SMG UNLOCK
	
	if receiptInfo.ProductId == 941845980 then
		module.ChangeStat(1, player, "Ignore", true, "Guns", "SMGs", "Unlocked")
		
		local wepTable = module.sessionData["Player_"..player.UserId]["Guns"]["Pistols"]
		
		unlockALL(player, wepTable, "Pistols")
		
		remote:FireClient(player, "SMGs", true)
	end
	
	-- Shotgun UNLOCK
	
	if receiptInfo.ProductId == 941846362 then
		module.ChangeStat(1, player, "Ignore", true, "Guns", "SMGs", "Unlocked")
		module.ChangeStat(1, player, "Ignore", true, "Guns", "Shotguns", "Unlocked")
		
		local wepTable = module.sessionData["Player_"..player.UserId]["Guns"]["Pistols"]
		local wepTable2 = module.sessionData["Player_"..player.UserId]["Guns"]["SMGs"]
		
		unlockALL(player, wepTable, "Pistols")
		unlockALL(player, wepTable2, "SMGs")

		remote:FireClient(player, "SMGs",true)
		remote:FireClient(player, "Shotguns",true)
	end
	
	-- Rifle UNLOCK
	
	if receiptInfo.ProductId == 941847404 then
		module.ChangeStat(1, player, "Ignore", true, "Guns", "SMGs", "Unlocked")
		module.ChangeStat(1, player, "Ignore", true, "Guns", "Shotguns", "Unlocked")
		module.ChangeStat(1, player, "Ignore", true, "Guns", "Rifles", "Unlocked")

	
		local wepTable = module.sessionData["Player_"..player.UserId]["Guns"]["Pistols"]
		local wepTable2 = module.sessionData["Player_"..player.UserId]["Guns"]["SMGs"]
		local wepTable3 = module.sessionData["Player_"..player.UserId]["Guns"]["Shotguns"]
		
		unlockALL(player, wepTable, "Pistols")
		unlockALL(player, wepTable2, "SMGs")
		unlockALL(player, wepTable3, "Shotguns")
		
		remote:FireClient(player, "SMGs",true)
		remote:FireClient(player, "Shotguns",true)
		remote:FireClient(player, "Rifles",true)
	end
	
	-- Sniper UNLOCK
	
	if receiptInfo.ProductId == 966785853 then
		module.ChangeStat(1, player, "Ignore", true, "Guns", "SMGs", "Unlocked")
		module.ChangeStat(1, player, "Ignore", true, "Guns", "Shotguns", "Unlocked")
		module.ChangeStat(1, player, "Ignore", true, "Guns", "Rifles", "Unlocked")
		module.ChangeStat(1, player, "Ignore", true, "Guns", "Snipers", "Unlocked")

	
		local wepTable = module.sessionData["Player_"..player.UserId]["Guns"]["Pistols"]
		local wepTable2 = module.sessionData["Player_"..player.UserId]["Guns"]["SMGs"]
		local wepTable3 = module.sessionData["Player_"..player.UserId]["Guns"]["Shotguns"]
		local wepTable4 = module.sessionData["Player_"..player.UserId]["Guns"]["Rifles"]
		
		unlockALL(player, wepTable, "Pistols")
		unlockALL(player, wepTable2, "SMGs")
		unlockALL(player, wepTable3, "Shotguns")
		unlockALL(player, wepTable4, "Rifles")
		
		remote:FireClient(player, "SMGs",true)
		remote:FireClient(player, "Shotguns",true)
		remote:FireClient(player, "Rifles",true)
		remote:FireClient(player, "Snipers",true)
	end
	
	-- Single Pistol Unlock

	if receiptInfo.ProductId == 947718589 then
		local GunType = dataLog[player][1]
		local Gun = dataLog[player][2]
		local Upgrade = dataLog[player][3]
		
		local function clearWeapons(player)
			for _, parts in pairs(player.Character:GetChildren()) do
				if parts:IsA("Tool") then
					parts.Parent = player.Backpack
				end
			end
		
			for i,items in pairs(player.Backpack:GetChildren()) do
				items:Destroy()
			end
		end
		
		module.ChangeStat(1, player, "Gun", Gun, "Misc", "Equipt")	
		module.ChangeStat(1, player, "Upgrade", Upgrade, "Misc", "Equipt")
		module.ChangeStat(1, player, "GunType", GunType, "Misc", "Equipt")
		module.ChangeStat(1, player, "GunUpgrades", 1, "dailyMissionData", "Amount")

		clearWeapons(player)
		
		module.ChangeStat(1, player, Upgrade, true, "Guns", GunType, Gun)
		unlockRemote:FireClient(player)
		
		local NewGun = game:GetService("ServerStorage")[GunType][Upgrade][Gun]:Clone()
		NewGun.Parent = player.Backpack
		
		if Gun == "Deagle" and Upgrade == "Skin4" then
			module.ChangeStat(1, player, "Ignore", true, "Guns", "SMGs", "Unlocked")
			remote:FireClient(player, "SMGs")
		end
		
		dataLog[player] = nil
	end
	
	-- Single SMG Unlock

	if receiptInfo.ProductId == 947748833 then
		local GunType = dataLog[player][1]
		local Gun = dataLog[player][2]
		local Upgrade = dataLog[player][3]
		
		local function clearWeapons(player)
			for _, parts in pairs(player.Character:GetChildren()) do
				if parts:IsA("Tool") then
					parts.Parent = player.Backpack
				end
			end
		
			for i,items in pairs(player.Backpack:GetChildren()) do
				items:Destroy()
			end
		end
		
		module.ChangeStat(1, player, "Gun", Gun, "Misc", "Equipt")	
		module.ChangeStat(1, player, "Upgrade", Upgrade, "Misc", "Equipt")
		module.ChangeStat(1, player, "GunType", GunType, "Misc", "Equipt")
		module.ChangeStat(1, player, "GunUpgrades", 1, "dailyMissionData", "Amount")

		clearWeapons(player)
		
		module.ChangeStat(1, player, Upgrade, true, "Guns", GunType, Gun)
		unlockRemote:FireClient(player)
		
		local NewGun = game:GetService("ServerStorage")[GunType][Upgrade][Gun]:Clone()
		NewGun.Parent = player.Backpack
		
		if Gun == "Scorpion" and Upgrade == "Skin4" then
			module.ChangeStat(1, player, "Ignore", true, "Guns", "Shotguns", "Unlocked")
			remote:FireClient(player, "Shotguns")
		end
		
		dataLog[player] = nil
	end
	
	-- Single Shotgun Unlock

	if receiptInfo.ProductId == 947750875 then
		local GunType = dataLog[player][1]
		local Gun = dataLog[player][2]
		local Upgrade = dataLog[player][3]
		
		local function clearWeapons(player)
			for _, parts in pairs(player.Character:GetChildren()) do
				if parts:IsA("Tool") then
					parts.Parent = player.Backpack
				end
			end
		
			for i,items in pairs(player.Backpack:GetChildren()) do
				items:Destroy()
			end
		end
		
		module.ChangeStat(1, player, "Gun", Gun, "Misc", "Equipt")	
		module.ChangeStat(1, player, "Upgrade", Upgrade, "Misc", "Equipt")
		module.ChangeStat(1, player, "GunType", GunType, "Misc", "Equipt")
		module.ChangeStat(1, player, "GunUpgrades", 1, "dailyMissionData", "Amount")

		clearWeapons(player)
		
		module.ChangeStat(1, player, Upgrade, true, "Guns", GunType, Gun)
		unlockRemote:FireClient(player)
		
		local NewGun = game:GetService("ServerStorage")[GunType][Upgrade][Gun]:Clone()
		NewGun.Parent = player.Backpack
		
		dataLog[player] = nil
	end
	
	-- Single Rifle Unlock

	if receiptInfo.ProductId == 947751324 then
		local GunType = dataLog[player][1]
		local Gun = dataLog[player][2]
		local Upgrade = dataLog[player][3]
		
		local function clearWeapons(player)
			for _, parts in pairs(player.Character:GetChildren()) do
				if parts:IsA("Tool") then
					parts.Parent = player.Backpack
				end
			end
		
			for i,items in pairs(player.Backpack:GetChildren()) do
				items:Destroy()
			end
		end
		
		module.ChangeStat(1, player, "Gun", Gun, "Misc", "Equipt")	
		module.ChangeStat(1, player, "Upgrade", Upgrade, "Misc", "Equipt")
		module.ChangeStat(1, player, "GunType", GunType, "Misc", "Equipt")
		module.ChangeStat(1, player, "GunUpgrades", 1, "dailyMissionData", "Amount")

		clearWeapons(player)
		
		module.ChangeStat(1, player, Upgrade, true, "Guns", GunType, Gun)
		unlockRemote:FireClient(player)
		
		local NewGun = game:GetService("ServerStorage")[GunType][Upgrade][Gun]:Clone()
		NewGun.Parent = player.Backpack
		
		dataLog[player] = nil
	end
	
	-- Single Snipers Unlock

	if receiptInfo.ProductId == 976288232 then
		local GunType = dataLog[player][1]
		local Gun = dataLog[player][2]
		local Upgrade = dataLog[player][3]
		
		local function clearWeapons(player)
			for _, parts in pairs(player.Character:GetChildren()) do
				if parts:IsA("Tool") then
					parts.Parent = player.Backpack
				end
			end
		
			for i,items in pairs(player.Backpack:GetChildren()) do
				items:Destroy()
			end
		end
		
		module.ChangeStat(1, player, "Gun", Gun, "Misc", "Equipt")	
		module.ChangeStat(1, player, "Upgrade", Upgrade, "Misc", "Equipt")
		module.ChangeStat(1, player, "GunType", GunType, "Misc", "Equipt")
		module.ChangeStat(1, player, "GunUpgrades", 1, "dailyMissionData", "Amount")

		clearWeapons(player)
		
		module.ChangeStat(1, player, Upgrade, true, "Guns", GunType, Gun)
		unlockRemote:FireClient(player)
		
		local NewGun = game:GetService("ServerStorage")[GunType][Upgrade][Gun]:Clone()
		NewGun.Parent = player.Backpack
		
		dataLog[player] = nil
	end
	
	
	
	return Enum.ProductPurchaseDecision.PurchaseGranted
	
end
 
MarketplaceService.ProcessReceipt = processReceipt

gunremote.OnServerEvent:Connect(function(player, GunType, Gun, Upgrade, ID)
	local Pistols = 947718589
	local SMGs = 947748833
	local Shotguns = 947750875
	local Rifles = 947751324
	local Snipers = 976288232
	
	if ID == Pistols then
		if GunType == "Pistols" then
			dataLog[player] = {GunType,Gun,Upgrade}
		end
	elseif ID == SMGs then
		if GunType == "SMGs" then
			dataLog[player] = {GunType,Gun,Upgrade}
		end
	elseif ID == Shotguns then
		if GunType == "Shotguns" then
			dataLog[player] = {GunType,Gun,Upgrade}
		end
	elseif ID == Rifles then
		if GunType == "Rifles" then
			dataLog[player] = {GunType,Gun,Upgrade}
		end
	elseif ID == Snipers then
		if GunType == "Snipers" then
			dataLog[player] = {GunType,Gun,Upgrade}
		end
	end
end)