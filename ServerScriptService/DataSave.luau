local PlayerStatManager = {}

local DataStoreService = game:GetService("DataStoreService")

local KillsData = DataStoreService:GetOrderedDataStore("KillsData2")
local MoneyData = DataStoreService:GetOrderedDataStore("MoneyData3")
local GemsData = DataStoreService:GetOrderedDataStore("GemsData2")

local checkTable = game:GetService("ReplicatedStorage"):WaitForChild("CheckTable")

local removeTables = game:GetService("ReplicatedStorage"):WaitForChild("ClearTable")

local shutdown = game:GetService("ReplicatedStorage"):WaitForChild("ShutdownRemote")

local completedShutdown = game:GetService("ReplicatedStorage"):WaitForChild("completedShutdown")

local playerData = DataStoreService:GetDataStore("Test56")

local Queue = {}

local LastRequest = {}

local LeavingTable = {}

local LastProcess = tick()

PlayerStatManager.sessionData = {}
 
local ServerShutdown = false

local AUTOSAVE_INTERVAL = 180

local remote = game:GetService("ReplicatedStorage"):WaitForChild("UnlockRemote")

local valuesRemote = game:GetService("ReplicatedStorage"):WaitForChild("UpdateValuesRemote")

local remotePets = game:GetService("ReplicatedStorage"):WaitForChild("PetAdd")

local itemTable = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemValues"))

 
function PlayerStatManager:ChangeStat(player, statName, value, location, gunType, gunName)
	local playerUserId = "Player_" .. player.UserId
		if location == "Stats" or location == "PrecisionMenu" or location == "ArmorMenu" or location == "Boosts" then
			PlayerStatManager.sessionData[playerUserId][location][statName] = value
			valuesRemote:FireClient(player, statName, value, location)
			--module.ChangeStat(1, plr, "Money", Money.Value, "Stats")
		elseif location == "Guns" and gunName ~= "Unlocked" then
			PlayerStatManager.sessionData[playerUserId][location][gunType][gunName][statName] = value
			valuesRemote:FireClient(player, statName, value, location, gunType, gunName)
			--module.ChangeStat(1, Player, Upgrade, true, "Guns", GunType, Gun)	
		elseif location == "PetsEquipped" then
			PlayerStatManager.sessionData[playerUserId][location][statName] = value
			valuesRemote:FireClient(player, statName, value, location)
			--module.ChangeStat(1, Player, "Slot1", PetNameHere, "PetsEquipped")
		elseif location == "Guns" and gunName == "Unlocked" then
			PlayerStatManager.sessionData[playerUserId][location][gunType][gunName] = value
			valuesRemote:FireClient(player, statName, value, location, gunType, gunName)
			--module.ChangeStat(1, Player, "Ignore", true, "Guns", "GunClass", "Unlocked")	
		elseif location == "Misc" and gunType == "Equipt" then
			PlayerStatManager.sessionData[playerUserId][location][gunType][statName] = value
			valuesRemote:FireClient(player, statName, value, location, gunType)
			--module.ChangeStat(1, Player, "ValueTitle", value, "Misc", "Equipt")
		elseif location == "Misc" and gunType ~= "Equipt" then
			PlayerStatManager.sessionData[playerUserId][location][statName] = value
			valuesRemote:FireClient(player, statName, value, location)
			--module.ChangeStat(1, Player, "SmallPack", true, "Misc")
		elseif location == "dailyMissionData" then
			if typeof(value) == "number" then
				PlayerStatManager.sessionData[playerUserId][location][statName][gunType] = PlayerStatManager.sessionData[playerUserId][location][statName][gunType] + value
				
				local dateTable = os.date("!*t", os.time())
				local currentDay = dateTable.wday
				
				local continue = false
				
				for i,v in pairs(itemTable.items["Quests"]["Day"..currentDay]) do
					if i == statName then
						continue = true
						break
					end
				end
				
				if continue then
					-- Line ^ will error when statName is not under that day
					local QuestMax = itemTable.items["Quests"]["Day"..currentDay][statName]["Amount"]
					
					local Stat = PlayerStatManager.sessionData[playerUserId][location][statName]
					
					local Completed = Stat["Finished"]
					local CurrentVal = Stat["Amount"]
		
					if CurrentVal >= QuestMax and (not Completed) then
						PlayerStatManager.ChangeStat(1, player, statName, true, "dailyMissionData", "Finished")
						local RewardAmt = itemTable.items["Quests"]["Day"..currentDay][statName]["Reward"]
						
						player.Stats.Gems.Value = player.Stats.Gems.Value + RewardAmt
					end
					
					valuesRemote:FireClient(player, statName, value, location, gunType)
				end
				
			elseif typeof(value) == "boolean" then
				PlayerStatManager.sessionData[playerUserId][location][statName][gunType] = value
				
				valuesRemote:FireClient(player, statName, value, location, gunType)
			end
			
			
			-- module.ChangeStat(1, plr, statValueName, 0, "dailyMissionData", "Amount")
		end
