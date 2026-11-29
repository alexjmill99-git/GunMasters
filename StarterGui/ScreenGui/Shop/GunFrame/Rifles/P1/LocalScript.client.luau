local part = script.Parent.Gun.Rotate

local TweenService = game:GetService("TweenService")

local viewportCamera

if not script.Parent:FindFirstChild("Camera") then
	local viewportCamera = Instance.new("Camera")
	script.Parent.CurrentCamera = viewportCamera
	viewportCamera.Parent = script.Parent
end
 																				
script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,1.6), part.Position + Vector3.new(0,0,0))
