local debounce = {}

local Event = 1

local module = require(game:GetService("ServerScriptService").DataSave)

local cylinder = script.Parent

local remote = game:GetService("ReplicatedStorage").AnimationRemote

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
			
			if Player then
				debounce[Player.UserId] = true
				local boost = 1
				local moneyPass = 1
				
				if Player:WaitForChild("Boosts").MoneyTime.Value > 0 then
					boost = 10
				end
				
				if Player:WaitForChild("Gamepasses").MoneyPass.Value then
					moneyPass = 2
				end
				
				local money = Player:WaitForChild("leaderstats").Precision.Value * boost * moneyPass * Event
				
				if money > 0 then
					Player:WaitForChild("Stats").Money.Value = Player:WaitForChild("Stats").Money.Value + money
					module.ChangeStat(1, Player, "MoneyEarned", money, "dailyMissionData", "Amount")
					Player:WaitForChild("leaderstats").Precision.Value = 0
				  	remote:FireClient(Player,money)
				end
			end
		elseif Dist > 10 and debounce[Player.UserId] then
			debounce[Player.UserId] = nil
		end
        end
    end
end