local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ProximityPromptService = game:GetService("ProximityPromptService")

local player = Players.LocalPlayer
local controllers = script.Parent:WaitForChild("Controllers")

local DataController = require(controllers:WaitForChild("DataController"))
local ToolController = require(controllers:WaitForChild("ToolController"))
local GrassClientEffects = require(controllers:WaitForChild("GrassClientEffects"))
local PetClientController = require(controllers:WaitForChild("PetClientController"))
local UIController = require(controllers:WaitForChild("UIController"))
local remotes = ReplicatedStorage:WaitForChild("Remotes")

-- Initialize controllers
DataController:Init()
GrassClientEffects:Init()
PetClientController:Init(DataController)
ToolController:Init(DataController)
UIController:Init(DataController, ToolController)

print("[ClientMain] Lawn Legends Client Controllers initialized!")

-- Proximity Prompt trigger on NPCs
ProximityPromptService.PromptTriggered:Connect(function(prompt, triggerPlayer)
    if triggerPlayer == player then
        local qId = prompt:GetAttribute("QuestId")
        if qId then
            UIController:OpenModal("Quests")
        end
    end
end)

-- Zone barriers update based on player unlocked zones
local function updateBarriers(data)
    if not data or not data.UnlockedZones then return end
    local zonesFolder = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("Zones")
    if not zonesFolder then return end
    
    for _, zModel in ipairs(zonesFolder:GetChildren()) do
        local barrier = zModel:FindFirstChild("Barrier", true)
        if barrier then
            local zId = barrier:GetAttribute("ZoneId")
            local isUnlocked = (data.UnlockedZones[tostring(zId)] or data.UnlockedZones[zId]) == true
            if isUnlocked then
                barrier.CanCollide = false
                barrier.Transparency = 0.95
            else
                barrier.CanCollide = true
                barrier.Transparency = 0.4
            end
        end
    end
end

DataController:OnDataChanged(function(data)
    updateBarriers(data)
end)
