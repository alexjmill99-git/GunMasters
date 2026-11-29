local module = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))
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
		local owned = module.playerData["Misc"]["SmallPack"]
		Click:Play()
		if not owned then
			MarketplaceService:PromptProductPurchase(player, 946062465)
		else
			script.Parent.Text = "ONE TIME PURCHASE ONLY!"
			wait(1)
			script.Parent.Text = "PURCHASE"
		end
		wait(1)
		db = true
	end
end)