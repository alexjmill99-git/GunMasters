local module = require(game:GetService("ServerScriptService").DataSave)
local values = require(game:GetService("ReplicatedStorage").ItemValues)

local remote = game:GetService("ReplicatedStorage").ShotgunRemote
local remoteAll = game:GetService("ReplicatedStorage").ShotgunBeamRemote

local removeTables = game:GetService("ReplicatedStorage"):WaitForChild("ClearTable")

local remotePrec = game:GetService("ReplicatedStorage").PrecisionRemote
local remoteSell = game:GetService("ReplicatedStorage").SellRemote

local remoteSound = game:GetService("ReplicatedStorage").SoundRemote
local remoteShooting = game:GetService("ReplicatedStorage").ShootingSound

local counter = {}
local threshold = 1


remote.OnServerEvent:Connect(function(plr, mouse, tool, seed)
	if not counter[plr] then
	    counter[plr] = 0
    end
        
    counter[plr] = counter[plr] + 1
        
    if counter[plr] > threshold + 1 then
        warn("Flood detected!")
    else
	
local rand = Random.new(seed)

local upgrade = tool.Upgrade
local gun = values.items["Shotguns"][tool.Name][upgrade.Value]
local gunValue = gun.PrecisionGain
local gundamage = gun.BodyDamage
local Headshotdamage = gun.HeadshotDamage

local playerUserId = "Player_" .. plr.UserId
local Data = module.sessionData[playerUserId]

local function damage(part)	
	if part then
		local humanoid = part.Parent:FindFirstChild("Humanoid")
	
		local boost = 1
		local damagePass = 1
		
		if plr.Boosts.DamageTime.Value > 0 then
			boost = 10
		end
		
		if plr.Gamepasses.DamagePass.Value then
			damagePass = 2
		end
	
		local Tag
			
		if part.Name == "Head" and humanoid then
			humanoid:TakeDamage(Headshotdamage*boost*damagePass/8)
			remoteSound:FireClient(plr, "Headshot")
			if not humanoid.Parent:FindFirstChild("Tag") then
				local Tag = Instance.new("StringValue")
				Tag.Name = "Tag"
				Tag.Parent = humanoid.Parent
				Tag.Value = plr.Name
			else
				humanoid.Parent.Tag.Value = plr.Name
			end
	
		elseif humanoid then
			humanoid:TakeDamage(gundamage*boost*damagePass/8)
			remoteSound:FireClient(plr, "Normal")
			if not humanoid.Parent:FindFirstChild("Tag") then
				local Tag = Instance.new("StringValue")
				Tag.Name = "Tag"
				Tag.Parent = humanoid.Parent
				Tag.Value = plr.Name
			else
				humanoid.Parent.Tag.Value = plr.Name
			end
		end
	end
end

if plr.Character:FindFirstChild(tool.Name) or game.Players[plr.Name].Backpack:FindFirstChild(tool.Name) then
    if Data.Guns.Shotguns[tool.Name][upgrade.Value] then
	
		local MuzzleFlash = game:GetService("ReplicatedStorage").Muzzle.Flash:Clone()
		local MuzzleFlash2 = game:GetService("ReplicatedStorage").Muzzle.Light:Clone()
		MuzzleFlash.Parent = tool.Tip
		MuzzleFlash2.Parent = tool.Tip
		
		local stats = game:GetService("Players")[plr.Name]
		local Precision = stats.leaderstats.Precision
		local MaxPrecision = stats.Stats.MaxPrecision
	
		if Precision.Value < MaxPrecision.Value then
			local precisionPass = 1
			local KOTH = 1
			
			if plr.Gamepasses.PrecisionPass.Value then
				precisionPass = 2
			end
			
			if game:GetService("CollectionService"):HasTag(plr.Character, "KOTH") then
				KOTH = 1.5
			end
			
			local Multiplier = plr.Stats.PetMultiplier.Value
			
			if (Precision.Value + math.ceil(gunValue*precisionPass*KOTH*Multiplier)) >= MaxPrecision.Value then
				Precision.Value = MaxPrecision.Value
				module.ChangeStat(1, plr, "PrecisionEarned", gunValue*precisionPass*KOTH*Multiplier, "dailyMissionData", "Amount")
				remotePrec:FireClient(plr, math.ceil(gunValue*precisionPass*KOTH*Multiplier))
				remoteSell:FireClient(plr)
			else
				Precision.Value = Precision.Value + math.ceil(gunValue*precisionPass*KOTH*Multiplier)
				module.ChangeStat(1, plr, "PrecisionEarned", gunValue*precisionPass*KOTH*Multiplier, "dailyMissionData", "Amount")
				remotePrec:FireClient(plr, math.ceil(gunValue*precisionPass*KOTH*Multiplier))
			end
		else
		remoteSell:FireClient(plr)
		end
       
		local sound = Instance.new("Sound")
		sound.SoundId = "rbxassetid://3855292863"
		sound.MaxDistance = 400
		sound.EmitterSize = 4
		sound.Volume = 1
		sound.Parent = tool.Handle
		remoteShooting:FireAllClients(sound)
		
		local ignore = {plr.Character}

		for _, player in pairs(game.Players:GetPlayers()) do
		    if player.Character then
		        for _, hat in pairs(player.Character:GetChildren()) do
		            if hat:IsA("Accoutrement") or hat:IsA("Accessory") then
		                table.insert(ignore, hat)
		            end
		        end
		
				if player.Character:FindFirstChild("PetsFolder") then
					for _, pet in pairs(player.Character.PetsFolder:GetChildren()) do
						table.insert(ignore, pet)
					end
				end
		    end
		
			if player:FindFirstChild("Safezone") then
				if player.Name ~= plr.Name then
					table.insert(ignore, player.Character)
				end
			end
		end
			
		if plr:FindFirstChild("Safezone") then
			for _, player in pairs(game.Players:GetPlayers()) do
				if player.Name ~= plr.Name then
					table.insert(ignore, player.Character)
				end
			end
		end	
		
		for i,v in pairs(workspace:FindFirstChild("IgnoreFolder"):GetDescendants()) do
			table.insert(ignore, v)
		end	
		
		for _ = 1,8 do
			local Spread = 2
			local X,Y = rand:NextNumber(-Spread, Spread), rand:NextNumber(-Spread, Spread)
			
			local BulletCFrame = CFrame.new(tool.Tip.Position, mouse) * CFrame.Angles(math.rad(X), math.rad(Y), 0)
				
			local ray = Ray.new(BulletCFrame.Position, BulletCFrame.LookVector * 300)
			local part, position = workspace:FindPartOnRayWithIgnoreList(ray, ignore, false, true)
						
			damage(part)
		end
		
		for i, Player in pairs(game:GetService("Players"):GetPlayers()) do
			if Player ~= plr then
				remoteAll:FireClient(Player, plr, tool, mouse, seed, ignore)
			end
		end	
		
		wait(.05)
		if MuzzleFlash then
			MuzzleFlash:Destroy()
		end
		
		if MuzzleFlash2 then
			MuzzleFlash2:Destroy()
		end
				
		if sound then
			wait(1)
			sound:Destroy()
		end
    end
end
end
end)

removeTables.Event:Connect(function(player)
	if counter[player] then
		counter[player] = nil
	end
end)

while true do 
   wait(1)
   for i,v in pairs(counter) do
      if v > 0 then
         counter[i] = math.max(0, v - 1)
      end
   end    
end