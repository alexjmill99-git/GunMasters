--local UserInputService = game:GetService("UserInputService")
--	
--	
--if UserInputService.GamepadEnabled then
--	print("Gamepad enabled")
--else
--	print("Gamepad not enabled")
--end	
	
--local buttonHeld = false
--
--UserInputService.InputBegan:Connect(function(input, GPE)
--	if (not GPE) and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1) then
--		while buttonHeld do
--			print("No UI is pressed")
--		end
--	end
--end)	
--
--UserInputService.TouchStarted:Connect(function()
--	buttonHeld = true
--	print("start")
--end)
--	
--UserInputService.TouchEnded:Connect(function()
--	if buttonHeld then
--		buttonHeld = false
--	end
--end)
	
	
	
	
	
--local heldDown = false
--local GUICheck = false

--UserInputService.TouchTapInWorld:Connect(function(tapPos, isGUI)
--	if not isGUI then
--		GUICheck = true
--	else
--		GUICheck = false
--	end
--end)

--local camera = workspace.CurrentCamera
--
--UserInputService.TouchStarted:Connect(function(pos, isGUI)
--	heldDown = true
--	
--	while heldDown and not isGUI do
--		print("Held")
--		wait(.5)
--		
--		local unitRay = camera:ViewportPointToRay(pos.Position.X, pos.Position.Y)
--		local ray = Ray.new(unitRay.Origin, unitRay.Direction * 300)
--		local hitPart, worldPosition = game.Workspace:FindPartOnRay(ray)
--	
--	-- Create a new part at the world position if the player clicked on a part
--	-- Do not create a new part if player clicks on empty skybox
--	if hitPart then
--		local part = Instance.new("Part")
--		part.Parent = game.Workspace
--		part.Anchored = true
--		part.Size = Vector3.new(1, 1, 1)
--		part.Position = worldPosition
--		part.BrickColor = BrickColor.Red()
--		
--	end
--		
--	end
--end)
--
--UserInputService.TouchEnded:Connect(function(pos, isGUI)
--	if heldDown then
--		heldDown = false
--	end
--end)


-- Started is returning false when moving joystick

-- Ended is returning true when let go of joystick

-- 