local TweenService = game:GetService("TweenService")
 
local part = script.Parent.Move
part.Position = Vector3.new(part.Position.X, part.Position.Y, part.Position.Z)
 
local tweenInfo = TweenInfo.new(
	3, -- Time
	Enum.EasingStyle.Quad, -- EasingStyle
	Enum.EasingDirection.In, -- EasingDirection
	-1, -- RepeatCount (when less than zero the tween will loop indefinitely)
	true, -- Reverses (tween will reverse once reaching it's goal)
	0 -- DelayTime
)

local tweenInfo2 = TweenInfo.new(
	3, -- Time
	Enum.EasingStyle.Linear, -- EasingStyle
	Enum.EasingDirection.In, -- EasingDirection
	-1, -- RepeatCount (when less than zero the tween will loop indefinitely)
	false, -- Reverses (tween will reverse once reaching it's goal)
	0 -- DelayTime
)
 
local tween = TweenService:Create(part, tweenInfo, {Position = Vector3.new(part.Position.X, part.Position.Y + 2, part.Position.Z)})


local tweenSpin = TweenService:Create(part, tweenInfo2, {Orientation = Vector3.new(part.Orientation.X, part.Orientation.Y + 360, part.Orientation.Z)})

tweenSpin:Play()
tween:Play()