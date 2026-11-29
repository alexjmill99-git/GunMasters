local module = {}

local remote = game:GetService("ReplicatedStorage"):WaitForChild("UnlockRemote")
local bindable = game:GetService("ReplicatedStorage"):WaitForChild("TimersUpdate")
local valuesRemote = game:GetService("ReplicatedStorage"):WaitForChild("UpdateValuesRemote")
local itemTable = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemValues"))

local player = game.Players.LocalPlayer
local Quests  = player.PlayerGui:WaitForChild("ScreenGui").Quests
local QuestTemplates = game:GetService("ReplicatedStorage"):WaitForChild("QuestTemplates")
local Shop = player.PlayerGui:WaitForChild("ScreenGui").Shop
local GunFrame = Shop.GunFrame
local ArmorFrame = Shop.ArmorFrame
local PrecisionFrame = Shop.PrecisionFrame

local PrecItems = PrecisionFrame.Items
local ArmorItems = ArmorFrame.Items

local PistolItems = GunFrame.Pistols
local ShotgunItems = GunFrame.Shotguns
local RiflesItems = GunFrame.Rifles
local SnipersItems = GunFrame.Snipers

local SMGItems = GunFrame.SMGs
local WepSel = GunFrame.WepSelect.Weapons

module.playerData = {}

local camera = workspace.CurrentCamera

function module.MobileBR(TapPos, tool)
	local PistolRemote = game:GetService("ReplicatedStorage").BattleRoyaleRemote
	
	local ignore = {player.Character}

	for _, Otherplayer in pairs(game.Players:GetPlayers()) do
	    if Otherplayer.Character then
	        for _, hat in pairs(Otherplayer.Character:GetChildren()) do
	            if hat:IsA("Accoutrement") or hat:IsA("Accessory") then
	                table.insert(ignore, hat)
	            end
	        end
	    end
	end
	
	local unitRay = camera:ViewportPointToRay(TapPos.X, TapPos.Y)
	local ray = Ray.new(unitRay.Origin, unitRay.Direction * 300)
	
	local part, position = workspace:FindPartOnRayWithIgnoreList(ray, ignore, false, true)

	local beam = Instance.new("Part")
	beam.BrickColor = BrickColor.new("White")
	beam.FormFactor = "Custom"
	beam.Material = "Neon"
	beam.Transparency = 0.25
	beam.Anchored = true
	beam.Locked = true
	beam.CanCollide = false
	beam.Parent = workspace

	PistolRemote:FireServer(position, tool)
	
	local distance = (tool.Tip.CFrame.Position - position).magnitude
	beam.Size = Vector3.new(0.05, 0.05, distance)
	beam.CFrame = CFrame.new(tool.Tip.CFrame.Position, position) * CFrame.new(0, 0, -distance / 2)
			 
	game:GetService("Debris"):AddItem(beam, .05)
end

function module.MobilePistol(TapPos, tool)
	local PistolRemote = game:GetService("ReplicatedStorage").PistolRemote
	local ignore = {player.Character}

	for _, Otherplayer in pairs(game.Players:GetPlayers()) do
	    if Otherplayer.Character then
	        for _, hat in pairs(Otherplayer.Character:GetChildren()) do
	            if hat:IsA("Accoutrement") or hat:IsA("Accessory") then
	                table.insert(ignore, hat)
	            end
	        end
	    end
	
		if player:FindFirstChild("Safezone") then
			if Otherplayer.Name ~= player.Name then
				table.insert(ignore, player.Character)
			end
		end
	end
		
	if player:FindFirstChild("Safezone") then
		for _, Otherplayer in pairs(game.Players:GetPlayers()) do
			if Otherplayer.Name ~= player.Name then
				table.insert(ignore, Otherplayer.Character)
			end
		end
	end	
	
	for i,v in pairs(workspace:FindFirstChild("IgnoreFolder"):GetChildren()) do
		table.insert(ignore, v)
	end
	
	local unitRay = camera:ViewportPointToRay(TapPos.X, TapPos.Y)
	local ray = Ray.new(unitRay.Origin, unitRay.Direction * 300)
	
	local part, position = workspace:FindPartOnRayWithIgnoreList(ray, ignore, false, true)

	local beam = Instance.new("Part")
	beam.BrickColor = BrickColor.new("White")
	beam.FormFactor = "Custom"
	beam.Material = "Neon"
	beam.Transparency = 0.25
	beam.Anchored = true
	beam.Locked = true
	beam.CanCollide = false
	beam.Parent = workspace

	PistolRemote:FireServer(position, tool)
	
	local distance = (tool.Tip.CFrame.Position - position).magnitude
	beam.Size = Vector3.new(0.05, 0.05, distance)
	beam.CFrame = CFrame.new(tool.Tip.CFrame.Position, position) * CFrame.new(0, 0, -distance / 2)
			 
	game:GetService("Debris"):AddItem(beam, .05)
