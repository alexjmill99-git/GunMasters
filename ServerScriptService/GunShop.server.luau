local remote = game:GetService("ReplicatedStorage"):WaitForChild("ShopRemote")
local module = require(game:GetService("ServerScriptService"):WaitForChild("DataSave"))
local itemVals = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemValues"))
local unlockRemote = game:GetService("ReplicatedStorage"):WaitForChild("UnlockNextGui")
local remote2 = game:GetService("ReplicatedStorage"):WaitForChild("DevGUI")

local function clearWeapons(Player)
	for _, parts in pairs(Player.Character:GetChildren()) do
		if parts:IsA("Tool") then
			parts.Parent = Player.Backpack
		end
	end

	for i,items in pairs(Player.Backpack:GetChildren()) do
		items:Destroy()
	end
end

remote.OnServerEvent:Connect(function(Player,GunType,Gun,Upgrade)
	
local playerUserId = "Player_" .. Player.UserId

local Data = module.sessionData[playerUserId]["Guns"]
local CurrentEquipt = module.sessionData[playerUserId]["Misc"]["Equipt"]
local CurrentGun = Data[GunType][Gun].Order
local PlayerStats = Player.Stats

if Upgrade == "Base" then	
	local Previous = CurrentGun - 1
	local PreviousGun 	
	local PreviousGunType

--	for gun, dict in pairs(Data[GunType]) do
--		for name, values in pairs(dict) do
--			if name == "Order" then
--				if values == Previous then
--					PreviousGun = gun
--				end
--			end
--		end
--	end
	
	for gunType, dict in pairs(Data) do
		for gun, gunTab in pairs(dict) do
			if type(gunTab) ~= "boolean" then
				for name, upgrade in pairs(gunTab) do
					if name == "Order" then
						if upgrade == Previous then
							PreviousGun = gun
							PreviousGunType = gunType
						end
					end
				end
			end
		end
	end
	
	
	if Data[PreviousGunType][PreviousGun]["Skin4"] then
		local cost = itemVals.items[GunType][Gun][Upgrade]["Cost"]
		if PlayerStats.Money.Value >= cost then
			PlayerStats.Money.Value = PlayerStats.Money.Value - cost
			
			module.ChangeStat(1, Player, "Gun", Gun, "Misc", "Equipt")	
			module.ChangeStat(1, Player, "Upgrade", Upgrade, "Misc", "Equipt")
			module.ChangeStat(1, Player, "GunType", GunType, "Misc", "Equipt")
			module.ChangeStat(1, Player, "GunUpgrades", 1, "dailyMissionData", "Amount")
			
--			CurrentEquipt["Gun"] = Gun
--			CurrentEquipt["Upgrade"] = Upgrade
--			CurrentEquipt["GunType"] = GunType

			clearWeapons(Player)
			
			module.ChangeStat(1, Player, Upgrade, true, "Guns", GunType, Gun)
			unlockRemote:FireClient(Player)
			
			local NewGun = game:GetService("ServerStorage")[GunType][Upgrade][Gun]:Clone()
			NewGun.Parent = Player.Backpack
		end
	end		

elseif Upgrade == "Skin1" then
	if Data[GunType][Gun]["Base"] then
		local cost = itemVals.items[GunType][Gun][Upgrade]["Cost"]
		if PlayerStats.Money.Value >= cost then
			PlayerStats.Money.Value = PlayerStats.Money.Value - cost
			
			module.ChangeStat(1, Player, "Gun", Gun, "Misc", "Equipt")	
			module.ChangeStat(1, Player, "Upgrade", Upgrade, "Misc", "Equipt")
			module.ChangeStat(1, Player, "GunType", GunType, "Misc", "Equipt")
			module.ChangeStat(1, Player, "GunUpgrades", 1, "dailyMissionData", "Amount")
			
--			CurrentEquipt["Gun"] = Gun
--			CurrentEquipt["Upgrade"] = Upgrade
--			CurrentEquipt["GunType"] = GunType

			clearWeapons(Player)

			local NewGun = game:GetService("ServerStorage")[GunType][Upgrade][Gun]:Clone()
			NewGun.Parent = Player.Backpack
			module.ChangeStat(1, Player, Upgrade, true, "Guns", GunType, Gun)
			unlockRemote:FireClient(Player)
			-- Unlock next weapon
		end
	end
	
else
		-- Skin..i-1 true then go
	local name, num = Upgrade:match("(%a+)(%d+)$")
	local newValue = name .. num - 1	
	if Data[GunType][Gun][newValue] then
		local cost = itemVals.items[GunType][Gun][Upgrade]["Cost"]
		if PlayerStats.Money.Value >= cost then
			PlayerStats.Money.Value = PlayerStats.Money.Value - cost
			
			module.ChangeStat(1, Player, "Gun", Gun, "Misc", "Equipt")	
			module.ChangeStat(1, Player, "Upgrade", Upgrade, "Misc", "Equipt")
			module.ChangeStat(1, Player, "GunType", GunType, "Misc", "Equipt")
			module.ChangeStat(1, Player, "GunUpgrades", 1, "dailyMissionData", "Amount")
			
--			CurrentEquipt["Gun"] = Gun
--			CurrentEquipt["Upgrade"] = Upgrade
--			CurrentEquipt["GunType"] = GunType

			clearWeapons(Player)

			local NewGun = game:GetService("ServerStorage")[GunType][Upgrade][Gun]:Clone()
			NewGun.Parent = Player.Backpack
			
			module.ChangeStat(1, Player, Upgrade, true, "Guns", GunType, Gun)
			unlockRemote:FireClient(Player)
			
			if Gun == "Deagle" and Upgrade == "Skin4" then
				module.ChangeStat(1, Player, "Ignore", true, "Guns", "SMGs", "Unlocked")
				remote2:FireClient(Player, "SMGs")
			elseif Gun == "Scorpion" and Upgrade == "Skin4" then
				module.ChangeStat(1, Player, "Ignore", true, "Guns", "Shotguns", "Unlocked")
				remote2:FireClient(Player, "Shotguns")
			elseif Gun == "Remington" and Upgrade == "Skin4" then
				module.ChangeStat(1, Player, "Ignore", true, "Guns", "Rifles", "Unlocked")
				remote2:FireClient(Player, "Rifles")
			elseif Gun == "AK-47" and Upgrade == "Skin4" then
				module.ChangeStat(1, Player, "Ignore", true, "Guns", "Snipers", "Unlocked")
				remote2:FireClient(Player, "Snipers")
			end
		end
	end
end		
end)