local player = game.Players.LocalPlayer

local Time = player:WaitForChild("Stats"):WaitForChild("Playtime")

local hour = math.floor(Time.Value / 60)
local minrem = Time.Value % 60

script.Parent.Text = hour.." Hr(s) "..minrem.." Min"

Time.Changed:Connect(function(Time)
	local hour = math.floor(Time / 60)
	local minrem = Time % 60
	script.Parent.Text = hour.." Hr(s) "..minrem.." Min"
end)
