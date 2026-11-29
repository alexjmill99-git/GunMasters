local BoostFrame = script.Parent

local player = game:GetService("Players").LocalPlayer

local Boosts = player:WaitForChild("Boosts")

local DamageTime = Boosts.DamageTime
local HealthTime = Boosts.HealthTime
local SellTime = Boosts.SellTime
local MoneyTime = Boosts.MoneyTime

local eqv = {
	DamageTime = {
		"DamageBoost",
		"Damage"},
	SellTime = {
		"SellBoost",
		"Sell"},
	MoneyTime = {
		"MoneyBoost",
		"Money"},
	HealthTime = {
		"HealthBoost",
		"Health"}}

local ScreenGui = script.Parent.Parent.Parent

local DamageDef = "You deal x10 the amount of damage!"
local HealthDef = "Gives you x10 the health!"
local SellDef = "Sells your precision automatically!"
local MoneyDef = "You gain x10 the amount of money!"

local bindable = game:GetService("ReplicatedStorage"):WaitForChild("TimersUpdate")

bindable.Event:Connect(function()
	for _, boostVal in pairs(player.Boosts:GetChildren()) do
		if boostVal.Value > 0 then
			local Time = boostVal.Value
			local eqvualVal = eqv[boostVal.Name][1]
			local frameName = eqv[boostVal.Name][2]
			
			local hour = math.floor(Time / 60)
			local minrem = Time % 60
			
			BoostFrame[frameName].Remain.Text = "Remaining: "..hour.." Hr(s) "..minrem.." Min"
			
			ScreenGui.Boosts[eqvualVal].Visible = true
			ScreenGui.Boosts[eqvualVal].TextLabel.Text = hour.." Hr(s) "..minrem.." Min"
		end
	end
end)

DamageTime.Changed:Connect(function(Time)
	if Time == 0 then
		BoostFrame.Damage.Remain.Text = DamageDef
		ScreenGui.Boosts.DamageBoost.Visible = false
	else
		local hour = math.floor(Time / 60)
		local minrem = Time % 60
		BoostFrame.Damage.Remain.Text = "Remaining: "..hour.." Hr(s) "..minrem.." Min"
		
		if not ScreenGui.Boosts.DamageBoost.Visible then
			ScreenGui.Boosts.DamageBoost.Visible = true
		end
		
		ScreenGui.Boosts.DamageBoost.TextLabel.Text = hour.." Hr(s) "..minrem.." Min"
	end
end)

HealthTime.Changed:Connect(function(Time)
	if Time == 0 then
		BoostFrame.Health.Remain.Text = HealthDef
		ScreenGui.Boosts.HealthBoost.Visible = false
	else
		local hour = math.floor(Time / 60)
		local minrem = Time % 60
		BoostFrame.Health.Remain.Text = "Remaining: "..hour.." Hr(s) "..minrem.." Min"
		
		if not ScreenGui.Boosts.HealthBoost.Visible then
			ScreenGui.Boosts.HealthBoost.Visible = true
		end
		
		ScreenGui.Boosts.HealthBoost.TextLabel.Text = hour.." Hr(s) "..minrem.." Min"
	end
end)

SellTime.Changed:Connect(function(Time)
	if Time == 0 then
		BoostFrame.Sell.Remain.Text = SellDef
		ScreenGui.Boosts.SellBoost.Visible = false
	else
		local hour = math.floor(Time / 60)
		local minrem = Time % 60
		BoostFrame.Sell.Remain.Text = "Remaining: "..hour.." Hr(s) "..minrem.." Min"
		
		if not ScreenGui.Boosts.SellBoost.Visible then
			ScreenGui.Boosts.SellBoost.Visible = true
		end
		
		ScreenGui.Boosts.SellBoost.TextLabel.Text = hour.." Hr(s) "..minrem.." Min"
	end
end)

MoneyTime.Changed:Connect(function(Time)
	if Time == 0 then
		BoostFrame.Money.Remain.Text = MoneyDef
		ScreenGui.Boosts.MoneyBoost.Visible = false
	else
		local hour = math.floor(Time / 60)
		local minrem = Time % 60
		BoostFrame.Money.Remain.Text = "Remaining: "..hour.." Hr(s) "..minrem.." Min"
		
		if not ScreenGui.Boosts.MoneyBoost.Visible then
			ScreenGui.Boosts.MoneyBoost.Visible = true
		end
		
		ScreenGui.Boosts.MoneyBoost.TextLabel.Text = hour.." Hr(s) "..minrem.." Min"
	end
end)