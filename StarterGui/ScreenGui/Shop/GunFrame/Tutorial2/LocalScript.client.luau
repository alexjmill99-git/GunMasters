local TweenService = game:GetService("TweenService")
local Frame = script.Parent

local goal = {Position = UDim2.new(Frame.Position.X.Scale + .03, Frame.Position.X.Offset, Frame.Position.Y.Scale,Frame.Position.Y.Offset)}

local tweenInfo = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, true, 0)

local tween = TweenService:Create(Frame, tweenInfo, goal)

tween:Play()