end

function module.MobileSniper(TapPos, tool)
	local PistolRemote = game:GetService("ReplicatedStorage").SniperRemote
	local ignore = {player.Character}

	for _, Otherplayer in pairs(game.Players:GetPlayers()) do
	    if Otherplayer.Character then
	        for _, hat in pairs(Otherplayer.Character:GetChildren()) do
	            if hat:IsA("Accoutrement") or hat:IsA("Accessory") then
	                table.insert(ignore, hat)
	            end
	        end
	    end
	
		if player:FindFirstChild("Safezone") then
			if Otherplayer.Name ~= player.Name then
				table.insert(ignore, player.Character)
			end
		end
	end
		
	if player:FindFirstChild("Safezone") then
		for _, Otherplayer in pairs(game.Players:GetPlayers()) do
			if Otherplayer.Name ~= player.Name then
				table.insert(ignore, Otherplayer.Character)
			end
		end
	end	
	
	for i,v in pairs(workspace:FindFirstChild("IgnoreFolder"):GetChildren()) do
		table.insert(ignore, v)
	end
	
	local unitRay = camera:ViewportPointToRay(TapPos.X, TapPos.Y)
	local ray = Ray.new(unitRay.Origin, unitRay.Direction * 800)
	
	local part, position = workspace:FindPartOnRayWithIgnoreList(ray, ignore, false, true)

	local beam = Instance.new("Part")
	beam.BrickColor = BrickColor.new("White")
	beam.FormFactor = "Custom"
	beam.Material = "Neon"
	beam.Transparency = 0.25
	beam.Anchored = true
	beam.Locked = true
	beam.CanCollide = false
	beam.Parent = workspace

	PistolRemote:FireServer(position, tool)
	
	local distance = (tool.Tip.CFrame.Position - position).magnitude
	beam.Size = Vector3.new(0.05, 0.05, distance)
	beam.CFrame = CFrame.new(tool.Tip.CFrame.Position, position) * CFrame.new(0, 0, -distance / 2)
			 
	game:GetService("Debris"):AddItem(beam, .05)
end

