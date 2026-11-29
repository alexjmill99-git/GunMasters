local tweenService = game:GetService("TweenService")
local image = script.Parent


local tweenInfo = TweenInfo.new(
	10,
	Enum.EasingStyle.Linear,
	Enum.EasingDirection.Out,
	-1,
	false,
	0)

local goal = {Rotation = 360}

local tween = tweenService:Create(image, tweenInfo, goal)

tween:Play()