local debounce = false

local cylinder = workspace.Shark.Area

local Player = game.Players.LocalPlayer

while true do
	wait(.1)
    if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
		local Root = Player.Character.HumanoidRootPart
		
		local RootPos = Root.Position*Vector3.new(1, 0, 1)
		local CylinderPos = cylinder.Position*Vector3.new(1, 0, 1)
		local Dist = (RootPos - CylinderPos).Magnitude
		
		if Dist <= 12 and not debounce then
			debounce = true
			script.Parent.Visible = true
		elseif Dist > 12 and debounce then
			debounce = false
			script.Parent.Visible = false
		end
    end
end