function module.MobileSniperButton(X, Y, tool)
	local PistolRemote = game:GetService("ReplicatedStorage").SniperRemote
	local ignore = {player.Character}

	for _, Otherplayer in pairs(game.Players:GetPlayers()) do
	    if Otherplayer.Character then
	        for _, hat in pairs(Otherplayer.Character:GetChildren()) do
	            if hat:IsA("Accoutrement") or hat:IsA("Accessory") then
	                table.insert(ignore, hat)
	            end
	        end
	    end
	
		if player:FindFirstChild("Safezone") then
			if Otherplayer.Name ~= player.Name then
				table.insert(ignore, player.Character)
			end
		end
	end
		
	if player:FindFirstChild("Safezone") then
		for _, Otherplayer in pairs(game.Players:GetPlayers()) do
			if Otherplayer.Name ~= player.Name then
				table.insert(ignore, Otherplayer.Character)
			end
		end
	end	
	
	for i,v in pairs(workspace:FindFirstChild("IgnoreFolder"):GetChildren()) do
		table.insert(ignore, v)
	end
	
	
	local unitRay = camera:ViewportPointToRay(X,Y)
	
	local ray = Ray.new(unitRay.Origin, unitRay.Direction * 800)
	
	local part, position = workspace:FindPartOnRayWithIgnoreList(ray, ignore, false, true)

	local beam = Instance.new("Part")
	beam.BrickColor = BrickColor.new("White")
	beam.FormFactor = "Custom"
	beam.Material = "Neon"
	beam.Transparency = 0.25
	beam.Anchored = true
	beam.Locked = true
	beam.CanCollide = false
	beam.Parent = workspace

	PistolRemote:FireServer(position, tool)
	
	local distance = (tool.Tip.CFrame.Position - position).magnitude
	beam.Size = Vector3.new(0.05, 0.05, distance)
	beam.CFrame = CFrame.new(tool.Tip.CFrame.Position, position) * CFrame.new(0, 0, -distance / 2)
			 
	game:GetService("Debris"):AddItem(beam, .05)
end

function module.Quests()
	-- Pick the correct GUI for the day
	local dateTable = os.date("!*t", os.time())
	local currentDay = dateTable.wday
	local QuestMax = itemTable.items["Quests"]["Day"..currentDay]
		
	local Temp = QuestTemplates["Day"..currentDay]:Clone()
	Temp.Parent = Quests
	
	for i,v in pairs(QuestMax) do
		local Stat = module.playerData["dailyMissionData"][i]["Amount"]
		local Max = v["Amount"]
		
		Quests["Day"..currentDay][i].Money.Gems.Text = v["Reward"]

		if Stat >= Max then
			Quests["Day"..currentDay][i].ProgressBar.Frame.Home.Change:TweenSize(UDim2.new(Max/Max,0,1,0), Enum.EasingDirection.In, Enum.EasingStyle.Linear, .5, true)
			Quests["Day"..currentDay][i].ProgressBar.Frame.Number.Text = "Completed!"
		else
			Quests["Day"..currentDay][i].ProgressBar.Frame.Home.Change:TweenSize(UDim2.new(Stat/Max,0,1,0), Enum.EasingDirection.In, Enum.EasingStyle.Linear, .5, true)
			Quests["Day"..currentDay][i].ProgressBar.Frame.Number.Text = Stat.." / "..Max
		end
	end	
end

function module.Change(statName, value)
	local dateTable = os.date("!*t", os.time())
	local currentDay = dateTable.wday
	local QuestMax = itemTable.items["Quests"]["Day"..currentDay][statName]["Amount"]
	
	if value >= QuestMax then
		Quests["Day"..currentDay][statName].ProgressBar.Frame.Home.Change:TweenSize(UDim2.new(QuestMax/QuestMax,0,1,0), Enum.EasingDirection.In, Enum.EasingStyle.Linear, .5, true)
		Quests["Day"..currentDay][statName].ProgressBar.Frame.Number.Text = "Completed!"
	else
		Quests["Day"..currentDay][statName].ProgressBar.Frame.Home.Change:TweenSize(UDim2.new(value/QuestMax,0,1,0), Enum.EasingDirection.In, Enum.EasingStyle.Linear, .5, true)
		Quests["Day"..currentDay][statName].ProgressBar.Frame.Number.Text = value.." / "..QuestMax
	end
end

-- Unlock Weapon Classes
function module.GunClasses()
	
local SMGs = module.playerData["Guns"]["SMGs"].Unlocked
local Shotguns = module.playerData["Guns"]["Shotguns"].Unlocked
local Rifles = module.playerData["Guns"]["Rifles"].Unlocked	
local Snipers = module.playerData["Guns"]["Snipers"].Unlocked	

