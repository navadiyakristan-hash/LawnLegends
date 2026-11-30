local ReplicatedStorage = game:GetService("ReplicatedStorage")

local NetworkService = {}

local REMOTE_EVENTS = {
    "CutGrassRequest",
    "CutGrassEffect",
    "SellGrassRequest",
    "BuyToolRequest",
    "BuyBackpackRequest",
    "BuyUpgradeRequest",
    "HatchEggRequest",
    "EquipPetRequest",
    "UnequipPetRequest",
    "ClaimDailyRewardRequest",
    "ClaimQuestRequest",
    "RebirthRequest",
    "UnlockZoneRequest",
    "SyncPlayerData",
    "ShowNotification",
    "FloatingTextRemote"
}

local REMOTE_FUNCTIONS = {
    "GetPlayerData"
}

function NetworkService:Init()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    if not remotes then
        remotes = Instance.new("Folder")
        remotes.Name = "Remotes"
        remotes.Parent = ReplicatedStorage
    end

    for _, name in ipairs(REMOTE_EVENTS) do
        if not remotes:FindFirstChild(name) then
            local re = Instance.new("RemoteEvent")
            re.Name = name
            re.Parent = remotes
        end
    end

    for _, name in ipairs(REMOTE_FUNCTIONS) do
        if not remotes:FindFirstChild(name) then
            local rf = Instance.new("RemoteFunction")
            rf.Name = name
            rf.Parent = remotes
        end
    end

    print("[NetworkService] All " .. (#REMOTE_EVENTS + #REMOTE_FUNCTIONS) .. " Remotes initialized successfully!")
end

return NetworkService
