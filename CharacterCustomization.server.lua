
-- GOD FRONTIER
-- Character Customization Server
-- Version 1.0

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remote = ReplicatedStorage:FindFirstChild("CustomizeCharacter")

if not remote then
    remote = Instance.new("RemoteEvent")
    remote.Name = "CustomizeCharacter"
    remote.Parent = ReplicatedStorage
end

local SkinTones = {
    Light = Color3.fromRGB(255, 219, 190),
    Fair = Color3.fromRGB(241, 194, 155),
    Medium = Color3.fromRGB(210, 161, 120),
    Tan = Color3.fromRGB(190, 130, 90),
    Brown = Color3.fromRGB(139, 90, 60),
    DeepBrown = Color3.fromRGB(95, 60, 40),
    Dark = Color3.fromRGB(75, 45, 35),
    Ebony = Color3.fromRGB(50, 32, 27)
}

local HairColors = {
    Black = Color3.fromRGB(20, 20, 20),
    Brown = Color3.fromRGB(90, 50, 25),
    Blonde = Color3.fromRGB(240, 210, 100),
    White = Color3.fromRGB(230, 230, 230),
    Red = Color3.fromRGB(180, 35, 35),
    Blue = Color3.fromRGB(35, 100, 220),
    Purple = Color3.fromRGB(120, 50, 180)
}

local OutfitColors = {
    Beginner = Color3.fromRGB(80, 80, 100),
    Warrior = Color3.fromRGB(120, 50, 35),
    Royal = Color3.fromRGB(180, 140, 40),
    Shadow = Color3.fromRGB(35, 25, 55),
    Divine = Color3.fromRGB(230, 220, 170)
}

local function applyCustomization(player, data)

    if typeof(data) ~= "table" then
        return
    end

    local character = player.Character

    if not character then
        return
    end

    local humanoid = character:FindFirstChildOfClass("Humanoid")

    if not humanoid then
        return
    end

    -- Skin tone
    local skin = SkinTones[data.SkinTone]

    if skin then
        local bodyColors =
            character:FindFirstChildOfClass("BodyColors")

        if bodyColors then
            bodyColors.HeadColor3 = skin
            bodyColors.LeftArmColor3 = skin
            bodyColors.RightArmColor3 = skin
            bodyColors.LeftLegColor3 = skin
            bodyColors.RightLegColor3 = skin
            bodyColors.TorsoColor3 = skin
        end
    end

    -- Outfit color
    local outfit = OutfitColors[data.Outfit]

    if outfit then
        local shirt = character:FindFirstChildOfClass("Shirt")

        if shirt then
            shirt.Color3 = outfit
        end
    end

    -- Hair color for existing hair accessories
    local hairColor = HairColors[data.HairColor]

    if hairColor then
        for _, item in ipairs(character:GetChildren()) do
            if item:IsA("Accessory") then
                local handle = item:FindFirstChild("Handle")

                if handle then
                    handle.Color = hairColor
                end
            end
        end
    end
end

remote.OnServerEvent:Connect(function(player, data)
    applyCustomization(player, data)
end)

print("GOD FRONTIER Character Customization Loaded!")
