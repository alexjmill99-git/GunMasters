local debounce = true

local player = game:GetService("Players").LocalPlayer
local Tutorial = player:WaitForChild("PlayerGui"):WaitForChild("Tutorial")
local MainGUI = player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui")

local Camera = workspace.CurrentCamera

local function disableALL()
	local StarterGui = game:GetService("StarterGui")

	MainGUI.Enabled = false
	StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
end

script.Parent.MouseButton1Down:Connect(function()
	if debounce then
		debounce = false
		
		disableALL()
		
		Camera.CameraType = Enum.CameraType.Scriptable
	
		Camera.CFrame = workspace:WaitForChild("Tutorial").ShopCam.CFrame
		player:WaitForChild("PlayerGui"):WaitForChild("Tutorial").Enabled = true
		
		for i = 3,1,-1 do
			Tutorial.Shop.Next.TextButton.Text = i
			wait(1)
		end
		
		Tutorial.Shop.Next.TextButton.Text = "Next"
		Tutorial.Shop.Done.Value = true
		wait(5)
		debounce = true
	end
end)