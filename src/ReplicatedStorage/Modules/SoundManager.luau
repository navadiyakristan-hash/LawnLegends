local SoundService = game:GetService("SoundService")

local SoundManager = {}

local SOUND_IDS = {
    CutGrass = "rbxasset://sounds/action_swipe.mp3",
    CutGrass2 = "rbxasset://sounds/action_swipe.mp3",
    CutHeavy = "rbxasset://sounds/action_swipe.mp3",
    SellChime = "rbxasset://sounds/electronicpingshort.wav",
    BuyUpgrade = "rbxasset://sounds/button_press.mp3",
    DailyReward = "rbxasset://sounds/bell.wav",
    QuestComplete = "rbxasset://sounds/bell.wav",
    HatchEgg = "rbxasset://sounds/electronicpingshort.wav",
    RebirthFanfare = "rbxasset://sounds/victory.mp3",
    UnlockZone = "rbxasset://sounds/bell.wav",
    ButtonClick = "rbxasset://sounds/button_press.mp3"
}

local soundInstances = {}

for name, id in pairs(SOUND_IDS) do
    local s = Instance.new("Sound")
    s.Name = name
    s.SoundId = id
    s.Volume = 0.5
    s.Parent = SoundService
    soundInstances[name] = s
end

function SoundManager.Play(soundName)
    local s = soundInstances[soundName]
    if s then
        pcall(function()
            s.PlaybackSpeed = 1.0 + (math.random(-5, 5) / 100)
            s:Play()
        end)
    end
end

return SoundManager
