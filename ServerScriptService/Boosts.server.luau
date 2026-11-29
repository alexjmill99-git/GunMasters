local remote = game:GetService("ReplicatedStorage"):WaitForChild("BoostRemote")
local module = require(game:GetService("ServerScriptService"):WaitForChild("DataSave"))
local damageDB = {}
local healthDB = {}
local sellDB = {}
local moneyDB = {}


remote.OnServerEvent:Connect(function(player, var)
	if var == "Damage" then
		if not damageDB[player] then
			damageDB[player] = true
			if player.Boosts.DamageTime.Value > 0 then
				player.Boosts.DamageTime.Value = player.Boosts.DamageTime.Value - 1
			end
		end
	elseif var == "Health" then
		if not healthDB[player] then
			healthDB[player] = true
			if player.Boosts.HealthTime.Value > 0 then
				player.Boosts.HealthTime.Value = player.Boosts.HealthTime.Value - 1
				if player.Boosts.HealthTime.Value == 0 then
					player:LoadCharacter()
				end
			end
		end
	elseif var == "Money" then
		if not moneyDB[player] then
			moneyDB[player] = true
			if player.Boosts.MoneyTime.Value > 0 then
				player.Boosts.MoneyTime.Value = player.Boosts.MoneyTime.Value - 1
			end
		end
	elseif var == "Sell" then
		if not sellDB[player] then
			sellDB[player] = true
			if player.Boosts.SellTime.Value > 0 then
				player.Boosts.SellTime.Value = player.Boosts.SellTime.Value - 1
			end
		end		
	end
	
	
	wait(30)
	damageDB[player] = nil
	moneyDB[player] = nil
	sellDB[player] = nil
	healthDB[player] = nil
end)