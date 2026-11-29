local player = game.Players.LocalPlayer

local Money = player:WaitForChild("leaderstats").Precision

function addComas(str)
	return #str % 3 == 0 and str:reverse():gsub("(%d%d%d)", "%1,"):reverse():sub(2) or str:reverse():gsub("(%d%d%d)", "%1,"):reverse()
end

local str = tostring(Money.Value)
script.Parent.Text = addComas(str)

Money.Changed:Connect(function(number)
	local str = tostring(number)
	script.Parent.Text = addComas(str)
end)
