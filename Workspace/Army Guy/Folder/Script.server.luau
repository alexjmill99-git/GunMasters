local anim1 = script.Parent.Animation1
local anim2 = script.Parent.Animation2
local Hum = script.Parent.Parent.Humanoid


local AnimationTrack = Hum:LoadAnimation(anim1)
local AnimationTrack2 = Hum:LoadAnimation(anim2)
AnimationTrack:Play()
AnimationTrack2.Looped = false


local function lookAround()
	AnimationTrack2:Play()
	AnimationTrack2.Stopped:wait()
	AnimationTrack2:Stop()
end

while true do 
	wait(10)
	lookAround()
end