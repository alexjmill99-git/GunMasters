local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local Frame = script.Parent.Parent
local TweenService = game:GetService("TweenService")
local Starter = Frame.Parent.StarterDeal

local goal = {
	Rotation = 20}

local tweenInfo = TweenInfo.new(.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, true)

local tween = TweenService:Create(Frame, tweenInfo, goal)

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	tween:Play()
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	Starter:TweenPosition(UDim2.new(Starter.Position.X.Scale,0,.25,0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, .5, true)
end)