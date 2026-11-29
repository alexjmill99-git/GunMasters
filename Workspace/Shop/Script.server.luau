local debounce = {}

local cylinder = script.Parent

local remote = game:GetService("ReplicatedStorage").ShopActivate

local remote2 = game:GetService("ReplicatedStorage").SoundRemote

local removeTables = game:GetService("ReplicatedStorage"):WaitForChild("ClearTable")

removeTables.Event:Connect(function(player)
	if debounce[player.UserId] then
		debounce[player.UserId] = nil
	end
end)

while true do
	wait(.5)
    for _, Player in pairs(game.Players:GetPlayers()) do
        if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
		local Root = Player.Character.HumanoidRootPart
		local RootPos = Root.Position*Vector3.new(1, 0, 1)
		local CylinderPos = cylinder.Position*Vector3.new(1, 0, 1)
		local Dist = (RootPos - CylinderPos).Magnitude
		
		if Dist <= 10 and not debounce[Player.UserId] then
			debounce[Player.UserId] = true
			remote:FireClient(Player, "On")
			remote2:FireClient(Player,"Shop")
		elseif Dist > 10 and debounce[Player.UserId] then
			remote:FireClient(Player, "Off")
			debounce[Player.UserId] = nil
		end
        end
    end
end