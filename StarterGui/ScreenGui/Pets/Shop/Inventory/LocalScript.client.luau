local Inven = script.Parent
local Player = game:GetService("Players").LocalPlayer

local Gamepass = Player:WaitForChild("Gamepasses"):WaitForChild("PetSlotsPass")
local CurrentSlots = Player:WaitForChild("Stats"):WaitForChild("CurrentPets")


if Gamepass.Value then
	Inven.Text = CurrentSlots.Value.."/250"	
else
	Inven.Text = CurrentSlots.Value.."/50"	
end

CurrentSlots.Changed:Connect(function(newAMT)
	if Gamepass.Value then
		Inven.Text = newAMT.."/250"	
	else
		Inven.Text = newAMT.."/50"	
	end
end)

