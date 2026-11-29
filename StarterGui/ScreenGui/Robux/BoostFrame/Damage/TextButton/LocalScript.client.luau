local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local productID = 945810610

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
end)

local function promptPurchase()
    local player = Players.LocalPlayer
    MarketplaceService:PromptProductPurchase(player, productID)
end

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	promptPurchase()
end)
