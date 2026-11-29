local debounce = {}

local cylinder = script.Parent.Area

local egg = script.Parent.Name

local remote = game:GetService("ReplicatedStorage"):WaitForChild("PetGui")

local removeTables = game:GetService("ReplicatedStorage"):WaitForChild("ClearTable")

removeTables.Event:Connect(function(player)
	if debounce[player.UserId] then
		debounce[player.UserId] = nil
	end
end)

while true do
	wait(.1)
    for _, Player in pairs(game.Players:GetPlayers()) do
        if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
		local Root = Player.Character.HumanoidRootPart
		
		local RootPos = Root.Position*Vector3.new(1, 0, 1)
		local CylinderPos = cylinder.Position*Vector3.new(1, 0, 1)
		local Dist = (RootPos - CylinderPos).Magnitude
		
		if Dist <= 10.5 and not debounce[Player.UserId] then
			debounce[Player.UserId] = true
			remote:FireClient(Player, egg)
		elseif Dist > 10.5 and debounce[Player.UserId] then
			debounce[Player.UserId] = false
			remote:FireClient(Player, egg)
		end
        end
    end
end