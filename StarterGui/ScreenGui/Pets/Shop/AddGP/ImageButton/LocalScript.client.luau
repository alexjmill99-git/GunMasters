local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local productID = 7750411

local Size = script.Parent.Parent.Size

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.008,0,.015,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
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