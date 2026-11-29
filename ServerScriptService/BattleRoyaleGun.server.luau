local remote = game:GetService("ReplicatedStorage"):WaitForChild("BattleRoyaleRemote")

local remoteAll = game:GetService("ReplicatedStorage").BeamRemote
local remoteSound = game:GetService("ReplicatedStorage").SoundRemote
local remoteShooting = game:GetService("ReplicatedStorage").ShootingSound

local counter = {}
local threshold = 1


remote.OnServerEvent:Connect(function(plr, mouse, tool)
	if not counter[plr] then
	    counter[plr] = 0
    end
        
    counter[plr] = counter[plr] + 1
        
    if counter[plr] > threshold + 1 then
        warn("Flood detected!")
    else
		
		local MuzzleFlash = game:GetService("ReplicatedStorage").Muzzle.Flash:Clone()
		local MuzzleFlash2 = game:GetService("ReplicatedStorage").Muzzle.Light:Clone()
		MuzzleFlash.Parent = tool:FindFirstChild("Tip")
		MuzzleFlash2.Parent = tool:FindFirstChild("Tip")
		
		local sound = Instance.new("Sound")
		sound.SoundId = "rbxassetid://3849458490"
		sound.MaxDistance = 400
		sound.EmitterSize = 2
		sound.Volume = 0.5
		sound.Parent = tool:FindFirstChild("Handle")
		remoteShooting:FireAllClients(sound)
				
		local ignore = {plr.Character}

		for _, player in pairs(game.Players:GetPlayers()) do
		    if player.Character then
		        for _, hat in pairs(player.Character:GetChildren()) do
		            if hat:IsA("Accoutrement") or hat:IsA("Accessory") then
		                table.insert(ignore, hat)
		            end
		        end
		    end
		end
				
		local ray = Ray.new(tool.Tip.CFrame.Position, (mouse - tool.Tip.CFrame.Position).unit * 300)
		local part, position = workspace:FindPartOnRayWithIgnoreList(ray, ignore, false, true)
					
		for _, Player in pairs(game:GetService("Players"):GetPlayers()) do
			if Player ~= plr then
				remoteAll:FireClient(Player, plr, tool, position, true)
			end
		end	
			
		if part then
			local humanoid = part.Parent:FindFirstChild("Humanoid")
	 
			if not humanoid then
				humanoid = part.Parent.Parent:FindFirstChild("Humanoid")
			end
	 
			local Tag
				
			if humanoid then				
				if not humanoid.Parent:FindFirstChild("Tag") then
					local Tag = Instance.new("StringValue")
					Tag.Name = "Tag"
					Tag.Parent = humanoid.Parent
					Tag.Value = plr.Name
				else
					humanoid.Parent.Tag.Value = plr.Name
				end
				
				humanoid:TakeDamage(math.huge)
				remoteSound:FireClient(plr, "Headshot")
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
			wait(3)
			sound:Destroy()
		end
		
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