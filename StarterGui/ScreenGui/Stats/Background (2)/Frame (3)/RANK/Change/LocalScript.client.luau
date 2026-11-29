local player = game.Players.LocalPlayer

local Money = player:WaitForChild("leaderstats").Rank

script.Parent.Text = Money.Value

Money.Changed:Connect(function(number)
	script.Parent.Text = number
end)
