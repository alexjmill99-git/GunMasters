local UserInputService = game:GetService("UserInputService")
local player = game:GetService("Players").LocalPlayer
local remote = game:GetService("ReplicatedStorage"):WaitForChild("PurchasePet")
local part = script.Parent.Parent.Parent.Parent
local EggName = script.Parent.Parent.Parent.Parent.Name
local debounce = false

UserInputService.InputBegan:Connect(function(key, process)
	if key.UserInputType == Enum.UserInputType.Keyboard then
		if key.KeyCode == Enum.KeyCode.E and (not process) then
			if (part.Adornee.Position - player.Character.HumanoidRootPart.Position).Magnitude < 10.5 then
				remote:FireServer(EggName)
			end
		end
	end
end)