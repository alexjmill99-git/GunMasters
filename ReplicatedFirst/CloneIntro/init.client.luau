script.Parent:RemoveDefaultLoadingScreen()

local StarterGui = game:GetService("StarterGui")

StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
--StarterGui:SetCore("TopbarEnabled", false)

local player = game.Players.LocalPlayer
player:WaitForChild("PlayerGui")

local intro = script.Intro:Clone()
intro.Parent = player:WaitForChild("PlayerGui")

local script1 = intro.Frame.Cameras
local script2 = intro.Frame.LocalScript
local script3 = intro.Frame.Play.BGGradient.UIGradient.LocalScript
local script4 = intro.Frame.Play.DarkGradient.UIGradient.LocalScript

script1.Disabled = false
script2.Disabled = false
script3.Disabled = false
script4.Disabled = false
