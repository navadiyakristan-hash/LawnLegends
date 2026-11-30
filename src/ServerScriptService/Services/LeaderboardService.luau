local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local FormatNumber = require(ReplicatedStorage.Modules.FormatNumber)
local DataService = require(script.Parent:WaitForChild("DataService"))

local LeaderboardService = {}

function LeaderboardService:Init()
    local hub = Workspace:WaitForChild("Map"):WaitForChild("Hub")
    local grassBoard = hub:WaitForChild("Leaderboard_Grass")
    local coinsBoard = hub:WaitForChild("Leaderboard_Coins")
    
    task.spawn(function()
        while true do
            self:UpdateBoards(grassBoard, coinsBoard)
            task.wait(10)
        end
    end)
end

function LeaderboardService:UpdateBoards(grassBoard, coinsBoard)
    local players = Players:GetPlayers()
    local grassList = {}
    local coinList = {}
    
    for _, p in ipairs(players) do
        local data = DataService:Get(p)
        if data then
            table.insert(grassList, { Name = p.DisplayName, Value = (data.Stats and data.Stats.TotalGrassCut) or data.Grass or 0 })
            table.insert(coinList, { Name = p.DisplayName, Value = (data.Stats and data.Stats.TotalCoinsEarned) or data.Coins or 0 })
        end
    end
    
    table.sort(grassList, function(a, b) return a.Value > b.Value end)
    table.sort(coinList, function(a, b) return a.Value > b.Value end)
    
    self:PopulateBoard(grassBoard, grassList, "🌱")
    self:PopulateBoard(coinsBoard, coinList, "💰")
end

function LeaderboardService:PopulateBoard(boardModel, sortedList, icon)
    local sGui = boardModel:FindFirstChildOfClass("SurfaceGui", true)
    if not sGui then return end
    local listFrame = sGui:FindFirstChild("LeaderList", true)
    if not listFrame then return end
    
    for _, c in ipairs(listFrame:GetChildren()) do
        if c:IsA("GuiObject") then
            c:Destroy()
        end
    end
    
    for rank = 1, 5 do
        local entry = sortedList[rank]
        local nameText = entry and entry.Name or "---"
        local valText = entry and (icon .. " " .. FormatNumber.Format(entry.Value)) or "---"
        
        local row = Instance.new("Frame")
        row.Name = "Rank_" .. rank
        row.Size = UDim2.new(1, 0, 0, 48)
        row.BackgroundColor3 = (rank == 1) and Color3.fromRGB(80, 70, 30) or ((rank % 2 == 0) and Color3.fromRGB(35, 35, 45) or Color3.fromRGB(28, 28, 35))
        row.BorderSizePixel = 0
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 6)
        corner.Parent = row
        
        local rankLbl = Instance.new("TextLabel")
        rankLbl.Size = UDim2.new(0.18, 0, 1, 0)
        rankLbl.BackgroundTransparency = 1
        rankLbl.Text = "#" .. tostring(rank)
        rankLbl.TextColor3 = (rank == 1) and Color3.fromRGB(255, 215, 0) or ((rank == 2) and Color3.fromRGB(210, 210, 220) or ((rank == 3) and Color3.fromRGB(205, 127, 50) or Color3.fromRGB(255, 255, 255)))
        rankLbl.Font = Enum.Font.FredokaOne
        rankLbl.TextScaled = true
        rankLbl.Parent = row
        
        local nameLbl = Instance.new("TextLabel")
        nameLbl.Size = UDim2.new(0.5, 0, 1, 0)
        nameLbl.Position = UDim2.new(0.2, 0, 0, 0)
        nameLbl.BackgroundTransparency = 1
        nameLbl.Text = nameText
        nameLbl.TextColor3 = Color3.fromRGB(240, 240, 240)
        nameLbl.Font = Enum.Font.GothamBold
        nameLbl.TextScaled = true
        nameLbl.TextXAlignment = Enum.TextXAlignment.Left
        nameLbl.Parent = row
        
        local valLbl = Instance.new("TextLabel")
        valLbl.Size = UDim2.new(0.28, 0, 1, 0)
        valLbl.Position = UDim2.new(0.7, 0, 0, 0)
        valLbl.BackgroundTransparency = 1
        valLbl.Text = valText
        valLbl.TextColor3 = Color3.fromRGB(255, 220, 50)
        valLbl.Font = Enum.Font.FredokaOne
        valLbl.TextScaled = true
        valLbl.TextXAlignment = Enum.TextXAlignment.Right
        valLbl.Parent = row
        
        row.Parent = listFrame
    end
end

return LeaderboardService
