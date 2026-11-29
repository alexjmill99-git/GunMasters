local TweenService = game:GetService("TweenService")
 
local part = script.Parent
part.Position = Vector3.new(script.Parent.Position.X, script.Parent.Position.Y, script.Parent.Position.Z)
 
local tweenInfo = TweenInfo.new(
	6, -- Time
	Enum.EasingStyle.Quad, -- EasingStyle
	Enum.EasingDirection.In, -- EasingDirection
	-1, -- RepeatCount (when less than zero the tween will loop indefinitely)
	true, -- Reverses (tween will reverse once reaching it's goal)
	0 -- DelayTime
)

local tweenInfo2 = TweenInfo.new(
	12, -- Time
	Enum.EasingStyle.Linear, -- EasingStyle
	Enum.EasingDirection.In, -- EasingDirection
	-1, -- RepeatCount (when less than zero the tween will loop indefinitely)
	false, -- Reverses (tween will reverse once reaching it's goal)
	0 -- DelayTime
)
 
local tween = TweenService:Create(part, tweenInfo, {Position = Vector3.new(script.Parent.Position.X, script.Parent.Position.Y + 7, script.Parent.Position.Z)})


local tweenSpin = TweenService:Create(part, tweenInfo2, {Orientation = Vector3.new(script.Parent.Orientation.X, script.Parent.Orientation.Y + 360, script.Parent.Orientation.Z)})

tweenSpin:Play()
tween:Play()