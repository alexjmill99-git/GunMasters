local part = script.Parent.Gun.Rotate

local camOffset = script.Parent.Parent.camOffset

local TweenService = game:GetService("TweenService")

local viewportCamera

if not script.Parent:FindFirstChild("Camera") then
	local viewportCamera = Instance.new("Camera")
	script.Parent.CurrentCamera = viewportCamera
	viewportCamera.Parent = script.Parent
end
 																				
script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + camOffset.Value, part.Position)


local model = script.Parent.Gun
local startCFrame = part.CFrame

while true do
    wait(.1)
	startCFrame = startCFrame * CFrame.Angles(0, math.rad(5), 0)
	model:SetPrimaryPartCFrame(startCFrame)
end
