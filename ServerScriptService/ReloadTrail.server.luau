local reloadRemote = game:GetService("ReplicatedStorage"):WaitForChild("TrailRemote")
local module = require(game:GetService("ServerScriptService"):WaitForChild("DataSave"))
local debounce = {}
		
reloadRemote.OnServerEvent:Connect(function(player, tool, gun)
	if not debounce[player] then
		
		debounce[player] = true
		
		if player.Character:FindFirstChild(tool.Name) then
			if gun == "MAC-10" then
				tool.Mag.Trail.Enabled = (not tool.Mag.Trail.Enabled)
			elseif gun == "Scorpion" then
				tool.Base.Mag.Trail.Enabled = (not tool.Base.Mag.Trail.Enabled)
			elseif gun == "Remington" then
				tool.Barrel.Trail.Enabled = (not tool.Barrel.Trail.Enabled)
			elseif gun == "Tec-9" then
				tool.mag.Trail.Enabled = (not tool.mag.Trail.Enabled)
			elseif gun == "SRR" then
				tool.Pin.Trail.Enabled = (not tool.Pin.Trail.Enabled)
			else
				tool.Tip.Trail.Enabled = (not tool.Tip.Trail.Enabled)
			end
		elseif player.Backpack:FindFirstChild(tool.Name) then
			if gun == "MAC-10" then
				player.Backpack[tool.Name].Mag.Trail.Enabled = (not tool.Mag.Trail.Enabled)
			elseif gun == "Scorpion" then
				player.Backpack[tool.Name].Base.Mag.Trail.Enabled = (not player.Backpack[tool.Name].Base.Mag.Trail.Enabled)
			elseif gun == "Remington" then
				player.Backpack[tool.Name].Barrel.Trail.Enabled = (not player.Backpack[tool.Name].Barrel.Trail.Enabled)
			elseif gun == "Tec-9" then
				player.Backpack[tool.Name].mag.Trail.Enabled = (not player.Backpack[tool.Name].mag.Trail.Enabled)
			elseif gun == "SRR" then
				player.Backpack[tool.Name].Pin.Trail.Enabled = (not player.Backpack[tool.Name].Pin.Trail.Enabled)
			else
				player.Backpack[tool.Name].Tip.Trail.Enabled = (not player.Backpack[tool.Name].Tip.Trail.Enabled)
			end
		end
		
		module.ChangeStat(1, player, "Reloads", 1, "dailyMissionData", "Amount")
		
		wait(.25)
		debounce[player] = nil	
	end
end)