if SMGs then
	WepSel.Weapon2.WeaponPic.Lock.Visible = false
	WepSel.Weapon2.LockValue.Text = "Unlocked"
	WepSel.Weapon2.LockValue.TextColor3 = Color3.fromRGB(99, 214, 255)
end

if Shotguns then
	WepSel.Weapon3.WeaponPic.Lock.Visible = false
	WepSel.Weapon3.LockValue.Text = "Unlocked"
	WepSel.Weapon3.LockValue.TextColor3 = Color3.fromRGB(99, 214, 255)
end

if Rifles then
	WepSel.Weapon4.WeaponPic.Lock.Visible = false
	WepSel.Weapon4.LockValue.Text = "Unlocked"
	WepSel.Weapon4.LockValue.TextColor3 = Color3.fromRGB(99, 214, 255)
end

if Snipers then
	WepSel.Weapon5.WeaponPic.Lock.Visible = false
	WepSel.Weapon5.LockValue.Text = "Unlocked"
	WepSel.Weapon5.LockValue.TextColor3 = Color3.fromRGB(99, 214, 255)
end
end

-- Precision Unlock
function module.Precision()
	local unlocks = 1
	for precision, value in pairs(module.playerData["PrecisionMenu"]) do
		if value == true then
			unlocks = unlocks + 1
		end
	end
	
	if unlocks == 41 then
		unlocks = 40
	end
	
	if unlocks > 1 then
		for i = 2, unlocks do
			PrecItems:FindFirstChild("P"..i):FindFirstChild("Lock").Visible = false
			PrecItems:FindFirstChild("P"..i):FindFirstChild("Button").Visible = true
		end
	end
end

-- Armor Unlock
function module.Armor()
	local unlocks = 1
	for armor, value in pairs(module.playerData["ArmorMenu"]) do
		if value == true then
			unlocks = unlocks + 1
		end
	end
	
	if unlocks == 35 then
		unlocks = 34
	end
	
	if unlocks > 1 then
		for i = 2, unlocks do
			ArmorItems:FindFirstChild("P"..i):FindFirstChild("Lock").Visible = false
			ArmorItems:FindFirstChild("P"..i):FindFirstChild("Button").Visible = true
		end
	end
end

-- Pistol Unlock

function module.Pistols()
	local unlocks = 0
	
	for pistol, tabVal in pairs(module.playerData["Guns"]["Pistols"]) do
		for i, bool in pairs(tabVal) do
			if bool == true then
				unlocks = unlocks + 1
			end
		end
	end
	
	if unlocks == 25 then
		unlocks = 24
	end
	
	if unlocks > 1 then
		for i = 2, unlocks do
			PistolItems:FindFirstChild("P"..i).Ambient = Color3.fromRGB(200,200,200)
			PistolItems:FindFirstChild("P"..i).LightColor = Color3.fromRGB(200,200,200)
			PistolItems:FindFirstChild("P"..i):FindFirstChild("Button").Visible = true
		end
	end
end

-- Shotgun Unlock

function module.Shotguns()
	
	local unlocks = 1
	
	for shotgun, tabVal in pairs(module.playerData["Guns"]["Shotguns"]) do
		if type(tabVal) ~= "boolean" then
			for i, bool in pairs(tabVal) do
				if bool == true then
					unlocks = unlocks + 1
				end
			end
		end
	end
	
	if unlocks == 26 then
		unlocks = 25
	end
	
	if unlocks > 0 then
		for i = 1, unlocks do
			ShotgunItems:FindFirstChild("P"..i).Ambient = Color3.fromRGB(200,200,200)
			ShotgunItems:FindFirstChild("P"..i).LightColor = Color3.fromRGB(200,200,200)
			ShotgunItems:FindFirstChild("P"..i):FindFirstChild("Button").Visible = true
		end
	end	
end

-- Rifles Unlock

