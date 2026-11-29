local debounce = {}

local module = require(game:GetService("ServerScriptService").DataSave)

local cylinder = script.Parent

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
			local LastLogin = module.sessionData["Player_"..Player.UserId].Stats.DailyReward
			
			local Seconds = os.time() - LastLogin
	        local Minutes = Seconds/60
	        local Hours = Minutes/60
	
	        if Hours >= 24 or LastLogin == 0 then
				module.ChangeStat(1, Player, "DailyReward", os.time(), "Stats")
				if Player:WaitForChild("Gamepasses"):WaitForChild("VIP").Value then
					Player.Boosts.DamageTime.Value = Player.Boosts.DamageTime.Value + 10
					Player.Stats.Gems.Value = Player.Stats.Gems.Value + 500
				else
					Player.Boosts.DamageTime.Value = Player.Boosts.DamageTime.Value + 5
					Player.Stats.Gems.Value = Player.Stats.Gems.Value + 250
				end
			end
				
			elseif Dist > 10 and debounce[Player.UserId] then
				debounce[Player.UserId] = nil
			end
        end
    end
end