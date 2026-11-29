local debounce = {}
local PVP = {}

local cylinder = script.Parent
local cylinder2 = script.Parent.Parent.Safezone2

local remote = game:GetService("ReplicatedStorage"):WaitForChild("Safezone")
local CollectionService = game:GetService("CollectionService")

local removeTables = game:GetService("ReplicatedStorage"):WaitForChild("ClearTable")

removeTables.Event:Connect(function(player)
	if debounce[player.UserId] then
		debounce[player.UserId] = nil
	end
	
	if PVP[player.UserId] then
		PVP[player.UserId] = nil
	end
end)

function leaving(Player)
	for i = 3,1,-1 do
		if Player.Character and Player.Character.Humanoid.Health > 0 and Player.Character.Head:FindFirstChild("Titles") then
			Player.Character.Head:WaitForChild("Titles"):WaitForChild("Frame"):WaitForChild("Safezone").TextColor3 = Color3.fromRGB(147, 14, 223)
			Player.Character.Head:WaitForChild("Titles"):WaitForChild("Frame"):WaitForChild("Safezone").Text = "IMMUNE ("..i..")"
		end
		wait(1)
	end
	
	if Player then
		Player.Safezone:Destroy()
		debounce[Player.UserId] = nil
	end
	
	if Player.Character and Player.Character.Humanoid.Health > 0 and Player.Character.Head:FindFirstChild("Titles") then
		Player.Character.Head:WaitForChild("Titles"):WaitForChild("Frame"):WaitForChild("Safezone").TextColor3 = Color3.fromRGB(191, 10, 13)
		Player.Character.Head:WaitForChild("Titles"):WaitForChild("Frame"):WaitForChild("Safezone").Text = "PVP ON"
	end
end

while true do
	wait(.25)
    for _, Player in pairs(game.Players:GetPlayers()) do
        if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
			local Root = Player.Character.HumanoidRootPart
			local RootPos = Root.Position*Vector3.new(1, 0, 1)
			
			local CylinderPos = cylinder.Position*Vector3.new(1, 0, 1)
			local Dist = (RootPos - CylinderPos).Magnitude
			
			local CylinderPos2 = cylinder2.Position*Vector3.new(1,0,1)
			local Dist2 = (RootPos - CylinderPos2).Magnitude
			
			if Dist <= 77 and Player:FindFirstChild("Safezone") == nil then
				local Safezone = Instance.new("BoolValue")
				Safezone.Name = "Safezone"
				Safezone.Parent = Player
				
				if Player.Character and Player.Character.Humanoid.Health > 0 and Player.Character.Head:FindFirstChild("Titles") then
					Player.Character.Head:WaitForChild("Titles"):WaitForChild("Frame"):WaitForChild("Safezone").TextColor3 = Color3.fromRGB(36, 223, 68)
					Player.Character.Head:WaitForChild("Titles"):WaitForChild("Frame"):WaitForChild("Safezone").Text = "IMMUNE"
				end
				
				remote:FireClient(Player, true)
			elseif Dist2 <= 39 and Player:FindFirstChild("Safezone") == nil then
				local Safezone = Instance.new("BoolValue")
				Safezone.Name = "Safezone"
				Safezone.Parent = Player
				
				if Player.Character and Player.Character.Humanoid.Health > 0 and Player.Character.Head:FindFirstChild("Titles") then
					Player.Character.Head:WaitForChild("Titles"):WaitForChild("Frame"):WaitForChild("Safezone").TextColor3 = Color3.fromRGB(36, 223, 68)
					Player.Character.Head:WaitForChild("Titles"):WaitForChild("Frame"):WaitForChild("Safezone").Text = "IMMUNE"
				end
				
				remote:FireClient(Player, true)
			elseif Dist > 77 and Dist2 > 39 and Player:FindFirstChild("Safezone") and not CollectionService:HasTag(Player, "PVP") then
				if Player:FindFirstChild("Safezone") and not debounce[Player.UserId] then	
					if PVP[Player.UserId] then
						PVP[Player.UserId] = nil
					end
						
					debounce[Player.UserId] = true
					spawn(function()
						leaving(Player)
					end)
				end
				remote:FireClient(Player, false)
			elseif Dist > 77 and Dist2 > 39 and CollectionService:HasTag(Player, "PVP") and not Player:FindFirstChild("Safezone") then
	--			PVP[Player.UserId] = true
				
	--			if not Player:FindFirstChild("Safezone") then
	--				
	--			end
				
				local Safezone = Instance.new("BoolValue")
				Safezone.Name = "Safezone"
				Safezone.Parent = Player
				
				if Player.Character and Player.Character.Humanoid.Health > 0 and Player.Character.Head:FindFirstChild("Titles") then
					Player.Character.Head:WaitForChild("Titles"):WaitForChild("Frame"):WaitForChild("Safezone").TextColor3 = Color3.fromRGB(36, 223, 68)
					Player.Character.Head:WaitForChild("Titles"):WaitForChild("Frame"):WaitForChild("Safezone").Text = "IMMUNE"
				end
				
				remote:FireClient(Player, true)
			end
        end
    end
end