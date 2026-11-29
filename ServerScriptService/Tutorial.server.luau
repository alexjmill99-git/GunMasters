local module = require(game:GetService("ServerScriptService"):WaitForChild("DataSave"))
local remote = game:GetService("ReplicatedStorage"):WaitForChild("Tutorial")

local db = {}

remote.OnServerEvent:Connect(function(Player, tut)
	if not db[Player] then
		db[Player] = true
		if tut == "Guns" then
			module.ChangeStat(1, Player, "Tutorial2", true, "Misc")
		elseif tut == "Pistols" then
			module.ChangeStat(1, Player, "Tutorial3", true, "Misc")
		else
			module.ChangeStat(1, Player, "Tutorial", true, "Misc")	
		end
		wait(2)
		db[Player] = nil
	end
end)