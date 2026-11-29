local module = require(game:GetService("ServerScriptService").DataSave)

local remote = game:GetService("ReplicatedStorage").SMGRemote
local remoteAll = game:GetService("ReplicatedStorage").BeamRemote
local remotePrec = game:GetService("ReplicatedStorage").PrecisionRemote
local remoteSell = game:GetService("ReplicatedStorage").SellRemote
local remoteSound = game:GetService("ReplicatedStorage").SoundRemote
local gunValue = 1
local reward = 0


remote.OnServerEvent:Connect(function(plr, mouse, tool, toolName, firstShot, start, finish)
	
		-- Remove gunValue for Table

		reward = reward + 1
		
		local stats = game:GetService("Players")[plr.Name]
		local Precision = stats.leaderstats.Precision
		local MaxPrecision = stats.Stats.MaxPrecision
		
		if reward == 8 then
			reward = 0
			if Precision.Value < MaxPrecision.Value then
				Precision.Value = Precision.Value + gunValue
				remotePrec:FireClient(plr, gunValue)
				if Precision.Value == MaxPrecision.Value then
					remoteSell:FireClient(plr)
				end
			else
				remoteSell:FireClient(plr)
			end
		end
		
		-- Gun Shooting stuff

		local sound = Instance.new("Sound")
		sound.Parent = workspace[plr.Name]:FindFirstChild(toolName)
		sound.SoundId = "rbxassetid://1153275576"
		sound.Volume = .2
		sound.MaxDistance = 50
		sound.EmitterSize = 2
		sound:Play()
		



local function damage(part)
		if part then
			local humanoid = part.Parent:FindFirstChild("Humanoid")
 
			if not humanoid then
				humanoid = part.Parent.Parent:FindFirstChild("Humanoid")
			end
 
			local Tag
			
			if part.Name == "HeadHit" then
				humanoid:TakeDamage(100)
				remoteSound:FireClient(plr, "Headshot")
				if not humanoid.Parent:FindFirstChild("Tag") then
					local Tag = Instance.new("StringValue")
					Tag.Name = "Tag"
					Tag.Parent = humanoid.Parent
					Tag.Value = plr.Name
				else
					humanoid.Parent.Tag.Value = plr.Name
				end

			elseif part.Name == "BodyHit" then
				humanoid:TakeDamage(10)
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
		if sound then
			wait(1)
			sound:Destroy()
		end
end




if firstShot then
	local ray = Ray.new(start, (mouse - start).unit * 300)
	local part, position = workspace:FindPartOnRay(ray, plr.Character, false, true)
	for _, Player in pairs(game:GetService("Players"):GetPlayers()) do
		if Player ~= plr then
			remoteAll:FireClient(Player, plr, mouse, tool, position)
		end
	end	
	damage(part)
else
	local ray = Ray.new(start, (finish - start).unit * 300)
	local part, position = workspace:FindPartOnRay(ray, plr.Character, false, true)
	for _, Player in pairs(game:GetService("Players"):GetPlayers()) do
		if Player ~= plr then
			remoteAll:FireClient(Player, plr, mouse, tool, position)
		end
	end	
	damage(part)
end




end)


