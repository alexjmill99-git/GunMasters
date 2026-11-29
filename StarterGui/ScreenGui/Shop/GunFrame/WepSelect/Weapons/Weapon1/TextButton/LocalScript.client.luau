
local details = script.Parent.Parent.Parent.Parent.Details

local selectFrame = script.Parent.Parent.Selected

local Hover = game:GetService("SoundService"):WaitForChild("Hover")

local Click = game:GetService("SoundService"):WaitForChild("Click")

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	selectFrame.Visible = true
end)

script.Parent.MouseLeave:Connect(function()
	selectFrame.Visible = false
end)



script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	
	details.Damage.Image = "rbxgameasset://Images/3B"
	
	details.AttackSpeed.Image = "rbxgameasset://Images/2B"
	
	details.Clip.Image = "rbxgameasset://Images/3B"
	
	details.Range.Image = "rbxgameasset://Images/3B"
	
	details.Gun.Value = script.Parent.Parent.WeaponName.Text
	
	-- Request players table of data here
	details.Purchase.Visible = false
	details.Unlocked.Visible = true
end)
