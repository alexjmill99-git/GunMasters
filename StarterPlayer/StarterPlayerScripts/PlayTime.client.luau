local remote = game:GetService("ReplicatedStorage"):WaitForChild("PlayTime")
local remote2 = game:GetService("ReplicatedStorage"):WaitForChild("BoostRemote")
local player = game:GetService("Players").LocalPlayer

local module = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))

while wait(60) do
	remote:FireServer()
	
	if player.Boosts.DamageTime.Value > 0 then
		remote2:FireServer("Damage")
	end
	
	if player.Boosts.HealthTime.Value > 0 then
		remote2:FireServer("Health")
	end
	
	if player.Boosts.SellTime.Value > 0 then
		remote2:FireServer("Sell")
	end
	
	if player.Boosts.MoneyTime.Value > 0 then
		remote2:FireServer("Money")
	end
end