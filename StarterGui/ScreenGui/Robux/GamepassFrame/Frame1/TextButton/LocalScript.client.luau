local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local productID = 7462213

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
end)

local function promptPurchase()
    local player = Players.LocalPlayer
	MarketplaceService:PromptGamePassPurchase(player, productID)
end

local db = false

script.Parent.MouseButton1Down:Connect(function()
	if not db then
		db = true
		Click:Play()
		promptPurchase()
		wait(1)
		db = false
	end
end)
