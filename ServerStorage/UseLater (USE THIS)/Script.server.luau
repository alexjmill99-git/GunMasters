local debounce = {}

local cylinder = script.Parent

local remote = game:GetService("ReplicatedStorage").AnimationRemote

local remote = game:GetService("ReplicatedStorage"):WaitForChild("Safezone")

while true do
	wait(.5)
    for _, Player in pairs(game.Players:GetPlayers()) do
        if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
		local Root = Player.Character.HumanoidRootPart
		local RootPos = Root.Position*Vector3.new(1, 0, 1)
		local CylinderPos = cylinder.Position*Vector3.new(1, 0, 1)
		local Dist = (RootPos - CylinderPos).Magnitude
		
		if Dist <= 77 and Player:FindFirstChild("Safezone") == nil then
--			debounce[Player.UserId] = true
			
			local Safezone = Instance.new("BoolValue")
			Safezone.Name = "Safezone"
			Safezone.Parent = Player
			remote:FireClient(Player, true)
		elseif Dist > 77 and Player:FindFirstChild("Safezone") then
			if Player:FindFirstChild("Safezone") then
				Player.Safezone:Destroy()
			end
			
--			debounce[Player.UserId] = nil
			remote:FireClient(Player, false)
		end
        end
    end
end