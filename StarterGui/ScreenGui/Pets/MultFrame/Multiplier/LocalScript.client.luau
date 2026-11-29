local Multiplier = script.Parent
local player = game:GetService("Players").LocalPlayer


wait(3)

Multiplier.Text = player:WaitForChild("Stats"):WaitForChild("PetMultiplier").Value.."x"

player:WaitForChild("Stats"):WaitForChild("PetMultiplier").Changed:Connect(function(numb)
	Multiplier.Text = numb.."x"
end)