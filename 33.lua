-- Credit: babadeptraisieuvipro
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local UIListLayout = Instance.new("UIListLayout")
local PoopBtn = Instance.new("TextButton")
local HatchBtn = Instance.new("TextButton")
local WinBtn = Instance.new("TextButton")


ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.Name = "ProToolGui"

Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.Position = UDim2.new(0.5, -75, 0.2, 0)
Frame.Size = UDim2.new(0, 150, 0, 160) 
Frame.Active = true
Frame.Draggable = true 

UIListLayout.Parent = Frame
UIListLayout.Padding = UDim.new(0, 8)
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center


local function setupButton(btn, text)
    btn.Size = UDim2.new(0, 130, 0, 40)
    btn.Text = text .. ": OFF"
    btn.BackgroundColor3 = Color3.fromRGB(180, 40, 40) -- Màu đỏ mặc định
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 16
    btn.Parent = Frame
end

setupButton(PoopBtn, "AUTO POOP")
setupButton(HatchBtn, "AUTO HATCH")
setupButton(WinBtn, "AUTO WIN")


local runningPoop = false
local runningHatch = false
local runningWin = false


PoopBtn.MouseButton1Click:Connect(function()
    runningPoop = not runningPoop
    PoopBtn.Text = "AUTO POOP: " .. (runningPoop and "ON" or "OFF")
    PoopBtn.BackgroundColor3 = runningPoop and Color3.fromRGB(40, 180, 40) or Color3.fromRGB(180, 40, 40)
    
    if runningPoop then
        task.spawn(function()
            while runningPoop do
                local char = game:GetService("Players").LocalPlayer.Character
                if char and char:FindFirstChild("CharacterEvents") then
                    local event = char.CharacterEvents:FindFirstChild("Poop")
                    if event then event:FireServer() end
                end
                task.wait(0.3)
            end
        end)
    end
end)

--- 2. LOGIC AUTO HATCH (Mid Egg) ---
HatchBtn.MouseButton1Click:Connect(function()
    runningHatch = not runningHatch
    HatchBtn.Text = "AUTO HATCH: " .. (runningHatch and "ON" or "OFF")
    HatchBtn.BackgroundColor3 = runningHatch and Color3.fromRGB(40, 180, 40) or Color3.fromRGB(180, 40, 40)
    
    if runningHatch then
        task.spawn(function()
            local args = {"Mid Egg2	"}
            local event = game:GetService("ReplicatedStorage"):WaitForChild("Events"):WaitForChild("Hatch")
            while runningHatch do
                event:FireServer(unpack(args))
                task.wait(0.5)
            end
        end)
    end
end)


local targetCFrame = CFrame.new(-43.0500031, 1.65000153, -745.991455, 1, 0, 0, 0, 1, 0, 0, 0, 1)

WinBtn.MouseButton1Click:Connect(function()
    runningWin = not runningWin
    WinBtn.Text = "AUTO WIN: " .. (runningWin and "ON" or "OFF")
    WinBtn.BackgroundColor3 = runningWin and Color3.fromRGB(40, 180, 40) or Color3.fromRGB(180, 40, 40)
    
    if runningWin then
        task.spawn(function()
            while runningWin do
                local char = game:GetService("Players").LocalPlayer.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                
                if root then
                    
                    root.CFrame = targetCFrame
                    
                    
                    local winButton = workspace:FindFirstChild("WinArea") and workspace.WinArea:FindFirstChild("Win6") and workspace.WinArea.Win6:FindFirstChild("WinButton")
                    if winButton and winButton:IsA("BasePart") then
                        firetouchinterest(root, winButton, 0)
                        firetouchinterest(root, winButton, 1) 
                    end
                end
                task.wait(0.1)
            end
        end)
    end
end)
