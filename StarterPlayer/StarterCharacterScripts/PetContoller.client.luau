local player = game:GetService("Players").LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local Head = char:WaitForChild("HumanoidRootPart")

local SlotTable = {
		Slot1 = Vector3.new(-2.5,-1.8,1.55),
		Slot2 = Vector3.new(2.5,-1.8,1.55),
		Slot3 = Vector3.new(-5,-1.8,2.5),
		Slot4 = Vector3.new(5,-1.8,2.5)}

game:GetService("RunService").RenderStepped:Connect(function()
	for _, pet in pairs(char:WaitForChild("PetsFolder"):GetChildren()) do
		if char then
			local BodyGyro = pet.Head.BodyGyro
			local BodyPosition = pet.Head.BodyPosition
		
			local p = Head.CFrame * SlotTable[pet.Head.Slot.Value]
			BodyPosition.Position = p
			BodyGyro.CFrame = Head.CFrame 
		end
	end
end)



--* CFrame.Angles(0,math.rad(180),0)