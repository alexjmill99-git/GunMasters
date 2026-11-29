local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local Size = script.Parent.Parent.Size

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local MarketplaceService = game:GetService("MarketplaceService")

local DevPurchase = script.Parent.Parent.Parent.Parent.Parent
local GunFrame = DevPurchase.Parent
local WepSelect = GunFrame.WepSelect

local db = true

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
			DevPurchase.Visible = false
			WepSelect.Visible = true
			wait(.2)
		db = true
	end
end)