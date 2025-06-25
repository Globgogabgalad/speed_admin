-- Advanced movable GUI with toggle button

local Rayfield = {}

function Rayfield:CreateWindow(title)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "AsciiHelperComBot"
    ScreenGui.Parent = game.CoreGui

    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0, 320, 0, 320)
    Frame.Position = UDim2.new(0.5, -160, 0.5, -160)
    Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui

    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Size = UDim2.new(1, 0, 0, 35)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.TextColor3 = Color3.new(1, 1, 1)
    TitleLabel.Text = title
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.TextSize = 26
    TitleLabel.Parent = Frame

    -- Make the frame draggable by dragging TitleLabel
    local dragging = false
    local dragInput, mousePos, framePos

    TitleLabel.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            mousePos = input.Position
            framePos = Frame.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    TitleLabel.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)

    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - mousePos
            Frame.Position = UDim2.new(
                framePos.X.Scale,
                framePos.X.Offset + delta.X,
                framePos.Y.Scale,
                framePos.Y.Offset + delta.Y
            )
        end
    end)

    return {
        ScreenGui = ScreenGui,
        Frame = Frame,
    }
end

function Rayfield:CreateToggle(parent, text, default, callback)
    local yOffset = (#parent:GetChildren() * 45) + 10

    local toggleLabel = Instance.new("TextLabel")
    toggleLabel.Size = UDim2.new(0, 300, 0, 20)
    toggleLabel.Position = UDim2.new(0, 10, 0, yOffset)
    toggleLabel.BackgroundTransparency = 1
    toggleLabel.TextColor3 = Color3.new(1, 1, 1)
    toggleLabel.Text = text .. ": " .. (default and "ON" or "OFF")
    toggleLabel.Font = Enum.Font.Gotham
    toggleLabel.TextSize = 18
    toggleLabel.Parent = parent

    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, 300, 0, 30)
    toggleBtn.Position = UDim2.new(0, 10, 0, yOffset + 20)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 80)
    toggleBtn.TextColor3 = Color3.new(1, 1, 1)
    toggleBtn.Text = default and "ON" or "OFF"
    toggleBtn.Font = Enum.Font.Gotham
    toggleBtn.TextSize = 18
    toggleBtn.Parent = parent

    local toggled = default

    toggleBtn.MouseButton1Click:Connect(function()
        toggled = not toggled
        toggleBtn.Text = toggled and "ON" or "OFF"
        toggleLabel.Text = text .. ": " .. (toggled and "ON" or "OFF")
        callback(toggled)
    end)
end

-- Usage example:

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local window = Rayfield:CreateWindow("Ascii_Helper ComBot system")

-- Toggle button to show/hide main window
local toggleGuiButton = Instance.new("TextButton")
toggleGuiButton.Size = UDim2.new(0, 100, 0, 40)
toggleGuiButton.Position = UDim2.new(0, 10, 0, 10)
toggleGuiButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
toggleGuiButton.TextColor3 = Color3.new(1, 1, 1)
toggleGuiButton.Text = "Toggle GUI"
toggleGuiButton.Font = Enum.Font.GothamBold
toggleGuiButton.TextSize = 20
toggleGuiButton.Parent = window.ScreenGui

local guiVisible = true
toggleGuiButton.MouseButton1Click:Connect(function()
    guiVisible = not guiVisible
    window.Frame.Visible = guiVisible
end)

Rayfield:CreateSlider(window.Frame, "WalkSpeed", 8, 250, humanoid.WalkSpeed, function(val)
    humanoid.WalkSpeed = val
end)

Rayfield:CreateSlider(window.Frame, "JumpPower", 20, 200, humanoid.JumpPower, function(val)
    humanoid.JumpPower = val
end)
