local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local Size = script.Parent.Parent.Size

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local heir = {
	SMGs = "Pistols",
	Shotguns = "SMGs",
	Rifles = "Shotguns",
	Snipers = "Rifles"}

local db = true

local WepSelect = script.Parent.Parent.Parent.Parent

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	if db then
		db = false
		local current = script.Parent.Parent.Parent.Gun.Value
				
		WepSelect.Visible = false
		WepSelect.Parent.DevPurchase.Visible = true
		
		WepSelect.Parent.DevPurchase.Background.Title.TextLabel.Text = "Unlock the "..current.." class"
		
		if current == "SMGs" then
			WepSelect.Parent.DevPurchase.Background.Details.Previous.Text = "Pistols"
		elseif current == "Shotguns" then
			WepSelect.Parent.DevPurchase.Background.Details.Previous.Text = "Pistols + SMGs"
		elseif current == "Rifles" then
			WepSelect.Parent.DevPurchase.Background.Details.Previous.Text = "Pistols + SMGs + Shotguns"
		elseif current == "Snipers" then
			WepSelect.Parent.DevPurchase.Background.Details.Previous.Text = "Pistols + SMGs + Shotguns + Rifles"
		end
		
		
		WepSelect.Parent.DevPurchase.Background.Details.Change.Text = "Would you like to unlock all of the guns previous to this class and move onto the "..current.."?"		
		
		wait(.2)
		db = true
	end
end)