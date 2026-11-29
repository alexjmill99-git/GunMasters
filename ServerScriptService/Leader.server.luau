local module = require(game:GetService("ServerScriptService"):WaitForChild("DataSave"))
local itemTable = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemValues"))
local remote = game:GetService("ReplicatedStorage"):WaitForChild("DropRemote")
local Marketplace = game:GetService("MarketplaceService")
local remote2 = game:GetService("ReplicatedStorage"):WaitForChild("BREnable")

local function GetHP(plr)
	local unlocks = 0
	local playerUserId = "Player_" .. plr.UserId
	local Data = module.sessionData[playerUserId]

	for i,v in pairs(Data["ArmorMenu"]) do
		if v == true then
			unlocks = unlocks + 1
		end
	end
	
	local boost = 1
	
	local ownsGamePass = Marketplace:UserOwnsGamePassAsync(plr.UserId, 7462221)

	if plr.Boosts.HealthTime.Value > 0 then
		boost = 10
	end
	
	if unlocks > 0 and not ownsGamePass then
		return	itemTable.items["ArmorUpgrade"..unlocks]["Max"]*boost
	elseif ownsGamePass and unlocks > 0 then
		return	(itemTable.items["ArmorUpgrade"..unlocks]["Max"])*2*boost
	elseif ownsGamePass and unlocks == 0 then
		return 200 * boost
	else
		return 100 * boost
	end
end

local function removeGun(plr, char)
	for _,v in pairs(char:GetChildren()) do
		if v:IsA("Tool") then
			v.Parent = plr.Backpack
		end
	end
	
	for _,v in pairs(plr.Backpack:GetChildren()) do
		if v:IsA("Tool") then
			v:Destroy()
		end
	end
end

local function loadChar(plr, char)
		repeat wait(.1) until char:FindFirstChild("Humanoid")
		char:WaitForChild("Humanoid").DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
		
		local playerUserId = "Player_" .. plr.UserId
		local Data = module.sessionData[playerUserId]
		
		if Data == nil then
			wait(2)
			Data = module.sessionData[playerUserId]
		end

		local CurrentGun = Data["Misc"]["Equipt"]["Gun"]
		local CurrentUpgrade = Data["Misc"]["Equipt"]["Upgrade"]
		local CurrentGunType = Data["Misc"]["Equipt"]["GunType"]

		char.Humanoid.MaxHealth = GetHP(plr)
		char.Humanoid.Health = GetHP(plr)
		
		if plr:WaitForChild("Gamepasses"):WaitForChild("SpeedPass").Value then
			char.Humanoid.WalkSpeed = char.Humanoid.WalkSpeed + 8
		end
		
		if plr:GetRankInGroup(0) == 1 or plr:GetRankInGroup(0) == 2 then
			char.Humanoid.WalkSpeed = char.Humanoid.WalkSpeed + 3
		end
		
		local GunClone = game:GetService("ServerStorage"):WaitForChild(CurrentGunType)[CurrentUpgrade][CurrentGun]:Clone()
		GunClone.Parent = plr.Backpack
		
		local PetFolder = Instance.new("Folder")
		PetFolder.Name = "PetsFolder"
		PetFolder.Parent = char
		
		local Titles = game:GetService("ServerStorage"):WaitForChild("Titles"):Clone()
		Titles.Parent = char.Head
		Titles.Frame.PlayerName.Text = plr.Name
		Titles.Frame.Rank.Text = plr:WaitForChild("leaderstats").Rank.Value
		local selected = plr:WaitForChild("leaderstats").Rank.Value
		local r,g,b = itemTable.items["Colors"][selected].r,itemTable.items["Colors"][selected].g,itemTable.items["Colors"][selected].b
		Titles.Frame.Rank.TextColor3 = Color3.fromRGB(r,g,b)
		
		Titles.FrameBase.Frame.Script.Disabled = false
		
		if selected == "Novice" or selected == "Apprentice" or selected == "Butcher" then
			plr.Character.Head.Titles.Frame.Rank.TextStrokeColor3 = Color3.fromRGB(95,95,95)
		else
			plr.Character.Head.Titles.Frame.Rank.TextStrokeColor3 = Color3.fromRGB(255,255,255)
		end
		
		if plr:WaitForChild("Gamepasses"):WaitForChild("VIP").Value then
			Titles.Frame.Special.Visible = true
			Titles.Frame.Special.TextColor3 = Color3.fromRGB(255, 255, 34)
			Titles.Frame.Special.Text = "VIP"
		elseif plr.Name == "OwnerUsername1" or plr.Name == "OwnerUsername2" then
			Titles.Frame.Special.Visible = true
			Titles.Frame.Special.TextColor3 = Color3.fromRGB(35, 178, 255)
			Titles.Frame.Special.Text = "OWNER"
		end
		
		local Multi = 1
		
		for slot, pet in pairs(Data["PetsEquipped"]) do
			if pet ~= "Empty" then
				local PetClone = game.ReplicatedStorage.PetLibrary[pet]:Clone()
				PetClone.Head.Slot.Value = slot
	            PetClone.Parent = plr.Character.PetsFolder
	            PetClone.Head.CFrame = CFrame.new(plr.Character.Head.Position)
				PetClone.Head:SetNetworkOwner(plr)
				
				local num = itemTable.items["Pets"][pet]["PrecisionGain"]
				Multi = Multi + num
			end
		end
		
		plr:WaitForChild("Stats"):WaitForChild("PetMultiplier").Value = Multi
