local GUIPet = script.Parent:WaitForChild("Pet")
local PetPos = GUIPet.Head.Position

local viewportCamera

if not script.Parent:FindFirstChild("Camera") then
	local viewportCamera = Instance.new("Camera")
	script.Parent.CurrentCamera = viewportCamera
	viewportCamera.Parent = script.Parent
end

														
--script.Parent:WaitForChild("Camera").CFrame = CFrame.new(part.Position + Vector3.new(0,0,0))


script.Parent:WaitForChild("Camera").CFrame = CFrame.new(Vector3.new(PetPos.X, PetPos.Y, PetPos.Z+GUIPet.Head.Size.X + 1.25), PetPos)

--Camera.CFrame = CFrame.new(Vector3.new(PetPos.X, PetPos.Y, PetPos.Z+GUIPet.PrimaryPart.Size.X+3), PetPos)
