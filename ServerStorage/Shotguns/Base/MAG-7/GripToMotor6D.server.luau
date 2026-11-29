
local motorName = "HandleMotor6D" 
	local player
	local character
	local humanoid
		local isR15
	local rightHand
do
	script.Parent.Equipped:connect(function()
		if player == nil then
			player = game.Players:GetPlayerFromCharacter(script.Parent.Parent)
		end
		if character == nil or character.Parent == nil then
			character = script.Parent.Parent
			humanoid = character.Humanoid
				isR15 = humanoid.RigType == Enum.HumanoidRigType.R15
			rightHand = isR15 and character:WaitForChild("RightHand") or character:WaitForChild("Right Arm")
		end
		local getWeld = rightHand:WaitForChild("RightGrip")	

		if rightHand:FindFirstChild("HandleMotor6D") then
			rightHand.HandleMotor6D:Destroy()
			local motor = Instance.new("Motor6D")
			motor.Name = motorName
			motor.Part0 = getWeld.Part0
			motor.Part1 = getWeld.Part1
			getWeld:Destroy()
			motor.Parent = rightHand
		else
			local motor = Instance.new("Motor6D")
			motor.Name = motorName
			motor.Part0 = getWeld.Part0
			motor.Part1 = getWeld.Part1
			getWeld:Destroy()
			motor.Parent = rightHand
		end	
	end)
end






