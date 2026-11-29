local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local productID = 7462241

local TweenService = game:GetService("TweenService")
local Frame = script.Parent

local goal = {Size = UDim2.new(Frame.Size.X.Scale, Frame.Size.X.Offset, Frame.Size.Y.Scale + .1, Frame.Size.Y.Offset)}

local tweenInfo = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, true, 0)

local tween = TweenService:Create(Frame, tweenInfo, goal)

tween:Play()

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
end)

local function promptPurchase()
    local player = Players.LocalPlayer
	MarketplaceService:PromptGamePassPurchase(player, productID)
end

local db = false

script.Parent.MouseButton1Down:Connect(function()
	print("Click 1")
	if not db then
		print("Click 2")
		db = true
		Click:Play()
		promptPurchase()
		print("Click 3")
		wait(1)
		db = false
	end
end)