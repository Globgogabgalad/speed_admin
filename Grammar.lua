local Rayfield = {}

function Rayfield:CreateWindow(title)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "AsciiHelperComBot"
    ScreenGui.Parent = game.CoreGui

    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0, 320, 0, 360)
    Frame.Position = UDim2.new(0.5, -160, 0.5, -180)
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

    -- Make the frame draggable by dragging the TitleLabel
    local UserInputService = game:GetService("UserInputService")
    local dragging, dragInput, dragStart, startPos

    TitleLabel.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = Frame.Position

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

    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            Frame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)

    return {
        ScreenGui = ScreenGui,
        Frame = Frame,
    }
end

function Rayfield:CreateSlider(parent, text, min, max, default, callback)
    local yOffset = (#parent:GetChildren() * 45) + 10

    local sliderLabel = Instance.new("TextLabel")
    sliderLabel.Size = UDim2.new(0, 300, 0, 20)
    sliderLabel.Position = UDim2.new(0, 10, 0, yOffset)
    sliderLabel.BackgroundTransparency = 1
    sliderLabel.TextColor3 = Color3.new(1, 1, 1)
    sliderLabel.Text = text .. ": " .. tostring(default)
    sliderLabel.Font = Enum.Font.Gotham
    sliderLabel.TextSize = 18
    sliderLabel.Parent = parent

    local slider = Instance.new("TextBox")
    slider.Size = UDim2.new(0, 300, 0, 30)
    slider.Position = UDim2.new(0, 10, 0, yOffset + 20)
    slider.BackgroundColor3 = Color3.fromRGB(70, 70, 80)
    slider.TextColor3 = Color3.new(1, 1, 1)
    slider.Text = tostring(default)
    slider.Font = Enum.Font.Gotham
    slider.TextSize = 18
    slider.ClearTextOnFocus = false
    slider.Parent = parent

    slider.FocusLost:Connect(function()
        local val = tonumber(slider.Text)
        if val and val >= min and val <= max then
            sliderLabel.Text = text .. ": " .. tostring(val)
            callback(val)
        else
            slider.Text = tostring(default)
            sliderLabel.Text = text .. ": " .. tostring(default)
        end
    end)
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

Rayfield:CreateSlider(window.Frame, "WalkSpeed", 8, 250, humanoid.WalkSpeed, function(val)
    humanoid.WalkSpeed = val
end)

-- Add toggle button above JumpPower slider
local jumpPowerIndex = #window.Frame:GetChildren() + 1 -- Get index for JumpPower slider start

Rayfield:CreateToggle(window.Frame, "Toggle GUI Visibility", true, function(visible)
    window.Frame.Visible = visible
end)

Rayfield:CreateSlider(window.Frame, "JumpPower", 20, 200, humanoid.JumpPower, function(val)
    humanoid.JumpPower = val
end)
