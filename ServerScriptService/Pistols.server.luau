local module = require(game:GetService("ServerScriptService").DataSave)
local values = require(game:GetService("ReplicatedStorage").ItemValues)

local remote = game:GetService("ReplicatedStorage").PistolRemote
local remoteAll = game:GetService("ReplicatedStorage").BeamRemote

local removeTables = game:GetService("ReplicatedStorage"):WaitForChild("ClearTable")

local remotePrec = game:GetService("ReplicatedStorage").PrecisionRemote
local remoteSell = game:GetService("ReplicatedStorage").SellRemote

local remoteSound = game:GetService("ReplicatedStorage").SoundRemote
local remoteShooting = game:GetService("ReplicatedStorage").ShootingSound

local reward = {}
local counter = {}
local threshold = 2



-- reward applies to all people fix

remote.OnServerEvent:Connect(function(plr, mouse, tool)
	if not counter[plr] then
	    counter[plr] = 0
    end
        
    counter[plr] = counter[plr] + 1
        
    if counter[plr] > threshold + 2 then
        warn("Flood detected!")
    else
		if reward[plr] then
			reward[plr] = reward[plr] + 1
		else
			reward[plr] = 1
		end
		

        if plr.Character:FindFirstChild(tool.Name) or game.Players[plr.Name].Backpack:FindFirstChild(tool.Name) then
	
	        local upgrade = tool.Upgrade
	
	        local gun = values.items["Pistols"][tool.Name][upgrade.Value]
	        local gunValue = gun.PrecisionGain
	        local damage = gun.BodyDamage
	        local Headshotdamage = gun.HeadshotDamage
	
	        local playerUserId = "Player_" .. plr.UserId
	        local Data = module.sessionData[playerUserId]
	
			if not module.sessionData[playerUserId] then
			    print("searching for", playerUserId)
			    for index, value in pairs(module.sessionData) do
			        print(index, value)
			    end
			end
	
			if not Data.Guns then
	    		error("incorrct value: " .. tostring(playerUserId))
			end
	
            if Data.Guns.Pistols[tool.Name][upgrade.Value] then
			
			local MuzzleFlash = game:GetService("ReplicatedStorage").Muzzle.Flash:Clone()
			local MuzzleFlash2 = game:GetService("ReplicatedStorage").Muzzle.Light:Clone()
			MuzzleFlash.Parent = tool.Tip
			MuzzleFlash2.Parent = tool.Tip

			local stats = game:GetService("Players")[plr.Name]
			local Precision = stats.leaderstats.Precision
			local MaxPrecision = stats.Stats.MaxPrecision
			
			if reward[plr] >= 2 then
				
				reward[plr] = nil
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
			end
				
				local sound = Instance.new("Sound")
				sound.SoundId = "rbxassetid://3849458490"
				sound.MaxDistance = 400
				sound.EmitterSize = 2
				sound.Volume = 0.5
				sound.Parent = tool.Handle
--				sound:Play()
--				print("PLaying")
				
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
				 
				local ray = Ray.new(tool.Tip.CFrame.Position, (mouse - tool.Tip.CFrame.Position).unit * 300)
				local part, position = workspace:FindPartOnRayWithIgnoreList(ray, ignore, false, true)
					
				for _, Player in pairs(game:GetService("Players"):GetPlayers()) do
					if Player ~= plr then
						remoteAll:FireClient(Player, plr, tool, position)
					end
				end	
			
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
			 
					if not humanoid then
						humanoid = part.Parent.Parent:FindFirstChild("Humanoid")
					end
			 
					local Tag
						
					if part.Name == "Head" and humanoid then
						humanoid:TakeDamage(Headshotdamage*boost*damagePass)
						module.ChangeStat(1, plr, "Headshots", 1, "dailyMissionData", "Amount")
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
						humanoid:TakeDamage(damage*boost*damagePass)
						module.ChangeStat(1, plr, "Bodyshots", 1, "dailyMissionData", "Amount")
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
				wait(.05)
				if MuzzleFlash then
					MuzzleFlash:Destroy()
				end
				
				if MuzzleFlash2 then
					MuzzleFlash2:Destroy()
				end
				
				if sound then
					wait(5)
					sound:Destroy()
				end
					
            end
        end
	end
end)

removeTables.Event:Connect(function(player)
	if reward[player] then
		reward[player] = nil
	end
	
	if counter[player] then
		counter[player] = nil
	end
end)

while true do 
   wait(1)
   for i,v in pairs(counter) do
      if v > 0 then
         counter[i] = math.max(0, v - 2)
      end
   end    
end


