local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")

local Size = script.Parent.Parent.Size
local MarketplaceService = game:GetService("MarketplaceService")

local player = game.Players.LocalPlayer
local db = true

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	if db then
		db = false
		Click:Play()
		
		MarketplaceService:PromptProductPurchase(player, 965229916)
		
		wait(1)
		db = true
	end
end)