end

local function GetLatestData(Data, DefaultData)
    for Key, Value in pairs(DefaultData) do
        if not Data[Key] then
            Data[Key] = Value
        elseif type(Value) == "table" then
            GetLatestData(Data[Key], DefaultData[Key])
        end
    end
end

function PlayerStatManager.getTitle(player)
	local playerUserId = "Player_" .. player.UserId
	local Data = PlayerStatManager.sessionData[playerUserId]
	
	local amt = Data.Stats.Kills
	local titles = itemTable.items["Titles"]
	
	local currentHighest = 0
	
	for _, kills in pairs(titles) do
		if amt >= kills and kills > currentHighest then
			currentHighest = kills
		end
	end
	
	for title, kills in pairs(titles) do
		if currentHighest == kills then
			return title
		end
	end
end

local function setupPlayerData(player)
	local playerUserId = "Player_" .. player.UserId
	-- Values
	local Kills = player:WaitForChild("leaderstats").Kills
	local Money = player:WaitForChild("Stats").Money
	local Precision = player:WaitForChild("leaderstats").Precision
	local MaxPrecision = player:WaitForChild("Stats").MaxPrecision
	local Gems = player:WaitForChild("Stats").Gems
	local Rank = player:WaitForChild("leaderstats").Rank
	local Playtime = player:WaitForChild("Stats").Playtime
	local CurrentSlots = player:WaitForChild("Stats").CurrentPets
	
	-- Boosts
	local DamageTime = player:WaitForChild("Boosts").DamageTime
	local SellTime = player:WaitForChild("Boosts").SellTime
	local HealthTime = player:WaitForChild("Boosts").HealthTime
	local MoneyTime = player:WaitForChild("Boosts").MoneyTime

	local DefaultData = {
		
					["Boosts"] = {
							Damage = 0,
							Sell = 0,
							Health = 0,
							Money = 0},
					
					["PetsEquipped"] = {
							["Slot1"] = "Empty",
							["Slot2"] = "Empty", 
							["Slot3"] = "Empty", 
							["Slot4"] = "Empty"},
					
					["LastLogin"] = {wday = 0, yday = 0},
					
					["dailyMissionData"] = {
							MoneyEarned = {
									Amount = 0,
									Finished = false},
							GunUpgrades = {
									Amount = 0,
									Finished = false},
							PlayTime = {
									Amount = 0,
									Finished = false},
							EnemyKills = {
									Amount = 0,
									Finished = false},
							FlagsTaken = {
									Amount = 0,
									Finished = false},
							KOTH = {
									Amount = 0,
									Finished = false},
							Headshots = {
									Amount = 0,
									Finished = false},
							HealthUpgrades = {
									Amount = 0,
									Finished = false},
							Reloads = {
									Amount = 0,
									Finished = false},
							CoinsCollected = {
									Amount = 0,
									Finished = false},
							PrecisionEarned = {
									Amount = 0,
									Finished = false},
							BRWins = {
									Amount = 0,
									Finished = false},
							Bodyshots = {
									Amount = 0,
									Finished = false},
							PrecisionUpgrades = {
									Amount = 0,
									Finished = false}},
					
					["Misc"] = {
						Banned = false, Tutorial = false, Tutorial2 = false, Tutorial3 = false, Code1 = false, Code2 = false, Code3 = false, SmallPack = false, LargePack = false, Equipt = {
																["Gun"] = "Glock",
																["Upgrade"] = "Base",
																["GunType"] = "Pistols"}},
					["Stats"] = {
						Kills = 0, Money = 0, Precision = 0, MaxPrecision = 5, MaxSlots = 50, Gems = 0, Playtime = 0, DailyReward = 0},
					
					["Guns"] = {
						["Pistols"] = {
								["Tec-9"] = {
											Order = 4,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["Glock"] = {
											Order = 1,
											["Base"] = true,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["M1911"] = {
											Order = 2,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["357 Magnum"] = {
											Order = 3,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["Deagle"] = {
											Order = 5,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false}},
						["SMGs"] = {
								Unlocked = false,
								["MAC-10"] = {
											Order = 6,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["Uzi"] = {
											Order = 7,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["MP5"] = {
											Order = 8,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["P90"] = {
											Order = 9,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["Scorpion"] = {
											Order = 10,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false}},
						["Shotguns"] = {
								Unlocked = false,
								["XM1014"] = {
											Order = 14,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["MAG-7"] = {
											Order = 13,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["Nova"] = {
											Order = 12,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["Sawed-off"] = {
											Order = 11,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["Remington"] = {
											Order = 15,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false}},
						["Rifles"] = {
								Unlocked = false,
								["AK-47"] = {
											Order = 20,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["M4"] = {
											Order = 18,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["SCAR-H"] = {
											Order = 19,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["FAMAS"] = {
											Order = 16,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["FAL"] = {
											Order = 17,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false}},
						["Snipers"] = {
								Unlocked = false,
								["M24"] = {
											Order = 21,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["SSG-08"] = {
											Order = 22,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["Barrett"] = {
											Order = 25,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["M98B"] = {
											Order = 23,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["SRR61"] = {
											Order = 24,
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false}},
						["Heavys"] = {
								Unlocked = false,
								["Negev"] = {
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["M249"] = {
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["MK49"] = {
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["MG4"] = {
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false},
								["PK"] = {
											["Base"] = false,
											["Skin1"] = false,
											["Skin2"] = false,
											["Skin3"] = false,
											["Skin4"] = false}}},
						["PrecisionMenu"] = {
							PrecisionUpgrade1 = false,
							PrecisionUpgrade2 = false,
							PrecisionUpgrade3 = false,
							PrecisionUpgrade4 = false,
							PrecisionUpgrade5 = false,
							PrecisionUpgrade6 = false,
							PrecisionUpgrade10 = false,
							PrecisionUpgrade11 = false,
							PrecisionUpgrade12 = false,
							PrecisionUpgrade13 = false,
							PrecisionUpgrade14 = false,
							PrecisionUpgrade15 = false,
							PrecisionUpgrade16 = false,
							PrecisionUpgrade17 = false,
							PrecisionUpgrade18 = false,
							PrecisionUpgrade19 = false,
							PrecisionUpgrade20 = false,
							PrecisionUpgrade21 = false,
							PrecisionUpgrade22 = false,
							PrecisionUpgrade23 = false,
							PrecisionUpgrade24 = false,
							PrecisionUpgrade25 = false,
							PrecisionUpgrade26 = false,
							PrecisionUpgrade27 = false,
							PrecisionUpgrade28 = false,
							PrecisionUpgrade29 = false,
							PrecisionUpgrade30 = false,
							PrecisionUpgrade31 = false,
							PrecisionUpgrade32 = false,
							PrecisionUpgrade33 = false,
							PrecisionUpgrade34 = false,
							PrecisionUpgrade35 = false,
							PrecisionUpgrade36 = false,
							PrecisionUpgrade37 = false,
							PrecisionUpgrade38 = false,
							PrecisionUpgrade39 = false,
							PrecisionUpgrade40 = false},
						["ArmorMenu"] = {
							ArmorUpgrade1 = false,
							ArmorUpgrade2 = false,
							ArmorUpgrade3 = false,
							ArmorUpgrade4 = false,
							ArmorUpgrade5 = false,
							ArmorUpgrade6 = false,
							ArmorUpgrade7 = false,
							ArmorUpgrade8 = false,
							ArmorUpgrade9 = false,
							ArmorUpgrade10 = false,
							ArmorUpgrade11 = false,
							ArmorUpgrade12 = false,
							ArmorUpgrade13 = false,
							ArmorUpgrade14 = false,
							ArmorUpgrade15 = false,
							ArmorUpgrade16 = false,
							ArmorUpgrade17 = false,
							ArmorUpgrade18 = false,
							ArmorUpgrade19 = false,
							ArmorUpgrade20 = false,
							ArmorUpgrade21 = false,
							ArmorUpgrade22 = false,
							ArmorUpgrade23 = false,
							ArmorUpgrade24 = false,
							ArmorUpgrade25 = false,
							ArmorUpgrade26 = false,
							ArmorUpgrade27 = false,
							ArmorUpgrade28 = false,
							ArmorUpgrade29 = false,
							ArmorUpgrade30 = false,
							ArmorUpgrade31 = false,
							ArmorUpgrade32 = false,
							ArmorUpgrade33 = false,
							ArmorUpgrade34 = false},
						
                ["Pets"] = {
							-- Mammal
                            ["Brown Dog"] = 0,
							["Black Cat"] = 0,
							["Bunny"] = 0,
							["Black Dog"] = 0,
							["White Cat"] = 0,
							["Panda"] = 0,
							-- Ocean
							["Gold Fish"] = 0,
							["Red Fish"] = 0,
							["Starfish"] = 0,
							["Anglerfish"] = 0,
							["Jellyfish"] = 0,
							["Shark"] = 0,
							-- Dominus
							["Green Dominus"] = 0,
							["Blue Dominus"] = 0,
							["Pink Dominus"] = 0,
							["Black Dominus"] = 0,
							["White Dominus"] = 0,
							["Urban Camo Dominus"] = 0,
							-- Robux
							["Demon Shark"] = 0}}

	
	local success, data = pcall(function()
		return playerData:GetAsync(playerUserId)
	end)
	
	if success then
		if not data then
			data = DefaultData
			PlayerStatManager.sessionData[playerUserId] = data
			remote:FireClient(player, data)
		else
			
			GetLatestData(data, DefaultData)
			
			PlayerStatManager.sessionData[playerUserId] = data
			
			local dateTable = os.date("!*t", os.time())
			
			if dateTable.wday ~= data.LastLogin.wday and dateTable.yday ~= data.LastLogin.yday then
				for i,v in pairs (PlayerStatManager.sessionData[playerUserId].dailyMissionData) do
					PlayerStatManager.sessionData[playerUserId].dailyMissionData[i]["Amount"] = 0
					PlayerStatManager.sessionData[playerUserId].dailyMissionData[i]["Finished"] = false
				end			
			end			

			
			if data.Guns.Rifles["AK-47"].Skin4 and not data.Guns.Snipers.Unlocked then
				PlayerStatManager.sessionData[playerUserId].Guns.Snipers.Unlocked = true
			end
			
			-- Values

			Kills.Value = data.Stats.Kills
			Money.Value = data.Stats.Money
			Precision.Value = data.Stats.Precision
			MaxPrecision.Value = data.Stats.MaxPrecision
			Gems.Value = data.Stats.Gems
			Rank.Value = PlayerStatManager.getTitle(player)
			Playtime.Value = data.Stats.Playtime
			
			-- Boosts
			
			DamageTime.Value = data.Boosts.Damage
			HealthTime.Value = data.Boosts.Health
			SellTime.Value = data.Boosts.Sell
			MoneyTime.Value = data.Boosts.Money
			
--			for i,v in pairs(PlayerStatManager.sessionData[playerUserId]["Pets"]) do
--				print(i,v)
--			end
			
			local currentSlots = 0
			
			for pet, amt in pairs(PlayerStatManager.sessionData[playerUserId]["Pets"]) do
				currentSlots = currentSlots + amt
			end
			
			CurrentSlots.Value = currentSlots
			
			remotePets:FireClient(player, PlayerStatManager.sessionData[playerUserId]["Pets"], PlayerStatManager.sessionData[playerUserId]["PetsEquipped"])

			remote:FireClient(player, PlayerStatManager.sessionData[playerUserId])
			

		end
		else
			warn("Cannot access data store for player!")
			print("Retrying")
			setupPlayerData(player)
	end
end

local function SessionSave(playerUserId, DataCopy)
	playerData:SetAsync(playerUserId, DataCopy)
end

local function KillsLB(NameUser, playerName, action, DataCopy)
	if action == "Leaving" then
		local Stat = DataCopy["Stats"].Kills
		KillsData:SetAsync(playerName, Stat)
	else
		local playerUserId = string.sub(NameUser, 8)
		local playerName = game.Players:GetPlayerByUserId(playerUserId)
		
		local Stat = DataCopy["Stats"].Kills
		KillsData:SetAsync(playerName.Name, Stat)
	end
end

local function MoneyLB(NameUser, playerName, action, DataCopy)
	if action == "Leaving" then
		local Stat = DataCopy["Stats"].Money
		MoneyData:SetAsync(playerName, Stat)
	else
		local playerUserId = string.sub(NameUser, 8)
		local playerName = game.Players:GetPlayerByUserId(playerUserId)
		
		local Stat = DataCopy["Stats"].Money
		MoneyData:SetAsync(playerName.Name, Stat)
	end
end

local function GemsLB(NameUser, playerName, action, DataCopy)
	if action == "Leaving" then
		local Stat = DataCopy["Stats"].Gems
		GemsData:SetAsync(playerName, Stat)
	else
		local playerUserId = string.sub(NameUser, 8)
		local playerName = game.Players:GetPlayerByUserId(playerUserId)
		
		local Stat = DataCopy["Stats"].Gems
		GemsData:SetAsync(playerName.Name, Stat)
	end
end

local function savePlayerData(playerUserId, playerName, action)
	if PlayerStatManager.sessionData[playerUserId] then
	
		local DataCopy = PlayerStatManager.sessionData[playerUserId]
		
		if action == "Leaving" then
			PlayerStatManager.sessionData[playerUserId] = nil
		end
		
		local Request = function()
			local dateTable = os.date("!*t", os.time())
			DataCopy.LastLogin.wday = dateTable.wday
			DataCopy.LastLogin.yday = dateTable.yday
			
			SessionSave(playerUserId, DataCopy)
			KillsLB(playerUserId, playerName, action, DataCopy)
			MoneyLB(playerUserId, playerName, action, DataCopy)
			GemsLB(playerUserId, playerName, action, DataCopy)
			
			LastRequest[playerUserId] = tick()
			
			if action == "Leaving" then
				table.remove(LeavingTable, 1)
			end
		end
		
		local ReqTable = {Request, playerUserId}
		
		if not LastRequest[playerUserId] then
			-- First save of game
			LastRequest[playerUserId] = tick()
			Request()
		elseif (tick() - LastRequest[playerUserId]) >= 6 then
			-- Save now
			LastRequest[playerUserId] = tick()
			Request()
		elseif (tick() - LastRequest[playerUserId]) < 6 then
			-- Add to queue
			LastRequest[playerUserId] = tick()
			PlayerStatManager.AddRequest(ReqTable)
		end
	end
end

local function saveOnExit(player)
	local playerUserId = "Player_" .. player.UserId
	table.insert(LeavingTable, 1, playerUserId)
	
	removeTables:Fire(player)
	
	savePlayerData(playerUserId, player.Name, "Leaving")
	
	repeat
		wait(3)
	until
		#Queue == 0 and #LeavingTable == 0
		
	LastRequest[playerUserId] = nil
end

local function autoSave()
	while wait(180) do
		for playerUserId, data in pairs(PlayerStatManager.sessionData) do
			savePlayerData(playerUserId)
		end
	end
end

local function DataProcess()
	while true do
		wait(1)
		if Queue[1] then
		    local RequestTab = Queue[1]
			local NextRequest = RequestTab[1]
			local playerID = RequestTab[2]
			local LastTick = LastRequest[playerID]
			
			if (tick() - LastTick) >= 6 then
			    table.remove(Queue, 1)
			  	local Success, Result = pcall(function()
			        NextRequest()
				end)
			else
				repeat 
					wait()
				until
					(tick() - LastTick) >= 6
			    table.remove(Queue, 1)
			  	local Success, Result = pcall(function()
			        NextRequest()
				end)
			end
		end
	end
end

local function bindSave()
	if not game:GetService("RunService"):IsStudio() then
		repeat
		wait(3)
		print(#Queue, #LeavingTable)
		until #Queue == 0 and #LeavingTable == 0
		
		completedShutdown:Fire()
	end
end

function PlayerStatManager.AddRequest(RequestTab)
    table.insert(Queue, RequestTab)
end

spawn(DataProcess)

spawn(autoSave)

game:BindToClose(bindSave)

game.Players.PlayerAdded:Connect(setupPlayerData)

game.Players.PlayerRemoving:Connect(saveOnExit)
 
return PlayerStatManager