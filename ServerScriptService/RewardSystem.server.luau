local rs = game:GetService("ReplicatedStorage")
local remote = rs:WaitForChild("CodeEvent")
local module = require(game:GetService("ServerScriptService").DataSave)

remote.OnServerEvent:Connect(function(plr, value)
	local playerUserId = "Player_" .. plr.UserId
	local Data = module.sessionData[playerUserId]
	local Code = Data["Misc"]["Code3"]
	
	if value == "Gems" and Code == false then
		Code = true
		module.ChangeStat(1, plr, "Code3", true, "Misc")
		plr:WaitForChild("Stats"):WaitForChild("Gems").Value = plr:WaitForChild("Stats"):WaitForChild("Gems").Value + 10000
	end
end)