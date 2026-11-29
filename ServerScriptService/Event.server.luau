local module = require(game:GetService("ServerScriptService").DataSave)
local Add = game:GetService("ReplicatedStorage"):WaitForChild("EventRemote")
local remote = game:GetService("ReplicatedStorage"):WaitForChild("OpenAllRemote")
local remote2 = game:GetService("ReplicatedStorage"):WaitForChild("BREnable")

local spawns = game:GetService("Workspace"):WaitForChild("Spawns")

local LobbySpawn = workspace.LobbySpawn
local CollectionService = game:GetService("CollectionService")

local close = game:GetService("ReplicatedStorage"):WaitForChild("CloseAll")
local Status = game:GetService("ReplicatedStorage"):WaitForChild("Status")

local playing = {}

local function checkPlayer(player)
	local playerIn = false
	
	for i, tblPlayer in pairs(playing) do
		if tblPlayer == player then
			playerIn = true
			break
		end
	end
	
	return playerIn
end


Add.OnServerEvent:Connect(function(player)
	local Humanoid = player.Character:FindFirstChild("Humanoid")
    local playerFound = false
    
    for i,v in pairs(playing) do
        if v == player then
            playerFound = true
            break
        end
    end

    if not playerFound then
		table.insert(playing,1,player)
    else
        warn("Player Already in!")
    end
	
	CollectionService:AddTag(player.Character, "BR")

	for _, parts in pairs(player.Character:GetChildren()) do
		if parts:IsA("Tool") then
			parts.Parent = player.Backpack
		end
	end
	
	for i,items in pairs(player.Backpack:GetChildren()) do
		items:Destroy()
	end


	if Humanoid and Humanoid.Health > 0 then
		player.Character.HumanoidRootPart.CFrame = LobbySpawn.CFrame + Vector3.new(math.random(-5,5),4,math.random(-5,5))
	else
		wait(3)
		player.Character.HumanoidRootPart.CFrame = LobbySpawn.CFrame + Vector3.new(math.random(-5,5),4,math.random(-5,5))
	end
	
	remote2:FireClient(player, true)
end)

while true do
	wait(300)
	playing = {}
	remote:FireAllClients()
	for w=30,1,-1 do
		Status.Value = "Battle Royale starting in "..w.." seconds!"
		wait(1)
		for x, player in pairs(playing) do
			if player then
				local char = player.Character
				
				if not char then
					table.remove(playing, x)
				else
					if not CollectionService:HasTag(char, "BR") then
						table.remove(playing, x)
					end
				end
			else
				table.remove(playing, x)				
			end
		end
	end
	
if (#playing > 1) then
	Status.Value = "Teleporting all players to the arena!"
	-- Extras
	for i, player in pairs (playing) do
		local Humanoid = player.Character:FindFirstChild("Humanoid")
		
		if Humanoid and Humanoid.Health > 0 then
			player.Character.HumanoidRootPart.CFrame = spawns["S"..i].CFrame + Vector3.new(0,2,0)
			local Gun = game:GetService("ServerStorage"):WaitForChild("BattleRoyale"):WaitForChild("Golden Magnum"):Clone()
			Gun.Parent = player.Backpack
		else
			table.remove(playing,i)
		end
	end
	
	wait(3)
	
	for i = 180, 0, -1 do
		for x, player in pairs(playing) do
			if player then
				local char = player.Character
				
				if not char then
					table.remove(playing, x)
				else
					if not CollectionService:HasTag(char, "BR") then
						table.remove(playing, x)
					end
				end

			else
				table.remove(playing, x)				
			end
		end

		if #playing == 1 then
			if playing[1] then
				module.ChangeStat(1, playing[1], "BRWins", 1, "dailyMissionData", "Amount")
				Status.Value = playing[1].Name.." has won this round!"
				
				local multiplier = playing[1].Stats.PetMultiplier.Value
				
				if playing[1].Gamepasses.VIP.Value then
					playing[1].Stats.Gems.Value = playing[1].Stats.Gems.Value + (math.ceil(25000*multiplier))
				else
					playing[1].Stats.Gems.Value = playing[1].Stats.Gems.Value + (math.ceil(5000*multiplier))
				end
				
				playing[1]:LoadCharacter()
				remote2:FireClient(playing[1])
			else
				Status.Value = "No one has won the sudden death!"
			end
			break
			
		elseif #playing == 0 then
			Status.Value = "No one has won!"
			break
		elseif i >= 60 and #playing >= 2 then
			Status.Value = "There are "..i.." seconds left, and "..#playing.." players remaining"
		elseif i < 60 and #playing >= 2 and not (i == 1) then
			Status.Value = "WARNING! "..i.." seconds remaining! Sudden death starting soon! "..#playing.." players remain"
		elseif i == 1 and #playing >= 2 then
			Status.Value = "SUDDEN DEATH STARTING!"
			wait(.5)
			-- teleport now
			
			for t = 60,0,-1 do
				for z, player in pairs(playing) do
					if player then
						local char = player.Character
						if not char then
							table.remove(playing, z)
						else
							if not CollectionService:HasTag(char, "BR") then
								table.remove(playing, z)
							end
						end
						
					else
						table.remove(playing, z)				
					end
				end
				
				Status.Value = "SUDDEN DEATH! "..t.." seconds remain and "..#playing.." players remain!"

				if #playing == 1 then
					if playing[1] then
						Status.Value = playing[1].Name.." has won the sudden death!"
						
						local multiplier = playing[1].Stats.PetMultiplier.Value
						
						if playing[1].Gamepasses.VIP.Value then
							playing[1].Stats.Gems.Value = playing[1].Stats.Gems.Value + (math.ceil(25000*multiplier))
						else
							playing[1].Stats.Gems.Value = playing[1].Stats.Gems.Value + (math.ceil(5000*multiplier))
						end
						
						module.ChangeStat(1, playing[1], "BRWins", 1, "dailyMissionData", "Amount")
						playing[1]:LoadCharacter()
						remote2:FireClient(playing[1])
						wait(2)
					else
						Status.Value = "No one has won the sudden death!"
						wait(2)
					end
					break
				elseif t == 0 and #playing > 1 then
					Status.Value = "No one has won!"
					for i,v in pairs(playing) do
						local Humanoid = v.Character:FindFirstChild("Humanoid")
						if Humanoid and Humanoid.Health > 0 then
							v:LoadCharacter()
							remote2:FireClient(v)
						end
					end
					-- No rewards
					break
				end
				wait(1)
			end
			
			break
		end
		wait(1)
	end	
else
	for i, player in pairs (playing) do
		local Humanoid = player.Character:FindFirstChild("Humanoid")
		if Humanoid and Humanoid.Health > 0 then
			player:LoadCharacter()
			remote2:FireClient(player)
		end
	end
end

wait(2)
Status.Value = "This round has ended, next round will be in 5 minutes!"
wait(3)
close:FireAllClients()
end