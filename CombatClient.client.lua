
-- GOD FRONTIER
-- Mobile Combat Controls

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local combatEvent =
    ReplicatedStorage:WaitForChild("CombatEvent")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "GodFrontierCombat"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local moves = {
    "BasicStrike",
    "Ability1",
    "Ability2",
    "Ability3",
    "Ultimate"
}

local buttons = {}

local function useMove(moveName)
    combatEvent:FireServer(moveName)
end

for index, moveName in ipairs(moves) do

    local button = Instance.new("TextButton")

    button.Name = moveName
    button.Size = UDim2.fromOffset(75, 75)

    button.Position = UDim2.new(
        1,
        -95,
        1,
        -100 - ((index - 1) * 85)
    )

    button.BackgroundColor3 =
        Color3.fromRGB(35, 25, 65)

    button.TextColor3 =
        Color3.fromRGB(255, 255, 255)

    button.TextScaled = true
    button.Text = moveName
    button.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = button

    button.Activated:Connect(function()
        useMove(moveName)
    end)

    buttons[moveName] = button
end

print("GOD FRONTIER Mobile Controls Loaded!")
