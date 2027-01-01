
-- GOD FRONTIER
-- Combat Server
-- Version 1.0

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Create combat event
local remote = ReplicatedStorage:FindFirstChild("CombatEvent")

if not remote then
    remote = Instance.new("RemoteEvent")
    remote.Name = "CombatEvent"
    remote.Parent = ReplicatedStorage
end

local cooldowns = {}

local DAMAGE = 15
local ATTACK_RANGE = 12
local COOLDOWN = 1

remote.OnServerEvent:Connect(function(player, moveName)

    if typeof(moveName) ~= "string" then
        return
    end

    if #moveName > 60 then
        return
    end

    local character = player.Character

    if not character then
        return
    end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local root = character:FindFirstChild("HumanoidRootPart")

    if not humanoid or humanoid.Health <= 0 or not root then
        return
    end

    -- Check cooldown
    local now = os.clock()

    if cooldowns[player] and
        now - cooldowns[player] < COOLDOWN then
        return
    end

    cooldowns[player] = now

    -- Find nearby targets
    local params = OverlapParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {character}

    local nearbyParts = workspace:GetPartBoundsInRadius(
        root.Position,
        ATTACK_RANGE,
        params
    )

    local hitHumanoids = {}

    for _, part in ipairs(nearbyParts) do
        local target = part:FindFirstAncestorOfClass("Model")

        if target then
            local targetHumanoid =
                target:FindFirstChildOfClass("Humanoid")

            if targetHumanoid
                and targetHumanoid.Health > 0
                and not Players:GetPlayerFromCharacter(target)
                and not hitHumanoids[targetHumanoid] then

                hitHumanoids[targetHumanoid] = true
                targetHumanoid:TakeDamage(DAMAGE)
            end
        end
    end

    print(player.Name .. " used " .. moveName)
end)

Players.PlayerRemoving:Connect(function(player)
    cooldowns[player] = nil
end)

print("GOD FRONTIER Combat System Loaded!")
