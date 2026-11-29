local GUIPet = script.Parent:WaitForChild("Pet")
local PetPos = GUIPet.Head.Position

local viewportCamera

if not script.Parent:FindFirstChild("Camera") then
	local viewportCamera = Instance.new("Camera")
	script.Parent.CurrentCamera = viewportCamera
	viewportCamera.Parent = script.Parent
end

script.Parent:WaitForChild("Camera").CFrame = CFrame.new(Vector3.new(PetPos.X, PetPos.Y, PetPos.Z - GUIPet.Head.Size.X - 1.25), PetPos)

