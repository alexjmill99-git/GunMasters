local TweenService = game:GetService("TweenService")

local tweenInfo = TweenInfo.new(
	3, -- Time
	Enum.EasingStyle.Quad, -- EasingStyle
	Enum.EasingDirection.In, -- EasingDirection
	-1, -- RepeatCount (when less than zero the tween will loop indefinitely)
	true, -- Reverses (tween will reverse once reaching it's goal)
	0 -- DelayTime
)

for i,v in pairs(script.Parent:GetChildren()) do
	if v.Name == "Letters" then
		local tween = TweenService:Create(v, tweenInfo, {Position = Vector3.new(v.Position.X, v.Position.Y + 3, v.Position.Z)})
		tween:Play()
	end
end