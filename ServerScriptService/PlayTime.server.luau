local remote = game:GetService("ReplicatedStorage"):WaitForChild("PlayTime")
local module = require(game:GetService("ServerScriptService"):WaitForChild("DataSave"))

local check = {}

remote.OnServerEvent:Connect(function(Player)
	local dateTable = os.date("!*t", os.time())
	
	Player:WaitForChild("Stats"):WaitForChild("Playtime").Value = Player:WaitForChild("Stats"):WaitForChild("Playtime").Value + 1
	
	if dateTable.wday == 1 then	
		if not check[Player.UserId] then
			check[Player.UserId] = tick()
			module.ChangeStat(1, Player, "PlayTime", 1, "dailyMissionData", "Amount")
		elseif ((tick() - check[Player.UserId]) >= 60) then
			module.ChangeStat(1, Player, "PlayTime", 1, "dailyMissionData", "Amount")
			check[Player.UserId] = nil
		end
	end
end)