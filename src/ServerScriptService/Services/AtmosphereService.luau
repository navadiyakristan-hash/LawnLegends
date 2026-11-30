local Lighting = game:GetService("Lighting")

local AtmosphereService = {}

function AtmosphereService:Init()
    -- 1. Lighting Configuration
    Lighting.ClockTime = 14.5
    Lighting.GeographicLatitude = 23.5
    Lighting.Brightness = 2.4
    Lighting.Ambient = Color3.fromRGB(80, 85, 100)
    Lighting.OutdoorAmbient = Color3.fromRGB(115, 125, 140)
    Lighting.ColorShift_Top = Color3.fromRGB(255, 248, 235)
    Lighting.ShadowSoftness = 0.2
    Lighting.EnvironmentDiffuseScale = 0.8
    Lighting.EnvironmentSpecularScale = 0.8
    Lighting.GlobalShadows = true

    -- 2. Atmosphere
    local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
    if not atmosphere then
        atmosphere = Instance.new("Atmosphere")
        atmosphere.Parent = Lighting
    end
    atmosphere.Density = 0.32
    atmosphere.Offset = 0.25
    atmosphere.Color = Color3.fromRGB(195, 220, 245)
    atmosphere.Decay = Color3.fromRGB(105, 115, 130)
    atmosphere.Glare = 0.35
    atmosphere.Haze = 0.65

    -- 3. Bloom
    local bloom = Lighting:FindFirstChildOfClass("BloomEffect")
    if not bloom then
        bloom = Instance.new("BloomEffect")
        bloom.Parent = Lighting
    end
    bloom.Intensity = 0.45
    bloom.Size = 24
    bloom.Threshold = 0.85

    -- 4. SunRays
    local sunRays = Lighting:FindFirstChildOfClass("SunRaysEffect")
    if not sunRays then
        sunRays = Instance.new("SunRaysEffect")
        sunRays.Parent = Lighting
    end
    sunRays.Intensity = 0.15
    sunRays.Spread = 0.75

    -- 5. ColorCorrection
    local cc = Lighting:FindFirstChildOfClass("ColorCorrectionEffect")
    if not cc then
        cc = Instance.new("ColorCorrectionEffect")
        cc.Parent = Lighting
    end
    cc.Brightness = 0.04
    cc.Contrast = 0.12
    cc.Saturation = 0.22
    cc.TintColor = Color3.fromRGB(255, 253, 250)

    -- 6. Skybox
    local sky = Lighting:FindFirstChildOfClass("Sky")
    if not sky then
        sky = Instance.new("Sky")
        sky.SkyboxBk = "rbxassetid://6444884314"
        sky.SkyboxDn = "rbxassetid://6444884785"
        sky.SkyboxFt = "rbxassetid://6444884964"
        sky.SkyboxLf = "rbxassetid://6444884638"
        sky.SkyboxRt = "rbxassetid://6444884462"
        sky.SkyboxUp = "rbxassetid://6444884144"
        sky.SunAngularSize = 15
        sky.Parent = Lighting
    end

    print("[AtmosphereService] Atmospheric lighting, skybox, bloom, and color grading configured successfully!")
end

return AtmosphereService