end

local function charDied(plr, char)
	if char:FindFirstChild("Tag") then
		local enemy = char["Tag"].Value
		
		if game:GetService("Players"):FindFirstChild(enemy) then
			remote:FireClient(game:GetService("Players")[enemy], plr)
	
			game:GetService("Players")[enemy].leaderstats.Kills.Value = game:GetService("Players")[enemy].leaderstats.Kills.Value + 1
			module.ChangeStat(1, game.Players[enemy], "EnemyKills", 1, "dailyMissionData", "Amount")
		end
	end
end


game.Players.PlayerAdded:Connect(function(plr)
	
	-- Leaderboar
	plr.CharacterAdded:Connect(function(char)
		loadChar(plr, char)
		char.Humanoid.Died:Connect(function(hum)
			removeGun(plr, char)
			remote2:FireClient(plr)
			charDied(plr, char)
		end)
	end)
	
	local leaderstats = Instance.new("Folder")
	leaderstats.Parent = plr
	leaderstats.Name = "leaderstats"
	
	local Precision = Instance.new("IntValue")
	Precision.Name = "Precision"
	Precision.Parent = leaderstats
	Precision.Value = 0
	Precision.Changed:Connect(function()
		module.ChangeStat(1, plr, "Precision", Precision.Value, "Stats")
		if plr.Boosts.SellTime.Value > 0 and Precision.Value > 0 then
			local moneyPass = 1
			if plr.Gamepasses.MoneyPass.Value then
				moneyPass = 2
			end
			
			if plr.Boosts.MoneyTime.Value > 0 then
				plr.Stats.Money.Value = plr.Stats.Money.Value + (Precision.Value * 10 * moneyPass)
				Precision.Value = 0
			else
				plr.Stats.Money.Value = plr.Stats.Money.Value + (Precision.Value * moneyPass)
				Precision.Value = 0
			end
		end
	end)
	
	local Kills = Instance.new("IntValue")
	Kills.Parent = leaderstats
	Kills.Name = "Kills"
	Kills.Value = 0
	Kills.Changed:Connect(function()
		module.ChangeStat(1, plr, "Kills", Kills.Value, "Stats")
		local newTitle = module.getTitle(plr)
		
		if newTitle ~= plr.leaderstats.Rank.Value then
			plr.leaderstats.Rank.Value = newTitle
		end
	end)
	
	local Rank = Instance.new("StringValue")
	Rank.Name = "Rank"
	Rank.Value = "Novice"
	Rank.Parent = leaderstats
	Rank.Changed:Connect(function(new)
		if plr.Character then
			plr.Character.Head:WaitForChild("Titles").Frame.Rank.Text = new
			local selected = plr:WaitForChild("leaderstats").Rank.Value
			local r,g,b = itemTable.items["Colors"][selected].r,itemTable.items["Colors"][selected].g,itemTable.items["Colors"][selected].b
			plr.Character.Head.Titles.Frame.Rank.TextColor3 = Color3.fromRGB(r,g,b)
			if new == "Novice" or new == "Apprentice" or new == "Butcher" then
				plr.Character.Head.Titles.Frame.Rank.TextStrokeColor3 = Color3.fromRGB(95,95,95)
			else
				plr.Character.Head.Titles.Frame.Rank.TextStrokeColor3 = Color3.fromRGB(255,255,255)
			end
		end
	end)
	
	-- Stats
	
	local Stats = Instance.new("Folder")
	Stats.Parent = plr
	Stats.Name = "Stats"
	
	local Money = Instance.new("IntValue")
	Money.Parent = Stats
	Money.Name = "Money"
	Money.Value = 0
	Money.Changed:Connect(function()
		module.ChangeStat(1, plr, "Money", Money.Value, "Stats")
	end)
	
	local Gem = Instance.new("IntValue")
	Gem.Parent = Stats
	Gem.Name = "Gems"
	Gem.Value = 0
	Gem.Changed:Connect(function()
		module.ChangeStat(1, plr, "Gems", Gem.Value, "Stats")
	end)
	
	local CurrentPets = Instance.new("IntValue")
	CurrentPets.Parent = Stats
	CurrentPets.Name = "CurrentPets"
	CurrentPets.Value = 0
	
	local PetMultiplier = Instance.new("NumberValue")
	PetMultiplier.Parent = Stats
	PetMultiplier.Name = "PetMultiplier"
	PetMultiplier.Value = 1
	
	local MaxPrecision = Instance.new("IntValue")
	MaxPrecision.Parent = Stats
	MaxPrecision.Name = "MaxPrecision"
	MaxPrecision.Value = 5
	MaxPrecision.Changed:Connect(function()
		if plr:WaitForChild("Gamepasses"):WaitForChild("InfPrecPass").Value then
			MaxPrecision.Value = 999999999999
		end
		module.ChangeStat(1, plr, "MaxPrecision", MaxPrecision.Value, "Stats")
	end)
	
	local Playtime = Instance.new("IntValue")
	Playtime.Name = "Playtime"
	Playtime.Parent = Stats
	Playtime.Changed:Connect(function()
		module.ChangeStat(1, plr, "Playtime", Playtime.Value, "Stats")
	end)
	
	-- Boosts
	
	local Boosts = Instance.new("Folder")
	Boosts.Name = "Boosts"
	Boosts.Parent = plr
	
	local DamageTime = Instance.new("IntValue")
	DamageTime.Name = "DamageTime"
	DamageTime.Value = 0
	DamageTime.Parent = Boosts
	DamageTime.Changed:Connect(function()
		module.ChangeStat(1, plr, "Damage", DamageTime.Value, "Boosts")
	end)
	
	local SellTime = Instance.new("IntValue")
	SellTime.Name = "SellTime"
	SellTime.Value = 0
	SellTime.Parent = Boosts
	SellTime.Changed:Connect(function()
		module.ChangeStat(1, plr, "Sell", SellTime.Value, "Boosts")
	end)
	
	local HealthTime = Instance.new("IntValue")
	HealthTime.Name = "HealthTime"
	HealthTime.Value = 0
	HealthTime.Parent = Boosts
	HealthTime.Changed:Connect(function()
		module.ChangeStat(1, plr, "Health", HealthTime.Value, "Boosts")
	end)
	
	local MoneyTime = Instance.new("IntValue")
	MoneyTime.Name = "MoneyTime"
	MoneyTime.Value = 0
	MoneyTime.Parent = Boosts
	MoneyTime.Changed:Connect(function()
		module.ChangeStat(1, plr, "Money", MoneyTime.Value, "Boosts")		
	end)
	
	-- Gamepasses
	
	local Gamepasses = Instance.new("Folder")
	Gamepasses.Name = "Gamepasses"
	Gamepasses.Parent = plr
	
	local SpeedPass = Instance.new("BoolValue")
 	SpeedPass.Name = "SpeedPass"
	SpeedPass.Value = Marketplace:UserOwnsGamePassAsync(plr.UserId, 7462166) or false
	SpeedPass.Parent = Gamepasses
	SpeedPass.Changed:Connect(function()
		if plr.Character and plr.Character.Humanoid.WalkSpeed > 24 then
			plr.Character.Humanoid.WalkSpeed = plr.Character.Humanoid.WalkSpeed + 8
		end
	end)
	
	local DamagePass = Instance.new("BoolValue")
 	DamagePass.Name = "DamagePass"
	DamagePass.Value = Marketplace:UserOwnsGamePassAsync(plr.UserId, 7462188) or false
	DamagePass.Parent = Gamepasses
	
	local MoneyPass = Instance.new("BoolValue")
 	MoneyPass.Name = "MoneyPass"
	MoneyPass.Value = Marketplace:UserOwnsGamePassAsync(plr.UserId, 7462213) or false
	MoneyPass.Parent = Gamepasses
	
	local PrecisionPass = Instance.new("BoolValue")
 	PrecisionPass.Name = "PrecisionPass"
	PrecisionPass.Value = Marketplace:UserOwnsGamePassAsync(plr.UserId, 7462217) or false
	PrecisionPass.Parent = Gamepasses
	
	local HealthPass = Instance.new("BoolValue")
 	HealthPass.Name = "HealthPass"
	HealthPass.Value = Marketplace:UserOwnsGamePassAsync(plr.UserId, 7462221) or false
	HealthPass.Parent = Gamepasses
	
	local InfMoneyPass = Instance.new("BoolValue")
 	InfMoneyPass.Name = "InfMoneyPass"
	InfMoneyPass.Value = Marketplace:UserOwnsGamePassAsync(plr.UserId, 7462235) or false
	InfMoneyPass.Parent = Gamepasses
	InfMoneyPass.Changed:Connect(function()
		plr.Stats.MaxPrecision.Value = 999999999999
	end)
	
	local InfPrecPass = Instance.new("BoolValue")
 	InfPrecPass.Name = "InfPrecPass"
	InfPrecPass.Value = Marketplace:UserOwnsGamePassAsync(plr.UserId, 7462238) or false
	InfPrecPass.Parent = Gamepasses
	InfPrecPass.Changed:Connect(function()
		plr.Stats.MaxPrecision.Value = 999999999999
	end)
	
	local VIP = Instance.new("BoolValue")
 	VIP.Name = "VIP"
	VIP.Value = Marketplace:UserOwnsGamePassAsync(plr.UserId, 7462241) or false
	VIP.Parent = Gamepasses
	VIP.Changed:Connect(function()
		if plr:WaitForChild("Gamepasses"):WaitForChild("VIP").Value then
			if plr.Character then
				plr.Character.Head.Titles.Frame.Special.Visible = true
				plr.Character.Head.Titles.Frame.Special.TextColor3 = Color3.fromRGB(255, 255, 34)
				plr.Character.Head.Titles.Frame.Special.Text = "VIP"
			end
		end
	end)
	
	local PetSlotsPass = Instance.new("BoolValue")
 	PetSlotsPass.Name = "PetSlotsPass"
	PetSlotsPass.Value = Marketplace:UserOwnsGamePassAsync(plr.UserId, 7750411) or false
	PetSlotsPass.Parent = Gamepasses
	
	local PetCapacPass = Instance.new("BoolValue")
 	PetCapacPass.Name = "PetCapacPass"
	PetCapacPass.Value = Marketplace:UserOwnsGamePassAsync(plr.UserId, 7949195) or false
	PetCapacPass.Parent = Gamepasses
	

	local playerUserId = "Player_" .. plr.UserId
	local Data = module.sessionData[playerUserId]
	
	if Data["Misc"].Banned then
		plr:Kick("You are banned!")
	end
end)