function module.Rifles()
	local unlocks = 1
	
	for shotgun, tabVal in pairs(module.playerData["Guns"]["Rifles"]) do
		if type(tabVal) ~= "boolean" then
			for i, bool in pairs(tabVal) do
				if bool == true then
					unlocks = unlocks + 1
				end
			end
		end
	end
	
	if unlocks == 26 then
		unlocks = 25
	end
	
	if unlocks > 0 then
		for i = 1, unlocks do
			RiflesItems:FindFirstChild("P"..i).Ambient = Color3.fromRGB(200,200,200)
			RiflesItems:FindFirstChild("P"..i).LightColor = Color3.fromRGB(200,200,200)
			RiflesItems:FindFirstChild("P"..i):FindFirstChild("Button").Visible = true
		end
	end	
end

-- SMGs Unlock

function module.SMGs()
	
	local unlocks = 1
	
	for SMGs, tabVal in pairs(module.playerData["Guns"]["SMGs"]) do
		if type(tabVal) ~= "boolean" then
			for i, bool in pairs(tabVal) do
				if bool == true then
					unlocks = unlocks + 1
				end
			end
		end
	end
	
	if unlocks == 26 then
		unlocks = 25
	end
	
	if unlocks > 0 then
		for i = 1, unlocks do
			SMGItems:FindFirstChild("P"..i).Ambient = Color3.fromRGB(200,200,200)
			SMGItems:FindFirstChild("P"..i).LightColor = Color3.fromRGB(200,200,200)
			SMGItems:FindFirstChild("P"..i):FindFirstChild("Button").Visible = true
		end
	end	
end

-- Sniper Unlock

function module.Snipers()
	local unlocks = 1
	
	for shotgun, tabVal in pairs(module.playerData["Guns"]["Snipers"]) do
		if type(tabVal) ~= "boolean" then
			for i, bool in pairs(tabVal) do
				if bool == true then
					unlocks = unlocks + 1
				end
			end
		end
	end
	
	if unlocks == 26 then
		unlocks = 25
	end
	
	if unlocks > 0 then
		for i = 1, unlocks do
			SnipersItems:FindFirstChild("P"..i).Ambient = Color3.fromRGB(200,200,200)
			SnipersItems:FindFirstChild("P"..i).LightColor = Color3.fromRGB(200,200,200)
			SnipersItems:FindFirstChild("P"..i):FindFirstChild("Button").Visible = true
		end
	end	
end

-- GetData
remote.OnClientEvent:Connect(function(data)
	module.playerData = data
	module.Precision()
	module.Armor()
	module.Pistols()
	module.SMGs()
	module.Shotguns()
	module.Rifles()
	module.Snipers()
	module.GunClasses()
	module.Quests()
	bindable:Fire()
	-- Guns here
end)


-- Update data
valuesRemote.OnClientEvent:Connect(function(statName, value, location, gunType, gunName)
	if location == "Stats" or location == "PrecisionMenu" or location == "ArmorMenu" or location == "Boosts" then
		wait()
		
		if location == nil or statName == nil or value == nil then
			print(location, statName, value)
		end
		
		module.playerData[location][statName] = value
	elseif location == "Guns" and gunName ~= "Unlocked" then
		module.playerData[location][gunType][gunName][statName] = value
	elseif location == "PetsEquipped" then
		module.playerData[location][statName] = value
	elseif location == "Guns" and gunName == "Unlocked" then
		module.playerData[location][gunType][gunName] = value
	elseif location == "Misc" and gunType == "Equipt" then
		module.playerData[location][gunType][statName] = value
	elseif location == "Misc" and gunType ~= "Equipt" then
		module.playerData[location][statName] = value
	elseif location == "dailyMissionData" then
		if typeof(value) == "number" and value > 0 then
			module.playerData[location][statName][gunType] = module.playerData[location][statName][gunType] + value
			module.Change(statName, module.playerData[location][statName][gunType])
		elseif typeof(value) == "boolean" then
			module.playerData[location][statName][gunType] = value
		end
		-- Change gui tweens/numbers
	end
end)

return module
