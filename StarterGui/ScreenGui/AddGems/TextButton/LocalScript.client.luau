local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local Size = script.Parent.Parent.Size
local Main = script.Parent.Parent.Parent.Robux

local CashFrame = Main.CashFrame
local GamepassFrame = Main.GamepassFrame
local GemFrame = Main.GemFrame
local BoostFrame = Main.BoostFrame


script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.004,0,.011,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	if not Main.Open.Value then
		if Main.Parent.Quests.Open.Value then
			Main.Parent.Quests.Open.Value = false
			Main.Parent.Quests:TweenPosition(UDim2.new(Main.Parent.Quests.Position.X.Scale,0,-1.5,0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, .5, true)
			Main.Open.Value = true
			Main:TweenPosition(UDim2.new(Main.Position.X.Scale,0,.2,0), Enum.EasingDirection.In, Enum.EasingStyle.Bounce, .5, true)
			CashFrame.Visible = false
			GemFrame.Visible = true
			BoostFrame.Visible = false
			GamepassFrame.Visible = false
		elseif Main.Parent.Stats.Open.Value then
			Main.Parent.Stats.Open.Value = false
			Main.Parent.Stats:TweenPosition(UDim2.new(Main.Parent.Stats.Position.X.Scale,0,-1.5,0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, .5, true)
			Main.Open.Value = true
			Main:TweenPosition(UDim2.new(Main.Position.X.Scale,0,.2,0), Enum.EasingDirection.In, Enum.EasingStyle.Bounce, .5, true)
			CashFrame.Visible = false
			GemFrame.Visible = true
			BoostFrame.Visible = false
			GamepassFrame.Visible = false
		elseif Main.Parent.Code.Open.Value then
			Main.Parent.Code.Open.Value = false
			Main.Parent.Code:TweenPosition(UDim2.new(Main.Parent.Code.Position.X.Scale,0,-1.5,0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, .5, true)
			Main.Open.Value = true
			Main:TweenPosition(UDim2.new(Main.Position.X.Scale,0,.2,0), Enum.EasingDirection.In, Enum.EasingStyle.Bounce, .5, true)
			CashFrame.Visible = false
			BoostFrame.Visible = false
			GemFrame.Visible = true
			GamepassFrame.Visible = false
		elseif Main.Parent.Settings.Open.Value then
			Main.Parent.Settings.Open.Value = false
			Main.Parent.Settings:TweenPosition(UDim2.new(Main.Parent.Code.Position.X.Scale,0,-1.5,0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, .5, true)
			Main.Open.Value = true
			Main:TweenPosition(UDim2.new(Main.Position.X.Scale,0,.2,0), Enum.EasingDirection.In, Enum.EasingStyle.Bounce, .5, true)
			CashFrame.Visible = false
			BoostFrame.Visible = false
			GemFrame.Visible = true
			GamepassFrame.Visible = false
		elseif Main.Parent.Pets.Open.Value then
			Main.Parent.Pets.Open.Value = false
			Main.Parent.Pets:TweenPosition(UDim2.new(Main.Parent.Code.Position.X.Scale,0,-1.5,0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, .5, true)
			Main.Open.Value = true
			Main:TweenPosition(UDim2.new(Main.Position.X.Scale,0,.2,0), Enum.EasingDirection.In, Enum.EasingStyle.Bounce, .5, true)
			CashFrame.Visible = false
			BoostFrame.Visible = false
			GemFrame.Visible = true
			GamepassFrame.Visible = false
		else
			Main.Open.Value = true
			Main:TweenPosition(UDim2.new(Main.Position.X.Scale,0,.2,0), Enum.EasingDirection.In, Enum.EasingStyle.Bounce, .5, true)
			CashFrame.Visible = false
			BoostFrame.Visible = false
			GemFrame.Visible = true
			GamepassFrame.Visible = false
		end
	else
		-- Close
		Main.Open.Value = false
		Main:TweenPosition(UDim2.new(Main.Position.X.Scale,0,-1.5,0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, .5, true)
	end
end)

