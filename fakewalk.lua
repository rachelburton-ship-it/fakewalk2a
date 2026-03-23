local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")

local dummy = character:Clone()
dummy.Parent = workspace

for _,v in ipairs(dummy:GetDescendants()) do
    if v:IsA("Script") or v:IsA("LocalScript") then
        v:Destroy()
    elseif v:IsA("BasePart") then
        v.Anchored = true
        v.CanCollide = false
    end
end

local dummyRoot = dummy:WaitForChild("HumanoidRootPart")

for _,v in ipairs(character:GetDescendants()) do
    if v:IsA("BasePart") then
        v.LocalTransparencyModifier = 1
    end
end

local speed = 14

RunService.RenderStepped:Connect(function(dt)
    local move = Vector3.zero

    if UIS:IsKeyDown(Enum.KeyCode.W) then move += Vector3.new(0,0,-1) end
    if UIS:IsKeyDown(Enum.KeyCode.S) then move += Vector3.new(0,0,1) end
    if UIS:IsKeyDown(Enum.KeyCode.A) then move += Vector3.new(-1,0,0) end
    if UIS:IsKeyDown(Enum.KeyCode.D) then move += Vector3.new(1,0,0) end

    if move.Magnitude > 0 then
        local cam = workspace.CurrentCamera
        local forward = Vector3.new(cam.CFrame.LookVector.X,0,cam.CFrame.LookVector.Z).Unit
        local right = Vector3.new(cam.CFrame.RightVector.X,0,cam.CFrame.RightVector.Z).Unit
        local worldMove = right * move.X + forward * move.Z

        dummyRoot.CFrame += worldMove * speed * dt
    end
end)