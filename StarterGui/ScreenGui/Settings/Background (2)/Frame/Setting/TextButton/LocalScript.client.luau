local Current = true
local debounce = true
local player = game:GetService("Players").LocalPlayer
local CollectionService = game:GetService("CollectionService")

local remote = game:GetService("ReplicatedStorage"):WaitForChild("AddTags")

script.Parent.MouseButton1Down:Connect(function()
	if Current then
		if debounce then
			remote:FireServer("Sell")
			Current = false
			debounce = false
			script.Parent.Parent.ImageColor3 = Color3.fromRGB(255, 51, 37)
			script.Parent.Parent.TextLabel.Text = "OFF"
			wait(.5)
			debounce = true
		end
	else
		if debounce then
			remote:FireServer("Sell")
			Current = true
			debounce = false
			script.Parent.Parent.ImageColor3 = Color3.fromRGB(3, 255, 142)
			script.Parent.Parent.TextLabel.Text = "ON"
			wait(.5)
			debounce = true
		end
	end
end)