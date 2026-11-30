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
    ButtonClick = "rbxasset://sounds/button_press.mp3",
    BackgroundMusic = "rbxassetid://1843404009" -- Peaceful Simulator Melody
}

local soundInstances = {}

for name, id in pairs(SOUND_IDS) do
    local s = Instance.new("Sound")
    s.Name = name
    s.SoundId = id
    s.Volume = (name == "BackgroundMusic") and 0.25 or 0.5
    s.Looped = (name == "BackgroundMusic")
    s.Parent = SoundService
    soundInstances[name] = s
end

-- Auto-start background music
task.spawn(function()
    task.wait(1)
    local bgm = soundInstances["BackgroundMusic"]
    if bgm then
        pcall(function()
            bgm:Play()
        end)
    end
end)

function SoundManager.Play(soundName)
    local s = soundInstances[soundName]
    if s then
        pcall(function()
            s.PlaybackSpeed = 1.0 + (math.random(-5, 5) / 100)
            s:Play()
        end)
    end
end

function SoundManager.SetMusicVolume(vol)
    local bgm = soundInstances["BackgroundMusic"]
    if bgm then
        bgm.Volume = math.clamp(vol, 0, 1)
    end
end

return SoundManager
