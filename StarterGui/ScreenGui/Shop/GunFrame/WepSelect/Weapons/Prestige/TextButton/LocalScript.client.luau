local module = require(game:GetService("ReplicatedStorage").LocalModule)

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

	local owned = module.playerData["Guns"]["Heavys"].Unlocked
	
	details.Damage.Image = "rbxgameasset://Images/3B"
	
	details.AttackSpeed.Image = "rbxgameasset://Images/4B"
	
	details.Clip.Image = "rbxgameasset://Images/5B"
	
	details.Range.Image = "rbxgameasset://Images/2B"

	details.Gun.Value = script.Parent.Parent.WeaponName.Text
	
	if owned then
		details.Purchase.Visible = false
		details.Unlocked.Visible = true
	else
		details.Unlocked.Visible = false
		details.Purchase.Visible = true
	end
end)
