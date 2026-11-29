local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local Stop = script.Parent.Stop

local Camera = game:GetService("Workspace").CurrentCamera
local LocalPlayer = Players.LocalPlayer

local TweenPart1 = workspace:WaitForChild("Tween1")
local TweenPart2 = workspace:WaitForChild("Tween2")
local TweenPart3 = workspace:WaitForChild("Tween3")

Camera.CameraType = Enum.CameraType.Scriptable

wait(1)

Camera.CameraSubject = TweenPart1
Camera.CFrame = TweenPart1.CFrame

local goal = {CFrame = TweenPart2.CFrame}
local goal2 = {CFrame = TweenPart3.CFrame}

local tweenInfo = TweenInfo.new(10, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0)

local tween = TweenService:Create(Camera, tweenInfo, goal)
local tween2 = TweenService:Create(Camera, tweenInfo, goal2)

wait(2)
tween:Play()

tween.Completed:Connect(function()
	tween2:Play()
end)

Stop.Changed:Connect(function()
	tween:Cancel()
	tween2:Cancel()
end)