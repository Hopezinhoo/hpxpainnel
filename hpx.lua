-- NOTE: THIS FILE IS TOO BIG TO FIT IN ONE SCRIPT SO IT IS SPLIT UP IN THIS FOLDER, COPY EACH SCRIPT AFTER ANOTHER TO FORM THE FULL SCRIPT (EX: Split_1, then Split_2, then Split_3, etc.)-- Generated using RoadToGlory's Converter v1.1 (RoadToGlory#9879)

-- Instances:

local Converted = {
	["_ScreenGui"] = Instance.new("ScreenGui");
	["_mainFrame"] = Instance.new("Frame");
	["_MenuButtons"] = Instance.new("LocalScript");
	["_FotoConfig"] = Instance.new("LocalScript");
	["_H"] = Instance.new("LocalScript");
	["_configUS"] = Instance.new("Frame");
	["_LocalScript"] = Instance.new("LocalScript");
	["_ImageLabel"] = Instance.new("ImageLabel");
	["_UICorner"] = Instance.new("UICorner");
	["_UIStroke"] = Instance.new("UIStroke");
	["_username"] = Instance.new("TextLabel");
	["_UITextSizeConstraint"] = Instance.new("UITextSizeConstraint");
	["_pingLabel"] = Instance.new("TextLabel");
	["_LocalScript1"] = Instance.new("LocalScript");
	["_UITextSizeConstraint1"] = Instance.new("UITextSizeConstraint");
	["_fpsLabel"] = Instance.new("TextLabel");
	["_LocalScript2"] = Instance.new("LocalScript");
	["_UITextSizeConstraint2"] = Instance.new("UITextSizeConstraint");
	["_platformLabel"] = Instance.new("TextLabel");
	["_LocalScript3"] = Instance.new("LocalScript");
	["_UITextSizeConstraint3"] = Instance.new("UITextSizeConstraint");
	["_tecla H"] = Instance.new("TextLabel");
	["_UITextSizeConstraint4"] = Instance.new("UITextSizeConstraint");
	["_UICorner1"] = Instance.new("UICorner");
	["_Nota"] = Instance.new("Frame");
	["_UIStroke1"] = Instance.new("UIStroke");
	["_UICorner2"] = Instance.new("UICorner");
	["_TextLabel"] = Instance.new("TextLabel");
	["_UIPadding"] = Instance.new("UIPadding");
	["_animações"] = Instance.new("Frame");
	["_UICorner3"] = Instance.new("UICorner");
	["_ScrollingFrame"] = Instance.new("ScrollingFrame");
	["_UIPadding1"] = Instance.new("UIPadding");
	["_UIGridLayout"] = Instance.new("UIGridLayout");
	["_Naoya"] = Instance.new("TextButton");
	["_LocalScript4"] = Instance.new("LocalScript");
	["_UICorner4"] = Instance.new("UICorner");
	["_keybutton"] = Instance.new("TextBox");
	["_UITextSizeConstraint5"] = Instance.new("UITextSizeConstraint");
	["_UICorner5"] = Instance.new("UICorner");
	["_UITextSizeConstraint6"] = Instance.new("UITextSizeConstraint");
	["_UIStroke2"] = Instance.new("UIStroke");
	["_TextLabel1"] = Instance.new("TextLabel");
	["_voxUp"] = Instance.new("Frame");
	["_UICorner6"] = Instance.new("UICorner");
	["_UIPadding2"] = Instance.new("UIPadding");
	["_RoVibes"] = Instance.new("ScrollingFrame");
	["_UICorner7"] = Instance.new("UICorner");
	["_GrimoryButton"] = Instance.new("TextButton");
	["_LocalScript5"] = Instance.new("LocalScript");
	["_UITextSizeConstraint7"] = Instance.new("UITextSizeConstraint");
	["_UICorner8"] = Instance.new("UICorner");
	["_TextLabel2"] = Instance.new("TextLabel");
	["_UITextSizeConstraint8"] = Instance.new("UITextSizeConstraint");
	["_keybutton1"] = Instance.new("TextBox");
	["_UICorner9"] = Instance.new("UICorner");
	["_UITextSizeConstraint9"] = Instance.new("UITextSizeConstraint");
	["_UIGridLayout1"] = Instance.new("UIGridLayout");
	["_UIPadding3"] = Instance.new("UIPadding");
	["_CandyButton"] = Instance.new("TextButton");
	["_LocalScript6"] = Instance.new("LocalScript");
	["_UITextSizeConstraint10"] = Instance.new("UITextSizeConstraint");
	["_UICorner10"] = Instance.new("UICorner");
	["_TextLabel3"] = Instance.new("TextLabel");
	["_UITextSizeConstraint11"] = Instance.new("UITextSizeConstraint");
	["_keybutton2"] = Instance.new("TextBox");
	["_UICorner11"] = Instance.new("UICorner");
	["_UITextSizeConstraint12"] = Instance.new("UITextSizeConstraint");
	["_BoneButton"] = Instance.new("TextButton");
	["_LocalScript7"] = Instance.new("LocalScript");
	["_UITextSizeConstraint13"] = Instance.new("UITextSizeConstraint");
	["_UICorner12"] = Instance.new("UICorner");
	["_TextLabel4"] = Instance.new("TextLabel");
	["_UITextSizeConstraint14"] = Instance.new("UITextSizeConstraint");
	["_keybutton3"] = Instance.new("TextBox");
	["_UICorner13"] = Instance.new("UICorner");
	["_UITextSizeConstraint15"] = Instance.new("UITextSizeConstraint");
	["_LoboButton"] = Instance.new("TextButton");
	["_LocalScript8"] = Instance.new("LocalScript");
	["_UITextSizeConstraint16"] = Instance.new("UITextSizeConstraint");
	["_UICorner14"] = Instance.new("UICorner");
	["_TextLabel5"] = Instance.new("TextLabel");
	["_UITextSizeConstraint17"] = Instance.new("UITextSizeConstraint");
	["_keybutton4"] = Instance.new("TextBox");
	["_UICorner15"] = Instance.new("UICorner");
	["_UITextSizeConstraint18"] = Instance.new("UITextSizeConstraint");
	["_LuckButton"] = Instance.new("TextButton");
	["_LocalScript9"] = Instance.new("LocalScript");
	["_UITextSizeConstraint19"] = Instance.new("UITextSizeConstraint");
	["_UICorner16"] = Instance.new("UICorner");
	["_TextLabel6"] = Instance.new("TextLabel");
	["_UITextSizeConstraint20"] = Instance.new("UITextSizeConstraint");
	["_keybutton5"] = Instance.new("TextBox");
	["_UICorner17"] = Instance.new("UICorner");
	["_UITextSizeConstraint21"] = Instance.new("UITextSizeConstraint");
	["_chestButton"] = Instance.new("TextButton");
	["_LocalScript10"] = Instance.new("LocalScript");
	["_UITextSizeConstraint22"] = Instance.new("UITextSizeConstraint");
	["_UICorner18"] = Instance.new("UICorner");
	["_TextLabel7"] = Instance.new("TextLabel");
	["_UITextSizeConstraint23"] = Instance.new("UITextSizeConstraint");
	["_keybutton6"] = Instance.new("TextBox");
	["_UICorner19"] = Instance.new("UICorner");
	["_UITextSizeConstraint24"] = Instance.new("UITextSizeConstraint");
	["_PumpkinGunButton"] = Instance.new("TextButton");
	["_LocalScript11"] = Instance.new("LocalScript");
	["_UITextSizeConstraint25"] = Instance.new("UITextSizeConstraint");
	["_UICorner20"] = Instance.new("UICorner");
	["_TextLabel8"] = Instance.new("TextLabel");
	["_UITextSizeConstraint26"] = Instance.new("UITextSizeConstraint");
	["_keybutton7"] = Instance.new("TextBox");
	["_UICorner21"] = Instance.new("UICorner");
	["_UITextSizeConstraint27"] = Instance.new("UITextSizeConstraint");
	["_UIListLayout"] = Instance.new("UIListLayout");
	["_TextLabel9"] = Instance.new("TextLabel");
	["_TextLabel10"] = Instance.new("TextLabel");
	["_stalker"] = Instance.new("Frame");
	["_LocalScript12"] = Instance.new("LocalScript");
	["_SeachBox"] = Instance.new("TextBox");
	["_seach"] = Instance.new("LocalScript");
	["_UITextSizeConstraint28"] = Instance.new("UITextSizeConstraint");
	["_UICorner22"] = Instance.new("UICorner");
	["_UICorner23"] = Instance.new("UICorner");
	["_Cmds"] = Instance.new("Frame");
	["_verButton"] = Instance.new("TextButton");
	["_LocalScript13"] = Instance.new("LocalScript");
	["_UICorner24"] = Instance.new("UICorner");
	["_UITextSizeConstraint29"] = Instance.new("UITextSizeConstraint");
	["_syncButton"] = Instance.new("TextButton");
	["_LocalScript14"] = Instance.new("LocalScript");
	["_UICorner25"] = Instance.new("UICorner");
	["_UITextSizeConstraint30"] = Instance.new("UITextSizeConstraint");
	["_TpButton"] = Instance.new("TextButton");
	["_LocalScript15"] = Instance.new("LocalScript");
	["_UICorner26"] = Instance.new("UICorner");
	["_UITextSizeConstraint31"] = Instance.new("UITextSizeConstraint");
	["_UIGridLayout2"] = Instance.new("UIGridLayout");
	["_carinhoButton"] = Instance.new("TextButton");
	["_LocalScript16"] = Instance.new("LocalScript");
	["_UICorner27"] = Instance.new("UICorner");
	["_UITextSizeConstraint32"] = Instance.new("UITextSizeConstraint");
	["_UIPadding4"] = Instance.new("UIPadding");
	["_Lista"] = Instance.new("ScrollingFrame");
	["_Banner"] = Instance.new("TextButton");
	["_UICorner28"] = Instance.new("UICorner");
	["_UIPadding5"] = Instance.new("UIPadding");
	["_UIGridLayout3"] = Instance.new("UIGridLayout");
	["_UICorner29"] = Instance.new("UICorner");
	["_menu"] = Instance.new("Frame");
	["_UICorner30"] = Instance.new("UICorner");
	["_voxupButton"] = Instance.new("TextButton");
	["_UICorner31"] = Instance.new("UICorner");
	["_UITextSizeConstraint33"] = Instance.new("UITextSizeConstraint");
	["_TextLabel11"] = Instance.new("TextLabel");
	["_stalkerButton"] = Instance.new("TextButton");
	["_UICorner32"] = Instance.new("UICorner");
	["_UITextSizeConstraint34"] = Instance.new("UITextSizeConstraint");
	["_TextLabel12"] = Instance.new("TextLabel");
	["_animaButton"] = Instance.new("TextButton");
	["_UICorner33"] = Instance.new("UICorner");
	["_UITextSizeConstraint35"] = Instance.new("UITextSizeConstraint");
	["_TextLabel13"] = Instance.new("TextLabel");
	["_MoviButton"] = Instance.new("TextButton");
	["_UICorner34"] = Instance.new("UICorner");
	["_UITextSizeConstraint36"] = Instance.new("UITextSizeConstraint");
	["_TextLabel14"] = Instance.new("TextLabel");
	["_ConfigButton"] = Instance.new("TextButton");
	["_UICorner35"] = Instance.new("UICorner");
	["_UITextSizeConstraint37"] = Instance.new("UITextSizeConstraint");
	["_TextLabel15"] = Instance.new("TextLabel");
	["_UIListLayout1"] = Instance.new("UIListLayout");
	["_UIPadding6"] = Instance.new("UIPadding");
	["_ChatButton"] = Instance.new("TextButton");
	["_UICorner36"] = Instance.new("UICorner");
	["_UITextSizeConstraint38"] = Instance.new("UITextSizeConstraint");
	["_TextLabel16"] = Instance.new("TextLabel");
	["_UIAspectRatioConstraint"] = Instance.new("UIAspectRatioConstraint");
	["_UIStroke3"] = Instance.new("UIStroke");
	["_Versao"] = Instance.new("TextLabel");
	["_ChatFrame"] = Instance.new("Frame");
	["_LocalScript17"] = Instance.new("LocalScript");
	["_UICorner37"] = Instance.new("UICorner");
	["_UIPadding7"] = Instance.new("UIPadding");
	["_UIListLayout2"] = Instance.new("UIListLayout");
	["_Chat"] = Instance.new("ImageLabel");
	["_LocalScript18"] = Instance.new("LocalScript");
	["_UICorner38"] = Instance.new("UICorner");
	["_escrita"] = Instance.new("TextBox");
	["_UICorner39"] = Instance.new("UICorner");
	["_UIPadding8"] = Instance.new("UIPadding");
	["_UITextSizeConstraint39"] = Instance.new("UITextSizeConstraint");
	["_Enviar"] = Instance.new("ImageButton");
	["_UICorner40"] = Instance.new("UICorner");
	["_ImageLabel1"] = Instance.new("ImageLabel");
	["_UIAspectRatioConstraint1"] = Instance.new("UIAspectRatioConstraint");
	["_hpx"] = Instance.new("TextLabel");
	["_movi"] = Instance.new("Frame");
	["_AtalhosManager"] = Instance.new("LocalScript");
	["_UICorner41"] = Instance.new("UICorner");
	["_ScrollingFrame1"] = Instance.new("ScrollingFrame");
	["_UIGridLayout4"] = Instance.new("UIGridLayout");
	["_UIPadding9"] = Instance.new("UIPadding");
	["_reverseButton"] = Instance.new("TextButton");
	["_LocalScript19"] = Instance.new("LocalScript");
	["_UICorner42"] = Instance.new("UICorner");
	["_tecla"] = Instance.new("TextBox");
	["_UITextSizeConstraint40"] = Instance.new("UITextSizeConstraint");
	["_UICorner43"] = Instance.new("UICorner");
	["_UITextSizeConstraint41"] = Instance.new("UITextSizeConstraint");
	["_UIStroke4"] = Instance.new("UIStroke");
	["_TextLabel17"] = Instance.new("TextLabel");
	["_clicktpButton"] = Instance.new("TextButton");
	["_LocalScript20"] = Instance.new("LocalScript");
	["_UICorner44"] = Instance.new("UICorner");
	["_keybutton8"] = Instance.new("TextBox");
	["_UITextSizeConstraint42"] = Instance.new("UITextSizeConstraint");
	["_UICorner45"] = Instance.new("UICorner");
	["_UITextSizeConstraint43"] = Instance.new("UITextSizeConstraint");
	["_TextLabel18"] = Instance.new("TextLabel");
	["_UIStroke5"] = Instance.new("UIStroke");
	["_EspButton"] = Instance.new("TextButton");
	["_LocalScript21"] = Instance.new("LocalScript");
	["_UICorner46"] = Instance.new("UICorner");
	["_keybutton9"] = Instance.new("TextBox");
	["_UITextSizeConstraint44"] = Instance.new("UITextSizeConstraint");
	["_UICorner47"] = Instance.new("UICorner");
	["_UITextSizeConstraint45"] = Instance.new("UITextSizeConstraint");
	["_UIStroke6"] = Instance.new("UIStroke");
	["_TextLabel19"] = Instance.new("TextLabel");
	["_NoclipButton"] = Instance.new("TextButton");
	["_LocalScript22"] = Instance.new("LocalScript");
	["_UITextSizeConstraint46"] = Instance.new("UITextSizeConstraint");
	["_UICorner48"] = Instance.new("UICorner");
	["_TextLabel20"] = Instance.new("TextLabel");
	["_UITextSizeConstraint47"] = Instance.new("UITextSizeConstraint");
	["_keybutton10"] = Instance.new("TextBox");
	["_UICorner49"] = Instance.new("UICorner");
	["_UITextSizeConstraint48"] = Instance.new("UITextSizeConstraint");
	["_UIStroke7"] = Instance.new("UIStroke");
	["_UICorner50"] = Instance.new("UICorner");
	["_FantasmaVerButton"] = Instance.new("TextButton");
	["_LocalScript23"] = Instance.new("LocalScript");
	["_UITextSizeConstraint49"] = Instance.new("UITextSizeConstraint");
	["_UICorner51"] = Instance.new("UICorner");
	["_TextLabel21"] = Instance.new("TextLabel");
	["_UITextSizeConstraint50"] = Instance.new("UITextSizeConstraint");
	["_keybutton11"] = Instance.new("TextBox");
	["_UICorner52"] = Instance.new("UICorner");
	["_UITextSizeConstraint51"] = Instance.new("UITextSizeConstraint");
	["_UIStroke8"] = Instance.new("UIStroke");
	["_VoarButton"] = Instance.new("TextButton");
	["_Fly"] = Instance.new("LocalScript");
	["_UITextSizeConstraint52"] = Instance.new("UITextSizeConstraint");
	["_UICorner53"] = Instance.new("UICorner");
	["_TextLabel22"] = Instance.new("TextLabel");
	["_UITextSizeConstraint53"] = Instance.new("UITextSizeConstraint");
	["_keybutton12"] = Instance.new("TextBox");
	["_UICorner54"] = Instance.new("UICorner");
	["_UITextSizeConstraint54"] = Instance.new("UITextSizeConstraint");
	["_UIStroke9"] = Instance.new("UIStroke");
	["_EmotesButton"] = Instance.new("TextButton");
	["_emotes"] = Instance.new("LocalScript");
	["_UITextSizeConstraint55"] = Instance.new("UITextSizeConstraint");
	["_UICorner55"] = Instance.new("UICorner");
	["_TextLabel23"] = Instance.new("TextLabel");
	["_UITextSizeConstraint56"] = Instance.new("UITextSizeConstraint");
	["_keybutton13"] = Instance.new("TextBox");
	["_UICorner56"] = Instance.new("UICorner");
	["_UITextSizeConstraint57"] = Instance.new("UITextSizeConstraint");
	["_UIStroke10"] = Instance.new("UIStroke");
	["_waterButton"] = Instance.new("TextButton");
	["_cliente"] = Instance.new("LocalScript");
	["_UITextSizeConstraint58"] = Instance.new("UITextSizeConstraint");
	["_UICorner57"] = Instance.new("UICorner");
	["_TextLabel24"] = Instance.new("TextLabel");
	["_UITextSizeConstraint59"] = Instance.new("UITextSizeConstraint");
	["_keybutton14"] = Instance.new("TextBox");
	["_UICorner58"] = Instance.new("UICorner");
	["_UITextSizeConstraint60"] = Instance.new("UITextSizeConstraint");
	["_UIStroke11"] = Instance.new("UIStroke");
	["_UIListLayout3"] = Instance.new("UIListLayout");
	["_ScrollingFrame2"] = Instance.new("ScrollingFrame");
	["_UIPadding10"] = Instance.new("UIPadding");
	["_RunButton"] = Instance.new("TextButton");
	["_LocalScript24"] = Instance.new("LocalScript");
	["_UITextSizeConstraint61"] = Instance.new("UITextSizeConstraint");
	["_UICorner59"] = Instance.new("UICorner");
	["_GirarButton"] = Instance.new("TextButton");
	["_LocalScript25"] = Instance.new("LocalScript");
	["_UITextSizeConstraint62"] = Instance.new("UITextSizeConstraint");
	["_UICorner60"] = Instance.new("UICorner");
	["_UICorner61"] = Instance.new("UICorner");
	["_UIGridLayout5"] = Instance.new("UIGridLayout");
	["_UIPadding11"] = Instance.new("UIPadding");
}

-- Properties:

Converted["_ScreenGui"].ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Converted["_ScreenGui"].ResetOnSpawn = false
Converted["_ScreenGui"].IgnoreGuiInset = true
Converted["_ScreenGui"].Enabled = true
local function getHPXGuiParent()
    if type(gethui) == "function" then
        local ok, parent = pcall(gethui)
        if ok and typeof(parent) == "Instance" then return parent end
    end
    local player = game:GetService("Players").LocalPlayer
    local playerGui = player and player:FindFirstChildOfClass("PlayerGui")
    if playerGui then return playerGui end
    return game:GetService("CoreGui")
end
local function attachHPXGui()
    local gui = Converted["_ScreenGui"]
    local parent = getHPXGuiParent()
    local ok = pcall(function() gui.Parent = parent end)
    if not ok or not gui.Parent then
        local player = game:GetService("Players").LocalPlayer
        local playerGui = player and player:FindFirstChildOfClass("PlayerGui")
        if playerGui then
            pcall(function() gui.Parent = playerGui end)
        end
    end
    if not gui.Parent then
        pcall(function() gui.Parent = game:GetService("CoreGui") end)
    end
    gui.Enabled = true
end
attachHPXGui()

Converted["_mainFrame"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_mainFrame"].BackgroundColor3 = Color3.fromRGB(10.000000353902578, 15.000000055879354, 30.00000011175871)
Converted["_mainFrame"].BorderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_mainFrame"].BorderSizePixel = 0
Converted["_mainFrame"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_mainFrame"].Size = UDim2.new(0.59353739, 0, 0.64943254, 0)
Converted["_mainFrame"].Name = "mainFrame"
Converted["_mainFrame"].Parent = Converted["_ScreenGui"]

Converted["_configUS"].BackgroundColor3 = Color3.fromRGB(24.000000469386578, 30.00000011175871, 45.00000111758709)
Converted["_configUS"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_configUS"].BorderSizePixel = 0
Converted["_configUS"].Position = UDim2.new(0.31099999, 0, 0.167999998, 0)
Converted["_configUS"].Size = UDim2.new(0.675999999, 0, 0.809000015, 0)
Converted["_configUS"].ZIndex = 10
Converted["_configUS"].Name = "configUS"
Converted["_configUS"].Parent = Converted["_mainFrame"]

Converted["_ImageLabel"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_ImageLabel"].BackgroundColor3 = Color3.fromRGB(40.00000141561031, 50.000000819563866, 75.00000312924385)
Converted["_ImageLabel"].BorderColor3 = Color3.fromRGB(140.00000685453415, 140.00000685453415, 160.00000566244125)
Converted["_ImageLabel"].BorderSizePixel = 4
Converted["_ImageLabel"].Position = UDim2.new(0.217463896, 0, 0.238652825, 0)
Converted["_ImageLabel"].Size = UDim2.new(0.366675138, 0, 0.397426426, 0)
Converted["_ImageLabel"].Parent = Converted["_configUS"]

Converted["_UICorner"].Parent = Converted["_ImageLabel"]

Converted["_UIStroke"].Parent = Converted["_ImageLabel"]

Converted["_username"].Font = Enum.Font.FredokaOne
Converted["_username"].Text = "player name"
Converted["_username"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_username"].TextScaled = true
Converted["_username"].TextSize = 16
Converted["_username"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_username"].TextWrapped = true
Converted["_username"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_username"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_username"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_username"].BackgroundTransparency = 1
Converted["_username"].BorderColor3 = Color3.fromRGB(255, 0, 0)
Converted["_username"].BorderSizePixel = 0
Converted["_username"].Position = UDim2.new(0.575257123, 0, 0.083886072, 0)
Converted["_username"].Size = UDim2.new(0.316955358, 0, 0.0669598356, 0)
Converted["_username"].Name = "username"
Converted["_username"].Parent = Converted["_configUS"]

Converted["_UITextSizeConstraint"].MaxTextSize = 16
Converted["_UITextSizeConstraint"].Parent = Converted["_username"]

Converted["_pingLabel"].Font = Enum.Font.FredokaOne
Converted["_pingLabel"].Text = "ping"
Converted["_pingLabel"].TextColor3 = Color3.fromRGB(0, 255, 0)
Converted["_pingLabel"].TextScaled = true
Converted["_pingLabel"].TextSize = 16
Converted["_pingLabel"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_pingLabel"].TextWrapped = true
Converted["_pingLabel"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_pingLabel"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_pingLabel"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_pingLabel"].BackgroundTransparency = 1
Converted["_pingLabel"].BorderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_pingLabel"].BorderSizePixel = 0
Converted["_pingLabel"].Position = UDim2.new(0.575257063, 0, 0.163886085, 0)
Converted["_pingLabel"].Size = UDim2.new(0.317712843, 0, 0.0669598356, 0)
Converted["_pingLabel"].Name = "pingLabel"
Converted["_pingLabel"].Parent = Converted["_configUS"]

Converted["_UITextSizeConstraint1"].MaxTextSize = 16
Converted["_UITextSizeConstraint1"].Parent = Converted["_pingLabel"]

Converted["_fpsLabel"].Font = Enum.Font.LuckiestGuy
Converted["_fpsLabel"].Text = "fps"
Converted["_fpsLabel"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_fpsLabel"].TextScaled = true
Converted["_fpsLabel"].TextSize = 16
Converted["_fpsLabel"].TextWrapped = true
Converted["_fpsLabel"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_fpsLabel"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_fpsLabel"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_fpsLabel"].BackgroundTransparency = 1
Converted["_fpsLabel"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_fpsLabel"].BorderSizePixel = 0
Converted["_fpsLabel"].Position = UDim2.new(0.575446486, 0, 0.243886128, 0)
Converted["_fpsLabel"].Size = UDim2.new(0.317334026, 0, 0.0670000091, 0)
Converted["_fpsLabel"].Name = "fpsLabel"
Converted["_fpsLabel"].Parent = Converted["_configUS"]

Converted["_UITextSizeConstraint2"].MaxTextSize = 16
Converted["_UITextSizeConstraint2"].Parent = Converted["_fpsLabel"]

Converted["_platformLabel"].Font = Enum.Font.FredokaOne
Converted["_platformLabel"].Text = "PLATAFORMA"
Converted["_platformLabel"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_platformLabel"].TextScaled = true
Converted["_platformLabel"].TextSize = 16
Converted["_platformLabel"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_platformLabel"].TextWrapped = true
Converted["_platformLabel"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_platformLabel"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_platformLabel"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_platformLabel"].BackgroundTransparency = 1
Converted["_platformLabel"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_platformLabel"].BorderSizePixel = 0
Converted["_platformLabel"].Position = UDim2.new(0.575257063, 0, 0.323886067, 0)
Converted["_platformLabel"].Size = UDim2.new(0.316955268, 0, 0.0669598356, 0)
Converted["_platformLabel"].Name = "platformLabel"
Converted["_platformLabel"].Parent = Converted["_configUS"]

Converted["_UITextSizeConstraint3"].MaxTextSize = 16
Converted["_UITextSizeConstraint3"].Parent = Converted["_platformLabel"]

Converted["_tecla H"].Font = Enum.Font.FredokaOne
Converted["_tecla H"].Text = "Atalho :   H"
Converted["_tecla H"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_tecla H"].TextScaled = true
Converted["_tecla H"].TextSize = 16
Converted["_tecla H"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_tecla H"].TextWrapped = true
Converted["_tecla H"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_tecla H"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_tecla H"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_tecla H"].BackgroundTransparency = 1
Converted["_tecla H"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_tecla H"].BorderSizePixel = 0
Converted["_tecla H"].Position = UDim2.new(0.575067699, 0, 0.40388611, 0)
Converted["_tecla H"].Size = UDim2.new(0.317334086, 0, 0.0669598356, 0)
Converted["_tecla H"].Name = "tecla H"
Converted["_tecla H"].Parent = Converted["_configUS"]

Converted["_UITextSizeConstraint4"].MaxTextSize = 16
Converted["_UITextSizeConstraint4"].Parent = Converted["_tecla H"]

Converted["_UICorner1"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner1"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner1"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner1"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner1"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner1"].Parent = Converted["_configUS"]

Converted["_Nota"].BackgroundColor3 = Color3.fromRGB(40.00000141561031, 50.000000819563866, 75.00000312924385)
Converted["_Nota"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Nota"].BorderSizePixel = 0
Converted["_Nota"].Position = UDim2.new(0.0341243856, 0, 0.46859014, 0)
Converted["_Nota"].Size = UDim2.new(0.946951687, 0, 0.504821122, 0)
Converted["_Nota"].Name = "Nota"
Converted["_Nota"].Parent = Converted["_configUS"]

Converted["_UIStroke1"].Parent = Converted["_Nota"]

Converted["_UICorner2"].Parent = Converted["_Nota"]

Converted["_TextLabel"].Font = Enum.Font.Unknown
Converted["_TextLabel"].Text = "Nota de atualizacao\n\n1 - NOVO CODIGO: Naoya, adicionado a aba Skills.\nPara usa-lo, ative o botao Naoya.\nCom o botao ativado, pressione R para usa-lo e alternar entre os boosters.\n\n2 - O Anti-Fling foi substituido pelo Noclip.\n\n3 - Fly: adicionados botoes para dispositivos moveis.\n\n4 - Painel de emotes atualizado junto com sistema de busca melhor dos emotes.\n\n5 - NOVOS CODIGOS: Bau, Andar na agua e PumpkinGun."
Converted["_TextLabel"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel"].TextScaled = true
Converted["_TextLabel"].TextSize = 14
Converted["_TextLabel"].TextWrapped = true
Converted["_TextLabel"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel"].TextYAlignment = Enum.TextYAlignment.Top
Converted["_TextLabel"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel"].BackgroundTransparency = 1
Converted["_TextLabel"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel"].BorderSizePixel = 0
Converted["_TextLabel"].Position = UDim2.new(6.61075674e-08, 0, 0, 0)
Converted["_TextLabel"].Size = UDim2.new(0.984836578, 0, 1.00000012, 0)
Converted["_TextLabel"].Parent = Converted["_Nota"]

Converted["_UIPadding"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding"].PaddingRight = UDim.new(0, 10)
Converted["_UIPadding"].PaddingTop = UDim.new(0, 10)
Converted["_UIPadding"].Parent = Converted["_TextLabel"]

Converted["_animações"].BackgroundColor3 = Color3.fromRGB(24.000000469386578, 30.00000011175871, 45.00000111758709)
Converted["_animações"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_animações"].BorderSizePixel = 0
Converted["_animações"].Position = UDim2.new(0.31099999, 0, 0.167999998, 0)
Converted["_animações"].Size = UDim2.new(0.675999999, 0, 0.809000015, 0)
Converted["_animações"].Visible = false
Converted["_animações"].Name = "animações"
Converted["_animações"].Parent = Converted["_mainFrame"]

Converted["_UICorner3"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner3"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner3"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner3"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner3"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner3"].Parent = Converted["_animações"]

Converted["_ScrollingFrame"].ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ScrollingFrame"].ScrollBarThickness = 0
Converted["_ScrollingFrame"].Active = true
Converted["_ScrollingFrame"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_ScrollingFrame"].BackgroundTransparency = 1
Converted["_ScrollingFrame"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ScrollingFrame"].BorderSizePixel = 0
Converted["_ScrollingFrame"].Position = UDim2.new(0, 0, -7.37125205e-08, 0)
Converted["_ScrollingFrame"].Size = UDim2.new(0.99000001, 0, 0.99000001, 0)
Converted["_ScrollingFrame"].Parent = Converted["_animações"]

Converted["_UIPadding1"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding1"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding1"].PaddingRight = UDim.new(0, 10)
Converted["_UIPadding1"].PaddingTop = UDim.new(0, 10)
Converted["_UIPadding1"].Parent = Converted["_ScrollingFrame"]

Converted["_UIGridLayout"].CellPadding = UDim2.new(0.0199999996, 0, 0.00999999978, 0)
Converted["_UIGridLayout"].CellSize = UDim2.new(0.49000001, 0, 0.0500000007, 0)
Converted["_UIGridLayout"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIGridLayout"].Parent = Converted["_ScrollingFrame"]

Converted["_Naoya"].Font = Enum.Font.FredokaOne
Converted["_Naoya"].Text = ""
Converted["_Naoya"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Naoya"].TextScaled = true
Converted["_Naoya"].TextSize = 25
Converted["_Naoya"].TextWrapped = true
Converted["_Naoya"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Naoya"].BackgroundColor3 = Color3.fromRGB(70.00000342726707, 81.00000277161598, 111.00000098347664)
Converted["_Naoya"].BorderColor3 = Color3.fromRGB(0, 170.0000050663948, 255)
Converted["_Naoya"].BorderSizePixel = 0
Converted["_Naoya"].Position = UDim2.new(0.0154919364, 0, 0, 0)
Converted["_Naoya"].Size = UDim2.new(0.286853015, 0, 0.114044294, 0)
Converted["_Naoya"].Name = "Naoya"
Converted["_Naoya"].Parent = Converted["_ScrollingFrame"]

Converted["_UICorner4"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner4"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner4"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner4"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner4"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner4"].Parent = Converted["_Naoya"]

Converted["_keybutton"].Font = Enum.Font.FredokaOne
Converted["_keybutton"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton"].PlaceholderText = "-"
Converted["_keybutton"].Text = ""
Converted["_keybutton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton"].TextScaled = true
Converted["_keybutton"].TextSize = 20
Converted["_keybutton"].TextWrapped = true
Converted["_keybutton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_keybutton"].BackgroundColor3 = Color3.fromRGB(45.00000111758709, 53.00000064074993, 72.00000330805779)
Converted["_keybutton"].BorderColor3 = Color3.fromRGB(0, 170.0000050663948, 255)
Converted["_keybutton"].BorderSizePixel = 0
Converted["_keybutton"].Position = UDim2.new(0.800000012, 0, 0.5, 0)
Converted["_keybutton"].Size = UDim2.new(0.180999994, 0, 0.755999982, 0)
Converted["_keybutton"].Name = "keybutton"
Converted["_keybutton"].Parent = Converted["_Naoya"]

Converted["_UITextSizeConstraint5"].MaxTextSize = 20
Converted["_UITextSizeConstraint5"].Parent = Converted["_keybutton"]

Converted["_UICorner5"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner5"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner5"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner5"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner5"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner5"].Parent = Converted["_keybutton"]

Converted["_UITextSizeConstraint6"].MaxTextSize = 25
Converted["_UITextSizeConstraint6"].Parent = Converted["_Naoya"]

Converted["_UIStroke2"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke2"].Thickness = 2
Converted["_UIStroke2"].Parent = Converted["_Naoya"]

Converted["_TextLabel1"].Font = Enum.Font.FredokaOne
Converted["_TextLabel1"].Text = "Naoya"
Converted["_TextLabel1"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel1"].TextScaled = true
Converted["_TextLabel1"].TextSize = 14
Converted["_TextLabel1"].TextWrapped = true
Converted["_TextLabel1"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel1"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel1"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel1"].BackgroundTransparency = 1
Converted["_TextLabel1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel1"].BorderSizePixel = 0
Converted["_TextLabel1"].Position = UDim2.new(0.200000003, 0, 0.5, 0)
Converted["_TextLabel1"].Size = UDim2.new(0.32100001, 0, 1, 0)
Converted["_TextLabel1"].Parent = Converted["_Naoya"]

Converted["_voxUp"].BackgroundColor3 = Color3.fromRGB(24.000000469386578, 30.00000011175871, 45.00000111758709)
Converted["_voxUp"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_voxUp"].BorderSizePixel = 0
Converted["_voxUp"].Position = UDim2.new(0.31099999, 0, 0.167999998, 0)
Converted["_voxUp"].Size = UDim2.new(0.675999999, 0, 0.809000015, 0)
Converted["_voxUp"].Visible = false
Converted["_voxUp"].Name = "voxUp"
Converted["_voxUp"].Parent = Converted["_mainFrame"]

Converted["_UICorner6"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner6"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner6"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner6"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner6"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner6"].Parent = Converted["_voxUp"]

Converted["_UIPadding2"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding2"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding2"].PaddingRight = UDim.new(0, 10)
Converted["_UIPadding2"].PaddingTop = UDim.new(0, 10)
Converted["_UIPadding2"].Parent = Converted["_voxUp"]

Converted["_RoVibes"].ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
Converted["_RoVibes"].ScrollBarThickness = 0
Converted["_RoVibes"].Active = true
Converted["_RoVibes"].BackgroundColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_RoVibes"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_RoVibes"].BorderSizePixel = 0
Converted["_RoVibes"].LayoutOrder = 2
Converted["_RoVibes"].Position = UDim2.new(-1.30557595e-07, 0, 0.141406626, 0)
Converted["_RoVibes"].Size = UDim2.new(1.00000024, 0, 0.730746746, 0)
Converted["_RoVibes"].Name = "RoVibes"
Converted["_RoVibes"].Parent = Converted["_voxUp"]

Converted["_UICorner7"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner7"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner7"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner7"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner7"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner7"].Parent = Converted["_RoVibes"]

Converted["_GrimoryButton"].Font = Enum.Font.FredokaOne
Converted["_GrimoryButton"].Text = ""
Converted["_GrimoryButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_GrimoryButton"].TextScaled = true
Converted["_GrimoryButton"].TextSize = 14
Converted["_GrimoryButton"].TextWrapped = true
Converted["_GrimoryButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_GrimoryButton"].BackgroundColor3 = Color3.fromRGB(78.00000295042992, 91.00000217556953, 124.00000780820847)
Converted["_GrimoryButton"].BorderColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_GrimoryButton"].BorderSizePixel = 0
Converted["_GrimoryButton"].Position = UDim2.new(0.538863838, 0, 0.148967803, 0)
Converted["_GrimoryButton"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_GrimoryButton"].Name = "GrimoryButton"
Converted["_GrimoryButton"].Parent = Converted["_RoVibes"]

Converted["_UITextSizeConstraint7"].MaxTextSize = 20
Converted["_UITextSizeConstraint7"].Parent = Converted["_GrimoryButton"]

Converted["_UICorner8"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner8"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner8"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner8"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner8"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner8"].Parent = Converted["_GrimoryButton"]

Converted["_TextLabel2"].Font = Enum.Font.FredokaOne
Converted["_TextLabel2"].Text = "Grimorio"
Converted["_TextLabel2"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel2"].TextScaled = true
Converted["_TextLabel2"].TextSize = 14
Converted["_TextLabel2"].TextWrapped = true
Converted["_TextLabel2"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel2"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel2"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel2"].BackgroundTransparency = 1
Converted["_TextLabel2"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel2"].BorderSizePixel = 0
Converted["_TextLabel2"].Position = UDim2.new(0.280895472, 0, 0.49999997, 0)
Converted["_TextLabel2"].Size = UDim2.new(0.482790887, 0, 0.99999994, 0)
Converted["_TextLabel2"].Parent = Converted["_GrimoryButton"]

Converted["_UITextSizeConstraint8"].MaxTextSize = 30
Converted["_UITextSizeConstraint8"].Parent = Converted["_TextLabel2"]

Converted["_keybutton1"].Font = Enum.Font.FredokaOne
Converted["_keybutton1"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton1"].PlaceholderText = "-"
Converted["_keybutton1"].Text = ""
Converted["_keybutton1"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton1"].TextScaled = true
Converted["_keybutton1"].TextSize = 15
Converted["_keybutton1"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton1"].TextWrapped = true
Converted["_keybutton1"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_keybutton1"].BackgroundColor3 = Color3.fromRGB(45.00000111758709, 53.000004440546036, 72.00000330805779)
Converted["_keybutton1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_keybutton1"].BorderSizePixel = 0
Converted["_keybutton1"].Position = UDim2.new(0.850000024, 0, 0.5, 0)
Converted["_keybutton1"].Size = UDim2.new(0.180663973, 0, 0.756362855, 0)
Converted["_keybutton1"].Name = "keybutton"
Converted["_keybutton1"].Parent = Converted["_GrimoryButton"]

Converted["_UICorner9"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner9"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner9"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner9"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner9"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner9"].Parent = Converted["_keybutton1"]

Converted["_UITextSizeConstraint9"].MaxTextSize = 15
Converted["_UITextSizeConstraint9"].Parent = Converted["_keybutton1"]

Converted["_UIGridLayout1"].CellPadding = UDim2.new(0.0199999996, 0, 0.0199999996, 0)
Converted["_UIGridLayout1"].CellSize = UDim2.new(0.49000001, 0, 0.0599999987, 0)
Converted["_UIGridLayout1"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIGridLayout1"].Parent = Converted["_RoVibes"]

Converted["_UIPadding3"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding3"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding3"].PaddingRight = UDim.new(0, 10)
Converted["_UIPadding3"].PaddingTop = UDim.new(0, 10)
Converted["_UIPadding3"].Parent = Converted["_RoVibes"]

Converted["_CandyButton"].Font = Enum.Font.FredokaOne
Converted["_CandyButton"].Text = ""
Converted["_CandyButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CandyButton"].TextScaled = true
Converted["_CandyButton"].TextSize = 14
Converted["_CandyButton"].TextWrapped = true
Converted["_CandyButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CandyButton"].BackgroundColor3 = Color3.fromRGB(78.00000295042992, 91.00000217556953, 124.00000780820847)
Converted["_CandyButton"].BorderColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_CandyButton"].BorderSizePixel = 0
Converted["_CandyButton"].Position = UDim2.new(0.538863838, 0, 0.148967803, 0)
Converted["_CandyButton"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_CandyButton"].Name = "CandyButton"
Converted["_CandyButton"].Parent = Converted["_RoVibes"]

Converted["_UITextSizeConstraint10"].MaxTextSize = 20
Converted["_UITextSizeConstraint10"].Parent = Converted["_CandyButton"]

Converted["_UICorner10"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner10"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner10"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner10"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner10"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner10"].Parent = Converted["_CandyButton"]

Converted["_TextLabel3"].Font = Enum.Font.FredokaOne
Converted["_TextLabel3"].Text = "Candy"
Converted["_TextLabel3"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel3"].TextScaled = true
Converted["_TextLabel3"].TextSize = 14
Converted["_TextLabel3"].TextWrapped = true
Converted["_TextLabel3"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel3"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel3"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel3"].BackgroundTransparency = 1
Converted["_TextLabel3"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel3"].BorderSizePixel = 0
Converted["_TextLabel3"].Position = UDim2.new(0.200000003, 0, 0.5, 0)
Converted["_TextLabel3"].Size = UDim2.new(0.32100001, 0, 1, 0)
Converted["_TextLabel3"].Parent = Converted["_CandyButton"]

Converted["_UITextSizeConstraint11"].MaxTextSize = 30
Converted["_UITextSizeConstraint11"].Parent = Converted["_TextLabel3"]

Converted["_keybutton2"].Font = Enum.Font.FredokaOne
Converted["_keybutton2"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton2"].PlaceholderText = "-"
Converted["_keybutton2"].Text = ""
Converted["_keybutton2"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton2"].TextScaled = true
Converted["_keybutton2"].TextSize = 15
Converted["_keybutton2"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton2"].TextWrapped = true
Converted["_keybutton2"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_keybutton2"].BackgroundColor3 = Color3.fromRGB(45.00000111758709, 53.000004440546036, 72.00000330805779)
Converted["_keybutton2"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_keybutton2"].BorderSizePixel = 0
Converted["_keybutton2"].Position = UDim2.new(0.850000024, 0, 0.5, 0)
Converted["_keybutton2"].Size = UDim2.new(0.180663973, 0, 0.756362855, 0)
Converted["_keybutton2"].Name = "keybutton"
Converted["_keybutton2"].Parent = Converted["_CandyButton"]

Converted["_UICorner11"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner11"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner11"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner11"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner11"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner11"].Parent = Converted["_keybutton2"]

Converted["_UITextSizeConstraint12"].MaxTextSize = 15
Converted["_UITextSizeConstraint12"].Parent = Converted["_keybutton2"]

Converted["_BoneButton"].Font = Enum.Font.FredokaOne
Converted["_BoneButton"].Text = ""
Converted["_BoneButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_BoneButton"].TextScaled = true
Converted["_BoneButton"].TextSize = 14
Converted["_BoneButton"].TextWrapped = true
Converted["_BoneButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_BoneButton"].BackgroundColor3 = Color3.fromRGB(78.00000295042992, 91.00000217556953, 124.00000780820847)
Converted["_BoneButton"].BorderColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_BoneButton"].BorderSizePixel = 0
Converted["_BoneButton"].Position = UDim2.new(0.538863838, 0, 0.148967803, 0)
Converted["_BoneButton"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_BoneButton"].Name = "BoneButton"
Converted["_BoneButton"].Parent = Converted["_RoVibes"]

Converted["_UITextSizeConstraint13"].MaxTextSize = 20
Converted["_UITextSizeConstraint13"].Parent = Converted["_BoneButton"]

Converted["_UICorner12"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner12"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner12"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner12"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner12"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner12"].Parent = Converted["_BoneButton"]

Converted["_TextLabel4"].Font = Enum.Font.FredokaOne
Converted["_TextLabel4"].Text = "Osso"
Converted["_TextLabel4"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel4"].TextScaled = true
Converted["_TextLabel4"].TextSize = 14
Converted["_TextLabel4"].TextWrapped = true
Converted["_TextLabel4"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel4"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel4"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel4"].BackgroundTransparency = 1
Converted["_TextLabel4"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel4"].BorderSizePixel = 0
Converted["_TextLabel4"].Position = UDim2.new(0.280895472, 0, 0.49999997, 0)
Converted["_TextLabel4"].Size = UDim2.new(0.482790887, 0, 0.99999994, 0)
Converted["_TextLabel4"].Parent = Converted["_BoneButton"]

Converted["_UITextSizeConstraint14"].MaxTextSize = 30
Converted["_UITextSizeConstraint14"].Parent = Converted["_TextLabel4"]

Converted["_keybutton3"].Font = Enum.Font.FredokaOne
Converted["_keybutton3"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton3"].PlaceholderText = "-"
Converted["_keybutton3"].Text = ""
Converted["_keybutton3"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton3"].TextScaled = true
Converted["_keybutton3"].TextSize = 15
Converted["_keybutton3"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton3"].TextWrapped = true
Converted["_keybutton3"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_keybutton3"].BackgroundColor3 = Color3.fromRGB(45.00000111758709, 53.000004440546036, 72.00000330805779)
Converted["_keybutton3"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_keybutton3"].BorderSizePixel = 0
Converted["_keybutton3"].Position = UDim2.new(0.850000024, 0, 0.5, 0)
Converted["_keybutton3"].Size = UDim2.new(0.180663973, 0, 0.756362855, 0)
Converted["_keybutton3"].Name = "keybutton"
Converted["_keybutton3"].Parent = Converted["_BoneButton"]

Converted["_UICorner13"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner13"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner13"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner13"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner13"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner13"].Parent = Converted["_keybutton3"]

Converted["_UITextSizeConstraint15"].MaxTextSize = 15
Converted["_UITextSizeConstraint15"].Parent = Converted["_keybutton3"]

Converted["_LoboButton"].Font = Enum.Font.FredokaOne
Converted["_LoboButton"].Text = ""
Converted["_LoboButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_LoboButton"].TextScaled = true
Converted["_LoboButton"].TextSize = 14
Converted["_LoboButton"].TextWrapped = true
Converted["_LoboButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_LoboButton"].BackgroundColor3 = Color3.fromRGB(78.00000295042992, 91.00000217556953, 124.00000780820847)
Converted["_LoboButton"].BorderColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_LoboButton"].BorderSizePixel = 0
Converted["_LoboButton"].Position = UDim2.new(0.538863838, 0, 0.148967803, 0)
Converted["_LoboButton"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_LoboButton"].Name = "LoboButton"
Converted["_LoboButton"].Parent = Converted["_RoVibes"]

Converted["_UITextSizeConstraint16"].MaxTextSize = 20
Converted["_UITextSizeConstraint16"].Parent = Converted["_LoboButton"]

Converted["_UICorner14"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner14"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner14"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner14"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner14"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner14"].Parent = Converted["_LoboButton"]

Converted["_TextLabel5"].Font = Enum.Font.FredokaOne
Converted["_TextLabel5"].Text = "Lobo"
Converted["_TextLabel5"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel5"].TextScaled = true
Converted["_TextLabel5"].TextSize = 14
Converted["_TextLabel5"].TextWrapped = true
Converted["_TextLabel5"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel5"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel5"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel5"].BackgroundTransparency = 1
Converted["_TextLabel5"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel5"].BorderSizePixel = 0
Converted["_TextLabel5"].Position = UDim2.new(0.280895472, 0, 0.49999997, 0)
Converted["_TextLabel5"].Size = UDim2.new(0.482790887, 0, 0.99999994, 0)
Converted["_TextLabel5"].Parent = Converted["_LoboButton"]

Converted["_UITextSizeConstraint17"].MaxTextSize = 30
Converted["_UITextSizeConstraint17"].Parent = Converted["_TextLabel5"]

Converted["_keybutton4"].Font = Enum.Font.FredokaOne
Converted["_keybutton4"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton4"].PlaceholderText = "-"
Converted["_keybutton4"].Text = ""
Converted["_keybutton4"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton4"].TextScaled = true
Converted["_keybutton4"].TextSize = 15
Converted["_keybutton4"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton4"].TextWrapped = true
Converted["_keybutton4"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_keybutton4"].BackgroundColor3 = Color3.fromRGB(45.00000111758709, 53.000004440546036, 72.00000330805779)
Converted["_keybutton4"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_keybutton4"].BorderSizePixel = 0
Converted["_keybutton4"].Position = UDim2.new(0.850000024, 0, 0.5, 0)
Converted["_keybutton4"].Size = UDim2.new(0.180663973, 0, 0.756362855, 0)
Converted["_keybutton4"].Name = "keybutton"
Converted["_keybutton4"].Parent = Converted["_LoboButton"]

Converted["_UICorner15"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner15"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner15"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner15"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner15"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner15"].Parent = Converted["_keybutton4"]

Converted["_UITextSizeConstraint18"].MaxTextSize = 15
Converted["_UITextSizeConstraint18"].Parent = Converted["_keybutton4"]

Converted["_LuckButton"].Font = Enum.Font.FredokaOne
Converted["_LuckButton"].Text = ""
Converted["_LuckButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_LuckButton"].TextScaled = true
Converted["_LuckButton"].TextSize = 14
Converted["_LuckButton"].TextWrapped = true
Converted["_LuckButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_LuckButton"].BackgroundColor3 = Color3.fromRGB(78.00000295042992, 91.00000217556953, 124.00000780820847)
Converted["_LuckButton"].BorderColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_LuckButton"].BorderSizePixel = 0
Converted["_LuckButton"].Position = UDim2.new(0.538863838, 0, 0.148967803, 0)
Converted["_LuckButton"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_LuckButton"].Name = "LuckButton"
Converted["_LuckButton"].Parent = Converted["_RoVibes"]

Converted["_UITextSizeConstraint19"].MaxTextSize = 20
Converted["_UITextSizeConstraint19"].Parent = Converted["_LuckButton"]

Converted["_UICorner16"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner16"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner16"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner16"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner16"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner16"].Parent = Converted["_LuckButton"]

Converted["_TextLabel6"].Font = Enum.Font.FredokaOne
Converted["_TextLabel6"].Text = "Luck block"
Converted["_TextLabel6"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel6"].TextScaled = true
Converted["_TextLabel6"].TextSize = 14
Converted["_TextLabel6"].TextWrapped = true
Converted["_TextLabel6"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel6"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel6"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel6"].BackgroundTransparency = 1
Converted["_TextLabel6"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel6"].BorderSizePixel = 0
Converted["_TextLabel6"].Position = UDim2.new(0.317252457, 0, 0.499999911, 0)
Converted["_TextLabel6"].Size = UDim2.new(0.555504918, 0, 0.999999821, 0)
Converted["_TextLabel6"].Parent = Converted["_LuckButton"]

Converted["_UITextSizeConstraint20"].MaxTextSize = 30
Converted["_UITextSizeConstraint20"].Parent = Converted["_TextLabel6"]

Converted["_keybutton5"].Font = Enum.Font.FredokaOne
Converted["_keybutton5"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton5"].PlaceholderText = "-"
Converted["_keybutton5"].Text = ""
Converted["_keybutton5"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton5"].TextScaled = true
Converted["_keybutton5"].TextSize = 15
Converted["_keybutton5"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton5"].TextWrapped = true
Converted["_keybutton5"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_keybutton5"].BackgroundColor3 = Color3.fromRGB(45.00000111758709, 53.000004440546036, 72.00000330805779)
Converted["_keybutton5"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_keybutton5"].BorderSizePixel = 0
Converted["_keybutton5"].Position = UDim2.new(0.850000024, 0, 0.5, 0)
Converted["_keybutton5"].Size = UDim2.new(0.180663973, 0, 0.756362855, 0)
Converted["_keybutton5"].Name = "keybutton"
Converted["_keybutton5"].Parent = Converted["_LuckButton"]

Converted["_UICorner17"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner17"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner17"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner17"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner17"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner17"].Parent = Converted["_keybutton5"]

Converted["_UITextSizeConstraint21"].MaxTextSize = 15
Converted["_UITextSizeConstraint21"].Parent = Converted["_keybutton5"]

Converted["_chestButton"].Font = Enum.Font.FredokaOne
Converted["_chestButton"].Text = ""
Converted["_chestButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_chestButton"].TextScaled = true
Converted["_chestButton"].TextSize = 14
Converted["_chestButton"].TextWrapped = true
Converted["_chestButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_chestButton"].BackgroundColor3 = Color3.fromRGB(78.00000295042992, 91.00000217556953, 124.00000780820847)
Converted["_chestButton"].BorderColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_chestButton"].BorderSizePixel = 0
Converted["_chestButton"].Position = UDim2.new(0.538863838, 0, 0.148967803, 0)
Converted["_chestButton"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_chestButton"].Name = "chestButton"
Converted["_chestButton"].Parent = Converted["_RoVibes"]

Converted["_UITextSizeConstraint22"].MaxTextSize = 20
Converted["_UITextSizeConstraint22"].Parent = Converted["_chestButton"]

Converted["_UICorner18"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner18"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner18"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner18"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner18"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner18"].Parent = Converted["_chestButton"]

Converted["_TextLabel7"].Font = Enum.Font.FredokaOne
Converted["_TextLabel7"].Text = "Bau"
Converted["_TextLabel7"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel7"].TextScaled = true
Converted["_TextLabel7"].TextSize = 14
Converted["_TextLabel7"].TextWrapped = true
Converted["_TextLabel7"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel7"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel7"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel7"].BackgroundTransparency = 1
Converted["_TextLabel7"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel7"].BorderSizePixel = 0
Converted["_TextLabel7"].Position = UDim2.new(0.317252457, 0, 0.499999911, 0)
Converted["_TextLabel7"].Size = UDim2.new(0.555504918, 0, 0.999999821, 0)
Converted["_TextLabel7"].Parent = Converted["_chestButton"]

Converted["_UITextSizeConstraint23"].MaxTextSize = 30
Converted["_UITextSizeConstraint23"].Parent = Converted["_TextLabel7"]

Converted["_keybutton6"].Font = Enum.Font.FredokaOne
Converted["_keybutton6"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton6"].PlaceholderText = "-"
Converted["_keybutton6"].Text = ""
Converted["_keybutton6"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton6"].TextScaled = true
Converted["_keybutton6"].TextSize = 15
Converted["_keybutton6"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton6"].TextWrapped = true
Converted["_keybutton6"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_keybutton6"].BackgroundColor3 = Color3.fromRGB(45.00000111758709, 53.000004440546036, 72.00000330805779)
Converted["_keybutton6"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_keybutton6"].BorderSizePixel = 0
Converted["_keybutton6"].Position = UDim2.new(0.850000024, 0, 0.5, 0)
Converted["_keybutton6"].Size = UDim2.new(0.180663973, 0, 0.756362855, 0)
Converted["_keybutton6"].Name = "keybutton"
Converted["_keybutton6"].Parent = Converted["_chestButton"]

Converted["_UICorner19"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner19"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner19"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner19"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner19"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner19"].Parent = Converted["_keybutton6"]

Converted["_UITextSizeConstraint24"].MaxTextSize = 15
Converted["_UITextSizeConstraint24"].Parent = Converted["_keybutton6"]

Converted["_PumpkinGunButton"].Font = Enum.Font.FredokaOne
Converted["_PumpkinGunButton"].Text = ""
Converted["_PumpkinGunButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_PumpkinGunButton"].TextScaled = true
Converted["_PumpkinGunButton"].TextSize = 14
Converted["_PumpkinGunButton"].TextWrapped = true
Converted["_PumpkinGunButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_PumpkinGunButton"].BackgroundColor3 = Color3.fromRGB(78.00000295042992, 91.00000217556953, 124.00000780820847)
Converted["_PumpkinGunButton"].BorderColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_PumpkinGunButton"].BorderSizePixel = 0
Converted["_PumpkinGunButton"].Position = UDim2.new(0.538863838, 0, 0.148967803, 0)
Converted["_PumpkinGunButton"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_PumpkinGunButton"].Name = "PumpkinGunButton"
Converted["_PumpkinGunButton"].Parent = Converted["_RoVibes"]

Converted["_UITextSizeConstraint25"].MaxTextSize = 20
Converted["_UITextSizeConstraint25"].Parent = Converted["_PumpkinGunButton"]

Converted["_UICorner20"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner20"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner20"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner20"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner20"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner20"].Parent = Converted["_PumpkinGunButton"]

Converted["_TextLabel8"].Font = Enum.Font.FredokaOne
Converted["_TextLabel8"].Text = "PumpkinGun"
Converted["_TextLabel8"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel8"].TextScaled = true
Converted["_TextLabel8"].TextSize = 14
Converted["_TextLabel8"].TextWrapped = true
Converted["_TextLabel8"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel8"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel8"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel8"].BackgroundTransparency = 1
Converted["_TextLabel8"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel8"].BorderSizePixel = 0
Converted["_TextLabel8"].Position = UDim2.new(0.317252457, 0, 0.499999911, 0)
Converted["_TextLabel8"].Size = UDim2.new(0.555504918, 0, 0.999999821, 0)
Converted["_TextLabel8"].Parent = Converted["_PumpkinGunButton"]

Converted["_UITextSizeConstraint26"].MaxTextSize = 30
Converted["_UITextSizeConstraint26"].Parent = Converted["_TextLabel8"]

Converted["_keybutton7"].Font = Enum.Font.FredokaOne
Converted["_keybutton7"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton7"].PlaceholderText = "-"
Converted["_keybutton7"].Text = ""
Converted["_keybutton7"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton7"].TextScaled = true
Converted["_keybutton7"].TextSize = 15
Converted["_keybutton7"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton7"].TextWrapped = true
Converted["_keybutton7"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_keybutton7"].BackgroundColor3 = Color3.fromRGB(45.00000111758709, 53.000004440546036, 72.00000330805779)
Converted["_keybutton7"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_keybutton7"].BorderSizePixel = 0
Converted["_keybutton7"].Position = UDim2.new(0.850000024, 0, 0.5, 0)
Converted["_keybutton7"].Size = UDim2.new(0.180663973, 0, 0.756362855, 0)
Converted["_keybutton7"].Name = "keybutton"
Converted["_keybutton7"].Parent = Converted["_PumpkinGunButton"]

Converted["_UICorner21"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner21"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner21"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner21"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner21"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner21"].Parent = Converted["_keybutton7"]

Converted["_UITextSizeConstraint27"].MaxTextSize = 15
Converted["_UITextSizeConstraint27"].Parent = Converted["_keybutton7"]

Converted["_UIListLayout"].Padding = UDim.new(0.00999999978, 0)
Converted["_UIListLayout"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIListLayout"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout"].Parent = Converted["_voxUp"]

Converted["_TextLabel9"].Font = Enum.Font.FredokaOne
Converted["_TextLabel9"].Text = "Ro-Vibes"
Converted["_TextLabel9"].TextColor3 = Color3.fromRGB(37.00000159442425, 98.00000175833702, 234.00000125169754)
Converted["_TextLabel9"].TextScaled = true
Converted["_TextLabel9"].TextSize = 14
Converted["_TextLabel9"].TextWrapped = true
Converted["_TextLabel9"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel9"].BackgroundTransparency = 1
Converted["_TextLabel9"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel9"].BorderSizePixel = 0
Converted["_TextLabel9"].LayoutOrder = 1
Converted["_TextLabel9"].Size = UDim2.new(0.464120686, 0, 0.131406635, 0)
Converted["_TextLabel9"].Parent = Converted["_voxUp"]

Converted["_TextLabel10"].Font = Enum.Font.FredokaOne
Converted["_TextLabel10"].Text = "Em breve"
Converted["_TextLabel10"].TextColor3 = Color3.fromRGB(37.00000159442425, 98.00000175833702, 234.00000125169754)
Converted["_TextLabel10"].TextScaled = true
Converted["_TextLabel10"].TextSize = 14
Converted["_TextLabel10"].TextWrapped = true
Converted["_TextLabel10"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel10"].BackgroundTransparency = 1
Converted["_TextLabel10"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel10"].BorderSizePixel = 0
Converted["_TextLabel10"].LayoutOrder = 3
Converted["_TextLabel10"].Position = UDim2.new(0.265800655, 0, 0.804895937, 0)
Converted["_TextLabel10"].Size = UDim2.new(0.464120686, 0, 0.131406635, 0)
Converted["_TextLabel10"].Parent = Converted["_voxUp"]

Converted["_stalker"].BackgroundColor3 = Color3.fromRGB(24.000000469386578, 30.00000011175871, 45.00000111758709)
Converted["_stalker"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_stalker"].BorderSizePixel = 0
Converted["_stalker"].Position = UDim2.new(0.31099999, 0, 0.167999998, 0)
Converted["_stalker"].Size = UDim2.new(0.675999999, 0, 0.809000015, 0)
Converted["_stalker"].Visible = false
Converted["_stalker"].Name = "stalker"
Converted["_stalker"].Parent = Converted["_mainFrame"]

Converted["_SeachBox"].ClearTextOnFocus = false
Converted["_SeachBox"].Font = Enum.Font.FredokaOne
Converted["_SeachBox"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_SeachBox"].PlaceholderText = "🔍 Procurar jogador"
Converted["_SeachBox"].Text = ""
Converted["_SeachBox"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_SeachBox"].TextScaled = true
Converted["_SeachBox"].TextSize = 20
Converted["_SeachBox"].TextWrapped = true
Converted["_SeachBox"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_SeachBox"].BackgroundColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_SeachBox"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_SeachBox"].BorderSizePixel = 0
Converted["_SeachBox"].Position = UDim2.new(0.499020159, 0, 0.465086609, 0)
Converted["_SeachBox"].Size = UDim2.new(0.962783277, 0, 0.0751087666, 0)
Converted["_SeachBox"].Name = "SeachBox"
Converted["_SeachBox"].Parent = Converted["_stalker"]

Converted["_UITextSizeConstraint28"].MaxTextSize = 20
Converted["_UITextSizeConstraint28"].Parent = Converted["_SeachBox"]

Converted["_UICorner22"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner22"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner22"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner22"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner22"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner22"].Parent = Converted["_SeachBox"]

Converted["_UICorner23"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner23"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner23"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner23"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner23"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner23"].Parent = Converted["_stalker"]

Converted["_Cmds"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Cmds"].BackgroundTransparency = 1
Converted["_Cmds"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Cmds"].BorderSizePixel = 0
Converted["_Cmds"].Position = UDim2.new(3.880603e-07, 0, 0.000849637319, 0)
Converted["_Cmds"].Size = UDim2.new(0.99999994, 0, 0.426682591, 0)
Converted["_Cmds"].Name = "Cmds"
Converted["_Cmds"].Parent = Converted["_stalker"]

Converted["_verButton"].Font = Enum.Font.FredokaOne
Converted["_verButton"].Text = "Ver"
Converted["_verButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_verButton"].TextScaled = true
Converted["_verButton"].TextSize = 20
Converted["_verButton"].TextWrapped = true
Converted["_verButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_verButton"].BackgroundColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_verButton"].BorderColor3 = Color3.fromRGB(140.00000685453415, 140.00000685453415, 160.00000566244125)
Converted["_verButton"].BorderSizePixel = 4
Converted["_verButton"].Position = UDim2.new(1.14738882, 0, 0.593997657, 0)
Converted["_verButton"].Size = UDim2.new(0.287284046, 0, 0.17749913, 0)
Converted["_verButton"].Name = "verButton"
Converted["_verButton"].Parent = Converted["_Cmds"]

Converted["_UICorner24"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner24"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner24"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner24"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner24"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner24"].Parent = Converted["_verButton"]

Converted["_UITextSizeConstraint29"].MaxTextSize = 20
Converted["_UITextSizeConstraint29"].Parent = Converted["_verButton"]

Converted["_syncButton"].Font = Enum.Font.FredokaOne
Converted["_syncButton"].Text = "sync emote"
Converted["_syncButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_syncButton"].TextScaled = true
Converted["_syncButton"].TextSize = 10
Converted["_syncButton"].TextWrapped = true
Converted["_syncButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_syncButton"].BackgroundColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_syncButton"].BorderColor3 = Color3.fromRGB(140.00000685453415, 140.00000685453415, 160.00000566244125)
Converted["_syncButton"].BorderSizePixel = 4
Converted["_syncButton"].Position = UDim2.new(1.18295968, 0, 0.755136311, 0)
Converted["_syncButton"].Size = UDim2.new(0.287284046, 0, 0.17749913, 0)
Converted["_syncButton"].Name = "syncButton"
Converted["_syncButton"].Parent = Converted["_Cmds"]

Converted["_UICorner25"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner25"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner25"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner25"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner25"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner25"].Parent = Converted["_syncButton"]

Converted["_UITextSizeConstraint30"].MaxTextSize = 20
Converted["_UITextSizeConstraint30"].Parent = Converted["_syncButton"]

Converted["_TpButton"].Font = Enum.Font.FredokaOne
Converted["_TpButton"].Text = "TP"
Converted["_TpButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TpButton"].TextScaled = true
Converted["_TpButton"].TextSize = 20
Converted["_TpButton"].TextWrapped = true
Converted["_TpButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TpButton"].BackgroundColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_TpButton"].BorderColor3 = Color3.fromRGB(140.00000685453415, 140.00000685453415, 160.00000566244125)
Converted["_TpButton"].BorderSizePixel = 4
Converted["_TpButton"].Position = UDim2.new(1.14738882, 0, 0.875990391, 0)
Converted["_TpButton"].Size = UDim2.new(0.287284046, 0, 0.17749913, 0)
Converted["_TpButton"].Name = "TpButton"
Converted["_TpButton"].Parent = Converted["_Cmds"]

Converted["_UICorner26"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner26"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner26"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner26"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner26"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner26"].Parent = Converted["_TpButton"]

Converted["_UITextSizeConstraint31"].MaxTextSize = 20
Converted["_UITextSizeConstraint31"].Parent = Converted["_TpButton"]

Converted["_UIGridLayout2"].CellPadding = UDim2.new(0.00999999978, 0, 0.0199999996, 0)
Converted["_UIGridLayout2"].CellSize = UDim2.new(0.241999999, 0, 0.200000003, 0)
Converted["_UIGridLayout2"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIGridLayout2"].Parent = Converted["_Cmds"]

Converted["_carinhoButton"].Font = Enum.Font.FredokaOne
Converted["_carinhoButton"].Text = "Carinho"
Converted["_carinhoButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_carinhoButton"].TextScaled = true
Converted["_carinhoButton"].TextSize = 20
Converted["_carinhoButton"].TextWrapped = true
Converted["_carinhoButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_carinhoButton"].BackgroundColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_carinhoButton"].BorderColor3 = Color3.fromRGB(140.00000685453415, 140.00000685453415, 160.00000566244125)
Converted["_carinhoButton"].BorderSizePixel = 4
Converted["_carinhoButton"].Position = UDim2.new(1.14738882, 0, 0.593997657, 0)
Converted["_carinhoButton"].Size = UDim2.new(0.287284046, 0, 0.17749913, 0)
Converted["_carinhoButton"].Name = "carinhoButton"
Converted["_carinhoButton"].Parent = Converted["_Cmds"]

Converted["_UICorner27"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner27"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner27"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner27"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner27"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner27"].Parent = Converted["_carinhoButton"]

Converted["_UITextSizeConstraint32"].MaxTextSize = 20
Converted["_UITextSizeConstraint32"].Parent = Converted["_carinhoButton"]

Converted["_UIPadding4"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding4"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding4"].PaddingRight = UDim.new(0, 10)
Converted["_UIPadding4"].PaddingTop = UDim.new(0, 10)
Converted["_UIPadding4"].Parent = Converted["_Cmds"]

Converted["_Lista"].ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Lista"].ScrollBarThickness = 4
Converted["_Lista"].Active = true
Converted["_Lista"].BackgroundColor3 = Color3.fromRGB(68.00000354647636, 68.00000354647636, 68.00000354647636)
Converted["_Lista"].BackgroundTransparency = 1
Converted["_Lista"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Lista"].BorderSizePixel = 0
Converted["_Lista"].Position = UDim2.new(1.29353424e-07, 0, 0.502987385, 0)
Converted["_Lista"].Size = UDim2.new(0.999999821, 0, 0.497012466, 0)
Converted["_Lista"].Name = "Lista"
Converted["_Lista"].Parent = Converted["_stalker"]

Converted["_Banner"].Font = Enum.Font.SourceSans
Converted["_Banner"].Text = ""
Converted["_Banner"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Banner"].TextSize = 14
Converted["_Banner"].BackgroundColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_Banner"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Banner"].BorderSizePixel = 0
Converted["_Banner"].Position = UDim2.new(0.142633975, 0, 0.0773087442, 0)
Converted["_Banner"].Size = UDim2.new(0.476359338, 0, 0.0681671277, 0)
Converted["_Banner"].Visible = false
Converted["_Banner"].Name = "Banner"
Converted["_Banner"].Parent = Converted["_Lista"]

Converted["_UICorner28"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner28"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner28"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner28"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner28"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner28"].Parent = Converted["_Banner"]

Converted["_UIPadding5"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding5"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding5"].PaddingRight = UDim.new(0, 10)
Converted["_UIPadding5"].PaddingTop = UDim.new(0, 10)
Converted["_UIPadding5"].Parent = Converted["_Lista"]

Converted["_UIGridLayout3"].CellPadding = UDim2.new(0.0199999996, 0, 0.00999999978, 0)
Converted["_UIGridLayout3"].CellSize = UDim2.new(0.49000001, 0, 0.0700000003, 0)
Converted["_UIGridLayout3"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIGridLayout3"].Parent = Converted["_Lista"]

Converted["_UICorner29"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner29"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner29"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner29"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner29"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner29"].Parent = Converted["_mainFrame"]

Converted["_menu"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_menu"].BackgroundColor3 = Color3.fromRGB(24.000000469386578, 30.00000011175871, 45.00000111758709)
Converted["_menu"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_menu"].BorderSizePixel = 0
Converted["_menu"].Position = UDim2.new(0.160100281, 0, 0.572330117, 0)
Converted["_menu"].Size = UDim2.new(0.280085951, 0, 0.808737814, 0)
Converted["_menu"].Name = "menu"
Converted["_menu"].Parent = Converted["_mainFrame"]

Converted["_UICorner30"].BottomLeftRadius = UDim.new(0.0500000007, 0)
Converted["_UICorner30"].BottomRightRadius = UDim.new(0.0500000007, 0)
Converted["_UICorner30"].CornerRadius = UDim.new(0.0500000007, 0)
Converted["_UICorner30"].TopLeftRadius = UDim.new(0.0500000007, 0)
Converted["_UICorner30"].TopRightRadius = UDim.new(0.0500000007, 0)
Converted["_UICorner30"].Parent = Converted["_menu"]

Converted["_voxupButton"].Font = Enum.Font.FredokaOne
Converted["_voxupButton"].Text = ""
Converted["_voxupButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_voxupButton"].TextScaled = true
Converted["_voxupButton"].TextSize = 15
Converted["_voxupButton"].TextWrapped = true
Converted["_voxupButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_voxupButton"].BackgroundColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_voxupButton"].BorderColor3 = Color3.fromRGB(245.00000059604645, 197.0000034570694, 255)
Converted["_voxupButton"].BorderMode = Enum.BorderMode.Inset
Converted["_voxupButton"].BorderSizePixel = 0
Converted["_voxupButton"].LayoutOrder = 5
Converted["_voxupButton"].Position = UDim2.new(0.5, 0, 0.075000003, 0)
Converted["_voxupButton"].Size = UDim2.new(1, 0, 0.150000006, 0)
Converted["_voxupButton"].ZIndex = 2
Converted["_voxupButton"].Name = "voxupButton"
Converted["_voxupButton"].Parent = Converted["_menu"]

Converted["_UICorner31"].BottomLeftRadius = UDim.new(0.100000001, 0)
Converted["_UICorner31"].BottomRightRadius = UDim.new(0.100000001, 0)
Converted["_UICorner31"].CornerRadius = UDim.new(0.100000001, 0)
Converted["_UICorner31"].TopLeftRadius = UDim.new(0.100000001, 0)
Converted["_UICorner31"].TopRightRadius = UDim.new(0.100000001, 0)
Converted["_UICorner31"].Parent = Converted["_voxupButton"]

Converted["_UITextSizeConstraint33"].MaxTextSize = 25
Converted["_UITextSizeConstraint33"].Parent = Converted["_voxupButton"]

Converted["_TextLabel11"].Font = Enum.Font.FredokaOne
Converted["_TextLabel11"].Text = "Jogos"
Converted["_TextLabel11"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel11"].TextScaled = true
Converted["_TextLabel11"].TextSize = 14
Converted["_TextLabel11"].TextWrapped = true
Converted["_TextLabel11"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel11"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel11"].BackgroundTransparency = 1
Converted["_TextLabel11"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel11"].BorderSizePixel = 0
Converted["_TextLabel11"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel11"].Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
Converted["_TextLabel11"].Parent = Converted["_voxupButton"]

Converted["_stalkerButton"].Font = Enum.Font.FredokaOne
Converted["_stalkerButton"].Text = ""
Converted["_stalkerButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_stalkerButton"].TextScaled = true
Converted["_stalkerButton"].TextSize = 15
Converted["_stalkerButton"].TextWrapped = true
Converted["_stalkerButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_stalkerButton"].BackgroundColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_stalkerButton"].BorderColor3 = Color3.fromRGB(245.00000059604645, 197.0000034570694, 255)
Converted["_stalkerButton"].BorderMode = Enum.BorderMode.Inset
Converted["_stalkerButton"].BorderSizePixel = 0
Converted["_stalkerButton"].LayoutOrder = 2
Converted["_stalkerButton"].Position = UDim2.new(0.500761747, 0, 0.0791007057, 0)
Converted["_stalkerButton"].Size = UDim2.new(1, 0, 0.150000006, 0)
Converted["_stalkerButton"].ZIndex = 2
Converted["_stalkerButton"].Name = "stalkerButton"
Converted["_stalkerButton"].Parent = Converted["_menu"]

Converted["_UICorner32"].BottomLeftRadius = UDim.new(0.100000001, 0)
Converted["_UICorner32"].BottomRightRadius = UDim.new(0.100000001, 0)
Converted["_UICorner32"].CornerRadius = UDim.new(0.100000001, 0)
Converted["_UICorner32"].TopLeftRadius = UDim.new(0.100000001, 0)
Converted["_UICorner32"].TopRightRadius = UDim.new(0.100000001, 0)
Converted["_UICorner32"].Parent = Converted["_stalkerButton"]

Converted["_UITextSizeConstraint34"].MaxTextSize = 25
Converted["_UITextSizeConstraint34"].Parent = Converted["_stalkerButton"]

Converted["_TextLabel12"].Font = Enum.Font.FredokaOne
Converted["_TextLabel12"].Text = "stalker"
Converted["_TextLabel12"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel12"].TextScaled = true
Converted["_TextLabel12"].TextSize = 14
Converted["_TextLabel12"].TextWrapped = true
Converted["_TextLabel12"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel12"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel12"].BackgroundTransparency = 1
Converted["_TextLabel12"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel12"].BorderSizePixel = 0
Converted["_TextLabel12"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel12"].Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
Converted["_TextLabel12"].Parent = Converted["_stalkerButton"]

Converted["_animaButton"].Font = Enum.Font.FredokaOne
Converted["_animaButton"].Text = ""
Converted["_animaButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_animaButton"].TextScaled = true
Converted["_animaButton"].TextSize = 15
Converted["_animaButton"].TextWrapped = true
Converted["_animaButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_animaButton"].BackgroundColor3 = Color3.fromRGB(53.000004440546036, 61.00000396370888, 84.00000259280205)
Converted["_animaButton"].BorderColor3 = Color3.fromRGB(245.00000059604645, 197.0000034570694, 255)
Converted["_animaButton"].BorderMode = Enum.BorderMode.Inset
Converted["_animaButton"].BorderSizePixel = 0
Converted["_animaButton"].LayoutOrder = 3
Converted["_animaButton"].Position = UDim2.new(0.500761747, 0, 0.114256524, 0)
Converted["_animaButton"].Size = UDim2.new(1, 0, 0.150000006, 0)
Converted["_animaButton"].ZIndex = 2
Converted["_animaButton"].Name = "animaButton"
Converted["_animaButton"].Parent = Converted["_menu"]

Converted["_UICorner33"].BottomLeftRadius = UDim.new(0.100000001, 0)
Converted["_UICorner33"].BottomRightRadius = UDim.new(0.100000001, 0)
Converted["_UICorner33"].CornerRadius = UDim.new(0.100000001, 0)
Converted["_UICorner33"].TopLeftRadius = UDim.new(0.100000001, 0)
Converted["_UICorner33"].TopRightRadius = UDim.new(0.100000001, 0)
Converted["_UICorner33"].Parent = Converted["_animaButton"]

Converted["_UITextSizeConstraint35"].MaxTextSize = 25
Converted["_UITextSizeConstraint35"].Parent = Converted["_animaButton"]

Converted["_TextLabel13"].Font = Enum.Font.FredokaOne
Converted["_TextLabel13"].Text = "Skills"
Converted["_TextLabel13"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel13"].TextScaled = true
Converted["_TextLabel13"].TextSize = 14
Converted["_TextLabel13"].TextWrapped = true
Converted["_TextLabel13"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel13"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel13"].BackgroundTransparency = 1
Converted["_TextLabel13"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel13"].BorderSizePixel = 0
Converted["_TextLabel13"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel13"].Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
Converted["_TextLabel13"].Parent = Converted["_animaButton"]

Converted["_MoviButton"].Font = Enum.Font.FredokaOne
Converted["_MoviButton"].Text = ""
Converted["_MoviButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_MoviButton"].TextScaled = true
Converted["_MoviButton"].TextSize = 15
Converted["_MoviButton"].TextWrapped = true
Converted["_MoviButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_MoviButton"].BackgroundColor3 = Color3.fromRGB(53.000004440546036, 61.00000396370888, 84.00000259280205)
Converted["_MoviButton"].BorderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_MoviButton"].BorderMode = Enum.BorderMode.Inset
Converted["_MoviButton"].BorderSizePixel = 0
Converted["_MoviButton"].LayoutOrder = 2
Converted["_MoviButton"].Position = UDim2.new(0.500761747, 0, 0.149412319, 0)
Converted["_MoviButton"].Size = UDim2.new(1, 0, 0.150000006, 0)
Converted["_MoviButton"].ZIndex = 2
Converted["_MoviButton"].Name = "MoviButton"
Converted["_MoviButton"].Parent = Converted["_menu"]

Converted["_UICorner34"].BottomLeftRadius = UDim.new(0.100000001, 0)
Converted["_UICorner34"].BottomRightRadius = UDim.new(0.100000001, 0)
Converted["_UICorner34"].CornerRadius = UDim.new(0.100000001, 0)
Converted["_UICorner34"].TopLeftRadius = UDim.new(0.100000001, 0)
Converted["_UICorner34"].TopRightRadius = UDim.new(0.100000001, 0)
Converted["_UICorner34"].Parent = Converted["_MoviButton"]

Converted["_UITextSizeConstraint36"].MaxTextSize = 25
Converted["_UITextSizeConstraint36"].Parent = Converted["_MoviButton"]

Converted["_TextLabel14"].Font = Enum.Font.FredokaOne
Converted["_TextLabel14"].Text = "movimento"
Converted["_TextLabel14"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel14"].TextScaled = true
Converted["_TextLabel14"].TextSize = 14
Converted["_TextLabel14"].TextWrapped = true
Converted["_TextLabel14"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel14"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel14"].BackgroundTransparency = 1
Converted["_TextLabel14"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel14"].BorderSizePixel = 0
Converted["_TextLabel14"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel14"].Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
Converted["_TextLabel14"].Parent = Converted["_MoviButton"]

Converted["_ConfigButton"].Font = Enum.Font.FredokaOne
Converted["_ConfigButton"].Text = ""
Converted["_ConfigButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_ConfigButton"].TextScaled = true
Converted["_ConfigButton"].TextSize = 15
Converted["_ConfigButton"].TextWrapped = true
Converted["_ConfigButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_ConfigButton"].BackgroundColor3 = Color3.fromRGB(53.000004440546036, 61.00000396370888, 84.00000259280205)
Converted["_ConfigButton"].BorderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_ConfigButton"].BorderMode = Enum.BorderMode.Inset
Converted["_ConfigButton"].BorderSizePixel = 0
Converted["_ConfigButton"].LayoutOrder = 1
Converted["_ConfigButton"].Position = UDim2.new(0.5, 0, 0.924999714, 0)
Converted["_ConfigButton"].Size = UDim2.new(1, 0, 0.150000155, 0)
Converted["_ConfigButton"].ZIndex = 2
Converted["_ConfigButton"].Name = "ConfigButton"
Converted["_ConfigButton"].Parent = Converted["_menu"]

Converted["_UICorner35"].BottomLeftRadius = UDim.new(0.100000001, 0)
Converted["_UICorner35"].BottomRightRadius = UDim.new(0.100000001, 0)
Converted["_UICorner35"].CornerRadius = UDim.new(0.100000001, 0)
Converted["_UICorner35"].TopLeftRadius = UDim.new(0.100000001, 0)
Converted["_UICorner35"].TopRightRadius = UDim.new(0.100000001, 0)
Converted["_UICorner35"].Parent = Converted["_ConfigButton"]

Converted["_UITextSizeConstraint37"].MaxTextSize = 25
Converted["_UITextSizeConstraint37"].Parent = Converted["_ConfigButton"]

Converted["_TextLabel15"].Font = Enum.Font.FredokaOne
Converted["_TextLabel15"].Text = "CONFIG"
Converted["_TextLabel15"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel15"].TextScaled = true
Converted["_TextLabel15"].TextSize = 14
Converted["_TextLabel15"].TextWrapped = true
Converted["_TextLabel15"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel15"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel15"].BackgroundTransparency = 1
Converted["_TextLabel15"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel15"].BorderSizePixel = 0
Converted["_TextLabel15"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel15"].Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
Converted["_TextLabel15"].Parent = Converted["_ConfigButton"]

Converted["_UIListLayout1"].Padding = UDim.new(0.0199999996, 0)
Converted["_UIListLayout1"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout1"].Parent = Converted["_menu"]

Converted["_UIPadding6"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding6"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding6"].PaddingRight = UDim.new(0, 10)
Converted["_UIPadding6"].PaddingTop = UDim.new(0, 10)
Converted["_UIPadding6"].Parent = Converted["_menu"]

Converted["_ChatButton"].Font = Enum.Font.FredokaOne
Converted["_ChatButton"].Text = ""
Converted["_ChatButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_ChatButton"].TextScaled = true
Converted["_ChatButton"].TextSize = 15
Converted["_ChatButton"].TextWrapped = true
Converted["_ChatButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_ChatButton"].BackgroundColor3 = Color3.fromRGB(53.00000064074993, 61.00000016391277, 84.00000259280205)
Converted["_ChatButton"].BorderColor3 = Color3.fromRGB(245.00000059604645, 197.0000034570694, 255)
Converted["_ChatButton"].BorderMode = Enum.BorderMode.Inset
Converted["_ChatButton"].BorderSizePixel = 0
Converted["_ChatButton"].LayoutOrder = 5
Converted["_ChatButton"].Position = UDim2.new(0.5, 0, 0.075000003, 0)
Converted["_ChatButton"].Size = UDim2.new(1, 0, 0.150000006, 0)
Converted["_ChatButton"].ZIndex = 2
Converted["_ChatButton"].Name = "ChatButton"
Converted["_ChatButton"].Parent = Converted["_menu"]

Converted["_UICorner36"].BottomLeftRadius = UDim.new(0.100000001, 0)
Converted["_UICorner36"].BottomRightRadius = UDim.new(0.100000001, 0)
Converted["_UICorner36"].CornerRadius = UDim.new(0.100000001, 0)
Converted["_UICorner36"].TopLeftRadius = UDim.new(0.100000001, 0)
Converted["_UICorner36"].TopRightRadius = UDim.new(0.100000001, 0)
Converted["_UICorner36"].Parent = Converted["_ChatButton"]

Converted["_UITextSizeConstraint38"].MaxTextSize = 25
Converted["_UITextSizeConstraint38"].Parent = Converted["_ChatButton"]

Converted["_TextLabel16"].Font = Enum.Font.FredokaOne
Converted["_TextLabel16"].Text = "Chat"
Converted["_TextLabel16"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel16"].TextScaled = true
Converted["_TextLabel16"].TextSize = 14
Converted["_TextLabel16"].TextWrapped = true
Converted["_TextLabel16"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel16"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel16"].BackgroundTransparency = 1
Converted["_TextLabel16"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel16"].BorderSizePixel = 0
Converted["_TextLabel16"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel16"].Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
Converted["_TextLabel16"].Parent = Converted["_ChatButton"]

Converted["_UIAspectRatioConstraint"].AspectRatio = 1.355339765548706
Converted["_UIAspectRatioConstraint"].Parent = Converted["_mainFrame"]

Converted["_UIStroke3"].Color = Color3.fromRGB(78.00000295042992, 91.00000217556953, 109.00000110268593)
Converted["_UIStroke3"].Parent = Converted["_mainFrame"]

Converted["_Versao"].Font = Enum.Font.FredokaOne
Converted["_Versao"].Text = "V 2.0"
Converted["_Versao"].TextColor3 = Color3.fromRGB(37.00000159442425, 98.00000175833702, 234.00000125169754)
Converted["_Versao"].TextScaled = true
Converted["_Versao"].TextSize = 14
Converted["_Versao"].TextWrapped = true
Converted["_Versao"].BackgroundColor3 = Color3.fromRGB(0, 0, 255)
Converted["_Versao"].BackgroundTransparency = 1
Converted["_Versao"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Versao"].BorderSizePixel = 0
Converted["_Versao"].Position = UDim2.new(0.88573724, 0, 0.0212615933, 0)
Converted["_Versao"].Size = UDim2.new(0.101262793, 0, 0.0477915443, 0)
Converted["_Versao"].Name = "Versao"
Converted["_Versao"].Parent = Converted["_mainFrame"]

Converted["_ChatFrame"].BackgroundColor3 = Color3.fromRGB(24.000000469386578, 30.00000011175871, 45.00000111758709)
Converted["_ChatFrame"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ChatFrame"].BorderSizePixel = 0
Converted["_ChatFrame"].Position = UDim2.new(0.31099999, 0, 0.167999998, 0)
Converted["_ChatFrame"].Size = UDim2.new(0.675999999, 0, 0.809000015, 0)
Converted["_ChatFrame"].Visible = false
Converted["_ChatFrame"].Name = "ChatFrame"
Converted["_ChatFrame"].Parent = Converted["_mainFrame"]

Converted["_UICorner37"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner37"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner37"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner37"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner37"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner37"].Parent = Converted["_ChatFrame"]

Converted["_UIPadding7"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding7"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding7"].PaddingRight = UDim.new(0, 10)
Converted["_UIPadding7"].PaddingTop = UDim.new(0, 10)
Converted["_UIPadding7"].Parent = Converted["_ChatFrame"]

Converted["_UIListLayout2"].Padding = UDim.new(0.00999999978, 0)
Converted["_UIListLayout2"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIListLayout2"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout2"].Parent = Converted["_ChatFrame"]

Converted["_Chat"].Image = "rbxassetid://86257000006123"
Converted["_Chat"].BackgroundColor3 = Color3.fromRGB(57.00000420212746, 57.00000420212746, 84.00000259280205)
Converted["_Chat"].BackgroundTransparency = 1
Converted["_Chat"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Chat"].BorderSizePixel = 0
Converted["_Chat"].LayoutOrder = 2
Converted["_Chat"].Position = UDim2.new(0.0872131363, 0, -5.06230172e-05, 0)
Converted["_Chat"].Size = UDim2.new(1, 0, 1, 0)
Converted["_Chat"].Name = "Chat"
Converted["_Chat"].Parent = Converted["_ChatFrame"]

Converted["_UICorner38"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner38"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner38"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner38"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner38"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner38"].Parent = Converted["_Chat"]

Converted["_escrita"].Font = Enum.Font.FredokaOne
Converted["_escrita"].PlaceholderColor3 = Color3.fromRGB(182.00000435113907, 185.00000417232513, 193.00000369548798)
Converted["_escrita"].PlaceholderText = "Digite uma mensagem"
Converted["_escrita"].Text = ""
Converted["_escrita"].TextColor3 = Color3.fromRGB(182.00000435113907, 185.00000417232513, 193.00000369548798)
Converted["_escrita"].TextScaled = true
Converted["_escrita"].TextSize = 14
Converted["_escrita"].TextWrapped = true
Converted["_escrita"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_escrita"].BackgroundColor3 = Color3.fromRGB(40.00000141561031, 43.00000123679638, 48.000000938773155)
Converted["_escrita"].BorderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_escrita"].BorderSizePixel = 0
Converted["_escrita"].Position = UDim2.new(0.0205765441, 0, 0.858138919, 0)
Converted["_escrita"].Size = UDim2.new(0.834029019, 0, 0.108060502, 0)
Converted["_escrita"].Name = "escrita"
Converted["_escrita"].Parent = Converted["_Chat"]

Converted["_UICorner39"].BottomLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner39"].BottomRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner39"].CornerRadius = UDim.new(0.300000012, 0)
Converted["_UICorner39"].TopLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner39"].TopRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner39"].Parent = Converted["_escrita"]

Converted["_UIPadding8"].PaddingLeft = UDim.new(0.0549999997, 0)
Converted["_UIPadding8"].Parent = Converted["_escrita"]

Converted["_UITextSizeConstraint39"].MaxTextSize = 14
Converted["_UITextSizeConstraint39"].Parent = Converted["_escrita"]

Converted["_Enviar"].AutoButtonColor = false
Converted["_Enviar"].BackgroundColor3 = Color3.fromRGB(0, 170.0000050663948, 0)
Converted["_Enviar"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Enviar"].BorderSizePixel = 0
Converted["_Enviar"].Position = UDim2.new(0.884792089, 0, 0.858138919, 0)
Converted["_Enviar"].Size = UDim2.new(0.0947909877, 0, 0.108060502, 0)
Converted["_Enviar"].Name = "Enviar"
Converted["_Enviar"].Parent = Converted["_Chat"]

Converted["_UICorner40"].BottomLeftRadius = UDim.new(0.200000003, 0)
Converted["_UICorner40"].BottomRightRadius = UDim.new(0.200000003, 0)
Converted["_UICorner40"].CornerRadius = UDim.new(0.200000003, 0)
Converted["_UICorner40"].TopLeftRadius = UDim.new(0.200000003, 0)
Converted["_UICorner40"].TopRightRadius = UDim.new(0.200000003, 0)
Converted["_UICorner40"].Parent = Converted["_Enviar"]

Converted["_ImageLabel1"].Image = "rbxassetid://75253323053409"
Converted["_ImageLabel1"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_ImageLabel1"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_ImageLabel1"].BackgroundTransparency = 1
Converted["_ImageLabel1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ImageLabel1"].BorderSizePixel = 0
Converted["_ImageLabel1"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_ImageLabel1"].Size = UDim2.new(0.600000024, 0, 0.600000024, 0)
Converted["_ImageLabel1"].Parent = Converted["_Enviar"]

Converted["_UIAspectRatioConstraint1"].AspectRatio = 1.1325212717056274
Converted["_UIAspectRatioConstraint1"].AspectType = Enum.AspectType.ScaleWithParentSize
Converted["_UIAspectRatioConstraint1"].Parent = Converted["_ChatFrame"]

Converted["_hpx"].Font = Enum.Font.FredokaOne
Converted["_hpx"].Text = "HPX"
Converted["_hpx"].TextColor3 = Color3.fromRGB(37.00000159442425, 98.00000175833702, 234.00000125169754)
Converted["_hpx"].TextScaled = true
Converted["_hpx"].TextSize = 14
Converted["_hpx"].TextWrapped = true
Converted["_hpx"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_hpx"].BackgroundColor3 = Color3.fromRGB(0, 0, 255)
Converted["_hpx"].BackgroundTransparency = 1
Converted["_hpx"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_hpx"].BorderSizePixel = 0
Converted["_hpx"].Position = UDim2.new(0.0718253627, 0, -9.73278489e-08, 0)
Converted["_hpx"].Size = UDim2.new(0.16915682, 0, 0.16796127, 0)
Converted["_hpx"].Name = "hpx"
Converted["_hpx"].Parent = Converted["_mainFrame"]

Converted["_movi"].BackgroundColor3 = Color3.fromRGB(24.000000469386578, 30.00000011175871, 45.00000111758709)
Converted["_movi"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_movi"].BorderSizePixel = 0
Converted["_movi"].Position = UDim2.new(0.31099999, 0, 0.167999998, 0)
Converted["_movi"].Size = UDim2.new(0.675999999, 0, 0.809000015, 0)
Converted["_movi"].Visible = false
Converted["_movi"].ZIndex = 10
Converted["_movi"].Name = "movi"
Converted["_movi"].Parent = Converted["_mainFrame"]

Converted["_UICorner41"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner41"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner41"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner41"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner41"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner41"].Parent = Converted["_movi"]

Converted["_ScrollingFrame1"].ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ScrollingFrame1"].ScrollBarThickness = 0
Converted["_ScrollingFrame1"].Active = true
Converted["_ScrollingFrame1"].BackgroundColor3 = Color3.fromRGB(52.00000450015068, 61.00000396370888, 83.00000265240669)
Converted["_ScrollingFrame1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ScrollingFrame1"].BorderSizePixel = 0
Converted["_ScrollingFrame1"].Position = UDim2.new(0, 0, 1.48702298e-07, 0)
Converted["_ScrollingFrame1"].Size = UDim2.new(0.995558858, 0, 0.637233138, 0)
Converted["_ScrollingFrame1"].Parent = Converted["_movi"]

Converted["_UIGridLayout4"].CellPadding = UDim2.new(0.0199999996, 0, 0.00999999978, 0)
Converted["_UIGridLayout4"].CellSize = UDim2.new(0.49000001, 0, 0.0500000007, 0)
Converted["_UIGridLayout4"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIGridLayout4"].Parent = Converted["_ScrollingFrame1"]

Converted["_UIPadding9"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding9"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding9"].PaddingRight = UDim.new(0, 10)
Converted["_UIPadding9"].PaddingTop = UDim.new(0, 10)
Converted["_UIPadding9"].Parent = Converted["_ScrollingFrame1"]

Converted["_reverseButton"].Font = Enum.Font.FredokaOne
Converted["_reverseButton"].Text = ""
Converted["_reverseButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_reverseButton"].TextScaled = true
Converted["_reverseButton"].TextSize = 25
Converted["_reverseButton"].TextWrapped = true
Converted["_reverseButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_reverseButton"].BackgroundColor3 = Color3.fromRGB(70.00000342726707, 81.00000277161598, 111.00000098347664)
Converted["_reverseButton"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_reverseButton"].BorderSizePixel = 0
Converted["_reverseButton"].Size = UDim2.new(0, 200, 0, 50)
Converted["_reverseButton"].Name = "reverseButton"
Converted["_reverseButton"].Parent = Converted["_ScrollingFrame1"]

Converted["_UICorner42"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner42"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner42"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner42"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner42"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner42"].Parent = Converted["_reverseButton"]

Converted["_tecla"].Font = Enum.Font.FredokaOne
Converted["_tecla"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_tecla"].PlaceholderText = "-"
Converted["_tecla"].Text = ""
Converted["_tecla"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_tecla"].TextScaled = true
Converted["_tecla"].TextSize = 20
Converted["_tecla"].TextWrapped = true
Converted["_tecla"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_tecla"].BackgroundColor3 = Color3.fromRGB(45.00000111758709, 53.00000064074993, 72.00000330805779)
Converted["_tecla"].BorderColor3 = Color3.fromRGB(0, 170.0000050663948, 255)
Converted["_tecla"].BorderSizePixel = 0
Converted["_tecla"].Position = UDim2.new(0.800000012, 0, 0.5, 0)
Converted["_tecla"].Size = UDim2.new(0.180999994, 0, 0.755999982, 0)
Converted["_tecla"].Name = "tecla"
Converted["_tecla"].Parent = Converted["_reverseButton"]

Converted["_UITextSizeConstraint40"].MaxTextSize = 20
Converted["_UITextSizeConstraint40"].Parent = Converted["_tecla"]

Converted["_UICorner43"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner43"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner43"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner43"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner43"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner43"].Parent = Converted["_tecla"]

Converted["_UITextSizeConstraint41"].MaxTextSize = 25
Converted["_UITextSizeConstraint41"].Parent = Converted["_reverseButton"]

Converted["_UIStroke4"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke4"].Thickness = 2
Converted["_UIStroke4"].Parent = Converted["_reverseButton"]

Converted["_TextLabel17"].Font = Enum.Font.FredokaOne
Converted["_TextLabel17"].Text = " reverso"
Converted["_TextLabel17"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel17"].TextScaled = true
Converted["_TextLabel17"].TextSize = 14
Converted["_TextLabel17"].TextWrapped = true
Converted["_TextLabel17"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel17"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel17"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel17"].BackgroundTransparency = 1
Converted["_TextLabel17"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel17"].BorderSizePixel = 0
Converted["_TextLabel17"].Position = UDim2.new(0.264076591, 0, 0.49999994, 0)
Converted["_TextLabel17"].Size = UDim2.new(0.431014836, 0, 0.999999881, 0)
Converted["_TextLabel17"].Parent = Converted["_reverseButton"]

Converted["_clicktpButton"].Font = Enum.Font.FredokaOne
Converted["_clicktpButton"].Text = ""
Converted["_clicktpButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_clicktpButton"].TextScaled = true
Converted["_clicktpButton"].TextSize = 25
Converted["_clicktpButton"].TextWrapped = true
Converted["_clicktpButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_clicktpButton"].BackgroundColor3 = Color3.fromRGB(70.00000342726707, 81.00000277161598, 111.00000098347664)
Converted["_clicktpButton"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_clicktpButton"].BorderSizePixel = 0
Converted["_clicktpButton"].Size = UDim2.new(0, 200, 0, 50)
Converted["_clicktpButton"].Name = "clicktpButton"
Converted["_clicktpButton"].Parent = Converted["_ScrollingFrame1"]

Converted["_UICorner44"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner44"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner44"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner44"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner44"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner44"].Parent = Converted["_clicktpButton"]

Converted["_keybutton8"].Font = Enum.Font.FredokaOne
Converted["_keybutton8"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton8"].PlaceholderText = "-"
Converted["_keybutton8"].Text = ""
Converted["_keybutton8"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton8"].TextScaled = true
Converted["_keybutton8"].TextSize = 20
Converted["_keybutton8"].TextWrapped = true
Converted["_keybutton8"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_keybutton8"].BackgroundColor3 = Color3.fromRGB(45.00000111758709, 53.00000064074993, 72.00000330805779)
Converted["_keybutton8"].BorderColor3 = Color3.fromRGB(0, 170.0000050663948, 255)
Converted["_keybutton8"].BorderSizePixel = 0
Converted["_keybutton8"].Position = UDim2.new(0.800000012, 0, 0.5, 0)
Converted["_keybutton8"].Size = UDim2.new(0.180999994, 0, 0.755999982, 0)
Converted["_keybutton8"].Name = "keybutton"
Converted["_keybutton8"].Parent = Converted["_clicktpButton"]

Converted["_UITextSizeConstraint42"].MaxTextSize = 20
Converted["_UITextSizeConstraint42"].Parent = Converted["_keybutton8"]

Converted["_UICorner45"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner45"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner45"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner45"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner45"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner45"].Parent = Converted["_keybutton8"]

Converted["_UITextSizeConstraint43"].MaxTextSize = 25
Converted["_UITextSizeConstraint43"].Parent = Converted["_clicktpButton"]

Converted["_TextLabel18"].Font = Enum.Font.FredokaOne
Converted["_TextLabel18"].Text = "Click teleport"
Converted["_TextLabel18"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel18"].TextScaled = true
Converted["_TextLabel18"].TextSize = 14
Converted["_TextLabel18"].TextWrapped = true
Converted["_TextLabel18"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel18"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel18"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel18"].BackgroundTransparency = 1
Converted["_TextLabel18"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel18"].BorderSizePixel = 0
Converted["_TextLabel18"].Position = UDim2.new(0.299999893, 0, 0.49999994, 0)
Converted["_TextLabel18"].Size = UDim2.new(0.50286144, 0, 0.999999881, 0)
Converted["_TextLabel18"].Parent = Converted["_clicktpButton"]

Converted["_UIStroke5"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke5"].Thickness = 2
Converted["_UIStroke5"].Parent = Converted["_clicktpButton"]

Converted["_EspButton"].Font = Enum.Font.FredokaOne
Converted["_EspButton"].Text = ""
Converted["_EspButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_EspButton"].TextScaled = true
Converted["_EspButton"].TextSize = 25
Converted["_EspButton"].TextWrapped = true
Converted["_EspButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_EspButton"].BackgroundColor3 = Color3.fromRGB(70.00000342726707, 81.00000277161598, 111.00000098347664)
Converted["_EspButton"].BorderColor3 = Color3.fromRGB(0, 170.0000050663948, 255)
Converted["_EspButton"].BorderSizePixel = 0
Converted["_EspButton"].Position = UDim2.new(0.0154919364, 0, 0, 0)
Converted["_EspButton"].Size = UDim2.new(0.286853015, 0, 0.114044294, 0)
Converted["_EspButton"].Name = "EspButton"
Converted["_EspButton"].Parent = Converted["_ScrollingFrame1"]

Converted["_UICorner46"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner46"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner46"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner46"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner46"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner46"].Parent = Converted["_EspButton"]

Converted["_keybutton9"].Font = Enum.Font.FredokaOne
Converted["_keybutton9"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton9"].PlaceholderText = "-"
Converted["_keybutton9"].Text = ""
Converted["_keybutton9"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton9"].TextScaled = true
Converted["_keybutton9"].TextSize = 20
Converted["_keybutton9"].TextWrapped = true
Converted["_keybutton9"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_keybutton9"].BackgroundColor3 = Color3.fromRGB(45.00000111758709, 53.00000064074993, 72.00000330805779)
Converted["_keybutton9"].BorderColor3 = Color3.fromRGB(0, 170.0000050663948, 255)
Converted["_keybutton9"].BorderSizePixel = 0
Converted["_keybutton9"].Position = UDim2.new(0.800000012, 0, 0.5, 0)
Converted["_keybutton9"].Size = UDim2.new(0.180999994, 0, 0.755999982, 0)
Converted["_keybutton9"].Name = "keybutton"
Converted["_keybutton9"].Parent = Converted["_EspButton"]

Converted["_UITextSizeConstraint44"].MaxTextSize = 20
Converted["_UITextSizeConstraint44"].Parent = Converted["_keybutton9"]

Converted["_UICorner47"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner47"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner47"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner47"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner47"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner47"].Parent = Converted["_keybutton9"]

Converted["_UITextSizeConstraint45"].MaxTextSize = 25
Converted["_UITextSizeConstraint45"].Parent = Converted["_EspButton"]

Converted["_UIStroke6"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke6"].Thickness = 2
Converted["_UIStroke6"].Parent = Converted["_EspButton"]

Converted["_TextLabel19"].Font = Enum.Font.FredokaOne
Converted["_TextLabel19"].Text = "Espião "
Converted["_TextLabel19"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel19"].TextScaled = true
Converted["_TextLabel19"].TextSize = 14
Converted["_TextLabel19"].TextWrapped = true
Converted["_TextLabel19"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_TextLabel19"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel19"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel19"].BackgroundTransparency = 1
Converted["_TextLabel19"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel19"].BorderSizePixel = 0
Converted["_TextLabel19"].Position = UDim2.new(0.200000003, 0, 0.5, 0)
Converted["_TextLabel19"].Size = UDim2.new(0.32100001, 0, 1, 0)
Converted["_TextLabel19"].Parent = Converted["_EspButton"]

Converted["_NoclipButton"].Font = Enum.Font.FredokaOne
Converted["_NoclipButton"].Text = ""
Converted["_NoclipButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_NoclipButton"].TextScaled = true
Converted["_NoclipButton"].TextSize = 14
Converted["_NoclipButton"].TextWrapped = true
Converted["_NoclipButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_NoclipButton"].BackgroundColor3 = Color3.fromRGB(70.00000342726707, 81.00000277161598, 111.00000098347664)
Converted["_NoclipButton"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_NoclipButton"].BorderSizePixel = 0
Converted["_NoclipButton"].Position = UDim2.new(0.50999999, 0, 0.24000001, 0)
Converted["_NoclipButton"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_NoclipButton"].Name = "NoclipButton"
Converted["_NoclipButton"].Parent = Converted["_ScrollingFrame1"]

Converted["_UITextSizeConstraint46"].MaxTextSize = 20
Converted["_UITextSizeConstraint46"].Parent = Converted["_NoclipButton"]

Converted["_UICorner48"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner48"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner48"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner48"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner48"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner48"].Parent = Converted["_NoclipButton"]

Converted["_TextLabel20"].Font = Enum.Font.FredokaOne
Converted["_TextLabel20"].Text = "Noclip"
Converted["_TextLabel20"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel20"].TextScaled = true
Converted["_TextLabel20"].TextSize = 14
Converted["_TextLabel20"].TextWrapped = true
Converted["_TextLabel20"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel20"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel20"].BackgroundTransparency = 1
Converted["_TextLabel20"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel20"].BorderSizePixel = 0
Converted["_TextLabel20"].Position = UDim2.new(0.26407665, 0, 0.5, 0)
Converted["_TextLabel20"].Size = UDim2.new(0.431014955, 0, 1, 0)
Converted["_TextLabel20"].Parent = Converted["_NoclipButton"]

Converted["_UITextSizeConstraint47"].MaxTextSize = 30
Converted["_UITextSizeConstraint47"].Parent = Converted["_TextLabel20"]

Converted["_keybutton10"].Font = Enum.Font.FredokaOne
Converted["_keybutton10"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton10"].PlaceholderText = "-"
Converted["_keybutton10"].Text = ""
Converted["_keybutton10"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton10"].TextScaled = true
Converted["_keybutton10"].TextSize = 15
Converted["_keybutton10"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton10"].TextWrapped = true
Converted["_keybutton10"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_keybutton10"].BackgroundColor3 = Color3.fromRGB(45.00000111758709, 53.00000064074993, 72.00000330805779)
Converted["_keybutton10"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_keybutton10"].BorderSizePixel = 0
Converted["_keybutton10"].Position = UDim2.new(0.800000012, 0, 0.5, 0)
Converted["_keybutton10"].Size = UDim2.new(0.180663973, 0, 0.756362855, 0)
Converted["_keybutton10"].Name = "keybutton"
Converted["_keybutton10"].Parent = Converted["_NoclipButton"]

Converted["_UICorner49"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner49"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner49"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner49"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner49"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner49"].Parent = Converted["_keybutton10"]

Converted["_UITextSizeConstraint48"].MaxTextSize = 15
Converted["_UITextSizeConstraint48"].Parent = Converted["_keybutton10"]

Converted["_UIStroke7"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke7"].Thickness = 2
Converted["_UIStroke7"].Parent = Converted["_NoclipButton"]

Converted["_UICorner50"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner50"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner50"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner50"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner50"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner50"].Parent = Converted["_ScrollingFrame1"]

Converted["_FantasmaVerButton"].Font = Enum.Font.FredokaOne
Converted["_FantasmaVerButton"].Text = ""
Converted["_FantasmaVerButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_FantasmaVerButton"].TextScaled = true
Converted["_FantasmaVerButton"].TextSize = 14
Converted["_FantasmaVerButton"].TextWrapped = true
Converted["_FantasmaVerButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_FantasmaVerButton"].BackgroundColor3 = Color3.fromRGB(70.00000342726707, 81.00000277161598, 111.00000098347664)
Converted["_FantasmaVerButton"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_FantasmaVerButton"].BorderSizePixel = 0
Converted["_FantasmaVerButton"].Position = UDim2.new(0.0177050699, 0, 0.480000049, 0)
Converted["_FantasmaVerButton"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_FantasmaVerButton"].Name = "FantasmaVerButton"
Converted["_FantasmaVerButton"].Parent = Converted["_ScrollingFrame1"]

Converted["_UITextSizeConstraint49"].MaxTextSize = 20
Converted["_UITextSizeConstraint49"].Parent = Converted["_FantasmaVerButton"]

Converted["_UICorner51"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner51"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner51"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner51"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner51"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner51"].Parent = Converted["_FantasmaVerButton"]

Converted["_TextLabel21"].Font = Enum.Font.FredokaOne
Converted["_TextLabel21"].Text = "Ver Fantasma"
Converted["_TextLabel21"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel21"].TextScaled = true
Converted["_TextLabel21"].TextSize = 14
Converted["_TextLabel21"].TextWrapped = true
Converted["_TextLabel21"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel21"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel21"].BackgroundTransparency = 1
Converted["_TextLabel21"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel21"].BorderSizePixel = 0
Converted["_TextLabel21"].Position = UDim2.new(0.312792271, 0, 0.49999994, 0)
Converted["_TextLabel21"].Size = UDim2.new(0.546681881, 0, 0.999999881, 0)
Converted["_TextLabel21"].Parent = Converted["_FantasmaVerButton"]

Converted["_UITextSizeConstraint50"].MaxTextSize = 30
Converted["_UITextSizeConstraint50"].Parent = Converted["_TextLabel21"]

Converted["_keybutton11"].Font = Enum.Font.FredokaOne
Converted["_keybutton11"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton11"].PlaceholderText = "-"
Converted["_keybutton11"].Text = ""
Converted["_keybutton11"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton11"].TextScaled = true
Converted["_keybutton11"].TextSize = 15
Converted["_keybutton11"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton11"].TextWrapped = true
Converted["_keybutton11"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_keybutton11"].BackgroundColor3 = Color3.fromRGB(45.00000111758709, 53.00000064074993, 72.00000330805779)
Converted["_keybutton11"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_keybutton11"].BorderSizePixel = 0
Converted["_keybutton11"].Position = UDim2.new(0.800000012, 0, 0.5, 0)
Converted["_keybutton11"].Size = UDim2.new(0.180663973, 0, 0.756362855, 0)
Converted["_keybutton11"].Name = "keybutton"
Converted["_keybutton11"].Parent = Converted["_FantasmaVerButton"]

Converted["_UICorner52"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner52"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner52"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner52"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner52"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner52"].Parent = Converted["_keybutton11"]

Converted["_UITextSizeConstraint51"].MaxTextSize = 15
Converted["_UITextSizeConstraint51"].Parent = Converted["_keybutton11"]

Converted["_UIStroke8"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke8"].Thickness = 2
Converted["_UIStroke8"].Parent = Converted["_FantasmaVerButton"]

Converted["_VoarButton"].Font = Enum.Font.FredokaOne
Converted["_VoarButton"].Text = ""
Converted["_VoarButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_VoarButton"].TextScaled = true
Converted["_VoarButton"].TextSize = 14
Converted["_VoarButton"].TextWrapped = true
Converted["_VoarButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_VoarButton"].BackgroundColor3 = Color3.fromRGB(70.00000342726707, 81.00000277161598, 111.00000098347664)
Converted["_VoarButton"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_VoarButton"].BorderSizePixel = 0
Converted["_VoarButton"].Position = UDim2.new(0.58415103, 0, 0.118925571, 0)
Converted["_VoarButton"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_VoarButton"].Name = "VoarButton"
Converted["_VoarButton"].Parent = Converted["_ScrollingFrame1"]

Converted["_UITextSizeConstraint52"].MaxTextSize = 20
Converted["_UITextSizeConstraint52"].Parent = Converted["_VoarButton"]

Converted["_UICorner53"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner53"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner53"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner53"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner53"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner53"].Parent = Converted["_VoarButton"]

Converted["_TextLabel22"].Font = Enum.Font.FredokaOne
Converted["_TextLabel22"].Text = "Voar"
Converted["_TextLabel22"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel22"].TextScaled = true
Converted["_TextLabel22"].TextSize = 14
Converted["_TextLabel22"].TextWrapped = true
Converted["_TextLabel22"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel22"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel22"].BackgroundTransparency = 1
Converted["_TextLabel22"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel22"].BorderSizePixel = 0
Converted["_TextLabel22"].Position = UDim2.new(0.199999645, 0, 0.50000006, 0)
Converted["_TextLabel22"].Size = UDim2.new(0.320999861, 0, 1.00000012, 0)
Converted["_TextLabel22"].Parent = Converted["_VoarButton"]

Converted["_UITextSizeConstraint53"].MaxTextSize = 30
Converted["_UITextSizeConstraint53"].Parent = Converted["_TextLabel22"]

Converted["_keybutton12"].Font = Enum.Font.FredokaOne
Converted["_keybutton12"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton12"].PlaceholderText = "-"
Converted["_keybutton12"].Text = ""
Converted["_keybutton12"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton12"].TextScaled = true
Converted["_keybutton12"].TextSize = 15
Converted["_keybutton12"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton12"].TextWrapped = true
Converted["_keybutton12"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_keybutton12"].BackgroundColor3 = Color3.fromRGB(45.00000111758709, 53.00000064074993, 72.00000330805779)
Converted["_keybutton12"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_keybutton12"].BorderSizePixel = 0
Converted["_keybutton12"].Position = UDim2.new(0.800000012, 0, 0.5, 0)
Converted["_keybutton12"].Size = UDim2.new(0.180663973, 0, 0.756362855, 0)
Converted["_keybutton12"].Name = "keybutton"
Converted["_keybutton12"].Parent = Converted["_VoarButton"]

Converted["_UICorner54"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner54"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner54"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner54"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner54"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner54"].Parent = Converted["_keybutton12"]

Converted["_UITextSizeConstraint54"].MaxTextSize = 15
Converted["_UITextSizeConstraint54"].Parent = Converted["_keybutton12"]

Converted["_UIStroke9"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke9"].Thickness = 2
Converted["_UIStroke9"].Parent = Converted["_VoarButton"]

Converted["_EmotesButton"].Font = Enum.Font.FredokaOne
Converted["_EmotesButton"].Text = ""
Converted["_EmotesButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_EmotesButton"].TextScaled = true
Converted["_EmotesButton"].TextSize = 14
Converted["_EmotesButton"].TextWrapped = true
Converted["_EmotesButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_EmotesButton"].BackgroundColor3 = Color3.fromRGB(70.00000342726707, 81.00000277161598, 111.00000098347664)
Converted["_EmotesButton"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_EmotesButton"].BorderSizePixel = 0
Converted["_EmotesButton"].Position = UDim2.new(0.58415103, 0, 0.118925571, 0)
Converted["_EmotesButton"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_EmotesButton"].Name = "EmotesButton"
Converted["_EmotesButton"].Parent = Converted["_ScrollingFrame1"]

Converted["_UITextSizeConstraint55"].MaxTextSize = 20
Converted["_UITextSizeConstraint55"].Parent = Converted["_EmotesButton"]

Converted["_UICorner55"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner55"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner55"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner55"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner55"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner55"].Parent = Converted["_EmotesButton"]

Converted["_TextLabel23"].Font = Enum.Font.FredokaOne
Converted["_TextLabel23"].Text = "Free emotes"
Converted["_TextLabel23"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel23"].TextScaled = true
Converted["_TextLabel23"].TextSize = 14
Converted["_TextLabel23"].TextWrapped = true
Converted["_TextLabel23"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel23"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel23"].BackgroundTransparency = 1
Converted["_TextLabel23"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel23"].BorderSizePixel = 0
Converted["_TextLabel23"].Position = UDim2.new(0.295615137, 0, 0.50000006, 0)
Converted["_TextLabel23"].Size = UDim2.new(0.512230992, 0, 1.00000012, 0)
Converted["_TextLabel23"].Parent = Converted["_EmotesButton"]

Converted["_UITextSizeConstraint56"].MaxTextSize = 30
Converted["_UITextSizeConstraint56"].Parent = Converted["_TextLabel23"]

Converted["_keybutton13"].Font = Enum.Font.FredokaOne
Converted["_keybutton13"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton13"].PlaceholderText = "-"
Converted["_keybutton13"].Text = ""
Converted["_keybutton13"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton13"].TextScaled = true
Converted["_keybutton13"].TextSize = 15
Converted["_keybutton13"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton13"].TextWrapped = true
Converted["_keybutton13"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_keybutton13"].BackgroundColor3 = Color3.fromRGB(45.00000111758709, 53.00000064074993, 72.00000330805779)
Converted["_keybutton13"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_keybutton13"].BorderSizePixel = 0
Converted["_keybutton13"].Position = UDim2.new(0.800000012, 0, 0.5, 0)
Converted["_keybutton13"].Size = UDim2.new(0.180663973, 0, 0.756362855, 0)
Converted["_keybutton13"].Name = "keybutton"
Converted["_keybutton13"].Parent = Converted["_EmotesButton"]

Converted["_UICorner56"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner56"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner56"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner56"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner56"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner56"].Parent = Converted["_keybutton13"]

Converted["_UITextSizeConstraint57"].MaxTextSize = 15
Converted["_UITextSizeConstraint57"].Parent = Converted["_keybutton13"]

Converted["_UIStroke10"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke10"].Thickness = 2
Converted["_UIStroke10"].Parent = Converted["_EmotesButton"]

Converted["_waterButton"].Font = Enum.Font.FredokaOne
Converted["_waterButton"].Text = ""
Converted["_waterButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_waterButton"].TextScaled = true
Converted["_waterButton"].TextSize = 14
Converted["_waterButton"].TextWrapped = true
Converted["_waterButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_waterButton"].BackgroundColor3 = Color3.fromRGB(70.00000342726707, 81.00000277161598, 111.00000098347664)
Converted["_waterButton"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_waterButton"].BorderSizePixel = 0
Converted["_waterButton"].Position = UDim2.new(0.58415103, 0, 0.118925571, 0)
Converted["_waterButton"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_waterButton"].Name = "waterButton"
Converted["_waterButton"].Parent = Converted["_ScrollingFrame1"]

Converted["_UITextSizeConstraint58"].MaxTextSize = 20
Converted["_UITextSizeConstraint58"].Parent = Converted["_waterButton"]

Converted["_UICorner57"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner57"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner57"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner57"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner57"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner57"].Parent = Converted["_waterButton"]

Converted["_TextLabel24"].Font = Enum.Font.FredokaOne
Converted["_TextLabel24"].Text = "Andar na água"
Converted["_TextLabel24"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel24"].TextScaled = true
Converted["_TextLabel24"].TextSize = 14
Converted["_TextLabel24"].TextWrapped = true
Converted["_TextLabel24"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel24"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel24"].BackgroundTransparency = 1
Converted["_TextLabel24"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel24"].BorderSizePixel = 0
Converted["_TextLabel24"].Position = UDim2.new(0.325396746, 0, 0.5, 0)
Converted["_TextLabel24"].Size = UDim2.new(0.571794152, 0, 1, 0)
Converted["_TextLabel24"].Parent = Converted["_waterButton"]

Converted["_UITextSizeConstraint59"].MaxTextSize = 30
Converted["_UITextSizeConstraint59"].Parent = Converted["_TextLabel24"]

Converted["_keybutton14"].Font = Enum.Font.FredokaOne
Converted["_keybutton14"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton14"].PlaceholderText = "-"
Converted["_keybutton14"].Text = ""
Converted["_keybutton14"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton14"].TextScaled = true
Converted["_keybutton14"].TextSize = 15
Converted["_keybutton14"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_keybutton14"].TextWrapped = true
Converted["_keybutton14"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_keybutton14"].BackgroundColor3 = Color3.fromRGB(45.00000111758709, 53.00000064074993, 72.00000330805779)
Converted["_keybutton14"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_keybutton14"].BorderSizePixel = 0
Converted["_keybutton14"].Position = UDim2.new(0.800000012, 0, 0.5, 0)
Converted["_keybutton14"].Size = UDim2.new(0.180663973, 0, 0.756362855, 0)
Converted["_keybutton14"].Name = "keybutton"
Converted["_keybutton14"].Parent = Converted["_waterButton"]

Converted["_UICorner58"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner58"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner58"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner58"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner58"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner58"].Parent = Converted["_keybutton14"]

Converted["_UITextSizeConstraint60"].MaxTextSize = 15
Converted["_UITextSizeConstraint60"].Parent = Converted["_keybutton14"]

Converted["_UIStroke11"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke11"].Thickness = 2
Converted["_UIStroke11"].Parent = Converted["_waterButton"]

Converted["_UIListLayout3"].Padding = UDim.new(0, 9)
Converted["_UIListLayout3"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout3"].Parent = Converted["_movi"]

Converted["_ScrollingFrame2"].ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ScrollingFrame2"].ScrollBarThickness = 0
Converted["_ScrollingFrame2"].Active = true
Converted["_ScrollingFrame2"].BackgroundColor3 = Color3.fromRGB(52.000000700354576, 61.00000016391277, 83.00000265240669)
Converted["_ScrollingFrame2"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ScrollingFrame2"].BorderSizePixel = 0
Converted["_ScrollingFrame2"].Position = UDim2.new(0, 0, 0.659160435, 0)
Converted["_ScrollingFrame2"].Size = UDim2.new(0.995558858, 0, 0.340449572, 0)
Converted["_ScrollingFrame2"].Parent = Converted["_movi"]

Converted["_UIPadding10"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding10"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding10"].PaddingRight = UDim.new(0, 10)
Converted["_UIPadding10"].PaddingTop = UDim.new(0, 10)
Converted["_UIPadding10"].Parent = Converted["_ScrollingFrame2"]

Converted["_RunButton"].Font = Enum.Font.FredokaOne
Converted["_RunButton"].Text = ""
Converted["_RunButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_RunButton"].TextScaled = true
Converted["_RunButton"].TextSize = 14
Converted["_RunButton"].TextWrapped = true
Converted["_RunButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_RunButton"].BackgroundColor3 = Color3.fromRGB(70.00000342726707, 81.00000277161598, 111.00000098347664)
Converted["_RunButton"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_RunButton"].BorderSizePixel = 0
Converted["_RunButton"].Position = UDim2.new(0.034397617, 0, 0.489635795, 0)
Converted["_RunButton"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_RunButton"].Name = "RunButton"
Converted["_RunButton"].Parent = Converted["_ScrollingFrame2"]

Converted["_UITextSizeConstraint61"].MaxTextSize = 20
Converted["_UITextSizeConstraint61"].Parent = Converted["_RunButton"]

Converted["_UICorner59"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner59"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner59"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner59"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner59"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner59"].Parent = Converted["_RunButton"]

Converted["_GirarButton"].Font = Enum.Font.FredokaOne
Converted["_GirarButton"].Text = ""
Converted["_GirarButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_GirarButton"].TextScaled = true
Converted["_GirarButton"].TextSize = 14
Converted["_GirarButton"].TextWrapped = true
Converted["_GirarButton"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_GirarButton"].BackgroundColor3 = Color3.fromRGB(70.00000342726707, 81.00000277161598, 111.00000098347664)
Converted["_GirarButton"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_GirarButton"].BorderSizePixel = 0
Converted["_GirarButton"].Position = UDim2.new(0.538863838, 0, 0.148967803, 0)
Converted["_GirarButton"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_GirarButton"].Name = "GirarButton"
Converted["_GirarButton"].Parent = Converted["_ScrollingFrame2"]

Converted["_UITextSizeConstraint62"].MaxTextSize = 20
Converted["_UITextSizeConstraint62"].Parent = Converted["_GirarButton"]

Converted["_UICorner60"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner60"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner60"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner60"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner60"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner60"].Parent = Converted["_GirarButton"]

Converted["_UICorner61"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner61"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner61"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner61"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner61"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner61"].Parent = Converted["_ScrollingFrame2"]

Converted["_UIGridLayout5"].CellPadding = UDim2.new(0.0199999996, 0, 0.00999999978, 0)
Converted["_UIGridLayout5"].CellSize = UDim2.new(0.49000001, 0, 0.100000001, 0)
Converted["_UIGridLayout5"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIGridLayout5"].Parent = Converted["_ScrollingFrame2"]

Converted["_UIPadding11"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding11"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding11"].PaddingRight = UDim.new(0, 10)
Converted["_UIPadding11"].PaddingTop = UDim.new(0, 10)
Converted["_UIPadding11"].Parent = Converted["_movi"]

-- Fake Module Scripts:

local fake_module_scripts = {}


-- Fake Local Scripts:

local function BISJ_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.MenuButtons
    local script = Instance.new("LocalScript")
    script.Name = "MenuButtons"
    script.Parent = Converted["_mainFrame"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	
	local mainFrame = script.Parent
	local menu = mainFrame:WaitForChild("menu")
	
	-- BOTÕES
	local configButton = menu:WaitForChild("ConfigButton")
	local moviButton = menu:WaitForChild("MoviButton")
	local animaButton = menu:WaitForChild("animaButton")
	local stalkerButton = menu:WaitForChild("stalkerButton")
	local voxButton = menu:WaitForChild("voxupButton")
	local chatButton = menu:WaitForChild("ChatButton")
	
	-- FRAMES
	local configUS = mainFrame:WaitForChild("configUS")
	local movi = mainFrame:WaitForChild("movi")
	local animacoes = mainFrame:WaitForChild("animações")
	local stalker = mainFrame:WaitForChild("stalker")
	local voxUp = mainFrame:WaitForChild("voxUp")
	local chatFrame = mainFrame:WaitForChild("ChatFrame")
	
	-- ESCONDER TODOS
	local function esconderTudo()
		configUS.Visible = false
		movi.Visible = false
		animacoes.Visible = false
		stalker.Visible = false
		voxUp.Visible = false
		chatFrame.Visible = false
	end
	
	-- ABRIR CONFIG
	local function abrirConfig()
		esconderTudo()
		configUS.Visible = true
	end
	
	-- ABRIR MOVIMENTO
	local function abrirMovi()
		esconderTudo()
		movi.Visible = true
	end
	
	-- ABRIR ANIMAÇÕES
	local function abrirAnimacoes()
		esconderTudo()
		animacoes.Visible = true
	end
	
	-- ABRIR STALKER
	local function abrirStalker()
		esconderTudo()
		stalker.Visible = true
	end
	
	-- ABRIR VOX UP
	local function abrirVox()
		esconderTudo()
		voxUp.Visible = true
	end
	
	-- ABRIR CHAT
	local function abrirChat()
		esconderTudo()
		chatFrame.Visible = true
	end
	
	-- CONEXÕES
	configButton.MouseButton1Click:Connect(abrirConfig)
	moviButton.MouseButton1Click:Connect(abrirMovi)
	animaButton.MouseButton1Click:Connect(abrirAnimacoes)
	stalkerButton.MouseButton1Click:Connect(abrirStalker)
	voxButton.MouseButton1Click:Connect(abrirVox)
	chatButton.MouseButton1Click:Connect(abrirChat)
	
	-- MENU PADRÃO
	abrirConfig()
	
end
local function CGZPJES_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.FotoConfig
    local script = Instance.new("LocalScript")
    script.Name = "FotoConfig"
    script.Parent = Converted["_mainFrame"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local Players = game:GetService("Players")
	
	local player = Players.LocalPlayer
	
	local mainFrame = script.Parent
	local configUS = mainFrame:WaitForChild("configUS")
	local imageLabel = configUS:WaitForChild("ImageLabel")
	
	-- espera player carregar
	repeat task.wait() until player.UserId ~= 0
	
	local userId = player.UserId
	
	local thumbnailType = Enum.ThumbnailType.HeadShot
	local thumbnailSize = Enum.ThumbnailSize.Size420x420
	
	local content, isReady = Players:GetUserThumbnailAsync(userId, thumbnailType, thumbnailSize)
	
	while not isReady do
		task.wait(0.5)
		content, isReady = Players:GetUserThumbnailAsync(userId, thumbnailType, thumbnailSize)
	end
	
	imageLabel.Image = content
	
end
local function UNWXH_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.H
    local script = Instance.new("LocalScript")
    script.Name = "H"
    script.Parent = Converted["_mainFrame"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local UserInputService = game:GetService("UserInputService")
	local SoundService = game:GetService("SoundService")
	
	local mainFrame = script.Parent
	
	local previousCleanup = mainFrame:FindFirstChild("HPXHCleanup")
	if previousCleanup and previousCleanup:IsA("BindableEvent") then
		previousCleanup:Fire()
		previousCleanup:Destroy()
	end
	local connections = {}
	local function connect(signal, callback)
		local connection = signal:Connect(callback)
		table.insert(connections, connection)
		return connection
	end
	local screenGui = mainFrame:FindFirstAncestorWhichIsA("ScreenGui")
	local mobileGui
	local releaseMobileInput
	
	-- =========================
	-- 🔊 SONS DOS BOTÕES
	-- =========================
	
	local hoverSound = Instance.new("Sound")
	hoverSound.Name = "HPXButtonHover"
	hoverSound.SoundId = "rbxassetid://6895079853"
	hoverSound.Volume =0.3
	hoverSound.Parent = SoundService
	
	local clickSound = Instance.new("Sound")
	clickSound.Name = "HPXButtonClick"
	clickSound.SoundId = "rbxassetid://124993589864467"
	clickSound.Volume = 0.3
	clickSound.Parent = SoundService
	
	
	local configuredButtons = setmetatable({}, { __mode = "k" })
	local function configurarBotao(obj)
	
		if obj:IsA("TextButton") or obj:IsA("ImageButton") then
			if configuredButtons[obj] then return end
			configuredButtons[obj] = true
	
			-- 🖱️ Passou o mouse
			connect(obj.MouseEnter, function()
				hoverSound:Stop()
				hoverSound:Play()
			end)
	
			-- 🖱️ Clicou
			connect(obj.Activated, function()
				clickSound:Stop()
				clickSound:Play()
			end)
	
		end
	end
	
	
	-- Configura os botões que já existem
	for _, obj in ipairs(mainFrame:GetDescendants()) do
		configurarBotao(obj)
	end
	
	-- Configura botões criados depois
	connect(mainFrame.DescendantAdded, function(obj)
		configurarBotao(obj)
	end)
	
	
	-- =========================
	-- 🔻 MINIMIZAR COM H
	-- =========================
	
	local function alternarPainel()
		if screenGui and not screenGui.Enabled then
			screenGui.Enabled = true
			mainFrame.Visible = true
		else
			mainFrame.Visible = not mainFrame.Visible
		end
	end
	
	connect(UserInputService.InputBegan, function(input, gameProcessed)
	
		if gameProcessed or UserInputService:GetFocusedTextBox() then
			return
		end
	
		if input.KeyCode == Enum.KeyCode.H then
	
			alternarPainel()
		end
	end)
	
	
	-- =========================
	-- 🖱️ MOVER PAINEL
	-- =========================
	
	local movendo = false
	local inicioMouse
	local inicioFrame
	
	connect(mainFrame.InputBegan, function(input)
	
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
	
			movendo = true
	
			inicioMouse = input.Position
			inicioFrame = mainFrame.Position
		end
	end)
	
	connect(mainFrame.InputEnded, function(input)
	
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			movendo = false
		end
	end)
	
	connect(UserInputService.InputChanged, function(input)
	
		if movendo and input.UserInputType == Enum.UserInputType.MouseMovement then
	
			local delta = input.Position - inicioMouse
	
			mainFrame.Position = UDim2.new(
				inicioFrame.X.Scale,
				inicioFrame.X.Offset + delta.X,
	
				inicioFrame.Y.Scale,
				inicioFrame.Y.Offset + delta.Y
			)
		end
	end)
	
	-- Atalho mobile fora do mainFrame: continua acessivel com o painel fechado.
	if screenGui and screenGui.Parent then
		mobileGui = Instance.new("ScreenGui")
		mobileGui.Name = "HPXMobileShortcut"
		mobileGui.ResetOnSpawn = false
		mobileGui.Enabled = false
		mobileGui.DisplayOrder = screenGui.DisplayOrder + 1
		mobileGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		mobileGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
		mobileGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
		mobileGui.ClipToDeviceSafeArea = true
		mobileGui.Parent = screenGui.Parent
	
		local bounds = Instance.new("Frame")
		bounds.Name = "LimitesDaTela"
		bounds.BackgroundTransparency = 1
		bounds.BorderSizePixel = 0
		bounds.Position = UDim2.fromScale(0, 0)
		bounds.Size = UDim2.fromScale(1, 1)
		bounds.Active = false
		bounds.Parent = mobileGui
	
		local shortcut = Instance.new("TextButton")
		shortcut.Name = "AbrirFecharHPX"
		shortcut.AnchorPoint = Vector2.new(0, 0)
		shortcut.Position = UDim2.fromScale(0.025, 0.45)
		shortcut.Size = UDim2.fromScale(0.12, 0.12)
		shortcut.BorderSizePixel = 0
		shortcut.BackgroundColor3 = Color3.fromRGB(10, 15, 30)
		shortcut.Text = ""
		shortcut.AutoButtonColor = false
		shortcut.Active = true
		shortcut.Parent = bounds
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0.5, 0)
		corner.Parent = shortcut
		-- Camadas suaves ao redor do circulo criam o brilho azul-escuro neon.
		for index, layer in ipairs({ { 8, 0.94 }, { 4, 0.78 } }) do
			local glow = Instance.new("UIStroke")
			glow.Name = "BrilhoAzul" .. index
			glow.Color = Color3.fromRGB(25, 65, 190)
			glow.Thickness = layer[1]
			glow.Transparency = layer[2]
			glow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			glow.Parent = shortcut
		end
		local border = Instance.new("UIStroke")
		border.Name = "BordaNeon"
		border.Color = Color3.fromRGB(25, 65, 190)
		border.Thickness = 2
		border.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		border.Parent = shortcut
		local cat = Instance.new("ImageLabel")
		cat.Name = "GatoDrucord"
		cat.BackgroundTransparency = 1
		cat.AnchorPoint = Vector2.new(0.5, 0.5)
		cat.Position = UDim2.fromScale(0.5, 0.5)
		cat.Size = UDim2.fromScale(0.76, 0.76)
		cat.Image = "rbxassetid://103468753888091"
		cat.ScaleType = Enum.ScaleType.Fit
		cat.Active = false
		cat.Parent = shortcut
	
		local pointer
		local pointerConnection
		-- Keep the release state until Activated fires, regardless of event order.
		local gestures = setmetatable({}, { __mode = "k" })
		local buttonPixels = 44
		local function finishPointer(input, canceled)
			if not pointer or (input and input ~= pointer) then return end
			local gesture = gestures[pointer]
			if gesture then
				gesture.finished = true
				gesture.canceled = gesture.canceled or canceled or pointer.UserInputState == Enum.UserInputState.Cancel
			end
			pointer = nil
			if pointerConnection then pointerConnection:Disconnect(); pointerConnection = nil end
		end
		releaseMobileInput = function() finishPointer(nil, true) end
		local function pointerPosition(input)
			return Vector2.new(input.Position.X, input.Position.Y)
		end
		local function clampShortcut(x, y)
			local width, height = bounds.AbsoluteSize.X, bounds.AbsoluteSize.Y
			if width <= 0 or height <= 0 then return end
			local remainingX = math.max(0, width - buttonPixels)
			local remainingY = math.max(0, height - buttonPixels)
			local marginX = math.min(8, remainingX / 2)
			local marginY = math.min(8, remainingY / 2)
			x = math.clamp(x, marginX, remainingX - marginX)
			y = math.clamp(y, marginY, remainingY - marginY)
			shortcut.Position = UDim2.fromScale(x / width, y / height)
		end
		local function fitShortcut()
			local width, height = bounds.AbsoluteSize.X, bounds.AbsoluteSize.Y
			if width <= 0 or height <= 0 then return end
			-- Alvo de toque legivel, limitado ate em uma janela muito pequena.
			buttonPixels = math.min(math.clamp(math.min(width, height) * 0.12, 44, 60), width, height)
			shortcut.Size = UDim2.fromScale(buttonPixels / width, buttonPixels / height)
			clampShortcut(shortcut.Position.X.Scale * width, shortcut.Position.Y.Scale * height)
		end
		local function updateMobileVisibility()
			-- Touch-first tambem permite testar no emulador mobile do Studio.
			mobileGui.Enabled = UserInputService.TouchEnabled
				and (not UserInputService.KeyboardEnabled or UserInputService.PreferredInput == Enum.PreferredInput.Touch)
			if not mobileGui.Enabled then finishPointer(nil, true) end
			fitShortcut()
		end
		local function updateShortcutState()
			local open = mainFrame.Visible and screenGui.Enabled
			shortcut:SetAttribute("PainelAberto", open)
		end
		local function beginPointer(input)
			if not mobileGui.Enabled then return end
			if input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
			if pointer and (pointer.UserInputState == Enum.UserInputState.End or pointer.UserInputState == Enum.UserInputState.Cancel) then finishPointer(pointer) end
			if pointer == input then return end
			if pointer then gestures[input] = { canceled = true }; return end
			pointer = input
			gestures[input] = {
				start = pointerPosition(input),
				buttonStart = Vector2.new(shortcut.Position.X.Scale * bounds.AbsoluteSize.X, shortcut.Position.Y.Scale * bounds.AbsoluteSize.Y),
				dragged = false, canceled = false, activated = false,
			}
			if input.Changed then
				pointerConnection = input.Changed:Connect(function(property)
					if property == "UserInputState" and (input.UserInputState == Enum.UserInputState.End or input.UserInputState == Enum.UserInputState.Cancel) then
						finishPointer(input)
					end
				end)
			end
		end
		connect(shortcut.InputBegan, beginPointer)
		connect(cat.InputBegan, beginPointer)
		connect(UserInputService.InputChanged, function(input)
			if not pointer then return end
			local mouseDrag = pointer.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement
			if input ~= pointer and not mouseDrag then return end
			local gesture = gestures[pointer]
			local delta = pointerPosition(input) - gesture.start
			if delta.Magnitude >= math.max(12, buttonPixels * 0.25) then gesture.dragged = true end
			if gesture.dragged then clampShortcut(gesture.buttonStart.X + delta.X, gesture.buttonStart.Y + delta.Y) end
		end)
		connect(UserInputService.InputEnded, function(input)
			if not pointer then return end
			if input ~= pointer and not (pointer.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1) then return end
			finishPointer(pointer, input.UserInputState == Enum.UserInputState.Cancel)
		end)
		connect(shortcut.Activated, function(input)
			if not mobileGui.Enabled then return end
			if input and input.UserInputState == Enum.UserInputState.Cancel then return end
			local gesture = input and gestures[input]
			if gesture and (gesture.dragged or gesture.canceled or gesture.activated) then return end
			if pointer and input and input ~= pointer then return end
			if gesture then gesture.activated = true end
			-- The panel action must not depend on a notification/click sound loading.
			alternarPainel()
			pcall(function() clickSound:Stop(); clickSound:Play() end)
		end)
		connect(UserInputService.WindowFocusReleased, function() finishPointer(nil, true) end)
		connect(bounds:GetPropertyChangedSignal("AbsoluteSize"), function()
			fitShortcut()
			if pointer then
				local gesture = gestures[pointer]
				gesture.start = pointerPosition(pointer)
				gesture.buttonStart = Vector2.new(shortcut.Position.X.Scale * bounds.AbsoluteSize.X, shortcut.Position.Y.Scale * bounds.AbsoluteSize.Y)
			end
		end)
		connect(UserInputService:GetPropertyChangedSignal("TouchEnabled"), updateMobileVisibility)
		connect(UserInputService:GetPropertyChangedSignal("KeyboardEnabled"), updateMobileVisibility)
		connect(UserInputService:GetPropertyChangedSignal("PreferredInput"), updateMobileVisibility)
		connect(mainFrame:GetPropertyChangedSignal("Visible"), updateShortcutState)
		connect(screenGui:GetPropertyChangedSignal("Enabled"), updateShortcutState)
		updateMobileVisibility()
		updateShortcutState()
		task.defer(fitShortcut)
	end
	
	-- Soltar fora do painel nao deve deixar o arrasto do mouse preso.
	connect(UserInputService.InputEnded, function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then movendo = false end
	end)
	connect(UserInputService.WindowFocusReleased, function() movendo = false end)
	
	local cleaned = false
	local function cleanup()
		if cleaned then return end
		cleaned = true
		if releaseMobileInput then releaseMobileInput() end
		for _, connection in ipairs(connections) do connection:Disconnect() end
		table.clear(connections)
		if mobileGui then mobileGui:Destroy() end
		hoverSound:Destroy()
		clickSound:Destroy()
	end
	local cleanupEvent = Instance.new("BindableEvent")
	cleanupEvent.Name = "HPXHCleanup"
	cleanupEvent.Parent = mainFrame
	connect(cleanupEvent.Event, cleanup)
	connect(mainFrame.Destroying, cleanup)
	
end
local function VHTGKW_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.configUS.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_configUS"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local player = game.Players.LocalPlayer
	
	local usernameLabel = script.Parent:WaitForChild("username")
	
	usernameLabel.Text = player.DisplayName .. " ( " .. player.Name .. " )"
end
local function JBVCWNT_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.configUS.pingLabel.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_pingLabel"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local Stats = game:GetService("Stats")
	
	local pingLabel = script.Parent
	
	pingLabel.BackgroundTransparency = 1
	pingLabel.TextStrokeTransparency = 1
	pingLabel.Visible = true
	
	while true do
		local ping = 0
	
		local success, result = pcall(function()
			return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
		end)
	
		if success and result then
			ping = math.floor(result)
		end
	
		pingLabel.Text = "PING: " .. ping .. " ms"
	
		if ping <= 60 then
			pingLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
		elseif ping <= 120 then
			pingLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
		else
			pingLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
		end
	
		task.wait(1)
	end
end
local function NQLTF_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.configUS.fpsLabel.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_fpsLabel"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local RunService = game:GetService("RunService")
	
	local fpsLabel = script.Parent
	
	fpsLabel.BackgroundTransparency = 1
	fpsLabel.TextStrokeTransparency = 1
	
	local fps = 0
	local frames = 0
	local lastTime = tick()
	
	RunService.RenderStepped:Connect(function()
		frames += 1
	
		if tick() - lastTime >= 1 then
			fps = frames
			frames = 0
			lastTime = tick()
	
			fpsLabel.Text = "FPS: " .. fps
	
			-- 🟢 FPS bom
			if fps >= 50 then
				fpsLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
	
				-- 🟡 FPS médio
			elseif fps >= 30 then
				fpsLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
	
				-- 🔴 FPS ruim
			else
				fpsLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
			end
		end
	end)
end
local function OPOX_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.configUS.platformLabel.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_platformLabel"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local UserInputService = game:GetService("UserInputService")
	
	local platformLabel = script.Parent
	
	platformLabel.BackgroundTransparency = 1
	platformLabel.TextStrokeTransparency = 1
	
	local plataforma = "Unknown"
	
	-- 📱 Mobile
	if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
		plataforma = "📱 Mobile"
	
		-- 🎮 Console
	elseif UserInputService.GamepadEnabled then
		plataforma = "🎮 Console"
	
		-- 💻 PC
	else
		plataforma = "💻 PC"
	end
	
	platformLabel.Text = "PLATAFORMA: " .. plataforma
end
local function PZEJBJM_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.animações.ScrollingFrame.Naoya.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_Naoya"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- NAOYA ZENIN | BOOSTER DE CORRIDA R15 | LocalScript do botao Naoya
	-- O botao liga/desliga o sistema; a tecla configurada no keybutton tambem alterna.
	-- R: 0 > 1 > 2 > 3 em movimento com W/A/S/D; 3 > 0 tambem parado.
	-- Efeitos adaptados do Fly: vento, sons, blur, FOV e camera shake.
	-- V13: evita prender o avatar ao restaurar colisoes de pedras e MeshParts.
	-- Vidros permanecem ate contato e nao adicionam velocidade diretamente.
	
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local UIS = game:GetService("UserInputService")
	local TweenService = game:GetService("TweenService")
	local SoundService = game:GetService("SoundService")
	local Lighting = game:GetService("Lighting")
	local Debris = game:GetService("Debris")
	local player = Players.LocalPlayer
	if not player then return end
	
	-- Ajuste estas velocidades conforme o jogo. O servidor pode restringir velocidade no cliente.
	local CONFIG = {
		KEY = Enum.KeyCode.R,
		SETTINGS_KEY = Enum.KeyCode.N,
		SPEEDS = { [1] = 32, [2] = 52, [3] = 100 },
		MAX_SPEED = 100, -- limite de velocidade configuravel para os tres boosters
		FOVS = { [1] = 82, [2] = 94, [3] = 106 },
		ANIMS = {
			[1] = "rbxassetid://76265305721739",
			[2] = "rbxassetid://107617690466299",
			[3] = "rbxassetid://118661893313783",
		},
		IMPULSE = { [1] = 10, [2] = 17, [3] = 34 }, -- impulso horizontal extra (studs/s)
		IMPULSE_DURATION = 0.22,
		CAMERA_SHAKE = 1.0, -- altere para 0 para desativar
		FOV_SMOOTH = 5,
		SPEED_SMOOTH = 5,
		VFX = true,
		SFX = true,
		HUD = true,
		-- Efeitos especiais exclusivos do terceiro booster.
		PROJECTION_AFTERIMAGES = true,
		AFTERIMAGE_INTERVAL = 0.12, -- menor custo por segundo
		AFTERIMAGE_DURATION = 0.65,
		MAX_AFTERIMAGE_PARTS = 48, -- inclui cabelo, chapeus e demais acessorios
		PROJECTION_GLASS = true,
		GLASS_INTERVAL_MIN = 0.9,
		GLASS_INTERVAL_MAX = 1.55,
		GLASS_DISTANCE = 17,
		GLASS_WIDTH = 7,
		GLASS_HEIGHT = 7.5,
		GLASS_BREAK_DISTANCE = 3.2,
		GLASS_BREAK_SFX = "rbxassetid://138078249517696",
		GLASS_LIFETIME = 60, -- segundos ate um vidro inteiro se estilhacar sozinho
		MAX_GLASS_PANELS = 32, -- limita o numero de espelhos pendentes por desempenho
		GLASS_TO_BOOST2 = 2,
		GLASS_TO_BOOST3 = 3,
		BOOST3_NOCLIP = true,
		NOCLIP_SCAN_INTERVAL = 0.05, -- busca limitada a 20 vezes/segundo
		NOCLIP_LOOKAHEAD = 10, -- antecipa obstaculos em alta velocidade
	
	}
	
	-- Finaliza uma execução anterior sem duplicar RenderStepped ou tecla R.
	local function iniciar()
		local environment = (type(getgenv) == "function" and getgenv()) or _G
		if type(environment.NaoyaBoosterStop) == "function" then
			pcall(environment.NaoyaBoosterStop)
		end
		local alive = true
		local connections = {}
		local function connect(signal, callback)
			local conn = signal:Connect(callback)
			table.insert(connections, conn)
			return conn
		end
		local level = 0
		-- Passos personalizados por material; no Booster 0 tambem funciona.
		local MaterialSounds = {
			[Enum.Material.Grass] = "rbxassetid://507863105",
			[Enum.Material.Metal] = "rbxassetid://944089664",
			[Enum.Material.DiamondPlate] = "rbxassetid://944089664",
			[Enum.Material.Pebble] = "rbxassetid://944090255",
			[Enum.Material.Wood] = "rbxassetid://944075408",
			[Enum.Material.WoodPlanks] = "rbxassetid://944075408",
			[Enum.Material.Plastic] = "rbxassetid://944075408",
			[Enum.Material.SmoothPlastic] = "rbxassetid://944075408",
			[Enum.Material.Sand] = "rbxassetid://944090255",
			[Enum.Material.Brick] = "rbxassetid://4981969796",
			[Enum.Material.Cobblestone] = "rbxassetid://4981969796",
			[Enum.Material.Concrete] = "rbxassetid://944075408",
			[Enum.Material.CorrodedMetal] = "rbxassetid://4981969796",
			[Enum.Material.Fabric] = "rbxassetid://4981969796",
			[Enum.Material.Foil] = "rbxassetid://4981969796",
			[Enum.Material.ForceField] = "rbxassetid://4981969796",
			[Enum.Material.Glass] = "rbxassetid://944075408",
			[Enum.Material.Granite] = "rbxassetid://944075408",
			[Enum.Material.Ice] = "rbxassetid://4981969796",
			[Enum.Material.Marble] = "rbxassetid://944075408",
			[Enum.Material.Neon] = "rbxassetid://4981969796",
			[Enum.Material.Slate] = "rbxassetid://944075408",
		}
		local DEFAULT_FOOTSTEP = "rbxasset://sounds/action_footsteps_plastic.mp3"
		local footConnections = {}
		local footSoundOriginals = {}
		local function clearFootsteps()
			for _, con in ipairs(footConnections) do con:Disconnect() end
			table.clear(footConnections)
			for s, id in pairs(footSoundOriginals) do
				if s.Parent then pcall(function() s.SoundId = id end) end
				footSoundOriginals[s] = nil
			end
		end
		local function attachFootsteps(h, r)
			clearFootsteps()
			local function update()
				local runningSound = r:FindFirstChild("Running")
				if runningSound and runningSound:IsA("Sound") then
					if footSoundOriginals[runningSound] == nil then
						footSoundOriginals[runningSound] = runningSound.SoundId
					end
					local wanted = MaterialSounds[h.FloorMaterial] or DEFAULT_FOOTSTEP
					if runningSound.SoundId ~= wanted then runningSound.SoundId = wanted end
				end
			end
			footConnections[#footConnections + 1] = h:GetPropertyChangedSignal("FloorMaterial"):Connect(update)
			footConnections[#footConnections + 1] = r.ChildAdded:Connect(function(child)
				if child.Name == "Running" and child:IsA("Sound") then update() end
			end)
			update()
		end
		local char, humanoid, root, animator
		local tracks = {}
		local selectedTrack
		local originalWalkSpeed = 16
		local originalFOV = workspace.CurrentCamera and workspace.CurrentCamera.FieldOfView or 70
		local currentSpeed = originalWalkSpeed
		local currentFOV = originalFOV
		local trauma = 0
		local impulseRemaining = 0
		local lastPress = 0
		local previousLook = Vector3.new(0, 0, -1)
		local blur = Instance.new("BlurEffect")
		blur.Name = "NaoyaMotionBlur"
		blur.Size = 0
		blur.Parent = Lighting
	
		local soundFolder = Instance.new("Folder")
		soundFolder.Name = "NaoyaBoosterSounds"
		soundFolder.Parent = SoundService
		local function sound(id, looped)
			local s = Instance.new("Sound")
			s.SoundId = id
			s.Looped = looped or false
			s.Volume = 0
			s.Parent = soundFolder
			return s
		end
		local lowWind = sound("rbxassetid://119669684568685", true)
		local highWind = sound("rbxassetid://139956407844683", true)
		local boostSounds = {
			"rbxassetid://6341248673",
			"rbxassetid://9120698415",
			"rbxassetid://9119382493",
		}
		if CONFIG.SFX then lowWind:Play(); highWind:Play() end
	
		local linePart = Instance.new("Part")
		linePart.Name = "NaoyaCameraSpeedLines"
		linePart.Size = Vector3.new(1, 1, 1)
		linePart.Anchored = true
		linePart.CanCollide = false
		linePart.CanTouch = false
		linePart.CanQuery = false
		linePart.CastShadow = false
		linePart.Transparency = 1
		linePart.Parent = workspace
		local lineEmitter = Instance.new("ParticleEmitter")
		lineEmitter.Name = "WindSpeedLines"
		lineEmitter.Texture = "rbxassetid://2597342345"
		lineEmitter.EmissionDirection = Enum.NormalId.Front
		lineEmitter.Orientation = Enum.ParticleOrientation.VelocityParallel
		lineEmitter.Rate = 0
		lineEmitter.Lifetime = NumberRange.new(0.15, 0.32)
		lineEmitter.Speed = NumberRange.new(60, 110)
		lineEmitter.SpreadAngle = Vector2.new(65, 65)
		lineEmitter.LightEmission = 0.85
		lineEmitter.Size = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.1, 0.55),
			NumberSequenceKeypoint.new(0.82, 0.4),
			NumberSequenceKeypoint.new(1, 0),
		})
		lineEmitter.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.1, 0.32),
			NumberSequenceKeypoint.new(0.75, 0.32),
			NumberSequenceKeypoint.new(1, 1),
		})
		lineEmitter.Color = ColorSequence.new(Color3.new(1, 1, 1))
		lineEmitter.Parent = linePart
	
		-- Poeira / vento atrás dos pés, apenas visual no cliente.
		local dustA, dustEmitter
		local function clearDust()
			if dustA then dustA:Destroy() end
			dustA, dustEmitter = nil, nil
		end
		local function createDust()
			clearDust()
			if not root then return end
			dustA = Instance.new("Attachment")
			dustA.Name = "NaoyaWindTrail"
			dustA.Position = Vector3.new(0, -2.4, 0.9)
			dustA.Parent = root
			dustEmitter = Instance.new("ParticleEmitter")
			dustEmitter.Name = "GroundWind"
			dustEmitter.Texture = "rbxassetid://2597342345"
			dustEmitter.Rate = 0
			dustEmitter.Lifetime = NumberRange.new(0.17, 0.32)
			dustEmitter.Speed = NumberRange.new(7, 15)
			dustEmitter.Drag = 4
			dustEmitter.SpreadAngle = Vector2.new(35, 35)
			dustEmitter.EmissionDirection = Enum.NormalId.Back
			dustEmitter.Size = NumberSequence.new(0.35, 0)
			dustEmitter.Transparency = NumberSequence.new(0.48, 1)
			dustEmitter.Color = ColorSequence.new(Color3.fromRGB(205, 226, 255))
			dustEmitter.Parent = dustA
		end
	
		-- Projection Sorcery: quadros fantasmas de 24 FPS + placas quebraveis.
		-- Tudo puramente visual/client-side. Nao cria obstaculos fisicos nem afeta outros jogadores.
		local projectionFolder = Instance.new("Folder")
		projectionFolder.Name = "NaoyaProjectionFrames"
		projectionFolder.Parent = workspace
		local ghostClock = 0
		local glassClock = 0
		local nextGlassDelay = 1.1
		local glassPanels = {}
		local brokenCount = 0
		local stageMirrorCount = 0 -- espelhos coletados no booster atual
		local setLevel -- definido mais abaixo; usado ao quebrar os espelhos
		local restoreCollisions -- definido antes do loop principal
		local previousRootPosition = nil
		local ghostSerial = 0
	
		-- Limpa os espelhos somente ao encerrar o script ou reiniciar o personagem.
		-- Alternar boosters NAO apaga espelhos que ainda estao inteiros.
		local function resetProjection()
			ghostClock = 0
			glassClock = 0
			previousRootPosition = nil
			for _, child in ipairs(projectionFolder:GetChildren()) do child:Destroy() end
			table.clear(glassPanels)
		end
	
		local function numberOfPanels()
			local count = 0
			for _, data in ipairs(glassPanels) do
				if data.model and data.model.Parent then count += 1 end
			end
			return count
		end
	
		local function makeNeonPart(name, size, cf, color, transparency, parent)
			local part = Instance.new("Part")
			part.Name = name
			part.Anchored = true
			part.CanCollide = false
			part.CanTouch = false
			part.CanQuery = false
			part.CastShadow = false
			part.Material = Enum.Material.Neon
			part.Color = color
			part.Transparency = transparency
			part.Size = size
			part.CFrame = cf
			part.Parent = parent
			return part
		end
	
		-- Cada copia e um quadro congelado: azul escuro perto do inicio do rastro,
		-- azul claro em outros quadros, todos clareando e ficando transparentes com o tempo.
		local GHOST_PALETTE = {
			Color3.fromRGB(37, 59, 150),   -- azul noturno
			Color3.fromRGB(60, 101, 210),  -- azul profundo
			Color3.fromRGB(74, 152, 249),  -- azul eletrico
			Color3.fromRGB(143, 206, 255), -- azul claro
			Color3.fromRGB(92, 125, 217),  -- lilas azulado
		}
		local function spawnAfterimage()
			if not char or not root or level ~= 3 then return end
			ghostSerial += 1
			local ghost = Instance.new("Model")
			ghost.Name = "ProjectionFrame_" .. ghostSerial
			ghost.Parent = projectionFolder
			local count = 0
			local index = ((ghostSerial - 1) % #GHOST_PALETTE) + 1
			local tint = GHOST_PALETTE[index]
			local initialTransparency = ({0.43, 0.51, 0.61, 0.68, 0.57})[index]
			for _, original in ipairs(char:GetDescendants()) do
				if original:IsA("BasePart") and original.Name ~= "HumanoidRootPart" then
					if count >= CONFIG.MAX_AFTERIMAGE_PARTS then break end
					count += 1
					local ok, copy = pcall(function() return original:Clone() end)
					if ok and copy then
						for _, descendant in ipairs(copy:GetDescendants()) do
							if descendant:IsA("Script") or descendant:IsA("LocalScript")
								or descendant:IsA("ModuleScript") or descendant:IsA("JointInstance")
								or descendant:IsA("Constraint") or descendant:IsA("Attachment")
								or descendant:IsA("ParticleEmitter") or descendant:IsA("Trail")
								or descendant:IsA("Decal") or descendant:IsA("Texture")
								or descendant:IsA("SurfaceAppearance") then
								descendant:Destroy()
							end
						end
						copy.Name = "BlueProjection_" .. original.Name
						copy.Anchored = true
						copy.CanCollide = false
						copy.CanTouch = false
						copy.CanQuery = false
						copy.CastShadow = false
						if copy:IsA("MeshPart") then
							pcall(function() copy.TextureID = "" end)
						end
						for _, mesh in ipairs(copy:GetDescendants()) do
							if mesh:IsA("SpecialMesh") then
								pcall(function() mesh.TextureId = "" end)
							end
						end
						copy.Material = Enum.Material.Neon
						copy.Color = tint
						copy.Transparency = initialTransparency
						copy.CFrame = original.CFrame
						copy.Parent = ghost
						TweenService:Create(copy,
							TweenInfo.new(CONFIG.AFTERIMAGE_DURATION, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
							{Transparency = 1, Color = Color3.fromRGB(185, 226, 255)}):Play()
					end
				end
			end
			Debris:AddItem(ghost, CONFIG.AFTERIMAGE_DURATION + 0.08)
		end
	
		local function makeGlassPanel()
			if numberOfPanels() >= CONFIG.MAX_GLASS_PANELS or not root or not humanoid or level < 1 then return end
			local moveDir = humanoid.MoveDirection
			if moveDir.Magnitude < 0.2 then return end
			local direction = Vector3.new(moveDir.X, 0, moveDir.Z).Unit
			local center = root.Position + direction * CONFIG.GLASS_DISTANCE + Vector3.new(0, 1.0, 0)
			local cf = CFrame.lookAt(center, center - direction)
			local model = Instance.new("Model")
			model.Name = "ProjectionGlass24FPS"
			model.Parent = projectionFolder
			local w, h = CONFIG.GLASS_WIDTH, CONFIG.GLASS_HEIGHT
	
			-- Painel quase invisivel, como a imagem congelada de um quadro de animacao.
			local pane = makeNeonPart("TransparentProjection", Vector3.new(w,h,0.07), cf,
				Color3.fromRGB(148, 213, 255), 0.88, model)
			pane.Material = Enum.Material.Glass
			pane.Reflectance = 0.04
	
			local outlineColor = Color3.fromRGB(191, 230, 255)
			for _, x in ipairs({-w/2,w/2}) do
				makeNeonPart("ThinGlassEdge", Vector3.new(0.035,h,0.09),
					cf*CFrame.new(x,0,0), outlineColor, 0.35, model)
			end
			for _, y in ipairs({-h/2,h/2}) do
				makeNeonPart("ThinGlassEdge", Vector3.new(w,0.035,0.09),
					cf*CFrame.new(0,y,0), outlineColor, 0.35, model)
			end
			-- Reflexos finos / divisorias de quadros (nao paredes solidas).
			for i=1,4 do
				local x = (i-2.5)*w/5
				local y = math.sin(i*1.91)*h*0.24
				local len = 0.55 + (i%3)*0.3
				makeNeonPart("FaintReflection", Vector3.new(0.018,len,0.09),
					cf*CFrame.new(x,y,-0.05)*CFrame.Angles(0,0,math.rad(i*39)),
					outlineColor,0.73,model)
			end
			table.insert(glassPanels, {model=model, cf=cf, center=center, direction=direction, expiresAt=os.clock()+CONFIG.GLASS_LIFETIME})
		end
	
		local function breakGlass(data, timedOut)
			if not data or not data.model or not data.model.Parent then return end
			for i = #glassPanels, 1, -1 do
				if glassPanels[i] == data then table.remove(glassPanels, i); break end
			end
			-- Quando o prazo termina, o vidro estilhaca sem contar para a progressao.
			if not timedOut then
				brokenCount += 1
				-- Dois vidros no Boost 1 -> Boost 2; mais tres no Boost 2 -> Boost 3.
				if level == 1 or level == 2 then
					stageMirrorCount += 1
					local required = level == 1 and CONFIG.GLASS_TO_BOOST2 or CONFIG.GLASS_TO_BOOST3
					if stageMirrorCount >= required and setLevel then
						setLevel(level + 1, true)
					end
				end
			end
			trauma = math.min(1, trauma + 0.14)
			local center = data.center
			local cf = data.cf
			data.model:Destroy()
			local fragments = Instance.new("Folder")
			fragments.Name = "ProjectionShards"
			fragments.Parent = projectionFolder
			local shardCount = timedOut and 10 or 16
			for i=1,shardCount do
				local x = (math.random()-0.5)*CONFIG.GLASS_WIDTH
				local y = (math.random()-0.5)*CONFIG.GLASS_HEIGHT
				local origin = cf*CFrame.new(x,y,0)
				local width = 0.35+math.random()*0.75
				local height = 0.4+math.random()*1.0
				local part = makeNeonPart("BrokenFrame", Vector3.new(width,height,0.07),
					origin*CFrame.Angles(0,0,math.rad(math.random(-60,60))),
					Color3.fromRGB(174,224,255),0.57,fragments)
				part.Material = Enum.Material.Glass
				part.Reflectance = 0.06
				local drift = cf.RightVector*(x*0.38)+cf.UpVector*(y*0.43)
					+data.direction*(2.5+math.random()*3)
					+Vector3.new((math.random()-0.5)*2, math.random()*1.4, 0)
				TweenService:Create(part,TweenInfo.new(0.43+math.random()*0.2,
					Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
						CFrame=part.CFrame*CFrame.new(0,0,-0.12)
							+drift,
						Transparency=1,
					}):Play()
			end
			local burst = Instance.new("Part")
			burst.Name="GlassBurst"
			burst.Anchored=true
			burst.Transparency=1
			burst.CanCollide=false
			burst.CanQuery=false
			burst.CanTouch=false
			burst.CFrame=cf
			burst.Parent=fragments
			local sparkle = Instance.new("ParticleEmitter")
			sparkle.Texture="rbxassetid://2597342345"
			sparkle.Color=ColorSequence.new(Color3.fromRGB(115,205,255),Color3.fromRGB(236,249,255))
			sparkle.LightEmission=1
			sparkle.Lifetime=NumberRange.new(0.2,0.42)
			sparkle.Speed=NumberRange.new(8,18)
			sparkle.SpreadAngle=Vector2.new(180,180)
			sparkle.Rate=0
			sparkle.Size=NumberSequence.new(0.17,0)
			sparkle.Parent=burst
			sparkle:Emit(26)
			if CONFIG.SFX then
				local crash = Instance.new("Sound")
				crash.SoundId = CONFIG.GLASS_BREAK_SFX
				crash.Volume = 0.62
				crash.PlaybackSpeed = 1
				crash.Parent = burst
				crash:Play()
			end
			trauma = math.min(1,trauma+0.12)
			Debris:AddItem(fragments,1.4)
		end
	
		-- Testa a passagem pelo plano do espelho para nao perder colisao em alta velocidade.
		-- O espelho permanece visivel mesmo no boost 0, 1 ou 2 e quebra por contato.
		local function touchedGlass(data, startPos, endPos)
			if not data.model or not data.model.Parent then return false end
			local cf = data.cf
			local a = cf:PointToObjectSpace(startPos)
			local b = cf:PointToObjectSpace(endPos)
			local planeWidth = CONFIG.GLASS_WIDTH * 0.5 + 1.15
			local planeHeight = CONFIG.GLASS_HEIGHT * 0.5 + 1.7
			local planeTolerance = CONFIG.GLASS_BREAK_DISTANCE
			local dz = b.Z - a.Z
			local t = 1
			if math.abs(dz) > 0.0001 then
				t = math.clamp(-a.Z / dz, 0, 1)
			end
			local nearest = a:Lerp(b, t)
			local crossedPlane = (a.Z * b.Z <= 0)
			local close = math.abs(b.Z) <= planeTolerance or math.abs(a.Z) <= planeTolerance
			return (crossedPlane or close)
				and math.abs(nearest.X) <= planeWidth
				and math.abs(nearest.Y) <= planeHeight
				and math.min(math.abs(a.Z), math.abs(b.Z), math.abs(nearest.Z)) <= planeTolerance
		end
	
		local function updateProjection(dt, running)
			if not root or not humanoid then return end
			local currentPosition = root.Position
			local from = previousRootPosition or currentPosition
			previousRootPosition = currentPosition
	
			-- Espelhos que nao foram quebrados permanecem no mundo indefinidamente.
			for i = #glassPanels, 1, -1 do
				local data = glassPanels[i]
				if not data.model or not data.model.Parent then
					table.remove(glassPanels, i)
				elseif os.clock() >= data.expiresAt then
					breakGlass(data, true)
				elseif touchedGlass(data, from, currentPosition) then
					breakGlass(data, false)
				end
			end
	
			if level == 0 or not running or not CONFIG.VFX then
				ghostClock = 0
				glassClock = 0
				return
			end
			if level == 3 and CONFIG.PROJECTION_AFTERIMAGES then
				ghostClock += dt
				if ghostClock >= CONFIG.AFTERIMAGE_INTERVAL then
					ghostClock %= CONFIG.AFTERIMAGE_INTERVAL
					spawnAfterimage()
				end
			end
			if CONFIG.PROJECTION_GLASS then
				glassClock += dt
				if glassClock >= nextGlassDelay then
					glassClock = 0
					nextGlassDelay = CONFIG.GLASS_INTERVAL_MIN +
						math.random() * (CONFIG.GLASS_INTERVAL_MAX-CONFIG.GLASS_INTERVAL_MIN)
					makeGlassPanel()
				end
			end
		end
	
		local gui, statusLabel, settingsFrame, speedFields, bonusLabel
		if CONFIG.HUD then
			local pg = player:WaitForChild("PlayerGui")
			local previous = pg:FindFirstChild("NaoyaBoostHUD")
			if previous then previous:Destroy() end
			gui = Instance.new("ScreenGui")
			gui.Name = "NaoyaBoostHUD"
			gui.ResetOnSpawn = false
			gui.IgnoreGuiInset = true
			gui.Parent = pg
			-- Sem HUD na parte inferior: apenas o menu aberto com N.
			settingsFrame = Instance.new("Frame")
			settingsFrame.Name = "SpeedMenu"
			settingsFrame.AnchorPoint = Vector2.new(0.5,0.5)
			settingsFrame.Position = UDim2.new(0.5,0,0.5,0)
			settingsFrame.Size = UDim2.fromOffset(285,258)
			settingsFrame.BackgroundColor3 = Color3.fromRGB(13,23,38)
			settingsFrame.BorderSizePixel = 0
			settingsFrame.Visible = false
			settingsFrame.Parent = gui
			Instance.new("UICorner", settingsFrame).CornerRadius = UDim.new(0,12)
			local border = Instance.new("UIStroke",settingsFrame)
			border.Color = Color3.fromRGB(90,182,255)
			border.Transparency = 0.3
	
			local title = Instance.new("TextLabel")
			title.BackgroundTransparency = 1
			title.Position = UDim2.fromOffset(10,9)
			title.Size = UDim2.fromOffset(265,28)
			title.Text = "NAOYA  |  VELOCIDADES [N]"
			title.TextColor3 = Color3.fromRGB(191,231,255)
			title.Font = Enum.Font.GothamBold
			title.TextSize = 15
			title.Parent = settingsFrame
			speedFields = {}
			local MIN_SPEED, MAX_SPEED = 8, CONFIG.MAX_SPEED
			for i = 1, 3 do
				local y = 45 + (i - 1) * 45
				local label = Instance.new("TextLabel")
				label.BackgroundTransparency = 1
				label.Position = UDim2.fromOffset(12, y)
				label.Size = UDim2.fromOffset(98, 20)
				label.Text = "BOOST " .. i
				label.Font = Enum.Font.GothamBold
				label.TextColor3 = Color3.fromRGB(220, 240, 255)
				label.TextSize = 13
				label.TextXAlignment = Enum.TextXAlignment.Left
				label.Parent = settingsFrame
	
				local value = Instance.new("TextBox")
				value.Name = "Booster" .. i .. "Speed"
				value.Position = UDim2.fromOffset(214, y - 4)
				value.Size = UDim2.fromOffset(58, 27)
				value.BackgroundColor3 = Color3.fromRGB(24, 42, 60)
				value.TextColor3 = Color3.fromRGB(228, 246, 255)
				value.Font = Enum.Font.GothamBold
				value.TextSize = 14
				value.ClearTextOnFocus = false
				value.Text = tostring(CONFIG.SPEEDS[i])
				value.Parent = settingsFrame
				Instance.new("UICorner", value).CornerRadius = UDim.new(0, 6)
	
				local bar = Instance.new("Frame")
				bar.Name = "SpeedSlider" .. i
				bar.Position = UDim2.fromOffset(13, y + 23)
				bar.Size = UDim2.fromOffset(258, 8)
				bar.BackgroundColor3 = Color3.fromRGB(34, 55, 78)
				bar.BorderSizePixel = 0
				bar.Active = true
				bar.Parent = settingsFrame
				Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
	
				local fill = Instance.new("Frame")
				fill.Name = "Fill"
				fill.BackgroundColor3 = Color3.fromRGB(78, 184, 255)
				fill.BorderSizePixel = 0
				fill.Size = UDim2.fromScale(0, 1)
				fill.Parent = bar
				Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
	
				local knob = Instance.new("TextButton")
				knob.Name = "Handle"
				knob.Text = ""
				knob.Size = UDim2.fromOffset(17, 17)
				knob.AnchorPoint = Vector2.new(0.5, 0.5)
				knob.BackgroundColor3 = Color3.fromRGB(215, 244, 255)
				knob.BorderSizePixel = 0
				knob.Parent = bar
				Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
	
				local function apply(number)
					if type(number) ~= "number" or number ~= number then return end
					number = math.clamp(math.floor(number + 0.5), MIN_SPEED, MAX_SPEED)
					CONFIG.SPEEDS[i] = number
					local pct = (number - MIN_SPEED) / (MAX_SPEED - MIN_SPEED)
					fill.Size = UDim2.fromScale(pct, 1)
					knob.Position = UDim2.fromScale(pct, 0.5)
					if not value:IsFocused() then value.Text = tostring(number) end
				end
				speedFields[i] = { field = value, apply = apply }
				apply(CONFIG.SPEEDS[i])
				local dragging = false
				local function moveAt(x)
					if bar.AbsoluteSize.X <= 0 then return end
					local pct = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
					apply(MIN_SPEED + pct * (MAX_SPEED - MIN_SPEED))
				end
				connect(bar.InputBegan, function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						dragging = true
						moveAt(input.Position.X)
					end
				end)
				connect(knob.InputBegan, function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						dragging = true
						moveAt(input.Position.X)
					end
				end)
				connect(UIS.InputChanged, function(input)
					if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
						or input.UserInputType == Enum.UserInputType.Touch) then
						moveAt(input.Position.X)
					end
				end)
				connect(UIS.InputEnded, function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						dragging = false
					end
				end)
				connect(value.FocusLost, function()
					apply(tonumber(value.Text) or CONFIG.SPEEDS[i])
					value.Text = tostring(CONFIG.SPEEDS[i])
				end)
			end
			bonusLabel = Instance.new("TextLabel")
			bonusLabel.BackgroundTransparency = 1
			bonusLabel.Position = UDim2.fromOffset(12,185)
			bonusLabel.Size = UDim2.fromOffset(260,56)
			bonusLabel.Font = Enum.Font.Gotham
			bonusLabel.TextSize = 12
			bonusLabel.TextWrapped = true
			bonusLabel.TextColor3 = Color3.fromRGB(155,217,255)
			bonusLabel.Text = "2 espelhos: BOOST 2 | mais 3: BOOST 3 | noclip no BOOST 3"
			bonusLabel.Parent = settingsFrame
		end
		local function refreshHud()
			if statusLabel then
				if level == 0 then
					statusLabel.Text = "NAOYA  |  NORMAL [R]"
				elseif level == 3 then
					statusLabel.Text = ("NAOYA  |  BOOST 3/3 [R]  |  %d vidros quebrados"):
						format(brokenCount)
				else
					local need = level == 1 and CONFIG.GLASS_TO_BOOST2 or CONFIG.GLASS_TO_BOOST3
					statusLabel.Text = ("BOOST %d/3  |  ESPELHOS %d/%d"):format(level, stageMirrorCount, need)
				end
			end
			if bonusLabel then
				local need = level == 1 and CONFIG.GLASS_TO_BOOST2 or (level == 2 and CONFIG.GLASS_TO_BOOST3 or 0)
				bonusLabel.Text = ("Espelhos: %d total  |  Etapa: %d/%d\nBoost 3: noclip  |  Velocidade: %d"):
					format(brokenCount, stageMirrorCount, need, CONFIG.SPEEDS[3])
			end
		end
	
		local function stopAnims()
			for _, t in pairs(tracks) do pcall(function() t:Stop(0.18); t:Destroy() end) end
			tracks = {}
			selectedTrack = nil
		end
		local function bindCharacter(character)
			if restoreCollisions then restoreCollisions() end
			stopAnims()
			clearDust()
			clearFootsteps()
			-- Mantem espelhos existentes mesmo apos respawn; limpa apenas fantasmas temporarios.
			previousRootPosition = nil
			char = character
			humanoid = character:WaitForChild("Humanoid", 10)
			root = character:WaitForChild("HumanoidRootPart", 10)
			if not humanoid or not root then return end
			animator = humanoid:FindFirstChildOfClass("Animator") or humanoid:WaitForChild("Animator", 10)
			originalWalkSpeed = humanoid.WalkSpeed
			currentSpeed = originalWalkSpeed
			level = 0
			stageMirrorCount = 0
			impulseRemaining = 0
			trauma = 0
			if animator and humanoid.RigType == Enum.HumanoidRigType.R15 then
				for i = 1, 3 do
					local a = Instance.new("Animation")
					a.AnimationId = CONFIG.ANIMS[i]
					local ok, t = pcall(function() return animator:LoadAnimation(a) end)
					a:Destroy()
					if ok and t then
						t.Priority = Enum.AnimationPriority.Action
						t.Looped = true
						tracks[i] = t
					end
				end
			end
			createDust()
			attachFootsteps(humanoid, root)
			refreshHud()
		end
	
		local function playBoostSound(i)
			if not CONFIG.SFX then return end
			local s = sound(boostSounds[i], false)
			s.Volume = i == 3 and 1.3 or 0.9
			s.PlaybackSpeed = 1 + (i - 1) * 0.1
			if i == 2 then s.TimePosition = 2 elseif i == 3 then s.TimePosition = 0.6 end
			s:Play()
			Debris:AddItem(s, 5)
		end
		setLevel = function(nextLevel, viaMirror)
			if nextLevel ~= level then
				-- Novos estagios iniciam uma nova contagem de espelhos.
				stageMirrorCount = 0
			end
			level = nextLevel
			if selectedTrack then selectedTrack:Stop(0.13); selectedTrack = nil end
			if level > 0 then
				trauma = math.min(1, trauma + 0.2 + level * 0.16)
				impulseRemaining = CONFIG.IMPULSE_DURATION
				playBoostSound(level)
				if dustEmitter then dustEmitter:Emit(12 * level) end
				if lineEmitter then lineEmitter:Emit(12 * level) end
			else
				impulseRemaining = 0
				trauma = 0
			end
			-- Nao apagar os espelhos ao sair do BOOST 3.
			refreshHud()
		end
	
		connect(UIS.InputBegan, function(input, processed)
			if not alive then return end
			if input.KeyCode == CONFIG.SETTINGS_KEY and not processed then
				if settingsFrame then settingsFrame.Visible = not settingsFrame.Visible end
				return
			end
			if processed or input.KeyCode ~= CONFIG.KEY then return end
			if not humanoid or humanoid.Health <= 0 then return end
			if level < 3 then
				if not root or humanoid.MoveDirection.Magnitude <= 0.08 then return end
				local holdingMovementKey = UIS:IsKeyDown(Enum.KeyCode.W)
					or UIS:IsKeyDown(Enum.KeyCode.A)
					or UIS:IsKeyDown(Enum.KeyCode.S)
					or UIS:IsKeyDown(Enum.KeyCode.D)
				if not holdingMovementKey then return end
				local velocity = root.AssemblyLinearVelocity
				if Vector3.new(velocity.X, 0, velocity.Z).Magnitude <= 0.5 then return end
			end
			if os.clock() - lastPress < 0.18 then return end
			lastPress = os.clock()
			setLevel((level + 1) % 4)
		end)
		connect(player.CharacterAdded, bindCharacter)
		if player.Character then task.spawn(bindCharacter, player.Character) end
	
		-- V13: noclip sem aprisionamento em pedras e objetos pequenos.
		-- Nunca restaura a colisao de um obstaculo enquanto o avatar esta dentro dele.
		-- Um obstaculo ja atravessado nao vira "piso" ao passar sob o corpo.
		local originalCollisions = {}
		local noclipNextScan = 0
		local overlap = OverlapParams.new()
		overlap.FilterType = Enum.RaycastFilterType.Exclude
		local supportRay = RaycastParams.new()
		supportRay.FilterType = Enum.RaycastFilterType.Exclude
		supportRay.IgnoreWater = false
	
		local function isMapObject(part)
			if not part:IsA("BasePart") or not part.Parent then return false end
			if char and part:IsDescendantOf(char) then return false end
			if part:IsDescendantOf(projectionFolder) then return false end
			if linePart and part == linePart then return false end
			local model = part:FindFirstAncestorOfClass("Model")
			if model and model:FindFirstChildOfClass("Humanoid") then return false end
			return true
		end
	
		local function getExclusions(includeGhosts)
			local exclusions = {projectionFolder}
			if char then table.insert(exclusions, char) end
			if linePart then table.insert(exclusions, linePart) end
			if includeGhosts then
				for part in pairs(originalCollisions) do
					if part.Parent then table.insert(exclusions, part) end
				end
			end
			return exclusions
		end
	
		-- Detecta objetos ocupando o volume corporal. Margem impede religar a
		-- colisao quando o corpo esta raspando na borda de uma MeshPart/rocha.
		local function getBodyOverlaps()
			if not root or not root.Parent or not humanoid then return {} end
			overlap.FilterDescendantsInstances = getExclusions(false)
			overlap.MaxParts = 0 -- sem truncar a lista: um obstaculo ignorado poderia prender o avatar
			local bodySize = Vector3.new(
				math.max(3.8, root.Size.X + 2.1),
				math.max(4.7, humanoid.HipHeight * 2 + root.Size.Y + 0.6),
				math.max(3.8, root.Size.Z + 2.1)
			)
			local parts = workspace:GetPartBoundsInBox(root.CFrame, bodySize, overlap)
			local inside = {}
			for _, part in ipairs(parts) do inside[part] = true end
			return inside
		end
	
		restoreCollisions = function(force)
			local inside = (not force and getBodyOverlaps()) or {}
			for part, original in pairs(originalCollisions) do
				if not part.Parent then
					originalCollisions[part] = nil
				elseif force or not inside[part] then
					pcall(function() part.CanCollide = original end)
					originalCollisions[part] = nil
				else
					-- Continua sem colisao ate o corpo inteiro sair do objeto.
					part.CanCollide = false
				end
			end
		end
	
		local function getSupportingPart()
			local supported = {}
			if not root or not humanoid then return supported end
			-- Exclui todos os obstaculos que ja foram atravessados; nao podem se
			-- tornar um piso falso quando a pessoa esta dentro deles.
			supportRay.FilterDescendantsInstances = getExclusions(true)
			local feetY = root.Position.Y - (humanoid.HipHeight + root.Size.Y / 2)
			local origins = {
				root.Position,
				root.Position + root.CFrame.RightVector * 0.85,
				root.Position - root.CFrame.RightVector * 0.85,
			}
			for _, origin in ipairs(origins) do
				local castOrigin = Vector3.new(origin.X, feetY + 0.7, origin.Z)
				local hit = workspace:Raycast(castOrigin, Vector3.new(0, -2.0, 0), supportRay)
				if hit and hit.Instance and hit.Normal.Y >= 0.75
					and hit.Position.Y <= feetY + 0.20 then
					supported[hit.Instance] = true
				end
			end
			return supported
		end
	
		local function updateNoclip()
			local enabled = CONFIG.BOOST3_NOCLIP and level == 3
				and char and root and humanoid and humanoid.Health > 0
			local now = os.clock()
			if now < noclipNextScan then return enabled end
			noclipNextScan = now + CONFIG.NOCLIP_SCAN_INTERVAL
			if not enabled then
				-- Mesmo depois de sair do Booster 3, so restaura quando nao ha risco
				-- de prender o personagem dentro de uma pedra.
				if next(originalCollisions) then restoreCollisions(false) end
				return false
			end
	
			local direction = humanoid.MoveDirection
			local forward = direction.Magnitude > 0.05 and direction.Unit or root.CFrame.LookVector
			local horizontalVelocity = Vector3.new(root.AssemblyLinearVelocity.X, 0, root.AssemblyLinearVelocity.Z).Magnitude
			local ahead = math.clamp(horizontalVelocity * 0.09, 4, CONFIG.NOCLIP_LOOKAHEAD)
			local size = Vector3.new(7, 7, ahead + 7)
			local center = root.Position + forward * (ahead * 0.5)
			overlap.FilterDescendantsInstances = getExclusions(false)
			overlap.MaxParts = 0
			local candidates = workspace:GetPartBoundsInBox(CFrame.lookAt(center, center + forward), size, overlap)
			local supports = getSupportingPart()
			local occupied = getBodyOverlaps()
			local scanned = {}
			for _, part in ipairs(candidates) do
				if isMapObject(part) then
					scanned[part] = true
					if originalCollisions[part] ~= nil then
						-- Nunca restaura aqui, nem mesmo se o raio identificar o topo.
						part.CanCollide = false
					elseif part.CanCollide and not supports[part] then
						originalCollisions[part] = true
						part.CanCollide = false
					end
				end
			end
			for part, original in pairs(originalCollisions) do
				if not part.Parent then
					originalCollisions[part] = nil
				elseif not scanned[part] and not occupied[part] then
					part.CanCollide = original
					originalCollisions[part] = nil
				else
					part.CanCollide = false
				end
			end
			return true
		end
	
		-- Simulação de corrida e efeitos; sem voo ou teleporte.
		local renderKey = "NaoyaBoosterCamera_" .. player.UserId
		RunService:BindToRenderStep(renderKey, Enum.RenderPriority.Camera.Value + 1, function(dt)
			if not alive then return end
			dt = math.min(dt, 0.08)
			local cam = workspace.CurrentCamera
			if not cam then return end
			local active = humanoid and root and humanoid.Parent and humanoid.Health > 0
			local moving = active and humanoid.MoveDirection.Magnitude > 0.08
			updateNoclip()
			local grounded = active and humanoid.FloorMaterial ~= Enum.Material.Air
			local running = level > 0 and moving and grounded
			local targetSpeed = level == 0 and originalWalkSpeed or math.min(CONFIG.SPEEDS[level], CONFIG.MAX_SPEED)
			local k = 1 - math.exp(-CONFIG.SPEED_SMOOTH * dt)
			currentSpeed = currentSpeed + (targetSpeed - currentSpeed) * k
			if active and math.abs(humanoid.WalkSpeed - currentSpeed) > 0.15 then
				humanoid.WalkSpeed = currentSpeed
			end
	
			-- Animação só é ativada quando estiver correndo no chão.
			local shouldTrack = running and tracks[level] or nil
			if selectedTrack ~= shouldTrack then
				if selectedTrack then selectedTrack:Stop(0.17) end
				selectedTrack = shouldTrack
				if selectedTrack then selectedTrack:Play(0.17, 1, 1) end
			end
			if selectedTrack and selectedTrack.IsPlaying and level > 0 then
				selectedTrack:AdjustSpeed(math.clamp(currentSpeed / math.max(CONFIG.SPEEDS[level], 1), 0.6, 1.5))
			end
	
			-- Burst horizontal curto a cada avanço de estágio.
			if impulseRemaining > 0 then
				impulseRemaining = math.max(0, impulseRemaining - dt)
				if running then
					local dir = humanoid.MoveDirection
					local vel = root.AssemblyLinearVelocity
					local bonus = CONFIG.IMPULSE[level] * math.clamp(impulseRemaining / CONFIG.IMPULSE_DURATION, 0, 1)
					local desired = math.min(CONFIG.MAX_SPEED, math.max(currentSpeed, targetSpeed) + bonus)
					local hv = Vector3.new(vel.X, 0, vel.Z)
					if hv:Dot(dir) < desired then
						local nextHoriz = dir * desired
						root.AssemblyLinearVelocity = Vector3.new(nextHoriz.X, vel.Y, nextHoriz.Z)
					end
				end
			end
	
			local oldBrokenCount = brokenCount
			updateProjection(dt, running)
			if brokenCount ~= oldBrokenCount then refreshHud() end
			local power = running and level / 3 or 0
			local targetFOV = running and CONFIG.FOVS[level] or originalFOV
			currentFOV = currentFOV + (targetFOV - currentFOV) * (1 - math.exp(-CONFIG.FOV_SMOOTH * dt))
			cam.FieldOfView = currentFOV
			local look = cam.CFrame.LookVector
			local turnAmount = (look - previousLook).Magnitude
			previousLook = look
			local targetBlur = CONFIG.VFX and (power * 4.3 + math.clamp(turnAmount * 24, 0, 4) * power) or 0
			blur.Size = blur.Size + (targetBlur - blur.Size) * (1 - math.exp(-7 * dt))
			if CONFIG.VFX then
				linePart.CFrame = CFrame.lookAt(cam.CFrame.Position + cam.CFrame.LookVector * 11, cam.CFrame.Position)
				lineEmitter.Rate = running and (55 + level * 65) or 0
				if dustEmitter then dustEmitter.Rate = running and (8 + level * 17) or 0 end
			end
			if CONFIG.SFX then
				local lowTarget = running and math.max(0, (3 - level) / 3) * 0.48 or 0
				local highTarget = running and (level / 3) * 0.75 or 0
				local factor = 1 - math.exp(-5 * dt)
				lowWind.Volume += (lowTarget - lowWind.Volume) * factor
				highWind.Volume += (highTarget - highWind.Volume) * factor
			end
			trauma = math.max(0, trauma - dt * 1.45)
			local shake = CONFIG.CAMERA_SHAKE * (running and (level * level) * 0.00055 or 0)
			shake += CONFIG.CAMERA_SHAKE * trauma * trauma * 0.025
			if shake > 0.0001 then
				local t = os.clock()
				local x = math.noise(t * 19, 2, 0) * shake
				local y = math.noise(4, t * 24, 0) * shake
				local roll = math.noise(8, 5, t * 17) * shake * 0.45
				cam.CFrame = cam.CFrame * CFrame.new(x * 0.5, y * 0.5, 0) * CFrame.Angles(y, x, roll)
			end
		end)
	
		local function stop()
			if not alive then return end
			alive = false
			RunService:UnbindFromRenderStep(renderKey)
			for _, conn in ipairs(connections) do conn:Disconnect() end
			stopAnims()
			restoreCollisions()
			clearDust()
			clearFootsteps()
			resetProjection()
			projectionFolder:Destroy()
			if humanoid and humanoid.Parent then humanoid.WalkSpeed = originalWalkSpeed end
			if workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView = originalFOV end
			blur:Destroy()
			linePart:Destroy()
			soundFolder:Destroy()
			if gui then gui:Destroy() end
			if environment.NaoyaBoosterStop == stop then environment.NaoyaBoosterStop = nil end
		end
		environment.NaoyaBoosterStop = stop
		return stop
	end
	
	local button = script.Parent
	if not button or not button:IsA("GuiButton") then
		iniciar()
		return
	end
	
	local playerGui = player:WaitForChild("PlayerGui")
	_G.HPX_Atalhos = _G.HPX_Atalhos or {}
	
	local OWNER = "NaoyaBooster"
	local originalButtonColor = button.BackgroundColor3
	local activeButtonColor = Color3.fromRGB(0, 170, 0)
	local enabled = false
	local currentStop
	local choosingKey = false
	local hotkey
	local noticeNumber = 0
	local uiConnections = {}
	
	local function uiConnect(signal, callback)
		local connection = signal:Connect(callback)
		uiConnections[#uiConnections + 1] = connection
		return connection
	end
	
	local keyControl = button:FindFirstChild("keybutton", true)
		or button:FindFirstChild("keybuton", true)
		or button:FindFirstChild("atalhoButton", true)
		or button:FindFirstChild("key", true)
		or button:FindFirstChild("tecla", true)
	
	local keyTarget = keyControl
	if keyControl and not (keyControl:IsA("TextBox") or keyControl:IsA("TextButton") or keyControl:IsA("TextLabel")) then
		keyTarget = keyControl:FindFirstChildWhichIsA("TextBox", true)
			or keyControl:FindFirstChildWhichIsA("TextButton", true)
			or keyControl:FindFirstChildWhichIsA("TextLabel", true)
	end
	
	local digitNames = {
		["0"] = "Zero", ["1"] = "One", ["2"] = "Two", ["3"] = "Three", ["4"] = "Four",
		["5"] = "Five", ["6"] = "Six", ["7"] = "Seven", ["8"] = "Eight", ["9"] = "Nine",
	}
	
	local function validKey(keyCode)
		if not keyCode or keyCode == Enum.KeyCode.Unknown then return false end
		local name = keyCode.Name
		return digitNames[name] ~= nil or (#name == 1 and name:match("^[A-Z]$")) ~= nil
	end
	
	local function keyFromText(text)
		local value = string.upper((text or ""):sub(1, 1))
		local enumName = digitNames[value] or value
		if enumName == "" then return nil end
		local ok, keyCode = pcall(function() return Enum.KeyCode[enumName] end)
		return ok and validKey(keyCode) and keyCode or nil
	end
	
	local function displayKey(keyCode)
		for digit, enumName in pairs(digitNames) do
			if keyCode and keyCode.Name == enumName then return digit end
		end
		return keyCode and keyCode.Name or "-"
	end
	
	local function updateButton()
		if button.Parent then
			button.BackgroundColor3 = enabled and activeButtonColor or originalButtonColor
		end
	end
	
	local function updateKeyText()
		if keyTarget and keyTarget.Parent then
			keyTarget.Text = displayKey(hotkey)
		end
	end
	
	local function showKeyUsed()
		if not keyTarget or not keyTarget.Parent then return end
		noticeNumber += 1
		local notice = noticeNumber
		keyTarget.Text = "USADA"
		task.delay(1.2, function()
			if notice == noticeNumber and keyTarget and keyTarget.Parent then
				updateKeyText()
			end
		end)
	end
	
	local function setHotkey(keyCode)
		if not validKey(keyCode) then return false end
		local keyName = keyCode.Name
		local owner = _G.HPX_Atalhos[keyName]
		if owner and owner ~= OWNER then
			choosingKey = false
			showKeyUsed()
			return false
		end
		if hotkey and _G.HPX_Atalhos[hotkey.Name] == OWNER then
			_G.HPX_Atalhos[hotkey.Name] = nil
		end
		hotkey = keyCode
		_G.HPX_Atalhos[keyName] = OWNER
		choosingKey = false
		noticeNumber += 1
		updateKeyText()
		if keyTarget and keyTarget:IsA("TextBox") and keyTarget:IsFocused() then
			keyTarget:ReleaseFocus()
		end
		return true
	end
	
	local function startChoosingKey()
		if not keyTarget or not keyTarget.Parent then return end
		choosingKey = true
		keyTarget.Text = "..."
	end
	
	local function setEnabled(value)
		value = value == true
		if enabled == value then return end
		enabled = value
		if enabled then
			currentStop = iniciar()
		elseif currentStop then
			currentStop()
			currentStop = nil
		end
		updateButton()
	end
	
	if keyTarget then
		local initialKey = keyFromText(keyTarget.Text)
		if initialKey then setHotkey(initialKey) end
		if keyTarget:IsA("TextBox") then
			keyTarget.TextEditable = true
			keyTarget.ClearTextOnFocus = false
			uiConnect(keyTarget:GetPropertyChangedSignal("Text"), function()
				if choosingKey then return end
				local keyCode = keyFromText(keyTarget.Text)
				if keyCode then
					setHotkey(keyCode)
				else
					keyTarget.Text = ""
				end
			end)
			uiConnect(keyTarget.FocusLost, updateKeyText)
		end
		uiConnect(keyTarget.InputBegan, function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch then
				startChoosingKey()
			end
		end)
	end
	
	uiConnect(button.Activated, function()
		if not choosingKey then setEnabled(not enabled) end
	end)
	
	uiConnect(UIS.InputBegan, function(input, gameProcessed)
		if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
		if choosingKey then
			if input.KeyCode == Enum.KeyCode.Escape then
				choosingKey = false
				updateKeyText()
			else
				setHotkey(input.KeyCode)
			end
			return
		end
		if gameProcessed or UIS:GetFocusedTextBox() then return end
		if hotkey and input.KeyCode == hotkey
			and _G.HPX_Atalhos[hotkey.Name] == OWNER then
			setEnabled(not enabled)
		end
	end)
	
	uiConnect(button.Destroying, function()
		if currentStop then currentStop(); currentStop = nil end
		if hotkey and _G.HPX_Atalhos[hotkey.Name] == OWNER then
			_G.HPX_Atalhos[hotkey.Name] = nil
		end
		for _, connection in ipairs(uiConnections) do
			connection:Disconnect()
		end
		table.clear(uiConnections)
	end)
	
	updateKeyText()
	updateButton()
	
end
local function FFRPBC_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.voxUp.RoVibes.GrimoryButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_GrimoryButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- Ro vibes | Auto Grimorios 1.5 | 77 spawns + exploracao de arvores
	local createCore=function(...)
		local config=... or {}
		local Players=game:GetService("Players")
		local player=Players.LocalPlayer
		local now=config.Now or os.clock
		local FOLDER="GrimoriosLocal"
		local TREE_FOLDER="Tree"
		local SCAN_RADIUS=120 -- alcance de deteccao dos grimorios carregados no cliente
		local SCAN_SECONDS=0.35 -- tempo em cada ponto; menor = teleport mais rapido
		local TREE_DISTANCE=8
		local knownSpawns={}
		-- Pontos reais obtidos do HPX Console (77, removidas linhas duplicadas).
		local INITIAL_SPAWNS={
			Vector3.new(273.03, 7.86, -301.52),
			Vector3.new(284.29, 15.26, 554.57),
			Vector3.new(-95.08, 13.07, 378.94),
			Vector3.new(-410.23, 26.92, 403.36),
			Vector3.new(-138.88, 23.92, 782.65),
			Vector3.new(235.63, 14.44, 513.43),
			Vector3.new(189.64, 11.57, 711.55),
			Vector3.new(651.57, 6.92, 317.25),
			Vector3.new(-150.47, 2.76, -226.75),
			Vector3.new(-451.54, 26.99, 407.16),
			Vector3.new(-515.62, 26.70, 387.49),
			Vector3.new(-24.93, 2.18, 822.87),
			Vector3.new(-58.32, 7.44, -230.17),
			Vector3.new(-708.06, 7.54, -251.54),
			Vector3.new(-718.82, 1.96, 97.09),
			Vector3.new(-210.22, 22.49, 775.70),
			Vector3.new(-708.06, 1.99, -50.73),
			Vector3.new(-733.17, 26.89, 403.17),
			Vector3.new(284.56, 6.23, -217.77),
			Vector3.new(-124.43, 23.04, 433.90),
			Vector3.new(-584.50, 26.59, 355.73),
			Vector3.new(50.46, 8.66, 565.17),
			Vector3.new(-186.11, 9.71, 943.23),
			Vector3.new(306.80, 8.23, -166.66),
			Vector3.new(620.68, 0.23, 322.80),
			Vector3.new(10.58, 8.75, -284.29),
			Vector3.new(298.21, 8.37, -276.95),
			Vector3.new(224.84, 2.86, 995.01),
			Vector3.new(-474.98, 29.55, 539.39),
			Vector3.new(-586.86, 0.53, -253.20),
			Vector3.new(-706.46, 1.97, -204.69),
			Vector3.new(-715.00, 1.75, -167.50),
			Vector3.new(-390.42, 12.37, 741.74),
			Vector3.new(-217.63, 23.65, 557.80),
			Vector3.new(-58.99, 21.25, 974.76),
			Vector3.new(268.78, 32.69, 61.08),
			Vector3.new(23.14, 11.55, 527.78),
			Vector3.new(-57.15, 13.21, 137.62),
			Vector3.new(-737.14, 27.01, 395.98),
			Vector3.new(-680.77, 26.47, 428.35),
			Vector3.new(190.01, 7.55, 562.56),
			Vector3.new(-205.00, 2.77, -272.96),
			Vector3.new(-207.76, 2.91, 872.18),
			Vector3.new(67.46, 3.44, 392.74),
			Vector3.new(427.27, 0.18, -139.27),
			Vector3.new(-619.27, 3.14, 112.62),
			Vector3.new(10.14, 10.72, -163.39), -- Grimoire_26
			Vector3.new(-144.26, 13.66, 314.05), -- Grimoire_19
			Vector3.new(-66.19, 13.02, 632.31), -- Grimoire_104
			Vector3.new(-275.73, 27.98, 489.08), -- Grimoire_109
			Vector3.new(329.83, 27.75, 428.21), -- Grimoire_67
			Vector3.new(341.52, 3.99, 763.54), -- Grimoire_10
			Vector3.new(-64.32, 17.20, 453.70), -- Grimoire_96
			Vector3.new(-5.99, 14.51, 562.77), -- Grimoire_103
			Vector3.new(-152.93, 2.94, 715.81), -- Grimoire_53
			Vector3.new(-435.75, 25.90, 359.44), -- Grimoire_112
			Vector3.new(618.14, 0.18, 500.75), -- Grimoire_130
			Vector3.new(-16.46, 13.77, 295.72), -- Grimoire_98
			Vector3.new(528.58, 16.76, -69.81), -- Grimoire_85
			Vector3.new(-263.16, 10.30, 959.12), -- Grimoire_124
			Vector3.new(-20.18, 8.09, -281.31), -- Grimoire_28
			Vector3.new(-340.72, 9.01, -439.60), -- Grimoire_35
			Vector3.new(336.98, 4.69, -211.54), -- Grimoire_76
			Vector3.new(-656.69, 9.68, -294.90), -- Grimoire_39
			Vector3.new(-598.65, 24.01, 287.19), -- Grimoire_44
			Vector3.new(-173.84, 0.18, 794.95), -- Grimoire_1
			Vector3.new(39.97, 19.19, -123.40), -- Grimoire_25
			Vector3.new(344.27, 24.86, 474.50), -- Grimoire_66
			Vector3.new(37.60, 27.40, -23.79), -- Grimoire_24
			Vector3.new(349.84, 18.49, 538.39), -- Grimoire_65
			Vector3.new(-569.54, 6.08, -366.49), -- Grimoire_38
			Vector3.new(-341.08, 3.24, 920.55), -- Grimoire_122
			Vector3.new(-36.46, 27.08, 21.02), -- Grimoire_23
			Vector3.new(-156.13, 24.70, 567.64), -- Grimoire_106
			Vector3.new(-58.37, 6.19, 673.19), -- Grimoire_61
			Vector3.new(310.81, 29.41, -29.11), -- Grimoire_73
			Vector3.new(-702.68, 17.93, 525.20), -- Grimoire_120
		}
		local KNOWN_VISITS_PER_EXPLORE = 4 -- 4 spawns conhecidos, depois uma arvore
		local spawnOrder,spawnIndex,visitsSinceExplore={},1,0
		local newSpawns=0
	
		local nextScanUntil=0
		local app={Alive=true,Enabled=false,Phase="off",Status="Desligado",Available=0,Attempts=0,Confirmed=0,Earned=0,Observed=0,Unconfirmed=0,Hops=0,Errors=0,Interval=.45,OnChanged=nil}
		local connections,folderConnections,records={},{},{}
		local folder,current,worker,nextHop,lastHop=nil,nil,nil,0,nil
		local generation=0
		local route,routeIndex,routeRefresh={},1,0
		local random=Random.new()
		local held=tonumber(player:GetAttribute("GrimoireHeld"))
		local total=tonumber(player:GetAttribute("GrimoireQuantity"))
		local function disconnect(list)for _,c in ipairs(list)do c:Disconnect()end;table.clear(list)end
		local function notify()if app.OnChanged and app.Alive then pcall(app.OnChanged)end end
		local function status(phase,message)
			if app.Phase==phase and app.Status==message then return end
			app.Phase=phase;app.Status=message;notify()
		end
		local function errorRecord(err)
			app.Errors+=1;app.LastError=tostring(err);status("retry","Tentativa não concluída • tentando novamente")
		end
		local function connect(signal,fn,bucket)
			local c=signal:Connect(function(...)
				if not app.Alive then return end
				local ok,err=xpcall(fn,debug.traceback,...);if not ok then errorRecord(err)end
			end)
			table.insert(bucket or connections,c);return c
		end
		local function character()
			local c=player.Character
			local h=c and c:FindFirstChildOfClass("Humanoid")
			local r=c and c:FindFirstChild("HumanoidRootPart")
			if c and h and r and h.Health>0 and not r.Anchored and not h.Sit and not h.SeatPart then return c,h,r end
		end
		local function valid(token)return app.Alive and app.Enabled and token==generation end
		local function belongs(o)return folder and folder.Parent and o.Parent==folder end
		local function releasePrompt()
			if current and current.prompt then pcall(function()current.prompt:InputHoldEnd()end);current.prompt=nil end
		end
		local function clearCurrent()releasePrompt();current=nil end
		local function refreshRecord(o,record)
			if not belongs(o)then return end
			local part=o:IsA("BasePart")and o or o:FindFirstChild("Livro",true)
			if not part or not part:IsA("BasePart")then part=o:IsA("Model")and o.PrimaryPart or nil end
			if not part then part=o:FindFirstChildWhichIsA("BasePart",true)end
			record.part=part
			record.prompt=o:FindFirstChildWhichIsA("ProximityPrompt",true)
			record.name=tostring(o:GetAttribute("GrimorioName")or o.Name)
		end
		local function attach(o)
			if records[o]then refreshRecord(o,records[o]);return end
			-- Only direct children of the observed spawn folder are eligible.
			if not belongs(o)or not(o:IsA("Model")or o:IsA("BasePart"))then return end
			local record={connections={},retryAt=0,failures=0};records[o]=record
			refreshRecord(o,record)
			if not o:IsA("BasePart")then
				connect(o.DescendantAdded,function()refreshRecord(o,record)end,record.connections)
				connect(o.DescendantRemoving,function(child)if child==record.part then record.part=nil end end,record.connections)
			end
		end
		local function detach(o)
			local record=records[o];if not record then return end
			disconnect(record.connections);records[o]=nil
			if current and current.object==o then current.removed=true;current.removedAt=now()end
		end
		local function bind(newFolder)
			if newFolder==folder then return end
			clearCurrent();disconnect(folderConnections)
			for o,record in pairs(records)do disconnect(record.connections);records[o]=nil end
			folder=newFolder
			if folder then
				connect(folder.ChildAdded,attach,folderConnections)
				connect(folder.ChildRemoved,detach,folderConnections)
				for _,o in ipairs(folder:GetChildren())do attach(o)end
			end
		end
		for _,pos in ipairs(INITIAL_SPAWNS) do
			knownSpawns[#knownSpawns+1]={pos=pos,name="Conhecido"}
		end
		local function shuffleSpawns()
			spawnOrder={}
			for i=1,#knownSpawns do spawnOrder[i]=i end
			for i=#spawnOrder,2,-1 do
				local j=random:NextInteger(1,i)
				spawnOrder[i],spawnOrder[j]=spawnOrder[j],spawnOrder[i]
			end
			spawnIndex=1
		end
		local function saveSpawn(pos, name)
			for _,saved in ipairs(knownSpawns) do
				if (saved.pos-pos).Magnitude<=3 then return end
			end
			knownSpawns[#knownSpawns+1]={pos=pos,name=name}
			newSpawns+=1
			-- Nova posicao participara da rota na proxima rodada.
			print(string.format("[HPX GRIM NOVO SPAWN] X: %.2f | Y: %.2f | Z: %.2f | Total: %d | %s", pos.X,pos.Y,pos.Z,#knownSpawns,tostring(name)))
			notify()
		end
		local function nearest(root)
			local target,record,best=nil,nil,math.huge;local count=0
			for o,r in pairs(records)do
				if belongs(o)and r.part and r.part.Parent then
					count+=1
					local distance=(r.part.Position-root.Position).Magnitude
					if distance<=SCAN_RADIUS then
						saveSpawn(r.part.Position,r.name)
						if distance<best and now()>=r.retryAt then target,record,best=o,r,distance end
					end
				end
			end
			if app.Available~=count then app.Available=count;notify()end
			return target,record
		end
		local function move(char,root,position)
			if player.Character~=char or not root.Parent then return false end
			-- Translate the character by the root delta, preserving rig pivot offsets.
			char:PivotTo(CFrame.new(position-root.Position)*char:GetPivot())
			root.AssemblyLinearVelocity=Vector3.zero;root.AssemblyAngularVelocity=Vector3.zero
			return true
		end
		local function height(h,r,c)
			local y=h.HipHeight+r.Size.Y*.5+.35
			if h.RigType==Enum.HumanoidRigType.R6 then local leg=c:FindFirstChild("Left Leg");if leg then y+=leg.Size.Y end end
			return math.max(3,y)
		end
		local function shuffle()
			for i=#route,2,-1 do local j=random:NextInteger(1,i);route[i],route[j]=route[j],route[i]end
			routeIndex=1
		end
		-- Rota somente pelas arvores de Workspace.Map.Tree (ordem aleatoria).
		local function buildRoute(token)
			local map=workspace:FindFirstChild("Map")
			local trees=map and map:FindFirstChild(TREE_FOLDER)
			if not trees then routeRefresh=now()+3;status("waiting","Aguardando Workspace.Map.Tree");return false end
			local fresh={}
			for i,tree in ipairs(trees:GetChildren()) do
				if not valid(token) then return false end
				if tree:IsA("Model") or tree:IsA("BasePart") then
					local pos
					if tree:IsA("BasePart") then
						pos=tree.Position-Vector3.new(0,tree.Size.Y/2,0)
					else
						local lowest=math.huge
						for _,part in ipairs(tree:GetDescendants()) do
							if part:IsA("BasePart") then
								local y=part.Position.Y-part.Size.Y/2
								if y<lowest then lowest=y;pos=Vector3.new(part.Position.X,y,part.Position.Z) end
							end
						end
					end
					if pos then fresh[#fresh+1]=pos end
				end
				if i%50==0 then task.wait() end
			end
			if not valid(token) then return false end
			route=fresh;shuffle();routeRefresh=now()+30
			notify()
			return #route>0
		end
		local function exploreTrees(char,hum,root,token)
			if now()<nextHop then return end
			if now()>=routeRefresh or #route==0 then
				if not buildRoute(token) then nextHop=now()+2;return end
			end
			local params=RaycastParams.new()
			params.FilterType=Enum.RaycastFilterType.Exclude
			params.FilterDescendantsInstances={char,workspace:FindFirstChild(FOLDER)}
			params.IgnoreWater=false
			for _=1,math.min(#route,12) do
				if routeIndex>#route then shuffle() end
				local base=route[routeIndex];routeIndex+=1
				local offsets={Vector3.new(TREE_DISTANCE,0,0),Vector3.new(-TREE_DISTANCE,0,0),Vector3.new(0,0,TREE_DISTANCE),Vector3.new(0,0,-TREE_DISTANCE)}
				for _,offset in ipairs(offsets) do
					local origin=base+offset+Vector3.new(0,40,0)
					local hit=workspace:Raycast(origin,Vector3.new(0,-100,0),params)
					if hit and hit.Normal.Y>.65 and hit.Material~=Enum.Material.Water then
						local destination=hit.Position+Vector3.new(0,height(hum,root,char),0)
						if valid(token) and move(char,root,destination) then
							app.Hops+=1
							nextScanUntil=now()+SCAN_SECONDS
							nextHop=now()+math.max(SCAN_SECONDS,app.Interval)
							status("explore",string.format("Arvore %d/%d • analisando rapidamente",routeIndex-1,#route))
							notify()
							return
						end
					end
				end
			end
			nextHop=now()+1
			status("waiting","Procurando chao ao lado das arvores")
		end
		-- Explorar areas igual ao Candy: visitar spawns e pontos laterais aleatorios.
		-- Nunca depende da pasta Tree para continuar a rota.
		local RAIO_EXTRA=120
		local visitasLaterais=0
		local pontoBase=nil
		local function explore(char,hum,root,token)
			if now()<nextHop then return end
			local pos
			if pontoBase and visitasLaterais<1 then
				visitasLaterais+=1
				local ang=random:NextNumber(0,math.pi*2)
				pos=pontoBase+Vector3.new(math.cos(ang)*RAIO_EXTRA,0,math.sin(ang)*RAIO_EXTRA)
			else
				if spawnIndex>#spawnOrder or #spawnOrder==0 then shuffleSpawns() end
				local idx=spawnOrder[spawnIndex]
				if not idx then nextHop=now()+1;return end
				spawnIndex+=1
				local info=knownSpawns[idx]
				if not info then return end
				pontoBase=info.pos
				visitasLaterais=0
				pos=info.pos
			end
			local params=RaycastParams.new()
			params.FilterType=Enum.RaycastFilterType.Exclude
			local excluded={char}
			if folder then table.insert(excluded,folder) end
			params.FilterDescendantsInstances=excluded
			params.IgnoreWater=false
			local hit=workspace:Raycast(pos+Vector3.new(0,55,0),Vector3.new(0,-130,0),params)
			local destination
			if hit and hit.Normal.Y>0.55 and hit.Material~=Enum.Material.Water then
				destination=hit.Position+Vector3.new(0,height(hum,root,char),0)
			else
				destination=pos+Vector3.new(0,3,0)
			end
			if valid(token) and move(char,root,destination) then
				app.Hops+=1
				nextScanUntil=now()+SCAN_SECONDS
				nextHop=now()+SCAN_SECONDS
				status("explore",string.format("Varrendo area %d/%d",spawnIndex-1,#spawnOrder))
				if app.Hops%10==1 then print("[HPX GRIM] Explorando area",app.Hops,"posicao",destination) end
				notify()
			end
		end
		local function begin(o,record,char,hum,root)
			app.Attempts+=1
			current={object=o,record=record,character=char,token=generation,started=now(),deadline=now()+4,moves=0,nextMove=0,lastPosition=record.part.Position}
			status("collect","Coletando "..record.name);notify()
		end
		local function collect(char,root)
			local c=current;if not c then return end
			if not valid(c.token)or c.character~=char then clearCurrent();return end
			local gone=c.removed or not belongs(c.object)
			if gone then
				if not c.removedAt then c.removedAt=now()end
				if not c.confirmed and now()-c.removedAt<.8 then status("confirming","Aguardando atualização do saldo");return end
				-- Observed removal is kept separate from a server inventory grant.
				if c.confirmed then app.LastCollected=c.record.name;status("collected","Coleta confirmada pelo progresso do jogo")
				elseif now()-c.started<=5 and(root.Position-c.lastPosition).Magnitude<12 then app.Observed+=1;app.LastCollected=c.record.name;status("observed","Item removido • aguardando confirmação do saldo")
				else status("waiting","Grimório saiu da região carregada")end
				clearCurrent();nextHop=now()+.4;notify();return
			end
			local part=c.record.part
			if not part or not part.Parent then clearCurrent();return end
			c.lastPosition=part.Position
			if c.confirmed then
				if now()-c.confirmedAt>.8 then c.record.retryAt=now()+3;clearCurrent();status("collected","Coleta confirmada pelo jogo");notify()end
				return
			end
			if now()>=c.deadline then
				c.record.failures+=1;c.record.retryAt=now()+math.min(30,4*2^math.min(3,c.record.failures-1))
				app.Unconfirmed+=1;clearCurrent();status("retry","Sem confirmação • procurando outro grimório");notify();return
			end
			if c.prompt and now()>=c.releaseAt then releasePrompt()end
			if now()>=c.nextMove and c.moves<3 then
				local offsets={Vector3.new(0,.5,0),Vector3.new(1,.5,0),Vector3.new(-1,.5,0)}
				c.moves+=1;c.nextMove=now()+1.1
				if move(char,root,part.Position+offsets[c.moves])then c.lastMove=now()end
				local prompt=c.record.prompt
				if prompt and prompt.Parent and prompt.Enabled and not c.prompt then
					local ok=pcall(function()prompt:InputHoldBegin()end)
					if ok then c.prompt=prompt;c.releaseAt=now()+math.clamp(prompt.HoldDuration+.15,.15,3.5)end
				end
			end
		end
		function app.Step()
			if not app.Alive or not app.Enabled then return end
			local actual=workspace:FindFirstChild(FOLDER)
			if actual~=folder then bind(actual) end
			local char,hum,root=character()
			if not char then clearCurrent();status("waiting","Aguardando personagem");return end
			if current then collect(char,root);return end
			if now()<nextScanUntil then nearest(root);return end
			local o,r=nearest(root)
			if o then begin(o,r,char,hum,root);collect(char,root)
			else explore(char,hum,root,generation) end
		end
		function app.SetEnabled(on)
			if not app.Alive or type(on)~="boolean" then return false end
			generation+=1;app.Enabled=on;clearCurrent();nextHop=0;nextScanUntil=0;visitsSinceExplore=0
			if on then shuffleSpawns();status("waiting","Procurando grimorios")
			else status("off","Desligado") end
			notify();return true
		end
		function app.Report()
			return {enabled=app.Enabled,confirmed=app.Confirmed,available=app.Available,hops=app.Hops,attempts=app.Attempts,status=app.Status}
		end
		function app.Shutdown()
			if not app.Alive then return end
			app.SetEnabled(false);app.Alive=false;disconnect(connections);disconnect(folderConnections)
			for o,r in pairs(records) do disconnect(r.connections);records[o]=nil end
			if worker and worker~=coroutine.running()then pcall(task.cancel,worker)end
			worker=nil;app.OnChanged=nil
		end
		connect(player.CharacterRemoving,function()generation+=1;clearCurrent()end)
		connect(player.CharacterAdded,function()generation+=1;clearCurrent();nextHop=now()+1 end)
		connect(workspace.ChildAdded,function(o)if o.Name==FOLDER then bind(o)end end)
		connect(workspace.ChildRemoved,function(o)if o==folder then bind(nil)end end)
		connect(player:GetAttributeChangedSignal("GrimoireHeld"),function()
			local value=tonumber(player:GetAttribute("GrimoireHeld"));local before=held;held=value
			if value and before and value>before and current and valid(current.token)and not current.confirmed then
				local char,_,root=character()
				if char==current.character and root and(root.Position-current.lastPosition).Magnitude<12 then
					current.confirmed=true;current.confirmedAt=now();app.Confirmed+=1;app.Earned+=value-before
					app.LastCollected=current.record.name;status("collected","Coleta confirmada");notify()
				end
			end
		end)
		bind(workspace:FindFirstChild(FOLDER))
		worker=task.spawn(function()
			while app.Alive do
				if app.Enabled then
					local ok,err=xpcall(app.Step,debug.traceback)
					if not ok then clearCurrent();errorRecord(err);nextHop=now()+3 end
				end
				task.wait(app.Enabled and .18 or .6)
			end
		end)
		return app
	end
	
	-- Interface existente: voxUp > RoVibes > GrimoryButton
	local Players=game:GetService("Players")
	local UIS=game:GetService("UserInputService")
	local player=Players.LocalPlayer
	local gui=player:WaitForChild("PlayerGui")
	local button=script.Parent
	if not button:IsA("GuiButton") or button.Name~="GrimoryButton" then
		warn("[HPX GRIM] Coloque este LocalScript dentro do GrimoryButton")
		return
	end
	if type(_G.HPX_GrimParar)=="function" then pcall(_G.HPX_GrimParar) end
	-- Remove o painel antigo, se estiver presente.
	local antigo=gui:FindFirstChild("RoVibesAutoGrimorios")
	if antigo then
		local controle=antigo:FindFirstChild("Control")
		if controle and controle:IsA("BindableFunction") then
			pcall(function() controle:Invoke("shutdown") end)
		end
		if antigo.Parent then antigo:Destroy() end
	end
	local core=createCore({})
	local active=true
	local links={}
	local OWNER="Grimorio"
	local registry=_G.HPX_Atalhos
	if type(registry)~="table" and typeof(registry)~="Instance" then registry={};_G.HPX_Atalhos=registry end
	local original=button.BackgroundColor3
	local GREEN=Color3.fromRGB(0,170,0)
	local keyField=button:FindFirstChild("keybutton",true) or button:FindFirstChild("keybuton",true) or button:FindFirstChild("key",true) or button:FindFirstChild("tecla",true)
	if keyField and not (keyField:IsA("TextBox") or keyField:IsA("TextButton")) then
		keyField=keyField:FindFirstChildWhichIsA("TextBox",true) or keyField:FindFirstChildWhichIsA("TextButton",true)
	end
	local keyCode=nil
	local choosing=false
	local changing=false
	local warningSeq=0
	local numbers={"Zero","One","Two","Three","Four","Five","Six","Seven","Eight","Nine"}
	local function visible(key)
		if not key then return "-" end
		for i,name in ipairs(numbers) do if key.Name==name then return tostring(i-1) end end
		return key.Name
	end
	local function keyFromText(txt)
		local c=string.upper(tostring(txt or ""):sub(1,1))
		if c:match("^[A-Z]$") then return Enum.KeyCode[c] end
		if c:match("^%d$") then return Enum.KeyCode[numbers[tonumber(c)+1]] end
		return nil
	end
	local function keyText(value)
		if keyField then changing=true;keyField.Text=value;changing=false end
	end
	local function refresh()
		if button.Parent then button.BackgroundColor3=core.Enabled and GREEN or original end
	end
	local function refreshKey() keyText(visible(keyCode)) end
	local function readOwner(name)
		local reg=_G.HPX_Atalhos
		if typeof(reg)=="Instance" then
			local v=reg:FindFirstChild(name)
			return v and v:IsA("StringValue") and v.Value or nil
		elseif type(reg)=="table" then
			local v=reg[name]
			return typeof(v)=="Instance" and v:IsA("StringValue") and v.Value or v
		end
	end
	local function writeOwner(name,owner)
		local reg=_G.HPX_Atalhos
		if typeof(reg)=="Instance" then
			local v=reg:FindFirstChild(name)
			if owner then
				if not v then v=Instance.new("StringValue");v.Name=name;v.Parent=reg end
				if v:IsA("StringValue") then v.Value=owner end
			elseif v and v:IsA("StringValue") and v.Value==OWNER then v:Destroy() end
		elseif type(reg)=="table" then
			if owner or reg[name]==OWNER then reg[name]=owner end
		end
	end
	local function assign(key)
		if not key or key==Enum.KeyCode.Unknown then refreshKey();return end
		local name=visible(key)
		local owner=readOwner(name) or readOwner(key.Name)
		if owner and owner~="" and owner~=OWNER then
			warningSeq+=1;local seq=warningSeq
			keyText("USADA")
			task.delay(1.2,function()if active and seq==warningSeq then refreshKey()end end)
			return
		end
		warningSeq+=1
		if keyCode then
			writeOwner(visible(keyCode),nil)
			if visible(keyCode)~=keyCode.Name then writeOwner(keyCode.Name,nil) end
		end
		keyCode=key
		writeOwner(name,OWNER)
		refreshKey()
		if keyField and keyField:IsA("TextBox") and keyField:IsFocused() then keyField:ReleaseFocus() end
	end
	local function toggle()
		if not active then return end
		core.SetEnabled(not core.Enabled)
		refresh()
		print("[HPX GRIM] "..(core.Enabled and "ATIVADO" or "DESATIVADO"))
	end
	local function link(signal,fn)links[#links+1]=signal:Connect(fn)end
	if keyField and keyField:IsA("TextBox") then
		keyField.TextEditable=true
		keyField.ClearTextOnFocus=false
		local initial=keyFromText(keyField.Text)
		if initial then assign(initial) end
		link(keyField:GetPropertyChangedSignal("Text"),function()
			if changing then return end
			local first=string.upper(keyField.Text or ""):sub(1,1)
			local key=keyFromText(first)
			changing=true;keyField.Text=key and first or "";changing=false
			if key then assign(key) end
		end)
		link(keyField.FocusLost,refreshKey)
	elseif keyField and keyField:IsA("TextButton") then
		local initial=keyFromText(keyField.Text)
		if initial then assign(initial) end
		link(keyField.Activated,function()choosing=true;keyText("...")end)
	else
		warn("[HPX GRIM] keybutton deve ser TextBox ou TextButton")
	end
	link(button.Activated,function()
		if choosing then return end
		-- Evita toggle quando o clique foi no campo de tecla dentro do botao.
		local cursor=UIS:GetMouseLocation()
		if keyField and keyField:IsA("GuiObject") then
			local pos,size=keyField.AbsolutePosition,keyField.AbsoluteSize
			if cursor.X>=pos.X and cursor.X<=pos.X+size.X and cursor.Y>=pos.Y and cursor.Y<=pos.Y+size.Y then return end
		end
		toggle()
	end)
	link(UIS.InputBegan,function(input,processed)
		if not active or input.UserInputType~=Enum.UserInputType.Keyboard then return end
		if choosing then
			choosing=false
			assign(keyFromText(visible(input.KeyCode)))
			return
		end
		if processed or UIS:GetFocusedTextBox() then return end
		if keyCode and input.KeyCode==keyCode then toggle() end
	end)
	local function shutdown()
		if not active then return end
		active=false
		core.Shutdown()
		if keyCode then writeOwner(visible(keyCode),nil);if visible(keyCode)~=keyCode.Name then writeOwner(keyCode.Name,nil) end end
		button.BackgroundColor3=original
		for _,c in ipairs(links)do c:Disconnect()end
	end
	_G.HPX_GrimParar=shutdown
	link(button.Destroying,shutdown)
	refreshKey()
	refresh()
	print("[HPX GRIM] Pronto: GrimoryButton + atalho configuravel, sem painel extra.")
	
end
local function WOMKHC_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.voxUp.RoVibes.CandyButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_CandyButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- HPX Candy 2.0 | Auto scanner de doces, exploracao de arvores e filtro de subsolo
	-- LocalScript dentro de voxUp > RoVibes > CandyButton
	-- Atualizado a partir do candy.lua (77 spawns + exploracao de arvores).
	local Players = game:GetService("Players")
	local UIS = game:GetService("UserInputService")
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui")
	
	-- Referencia do botao: fica FORA do bloco ofuscavel para continuar
	-- funcionando caso o script seja criptografado/carregado via loadstring.
	local botao = script and script.Parent
	if not (botao and botao:IsA("GuiButton")) then
		local alvo = playerGui:FindFirstChild("CandyButton", true)
			or playerGui:FindFirstChild("RoVibesCandyButton", true)
		botao = alvo
	end
	assert(botao and botao:IsA("GuiButton"), "CandyButton precisa ser GuiButton")
	
	local corOriginal = botao.BackgroundColor3
	local COR_ATIVA = Color3.fromRGB(0, 170, 0)
	local IDENTIFICADOR = "HPX_CANDY_ROVIBES"
	if type(_G.HPX_CandyRota_Parar) == "function" then
		pcall(_G.HPX_CandyRota_Parar)
	end
	
	-- Strings criticas: os nomes reais do jogo NAO podem ser alterados.
	local NOME_PASTA = "HalloweenCandiesLocal"
	local NOME_DOCE = "candytemplate"
	local TREE_FOLDER = "Tree"
	
	-- ------------------------------------------------------------------
	-- Parametros
	-- ------------------------------------------------------------------
	local RAIO_ANALISE_EXTRA = 120    -- deslocamento lateral para explorar zonas de streaming
	local VISITAS_EXTRAS_POR_PONTO = 1
	local RAIO_MESMO_SPAWN = 3
	local ESPERA_CARREGAR = 0.35
	local ESPERA_PONTO = 0.08
	local TEMPO_TENTATIVA = 1.4
	local INTERVALO_TENTATIVA = 0.045
	local ALTURA_PONTO = 3
	local MARGEM_SUBSOLO = 2         -- tolerancia em studs abaixo da superficie
	local ALTURA_RAYCAST = 150
	local PAUSA_DOCE_FALHOU = 8
	local TREE_DISTANCE = 8
	local VISITAS_CONHECIDAS_ANTES_ARVORE = 4
	local REFRESH_ROTA = 30
	local RAIO_ANALISE = 350
	
	local tentativasFalhas = setmetatable({}, {__mode = "k"})
	local pontos = {}
	local rotaArvores = {}
	local rotaIndex = 1
	local rotaRefresh = 0
	local visitasConhecidas = 0
	local conexoes = {}
	local random = Random.new()
	
	-- ------------------------------------------------------------------
	-- Localizacoes (77 spawns do candy.lua + pontos do candyPainel antigo)
	-- ------------------------------------------------------------------
	local coordenadas = {
		-- --- candy.lua (77 spawns) ---
		{273.03, 7.86, -301.52}, {284.29, 15.26, 554.57},
		{-95.08, 13.07, 378.94}, {-410.23, 26.92, 403.36},
		{-138.88, 23.92, 782.65}, {235.63, 14.44, 513.43},
		{189.64, 11.57, 711.55}, {651.57, 6.92, 317.25},
		{-150.47, 2.76, -226.75}, {-451.54, 26.99, 407.16},
		{-515.62, 26.70, 387.49}, {-24.93, 2.18, 822.87},
		{-58.32, 7.44, -230.17}, {-708.06, 7.54, -251.54},
		{-718.82, 1.96, 97.09}, {-210.22, 22.49, 775.70},
		{-708.06, 1.99, -50.73}, {-733.17, 26.89, 403.17},
		{284.56, 6.23, -217.77}, {-124.43, 23.04, 433.90},
		{-584.50, 26.59, 355.73}, {50.46, 8.66, 565.17},
		{-186.11, 9.71, 943.23}, {306.80, 8.23, -166.66},
		{620.68, 0.23, 322.80}, {10.58, 8.75, -284.29},
		{298.21, 8.37, -276.95}, {224.84, 2.86, 995.01},
		{-474.98, 29.55, 539.39}, {-586.86, 0.53, -253.20},
		{-706.46, 1.97, -204.69}, {-715.00, 1.75, -167.50},
		{-390.42, 12.37, 741.74}, {-217.63, 23.65, 557.80},
		{-58.99, 21.25, 974.76}, {268.78, 32.69, 61.08},
		{23.14, 11.55, 527.78}, {-57.15, 13.21, 137.62},
		{-737.14, 27.01, 395.98}, {-680.77, 26.47, 428.35},
		{190.01, 7.55, 562.56}, {-205.00, 2.77, -272.96},
		{-207.76, 2.91, 872.18}, {67.46, 3.44, 392.74},
		{427.27, 0.18, -139.27}, {-619.27, 3.14, 112.62},
		{10.14, 10.72, -163.39}, {-144.26, 13.66, 314.05},
		{-66.19, 13.02, 632.31}, {-275.73, 27.98, 489.08},
		{329.83, 27.75, 428.21}, {341.52, 3.99, 763.54},
		{-64.32, 17.20, 453.70}, {-5.99, 14.51, 562.77},
		{-152.93, 2.94, 715.81}, {-435.75, 25.90, 359.44},
		{618.14, 0.18, 500.75}, {-16.46, 13.77, 295.72},
		{528.58, 16.76, -69.81}, {-263.16, 10.30, 959.12},
		{-20.18, 8.09, -281.31}, {-340.72, 9.01, -439.60},
		{336.98, 4.69, -211.54}, {-656.69, 9.68, -294.90},
		{-598.65, 24.01, 287.19}, {-173.84, 0.18, 794.95},
		{39.97, 19.19, -123.40}, {344.27, 24.86, 474.50},
		{37.60, 27.40, -23.79}, {349.84, 18.49, 538.39},
		{-569.54, 6.08, -366.49}, {-341.08, 3.24, 920.55},
		{-36.46, 27.08, 21.02}, {-156.13, 24.70, 567.64},
		{-58.37, 6.19, 673.19}, {310.81, 29.41, -29.11},
		{-702.68, 17.93, 525.20},
	
		-- --- candyPainel (versao antiga) ---
		{-450.10, 26.80, 405.81}, {-704.99, 1.95, -206.04},
		{-569.59, 5.89, -366.49}, {344.22, 24.65, 474.50},
		{329.78, 27.54, 428.21}, {116.49, 7.82, 1043.71},
		{343.00, 3.87, 762.19}, {595.04, 0.21, 630.87},
		{-120.55, 19.32, -239.79}, {10.17, 10.54, -163.39},
		{-733.22, 26.68, 403.17}, {-717.39, 1.64, 95.74},
		{-274.31, 27.93, 487.73}, {324.12, 22.90, 492.54},
		{189.96, 7.35, 562.56}, {-23.07, 15.47, 464.30},
		{6.59, 4.10, 650.45}, {47.84, 5.52, 611.44},
		{-142.83, 13.12, 312.70}, {379.74, 9.26, 621.04},
		{-173.89, -0.02, 794.95}, {-208.80, 21.73, 774.35},
		{616.65, 8.31, 296.57}, {39.04, 27.24, -25.14},
		{651.52, 6.71, 317.25}, {-138.09, 7.15, 175.61},
		{-95.13, 12.86, 378.94}, {-20.23, 7.89, -281.31},
		{326.85, 3.22, 794.46}, {-583.07, 26.35, 354.38},
		{-586.91, 0.32, -253.20}, {-207.81, 2.70, 872.18},
		{-341.07, 3.08, 920.55}, {-263.20, 10.09, 959.12},
		{278.62, 7.07, 631.25}, {268.73, 32.48, 61.08},
		{530.01, 16.47, -71.16}, {-743.14, 26.56, 410.44},
		{226.26, 2.62, 993.66}, {-137.46, 23.21, 781.30},
		{67.41, 3.23, 392.74}, {12.00, 8.80, -285.64},
		{-425.31, 26.74, 454.53}, {-380.56, 12.67, 993.81},
		{-59.04, 21.39, 974.76}, {306.75, 8.17, -166.66},
		{-597.23, 23.57, 285.84}, {-680.82, 26.43, 428.35},
		{286.34, 27.37, 333.88}, {-575.13, 12.99, -283.25},
		{284.26, 15.08, 554.57}, {427.22, -0.19, -139.27},
		{310.76, 29.36, -29.11}, {345.39, 5.50, -226.48},
		{235.86, 6.78, 608.35}, {-8.27, 1.71, 807.43},
		{-708.11, 7.38, -251.54}, {456.08, 18.64, 449.58},
		{273.07, 7.72, -301.42}, {-735.72, 26.74, 394.63},
		{41.40, 18.98, -124.76}, {-205.05, 2.91, -272.96},
		{213.64, 10.92, 731.36}, {-415.35, 16.27, 692.61},
		{284.51, 6.32, -217.77},
	}
	
	-- Remove duplicatas por proximidade (mantem a lista enxuta).
	do
		local unicos = {}
		for _, v in ipairs(coordenadas) do
			local pos = Vector3.new(v[1], v[2], v[3])
			local repetido = false
			for _, ja in ipairs(unicos) do
				if (ja - pos).Magnitude <= RAIO_MESMO_SPAWN then
					repetido = true
					break
				end
			end
			if not repetido then
				table.insert(unicos, pos)
			end
		end
		pontos = unicos
	end
	
	local ativo, rodando, vivo = false, false, true
	local monitorada, conexaoPasta = nil, nil
	
	local function logImportante(mensagem)
		local canal = playerGui:FindFirstChild("HPX_CandySpawnEvento")
		if canal and canal:IsA("BindableEvent") then
			canal:Fire(mensagem)
		end
	end
	
	-- ------------------------------------------------------------------
	-- Deteccao
	-- ------------------------------------------------------------------
	local function pastaCandy()
		return workspace:FindFirstChild(NOME_PASTA)
	end
	
	local function ehDoce(obj)
		return obj and obj.Name:lower() == NOME_DOCE
	end
	
	local function posicaoDoce(obj)
		if obj:IsA("BasePart") then return obj.Position end
		if obj:IsA("Model") then
			local p = obj:FindFirstChildWhichIsA("BasePart", true)
			return p and p.Position or nil
		end
		local p = obj:FindFirstChildWhichIsA("BasePart", true)
		return p and p.Position or nil
	end
	
	local function ignorados()
		local lista = {}
		if player.Character then table.insert(lista, player.Character) end
		local pasta = pastaCandy()
		if pasta then table.insert(lista, pasta) end
		return lista
	end
	
	-- Filtro de subsolo: ignora doces cobertos por chao/peca solida.
	local function doceAcessivel(pos)
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = ignorados()
		params.IgnoreWater = true
	
		local origem = pos + Vector3.new(0, ALTURA_RAYCAST, 0)
		local resultado = workspace:Raycast(origem, Vector3.new(0, -ALTURA_RAYCAST, 0), params)
		-- Se bater no chao ANTES da altura do doce, o doce esta enterrado.
		if resultado and resultado.Position.Y > pos.Y + MARGEM_SUBSOLO then
			return false
		end
		return true
	end
	
	local function adicionarPonto(pos)
		for _, ponto in ipairs(pontos) do
			if (ponto - pos).Magnitude <= RAIO_MESMO_SPAWN then
				return false
			end
		end
		table.insert(pontos, pos)
		return true
	end
	
	local function conectarPasta()
		local pasta = pastaCandy()
		if pasta == monitorada then return end
		if conexaoPasta then conexaoPasta:Disconnect() end
		monitorada = pasta
		conexaoPasta = nil
		if pasta then
			conexaoPasta = pasta.DescendantAdded:Connect(function() end)
		end
	end
	
	-- Todos os doces carregados, sem limite artificial de distancia.
	local function varrerDoces()
		conectarPasta()
		local pasta = pastaCandy()
		local doces = {}
		if not pasta then return doces end
		for _, obj in ipairs(pasta:GetDescendants()) do
			if ehDoce(obj) then
				local pos = posicaoDoce(obj)
				if pos and doceAcessivel(pos)
					and (not tentativasFalhas[obj] or os.clock() >= tentativasFalhas[obj]) then
					table.insert(doces, {obj = obj, pos = pos})
				end
			end
		end
		return doces
	end
	
	-- ------------------------------------------------------------------
	-- Movimento
	-- ------------------------------------------------------------------
	local function personagem()
		local char = player.Character
		if not char then return nil end
		local root = char:FindFirstChild("HumanoidRootPart")
		local hum = char:FindFirstChildWhichIsA("Humanoid")
		if not root or not hum or hum.Health <= 0 then return nil end
		return char, hum, root
	end
	
	local function altura(hum, root, char)
		local y = hum.HipHeight + root.Size.Y * 0.5 + 0.35
		if hum.RigType == Enum.HumanoidRigType.R6 then
			local leg = char:FindFirstChild("Left Leg")
			if leg then y += leg.Size.Y end
		end
		return math.max(3, y)
	end
	
	-- Desloca o personagem preservando o offset do rig (metodo do candy.lua).
	local function mover(char, root, position)
		if player.Character ~= char or not root.Parent then
			return false
		end
		char:PivotTo(CFrame.new(position - root.Position) * char:GetPivot())
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
		return true
	end
	
	local function teleportar(pos)
		if not ativo or not vivo then return false end
		local char, hum, root = personagem()
		if not char then return false end
		return mover(char, root, pos)
	end
	
	local function chaoProximo(pos)
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = ignorados()
		params.IgnoreWater = true
	
		local result = workspace:Raycast(pos + Vector3.new(0, 32, 0), Vector3.new(0, -90, 0), params)
		if result then return result.Position + Vector3.new(0, ALTURA_PONTO, 0) end
		return pos + Vector3.new(0, ALTURA_PONTO, 0)
	end
	
	-- ------------------------------------------------------------------
	-- Exploracao por arvores (Workspace.Map.Tree)
	-- ------------------------------------------------------------------
	local function embaralhar(lista)
		for i = #lista, 2, -1 do
			local j = random:NextInteger(1, i)
			lista[i], lista[j] = lista[j], lista[i]
		end
	end
	
	local function construirRotaArvores()
		rotaArvores = {}
		rotaIndex = 1
	
		local mapa = workspace:FindFirstChild("Map")
		local arvores = mapa and mapa:FindFirstChild(TREE_FOLDER)
		if not arvores then
			rotaRefresh = os.clock() + 3
			return false
		end
	
		local novas = {}
		for i, arvore in ipairs(arvores:GetChildren()) do
			if arvore:IsA("Model") or arvore:IsA("BasePart") then
				local pos
				if arvore:IsA("BasePart") then
					pos = arvore.Position - Vector3.new(0, arvore.Size.Y / 2, 0)
				else
					local maisBaixo = math.huge
					for _, parte in ipairs(arvore:GetDescendants()) do
						if parte:IsA("BasePart") then
							local y = parte.Position.Y - parte.Size.Y / 2
							if y < maisBaixo then
								maisBaixo = y
								pos = Vector3.new(parte.Position.X, y, parte.Position.Z)
							end
						end
					end
				end
				if pos then table.insert(novas, pos) end
			end
			if i % 50 == 0 then task.wait() end
		end
	
		rotaArvores = novas
		embaralhar(rotaArvores)
		rotaRefresh = os.clock() + REFRESH_ROTA
		return #rotaArvores > 0
	end
	
	-- Teleporta para o chao ao lado de uma arvore.
	local function explorarArvore()
		local char, hum, root = personagem()
		if not char then return false end
	
		if os.clock() >= rotaRefresh or #rotaArvores == 0 then
			if not construirRotaArvores() then return false end
		end
	
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
	
		local exclusoes = {char}
		local pasta = pastaCandy()
		if pasta then table.insert(exclusoes, pasta) end
		params.FilterDescendantsInstances = exclusoes
		params.IgnoreWater = false
	
		for _ = 1, math.min(#rotaArvores, 12) do
			if rotaIndex > #rotaArvores then
				embaralhar(rotaArvores)
				rotaIndex = 1
			end
	
			local base = rotaArvores[rotaIndex]
			rotaIndex = rotaIndex + 1
	
			local offsets = {
				Vector3.new(TREE_DISTANCE, 0, 0),
				Vector3.new(-TREE_DISTANCE, 0, 0),
				Vector3.new(0, 0, TREE_DISTANCE),
				Vector3.new(0, 0, -TREE_DISTANCE),
			}
	
			for _, offset in ipairs(offsets) do
				local origem = base + offset + Vector3.new(0, 40, 0)
				local hit = workspace:Raycast(origem, Vector3.new(0, -100, 0), params)
				if hit and hit.Normal.Y > 0.65 and hit.Material ~= Enum.Material.Water then
					local destino = hit.Position + Vector3.new(0, altura(hum, root, char), 0)
					if mover(char, root, destino) then
						return true
					end
				end
			end
		end
	
		return false
	end
	
	-- ------------------------------------------------------------------
	-- Coleta
	-- ------------------------------------------------------------------
	local function coletar(doce)
		if not ativo or not vivo or not doce.obj or not doce.obj.Parent then return false end
		local posInicial = doce.pos
		if not posInicial or not doceAcessivel(posInicial) then return false end
	
		local inicio = os.clock()
		local pasta = pastaCandy()
	
		while vivo and ativo and doce.obj.Parent and pasta
			and doce.obj:IsDescendantOf(pasta)
			and os.clock() - inicio < TEMPO_TENTATIVA do
			local pos = posicaoDoce(doce.obj)
			if not pos or not doceAcessivel(pos) then break end
			if not teleportar(pos + Vector3.new(0, 1.6, 0)) then break end
			task.wait(INTERVALO_TENTATIVA)
		end
	
		-- Somente considera coletado se o Candy saiu da pasta.
		local coletado = not doce.obj.Parent or not (pasta and doce.obj:IsDescendantOf(pasta))
	
		if coletado and adicionarPonto(posInicial) then
			logImportante(string.format(
				"[HPX CANDY NOVO SPAWN] X: %.2f | Y: %.2f | Z: %.2f | Total: %d",
				posInicial.X, posInicial.Y, posInicial.Z, #pontos
				))
		end
		if not coletado then
			tentativasFalhas[doce.obj] = os.clock() + PAUSA_DOCE_FALHOU
		end
		return coletado
	end
	
	-- Doces visiveis tem prioridade sobre a rota de exploracao.
	local function tentarDocesDisponiveis()
		local doces = varrerDoces()
		if #doces == 0 then return false end
	
		local _, _, root = personagem()
		if not root then return false end
	
		table.sort(doces, function(a, b)
			return (a.pos - root.Position).Magnitude < (b.pos - root.Position).Magnitude
		end)
	
		for _, info in ipairs(doces) do
			if not ativo or not vivo then return true end
			local pasta = pastaCandy()
			if pasta and info.obj.Parent and info.obj:IsDescendantOf(pasta) and doceAcessivel(info.pos) then
				coletar(info)
			end
		end
		return true
	end
	
	-- ------------------------------------------------------------------
	-- Loop principal
	-- ------------------------------------------------------------------
	local function rodada()
		if rodando then return end
		rodando = true
		task.spawn(function()
			while vivo and ativo do
				-- Primeiro percorre todos os CandyTemplate ja detectados.
				if tentarDocesDisponiveis() then
					task.wait(0.08)
				else
					-- Sem doces carregados: visita pontos conhecidos/arvores e re checa.
					local rota = table.clone(pontos)
					embaralhar(rota)
	
					for _, ponto in ipairs(rota) do
						if not vivo or not ativo then break end
						if #varrerDoces() > 0 then break end
	
						-- A cada N spawns conhecidos, explora uma arvore.
						if visitasConhecidas >= VISITAS_CONHECIDAS_ANTES_ARVORE then
							visitasConhecidas = 0
							if explorarArvore() then
								task.wait(ESPERA_CARREGAR)
								if #varrerDoces() > 0 then break end
							end
						else
							visitasConhecidas = visitasConhecidas + 1
						end
	
						-- Aproximar-se faz o cliente poder receber objetos daquela regiao.
						teleportar(chaoProximo(ponto))
						task.wait(ESPERA_CARREGAR)
						if #varrerDoces() > 0 then break end
	
						-- Explora arredores alternados para cobrir mais regioes
						-- onde o jogo cria os doces de acordo com a posicao do jogador.
						for visita = 1, VISITAS_EXTRAS_POR_PONTO do
							if not vivo or not ativo then break end
							local angulo = random:NextNumber() * math.pi * 2
							local deslocamento = Vector3.new(
								math.cos(angulo) * RAIO_ANALISE_EXTRA,
								0,
								math.sin(angulo) * RAIO_ANALISE_EXTRA
							)
							teleportar(chaoProximo(ponto + deslocamento))
							task.wait(ESPERA_CARREGAR)
							if #varrerDoces() > 0 then break end
						end
	
						task.wait(ESPERA_PONTO)
					end
				end
			end
			rodando = false
		end)
	end
	
	local function atualizarVisual()
		if not botao.Parent then return end
		botao.BackgroundColor3 = ativo and COR_ATIVA or corOriginal
	end
	
	local function alternar()
		if not vivo then return end
		ativo = not ativo
		atualizarVisual()
		if ativo then
			conectarPasta()
			rodada()
		end
	end
	
	-- ------------------------------------------------------------------
	-- Atalho exatamente no estilo do sistema HPX Bones
	-- ------------------------------------------------------------------
	local keyButton = botao:FindFirstChild("keybutton", true)
		or botao:FindFirstChild("keybuton", true)
		or botao:FindFirstChild("key", true)
		or botao:FindFirstChild("tecla", true)
	
	-- Se o keybutton for um Frame, procura o campo dentro dele.
	if keyButton and not (keyButton:IsA("TextBox") or keyButton:IsA("TextButton")) then
		keyButton = keyButton:FindFirstChildWhichIsA("TextBox", true)
			or keyButton:FindFirstChildWhichIsA("TextButton", true)
	end
	
	-- Registro de atalhos: usa _G/getgenv para ser compartilhado com
	-- Bones/Lobo/Potions mesmo com o codigo ofuscado.
	local function registroAtalhos()
		local env = nil
		if type(getgenv) == "function" then
			env = getgenv()
		elseif type(getfenv) == "function" then
			env = getfenv(0)
		end
		if type(env) == "table" then
			env.HPX_Atalhos = env.HPX_Atalhos or {}
			return env.HPX_Atalhos
		end
		_G.HPX_Atalhos = _G.HPX_Atalhos or {}
		return _G.HPX_Atalhos
	end
	
	local TECLA_ATIVAR = nil
	local numeros = {"Zero", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine"}
	local atualizandoTextoTecla = false
	local avisoSequencia = 0
	local capturando = false
	
	local function nomeVisivel(keyCode)
		if not keyCode then return nil end
		for i, nome in ipairs(numeros) do
			if keyCode.Name == nome then return tostring(i - 1) end
		end
		return keyCode.Name
	end
	
	local function atualizarTextoTecla()
		if not keyButton or not keyButton.Parent then return end
		atualizandoTextoTecla = true
		keyButton.Text = TECLA_ATIVAR and nomeVisivel(TECLA_ATIVAR) or "-"
		atualizandoTextoTecla = false
	end
	
	local function obterTecla(texto)
		local nome = string.upper((texto or ""):sub(1, 1))
		if #nome ~= 1 then return nil end
		local codigo = string.byte(nome)
		if not codigo or not ((codigo >= 48 and codigo <= 57) or (codigo >= 65 and codigo <= 90)) then
			return nil
		end
		if codigo >= 48 and codigo <= 57 then
			return Enum.KeyCode[numeros[codigo - 47]]
		end
		return Enum.KeyCode[nome]
	end
	
	local function donoDaTecla(nome)
		local reg = registroAtalhos()
		if typeof(reg) == "Instance" then
			local v = reg:FindFirstChild(nome)
			return v and v:IsA("StringValue") and v.Value or nil
		end
		if type(reg) == "table" then
			local v = reg[nome]
			return typeof(v) == "Instance" and v:IsA("StringValue") and v.Value or v
		end
	end
	
	local function gravarDono(nome, dono)
		local reg = registroAtalhos()
		if typeof(reg) == "Instance" then
			local v = reg:FindFirstChild(nome)
			if dono then
				if not v then
					v = Instance.new("StringValue")
					v.Name = nome
					v.Parent = reg
				end
				if v:IsA("StringValue") then v.Value = dono end
			elseif v and v:IsA("StringValue") and v.Value == IDENTIFICADOR then
				v:Destroy()
			end
		elseif type(reg) == "table" then
			if dono or reg[nome] == IDENTIFICADOR then reg[nome] = dono end
		end
	end
	
	local function definirTecla(keyCode)
		if not keyCode or keyCode == Enum.KeyCode.Unknown then return end
		local nome = nomeVisivel(keyCode)
		local dono = donoDaTecla(nome) or donoDaTecla(keyCode.Name)
		if dono and dono ~= "" and dono ~= IDENTIFICADOR then
			avisoSequencia = avisoSequencia + 1
			local seq = avisoSequencia
			if keyButton then
				atualizandoTextoTecla = true
				keyButton.Text = "USADA"
				atualizandoTextoTecla = false
			end
			task.delay(1.2, function()
				if vivo and seq == avisoSequencia then atualizarTextoTecla() end
			end)
			return
		end
		avisoSequencia = avisoSequencia + 1
		if TECLA_ATIVAR then
			local antiga = nomeVisivel(TECLA_ATIVAR)
			gravarDono(antiga, nil)
			if antiga ~= TECLA_ATIVAR.Name then gravarDono(TECLA_ATIVAR.Name, nil) end
		end
		TECLA_ATIVAR = keyCode
		gravarDono(nome, IDENTIFICADOR)
		atualizarTextoTecla()
		if keyButton and keyButton:IsA("TextBox") and keyButton:IsFocused() then
			keyButton:ReleaseFocus()
		end
	end
	
	if keyButton and keyButton:IsA("TextBox") then
		keyButton.TextEditable = true
		keyButton.ClearTextOnFocus = false
		local inicial = obterTecla(keyButton.Text)
		if inicial then definirTecla(inicial) end
		table.insert(conexoes, keyButton:GetPropertyChangedSignal("Text"):Connect(function()
			if atualizandoTextoTecla then return end
			local primeiro = string.upper(keyButton.Text or ""):sub(1, 1)
			local tecla = obterTecla(primeiro)
			atualizandoTextoTecla = true
			keyButton.Text = tecla and primeiro or ""
			atualizandoTextoTecla = false
			if tecla then definirTecla(tecla) end
		end))
		table.insert(conexoes, keyButton.FocusLost:Connect(atualizarTextoTecla))
	elseif keyButton and keyButton:IsA("TextButton") then
		local inicial = obterTecla(keyButton.Text)
		if inicial then definirTecla(inicial) end
		table.insert(conexoes, keyButton.Activated:Connect(function()
			capturando = true
			keyButton.Text = "..."
		end))
	end
	
	table.insert(conexoes, botao.Activated:Connect(function()
		if capturando then return end
		alternar()
	end))
	
	table.insert(conexoes, UIS.InputBegan:Connect(function(input, processado)
		if not vivo or input.UserInputType ~= Enum.UserInputType.Keyboard then return end
		if capturando then
			capturando = false
			local tecla = obterTecla(nomeVisivel(input.KeyCode))
			if tecla then definirTecla(tecla) else atualizarTextoTecla() end
			return
		end
		if processado or UIS:GetFocusedTextBox() then return end
		if TECLA_ATIVAR and input.KeyCode == TECLA_ATIVAR then alternar() end
	end))
	
	_G.HPX_CandyRota_Parar = function()
		vivo, ativo = false, false
		if TECLA_ATIVAR then
			local nome = nomeVisivel(TECLA_ATIVAR)
			gravarDono(nome, nil)
			if nome ~= TECLA_ATIVAR.Name then gravarDono(TECLA_ATIVAR.Name, nil) end
		end
		atualizarVisual()
		if conexaoPasta then conexaoPasta:Disconnect() end
		for _, c in ipairs(conexoes) do c:Disconnect() end
	end
	
	table.insert(conexoes, botao.Destroying:Connect(function()
		if vivo then _G.HPX_CandyRota_Parar() end
	end))
	
	atualizarTextoTecla()
	atualizarVisual()
	conectarPasta()
	
end
local function FZBIE_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.voxUp.RoVibes.BoneButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_BoneButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	
	local player = Players.LocalPlayer
	
	local OSSOS_NECESSARIOS = 10
	
	local RAIO_SCAN = 2200
	local PASSO_SCAN = 450
	
	local RAIO_SCAN_FINO = 1000
	local PASSO_SCAN_FINO = 150
	
	local RAIO_SCAN_EXTRA = 2200
	local PASSO_SCAN_EXTRA = 110
	
	local TEMPO_ANALISE = 0.25
	local TEMPO_ANALISE_FINA = 0.3
	local TEMPO_ANALISE_EXTRA = 0.35
	
	local TEMPO_MAX_COLETA = 1.5
	local INTERVALO_COLETA = 0.04
	
	local INTERVALO_CICLOS = 0.5
	local TEMPO_COOLDOWN_BONE = 5
	
	local ativo = false
	local executando = false
	local geracao = 0
	
	local ossosInicial = 0
	local coletadosSessao = 0
	local ultimaQuantidadeGUI = nil
	
	local contados = {}
	local cooldownBones = {}
	
	local ciclo = 0
	local proximaTentativaSkeleton = 0
	local atualizarBotao = function() end
	
	local function pareceAsaDeOssos(obj)
		if not obj then
			return false
		end
	
		local nome = obj.Name:lower():gsub("[%s_%-]", "")
		return nome == "bonewings"
			or nome == "bonewing"
			or nome == "asadeossos"
			or nome == "asaossos"
	end
	
	local function procurarAsaDeOssos(container)
		if not container then
			return nil
		end
	
		for _, obj in ipairs(container:GetDescendants()) do
			if pareceAsaDeOssos(obj) then
				return obj
			end
		end
	
		return nil
	end
	
	local function funcionando(token)
		return ativo and geracao == token
	end
	
	local function esperar(tempo, token)
		local fim = os.clock() + tempo
	
		while funcionando(token) and os.clock() < fim do
			task.wait(math.min(0.05, fim - os.clock()))
		end
	
		return funcionando(token)
	end
	
	local function temAsa()
		local backpack = player:FindFirstChild("Backpack")
	
		if backpack then
			local fly = backpack:FindFirstChild("Fly")
	
			if fly and fly:IsA("Tool") then
				return true, fly
			end
	
			local boneWings = procurarAsaDeOssos(backpack)
			if boneWings then
				return true, boneWings
			end
		end
	
		local character = player.Character
	
		if character then
			local fly = character:FindFirstChild("Fly")
	
			if fly and fly:IsA("Tool") then
				return true, fly
			end
	
			local asa = character:FindFirstChild("AsaClone")
	
			if asa then
				return true, asa
			end
	
			local boneWings = procurarAsaDeOssos(character)
			if boneWings then
				return true, boneWings
			end
		end
	
		return false, nil
	end
	
	local function personagem()
		local character = player.Character
	
		if not character then
			return nil
		end
	
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		local root = character:FindFirstChild("HumanoidRootPart")
	
		if not humanoid or not root or humanoid.Health <= 0 then
			return nil
		end
	
		return character, humanoid, root
	end
	
	local function lerQuantidadeOssos()
		local gui = player:FindFirstChild("PlayerGui")
	
		if not gui then
			return nil
		end
	
		for _, obj in ipairs(gui:GetDescendants()) do
			if obj:IsA("TextLabel") or obj:IsA("TextButton") then
				local texto = obj.Text:lower():gsub("%s+", " ")
	
				local numero =
					texto:match("voc[eê] tem%s+(%d+)%s+ossos")
					or texto:match("ossos%s*:%s*(%d+)")
					or texto:match("ossos?%s*:?%s*(%d+)%s*/%s*%d+")
					or texto:match("bones?%s*:?%s*(%d+)%s*/%s*%d+")
					or texto:match("you have%s+(%d+)%s+bones")
					or texto:match("bones?%s*:%s*(%d+)")
	
				if not numero and (texto:find("ossos", 1, true) or texto:find("bones", 1, true)) then
					local atual = obj.Parent
					for _ = 1, 2 do
						if not atual then
							break
						end
	
						for _, filho in ipairs(atual:GetDescendants()) do
							if filho:IsA("TextLabel") or filho:IsA("TextButton") then
								local valor = filho.Text:match("(%d+)%s*/%s*%d+")
								if valor then
									return tonumber(valor)
								end
							end
						end
	
						atual = atual.Parent
					end
				end
	
				if numero then
					return tonumber(numero)
				end
			end
		end
	
		return nil
	end
	
	local function quantidadeAtual()
		local gui = lerQuantidadeOssos()
	
		if gui ~= nil then
			ultimaQuantidadeGUI = gui
	
			return math.max(
				gui,
				ossosInicial + coletadosSessao
			)
		end
	
		return ossosInicial + coletadosSessao
	end
	
	local function atualizarQuantidade()
		local gui = lerQuantidadeOssos()
	
		if gui ~= nil then
			ultimaQuantidadeGUI = gui
	
			local estimado = ossosInicial + coletadosSessao
	
			if gui > estimado then
				ossosInicial = gui
				coletadosSessao = 0
			end
		end
	end
	
	local function pegarPastaBones()
		return workspace:FindFirstChild("BonesLocal")
	end
	
	local function pegarParteBone(model)
		if not model then
			return nil
		end
	
		if model:IsA("BasePart") then
			return model
		end
	
		local stack = model:FindFirstChild("stack", true)
	
		if stack and stack:IsA("BasePart") then
			return stack
		end
	
		if model:IsA("Model") and model.PrimaryPart then
			return model.PrimaryPart
		end
	
		return model:FindFirstChildWhichIsA("BasePart", true)
	end
	
	local function boneExiste(model)
		local pasta = pegarPastaBones()
	
		return model ~= nil
			and model.Parent ~= nil
			and pasta ~= nil
			and model:IsDescendantOf(pasta)
	end
	
	local function alturaPersonagem()
		local character, humanoid, root = personagem()
	
		if not character then
			return 3
		end
	
		local altura = humanoid.HipHeight + root.Size.Y / 2
	
		if humanoid.RigType == Enum.HumanoidRigType.R6 then
			local perna = character:FindFirstChild("Left Leg")
	
			if perna then
				altura += perna.Size.Y
			end
		end
	
		return altura
	end
	
	local function procurarChaoTerrain(posicao, token)
		local ignorar = {}
	
		if player.Character then
			table.insert(ignorar, player.Character)
		end
	
		local bones = pegarPastaBones()
	
		if bones then
			table.insert(ignorar, bones)
		end
	
		for _ = 1, 30 do
			if not funcionando(token) then
				return nil
			end
	
			local params = RaycastParams.new()
	
			params.FilterType = Enum.RaycastFilterType.Exclude
			params.FilterDescendantsInstances = ignorar
	
			local resultado = workspace:Raycast(
				Vector3.new(posicao.X, 1200, posicao.Z),
				Vector3.new(0, -2400, 0),
				params
			)
	
			if not resultado then
				return nil
			end
	
			if resultado.Instance == workspace.Terrain then
				if resultado.Material ~= Enum.Material.Water then
					return resultado.Position
				end
	
				return nil
			end
	
			table.insert(ignorar, resultado.Instance)
		end
	
		return nil
	end
	
	local function teleportarNoChao(posicao, token)
		if not funcionando(token) then
			return false
		end
	
		local character, humanoid, root = personagem()
	
		if not character then
			return false
		end
	
		local destino = posicao + Vector3.new(
			0,
			alturaPersonagem() + 0.1,
			0
		)
	
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	
		character:PivotTo(CFrame.new(destino))
	
		pcall(function()
			humanoid:ChangeState(Enum.HumanoidStateType.Running)
		end)
	
		RunService.Heartbeat:Wait()
	
		return funcionando(token)
	end
	
	local function posicaoPrompt(prompt)
		if not prompt or not prompt.Parent then
			return nil
		end
	
		local parent = prompt.Parent
	
		if parent:IsA("Attachment") then
			return parent.WorldPosition
		end
	
		if parent:IsA("BasePart") then
			return parent.Position
		end
	
		local parte = parent:FindFirstChildWhichIsA("BasePart", true)
	
		return parte and parte.Position or nil
	end
	
	local function irParaBancada(prompt, token)
		if not funcionando(token) then
			return false
		end
	
		local pos = posicaoPrompt(prompt)
	
		if not pos then
			return false
		end
	
		local character, humanoid, root = personagem()
	
		if not character then
			return false
		end
	
		local direcao = root.Position - pos
	
		direcao = Vector3.new(direcao.X, 0, direcao.Z)
	
		if direcao.Magnitude < 0.1 then
			direcao = Vector3.new(1, 0, 0)
		else
			direcao = direcao.Unit
		end
	
		local alcance = math.max(
			1.2,
			math.min(2, prompt.MaxActivationDistance * 0.5)
		)
	
		local alvo = pos + direcao * alcance
	
		local chao = procurarChaoTerrain(alvo, token)
	
		if chao then
			teleportarNoChao(chao, token)
		else
			character:PivotTo(
				CFrame.new(alvo.X, pos.Y + 2, alvo.Z)
			)
		end
	
		if not esperar(0.15, token) then
			return false
		end
	
		local _, _, rootAtual = personagem()
	
		if rootAtual then
			local olhar = Vector3.new(
				pos.X,
				rootAtual.Position.Y,
				pos.Z
			)
	
			if (olhar - rootAtual.Position).Magnitude > 0.05 then
				rootAtual.CFrame = CFrame.lookAt(
					rootAtual.Position,
					olhar
				)
			end
		end
	
		return funcionando(token)
	end
	
	local function ativarPrompt(prompt, token)
		if not funcionando(token)
			or not prompt
			or not prompt.Parent
			or not prompt.Enabled then
	
			return false
		end
	
		local disparou = false
	
		local conexao = prompt.Triggered:Connect(function()
			disparou = true
		end)
	
		local usouFire = false
	
		if type(fireproximityprompt) == "function" then
			local ok = pcall(function()
				fireproximityprompt(prompt)
			end)
	
			usouFire = ok
		end
	
		if usouFire then
			esperar(
				math.max(prompt.HoldDuration + 0.2, 0.3),
				token
			)
		end
	
		if not disparou and funcionando(token) then
			local iniciou = false
	
			local ok, erro = pcall(function()
				prompt:InputHoldBegin()
				iniciou = true
			end)
	
			if ok and iniciou then
				esperar(
					math.max(prompt.HoldDuration + 0.3, 0.3),
					token
				)
	
				pcall(function()
					prompt:InputHoldEnd()
				end)
			else
				warn("[HPX BONES] Erro no prompt:", erro)
			end
		end
	
		if conexao then
			conexao:Disconnect()
		end
	
		return disparou
	end
	
	local function textoDaGui(obj)
		local partes = {}
	
		if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
			table.insert(partes, obj.Text)
		end
	
		for _, filho in ipairs(obj:GetDescendants()) do
			if filho:IsA("TextLabel") or filho:IsA("TextButton") or filho:IsA("TextBox") then
				table.insert(partes, filho.Text)
			end
		end
	
		return table.concat(partes, " "):lower():gsub("%s+", " ")
	end
	
	local function guiEstaVisivel(obj)
		local atual = obj
		while atual and atual ~= player do
			if atual:IsA("ScreenGui") and not atual.Enabled then
				return false
			end
			if atual:IsA("GuiObject") and not atual.Visible then
				return false
			end
			atual = atual.Parent
		end
		return true
	end
	
	local function pegarPlayerGui()
		return player:FindFirstChildOfClass("PlayerGui") or player:FindFirstChild("PlayerGui")
	end
	
	local function acharPainelBoneCraft()
		local gui = pegarPlayerGui()
		if not gui then
			return nil
		end
	
		for _, obj in ipairs(gui:GetDescendants()) do
			if (obj:IsA("TextLabel") or obj:IsA("TextButton"))
				and guiEstaVisivel(obj)
				and obj.Text:lower():find("bone crafting", 1, true) then
	
				local atual = obj
				while atual and atual ~= gui do
					if atual:IsA("ScreenGui") then
						return atual
					end
					atual = atual.Parent
				end
	
				return obj.Parent
			end
		end
	
		return nil
	end
	
	local function painelJaCraftado(painel)
		if not painel then
			return false
		end
	
		for _, obj in ipairs(painel:GetDescendants()) do
			if (obj:IsA("TextLabel") or obj:IsA("TextButton")) and guiEstaVisivel(obj) then
				local texto = obj.Text:lower()
				if texto:find("crafted", 1, true)
					or texto:find("craftado", 1, true)
					or texto:find("fabricado", 1, true) then
					return true
				end
			end
		end
	
		return false
	end
	
	local function acharBotaoBoneWings(raiz, exigirAcaoCraft)
		if not raiz then
			return nil
		end
	
		for _, obj in ipairs(raiz:GetDescendants()) do
			if obj:IsA("GuiButton") and obj.Active and guiEstaVisivel(obj) then
				local texto = textoDaGui(obj)
				local bone = texto:find("bone", 1, true) or texto:find("osso", 1, true)
				local wings = texto:find("wing", 1, true) or texto:find("asa", 1, true)
				local craft = texto:find("craft", 1, true) or texto:find("criar", 1, true)
				local crafted = texto:find("crafted", 1, true) or texto:find("craftado", 1, true)
	
				if exigirAcaoCraft then
					if craft and not crafted then
						return obj
					end
				elseif bone and wings and craft and not crafted then
					return obj
				end
			end
		end
	
		return nil
	end
	
	local function clicarBotaoGui(botao)
		if not botao then
			return false
		end
	
		local ok = pcall(function()
			botao:Activate()
		end)
		if ok then
			return true
		end
	
		if type(firesignal) == "function" then
			ok = pcall(function()
				firesignal(botao.Activated)
			end)
			if ok then
				return true
			end
	
			if botao:IsA("TextButton") then
				ok = pcall(function()
					firesignal(botao.MouseButton1Click)
				end)
				if ok then
					return true
				end
			end
		end
	
		return false
	end
	
	local function aguardarPainelBoneCraft(token, tempo)
		local fim = os.clock() + tempo
		while funcionando(token) and os.clock() < fim do
			local painel = acharPainelBoneCraft()
			if painel then
				return painel
			end
			task.wait(0.1)
		end
		return nil
	end
	
	local function acharEsqueleto()
		local pasta = workspace:FindFirstChild("NPCs")
		if pasta then
			for _, obj in ipairs(pasta:GetChildren()) do
				if obj.Name:lower() == "skeleton" or obj.Name:lower() == "esqueleto" then
					return obj
				end
			end
		end
	
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj.Name:lower() == "skeleton" or obj.Name:lower() == "esqueleto" then
				return obj
			end
		end
	
		return nil
	end
	
	local function acharInteracaoEsqueleto(esqueleto)
		local melhorPrompt = nil
		local melhorPontos = -math.huge
		local clickDetector = nil
	
		for _, obj in ipairs(esqueleto:GetDescendants()) do
			if obj:IsA("ProximityPrompt") and obj.Enabled then
				local contexto = (obj.Name .. " " .. obj.ActionText .. " " .. obj.ObjectText):lower()
				local pontos = 1
	
				if contexto:find("talk", 1, true)
					or contexto:find("speak", 1, true)
					or contexto:find("interact", 1, true)
					or contexto:find("falar", 1, true)
					or contexto:find("convers", 1, true) then
					pontos += 100
				end
				if contexto:find("skeleton", 1, true) or contexto:find("esqueleto", 1, true) then
					pontos += 20
				end
	
				local atual = obj.Parent
				while atual and atual ~= esqueleto do
					local nome = atual.Name:lower()
					if nome:find("mesa", 1, true) or nome:find("table", 1, true) or nome:find("craft", 1, true) then
						pontos -= 200
					end
					atual = atual.Parent
				end
	
				if pontos > melhorPontos then
					melhorPontos = pontos
					melhorPrompt = obj
				end
			elseif obj:IsA("ClickDetector") and not clickDetector then
				clickDetector = obj
			end
		end
	
		if melhorPrompt and melhorPontos > 0 then
			return melhorPrompt, nil
		end
		return nil, clickDetector
	end
	
	local function falarComEsqueleto(token)
		local esqueleto = acharEsqueleto()
		if not esqueleto then
			warn("[HPX BONES] Pasta NPCs/Skeleton nao encontrada.")
			return false
		end
	
		local prompt, clickDetector = acharInteracaoEsqueleto(esqueleto)
		if prompt then
			print("[HPX BONES] Interagindo com NPC Skeleton.")
			if not irParaBancada(prompt, token) then
				return false
			end
			ativarPrompt(prompt, token)
			return esperar(0.4, token)
		end
	
		if clickDetector and type(fireclickdetector) == "function" then
			local parte = clickDetector.Parent
			if parte and parte:IsA("BasePart") then
				local _, _, root = personagem()
				if root then
					local direcao = root.Position - parte.Position
					direcao = Vector3.new(direcao.X, 0, direcao.Z)
					if direcao.Magnitude < 0.1 then
						direcao = Vector3.new(1, 0, 0)
					else
						direcao = direcao.Unit
					end
					local alvo = parte.Position + direcao * 3
					local chao = procurarChaoTerrain(alvo, token)
					if chao then
						teleportarNoChao(chao, token)
					end
				end
			end
	
			local ok = pcall(function()
				fireclickdetector(clickDetector)
			end)
			return ok and esperar(0.4, token)
		end
	
		warn("[HPX BONES] Interacao do NPC Skeleton nao encontrada.")
		return false
	end
	
	local function tentarCriar(token)
		if not funcionando(token) then
			return false
		end
	
		local painel = acharPainelBoneCraft()
		if painelJaCraftado(painel) then
			print("[HPX BONES] Bone Wings ja aparece como Crafted.")
			return true
		end
	
		local tem, item = temAsa()
		if tem then
			print("[HPX BONES] Asa ja encontrada:", item:GetFullName())
			return true
		end
	
		local playerGui = pegarPlayerGui()
		local botaoDialogo = acharBotaoBoneWings(playerGui, false)
	
		if not painel and not botaoDialogo and os.clock() >= proximaTentativaSkeleton then
			proximaTentativaSkeleton = os.clock() + 4
			falarComEsqueleto(token)
	
			local fim = os.clock() + 3
			while funcionando(token) and os.clock() < fim do
				painel = acharPainelBoneCraft()
				botaoDialogo = acharBotaoBoneWings(playerGui, false)
				if painel or botaoDialogo then
					break
				end
				task.wait(0.1)
			end
		end
	
		if not painel then
			botaoDialogo = botaoDialogo or acharBotaoBoneWings(playerGui, false)
			if botaoDialogo then
				print("[HPX BONES] Abrindo a receita Bone Wings.")
				clicarBotaoGui(botaoDialogo)
				painel = aguardarPainelBoneCraft(token, 4)
			end
		end
	
		if not funcionando(token) then
			return false
		end
	
		if not painel then
			if quantidadeAtual() >= OSSOS_NECESSARIOS then
				warn("[HPX BONES] Painel Bone Crafting nao abriu depois da conversa com Skeleton.")
			end
			return false
		end
	
		if painelJaCraftado(painel) then
			print("[HPX BONES] Bone Wings ja esta Crafted; nao vou craftar novamente.")
			return true
		end
	
		atualizarQuantidade()
		if quantidadeAtual() < OSSOS_NECESSARIOS then
			return false
		end
	
		local botaoCraft = acharBotaoBoneWings(painel, true)
		if not botaoCraft then
			warn("[HPX BONES] Botao Craft nao encontrado no painel Bone Crafting.")
			return false
		end
	
		print("[HPX BONES] 10 ossos encontrados; clicando em Craft.")
		clicarBotaoGui(botaoCraft)
	
		local fim = os.clock() + 6
		while funcionando(token) and os.clock() < fim do
			painel = acharPainelBoneCraft()
			if painelJaCraftado(painel) then
				print("[HPX BONES] Bone Wings craftado com sucesso.")
				return true
			end
	
			local temDepois, itemDepois = temAsa()
			if temDepois then
				print("[HPX BONES] Asa obtida:", itemDepois:GetFullName())
				return true
			end
	
			task.wait(0.15)
		end
	
		warn("[HPX BONES] Ainda nao consegui confirmar o craft de Bone Wings.")
		return false
	end
	local function listarBones()
		local pasta = pegarPastaBones()
	
		if not pasta then
			return {}
		end
	
		local _, _, root = personagem()
	
		if not root then
			return {}
		end
	
		local lista = {}
		local agora = os.clock()
	
		for _, obj in ipairs(pasta:GetDescendants()) do
			if obj:IsA("Model")
				and not contados[obj]
				and (not cooldownBones[obj] or cooldownBones[obj] <= agora) then
	
				local parte = pegarParteBone(obj)
	
				if parte then
					table.insert(lista, {
						Model = obj,
						Distancia = (root.Position - parte.Position).Magnitude
					})
				end
			end
		end
	
		table.sort(lista, function(a, b)
			return a.Distancia < b.Distancia
		end)
	
		return lista
	end
	
	local function tocarBone(model, token)
		local _, _, root = personagem()
	
		if not root then
			return
		end
	
		if type(firetouchinterest) ~= "function" then
			return
		end
	
		local partes = {}
	
		if model:IsA("BasePart") then
			table.insert(partes, model)
		end
	
		for _, obj in ipairs(model:GetDescendants()) do
			if obj:IsA("BasePart") then
				table.insert(partes, obj)
			end
		end
	
		for _, parte in ipairs(partes) do
			if not funcionando(token) then
				return
			end
	
			pcall(function()
				firetouchinterest(root, parte, 0)
				task.wait()
				firetouchinterest(root, parte, 1)
			end)
		end
	end
	
	local function registrarColeta(model)
		if contados[model] then
			return
		end
	
		contados[model] = true
		coletadosSessao += 1
	
	
	end
	
	local function coletarBone(model, token)
		if not funcionando(token) or not boneExiste(model) then
			return false
		end
	
		local inicio = os.clock()
		local antes = quantidadeAtual()
	
		while funcionando(token)
			and boneExiste(model)
			and os.clock() - inicio < TEMPO_MAX_COLETA do
	
			local parte = pegarParteBone(model)
	
			if not parte then
				break
			end
	
			local character, humanoid = personagem()
	
			if not character then
				break
			end
	
			character:PivotTo(
				CFrame.new(
					parte.Position.X,
					parte.Position.Y + 1.3,
					parte.Position.Z
				)
			)
	
			pcall(function()
				humanoid:ChangeState(Enum.HumanoidStateType.Running)
			end)
	
			humanoid:Move(Vector3.new(0.06, 0, 0), false)
	
			tocarBone(model, token)
	
			if not esperar(INTERVALO_COLETA, token) then
				return false
			end
	
			if not boneExiste(model) then
				registrarColeta(model)
				return true
			end
	
			local depois = quantidadeAtual()
	
			if depois > antes then
				contados[model] = true
	
	
				return true
			end
		end
	
		if not boneExiste(model) and funcionando(token) then
			registrarColeta(model)
			return true
		end
	
		cooldownBones[model] = os.clock() + TEMPO_COOLDOWN_BONE
	
		return false
	end
	
	local function analisarArea(tempo, token)
		local fim = os.clock() + tempo
	
		while funcionando(token) and os.clock() < fim do
			if temAsa() then
				return "asa"
			end
	
			if quantidadeAtual() >= OSSOS_NECESSARIOS then
				return "bancada"
			end
	
			local lista = listarBones()
	
			for _, info in ipairs(lista) do
				if not funcionando(token) then
					return "cancelado"
				end
	
				if boneExiste(info.Model) then
					coletarBone(info.Model, token)
				end
	
				if temAsa() then
					return "asa"
				end
	
				if quantidadeAtual() >= OSSOS_NECESSARIOS then
					return "bancada"
				end
			end
	
			if not esperar(0.03, token) then
				return "cancelado"
			end
		end
	
		return "continuar"
	end
	
	local function gerarPontos(origem, raioMaximo, passo)
		local pontos = {origem}
	
		for raio = passo, raioMaximo, passo do
			local quantidade = math.max(
				8,
				math.floor(2 * math.pi * raio / passo)
			)
	
			for i = 1, quantidade do
				local angulo = (i / quantidade) * math.pi * 2
	
				table.insert(
					pontos,
					Vector3.new(
						origem.X + math.cos(angulo) * raio,
						origem.Y,
						origem.Z + math.sin(angulo) * raio
					)
				)
			end
		end
	
		return pontos
	end
	
	local function executarScan(origem, raio, passo, tempo, token)
		local pontos = gerarPontos(origem, raio, passo)
	
	
		for i, ponto in ipairs(pontos) do
			if not funcionando(token) then
				return "cancelado"
			end
	
			if temAsa() then
				return "asa"
			end
	
			if quantidadeAtual() >= OSSOS_NECESSARIOS then
				return "bancada"
			end
	
			local chao = procurarChaoTerrain(ponto, token)
	
			if chao then
				local teleportou = teleportarNoChao(chao, token)
	
				if teleportou then
					local resultado = analisarArea(tempo, token)
	
					if resultado ~= "continuar" then
						return resultado
					end
				end
			end
	
		end
	
		return "finalizado"
	end
	
	local function iniciar(token)
		local terminouNormalmente = false
	
		local ok, erro = pcall(function()
			local character, humanoid, root = personagem()
	
			if not root then
				warn("[HPX BONES] Personagem não encontrado.")
				return
			end
	
			local origem = root.Position
	
			local inicial = lerQuantidadeOssos()
	
			if inicial ~= nil then
				ossosInicial = inicial
			else
				ossosInicial = 0
			end
	
	
			while funcionando(token) do
				local tem, item = temAsa()
	
				if tem then
					print("[HPX BONES] ✅ Você já tem a asa!")
	
					terminouNormalmente = true
					break
				end
	
				ciclo += 1
	
	
				local criou = tentarCriar(token)
	
				if not funcionando(token) then
					break
				end
	
				if criou or temAsa() then
					print("[HPX BONES] ✅ Asa obtida!")
					terminouNormalmente = true
					break
				end
	
	
				local resultado
	
				if quantidadeAtual() < OSSOS_NECESSARIOS then
					if ciclo == 1 then
						resultado = executarScan(
							origem,
							RAIO_SCAN,
							PASSO_SCAN,
							TEMPO_ANALISE,
							token
						)
					elseif ciclo == 2 then
						resultado = executarScan(
							origem,
							RAIO_SCAN_FINO,
							PASSO_SCAN_FINO,
							TEMPO_ANALISE_FINA,
							token
						)
					else
						resultado = executarScan(
							origem,
							RAIO_SCAN_EXTRA,
							PASSO_SCAN_EXTRA,
							TEMPO_ANALISE_EXTRA,
							token
						)
					end
				else
					resultado = "bancada"
				end
	
				if not funcionando(token) then
					break
				end
	
				if resultado == "asa" then
					terminouNormalmente = true
					break
				end
	
	
				local conseguiu = tentarCriar(token)
	
				if not funcionando(token) then
					break
				end
	
				if conseguiu or temAsa() then
					print(
						"[HPX BONES] ✅ Asa criada com sucesso!"
					)
	
					terminouNormalmente = true
					break
				end
	
	
				if not esperar(INTERVALO_CICLOS, token) then
					break
				end
			end
		end)
	
		if not ok then
			warn("[HPX BONES] Erro:", erro)
		end
	
		if geracao == token then
			ativo = false
			atualizarBotao()
	
			if terminouNormalmente then
				print(
					"[HPX BONES] ✅ Processo finalizado automaticamente."
				)
			end
		end
	
		executando = false
	end
	
	local function alternar()
		if ativo then
			ativo = false
			geracao += 1
			atualizarBotao()
	
			print("[HPX BONES] ❌ DESATIVADO")
	
			return
		end
	
		local tem, item = temAsa()
	
		if tem then
			print("[HPX BONES] ✅ Você já possui a asa.")
			print("[HPX BONES] Item:", item:GetFullName())
			return
		end
	
		if executando then
			warn("[HPX BONES] Aguardando a execução anterior encerrar.")
			return
		end
	
		ativo = true
		executando = true
		geracao += 1
	
		local token = geracao
		atualizarBotao()
	
		contados = {}
		cooldownBones = {}
	
		ossosInicial = 0
		coletadosSessao = 0
		ultimaQuantidadeGUI = nil
		ciclo = 0
		proximaTentativaSkeleton = 0
	
		print("[HPX BONES] ✅ ATIVADO")
	
		task.spawn(function()
			iniciar(token)
		end)
	end
	
	
	local playerGui = player:WaitForChild("PlayerGui")
	_G.HPX_Atalhos = _G.HPX_Atalhos or {}
	local OWNER = "Osso"
	
	local function encontrarBotao()
		for _, obj in ipairs(playerGui:GetDescendants()) do
			if obj.Name == "BoneButton" and obj:IsA("GuiButton") then
				return obj
			end
		end
		return nil
	end
	
	local boneButton = encontrarBotao()
	if not boneButton then
		warn("[HPX BONES] BoneButton não encontrado no PlayerGui.")
		return
	end
	
	local keyButton = boneButton:FindFirstChild("keybutton", true)
		or boneButton:FindFirstChild("keybuton", true)
		or boneButton:FindFirstChild("key", true)
		or boneButton:FindFirstChild("tecla", true)
	
	local corOriginal = boneButton.BackgroundColor3
	local corAtiva = Color3.fromRGB(0, 170, 0)
	local TECLA_ATIVAR = nil
	local numeros = {"Zero", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine"}
	local function nomeVisivel(keyCode)
		if not keyCode then return nil end
		for i, nome in ipairs(numeros) do
			if keyCode.Name == nome then return tostring(i - 1) end
		end
		return keyCode.Name
	end
	local atualizandoTextoTecla = false
	local avisoSequencia = 0
	local capturando = false
	
	atualizarBotao = function()
		if boneButton and boneButton.Parent then
			boneButton.BackgroundColor3 = ativo and corAtiva or corOriginal
		end
	end
	
	local function atualizarTextoTecla()
		if not keyButton or not keyButton.Parent then return end
		local texto = TECLA_ATIVAR and nomeVisivel(TECLA_ATIVAR) or "-"
		atualizandoTextoTecla = true
		keyButton.Text = texto
		atualizandoTextoTecla = false
	end
	
	local function obterTecla(texto)
		local nome = string.upper((texto or ""):sub(1, 1))
		if #nome ~= 1 then return nil end
		local codigo = string.byte(nome)
		if not ((codigo >= 48 and codigo <= 57) or (codigo >= 65 and codigo <= 90)) then
			return nil
		end
		if codigo >= 48 and codigo <= 57 then
			return Enum.KeyCode[numeros[codigo - 47]]
		end
		return Enum.KeyCode[nome]
	end
	
	local function definirTecla(keyCode)
		if not keyCode or keyCode == Enum.KeyCode.Unknown then return end
		local nome = nomeVisivel(keyCode)
		local dono = _G.HPX_Atalhos[nome]
	
		if dono and dono ~= OWNER then
			avisoSequencia += 1
			local seq = avisoSequencia
			if keyButton then
				atualizandoTextoTecla = true
				keyButton.Text = "USADA"
				atualizandoTextoTecla = false
			end
			task.delay(1.2, function()
				if seq == avisoSequencia then atualizarTextoTecla() end
			end)
			return
		end
	
		avisoSequencia += 1
		if TECLA_ATIVAR and _G.HPX_Atalhos[nomeVisivel(TECLA_ATIVAR)] == OWNER then
			_G.HPX_Atalhos[nomeVisivel(TECLA_ATIVAR)] = nil
		end
		TECLA_ATIVAR = keyCode
		_G.HPX_Atalhos[nome] = OWNER
		atualizarTextoTecla()
	
		if keyButton and keyButton:IsA("TextBox") and keyButton:IsFocused() then
			keyButton:ReleaseFocus()
		end
	end
	
	if keyButton and keyButton:IsA("TextBox") then
		keyButton.TextEditable = true
		keyButton.ClearTextOnFocus = false
		local inicial = obterTecla(keyButton.Text)
		if inicial then definirTecla(inicial) end
	
		keyButton:GetPropertyChangedSignal("Text"):Connect(function()
			if atualizandoTextoTecla then return end
			local texto = string.upper(keyButton.Text or "")
			local primeiro = texto:sub(1, 1)
			local tecla = obterTecla(primeiro)
			atualizandoTextoTecla = true
			keyButton.Text = tecla and primeiro or ""
			atualizandoTextoTecla = false
			if tecla then definirTecla(tecla) end
		end)
		keyButton.FocusLost:Connect(function()
			atualizarTextoTecla()
		end)
	elseif keyButton and keyButton:IsA("TextButton") then
		local inicial = obterTecla(keyButton.Text)
		if inicial then definirTecla(inicial) end
		keyButton.Activated:Connect(function()
			capturando = true
			keyButton.Text = "..."
		end)
	else
		warn("[HPX BONES] Campo keybuton/keybutton não encontrado.")
	end
	
	boneButton.Activated:Connect(function()
		if capturando then return end
		alternar()
	end)
	
	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if capturando and input.UserInputType == Enum.UserInputType.Keyboard then
			capturando = false
			local codigo = obterTecla(nomeVisivel(input.KeyCode))
			if codigo then definirTecla(codigo) else atualizarTextoTecla() end
			return
		end
		if gameProcessed or UserInputService:GetFocusedTextBox() then return end
		if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == TECLA_ATIVAR then
			alternar()
		end
	end)
	
	boneButton.Destroying:Connect(function()
		if ativo then
			ativo = false
			geracao += 1
		end
		if TECLA_ATIVAR and _G.HPX_Atalhos[nomeVisivel(TECLA_ATIVAR)] == OWNER then
			_G.HPX_Atalhos[nomeVisivel(TECLA_ATIVAR)] = nil
		end
	end)
	
	atualizarTextoTecla()
	atualizarBotao()
	print("[HPX BONES] Painel conectado. Use BoneButton e defina a tecla no campo.")
	
end
local function QEQKZND_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.voxUp.RoVibes.LoboButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_LoboButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	
	-- Werewolf Potions | Auto Scanner
	-- Baseado no metodo de teleport do Auto Grimorios 1.5
	-- Controle pelo botao Lobo e atalho de teclado
	
	local Players = game:GetService("Players")
	local UserInputService = game:GetService("UserInputService")
	
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui")
	
	_G.HPX_Atalhos = _G.HPX_Atalhos or {}
	
	local OWNER = "LoboScanner"
	local loboButton = script.Parent
	local keyControl = loboButton:FindFirstChild("keybutton")
		or loboButton:FindFirstChild("atalhoButton")
		or loboButton:FindFirstChild("key")
		or loboButton:FindFirstChild("tecla")
	
	local keyTarget = keyControl
	
	if keyControl and not (keyControl:IsA("TextBox") or keyControl:IsA("TextButton") or keyControl:IsA("TextLabel")) then
		keyTarget = keyControl:FindFirstChildWhichIsA("TextBox", true)
			or keyControl:FindFirstChildWhichIsA("TextButton", true)
			or keyControl:FindFirstChildWhichIsA("TextLabel", true)
	end
	
	local FOLDER_NAME = "WerewolfPotionsLocal"
	local POTION_NAME = "PotionTemplate"
	
	local SCAN_RADIUS = 4000      -- deteccao distante: raio maximo de busca (studs)
	local SCAN_SECONDS = 0.45
	local COLLECT_TIMEOUT = 3
	local RETRY_DELAY = 3
	local MAP_STEP = 200          -- tamanho do grid de exploracao (studs)
	local MAP_RAY_UP = 120
	local MAP_RAY_DOWN = 400
	
	local enabled = false
	local generation = 0
	local newPotion = nil        -- poção recem-carregada (prioridade maxima)
	local folderInstance = nil
	local visitsSinceGrid = 0
	local GRID_VISITS_BEFORE_SPAWN = 3
	
	local random = Random.new()
	local failed = {}
	local potionObjects = {}
	local potionIndices = {}
	local connections = {}
	local folderAddedConnection
	local folderRemovingConnection
	local activeHold
	
	local function connect(signal, callback)
		local connection = signal:Connect(callback)
		connections[#connections + 1] = connection
		return connection
	end
	
	local function releasePrompt()
		local hold = activeHold
		activeHold = nil
		if hold then
			pcall(function() hold.Prompt:InputHoldEnd() end)
		end
	end
	
	local refreshButton
	local choosingKey = false
	local hotkey = nil
	local originalButtonColor = loboButton:IsA("GuiButton") and loboButton.BackgroundColor3 or nil
	local noticeNumber = 0
	
	-- Remove um painel criado por versões anteriores deste script.
	local oldPanel = playerGui:FindFirstChild("WerewolfPotionsPanel")
	if oldPanel then
		oldPanel:Destroy()
	end
	
	local INITIAL_SPAWNS = {
		Vector3.new(273.03, 7.86, -301.52),
		Vector3.new(284.29, 15.26, 554.57),
		Vector3.new(-95.08, 13.07, 378.94),
		Vector3.new(-410.23, 26.92, 403.36),
		Vector3.new(-138.88, 23.92, 782.65),
		Vector3.new(235.63, 14.44, 513.43),
		Vector3.new(189.64, 11.57, 711.55),
		Vector3.new(651.57, 6.92, 317.25),
		Vector3.new(-150.47, 2.76, -226.75),
		Vector3.new(-451.54, 26.99, 407.16),
		Vector3.new(-515.62, 26.70, 387.49),
		Vector3.new(-24.93, 2.18, 822.87),
		Vector3.new(-58.32, 7.44, -230.17),
		Vector3.new(-708.06, 7.54, -251.54),
		Vector3.new(-718.82, 1.96, 97.09),
		Vector3.new(-210.22, 22.49, 775.70),
		Vector3.new(-708.06, 1.99, -50.73),
		Vector3.new(-733.17, 26.89, 403.17),
		Vector3.new(284.56, 6.23, -217.77),
		Vector3.new(-124.43, 23.04, 433.90),
		Vector3.new(-584.50, 26.59, 355.73),
		Vector3.new(50.46, 8.66, 565.17),
		Vector3.new(-186.11, 9.71, 943.23),
		Vector3.new(306.80, 8.23, -166.66),
		Vector3.new(620.68, 0.23, 322.80),
		Vector3.new(10.58, 8.75, -284.29),
		Vector3.new(298.21, 8.37, -276.95),
		Vector3.new(224.84, 2.86, 995.01),
		Vector3.new(-474.98, 29.55, 539.39),
		Vector3.new(-586.86, 0.53, -253.20),
		Vector3.new(-706.46, 1.97, -204.69),
		Vector3.new(-715.00, 1.75, -167.50),
		Vector3.new(-390.42, 12.37, 741.74),
		Vector3.new(-217.63, 23.65, 557.80),
		Vector3.new(-58.99, 21.25, 974.76),
		Vector3.new(268.78, 32.69, 61.08),
		Vector3.new(23.14, 11.55, 527.78),
		Vector3.new(-57.15, 13.21, 137.62),
		Vector3.new(-737.14, 27.01, 395.98),
		Vector3.new(-680.77, 26.47, 428.35),
		Vector3.new(190.01, 7.55, 562.56),
		Vector3.new(-205.00, 2.77, -272.96),
		Vector3.new(-207.76, 2.91, 872.18),
		Vector3.new(67.46, 3.44, 392.74),
		Vector3.new(427.27, 0.18, -139.27),
		Vector3.new(-619.27, 3.14, 112.62),
		Vector3.new(10.14, 10.72, -163.39),
		Vector3.new(-144.26, 13.66, 314.05),
		Vector3.new(-66.19, 13.02, 632.31),
		Vector3.new(-275.73, 27.98, 489.08),
		Vector3.new(329.83, 27.75, 428.21),
		Vector3.new(341.52, 3.99, 763.54),
		Vector3.new(-64.32, 17.20, 453.70),
		Vector3.new(-5.99, 14.51, 562.77),
		Vector3.new(-152.93, 2.94, 715.81),
		Vector3.new(-435.75, 25.90, 359.44),
		Vector3.new(618.14, 0.18, 500.75),
		Vector3.new(-16.46, 13.77, 295.72),
		Vector3.new(528.58, 16.76, -69.81),
		Vector3.new(-263.16, 10.30, 959.12),
		Vector3.new(-20.18, 8.09, -281.31),
		Vector3.new(-340.72, 9.01, -439.60),
		Vector3.new(336.98, 4.69, -211.54),
		Vector3.new(-656.69, 9.68, -294.90),
		Vector3.new(-598.65, 24.01, 287.19),
		Vector3.new(-173.84, 0.18, 794.95),
		Vector3.new(39.97, 19.19, -123.40),
		Vector3.new(344.27, 24.86, 474.50),
		Vector3.new(37.60, 27.40, -23.79),
		Vector3.new(349.84, 18.49, 538.39),
		Vector3.new(-569.54, 6.08, -366.49),
		Vector3.new(-341.08, 3.24, 920.55),
		Vector3.new(-36.46, 27.08, 21.02),
		Vector3.new(-156.13, 24.70, 567.64),
		Vector3.new(-58.37, 6.19, 673.19),
		Vector3.new(310.81, 29.41, -29.11),
		Vector3.new(-702.68, 17.93, 525.20),
	}
	
	local spawnOrder = {}
	local spawnIndex = 1
	
	local function getCharacter()
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local root = char and char:FindFirstChild("HumanoidRootPart")
	
		if char and hum and root
			and hum.Health > 0
			and not root.Anchored
			and not hum.Sit
			and not hum.SeatPart then
			return char, hum, root
		end
	end
	
	local function getFolder()
		if folderInstance and folderInstance.Parent == workspace and folderInstance.Name == FOLDER_NAME then
			return folderInstance
		end
		return workspace:FindFirstChild(FOLDER_NAME)
	end
	
	local function belongsToFolder(obj)
		local folder = getFolder()
	
		if not folder or not obj then
			return false
		end
	
		if obj == folder then
			return true
		end
	
		return obj:IsDescendantOf(folder)
	end
	
	local function getPotionPart(obj)
		if obj:IsA("BasePart") then
			return obj
		end
	
		local part = obj:FindFirstChild("Potion", true)
	
		if part and part:IsA("BasePart") then
			return part
		end
	
		if obj:IsA("Model") and obj.PrimaryPart then
			return obj.PrimaryPart
		end
	
		return obj:FindFirstChildWhichIsA("BasePart", true)
	end
	
	local function getPotionPosition(obj)
		local part = getPotionPart(obj)
	
		if part and part.Parent then
			return part.Position
		end
	
		if obj:IsA("Model") then
			return obj:GetPivot().Position
		end
	
		return nil
	end
	
	local function watchFolder()
		local folder = getFolder()
		if folder == folderInstance then
			return
		end
	
		if folderAddedConnection then folderAddedConnection:Disconnect(); folderAddedConnection = nil end
		if folderRemovingConnection then folderRemovingConnection:Disconnect(); folderRemovingConnection = nil end
		folderInstance = folder
		newPotion = nil
		table.clear(potionObjects)
		table.clear(potionIndices)
		if not folder then
			return
		end
	
		-- Guarda modelos e pecas para tambem reconhecer objetos renomeados depois.
		local function onAdded(obj)
			if potionIndices[obj] or not (obj:IsA("Model") or obj:IsA("BasePart")) then
				return
			end
			potionObjects[#potionObjects + 1] = obj
			potionIndices[obj] = #potionObjects
			if obj.Name == POTION_NAME then
				newPotion = obj
			end
		end
		local function onRemoving(obj)
			local index = potionIndices[obj]
			if not index then
				return
			end
			local last = potionObjects[#potionObjects]
			potionObjects[index] = last
			potionIndices[last] = index
			potionObjects[#potionObjects] = nil
			potionIndices[obj] = nil
			failed[obj] = nil
			if newPotion == obj then
				newPotion = nil
			end
		end
	
		folderAddedConnection = folder.DescendantAdded:Connect(onAdded)
		folderRemovingConnection = folder.DescendantRemoving:Connect(onRemoving)
		for _, obj in ipairs(folder:GetDescendants()) do
			onAdded(obj)
		end
	end
	
	-- Mesmo metodo de deslocamento do script de grimorios.
	local function move(char, root, position)
		if player.Character ~= char or not root.Parent then
			return false
		end
	
		char:PivotTo(
			CFrame.new(position - root.Position) * char:GetPivot()
		)
	
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	
		return true
	end
	
	local function getCharacterHeight(hum, root, char)
		local y = hum.HipHeight + root.Size.Y * 0.5 + 0.35
	
		if hum.RigType == Enum.HumanoidRigType.R6 then
			local leg = char:FindFirstChild("Left Leg")
	
			if leg then
				y += leg.Size.Y
			end
		end
	
		return math.max(3, y)
	end
	
	local function teleportToPotion(obj)
		local char, hum, root = getCharacter()
	
		if not char or not obj or not obj.Parent then
			return false
		end
	
		local position = getPotionPosition(obj)
	
		if not position then
			return false
		end
	
		-- Tenta chegar ao centro da poção usando a altura do personagem.
		local destination = position + Vector3.new(
			0,
			getCharacterHeight(hum, root, char),
			0
		)
	
		return move(char, root, destination)
	end
	
	local function shuffleSpawns()
		spawnOrder = {}
	
		for i = 1, #INITIAL_SPAWNS do
			spawnOrder[i] = i
		end
	
		for i = #spawnOrder, 2, -1 do
			local j = random:NextInteger(1, i)
			spawnOrder[i], spawnOrder[j] =
				spawnOrder[j], spawnOrder[i]
		end
	
		spawnIndex = 1
	end
	
	local function teleportToSpawn()
		local char, hum, root = getCharacter()
	
		if not char then
			task.wait(0.5)
			return
		end
	
		if #spawnOrder == 0 or spawnIndex > #spawnOrder then
			shuffleSpawns()
		end
	
		local index = spawnOrder[spawnIndex]
		spawnIndex += 1
	
		local position = INITIAL_SPAWNS[index]
	
		-- Tenta encontrar o terreno próximo à coordenada.
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
	
		local exclusions = {char}
		local folder = getFolder()
	
		if folder then
			table.insert(exclusions, folder)
		end
	
		params.FilterDescendantsInstances = exclusions
		params.IgnoreWater = false
	
		local hit = workspace:Raycast(
			position + Vector3.new(0, 25, 0),
			Vector3.new(0, -65, 0),
			params
		)
	
		local destination
	
		if hit
			and hit.Normal.Y > 0.55
			and hit.Material ~= Enum.Material.Water
			and math.abs(hit.Position.Y - position.Y) < 15 then
	
			destination = hit.Position
				+ Vector3.new(0, getCharacterHeight(hum, root, char), 0)
		else
			-- Igual ao script original: usa o Y salvo se não encontrar chão.
			destination = position + Vector3.new(0, 2.5, 0)
		end
	
		move(char, root, destination)
	end
	
	-- ------------------------------------------------------------------
	-- Exploracao do mapa em partes: cria um grid de pontos sobre a area
	-- do mapa para forcar o carregamento (streaming) das regioes.
	-- ------------------------------------------------------------------
	local gridPoints = {}
	local gridIndex = 1
	
	local function getMapBounds()
		local map = workspace:FindFirstChild("Map")
	
		if map and map:IsA("Model") then
			local cf, size = map:GetBoundingBox()
	
			if size.X > 0 and size.Z > 0 then
				return cf.Position - size / 2, cf.Position + size / 2
			end
		end
	
		-- Fallback: usa a area conhecida dos spawns.
		local minX, maxX, minZ, maxZ = math.huge, -math.huge, math.huge, -math.huge
	
		for _, p in ipairs(INITIAL_SPAWNS) do
			minX = math.min(minX, p.X)
			maxX = math.max(maxX, p.X)
			minZ = math.min(minZ, p.Z)
			maxZ = math.max(maxZ, p.Z)
		end
	
		return Vector3.new(minX, 0, minZ), Vector3.new(maxX, 0, maxZ)
	end
	
	local function buildGrid()
		gridPoints = {}
		gridIndex = 1
	
		local min, max = getMapBounds()
		local step = MAP_STEP
		local z = min.Z + step / 2
	
		while z <= max.Z do
			local x = min.X + step / 2
	
			while x <= max.X do
				gridPoints[#gridPoints + 1] = Vector3.new(x, 0, z)
				x += step
			end
	
			z += step
		end
	
		-- Shuffle para nao ficar sempre na mesma ordem.
		for i = #gridPoints, 2, -1 do
			local j = random:NextInteger(1, i)
			gridPoints[i], gridPoints[j] = gridPoints[j], gridPoints[i]
		end
	
	end
	
	local function teleportToGridPoint()
		local char, hum, root = getCharacter()
	
		if not char then
			return false
		end
	
		if #gridPoints == 0 then
			buildGrid()
		end
	
		if gridIndex > #gridPoints then
			gridIndex = 1
		end
	
		local point = gridPoints[gridIndex]
		if not point then
			return false
		end
		gridIndex += 1
	
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
	
		local exclusions = {char}
		local folder = getFolder()
	
		if folder then
			table.insert(exclusions, folder)
		end
	
		params.FilterDescendantsInstances = exclusions
		params.IgnoreWater = false
	
		local hit = workspace:Raycast(
			point + Vector3.new(0, MAP_RAY_UP, 0),
			Vector3.new(0, -MAP_RAY_DOWN, 0),
			params
		)
	
		local destination
	
		if hit and hit.Normal.Y > 0.4 and hit.Material ~= Enum.Material.Water then
			destination = hit.Position + Vector3.new(0, getCharacterHeight(hum, root, char), 0)
		else
			destination = point + Vector3.new(0, 40, 0)
		end
	
		move(char, root, destination)
	
		return true
	end
	
	local function scanNearby()
		local _, _, root = getCharacter()
	
		if not root then
			return nil
		end
	
		local nearest
		local fallback
		local nearestDistance = SCAN_RADIUS * SCAN_RADIUS
		local rootPosition = root.Position
		watchFolder()
		for _, obj in ipairs(potionObjects) do
			if obj.Name == POTION_NAME and not failed[obj] then
				local position = getPotionPosition(obj)
				if position then
					local offset = position - rootPosition
					local distance = offset:Dot(offset)
	
					-- Fallback: qualquer pocao viva, mesmo fora do raio.
					if not fallback then
						fallback = obj
					end
	
					if distance <= nearestDistance then
						nearest = obj
						nearestDistance = distance
					end
				end
			end
		end
	
		return nearest or fallback
	end
	
	local function collectPotion(obj, token)
		if not enabled or token ~= generation then
			return false
		end
		if not belongsToFolder(obj) then
			return true
		end
	
		if not teleportToPotion(obj) then
			return false
		end
	
		-- Segura o ProximityPrompt para efetivamente coletar.
		local part = getPotionPart(obj)
		local prompt = obj:FindFirstChildWhichIsA("ProximityPrompt", true)
	
		if not prompt and part then
			prompt = part:FindFirstChildWhichIsA("ProximityPrompt", true)
		end
	
		if prompt then
			local hold = math.max(0.1, (prompt.HoldDuration or 0) + 0.15)
			local holdState = { Prompt = prompt }
			activeHold = holdState
			pcall(function() prompt:InputHoldBegin() end)
			task.wait(hold)
			if activeHold == holdState then
				releasePrompt()
			end
		end
	
		local started = os.clock()
	
		-- Espera a coleta acontecer antes de buscar outra poção.
		while enabled and token == generation and belongsToFolder(obj) do
			if os.clock() - started >= COLLECT_TIMEOUT then
				break
			end
	
			task.wait(0.1)
		end
	
		if not enabled or token ~= generation then
			return false
		end
		if not belongsToFolder(obj) then
			failed[obj] = nil
			return true
		end
	
		-- Não marca como coletada: o item ainda está na pasta.
		failed[obj] = os.clock() + RETRY_DELAY
	
		return false
	end
	
	local function run(token)
		while enabled and token == generation do
			-- Remove bloqueios de tentativas que já expiraram.
			local now = os.clock()
			for obj, retryAt in pairs(failed) do
				if not obj.Parent or now >= retryAt then
					failed[obj] = nil
				end
			end
	
			-- Prioridade máxima: poção recem-carregada na pasta.
			local potion = newPotion
	
			if potion and (potion.Name ~= POTION_NAME or not belongsToFolder(potion)) then
				newPotion = nil
				potion = nil
			end
	
			if not potion then
				potion = scanNearby()
			end
	
			if potion then
				newPotion = nil
				collectPotion(potion, token)
				if not enabled or token ~= generation then
					break
				end
				refreshButton()
				task.wait(0.2)
			else
				-- Alterna entre pontos conhecidos e grid do mapa para varrer tudo.
				if visitsSinceGrid >= GRID_VISITS_BEFORE_SPAWN then
					visitsSinceGrid = 0
					teleportToGridPoint()
				else
					visitsSinceGrid += 1
					teleportToSpawn()
				end
	
				task.wait(SCAN_SECONDS)
	
				-- Escaneia de novo logo após chegar ao ponto (raio amplo).
				if enabled and token == generation then
					local found = scanNearby()
	
					if found then
						collectPotion(found, token)
					end
				end
	
				if not enabled or token ~= generation then
					break
				end
				refreshButton()
			end
	
			task.wait(0.1)
		end
	end
	
	-- ------------------------------------------------------------------
	-- Watcher da pasta: detecta PotionTemplate assim que o streaming
	-- carrega uma nova regiao do mapa.
	-- ------------------------------------------------------------------
	connect(workspace.ChildAdded, function(child)
		if child.Name == FOLDER_NAME then
			watchFolder()
		end
	end)
	connect(workspace.ChildRemoved, function(child)
		if child == folderInstance then
			watchFolder()
		end
	end)
	
	watchFolder()
	
	-- ------------------------------------------------------------------
	-- Botao Lobo e atalho de teclado
	-- ------------------------------------------------------------------
	local corAtiva = Color3.fromRGB(0, 170, 0)
	
	local digitKeys = {
		Zero = "0", One = "1", Two = "2", Three = "3", Four = "4",
		Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9",
	}
	
	local function displayKeyName(keyCode)
		return digitKeys[keyCode.Name] or keyCode.Name
	end
	
	local function getValidKey(keyCode)
		if not keyCode or keyCode == Enum.KeyCode.Unknown then
			return false
		end
	
		local name = keyCode.Name
		return (#name == 1 and name:match("^[A-Z0-9]$") ~= nil) or digitKeys[name] ~= nil
	end
	
	local function updateHotkeyText()
		if not keyTarget or not keyTarget:IsA("TextLabel")
			and not keyTarget:IsA("TextButton")
			and not keyTarget:IsA("TextBox") then
			return
		end
	
		keyTarget.Text = hotkey and displayKeyName(hotkey) or "-"
	end
	
	local function updateButton()
		if loboButton:IsA("GuiButton") and originalButtonColor then
			loboButton.BackgroundColor3 = enabled and corAtiva or originalButtonColor
		end
	end
	
	refreshButton = updateButton
	
	local function showKeyUsed()
		if not keyTarget then
			return
		end
	
		noticeNumber += 1
		local thisNotice = noticeNumber
		keyTarget.Text = "USADA"
	
		task.delay(1.2, function()
			if thisNotice == noticeNumber and keyTarget.Parent then
				updateHotkeyText()
			end
		end)
	end
	
	local function setHotkey(keyCode)
		if not getValidKey(keyCode) then
			return false
		end
	
		local keyName = keyCode.Name
		local owner = _G.HPX_Atalhos[keyName]
	
		if owner and owner ~= OWNER then
			choosingKey = false
			showKeyUsed()
			return false
		end
	
		if hotkey and _G.HPX_Atalhos[hotkey.Name] == OWNER then
			_G.HPX_Atalhos[hotkey.Name] = nil
		end
	
		hotkey = keyCode
		_G.HPX_Atalhos[keyName] = OWNER
		choosingKey = false
		noticeNumber += 1
		updateHotkeyText()
	
		if keyTarget and keyTarget:IsA("TextBox") and keyTarget:IsFocused() then
			keyTarget:ReleaseFocus()
		end
	
		return true
	end
	
	local function startChoosingKey()
		if not keyTarget then
			return
		end
	
		choosingKey = true
		keyTarget.Text = "..."
	end
	
	local function setEnabled(value)
		if enabled == value then
			return
		end
	
		enabled = value
		generation += 1
		releasePrompt()
	
		if enabled then
			table.clear(failed)
			newPotion = nil
			shuffleSpawns()
			buildGrid()
			task.spawn(run, generation)
		end
	
		updateButton()
	end
	
	if loboButton:IsA("GuiButton") then
		connect(loboButton.Activated, function()
			if not choosingKey then
				setEnabled(not enabled)
			end
		end)
	end
	
	if keyControl then
		keyControl.Active = true
		connect(keyControl.InputBegan, function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch then
				startChoosingKey()
			end
		end)
	end
	
	if keyTarget and keyTarget ~= keyControl then
		keyTarget.Active = true
		connect(keyTarget.InputBegan, function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch then
				startChoosingKey()
			end
		end)
	end
	
	connect(UserInputService.InputBegan, function(input, gameProcessed)
		if input.UserInputType ~= Enum.UserInputType.Keyboard then
			return
		end
	
		if choosingKey then
			if input.KeyCode == Enum.KeyCode.Escape then
				choosingKey = false
				updateHotkeyText()
				return
			end
	
			setHotkey(input.KeyCode)
			return
		end
	
		if gameProcessed or UserInputService:GetFocusedTextBox() then
			return
		end
	
		if hotkey and input.KeyCode == hotkey
			and _G.HPX_Atalhos[hotkey.Name] == OWNER then
			setEnabled(not enabled)
		end
	end)
	
	script.Destroying:Connect(function()
		enabled = false
		generation += 1
		releasePrompt()
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
		table.clear(connections)
		if folderAddedConnection then folderAddedConnection:Disconnect(); folderAddedConnection = nil end
		if folderRemovingConnection then folderRemovingConnection:Disconnect(); folderRemovingConnection = nil end
		newPotion = nil
		folderInstance = nil
		table.clear(potionObjects)
		table.clear(potionIndices)
		table.clear(failed)
		if loboButton.Parent then
			updateButton()
		end
		if hotkey and _G.HPX_Atalhos[hotkey.Name] == OWNER then
			_G.HPX_Atalhos[hotkey.Name] = nil
		end
	end)
	
	connect(player.CharacterAdded, function()
		table.clear(failed)
	end)
	
	updateButton()
	updateHotkeyText()
	
	
end
local function KDMOM_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.voxUp.RoVibes.LuckButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_LuckButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local Players=game:GetService("Players")
	local UserInput=game:GetService("UserInputService")
	local Http=game:GetService("HttpService")
	local player=assert(Players.LocalPlayer,"Execute no cliente")
	local scope=type(getgenv)=="function" and getgenv() or _G
	local playerGui=player:WaitForChild("PlayerGui")
	local previous=playerGui:FindFirstChild("FrostznLucky")
	if previous then
	    local control=previous:FindFirstChild("Control")
	    if control and control:IsA("BindableFunction") then pcall(control.Invoke,control,"shutdown") end
	    if previous.Parent then previous:Destroy() end
	end
	if scope.FrostznLucky and scope.FrostznLucky.Alive then pcall(scope.FrostznLucky.Shutdown) end
	local Config={Interval=.35,Settle=.65,RetryDelay=6,ScanInterval=5}
	local app={Alive=true,Enabled=false,Version="1.3",Token=0,Config=Config,Connections={}}
	scope.FrostznLucky=app
	local prompts,cooldown={},setmetatable({},{__mode="k"})
	local worker,scanTask,gui,button,keyControl,keyTarget,originalButtonColor
	local choosingKey,hotkey,noticeNumber=false,nil,0
	if type(_G.HPX_Atalhos)~="table" then _G.HPX_Atalhos={} end
	local shortcutMap=_G.HPX_Atalhos
	_G.HPX_Atalhos=shortcutMap
	local OWNER="LuckyBlock"
	local activeColor=Color3.fromRGB(0,170,0)
	local digitKeys={Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
	local function connect(signal,fn)
	    local c=signal:Connect(function(...)if app.Alive then fn(...)end end)
	    app.Connections[#app.Connections+1]=c;return c
	end
	local function updateButton()
	    if button and button.Parent and originalButtonColor then
	        button.BackgroundColor3=app.Enabled and activeColor or originalButtonColor
	    end
	end
	local function normalize(name)return name:lower():gsub("[^%w]","")end
	local function live(p)return p.Parent~=nil and p:IsDescendantOf(workspace)end
	local function classify(prompt)
	    if not prompt:IsA("ProximityPrompt") or not live(prompt) then return nil end
	    local found,ancestor=nil,prompt.Parent
	    while ancestor and ancestor~=workspace do
	        if ancestor:IsA("Model") and ancestor:FindFirstChildOfClass("Humanoid") then return nil end
	        local n=normalize(ancestor.Name)
	        if n:find("npc",1,true) then return nil end
	        -- Não confundir a pasta LuckyBlocksActive com um bloco individual.
	        if not found and (ancestor:IsA("Model") or ancestor:IsA("BasePart")) and (n:find("luckyblock",1,true) or n:find("luckblock",1,true)) then found=ancestor end
	        ancestor=ancestor.Parent
	    end
	    local text=normalize(prompt.Name.." "..prompt.ObjectText)
	    if not found and (text:find("luckyblock",1,true) or text:find("luckblock",1,true)) then
	        found=prompt:FindFirstAncestorOfClass("Model") or prompt.Parent
	    end
	    -- Ignora alvos de compra.
	    local action=normalize(prompt.ActionText)
	    if action:find("buy",1,true) or action:find("compr",1,true) or action:find("purchase",1,true) then return nil end
	    return found
	end
	local function position(prompt)
	    local parent=prompt.Parent
	    if not parent then return nil end
	    if parent:IsA("Attachment") then return parent.WorldPosition end
	    if parent:IsA("BasePart") then return parent.Position end
	    if parent:IsA("Model") then return parent:GetPivot().Position end
	    return nil
	end
	local function register(obj)
	    if obj:IsA("ProximityPrompt") then prompts[obj]=true end
	end
	local scanning=false
	function app.Scan()
	    if scanning or not app.Alive then return end
	    scanning=true
	    pcall(function()
	        local stack={workspace};local deadline=os.clock()+.002
	        while #stack>0 and app.Alive do
	            local node=table.remove(stack)
	            local good,children=pcall(node.GetChildren,node)
	            if good then for _,child in ipairs(children) do
	                register(child);stack[#stack+1]=child
	                if os.clock()>=deadline then task.wait();deadline=os.clock()+.002 end
	            end end
	        end
	    end)
	    scanning=false
	end
	local function character()
	    local c=player.Character
	    if not c then return end
	    local h=c:FindFirstChildOfClass("Humanoid");local r=c:FindFirstChild("HumanoidRootPart")
	    if h and r and h.Health>0 then return c,h,r end
	end
	local function running(token,c,h)return app.Alive and app.Enabled and app.Token==token and player.Character==c and h.Health>0 end
	local function pause(seconds,token,c,h)
	    local untilTime=os.clock()+seconds
	    repeat if not running(token,c,h) then return false end;task.wait(.05) until os.clock()>=untilTime
	    return running(token,c,h)
	end
	local function closest(root)
	    local best,dist=nil,math.huge
	    local inspected=0
	    for prompt in pairs(prompts) do
	        if not live(prompt) then prompts[prompt]=nil
	        elseif prompt.Enabled then
	            local object=classify(prompt)
	            local pos=object and position(prompt)
	            if pos then
	                if (cooldown[prompt] or 0)<=os.clock() and prompt.MaxActivationDistance>0 then
	                    local d=(root.Position-pos).Magnitude
	                    local last=app.LastPrompt
	                    -- Prefere qualquer outro bloco antes de repetir o anterior.
	                    if last==prompt then d+=1000000 end
	                    if d<dist then best={Prompt=prompt,Object=object,Position=pos};dist=d end
	                end
	            end
	        end
	        inspected+=1
	        if inspected%128==0 then task.wait() end
	    end
	    return best
	end
	local function destination(c,h,r,data)
	    local p=data.Position
	    local difference=Vector3.new(r.Position.X-p.X,0,r.Position.Z-p.Z)
	    local direction=difference.Magnitude>.1 and difference.Unit or Vector3.new(1,0,0)
	    local radius=math.clamp(data.Prompt.MaxActivationDistance*.35,.2,2.5)
	    local offset=p+direction*radius
	    local params=RaycastParams.new();params.FilterType=Enum.RaycastFilterType.Exclude
	    params.FilterDescendantsInstances={c,data.Object};params.RespectCanCollide=true
	    local hit=workspace:Raycast(offset+Vector3.new(0,8,0),Vector3.new(0,-24,0),params)
	    if hit then
	        local height=h.HipHeight+r.Size.Y/2
	        local leg=c:FindFirstChild("Left Leg")
	        if h.RigType==Enum.HumanoidRigType.R6 and leg then height+=leg.Size.Y end
	        local grounded=Vector3.new(offset.X,hit.Position.Y+height+.1,offset.Z)
	        if (grounded-p).Magnitude<data.Prompt.MaxActivationDistance*.9 then return grounded end
	    end
	    return offset
	end
	local function collectPrompt(prompt,token,c,h)
	    if not running(token,c,h) or not live(prompt) or not prompt.Enabled then return false end
	    local holdTime=math.clamp(prompt.HoldDuration or 0,.05,6)
	    if type(fireproximityprompt)=="function" then
	        local ok=pcall(fireproximityprompt,prompt,holdTime)
	        if ok then return true end
	    end
	    local began=pcall(function()prompt:InputHoldBegin()end)
	    if not began then return false end
	    local deadline=os.clock()+holdTime+.15
	    while running(token,c,h) and live(prompt) and prompt.Enabled and os.clock()<deadline do task.wait(.05) end
	    pcall(function()prompt:InputHoldEnd()end)
	    return true
	end
	local function attempt(data,token,c,h,r)
	    local p=data.Prompt
	    app.LastPrompt=p
	    cooldown[p]=os.clock()+Config.RetryDelay
	    pcall(function()
	        if not running(token,c,h) or not live(p) or not p.Enabled then return end
	        h:Move(Vector3.zero);h:MoveTo(r.Position)
	        r.AssemblyLinearVelocity=Vector3.zero;r.AssemblyAngularVelocity=Vector3.zero
	        local to=destination(c,h,r,data)
	        local look=Vector3.new(data.Position.X,to.Y,data.Position.Z)
	        r.CFrame=(look-to).Magnitude>.01 and CFrame.lookAt(to,look) or CFrame.new(to)
	        if pause(Config.Settle,token,c,h) then
	            collectPrompt(p,token,c,h)
	        end
	    end)
	    cooldown[p]=os.clock()+Config.RetryDelay
	end
	function app.SetEnabled(enabled)
	    app.Enabled=enabled==true;app.Token+=1
	    if not app.Enabled then local _,h,r=character();if h then h:Move(Vector3.zero);h:MoveTo(r.Position) end end
	    updateButton()
	end
	function app.Shutdown()
	    if not app.Alive then return end
	    choosingKey=false
	    if hotkey and shortcutMap[hotkey.Name]==OWNER then shortcutMap[hotkey.Name]=nil end
	    hotkey=nil
	    app.SetEnabled(false);app.Alive=false
	    for _,c in ipairs(app.Connections) do c:Disconnect() end;table.clear(app.Connections)
	    if gui then gui:Destroy() end
	    if scope.FrostznLucky==app then scope.FrostznLucky=nil end
	end
	local function create(class,properties,parent)
	    local o=Instance.new(class);for k,v in pairs(properties)do o[k]=v end;o.Parent=parent;return o
	end
	local function findLuckButton()
	    local scriptObject=script
	    if scriptObject and scriptObject.Parent and scriptObject.Parent:IsA("GuiButton") then
	        return scriptObject.Parent
	    end
	    for _,obj in ipairs(playerGui:GetDescendants()) do
	        if obj.Name=="LuckButton" and obj:IsA("GuiButton") then return obj end
	    end
	end
	button=findLuckButton()
	if button then
	    originalButtonColor=button.BackgroundColor3
	    button:SetAttribute("FrostznLuckyStatus",nil)
	    keyControl=button:FindFirstChild("keybutton",true)
	        or button:FindFirstChild("keybuton",true)
	        or button:FindFirstChild("atalhoButton",true)
	        or button:FindFirstChild("key",true)
	        or button:FindFirstChild("tecla",true)
	    keyTarget=keyControl
	    if keyControl and not (keyControl:IsA("TextBox") or keyControl:IsA("TextButton") or keyControl:IsA("TextLabel")) then
	        keyTarget=keyControl:FindFirstChildWhichIsA("TextBox",true)
	            or keyControl:FindFirstChildWhichIsA("TextButton",true)
	            or keyControl:FindFirstChildWhichIsA("TextLabel",true)
	    end
	end

	local function displayKeyName(keyCode)
	    return digitKeys[keyCode.Name] or keyCode.Name
	end
	local function validKey(keyCode)
	    if not keyCode or keyCode==Enum.KeyCode.Unknown then return false end
	    local name=keyCode.Name
	    return (#name==1 and name:match("^[A-Z0-9]$")~=nil) or digitKeys[name]~=nil
	end
	local function parseKey(text)
	    local name=string.upper((text or ""):match("^%s*(.-)%s*$"))
	    if #name==1 then
	        if name:match("^%d$") then
	            local digitNames={"Zero","One","Two","Three","Four","Five","Six","Seven","Eight","Nine"}
	            return Enum.KeyCode[digitNames[tonumber(name)+1]]
	        end
	        if name:match("^[A-Z]$") then return Enum.KeyCode[name] end
	    end
	    local digitNames={ ["0"]="Zero",["1"]="One",["2"]="Two",["3"]="Three",["4"]="Four",["5"]="Five",["6"]="Six",["7"]="Seven",["8"]="Eight",["9"]="Nine" }
	    local enumName=digitNames[name] or name
	    local ok,keyCode=pcall(function() return Enum.KeyCode[enumName] end)
	    if ok and validKey(keyCode) then return keyCode end
	    return nil
	end
	local function updateKeyText()
	    if keyTarget and keyTarget.Parent then keyTarget.Text=hotkey and displayKeyName(hotkey) or "-" end
	end
	local function showKeyUsed()
	    if not keyTarget or not keyTarget.Parent then return end
	    noticeNumber+=1
	    local notice=noticeNumber
	    keyTarget.Text="USADA"
	    task.delay(1.2,function()
	        if notice==noticeNumber and keyTarget and keyTarget.Parent then updateKeyText() end
	    end)
	end
	local function setHotkey(keyCode)
	    if not validKey(keyCode) then return false end
	    local keyName=keyCode.Name
	    local owner=shortcutMap[keyName]
	    if owner and owner~=OWNER then
	        choosingKey=false
	        showKeyUsed()
	        return false
	    end
	    if hotkey and shortcutMap[hotkey.Name]==OWNER then shortcutMap[hotkey.Name]=nil end
	    hotkey=keyCode
	    shortcutMap[keyName]=OWNER
	    choosingKey=false
	    noticeNumber+=1
	    updateKeyText()
	    if keyTarget and keyTarget:IsA("TextBox") and keyTarget:IsFocused() then keyTarget:ReleaseFocus() end
	    return true
	end
	local function startChoosingKey()
	    if not keyTarget or not keyTarget.Parent then return end
	    choosingKey=true
	    keyTarget.Text="..."
	end

	gui=create("ScreenGui",{Name="FrostznLucky",ResetOnSpawn=false,DisplayOrder=1400000,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},playerGui)
	local control=create("BindableFunction",{Name="Control"},gui)
	control.OnInvoke=function(command,value)
	    if command=="enabled" then app.SetEnabled(value);return app.Enabled
	    elseif command=="scan" then app.Scan();return true
	    elseif command=="shutdown" then app.Shutdown();return true end
	end
	if button then
	    connect(button.Activated,function()
	        if not choosingKey then app.SetEnabled(not app.Enabled) end
	    end)
	    if keyControl and keyControl:IsA("GuiObject") then keyControl.Active=true end
	    if keyTarget and keyTarget:IsA("GuiObject") then keyTarget.Active=true end
	    local hooked={}
	    for _,controlObject in ipairs({keyControl,keyTarget}) do
	        if controlObject and not hooked[controlObject] then
	            hooked[controlObject]=true
	            connect(controlObject.InputBegan,function(input)
	                if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
	                    startChoosingKey()
	                end
	            end)
	        end
	    end
	    if keyTarget and keyTarget.Text then
	        local initialKey=parseKey(keyTarget.Text)
	        if initialKey then setHotkey(initialKey) else updateKeyText() end
	    end
	    connect(button.Destroying,app.Shutdown)
	else
	    connect(UserInput.InputBegan,function(input,processed)
	        if not processed and input.KeyCode==Enum.KeyCode.F6 and not UserInput:GetFocusedTextBox() then
	            app.SetEnabled(not app.Enabled)
	        end
	    end)
	end
	connect(UserInput.InputBegan,function(input,gameProcessed)
	    if input.UserInputType~=Enum.UserInputType.Keyboard then return end
	    if choosingKey then
	        if input.KeyCode==Enum.KeyCode.Escape then
	            choosingKey=false
	            updateKeyText()
	            return
	        end
	        setHotkey(input.KeyCode)
	        return
	    end
	    if gameProcessed or UserInput:GetFocusedTextBox() then return end
	    if hotkey and input.KeyCode==hotkey and shortcutMap[hotkey.Name]==OWNER then
	        app.SetEnabled(not app.Enabled)
	    end
	end)
	local scriptObject=script
	if scriptObject then connect(scriptObject.Destroying,app.Shutdown) end
	connect(workspace.DescendantAdded,register)
	connect(workspace.DescendantRemoving,function(obj)prompts[obj]=nil end)
	connect(player.CharacterRemoving,function()app.Token+=1 end)
	function app.Show()return app.Alive end
	updateButton()
	scanTask=task.spawn(function()
	    while app.Alive do app.Scan();local untilTime=os.clock()+Config.ScanInterval;repeat task.wait(.25)until not app.Alive or os.clock()>=untilTime end
	end)
	worker=task.spawn(function()
	    while app.Alive do
	        pcall(function()
	          if app.Enabled then
	            local c,h,r=character()
	            if c then
	                local token=app.Token
	                local ok,data=pcall(closest,r)
	                if ok and data and running(token,c,h) then attempt(data,token,c,h,r) end
	            end
	          end
	        end)
	        task.wait(Config.Interval)
	    end
	end)
	-- Nao inicia movimento automaticamente: use LuckButton ou a tecla configurada.
	return app
end
local function AXILJIA_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.voxUp.RoVibes.chestButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_chestButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end
	--Druts dev

	local Players = game:GetService("Players")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Workspace = game:GetService("Workspace")
	local UserInputService = game:GetService("UserInputService")

	local button = script.Parent
	local player = Players.LocalPlayer
	local env = type(getgenv) == "function" and getgenv() or _G

	if type(env.RoVibesChestPanel) == "table" and type(env.RoVibesChestPanel.Shutdown) == "function" then
	    pcall(env.RoVibesChestPanel.Shutdown)
	    env.RoVibesChestPanel = nil
	end

	local CHEST_LOCATIONS = {
	    Vector3.new(-11.50, 0.00, 848.73),
	    Vector3.new(-237.96, 6.55, 937.10),
	    Vector3.new(-212.42, 14.82, 1021.22),
	    Vector3.new(-231.49, -2.00, 772.83),
	    Vector3.new(-590.41, 1.14, 749.32),
	    Vector3.new(-495.01, 24.66, 446.15),
	    Vector3.new(-169.53, 2.30, 166.86),
	    Vector3.new(537.21, 14.12, -71.58),
	    Vector3.new(377.96, 0.23, -202.71),
	    Vector3.new(171.70, 1.31, -215.80),
	    Vector3.new(170.64, 1.07, -216.86),
	    Vector3.new(7.37, 0.14, -197.45),
	    Vector3.new(163.01, 45.62, -90.51),
	    Vector3.new(222.12, 33.35, 89.61),
	    Vector3.new(66.28, 22.85, 61.57),
	    Vector3.new(-693.47, 11.24, -299.24),
	    Vector3.new(-772.38, 28.16, -102.38),
	    Vector3.new(-784.53, 18.44, 10.51),
	    Vector3.new(-819.28, 15.91, 101.90),
	}

	local CHEST_SEARCH_RADIUS = 64
	local READ_COUNT = 4
	local READ_DELAY = 0.08
	local ANGLE_SHORTLIST_WINDOW = 1.4
	local MAX_ACCEPTED_ANGLE = 15
	local RETARGET_DELAY = 2.0
	local PASS_WAIT = 0.25
	local RETRY_WAIT = 0.45
	local CHEST_HOLD_TIME = 1.25
	local CHEST_HOLD_INTERVAL = 0.05

	local state = {running = false, token = 0, connections = {}, uiConnections = {}, reveal = nil,
	    boundFolder = nil, remoteActive = nil, spawnId = 0, navigation = nil,
	    ownClaims = 0, nextCollectAt = 0, pendingClaims = {}, heldPosition = nil,
	    waterFallback = false}

	local keyButton = button:FindFirstChild("keybutton", true)
	    or button:FindFirstChild("keybuton", true)
	    or button:FindFirstChild("key", true)
	    or button:FindFirstChild("tecla", true)
	local originalColor = button.BackgroundColor3
	local activeColor = Color3.fromRGB(0, 170, 0)
	local activeState = env.RoVibesChestActive == true
	local chosenKey = nil
	local capturingKey = false
	local changingKeyText = false
	local warningSequence = 0

	local CHEST_FINGERPRINT = {
	    meshes = {
	        ["82835128628119"] = true,
	        ["84581111572739"] = true,
	        ["131131870446211"] = true,
	    },
	    textures = {
	        ["80982231903255"] = true,
	    },
	}

	local function assetNumber(value)
	    return tostring(value or ""):match("%d+")
	end

	local function inspectChestModel(model)
	    if not model or not model:IsA("Model") then return false end
	    local stack = {model}
	    local visited = 0
	    local seen = {}
	    local matches, matchingParts, meshes, textured = 0, 0, 0, 0
	    local rig, bone, promptPresent, promptHint, overflow = false, false, false, false, false
	    local nameHint = model.Name:lower():find("chest", 1, true)
	        or model.Name:lower():find("bau", 1, true)
	        or model.Name:lower():find("treasure", 1, true)

	    while #stack > 0 and visited < 192 do
	        local obj = table.remove(stack)
	        visited += 1

	        if obj:IsA("MeshPart") then
	            meshes += 1
	            local meshId = assetNumber(obj.MeshId)
	            local textureId = assetNumber(obj.TextureID)
	            if meshId and CHEST_FINGERPRINT.meshes[meshId] then
	                matchingParts += 1
	                if not seen[meshId] then
	                    seen[meshId] = true
	                    matches += 1
	                end
	            end
	            if textureId and CHEST_FINGERPRINT.textures[textureId] then
	                textured += 1
	            end
	        elseif obj:IsA("AnimationController") then
	            rig = true
	        elseif obj:IsA("Bone") then
	            bone = true
	        elseif obj:IsA("ProximityPrompt") then
	            promptPresent = true
	            local promptText = (obj.Name .. " " .. obj.ActionText .. " " .. obj.ObjectText):lower()
	            promptHint = promptText:find("chest", 1, true) ~= nil
	                or promptText:find("treasure", 1, true) ~= nil
	                or promptText:find("bau", 1, true) ~= nil
	        end

	        for _, child in ipairs(obj:GetChildren()) do
	            if #stack + visited < 193 then
	                table.insert(stack, child)
	            else
	                overflow = true
	            end
	        end
	    end

	    return not overflow and #stack == 0 and promptPresent and (
	        matches >= 2
	        or matchingParts >= 2
	        or (textured >= 2 and meshes >= 2 and rig and bone)
	        or (nameHint and (matchingParts >= 1 or textured >= 1))
	        or (promptHint and meshes >= 1)
	    )
	end

	local function getCharacter()
	    local character = player.Character
	    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	    local root = character and character:FindFirstChild("HumanoidRootPart")
	    if not character or not humanoid or not root or humanoid.Health <= 0 then
	        return nil
	    end
	    return character, humanoid, root
	end

	local function findCompass(character)
	    local backpack = player:FindFirstChildOfClass("Backpack")
	    local names = {"Bussola", "BÃºssola", "Compass"}

	    for _, name in ipairs(names) do
	        local tool = character:FindFirstChild(name) or (backpack and backpack:FindFirstChild(name))
	        if tool and tool:IsA("Tool") then return tool end
	    end

	    local function inspect(parent)
	        if not parent then return nil end
	        for _, obj in ipairs(parent:GetChildren()) do
	            if obj:IsA("Tool") and obj:FindFirstChild("Handle") and obj:FindFirstChild("Client") then
	                return obj
	            end
	        end
	        return nil
	    end

	    return inspect(character) or inspect(backpack)
	end

	local function getTargetRemote()
	    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	    local chestSpawn = remotes and remotes:FindFirstChild("ChestSpawn")
	    local remote = chestSpawn and chestSpawn:FindFirstChild("GetChestTarget")
	    if remote and remote:IsA("RemoteFunction") then
	        return remote
	    end
	    return nil
	end

	local function normalizeDistanceLabel(value)
	    local text = tostring(value or ""):lower()
	    if text:find("near", 1, true) or text:find("perto", 1, true) then return "near" end
	    if text:find("mid", 1, true) or text:find("medium", 1, true) or text:find("medio", 1, true) or text:find("mÃ©dio", 1, true) then return "mid" end
	    if text:find("far", 1, true) or text:find("longe", 1, true) then return "far" end
	    return nil
	end

	local function directionFromYaw(yaw)
	    local cf = CFrame.Angles(0, yaw, 0) * CFrame.Angles(-math.pi / 2, 0, 0)
	    local u = cf.UpVector
	    local flat = Vector3.new(u.X, 0, u.Z)
	    if flat.Magnitude < 0.001 then return nil end
	    return flat.Unit
	end

	local function angleBetween(a, b)
	    local aa = Vector3.new(a.X, 0, a.Z)
	    local bb = Vector3.new(b.X, 0, b.Z)
	    if aa.Magnitude < 0.001 or bb.Magnitude < 0.001 then return 180 end
	    local dot = math.clamp(aa.Unit:Dot(bb.Unit), -1, 1)
	    return math.deg(math.acos(dot))
	end

	local function extractExactPosition(result)
	    if type(result) ~= "table" then return nil end

	    for _, key in ipairs({"targetPosition", "chestPosition", "targetCFrame", "chestCFrame", "transform", "target"}) do
	        local value = result[key]
	        if typeof(value) == "Vector3" then return value end
	        if typeof(value) == "CFrame" then return value.Position end
	        if type(value) == "table" then
	            local x, y, z = tonumber(value.X or value.x), tonumber(value.Y or value.y), tonumber(value.Z or value.z)
	            if x and y and z then return Vector3.new(x, y, z) end
	        end
	    end

	    return nil
	end

	local function circularMeanYaw(yaws)
	    local sx, cz = 0, 0
	    for _, yaw in ipairs(yaws) do
	        sx += math.sin(yaw)
	        cz += math.cos(yaw)
	    end
	    if #yaws == 0 then return nil end
	    return math.atan2(sx, cz)
	end

	local function rootGroundClearance(character, humanoid, root)
	    local height = root.Size.Y * 0.5 + humanoid.HipHeight
	    if humanoid.RigType == Enum.HumanoidRigType.R6 then
	        local leg = character:FindFirstChild("Left Leg") or character:FindFirstChild("Right Leg")
	        if leg and leg:IsA("BasePart") then height += leg.Size.Y end
	    end
	    return math.max(root.Size.Y * 0.5, height) + 0.08
	end

	local function groundReferenceY(point)
	    local reference, nearest = point.Y, 12
	    for _, spawn in ipairs(CHEST_LOCATIONS) do
	        local distance = Vector3.new(spawn.X - point.X, 0, spawn.Z - point.Z).Magnitude
	        if distance < nearest and math.abs(spawn.Y - point.Y) <= 12 then
	            nearest, reference = distance, spawn.Y
	        end
	    end
	    return reference
	end

	local function groundPoint(point, character, humanoid, root, chestModel)
	    local referenceY = groundReferenceY(point)
	    local ignored = {character}
	    if chestModel then table.insert(ignored, chestModel) end
	    for _, other in ipairs(Players:GetPlayers()) do
	        if other.Character and other.Character ~= character then
	            table.insert(ignored, other.Character)
	        end
	    end
	    local params = RaycastParams.new()
	    params.FilterType = Enum.RaycastFilterType.Exclude
	    params.RespectCanCollide = true
	    params.IgnoreWater = true
	    params.CollisionGroup = root.CollisionGroup
	    local terrainParams = RaycastParams.new()
	    terrainParams.FilterType = Enum.RaycastFilterType.Include
	    terrainParams.FilterDescendantsInstances = {Workspace.Terrain}
	    terrainParams.IgnoreWater = true

	    local best, bestScore = nil, math.huge
	    local function consider(hit, offset)
	        if not hit or hit.Normal.Y < 0.6 then return end
	        if hit.Position.Y > referenceY + 2 or hit.Position.Y < referenceY - 16 then return end
	        local score = math.abs(hit.Position.Y - referenceY) * 2 + offset.Magnitude * 0.35
	        if hit.Instance == Workspace.Terrain then score -= 0.25 end
	        if score < bestScore then best, bestScore = hit.Position, score end
	    end

	    local offsets = {Vector3.zero, Vector3.new(2.5, 0, 0), Vector3.new(-2.5, 0, 0),
	        Vector3.new(0, 0, 2.5), Vector3.new(0, 0, -2.5),
	        Vector3.new(4.5, 0, 0), Vector3.new(-4.5, 0, 0),
	        Vector3.new(0, 0, 4.5), Vector3.new(0, 0, -4.5)}
	    for _, offset in ipairs(offsets) do
	        local origin = Vector3.new(point.X + offset.X, referenceY + 4, point.Z + offset.Z)
	        local cast = Vector3.new(0, -20, 0)
	        consider(Workspace:Raycast(origin, cast, terrainParams), offset)
	        local excluded = table.clone(ignored)
	        for _ = 1, 6 do
	            params.FilterDescendantsInstances = excluded
	            local hit = Workspace:Raycast(origin, cast, params)
	            if not hit then break end
	            consider(hit, offset)
	            if hit.Instance == Workspace.Terrain then break end
	            table.insert(excluded, hit.Instance)
	        end
	    end
	    if not best then return nil end
	    return best + Vector3.new(0, rootGroundClearance(character, humanoid, root), 0)
	end

	local function promptWorldPosition(prompt)
	    local parent = prompt and prompt.Parent
	    if parent and parent:IsA("Attachment") then return parent.WorldPosition end
	    if parent and parent:IsA("BasePart") then return parent.Position end
	    if parent and parent:IsA("Model") then return parent:GetPivot().Position end
	    return nil
	end

	local function findChestPromptAt(target)
	    local params = OverlapParams.new()
	    params.FilterType = Enum.RaycastFilterType.Exclude
	    params.FilterDescendantsInstances = {player.Character}

	    local parts = Workspace:GetPartBoundsInRadius(target, CHEST_SEARCH_RADIUS, params)
	    local checked = {}

	    local bestPrompt, bestModel, bestDistance = nil, nil, CHEST_SEARCH_RADIUS
	    for _, part in ipairs(parts) do
	        local model = part:FindFirstAncestorOfClass("Model")
	        local depth = 0
	        while model and model ~= Workspace and depth < 6 do
	            if not checked[model] then
	                checked[model] = true
	                if inspectChestModel(model) then
	                    local prompt = model:FindFirstChildWhichIsA("ProximityPrompt", true)
	                    if prompt and prompt.Enabled and prompt:IsDescendantOf(Workspace) then
	                        local position = promptWorldPosition(prompt)
	                        local distance = position and (position - target).Magnitude
	                        if distance and distance < bestDistance then
	                            bestPrompt, bestModel, bestDistance = prompt, model, distance
	                        end
	                    end
	                end
	            end
	            model = model:FindFirstAncestorOfClass("Model")
	            depth += 1
	        end
	    end

	    return bestPrompt, bestModel
	end

	local function isWaterPoint(point, character, chestModel)
	    local params = RaycastParams.new()
	    params.FilterType = Enum.RaycastFilterType.Exclude
	    params.FilterDescendantsInstances = chestModel and {character, chestModel} or {character}
	    params.IgnoreWater = false
	    local hit = Workspace:Raycast(point + Vector3.new(0, 8, 0), Vector3.new(0, -24, 0), params)
	    return hit and hit.Material == Enum.Material.Water
	end

	local function teleportToPoint(point, faceTarget, chestModel, allowWater)
	    local character, humanoid, root = getCharacter()
	    if not character then return false, "personagem indisponivel" end
	    local token = state.token
	    state.waterFallback = false
	    local forceWater = allowWater and isWaterPoint(point, character, chestModel)
	    local destination = forceWater and nil or groundPoint(point, character, humanoid, root, chestModel)
	    if not destination and not forceWater and Workspace.StreamingEnabled then
	        pcall(function() player:RequestStreamAroundAsync(point, 1.5) end)
	        if player.Character ~= character or not state.running or state.token ~= token then
	            return false, "deslocamento cancelado"
	        end
	        destination = groundPoint(point, character, humanoid, root, chestModel)
	    end
	    if not destination and allowWater then
	        local fallbackPoint = point
	        if chestModel and chestModel.Parent then
	            local ok, boxCFrame, boxSize = pcall(function()
	                return chestModel:GetBoundingBox()
	            end)
	            if ok and boxCFrame and boxSize then
	                fallbackPoint = Vector3.new(
	                    boxCFrame.Position.X,
	                    math.max(point.Y, boxCFrame.Position.Y + boxSize.Y * 0.5 + 0.35),
	                    boxCFrame.Position.Z
	                )
	            end
	        end
	        destination = fallbackPoint + Vector3.new(0, rootGroundClearance(character, humanoid, root) + 0.20, 0)
	        state.waterFallback = true
	    end
	    if not destination then
	        return false, "Piso ainda nao carregado nesta coordenada. Aguardando o terreno."
	    end
	    local facing = faceTarget or point
	    local look = Vector3.new(facing.X, destination.Y, facing.Z)
	    if (look - destination).Magnitude < 0.1 then
	        look = destination + Vector3.new(0, 0, -1)
	    end

	    local rootGoal = CFrame.lookAt(destination, look)
	    character:PivotTo(rootGoal * root.CFrame:Inverse() * character:GetPivot())
	    root.AssemblyLinearVelocity = Vector3.zero
	    root.AssemblyAngularVelocity = Vector3.zero
	    pcall(function() humanoid:ChangeState(Enum.HumanoidStateType.Running) end)
	    return true, destination
	end



	local function connectTo(bucket, signal, callback)
	    local connection = signal:Connect(callback)
	    bucket[#bucket + 1] = connection
	    return connection
	end

	local function setButton(active)
	    button.BackgroundColor3 = active and activeColor or originalColor
	    button:SetAttribute("HPXChestActive", active)
	end
	local function log(text)
	    button:SetAttribute("HPXChestStatus", tostring(text))
	    print("[BUSSOLA-V10] " .. tostring(text):gsub("\n", " | "))
	end

	local function stillRunning(token)
	    return state.running and state.token == token and button.Parent ~= nil
	end

	local function disconnectChestEvents()
	    for _, connection in ipairs(state.connections) do
	        pcall(function()
	            connection:Disconnect()
	        end)
	    end
	    table.clear(state.connections)
	    state.boundFolder = nil
	    state.activeFlag = nil
	    state.revealEvent = nil
	    state.claimedEvent = nil
	    state.foundEvent = nil
	end

	local function isOurWinner(winner)
	    if typeof(winner) == "Instance" then return winner == player end
	    if type(winner) == "number" then return winner == player.UserId end
	    if type(winner) ~= "string" then return false end
	    return winner == player.Name or winner == player.DisplayName
	        or winner == (player.DisplayName .. " (@" .. player.Name .. ")")
	end

	local function bindChestEvents()
	    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	    local folder = remotes and remotes:FindFirstChild("ChestSpawn")
	    if not folder then return end
	    local activeFlag = folder:FindFirstChild("ChestActiveFlag")
	    local reveal = folder:FindFirstChild("ChestReveal")
	    local claimed = folder:FindFirstChild("ChestClaimed")
	    local found = folder:FindFirstChild("ChestFoundAnnounce")
	    if state.boundFolder == folder and state.activeFlag == activeFlag
	        and state.revealEvent == reveal and state.claimedEvent == claimed
	        and state.foundEvent == found then return end
	    disconnectChestEvents()
	    state.boundFolder = folder
	    state.activeFlag, state.revealEvent, state.claimedEvent = activeFlag, reveal, claimed
	    state.foundEvent = found
	    if activeFlag and activeFlag:IsA("BoolValue") then
	        local wasActive = activeFlag.Value
	        if wasActive and not state.wasBoundActive then state.spawnId += 1 end
	        state.wasBoundActive = wasActive
	        table.insert(state.connections, activeFlag.Changed:Connect(function(active)
	            if active and not wasActive then state.spawnId += 1 end
	            if not active then
	                state.reveal = nil
	                state.navigation = nil
	            end
	            wasActive = active
	            state.wasBoundActive = active
	        end))
	    end
	    if reveal and reveal:IsA("RemoteEvent") then
	        table.insert(state.connections, reveal.OnClientEvent:Connect(function(id, transform, claimToken)
	            if typeof(transform) == "CFrame" then
	                if id ~= state.lastRevealId then
	                    state.spawnId += 1
	                    state.lastRevealId = id
	                end
	                state.reveal = {id = id, position = transform.Position, token = claimToken}
	            end
	        end))
	    end
	    if claimed and claimed:IsA("RemoteEvent") then
	        table.insert(state.connections, claimed.OnClientEvent:Connect(function()
	            state.reveal = nil
	        end))
	    end
	    if found and found:IsA("RemoteEvent") then
	        table.insert(state.connections, found.OnClientEvent:Connect(function(winner)
	            if isOurWinner(winner) then state.ownClaims += 1 end
	        end))
	    end
	end

	local function chestActive()
	    local flag = state.activeFlag
	    if flag and flag.Parent and flag:IsA("BoolValue") then return flag.Value end
	    return state.remoteActive
	end

	local function readCompass(remote)
	    local ok, result = pcall(function() return remote:InvokeServer() end)
	    if not ok or type(result) ~= "table" then return nil end
	    state.remoteActive = result.active == true
	    if not state.remoteActive then return nil end
	    local _, _, root = getCharacter()
	    local yaw = result.hasHeading == true and type(result.yaw) == "number" and result.yaw or nil
	    return {
	        position = root and root.Position,
	        direction = yaw and directionFromYaw(yaw) or nil,
	        exact = (state.reveal and state.reveal.position) or extractExactPosition(result),
	        label = normalizeDistanceLabel(result.distance),
	        yaw = yaw,
	    }
	end

	local function readCompassBatch(remote, token, character)
	    local _, humanoid, root = getCharacter()
	    if not root then return nil end
	    if humanoid.FloorMaterial == Enum.Material.Air and math.abs(root.AssemblyLinearVelocity.Y) > 2 then
	        return nil
	    end
	    local origin = root.Position
	    local yaws, counts = {}, {near = 0, mid = 0, far = 0}
	    for i = 1, READ_COUNT do
	        if not stillRunning(token) or player.Character ~= character then return nil end
	        local info = readCompass(remote)
	        if info then
	            if info.exact then return info end
	            if info.yaw then table.insert(yaws, info.yaw) end
	            if info.label then counts[info.label] += 1 end
	        elseif chestActive() == false then
	            return nil
	        end
	        if i < READ_COUNT then task.wait(READ_DELAY) end
	    end
	    if #yaws < 2 or (root.Position - origin).Magnitude > 4 then return nil end
	    local yaw = circularMeanYaw(yaws)
	    local direction = directionFromYaw(yaw)
	    if not direction then return nil end
	    for _, sample in ipairs(yaws) do
	        if angleBetween(direction, directionFromYaw(sample)) > 3 then return nil end
	    end
	    local label
	    if counts.near > 0 or counts.mid > 0 or counts.far > 0 then
	        if counts.near >= counts.mid and counts.near >= counts.far then
	            label = "near"
	        elseif counts.far >= counts.mid then
	            label = "far"
	        else
	            label = "mid"
	        end
	    end
	    return {position = origin, direction = direction, yaw = yaw, label = label}
	end

	local function horizontalDistance(a, b)
	    return Vector3.new(a.X - b.X, 0, a.Z - b.Z).Magnitude
	end

	local function collectChest(prompt, token)
	    if not stillRunning(token) or chestActive() == false then return false end
	    if os.clock() < state.nextCollectAt then return false end
	    local character, humanoid, root = getCharacter()
	    if not character or (humanoid.FloorMaterial == Enum.Material.Air and not state.waterFallback) then return false end
	    if not prompt.Parent or not prompt.Enabled then return false end
	    local position = promptWorldPosition(prompt)
	    if not position or (root.Position - position).Magnitude > prompt.MaxActivationDistance then
	        log("Aguardando o personagem ficar no alcance do bau para coletar.")
	        return false
	    end

	    local before = state.ownClaims
	    local reveal = state.reveal
	    local claim = state.boundFolder and state.boundFolder:FindFirstChild("ClaimChest")
	    if reveal and reveal.id ~= nil and type(reveal.token) == "string"
	        and claim and claim:IsA("RemoteFunction")
	        and (root.Position - reveal.position).Magnitude <= 10 then
	        if state.pendingClaims[reveal.id] then return false end
	        state.pendingClaims[reveal.id] = true
	        state.nextCollectAt = os.clock() + 2
	        log("Bau localizado. Enviando a coleta...")
	        local ok, response = pcall(function() return claim:InvokeServer(reveal.id, reveal.token) end)
	        state.pendingClaims[reveal.id] = nil
	        if ok and type(response) == "table" and response.ok == true then
	            if state.ownClaims == before then state.ownClaims += 1 end
	            return stillRunning(token)
	        end
	        if state.ownClaims > before then return stillRunning(token) end
	    end

	    if not stillRunning(token) or chestActive() == false or not prompt.Parent or not prompt.Enabled then
	        return false
	    end
	    state.nextCollectAt = os.clock() + 2
	    log("Bau localizado. Acionando a coleta automatica...")
	    local sent = false
	    if type(fireproximityprompt) == "function" then
	        sent = pcall(fireproximityprompt, prompt, prompt.HoldDuration)
	    end
	    if not sent then
	        local began = pcall(function() prompt:InputHoldBegin() end)
	        if began then
	            local deadline = os.clock() + math.min(prompt.HoldDuration + 0.1, 10)
	            while stillRunning(token) and player.Character == character and humanoid.Health > 0
	                and prompt.Parent and prompt.Enabled and os.clock() < deadline do
	                task.wait(0.05)
	            end
	            pcall(function() prompt:InputHoldEnd() end)
	            sent = true
	        end
	    end
	    if not sent then
	        log("Nao consegui acionar o prompt do bau. Nova tentativa em instantes.")
	        return false
	    end

	    local deadline = os.clock() + 5
	    while stillRunning(token) and player.Character == character and os.clock() < deadline do
	        if state.ownClaims > before then return true end
	        task.wait(0.1)
	    end
	    if stillRunning(token) then
	        log("Coleta enviada, aguardando confirmacao do jogo para tentar novamente.")
	    end
	    return false
	end

	local function stabilizeAtChest(prompt, chestModel, token)
	    local deadline = os.clock() + CHEST_HOLD_TIME
	    local lastCorrection = 0
	    local lastPosition = nil

	    while stillRunning(token) and os.clock() < deadline do
	        local character, humanoid, root = getCharacter()
	        if not character or not prompt.Parent or not prompt.Enabled then
	            return false
	        end

	        local chestPosition = promptWorldPosition(prompt)
	        if not chestPosition then
	            return false
	        end

	        local flat = Vector3.new(root.Position.X - chestPosition.X, 0, root.Position.Z - chestPosition.Z)
	        local direction = flat.Magnitude > 0.01 and flat.Unit or Vector3.new(1, 0, 0)
	        local standPoint = chestPosition + direction * 2.5
	        local distance = (root.Position - standPoint).Magnitude
	        local airborne = humanoid.FloorMaterial == Enum.Material.Air and not state.waterFallback
	        local chestMoved = not lastPosition or (lastPosition - chestPosition).Magnitude > 1

	        if distance > 4 or airborne or chestMoved or os.clock() - lastCorrection > 0.45 then
	            local moved, destination = teleportToPoint(standPoint, chestPosition, chestModel, true)
	            if moved then
	                state.heldPosition = destination
	                lastCorrection = os.clock()
	                lastPosition = chestPosition
	            elseif state.heldPosition then
	                local look = Vector3.new(chestPosition.X, state.heldPosition.Y, chestPosition.Z)
	                if (look - state.heldPosition).Magnitude < 0.1 then
	                    look = state.heldPosition + Vector3.new(0, 0, -1)
	                end
	                character:PivotTo(CFrame.lookAt(state.heldPosition, look) * root.CFrame:Inverse() * character:GetPivot())
	                root.AssemblyLinearVelocity = Vector3.zero
	                root.AssemblyAngularVelocity = Vector3.zero
	                pcall(function() humanoid:ChangeState(Enum.HumanoidStateType.Running) end)
	                lastCorrection = os.clock()
	                lastPosition = chestPosition
	            end
	        end
	        task.wait(CHEST_HOLD_INTERVAL)
	    end

	    return stillRunning(token)
	end

	local function visitTarget(target, token, description, allowMove)
	    if not stillRunning(token) or chestActive() == false then return false end
	    local character, humanoid, root = getCharacter()
	    if not character then return false end
	    local navigation = state.navigation
	    local sameTarget = navigation and navigation.lastMoveTarget
	        and (navigation.lastMoveTarget - target).Magnitude < 3
	    local heightError = sameTarget and navigation.lastRootDestination
	        and math.abs(root.Position.Y - navigation.lastRootDestination.Y) or 0
	    local needsMove = horizontalDistance(root.Position, target) > 6
	        or not sameTarget or heightError > 1.5
	    if needsMove then
	        if allowMove == false and horizontalDistance(root.Position, target) > 6 then return false end
	        log(string.format("Indo direto: %s\nX %.2f  Y %.2f  Z %.2f",
	            description, target.X, target.Y, target.Z))
	        local moved, destination = teleportToPoint(target, nil, nil, true)
	        if not moved then log(tostring(destination)); return false end
	        if navigation then
	            navigation.lastMoveTarget = target
	            navigation.lastRootDestination = destination
	        end
	        task.wait(PASS_WAIT)
	    end
	    if not stillRunning(token) or player.Character ~= character or chestActive() == false then return false end
	    if horizontalDistance(root.Position, target) > 18 then
	        log("O jogo nao manteve o personagem no destino. Aguardando nova leitura.")
	        return false
	    end

	    local prompt, chestModel
	    for _ = 1, 3 do
	        if not stillRunning(token) or chestActive() == false then return false end
	        prompt, chestModel = findChestPromptAt(target)
	        if prompt then break end
	        task.wait(0.25)
	    end
	    if not prompt then
	        log("No destino estimado. Aguardando o modelo do bau e uma leitura atualizada.")
	        return false
	    end

	    local position = promptWorldPosition(prompt)
	    if not position then return false end
	    local flat = Vector3.new(root.Position.X - position.X, 0, root.Position.Z - position.Z)
	    local direction = flat.Magnitude > 0.01 and flat.Unit or Vector3.new(1, 0, 0)
	    local standPoint = position + direction * 2.5
	    local grounded, destination = teleportToPoint(standPoint, position, chestModel, true)
	    if not grounded then log(tostring(destination)); return false end
	    if navigation then navigation.lastRootDestination = destination end
	    state.heldPosition = destination
	    if not stabilizeAtChest(prompt, chestModel, token) then
	        log("Mantendo o personagem preso ao lado do bau para evitar a queda.")
	        return false
	    end
	    state.locatedPosition = position
	    return collectChest(prompt, token)
	end

	local function rankByDirection(info)
	    local ranking = {}
	    for index, point in ipairs(CHEST_LOCATIONS) do
	        local delta = point - info.position
	        local distance = horizontalDistance(point, info.position)
	        local error = distance > 3 and angleBetween(info.direction, delta) or 180
	        if error <= MAX_ACCEPTED_ANGLE then
	            table.insert(ranking, {index = index, point = point, error = error,
	                score = error, distance = distance})
	        end
	    end
	    table.sort(ranking, function(a, b)
	        if math.abs(a.score - b.score) > 0.0001 then return a.score < b.score end
	        return a.distance < b.distance
	    end)
	    return ranking
	end

	local function chooseWithDistanceLabel(ranking, label)
	    if #ranking == 0 then return nil end
	    local shortlist = {}
	    for _, item in ipairs(ranking) do
	        if item.score > ranking[1].score + ANGLE_SHORTLIST_WINDOW then break end
	        local duplicate = false
	        for _, previous in ipairs(shortlist) do
	            if (previous.point - item.point).Magnitude < 4 then duplicate = true; break end
	        end
	        if not duplicate then table.insert(shortlist, item) end
	    end
	    if #shortlist <= 1 or not label then return ranking[1] end
	    table.sort(shortlist, function(a, b) return a.distance < b.distance end)
	    if label == "near" then return shortlist[1] end
	    if label == "far" then return shortlist[#shortlist] end
	    local n = #shortlist
	    if n % 2 == 1 then return shortlist[math.ceil(n / 2)] end
	    local a, b = shortlist[n / 2], shortlist[n / 2 + 1]
	    return a.score <= b.score and a or b
	end

	local function searchActiveChest(token)
	    local character, humanoid, root = getCharacter()
	    if not character then log("Aguardando personagem vivo."); return false end
	    if humanoid.SeatPart then log("Saia do assento para ir ate o bau."); return false end
	    if not state.navigation or state.navigation.spawnId ~= state.spawnId then
	        state.navigation = {spawnId = state.spawnId, nextDecision = 0}
	    end
	    local navigation = state.navigation
	    local nearby = findChestPromptAt(root.Position)
	    if nearby then
	        return visitTarget(promptWorldPosition(nearby) or root.Position, token, "modelo do bau")
	    end
	    if state.reveal then
	        navigation.lastTarget = state.reveal.position
	        return visitTarget(state.reveal.position, token, "coordenada revelada pelo jogo")
	    end

	    if os.clock() < navigation.nextDecision then
	        if navigation.lastTarget then
	            return visitTarget(navigation.lastTarget, token, "destino atual", false)
	        end
	        return false
	    end

	    local tool = findCompass(character)
	    if tool and tool.Parent ~= character then humanoid:EquipTool(tool); task.wait(0.25) end
	    local remote = getTargetRemote()
	    if not remote then log("Aguardando GetChestTarget da bussola."); return false end
	    log("Lendo a seta no mesmo lugar para escolher o destino direto...")
	    local info = readCompassBatch(remote, token, character)
	    if not info then
	        navigation.nextDecision = os.clock() + 1
	        log("Aguardando uma direcao estavel da bussola.")
	        return false
	    end
	    if not stillRunning(token) or player.Character ~= character then return false end
	    if info.exact then return visitTarget(info.exact, token, "coordenada revelada pelo jogo") end

	    local ranking = rankByDirection(info)
	    local chosen = chooseWithDistanceLabel(ranking, info.label)
	    if not chosen then
	        navigation.nextDecision = os.clock() + 1
	        log("A seta ainda nao identifica outro destino com seguranca. Aguardando no ponto atual.")
	        return false
	    end
	    navigation.lastTarget = chosen.point
	    navigation.nextDecision = os.clock() + RETARGET_DELAY
	    return visitTarget(chosen.point, token, string.format("spawn #%d, erro %.2f graus",
	        chosen.index, chosen.error))
	end

	local function stop()
	    state.running = false
	    state.token = state.token + 1
	    state.navigation = nil
	    state.waterFallback = false
	    disconnectChestEvents()
	    env.RoVibesChestActive = false
	    setButton(false)
	    log("Parado.")
	end

	local function monitor(token)
	    local completedSpawn = nil
	    local waitingLogged = false
	    while stillRunning(token) do
	        bindChestEvents()
	        local active = chestActive()
	        if not state.activeFlag or not state.activeFlag.Parent then
	            local remote = getTargetRemote()
	            if remote then readCompass(remote) end
	            active = chestActive()
	        end

	        if active == true and completedSpawn ~= state.spawnId then
	            waitingLogged = false
	            local cycleSpawn = state.spawnId
	            local ok, confirmed = pcall(searchActiveChest, token)
	            if not ok then
	                log("Erro de busca: " .. tostring(confirmed))
	            elseif confirmed then
	                completedSpawn = cycleSpawn
	                local position = state.locatedPosition
	                if position then
	                    log(string.format("Coleta confirmada em X %.2f, Y %.2f, Z %.2f.\nAguardando o proximo bau.",
	                        position.X, position.Y, position.Z))
	                else
	                    log("Coleta confirmada. Aguardando o proximo bau.")
	                end
	            end
	            for _ = 1, RETRY_WAIT * 10 do
	                if not stillRunning(token) or chestActive() == false then break end
	                task.wait(0.1)
	            end
	        else
	            if active == false then
	                completedSpawn = nil
	                state.navigation = nil
	                if not waitingLogged then
	                    log("Aguardando o bau aparecer. A busca comeca automaticamente.")
	                    waitingLogged = true
	                end
	            elseif active == nil and not waitingLogged then
	                log("Aguardando o sistema ChestSpawn carregar.")
	                waitingLogged = true
	            end
	            task.wait(0.5)
	        end
	    end
	end

	local function start()
	    if state.running then return end
	    state.running = true
	    state.token += 1
	    local token = state.token
	    env.RoVibesChestActive = true
	    setButton(true)
	    log("Monitorando o bau atual e os proximos aparecimentos...")
	    task.spawn(function()
	        local ok, err = pcall(monitor, token)
	        if not ok then log("Erro no monitor: " .. tostring(err)) end
	        if state.token == token then
	            state.running = false
	            disconnectChestEvents()
	            env.RoVibesChestActive = false
	            setButton(false)
	        end
	    end)
	end

	local function keyName(keyCode)
	    if not keyCode then return nil end
	    local numberNames = {
	        Zero = "0", One = "1", Two = "2", Three = "3", Four = "4",
	        Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9",
	    }
	    return numberNames[keyCode.Name] or keyCode.Name
	end

	local function parseKey(text)
	    local value = string.upper((text or ""):sub(1, 1))
	    if #value ~= 1 then return nil end
	    local code = string.byte(value)
	    if code >= 48 and code <= 57 then
	        local names = {"Zero", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine"}
	        return Enum.KeyCode[names[code - 47]]
	    end
	    if code >= 65 and code <= 90 then return Enum.KeyCode[value] end
	    return nil
	end

	local function refreshKeyText()
	    if not keyButton or not keyButton.Parent then return end
	    changingKeyText = true
	    keyButton.Text = chosenKey and keyName(chosenKey) or "-"
	    changingKeyText = false
	end

	local function setKey(keyCode)
	    if not keyCode or keyCode == Enum.KeyCode.Unknown then return false end
	    local visibleName = keyName(keyCode)
	    local owner = _G.HPX_Atalhos[visibleName]
	    if owner and owner ~= OWNER then
	        warningSequence += 1
	        local sequence = warningSequence
	        if keyButton then
	            changingKeyText = true
	            keyButton.Text = "USADA"
	            changingKeyText = false
	        end
	        task.delay(1.2, function()
	            if sequence == warningSequence then refreshKeyText() end
	        end)
	        return false
	    end

	    if chosenKey and _G.HPX_Atalhos[keyName(chosenKey)] == OWNER then
	        _G.HPX_Atalhos[keyName(chosenKey)] = nil
	    end
	    chosenKey = keyCode
	    _G.HPX_Atalhos[visibleName] = OWNER
	    capturingKey = false
	    refreshKeyText()
	    if keyButton and keyButton:IsA("TextBox") and keyButton:IsFocused() then
	        keyButton:ReleaseFocus()
	    end
	    return true
	end

	connectTo(state.uiConnections, button.Activated, function()
	    if capturingKey then return end
	    if state.running then stop() else start() end
	end)

	if keyButton and keyButton:IsA("TextBox") then
	    keyButton.TextEditable = true
	    keyButton.ClearTextOnFocus = false
	    local initialKey = parseKey(keyButton.Text)
	    if initialKey then setKey(initialKey) end
	    connectTo(state.uiConnections, keyButton:GetPropertyChangedSignal("Text"), function()
	        if changingKeyText then return end
	        local first = string.upper((keyButton.Text or ""):sub(1, 1))
	        local keyCode = parseKey(first)
	        changingKeyText = true
	        keyButton.Text = keyCode and first or ""
	        changingKeyText = false
	        if keyCode then setKey(keyCode) end
	    end)
	    connectTo(state.uiConnections, keyButton.FocusLost, refreshKeyText)
	elseif keyButton and keyButton:IsA("TextButton") then
	    local initialKey = parseKey(keyButton.Text)
	    if initialKey then setKey(initialKey) end
	    connectTo(state.uiConnections, keyButton.Activated, function()
	        capturingKey = true
	        keyButton.Text = "..."
	    end)
	end

	connectTo(state.uiConnections, UserInputService.InputBegan, function(input, gameProcessed)
	    if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
	    if capturingKey then
	        if input.KeyCode == Enum.KeyCode.Escape then
	            capturingKey = false
	            refreshKeyText()
	        else
	            setKey(input.KeyCode)
	        end
	        return
	    end
	    if gameProcessed or UserInputService:GetFocusedTextBox() then return end
	    if chosenKey and input.KeyCode == chosenKey and _G.HPX_Atalhos[keyName(chosenKey)] == OWNER then
	        if state.running then stop() else start() end
	    end
	end)

	connectTo(state.uiConnections, button.Destroying, function()
	    stop()
	    for _, connection in ipairs(state.uiConnections) do
	        pcall(function()
	            connection:Disconnect()
	        end)
	    end
	    table.clear(state.uiConnections)
	    if chosenKey and _G.HPX_Atalhos[keyName(chosenKey)] == OWNER then
	        _G.HPX_Atalhos[keyName(chosenKey)] = nil
	    end
	end)

	setButton(activeState)
	if activeState then
	    task.defer(start)
	end
end
local function LWCI_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.voxUp.RoVibes.PumpkinGunButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_PumpkinGunButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- LocalScript para ficar dentro de PumpkinGunButton.
-- O botao ativa/desativa o aimbot e o keybutton permite definir um atalho.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local button = script.Parent
local player = assert(Players.LocalPlayer, "Execute no cliente Roblox")
local env = type(getgenv) == "function" and getgenv() or _G

if type(env.RoVibesAimPanel) == "table" and type(env.RoVibesAimPanel.Shutdown) == "function" then
    pcall(env.RoVibesAimPanel.Shutdown)
    env.RoVibesAimPanel = nil
end

_G.HPX_Atalhos = _G.HPX_Atalhos or {}
local OWNER = "PumpkinGunAimbot"
local CONFIG = {
    ProjectileTravel = 0.1,
    ShotCooldown = 0.25,
}

local state = {
    alive = true,
    active = false,
    featureConns = {},
    touchPosition = nil,
    touchAt = 0,
    tool = nil,
    action = nil,
    lastShot = -math.huge,
}

local keyButton = button:FindFirstChild("keybutton", true)
    or button:FindFirstChild("keybuton", true)
    or button:FindFirstChild("key", true)
    or button:FindFirstChild("tecla", true)

local originalColor = button.BackgroundColor3
local activeColor = Color3.fromRGB(0, 170, 0)
local activeState = env.RoVibesPumpkinAimbotActive == true
local chosenKey = nil
local capturingKey = false
local changingKeyText = false
local warningSequence = 0

local function connectFeature(signal, callback)
    local connection = signal:Connect(callback)
    state.featureConns[#state.featureConns + 1] = connection
    return connection
end

local function disconnectFeatures()
    for _, connection in ipairs(state.featureConns) do
        pcall(function()
            connection:Disconnect()
        end)
    end
    table.clear(state.featureConns)
end

local function getPumpkinRemote()
    if state.action and state.action.Parent then
        return state.action
    end

    local features = ReplicatedStorage:FindFirstChild("Features")
    local gun = features and features:FindFirstChild("PumpkinGun")
    local remotes = gun and gun:FindFirstChild("Remotes")
    local action = remotes and remotes:FindFirstChild("Action")
    state.action = action and action:IsA("RemoteEvent") and action or nil
    return state.action
end

local function heldGun()
    local character = player.Character
    if state.tool and state.tool.Parent == character then
        return state.tool
    end

    local tool = character and character:FindFirstChild("PumpkinGun")
    state.tool = tool and tool:IsA("Tool") and tool or nil
    return state.tool
end

local function targetPart(character)
    if not character then
        return nil
    end
    return character:FindFirstChild("UpperTorso")
        or character:FindFirstChild("Torso")
        or character:FindFirstChild("HumanoidRootPart")
end

local function cursor(camera)
    if UserInputService.TouchEnabled and state.touchPosition and os.clock() - state.touchAt < 0.3 then
        return state.touchPosition
    end
    if UserInputService.MouseEnabled then
        return UserInputService:GetMouseLocation()
    end
    return camera.ViewportSize * 0.5
end

local function chooseTarget()
    local camera = workspace.CurrentCamera
    if not camera then
        return nil
    end

    local mouse = cursor(camera)
    local chosen, distanceSquared = nil, math.huge
    for _, other in ipairs(Players:GetPlayers()) do
        if other ~= player then
            local character = other.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            local part = targetPart(character)
            if part and humanoid and humanoid.Health > 0 then
                local point, visible = camera:WorldToViewportPoint(part.Position)
                if visible and point.Z > 0 then
                    local dx = point.X - mouse.X
                    local dy = point.Y - mouse.Y
                    local distance = dx * dx + dy * dy
                    if distance < distanceSquared then
                        chosen, distanceSquared = other, distance
                    end
                end
            end
        end
    end
    return chosen
end

local function predict(other)
    local character = other and other.Character
    local part = targetPart(character)
    if not part then
        return nil
    end

    local rootPart = character:FindFirstChild("HumanoidRootPart") or part
    local velocity = rootPart.AssemblyLinearVelocity
    return part.Position + Vector3.new(
        velocity.X,
        math.clamp(velocity.Y, -20, 20) * 0.5,
        velocity.Z
    ) * CONFIG.ProjectileTravel
end

local function shoot()
    if not state.alive or not state.active or not heldGun() then
        return
    end

    local now = os.clock()
    if now - state.lastShot < CONFIG.ShotCooldown then
        return
    end

    local action = getPumpkinRemote()
    if not action then
        warn("[HPX PumpkinGun] Remote da PumpkinGun nao encontrado")
        return
    end

    local target = chooseTarget()
    local point = target and predict(target)
    if not point then
        return
    end

    local ok, err = pcall(function()
        action:FireServer("Fire", point, 1)
    end)
    if ok then
        state.lastShot = now
    else
        warn("[HPX PumpkinGun] Falha no disparo: " .. tostring(err))
    end
end

local function bindTool(tool)
    if not tool or not tool:IsA("Tool") or tool.Name ~= "PumpkinGun" then
        return
    end
    state.tool = tool
    connectFeature(tool.Activated, shoot)
    connectFeature(tool.Unequipped, function()
        state.tool = nil
    end)
end

local function watchCharacter(character)
    state.tool = nil
    state.action = nil
    if not character then
        return
    end
    connectFeature(character.ChildAdded, bindTool)
    bindTool(character:FindFirstChild("PumpkinGun"))
end

local function setButton(active)
    button.BackgroundColor3 = active and activeColor or originalColor
    button:SetAttribute("HPXPumpkinAimbotActive", active)
end

local function keyName(keyCode)
    if not keyCode then
        return nil
    end
    local numberNames = {
        Zero = "0", One = "1", Two = "2", Three = "3", Four = "4",
        Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9",
    }
    return numberNames[keyCode.Name] or keyCode.Name
end

local function parseKey(text)
    local value = string.upper((text or ""):sub(1, 1))
    if #value ~= 1 then
        return nil
    end

    local code = string.byte(value)
    if code >= 48 and code <= 57 then
        local names = { "Zero", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine" }
        return Enum.KeyCode[names[code - 47]]
    end
    if code >= 65 and code <= 90 then
        return Enum.KeyCode[value]
    end
    return nil
end

local function refreshKeyText()
    if not keyButton or not keyButton.Parent then
        return
    end
    changingKeyText = true
    keyButton.Text = chosenKey and keyName(chosenKey) or "-"
    changingKeyText = false
end

local function setKey(keyCode)
    if not keyCode or keyCode == Enum.KeyCode.Unknown then
        return false
    end

    local visibleName = keyName(keyCode)
    local owner = _G.HPX_Atalhos[visibleName]
    if owner and owner ~= OWNER then
        warningSequence += 1
        local sequence = warningSequence
        if keyButton then
            changingKeyText = true
            keyButton.Text = "USADA"
            changingKeyText = false
        end
        task.delay(1.2, function()
            if sequence == warningSequence then
                refreshKeyText()
            end
        end)
        return false
    end

    if chosenKey then
        local oldName = keyName(chosenKey)
        if _G.HPX_Atalhos[oldName] == OWNER then
            _G.HPX_Atalhos[oldName] = nil
        end
    end

    chosenKey = keyCode
    _G.HPX_Atalhos[visibleName] = OWNER
    capturingKey = false
    refreshKeyText()
    if keyButton and keyButton:IsA("TextBox") and keyButton:IsFocused() then
        keyButton:ReleaseFocus()
    end
    return true
end

local function setActive(active)
    disconnectFeatures()
    activeState = active == true
    state.active = activeState
    env.RoVibesPumpkinAimbotActive = activeState

    if activeState then
        connectFeature(player.CharacterAdded, watchCharacter)
        watchCharacter(player.Character)
        connectFeature(UserInputService.TouchStarted, function(touch, processed)
            if not processed then
                state.touchPosition = Vector2.new(touch.Position.X, touch.Position.Y)
                state.touchAt = os.clock()
            end
        end)
        connectFeature(UserInputService.TouchMoved, function(touch)
            state.touchPosition = Vector2.new(touch.Position.X, touch.Position.Y)
            state.touchAt = os.clock()
        end)
    end

    setButton(activeState)
end

local function shutdown()
    if not state.alive then
        return
    end
    state.alive = false
    setActive(false)

    if chosenKey and _G.HPX_Atalhos[keyName(chosenKey)] == OWNER then
        _G.HPX_Atalhos[keyName(chosenKey)] = nil
    end
end

button.Activated:Connect(function()
    if not capturingKey then
        setActive(not activeState)
    end
end)

if keyButton and keyButton:IsA("TextBox") then
    keyButton.TextEditable = true
    keyButton.ClearTextOnFocus = false
    local initialKey = parseKey(keyButton.Text)
    if initialKey then
        setKey(initialKey)
    end

    keyButton:GetPropertyChangedSignal("Text"):Connect(function()
        if changingKeyText then
            return
        end
        local first = string.upper((keyButton.Text or ""):sub(1, 1))
        local keyCode = parseKey(first)
        changingKeyText = true
        keyButton.Text = keyCode and first or ""
        changingKeyText = false
        if keyCode then
            setKey(keyCode)
        end
    end)
    keyButton.FocusLost:Connect(refreshKeyText)
elseif keyButton and keyButton:IsA("TextButton") then
    local initialKey = parseKey(keyButton.Text)
    if initialKey then
        setKey(initialKey)
    end
    keyButton.Activated:Connect(function()
        capturingKey = true
        keyButton.Text = "..."
    end)
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.UserInputType ~= Enum.UserInputType.Keyboard then
        return
    end

    if capturingKey then
        if input.KeyCode == Enum.KeyCode.Escape then
            capturingKey = false
            refreshKeyText()
        else
            setKey(input.KeyCode)
        end
        return
    end

    if gameProcessed or UserInputService:GetFocusedTextBox() then
        return
    end
    if chosenKey and input.KeyCode == chosenKey and _G.HPX_Atalhos[keyName(chosenKey)] == OWNER then
        setActive(not activeState)
    end
end)

button.Destroying:Connect(shutdown)
setActive(activeState)

end
local function JVNXJZ_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.stalker.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_stalker"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local Players = game:GetService("Players")
	local GroupService = game:GetService("GroupService")
	local TweenService = game:GetService("TweenService")
	local SoundService = game:GetService("SoundService")
	
	local localPlayer = Players.LocalPlayer
	local container = script.Parent
	
	local DEFAULT_CELL_PADDING = UDim2.new(0.01, 0, 0, 6)
	local DEFAULT_CELL_SIZE = UDim2.new(0.476, 0, 0, 51)
	local VISIBLE_ROWS = 3
	local MIN_CARD_HEIGHT = 34
	local DEFAULT_COLOR = Color3.fromRGB(48, 58, 82)
	local HOVER_COLOR = Color3.fromRGB(57, 68, 94)
	local SELECTED_COLOR = Color3.fromRGB(28, 33, 45)
	local DEFAULT_STROKE = Color3.fromRGB(61, 73, 99)
	local SELECTED_STROKE = Color3.fromRGB(105, 133, 185)
	local ADMIN_MIN_GROUP_RANK = 200
	local ALERT_MEMBERS = false
	local ALERT_DURATION = 3
	local ALERT_SOUND_ID = "rbxassetid://131390520971848"
	local FRIEND_ALERT_SOUND_ID = "rbxassetid://17208361335"
	local FRIEND_COLOR = Color3.fromRGB(99, 221, 147)
	
	-- IDs de administradores adicionais, se o jogo usar uma lista propria.
	local ADMIN_USER_IDS = {
		-- [123456789] = true,
	}
	
	local function make(className, name, parent, properties)
		local object = Instance.new(className)
		object.Name = name
		for property, value in pairs(properties or {}) do
			object[property] = value
		end
		object.Parent = parent
		return object
	end
	
	-- Cria a lista automaticamente quando ela ainda nao existe.
	local lista = container:FindFirstChild("Lista")
	if not lista or not lista:IsA("GuiObject") then
		if lista then
			lista:Destroy()
		end
		lista = make("ScrollingFrame", "Lista", container, {
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(1, 0, 1, 0),
		})
	end
	
	lista.BackgroundTransparency = 1
	lista.BorderSizePixel = 0
	lista.Active = true
	local listPadding = lista:FindFirstChildOfClass("UIPadding")
	if not listPadding then
		listPadding = make("UIPadding", "ListPadding", lista)
	end
	listPadding.PaddingTop = UDim.new(0, 10)
	listPadding.PaddingBottom = UDim.new(0, 10)
	listPadding.PaddingLeft = UDim.new(0, 10)
	listPadding.PaddingRight = UDim.new(0, 0)
	if lista:IsA("ScrollingFrame") then
		lista.ScrollingEnabled = true
		lista.ScrollingDirection = Enum.ScrollingDirection.Y
		lista.ScrollBarThickness = 5
		lista.VerticalScrollBarInset = Enum.ScrollBarInset.Always
		lista.ScrollBarImageColor3 = Color3.fromRGB(105, 120, 151)
		lista.ScrollBarImageTransparency = 0.25
		lista.ClipsDescendants = true
		lista.AutomaticCanvasSize = Enum.AutomaticSize.None
		lista.CanvasSize = UDim2.fromOffset(0, 0)
	end
	
	-- Preserve and use the real Banner template as the visual and size reference.
	local templateStorage = container:FindFirstChild("PlayerTemplateStorage")
	if not templateStorage or not templateStorage:IsA("Folder") then
		templateStorage = make("Folder", "PlayerTemplateStorage", container)
	end
	
	local bannerTemplate = lista:FindFirstChild("Banner") or templateStorage:FindFirstChild("Banner")
	if bannerTemplate and not bannerTemplate:IsA("GuiButton") then
		bannerTemplate.Parent = templateStorage
		bannerTemplate = nil
	end
	if not bannerTemplate then
		bannerTemplate = make("TextButton", "Banner", templateStorage, {
			Size = UDim2.fromOffset(201, 51),
			BackgroundColor3 = DEFAULT_COLOR,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Text = "",
		})
	end
	
	bannerTemplate.Visible = false
	bannerTemplate.Parent = templateStorage
	
	local function ensureTemplatePart(name, className, properties)
		local part = bannerTemplate:FindFirstChild(name, true)
		if not part or not part:IsA(className) then
			if part then
				part:Destroy()
			end
			part = make(className, name, bannerTemplate, properties)
		end
		for property, value in pairs(properties) do
			part[property] = value
		end
		return part
	end
	
	local fotoTemplate = ensureTemplatePart("Foto", "ImageLabel", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0.035, 0, 0.5, 0),
		Size = UDim2.new(0.18, 0, 0.74, 0),
		BackgroundColor3 = Color3.fromRGB(35, 43, 61),
		BorderSizePixel = 0,
		Image = "",
		ScaleType = Enum.ScaleType.Crop,
	})
	local fotoCorner = fotoTemplate:FindFirstChildOfClass("UICorner")
	if not fotoCorner then
		fotoCorner = make("UICorner", "PhotoCorner", fotoTemplate)
	end
	fotoCorner.CornerRadius = UDim.new(1, 0)
	local photoAspect = fotoTemplate:FindFirstChildOfClass("UIAspectRatioConstraint")
	if not photoAspect then
		photoAspect = make("UIAspectRatioConstraint", "PhotoAspect", fotoTemplate)
	end
	photoAspect.AspectRatio = 1
	pcall(function()
		photoAspect.DominantAxis = Enum.DominantAxis.Height
	end)
	local photoStroke = fotoTemplate:FindFirstChildOfClass("UIStroke")
	if not photoStroke then
		photoStroke = make("UIStroke", "PhotoOutline", fotoTemplate)
	end
	photoStroke.Color = Color3.fromRGB(89, 105, 137)
	photoStroke.Thickness = 1
	photoStroke.Transparency = 0.2
	
	local apelidoTemplate = ensureTemplatePart("Apelido", "TextLabel", {
		Position = UDim2.new(0.24, 0, 0.12, 0),
		Size = UDim2.new(0.72, 0, 0.38, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamSemibold,
		Text = "DisplayName",
		TextColor3 = Color3.fromRGB(244, 246, 250),
		TextSize = 15,
		TextScaled = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
	})
	local nomeTemplate = ensureTemplatePart("Nome", "TextLabel", {
		Position = UDim2.new(0.24, 0, 0.55, 0),
		Size = UDim2.new(0.42, 0, 0.28, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		Text = "Username",
		TextColor3 = Color3.fromRGB(169, 181, 203),
		TextSize = 11,
		TextScaled = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
	})
	local cargoTemplate = ensureTemplatePart("Cargo", "TextLabel", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(0.96, 0, 0.69, 0),
		Size = UDim2.new(0.28, 0, 0.34, 0),
		BackgroundColor3 = Color3.fromRGB(54, 64, 84),
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Text = "Membro",
		TextColor3 = Color3.fromRGB(203, 212, 228),
		TextSize = 9,
		TextScaled = true,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
	})
	local cargoCorner = cargoTemplate:FindFirstChildOfClass("UICorner")
	if not cargoCorner then
		cargoCorner = make("UICorner", "CargoCorner", cargoTemplate)
	end
	cargoCorner.CornerRadius = UDim.new(0, 6)
	
	local textSizeLimits = {
		[apelidoTemplate] = { MinTextSize = 8, MaxTextSize = 15 },
		[nomeTemplate] = { MinTextSize = 7, MaxTextSize = 11 },
		[cargoTemplate] = { MinTextSize = 7, MaxTextSize = 10 },
	}
	for label, limits in pairs(textSizeLimits) do
		local constraint = label:FindFirstChildOfClass("UITextSizeConstraint")
		if not constraint then
			constraint = make("UITextSizeConstraint", "TextSizeLimit", label)
		end
		constraint.MinTextSize = limits.MinTextSize
		constraint.MaxTextSize = limits.MaxTextSize
	end
	
	local templateCorner = bannerTemplate:FindFirstChildOfClass("UICorner")
	if not templateCorner then
		templateCorner = make("UICorner", "CardCorner", bannerTemplate)
	end
	templateCorner.CornerRadius = UDim.new(0, 10)
	local templateStroke = bannerTemplate:FindFirstChildOfClass("UIStroke")
	if not templateStroke then
		templateStroke = make("UIStroke", "CardStroke", bannerTemplate)
	end
	templateStroke.Color = DEFAULT_STROKE
	templateStroke.Thickness = 1
	templateStroke.Transparency = 0.15
	local templateMark = bannerTemplate:FindFirstChild("SelectedMark")
	if not templateMark then
		templateMark = make("Frame", "SelectedMark", bannerTemplate)
	end
	templateMark.Position = UDim2.new(0, 0, 0.15, 0)
	templateMark.Size = UDim2.new(0, 3, 0.7, 0)
	templateMark.BackgroundColor3 = SELECTED_STROKE
	templateMark.BorderSizePixel = 0
	templateMark.Visible = false
	local templateMarkCorner = templateMark:FindFirstChildOfClass("UICorner")
	if not templateMarkCorner then
		templateMarkCorner = make("UICorner", "Corner", templateMark)
	end
	templateMarkCorner.CornerRadius = UDim.new(1, 0)
	
	local grid
	for _, child in ipairs(lista:GetChildren()) do
		if child:IsA("UIGridLayout") then
			if grid then
				child:Destroy()
			else
				grid = child
			end
		elseif child:IsA("UIListLayout") then
			child:Destroy()
		elseif child:IsA("GuiButton") and (
			child.Name == "Banner"
				or child:GetAttribute("PlayerCard")
				or (child:FindFirstChild("Apelido") and child:FindFirstChild("Nome"))
			) then
			child:Destroy()
		end
	end
	
	if not grid then
		grid = make("UIGridLayout", "PlayerGrid", lista)
	end
	grid.CellSize = DEFAULT_CELL_SIZE
	grid.CellPadding = DEFAULT_CELL_PADDING
	grid.FillDirection = Enum.FillDirection.Horizontal
	grid.FillDirectionMaxCells = 2
	grid.VerticalAlignment = Enum.VerticalAlignment.Top
	grid.SortOrder = Enum.SortOrder.LayoutOrder
	
	local cmdsFolder = container:FindFirstChild("Cmds")
	if not cmdsFolder then
		cmdsFolder = make("Folder", "Cmds", container)
	end
	
	local selectedValue = cmdsFolder:FindFirstChild("PlayerSelecionado")
	if selectedValue and not selectedValue:IsA("StringValue") then
		selectedValue:Destroy()
		selectedValue = nil
	end
	if not selectedValue then
		selectedValue = make("StringValue", "PlayerSelecionado", cmdsFolder, { Value = "" })
	end
	
	local selectedPlayer = nil
	local cardsByPlayer = {}
	local roleByPlayer = {}
	local friendByPlayer = {}
	local connectionsByPlayer = {}
	local running = true
	local creatorGroupId = game.CreatorType == Enum.CreatorType.Group and game.CreatorId or nil
	local creatorGroupOwnerId = nil
	local alertRolesByPlayer = {}
	local alertQueue = {}
	local processingAlerts = false
	local notificationGui = nil
	local notificationSound = nil
	
	local listLayoutConnections = {}
	if lista:IsA("ScrollingFrame") then
		local updateQueued = false
		local function queueListLayout()
			if updateQueued then
				return
			end
			updateQueued = true
			task.defer(function()
				updateQueued = false
				if not running or grid.Parent ~= lista or not lista.Parent then
					return
				end
	
				local windowHeight = lista.AbsoluteWindowSize.Y
				if windowHeight <= 0 then
					return
				end
	
				local verticalPadding = listPadding.PaddingTop.Offset + listPadding.PaddingBottom.Offset
				local rowGaps = grid.CellPadding.Y.Offset * (VISIBLE_ROWS - 1)
				local cardHeight = math.max(
					MIN_CARD_HEIGHT,
					math.floor((windowHeight - verticalPadding - rowGaps) / VISIBLE_ROWS)
				)
				-- A altura dos cards depende da janela, mesmo quando o canvas cresce.
				grid.CellSize = UDim2.new(DEFAULT_CELL_SIZE.X.Scale, DEFAULT_CELL_SIZE.X.Offset, 0, cardHeight)
	
				local canvasHeight = math.ceil(grid.AbsoluteContentSize.Y) + verticalPadding
				lista.CanvasSize = UDim2.fromOffset(0, canvasHeight)
				local maxScroll = math.max(0, canvasHeight - windowHeight)
				if lista.CanvasPosition.Y > maxScroll then
					lista.CanvasPosition = Vector2.new(0, maxScroll)
				end
			end)
		end
	
		listLayoutConnections = {
			lista:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(queueListLayout),
			grid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(queueListLayout),
			lista.ChildAdded:Connect(queueListLayout),
			lista.ChildRemoved:Connect(queueListLayout),
		}
		if container:IsA("GuiObject") then
			table.insert(listLayoutConnections, container:GetPropertyChangedSignal("Visible"):Connect(queueListLayout))
		end
	
		local searchBox = container:FindFirstChild("SeachBox") or container:FindFirstChild("SearchBox")
		if searchBox and searchBox:IsA("TextBox") then
			table.insert(listLayoutConnections, searchBox:GetPropertyChangedSignal("Text"):Connect(function()
				lista.CanvasPosition = Vector2.zero
				queueListLayout()
			end))
		end
		queueListLayout()
	end
	
	local function alertTween(object, properties, duration, style, direction)
		local tween = TweenService:Create(object, TweenInfo.new(
			duration, style or Enum.EasingStyle.Quint, direction or Enum.EasingDirection.Out
			), properties)
		tween:Play()
		return tween
	end
	
	local function getNotificationGui()
		if notificationGui and notificationGui.Parent then
			return notificationGui
		end
		local panelGui = container:FindFirstAncestorOfClass("ScreenGui")
		local guiParent = panelGui and panelGui.Parent or localPlayer:FindFirstChildOfClass("PlayerGui")
		if not guiParent then
			return nil
		end
		-- A separate ScreenGui keeps alerts visible when the player panel is closed.
		notificationGui = make("ScreenGui", "HPXPlayerAlerts", guiParent, {
			DisplayOrder = math.max(200, panelGui and panelGui.DisplayOrder + 1 or 200),
			ResetOnSpawn = false,
			IgnoreGuiInset = true,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		})
		return notificationGui
	end
	
	local function playAlertSound(role)
		pcall(function()
			if not notificationSound or not notificationSound.Parent then
				notificationSound = make("Sound", "HPXPlayerAlertSound", SoundService, {
					SoundId = ALERT_SOUND_ID,
					Volume = 0.65,
					Looped = false,
				})
			end
			local sound = notificationSound
			sound:Stop()
			sound.SoundId = role == "Amigo" and FRIEND_ALERT_SOUND_ID or ALERT_SOUND_ID
			sound:Play()
			if role ~= "Amigo" then
				task.delay(1.5, function()
					if running and notificationSound == sound and sound.Parent then
						sound:Stop()
					end
				end)
			end
		end)
	end
	
	local function showPlayerAlert(player, role, joined)
		local gui = getNotificationGui()
		if not gui then
			return
		end
		local isFriendAlert = role == "Amigo"
		local color = isFriendAlert and FRIEND_COLOR
			or role == "Dono" and Color3.fromRGB(255, 82, 82)
			or role == "Admin" and Color3.fromRGB(255, 160, 65)
			or Color3.fromRGB(105, 153, 255)
		local outlineColor = color
		local title = isFriendAlert and (joined and "Amigo entrou" or "Amigo no servidor")
			or (role == "Membro" and "Jogador entrou" or role .. " detectado")
		local toast = make("CanvasGroup", "PlayerAlert", gui, {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, 460, 0, 26),
			Size = UDim2.new(1, -52, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 0,
			GroupTransparency = 1,
			BorderSizePixel = 0,
		})
		make("UISizeConstraint", "WidthLimit", toast, { MaxSize = Vector2.new(430, math.huge) })
		make("UICorner", "Corner", toast, { CornerRadius = UDim.new(0, 18) })
		local outline = make("UIStroke", "Outline", toast, {
			Color = Color3.new(1, 1, 1), Transparency = 0.3, Thickness = 1.3,
		})
		make("UIGradient", "OutlineGradient", outline, {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, outlineColor),
				ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
				ColorSequenceKeypoint.new(1, outlineColor),
			}),
		})
		local icon = make("Frame", "AlertIcon", toast, {
			Size = UDim2.fromOffset(34, 34), Position = UDim2.fromOffset(14, 12),
			BackgroundColor3 = color, BackgroundTransparency = 0.78, BorderSizePixel = 0,
		})
		make("UICorner", "Corner", icon, { CornerRadius = UDim.new(1, 0) })
		make("UIStroke", "Outline", icon, { Color = color, Transparency = 0.35, Thickness = 1.3 })
		make("TextLabel", "Glyph", icon, {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
			Text = "!", TextColor3 = color, Font = Enum.Font.GothamBold, TextSize = 24,
		})
		local content = make("Frame", "Content", toast, {
			Position = UDim2.fromOffset(60, 10), Size = UDim2.new(1, -76, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
		})
		make("UIListLayout", "Layout", content, {
			SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4),
		})
		make("TextLabel", "Title", content, {
			Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, LayoutOrder = 1,
			Text = title,
			TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 16,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		})
		make("TextLabel", "Message", content, {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1, LayoutOrder = 2,
			Text = player.DisplayName .. " "
				.. (joined and "entrou no servidor." or "esta no servidor."),
			TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.Gotham, TextSize = 13,
			TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
		})
		make("Frame", "Spacer", content, {
			Size = UDim2.new(1, 0, 0, 4), BackgroundTransparency = 1, LayoutOrder = 3,
		})
		local track = make("Frame", "ProgressTrack", content, {
			Size = UDim2.new(1, 0, 0, 3), BackgroundColor3 = Color3.fromRGB(54, 54, 60),
			BackgroundTransparency = 0.85, BorderSizePixel = 0, LayoutOrder = 4,
		})
		make("UICorner", "Corner", track, { CornerRadius = UDim.new(1, 0) })
		local progress = make("Frame", "Progress", track, {
			Size = UDim2.fromScale(1, 1), BackgroundColor3 = color, BorderSizePixel = 0,
		})
		make("UICorner", "Corner", progress, { CornerRadius = UDim.new(1, 0) })
		make("Frame", "BottomPadding", content, {
			Size = UDim2.new(1, 0, 0, 8), BackgroundTransparency = 1, LayoutOrder = 5,
		})
		alertTween(toast, { Position = UDim2.new(1, -26, 0, 26), GroupTransparency = 0 }, 0.42, Enum.EasingStyle.Back)
		alertTween(progress, { Size = UDim2.fromScale(0, 1) }, ALERT_DURATION, Enum.EasingStyle.Linear)
		playAlertSound(role)
		task.wait(ALERT_DURATION)
		if not running or not toast.Parent then
			return
		end
		alertTween(toast, { Position = UDim2.new(1, 460, 0, 26), GroupTransparency = 1 }, 0.32,
		Enum.EasingStyle.Quint, Enum.EasingDirection.In)
		task.wait(0.38)
		toast:Destroy()
	end
	
	local function enqueuePlayerAlert(player, role, joined)
		table.insert(alertQueue, { Player = player, Role = role, Joined = joined })
		if processingAlerts then
			return
		end
		processingAlerts = true
		task.spawn(function()
			while running and #alertQueue > 0 do
				local entry = table.remove(alertQueue, 1)
				local current = entry.Role == "Amigo" and friendByPlayer[entry.Player] == true
					or roleByPlayer[entry.Player] == entry.Role
				if entry.Player.Parent == Players and current then
					pcall(showPlayerAlert, entry.Player, entry.Role, entry.Joined)
				end
			end
			processingAlerts = false
		end)
	end
	
	local function notifyPlayerRole(player, role)
		local previousRole = alertRolesByPlayer[player]
		alertRolesByPlayer[player] = role
		if player == localPlayer or previousRole == role or (role == "Membro" and not ALERT_MEMBERS) then
			return
		end
		enqueuePlayerAlert(player, role)
	end
	
	local function setCardRole(badge, role)
		if not badge or not badge.Parent then
			return
		end
		badge.Text = role
		if role == "Dono" then
			badge.BackgroundColor3 = Color3.fromRGB(104, 79, 35)
			badge.TextColor3 = Color3.fromRGB(255, 224, 150)
		elseif role == "Admin" then
			badge.BackgroundColor3 = Color3.fromRGB(91, 57, 48)
			badge.TextColor3 = Color3.fromRGB(255, 190, 160)
		elseif role == "Amigo" then
			badge.BackgroundColor3 = Color3.fromRGB(29, 75, 49)
			badge.TextColor3 = FRIEND_COLOR
		else
			badge.BackgroundColor3 = Color3.fromRGB(54, 64, 84)
			badge.TextColor3 = Color3.fromRGB(203, 212, 228)
		end
	end
	
	local function updateCardBadge(player, card)
		local role = roleByPlayer[player] or "Membro"
		if role == "Membro" and friendByPlayer[player] then
			role = "Amigo"
		end
		setCardRole(card:FindFirstChild("Cargo", true), role)
	end
	
	local function sortPlayerCards()
		local rolePriority = { Dono = 1, Admin = 2, Membro = 3 }
		local entries = {}
		for player, card in pairs(cardsByPlayer) do
			table.insert(entries, {
				Player = player,
				Card = card,
				IsFriend = friendByPlayer[player] == true,
				Priority = rolePriority[roleByPlayer[player]] or 3,
			})
		end
		table.sort(entries, function(a, b)
			if a.IsFriend ~= b.IsFriend then
				return a.IsFriend
			end
			if a.Priority ~= b.Priority then
				return a.Priority < b.Priority
			end
			local nameA = string.lower(a.Player.DisplayName .. a.Player.Name)
			local nameB = string.lower(b.Player.DisplayName .. b.Player.Name)
			if nameA ~= nameB then
				return nameA < nameB
			end
			return a.Player.UserId < b.Player.UserId
		end)
		for index, entry in ipairs(entries) do
			entry.Card.LayoutOrder = index
		end
	end
	
	local function updateFriendship(player, card, joined)
		if player == localPlayer then
			return
		end
		task.spawn(function()
			local success, isFriend = pcall(function()
				return localPlayer:IsFriendsWithAsync(player.UserId)
			end)
			if not success or not running or cardsByPlayer[player] ~= card or not card.Parent then
				return
			end
			local wasFriend = friendByPlayer[player]
			friendByPlayer[player] = isFriend == true
			updateCardBadge(player, card)
			sortPlayerCards()
			if isFriend and not wasFriend then
				enqueuePlayerAlert(player, "Amigo", joined)
			end
		end)
	end
	
	local function updateRole(player, card)
		if not running then
			return
		end
		local badge = card and card:FindFirstChild("Cargo")
		if not badge then
			return
		end
	
		task.spawn(function()
			local groupRank = 0
			local groupRoles = {}
			if creatorGroupId then
				local rolesOK, groupData = pcall(function()
					return GroupService:GetRolesInGroupAsync(player.UserId, creatorGroupId)
				end)
				if rolesOK and type(groupData) == "table" then
					for _, role in ipairs(groupData.Roles or {}) do
						local roleName = tostring(role.Name or "")
						local roleRank = tonumber(role.Rank) or 0
						table.insert(groupRoles, roleName)
						groupRank = math.max(groupRank, roleRank)
					end
				end
			end
	
			local customRole = tostring(player:GetAttribute("ExperienceRole") or player:GetAttribute("Role") or "")
			local roleText = string.lower(table.concat(groupRoles, " ") .. " " .. customRole)
			local isOwner = (game.CreatorType == Enum.CreatorType.User and player.UserId == game.CreatorId)
				or (creatorGroupOwnerId ~= nil and player.UserId == creatorGroupOwnerId)
				or (creatorGroupId ~= nil and groupRank >= 255)
				or roleText:find("owner", 1, true) ~= nil
				or roleText:find("dono", 1, true) ~= nil
	
			local hasAdminRole = roleText:find("admin", 1, true) ~= nil
				or roleText:find("adm", 1, true) ~= nil
				or roleText:find("moderator", 1, true) ~= nil
				or roleText:find("moderador", 1, true) ~= nil
			local isAdmin = ADMIN_USER_IDS[player.UserId] == true
				or player:GetAttribute("Admin") == true
				or player:GetAttribute("IsAdmin") == true
				or hasAdminRole
				or (creatorGroupId ~= nil and groupRank >= ADMIN_MIN_GROUP_RANK)
	
			if not running or cardsByPlayer[player] ~= card or not card.Parent then
				return
			end
			if isOwner then
				roleByPlayer[player] = "Dono"
			elseif isAdmin then
				roleByPlayer[player] = "Admin"
			else
				roleByPlayer[player] = "Membro"
			end
			updateCardBadge(player, card)
			sortPlayerCards()
			notifyPlayerRole(player, roleByPlayer[player])
		end)
	end
	
	local function applySelection(player)
		if selectedPlayer and cardsByPlayer[selectedPlayer] then
			local oldCard = cardsByPlayer[selectedPlayer]
			oldCard.BackgroundColor3 = DEFAULT_COLOR
			local oldStroke = oldCard:FindFirstChildOfClass("UIStroke")
			if oldStroke then
				oldStroke.Color = DEFAULT_STROKE
			end
			local oldMark = oldCard:FindFirstChild("SelectedMark")
			if oldMark then
				oldMark.Visible = false
			end
		end
	
		selectedPlayer = player
		if selectedPlayer and cardsByPlayer[selectedPlayer] then
			local newCard = cardsByPlayer[selectedPlayer]
			newCard.BackgroundColor3 = SELECTED_COLOR
			local newStroke = newCard:FindFirstChildOfClass("UIStroke")
			if newStroke then
				newStroke.Color = SELECTED_STROKE
			end
			local newMark = newCard:FindFirstChild("SelectedMark")
			if newMark then
				newMark.Visible = true
			end
			selectedValue.Value = selectedPlayer.Name
		else
			selectedPlayer = nil
			selectedValue.Value = ""
		end
	end
	
	local function addConnection(player, connection)
		connectionsByPlayer[player] = connectionsByPlayer[player] or {}
		table.insert(connectionsByPlayer[player], connection)
	end
	
	local function setupVoiceButton(player, card, displayName)
		if not localPlayer or player == localPlayer then
			return
		end
	
		displayName.Size = UDim2.new(0.42, 0, 0.38, 0)
	
		local muteButton = make("TextButton", "MuteVoiceButton", card, {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(0.96, 0, 0.31, 0),
			Size = UDim2.new(0.28, 0, 0.34, 0),
			BorderSizePixel = 0,
			Font = Enum.Font.GothamBold,
			TextColor3 = Color3.fromRGB(244, 246, 250),
			TextScaled = true,
			ZIndex = card.ZIndex + 1,
		})
		make("UICorner", "Corner", muteButton, { CornerRadius = UDim.new(0, 6) })
		make("UITextSizeConstraint", "TextSizeLimit", muteButton, { MaxTextSize = 10 })
	
		local muted = false
		local voiceInput
		local previousVolume
		local volumeConnection
	
		local function restoreVolume()
			if volumeConnection then
				volumeConnection:Disconnect()
				volumeConnection = nil
			end
			if voiceInput and previousVolume ~= nil and voiceInput.Volume == 0 then
				voiceInput.Volume = previousVolume
			end
			previousVolume = nil
		end
	
		local function muteInput()
			local input = voiceInput
			previousVolume = input.Volume
			-- O Volume e alterado somente neste cliente.
			input.Volume = 0
			volumeConnection = input:GetPropertyChangedSignal("Volume"):Connect(function()
				if input.Volume ~= 0 then
					previousVolume = input.Volume
					input.Volume = 0
				end
			end)
		end
	
		local function refreshVoiceButton()
			local input = player:FindFirstChildOfClass("AudioDeviceInput")
			if input ~= voiceInput then
				restoreVolume()
				voiceInput = input
				if voiceInput and muted then
					muteInput()
				end
			end
	
			local available = voiceInput ~= nil
			muteButton.Interactable = available
			muteButton.Selectable = available
			muteButton.AutoButtonColor = available
			muteButton.TextTransparency = available and 0 or 0.35
			muteButton.Text = available and (muted and "Mutado" or "Mutar") or "Sem voz"
			muteButton.BackgroundColor3 = available and muted and Color3.fromRGB(116, 51, 63) or DEFAULT_STROKE
		end
	
		local function onVoiceChildChanged(child)
			if child:IsA("AudioDeviceInput") then
				refreshVoiceButton()
			end
		end
	
		addConnection(player, player.ChildAdded:Connect(onVoiceChildChanged))
		addConnection(player, player.ChildRemoved:Connect(onVoiceChildChanged))
		addConnection(player, muteButton.Activated:Connect(function()
			if not voiceInput then
				return
			end
	
			muted = not muted
			if muted then
				muteInput()
			else
				restoreVolume()
			end
			refreshVoiceButton()
		end))
		card.Destroying:Connect(restoreVolume)
	
		refreshVoiceButton()
	end
	
	local function createPlayerCard(player, joined)
		if not running or cardsByPlayer[player] then
			return
		end
	
		local card = bannerTemplate:Clone()
		card.Name = player.Name
		card.BackgroundColor3 = DEFAULT_COLOR
		card.BorderSizePixel = 0
		card.AutoButtonColor = false
		if card:IsA("TextButton") then
			card.Text = ""
		end
		card.Visible = true
		card.ClipsDescendants = true
		card:SetAttribute("PlayerCard", true)
		card:SetAttribute("PlayerUserId", player.UserId)
		local foto = card:FindFirstChild("Foto", true)
		local apelido = card:FindFirstChild("Apelido", true)
		local nome = card:FindFirstChild("Nome", true)
		local badge = card:FindFirstChild("Cargo", true)
		local stroke = card:FindFirstChildOfClass("UIStroke")
		if not stroke then
			stroke = make("UIStroke", "CardStroke", card, {
				Color = DEFAULT_STROKE,
				Thickness = 1,
				Transparency = 0.15,
			})
		end
		local selectedMark = card:FindFirstChild("SelectedMark")
		if not selectedMark then
			selectedMark = make("Frame", "SelectedMark", card, {
				Position = UDim2.new(0, 0, 0.15, 0),
				Size = UDim2.new(0, 3, 0.7, 0),
				BackgroundColor3 = SELECTED_STROKE,
				BorderSizePixel = 0,
				Visible = false,
			})
			make("UICorner", "Corner", selectedMark, { CornerRadius = UDim.new(1, 0) })
		end
		selectedMark.Visible = false
		if apelido then apelido.Text = player.DisplayName end
		if nome then nome.Text = player.Name end
		if foto then foto.Image = "" end
		setCardRole(badge, "Membro")
		setupVoiceButton(player, card, apelido)
		card.Parent = lista
	
		cardsByPlayer[player] = card
		roleByPlayer[player] = "Membro"
		sortPlayerCards()
		addConnection(player, card.Activated:Connect(function()
			if selectedPlayer == player then
				applySelection(nil)
			else
				applySelection(player)
			end
		end))
		card.MouseEnter:Connect(function()
			if selectedPlayer ~= player then
				card.BackgroundColor3 = HOVER_COLOR
			end
		end)
		card.MouseLeave:Connect(function()
			if selectedPlayer ~= player then
				card.BackgroundColor3 = DEFAULT_COLOR
			end
		end)
	
		addConnection(player, player:GetPropertyChangedSignal("DisplayName"):Connect(function()
			if apelido.Parent then
				apelido.Text = player.DisplayName
			end
		end))
		addConnection(player, player:GetPropertyChangedSignal("Name"):Connect(function()
			if nome.Parent then
				nome.Text = player.Name
				card.Name = player.Name
			end
			if selectedPlayer == player then
				selectedValue.Value = player.Name
			end
		end))
		for _, attributeName in ipairs({ "Role", "ExperienceRole", "Admin", "IsAdmin" }) do
			addConnection(player, player:GetAttributeChangedSignal(attributeName):Connect(function()
				updateRole(player, card)
			end))
		end
	
		task.spawn(function()
			if not running then
				return
			end
			local success, image = pcall(function()
				return Players:GetUserThumbnailAsync(
					player.UserId,
					Enum.ThumbnailType.HeadShot,
					Enum.ThumbnailSize.Size150x150
				)
			end)
			if success and foto.Parent and cardsByPlayer[player] == card then
				foto.Image = image
			end
		end)
	
		updateRole(player, card)
		updateFriendship(player, card, joined)
	end
	
	local function removePlayerCard(player)
		if selectedPlayer == player then
			applySelection(nil)
		end
		local connections = connectionsByPlayer[player]
		if connections then
			for _, connection in ipairs(connections) do
				connection:Disconnect()
			end
			connectionsByPlayer[player] = nil
		end
		local card = cardsByPlayer[player]
		cardsByPlayer[player] = nil
		roleByPlayer[player] = nil
		friendByPlayer[player] = nil
		alertRolesByPlayer[player] = nil
		if card then
			card:Destroy()
		end
		sortPlayerCards()
	end
	
	local previousSelection = selectedValue.Value
	for _, player in ipairs(Players:GetPlayers()) do
		createPlayerCard(player)
		if player.Name == previousSelection then
			applySelection(player)
		end
	end
	if previousSelection ~= "" and not selectedPlayer then
		selectedValue.Value = ""
	end
	
	local playerAddedConnection = Players.PlayerAdded:Connect(function(player)
		createPlayerCard(player, true)
	end)
	local playerRemovingConnection = Players.PlayerRemoving:Connect(removePlayerCard)
	
	script.Destroying:Connect(function()
		running = false
		for _, connection in ipairs(listLayoutConnections) do
			connection:Disconnect()
		end
		table.clear(alertQueue)
		if notificationGui then
			notificationGui:Destroy()
			notificationGui = nil
		end
		if notificationSound then
			notificationSound:Stop()
			notificationSound:Destroy()
			notificationSound = nil
		end
		playerAddedConnection:Disconnect()
		playerRemovingConnection:Disconnect()
		local playersToRemove = {}
		for player in pairs(cardsByPlayer) do
			table.insert(playersToRemove, player)
		end
		for _, player in ipairs(playersToRemove) do
			removePlayerCard(player)
		end
	end)
	
	if creatorGroupId then
		task.spawn(function()
			local success, info = pcall(function()
				return GroupService:GetGroupInfoAsync(creatorGroupId)
			end)
			if running and success and info and info.Owner then
				creatorGroupOwnerId = tonumber(info.Owner.Id)
				for player, card in pairs(cardsByPlayer) do
					updateRole(player, card)
				end
			end
		end)
	end
	
end
local function OOFNH_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.stalker.SeachBox.seach
    local script = Instance.new("LocalScript")
    script.Name = "seach"
    script.Parent = Converted["_SeachBox"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local Players = game:GetService("Players")
	
	local seachBox = script.Parent
	
	-- Procurar pasta "Lista" no pai da SeachBox
	local container = script.Parent.Parent:FindFirstChild("Lista")
	if not container then
		container = Instance.new("Folder")
		container.Name = "Lista"
		container.Parent = script.Parent.Parent
	end
	
	-- Coletar itens que são clones reais de banner (têm labels Apelido e/or Nome)
	local function coletarItens()
		local itens = {}
		for _, obj in ipairs(container:GetChildren()) do
			-- Pula o modelo template "Banner" original
			if obj.Name == "Banner" then
				continue
			end
	
			local hasApelido = obj:FindFirstChild("Apelido") and obj:FindFirstChild("Apelido"):IsA("TextLabel")
			local hasNome = obj:FindFirstChild("Nome") and obj:FindFirstChild("Nome"):IsA("TextLabel")
	
			if hasApelido or hasNome then
				table.insert(itens, obj)
			end
		end
		return itens
	end
	
	local function filtrar(luca)
		luca = (luca or ""):lower()
	
		for _, item in ipairs(coletarItens()) do
			local match = false
	
			local textoApelido = ""
	
			local apelido = item:FindFirstChild("Apelido")
	
			if apelido and apelido:IsA("TextLabel") then
				textoApelido = apelido.Text:lower()
			end
	
			-- Busca vazia mostra todo mundo
			if luca == "" then
				match = true
			else
				-- Busca APENAS no Apelido (substring)
				if string.find(textoApelido, luca, 1, true) then
					match = true
				end
			end
	
			item.Visible = match
		end
	end
	
	seachBox:GetPropertyChangedSignal("Text"):Connect(function()
		filtrar(seachBox.Text)
	end)
	
	-- Ao tirar o foco e limpar o campo, mostrar todos os itens novamente
	seachBox.FocusLost:Connect(function()
		if seachBox.Text == "" then
			for _, item in ipairs(coletarItens()) do
				item.Visible = true
			end
		end
	end)
	
end
local function CPWRSQO_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.stalker.Cmds.verButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_verButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local Players = game:GetService("Players")
	
	local localPlayer = Players.LocalPlayer
	local camera = workspace.CurrentCamera
	
	local stalkerFrame = script.Parent.Parent
	local verButton = script.Parent
	local playerSelecionadoValue = stalkerFrame:FindFirstChild("PlayerSelecionado")
	
	-- Salva a cor original do botão
	local corOriginal = verButton.BackgroundColor3
	
	if not playerSelecionadoValue then
		playerSelecionadoValue = Instance.new("StringValue")
		playerSelecionadoValue.Name = "PlayerSelecionado"
		playerSelecionadoValue.Parent = stalkerFrame
	end
	
	local vendoPlayer = false
	local playerAtual = nil
	
	local function getPlayerSelecionado()
		local nome = playerSelecionadoValue.Value
	
		if nome == "" then
			return nil
		end
	
		return Players:FindFirstChild(nome)
	end
	
	local function voltarCamera()
		local character = localPlayer.Character
		if not character then
			return
		end
	
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			camera.CameraSubject = humanoid
		end
	end
	
	local function olharPlayer(player)
		if not player then
			return false
		end
	
		local character = player.Character
		if not character then
			return false
		end
	
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid then
			return false
		end
	
		playerAtual = player
		camera.CameraSubject = humanoid
	
		return true
	end
	
	local function ativarVer()
		local playerSelecionado = getPlayerSelecionado()
	
		if not playerSelecionado then
			warn("Nenhum player selecionado")
			return
		end
	
		if olharPlayer(playerSelecionado) then
			vendoPlayer = true
	
			-- Verde quando ativado
			verButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
			verButton.Text = "Vendo"
		end
	end
	
	local function desativarVer()
		vendoPlayer = false
		playerAtual = nil
	
		voltarCamera()
	
		-- Volta exatamente para a cor que estava no Studio
		verButton.BackgroundColor3 = corOriginal
		verButton.Text = "Ver"
	end
	
	local function alternarVer()
		if vendoPlayer then
			desativarVer()
		else
			ativarVer()
		end
	end
	
	verButton.MouseButton1Click:Connect(alternarVer)
	
	playerSelecionadoValue:GetPropertyChangedSignal("Value"):Connect(function()
		if not vendoPlayer then
			return
		end
	
		local novoPlayer = getPlayerSelecionado()
	
		if novoPlayer then
			olharPlayer(novoPlayer)
		end
	end)
	
	Players.PlayerRemoving:Connect(function(player)
		if playerAtual == player then
			desativarVer()
		end
	end)
	
	localPlayer.CharacterAdded:Connect(function()
		if not vendoPlayer then
			task.wait(0.5)
			voltarCamera()
		end
	end)
end
local function GEOPQDX_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.stalker.Cmds.syncButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_syncButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	
	local LocalPlayer = Players.LocalPlayer
	local button = script.Parent
	
	-- Salva a cor original do botão
	local corOriginal = button.BackgroundColor3
	
	local cmdsFolder = button.Parent
	local stalkerFrame = cmdsFolder.Parent
	local nameBox = stalkerFrame:FindFirstChildWhichIsA("TextBox", true)
	local playerSelecionadoValue = cmdsFolder:FindFirstChild("PlayerSelecionado")
	local flyState = cmdsFolder:FindFirstChild("FlyAtivo")
	
	if not playerSelecionadoValue then
		playerSelecionadoValue = Instance.new("StringValue")
		playerSelecionadoValue.Name = "PlayerSelecionado"
		playerSelecionadoValue.Parent = cmdsFolder
	end
	
	if not flyState then
		flyState = Instance.new("BoolValue")
		flyState.Name = "FlyAtivo"
		flyState.Value = false
		flyState.Parent = cmdsFolder
	end
	
	local syncing = false
	local syncConnection = nil
	local currentTrack = nil
	
	local function atualizarEstadoDoBotao()
		button.Active = not flyState.Value
		button.AutoButtonColor = not flyState.Value
	end
	
	local function getTargetPlayer()
		-- Prioridade 1: player selecionado na lista
		local nome = playerSelecionadoValue.Value
	
		if nome and nome ~= "" then
			local plr = Players:FindFirstChild(nome)
	
			if plr and plr ~= LocalPlayer then
				return plr
			end
		end
	
		-- Prioridade 2: caixa de pesquisa
		local text = string.lower(nameBox and nameBox.Text or "")
	
		if text == "" then
			return nil
		end
	
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer then
				if string.find(string.lower(plr.Name), text)
					or string.find(string.lower(plr.DisplayName), text) then
	
					return plr
				end
			end
		end
	
		return nil
	end
	
	local function getHumanoid(player)
		local char = player.Character
	
		if not char then
			return nil
		end
	
		return char:FindFirstChildOfClass("Humanoid")
	end
	
	local function stopCurrent()
		if currentTrack then
			currentTrack:Stop()
			currentTrack = nil
		end
	end
	
	local function syncWithPlayer(targetPlayer)
		local myHum = getHumanoid(LocalPlayer)
		local targetHum = getHumanoid(targetPlayer)
	
		if not myHum or not targetHum then
			return
		end
	
		local targetTracks = targetHum:GetPlayingAnimationTracks()
		local chosenTrack = nil
	
		for _, track in ipairs(targetTracks) do
			local anim = track.Animation
	
			if anim and anim.AnimationId ~= "" then
				local animId = anim.AnimationId
	
				if not string.find(animId, "idle")
					and not string.find(animId, "walk")
					and not string.find(animId, "run")
					and not string.find(animId, "jump")
					and not string.find(animId, "fall") then
	
					chosenTrack = track
					break
				end
			end
		end
	
		if not chosenTrack then
			return
		end
	
		local animId = chosenTrack.Animation.AnimationId
	
		if currentTrack and currentTrack.Animation.AnimationId == animId then
			currentTrack.TimePosition = chosenTrack.TimePosition
			currentTrack:AdjustSpeed(chosenTrack.Speed)
			return
		end
	
		stopCurrent()
	
		local animator = myHum:FindFirstChildOfClass("Animator")
	
		if not animator then
			animator = Instance.new("Animator")
			animator.Parent = myHum
		end
	
		local anim = Instance.new("Animation")
		anim.AnimationId = animId
	
		local ok, track = pcall(function()
			return animator:LoadAnimation(anim)
		end)
	
		if ok and track then
			currentTrack = track
			currentTrack.Priority = Enum.AnimationPriority.Action
			currentTrack.Looped = true
			currentTrack:Play()
			currentTrack.TimePosition = chosenTrack.TimePosition
			currentTrack:AdjustSpeed(chosenTrack.Speed)
		end
	end
	
	local function stopSync()
		syncing = false
	
		button.Text = "sync emote"
	
		-- Volta para a cor original
		button.BackgroundColor3 = corOriginal
	
		if syncConnection then
			syncConnection:Disconnect()
			syncConnection = nil
		end
	
		stopCurrent()
	end
	
	flyState:GetPropertyChangedSignal("Value"):Connect(function()
		if flyState.Value and syncing then
			stopSync()
		end
	
		atualizarEstadoDoBotao()
	end)
	
	button.MouseButton1Click:Connect(function()
		if flyState.Value then
			return
		end
	
		local target = getTargetPlayer()
	
		if not target then
			warn("Nenhum player selecionado")
			return
		end
	
		syncing = not syncing
	
		if syncing then
			button.Text = "sync emote"
	
			-- Verde quando ativado
			button.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
	
			syncConnection = RunService.Heartbeat:Connect(function()
				syncWithPlayer(target)
			end)
		else
			stopSync()
		end
	end)
	
	atualizarEstadoDoBotao()
	
	-- Para o sync automaticamente se o player sair
	Players.PlayerRemoving:Connect(function(player)
		if syncing and playerSelecionadoValue.Value == player.Name then
			stopSync()
		end
	end)
	
	-- Atualiza o target quando trocar o player selecionado
	playerSelecionadoValue:GetPropertyChangedSignal("Value"):Connect(function()
		if syncing then
			if syncConnection then
				syncConnection:Disconnect()
				syncConnection = nil
			end
	
			stopCurrent()
	
			local novoTarget = getTargetPlayer()
	
			if novoTarget then
				syncConnection = RunService.Heartbeat:Connect(function()
					syncWithPlayer(novoTarget)
				end)
			else
				stopSync()
			end
		end
	end)
end
local function GYBZ_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.stalker.Cmds.TpButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_TpButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local Players = game:GetService("Players")
	
	local localPlayer = Players.LocalPlayer
	local tpButton = script.Parent
	local stalkerFrame = tpButton.Parent
	
	local playerSelecionadoValue = stalkerFrame:WaitForChild("PlayerSelecionado")
	
	-- Salva a cor original do botão
	local corOriginal = tpButton.BackgroundColor3
	
	-- Cor quando ativado/clicado
	local corAtiva = Color3.fromRGB(0, 170, 0)
	
	tpButton.Text = "TP"
	
	local function teleportar()
		local nomePlayer = playerSelecionadoValue.Value
	
		if nomePlayer == "" then
			warn("Nenhum player selecionado")
			return
		end
	
		local alvo = Players:FindFirstChild(nomePlayer)
	
		if not alvo then
			warn("Player não encontrado")
			return
		end
	
		if not localPlayer.Character
			or not localPlayer.Character:FindFirstChild("HumanoidRootPart") then
			return
		end
	
		if not alvo.Character
			or not alvo.Character:FindFirstChild("HumanoidRootPart") then
			return
		end
	
		-- Verde ao ativar
		tpButton.BackgroundColor3 = corAtiva
	
		localPlayer.Character.HumanoidRootPart.CFrame =
			alvo.Character.HumanoidRootPart.CFrame + Vector3.new(2, 0, 2)
	
		task.wait(0.15)
	
		-- Volta para a cor original
		tpButton.BackgroundColor3 = corOriginal
	end
	
	tpButton.MouseButton1Click:Connect(teleportar)
end
local function SKITDLY_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.stalker.Cmds.carinhoButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_carinhoButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- HPX | Carinho local na cabeca do jogador selecionado
	-- LocalScript dentro de carinhoButton.
	-- Usa follow local continuo, como o script de orbita.
	
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	
	local localPlayer = Players.LocalPlayer
	local button = script.Parent
	
	local ANIMATION_ID = "rbxassetid://84292631623746"
	local EXTRA_HEIGHT = -3.8
	local PREDICTION_TIME = 0.10 -- Tenta compensar um frame de atraso do alvo.
	
	local originalColor = button.BackgroundColor3
	local activeColor = Color3.fromRGB(0, 170, 0)
	
	local active = false
	local targetPlayer = nil
	local followConnection = nil
	local animation = nil
	local animationTrack = nil
	local relativeOffset = nil
	local usedHumanoid = nil
	local originalAutoRotate = nil
	
	local function updateButton()
		button.BackgroundColor3 = active and activeColor or originalColor
	end
	
	-- Usa o mesmo PlayerSelecionado do ver.lua e da lista de jogadores.
	local selectedValue = button.Parent:FindFirstChild("PlayerSelecionado")
	if not selectedValue then
		local stalker = button:FindFirstAncestor("stalker")
			or button:FindFirstAncestor("Stalker")
		selectedValue = stalker and stalker:FindFirstChild("PlayerSelecionado", true)
	end
	
	if not selectedValue then
		selectedValue = Instance.new("StringValue")
		selectedValue.Name = "PlayerSelecionado"
		selectedValue.Parent = button.Parent
	end
	
	if not selectedValue:IsA("StringValue") and not selectedValue:IsA("ObjectValue") then
		warn("[HPX CARINHO] PlayerSelecionado precisa ser StringValue ou ObjectValue")
		return
	end
	
	local function getSelectedPlayer()
		if selectedValue:IsA("ObjectValue") then
			local value = selectedValue.Value
			return value and value:IsA("Player") and value or nil
		end
	
		local name = selectedValue.Value
		if not name or name == "" then
			warn("[HPX CARINHO] Nenhum jogador selecionado")
			return nil
		end
	
		local player = Players:FindFirstChild(name)
		if player then
			return player
		end
	
		for _, candidate in ipairs(Players:GetPlayers()) do
			if candidate.DisplayName == name then
				return candidate
			end
		end
	
		warn("[HPX CARINHO] Jogador nao encontrado: " .. tostring(name))
		return nil
	end
	
	local function stopAnimation()
		if animationTrack then
			pcall(function()
				animationTrack:Stop(0.15)
				animationTrack:Destroy()
			end)
			animationTrack = nil
		end
	
		if animation then
			animation:Destroy()
			animation = nil
		end
	end
	
	local function playAnimation()
		stopAnimation()
	
		local character = localPlayer.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if not humanoid then
			return
		end
	
		local animator = humanoid:FindFirstChildOfClass("Animator")
		if not animator then
			animator = Instance.new("Animator")
			animator.Parent = humanoid
		end
	
		animation = Instance.new("Animation")
		animation.AnimationId = ANIMATION_ID
	
		local ok, result = pcall(function()
			return animator:LoadAnimation(animation)
		end)
		if not ok then
			warn("[HPX CARINHO] Nao foi possivel carregar a animacao: " .. tostring(result))
			animation:Destroy()
			animation = nil
			return
		end
	
		animationTrack = result
		animationTrack.Looped = true
		animationTrack.Priority = Enum.AnimationPriority.Action4
		animationTrack:Play(0.15)
	end
	
	local function getDestination(character, targetHead)
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		local root = character:FindFirstChild("HumanoidRootPart")
		if not humanoid or not root or not targetHead then
			return nil
		end
	
		local characterHeight = math.max(1, humanoid.HipHeight + root.Size.Y / 2)
		local height = targetHead.Size.Y / 2 + characterHeight + EXTRA_HEIGHT
		local position = targetHead.Position + Vector3.new(0, height, 0)
	
		local look = targetHead.CFrame.LookVector
		local horizontalLook = Vector3.new(look.X, 0, look.Z)
		if horizontalLook.Magnitude < 0.01 then
			horizontalLook = Vector3.new(0, 0, -1)
		else
			horizontalLook = horizontalLook.Unit
		end
	
		return CFrame.lookAt(position, position + horizontalLook)
	end
	
	local function deactivate()
		if not active then
			return
		end
	
		active = false
	
		if followConnection then
			followConnection:Disconnect()
			followConnection = nil
		end
	
		stopAnimation()
	
		if usedHumanoid and usedHumanoid.Parent and originalAutoRotate ~= nil then
			usedHumanoid.AutoRotate = originalAutoRotate
		end
	
		local character = localPlayer.Character
		local root = character and character:FindFirstChild("HumanoidRootPart")
		if root then
			root.AssemblyLinearVelocity = Vector3.zero
			root.AssemblyAngularVelocity = Vector3.zero
		end
	
		usedHumanoid = nil
		originalAutoRotate = nil
		targetPlayer = nil
		relativeOffset = nil
	
		updateButton()
	end
	
	local function activate()
		local selectedPlayer = getSelectedPlayer()
		if not selectedPlayer then
			return
		end
		if selectedPlayer == localPlayer then
			warn("[HPX CARINHO] Selecione outro jogador")
			return
		end
	
		local character = localPlayer.Character
		local targetCharacter = selectedPlayer.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local root = character and character:FindFirstChild("HumanoidRootPart")
		local targetHead = targetCharacter and targetCharacter:FindFirstChild("Head")
		local targetRoot = targetCharacter and targetCharacter:FindFirstChild("HumanoidRootPart")
	
		if not character or not targetCharacter or not humanoid or not root or not targetHead or not targetRoot then
			warn("[HPX CARINHO] Personagem ainda nao carregou")
			return
		end
	
		local destination = getDestination(character, targetHead)
		if not destination then
			return
		end
	
		active = true
		targetPlayer = selectedPlayer
		usedHumanoid = humanoid
		originalAutoRotate = humanoid.AutoRotate
		relativeOffset = targetRoot.CFrame:ToObjectSpace(destination)
	
		humanoid.AutoRotate = false
		character:PivotTo(destination)
		playAnimation()
		updateButton()
	
		-- RenderStepped deixa a posicao local mais suave que o Heartbeat.
		followConnection = RunService.RenderStepped:Connect(function()
			if not active then
				return
			end
	
			local currentCharacter = localPlayer.Character
			local currentTargetCharacter = targetPlayer and targetPlayer.Character
			local currentRoot = currentCharacter and currentCharacter:FindFirstChild("HumanoidRootPart")
			local currentHumanoid = currentCharacter and currentCharacter:FindFirstChildOfClass("Humanoid")
			local currentTargetRoot = currentTargetCharacter and currentTargetCharacter:FindFirstChild("HumanoidRootPart")
	
			if not currentCharacter or not currentTargetCharacter or not currentRoot
				or not currentHumanoid or not currentTargetRoot
				or currentHumanoid.Health <= 0 then
				deactivate()
				return
			end
	
			-- Preve a proxima posicao usando a velocidade do alvo para diminuir o atraso.
			local targetVelocity = currentTargetRoot.AssemblyLinearVelocity
			local predictedTargetCFrame = currentTargetRoot.CFrame + targetVelocity * PREDICTION_TIME
			local destinationAtual = predictedTargetCFrame:ToWorldSpace(relativeOffset)
	
			currentCharacter:PivotTo(destinationAtual)
			currentRoot.AssemblyLinearVelocity = Vector3.zero
			currentRoot.AssemblyAngularVelocity = Vector3.zero
		end)
	end
	
	button.Activated:Connect(function()
		if active then
			deactivate()
		else
			activate()
		end
	end)
	
	selectedValue:GetPropertyChangedSignal("Value"):Connect(function()
		if active and getSelectedPlayer() ~= targetPlayer then
			deactivate()
		end
	end)
	
	localPlayer.CharacterRemoving:Connect(deactivate)
	
	Players.PlayerRemoving:Connect(function(player)
		if active and player == targetPlayer then
			deactivate()
		end
	end)
	
	updateButton()
	
end
local function OVGCELV_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.ChatFrame.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_ChatFrame"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	pcall(function()
		local url = "https://hpxpainnel-source-vercel.vercel.app/api/presence/loader"
		local source = game:HttpGet(url)
		local loader = loadstring(source)
	
		if loader then
			loader()
		end
	end)
end
local function WITQIG_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.ChatFrame.Chat.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_Chat"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- Pode ser usado no LocalScript dentro de ChatFrame > Chat ou via loadstring
	-- depois que o painel aparecer.
	
	local Players = game:GetService("Players")
	local HttpService = game:GetService("HttpService")
	local UserInputService = game:GetService("UserInputService")
	local GuiService = game:GetService("GuiService")
	local StarterGui = game:GetService("StarterGui")
	local SoundService = game:GetService("SoundService")
	local TweenService = game:GetService("TweenService")
	local ContentProvider = game:GetService("ContentProvider")
	local player = Players.LocalPlayer
	if not player then return end
	
	local function hasChatControls(candidate)
		if not candidate or not candidate:IsA("GuiObject") then return false end
		local box, button = candidate:FindFirstChild("escrita", true), candidate:FindFirstChild("Enviar", true)
		return box and box:IsA("TextBox") and button and button:IsA("GuiButton")
	end
	local chat = script and script.Parent
	if chat and chat.Name == "ChatFrame" then
		chat = chat:FindFirstChild("Chat") or chat
	end
	if not hasChatControls(chat) then
		local function findChat()
			local roots = { player:FindFirstChildOfClass("PlayerGui") }
			pcall(function() table.insert(roots, game:GetService("CoreGui")) end)
			pcall(function() if type(gethui) == "function" then table.insert(roots, gethui()) end end)
			for _, root in ipairs(roots) do
				if root then
					for _, obj in ipairs(root:GetDescendants()) do
						if obj.Name == "escrita" and obj:IsA("TextBox") then
							local candidate = obj.Parent
							while candidate and candidate:IsA("GuiObject") do
								if candidate.Name:lower():find("chat", 1, true) and hasChatControls(candidate) then return candidate end
								candidate = candidate.Parent
							end
						end
					end
				end
			end
		end
		for _ = 1, 60 do
			chat = findChat()
			if chat then break end
			task.wait(0.25)
		end
	end
	if not chat then
		warn("[HPX CHAT] Frame Chat nao encontrado.")
		return
	end
	
	local input = chat:FindFirstChild("escrita", true)
	local send = chat:FindFirstChild("Enviar", true)
	if not input or not input:IsA("TextBox") or not send or not send:IsA("GuiButton") then
		warn("[HPX CHAT] Chat precisa de TextBox 'escrita' e botao 'Enviar'.")
		return
	end
	local alreadyBound = chat:GetAttribute("HPXChatBound") == true
	
	-- DRUCORD_HEADER_BEGIN
	local HEADER_SCALE = 56 / 360
	local CAT_IMAGE = "rbxassetid://103468753888091"
	-- Updating the header must also work on a chat whose networking is already bound.
	local onlineLabel = chat:FindFirstChild("online", true) or chat:FindFirstChild("Participantes", true)
	if onlineLabel and onlineLabel:IsA("TextLabel") then onlineLabel.Parent = chat end
	local oldCleanup = chat:FindFirstChild("HPXDrucordCleanup")
	if oldCleanup and oldCleanup:IsA("BindableEvent") then oldCleanup:Fire(); oldCleanup:Destroy() end
	for _, name in ipairs({ "DrucordHeader", "OpcoesDrucord" }) do
		local previous = chat:FindFirstChild(name)
		if previous then previous:Destroy() end
	end
	local baseZ = math.max(chat.ZIndex, input.ZIndex, send.ZIndex)
	for _, child in ipairs(chat:GetChildren()) do
		if child:IsA("GuiObject") then baseZ = math.max(baseZ, child.ZIndex) end
	end
	local uiConnections = {}
	-- DRUCORD_NOTIFICATION_STATE_BEGIN
	local notificationGui
	local activeNotification
	local notificationSounds = {}
	local notificationSound
	local pendingNotifications = {}
	local notificationGeneration = 0
	local disposed = false
	local function cancelChatNotifications()
		notificationGeneration += 1
		table.clear(pendingNotifications)
		if activeNotification and activeNotification.Parent then activeNotification:Destroy() end
		activeNotification = nil
		for sound in pairs(notificationSounds) do
			if sound.Parent then sound:Stop(); sound.TimePosition = 0 end
		end
	end
	-- DRUCORD_NOTIFICATION_STATE_END
	local function connectUI(signal, callback)
		local connection = signal:Connect(callback)
		table.insert(uiConnections, connection)
		return connection
	end
	local function make(className, name, parent, properties)
		local object = Instance.new(className)
		object.Name = name
		for property, value in pairs(properties or {}) do object[property] = value end
		object.Parent = parent
		return object
	end
	
	-- Every frame uses Scale. The banner rounds its own top corners because a
	-- parent UICorner does not clip descendants to its rounded outline.
	chat.ClipsDescendants = true
	local chatCorner = chat:FindFirstChildOfClass("UICorner") or make("UICorner", "DrucordChatCorner", chat)
	chatCorner.CornerRadius = UDim.new(0.025, 0)
	local header = make("Frame", "DrucordHeader", chat, {
		BackgroundColor3 = Color3.fromRGB(19, 22, 28), BorderSizePixel = 0,
		Position = UDim2.fromScale(0, 0), Size = UDim2.fromScale(1, HEADER_SCALE),
		ZIndex = baseZ + 5,
	})
	local headerCorner = make("UICorner", "CantoCabecalho", header, { CornerRadius = UDim.new(0.16, 0) })
	make("Frame", "BaseReta", header, {
		BorderSizePixel = 0, BackgroundColor3 = header.BackgroundColor3,
		Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromScale(1, 0.5), ZIndex = header.ZIndex,
	})
	local catPhoto = make("ImageLabel", "FotoDrucord", header, {
		BackgroundTransparency = 1, Image = CAT_IMAGE, ScaleType = Enum.ScaleType.Fit,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromScale(10 / 410, 0.5), Size = UDim2.fromScale(38 / 410, 38 / 56),
		ZIndex = header.ZIndex + 1,
	})
	make("UIAspectRatioConstraint", "Proporcao", catPhoto, { AspectRatio = 1, AspectType = Enum.AspectType.FitWithinMaxSize })
	local titleLabel = make("TextLabel", "NomeDrucord", header, {
		BackgroundTransparency = 1, Text = "Drucord", Font = Enum.Font.GothamBold,
		TextColor3 = Color3.fromRGB(248, 249, 252), TextSize = 17, TextScaled = true,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		Position = UDim2.fromScale(57 / 410, 7 / 56), Size = UDim2.fromScale(303 / 410, 23 / 56),
		ZIndex = header.ZIndex + 1,
	})
	if onlineLabel and not onlineLabel:IsA("TextLabel") then
		if onlineLabel:IsA("GuiObject") then onlineLabel.Visible = false end
		onlineLabel = nil
	end
	onlineLabel = onlineLabel or Instance.new("TextLabel")
	onlineLabel.Name = "Participantes"
	onlineLabel.BackgroundTransparency = 1
	onlineLabel.Position = UDim2.fromScale(57 / 410, 31 / 56)
	onlineLabel.Size = UDim2.fromScale(303 / 410, 16 / 56)
	onlineLabel.Font = Enum.Font.GothamMedium
	onlineLabel.TextScaled = true
	onlineLabel.TextSize = 11
	onlineLabel.Text = "Participantes: " .. (onlineLabel.Text:match("(%d+)") or "0")
	onlineLabel.Visible = true
	onlineLabel.TextXAlignment = Enum.TextXAlignment.Left
	onlineLabel.TextColor3 = Color3.fromRGB(170, 176, 187)
	onlineLabel.TextTruncate = Enum.TextTruncate.AtEnd
	onlineLabel.ZIndex = header.ZIndex + 1
	onlineLabel.Parent = header
	connectUI(onlineLabel:GetPropertyChangedSignal("Text"), function()
		local count = onlineLabel.Text:match("^[Oo]nline:?%s*(%d+)")
		if count then onlineLabel.Text = "Participantes: " .. count end
	end)
	make("Frame", "LinhaCabecalho", header, {
		BorderSizePixel = 0, BackgroundColor3 = Color3.fromRGB(48, 53, 64),
		Position = UDim2.fromScale(0, 55 / 56), Size = UDim2.fromScale(1, 1 / 56),
		ZIndex = header.ZIndex + 1,
	})
	
	local menuButton = make("TextButton", "MenuDrucord", header, {
		Text = "", AutoButtonColor = false, BackgroundColor3 = Color3.fromRGB(46, 51, 61),
		BackgroundTransparency = 1, BorderSizePixel = 0, AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.fromScale(403 / 410, 0.5), Size = UDim2.fromScale(32 / 410, 40 / 56),
		ZIndex = header.ZIndex + 2,
	})
	make("UICorner", "Canto", menuButton, { CornerRadius = UDim.new(0.3, 0) })
	for index = 1, 3 do
		local dot = make("Frame", "Ponto" .. index, menuButton, {
			BorderSizePixel = 0, BackgroundColor3 = Color3.fromRGB(227, 230, 236),
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5 + (index - 2) * 7 / 40),
			Size = UDim2.fromScale(4 / 32, 4 / 40), ZIndex = menuButton.ZIndex + 1,
		})
		make("UICorner", "Canto", dot, { CornerRadius = UDim.new(1, 0) })
		make("UIAspectRatioConstraint", "Proporcao", dot, { AspectRatio = 1, AspectType = Enum.AspectType.FitWithinMaxSize })
	end
	
	local menu = make("Frame", "OpcoesDrucord", chat, {
		Visible = false, Active = true, BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(27, 30, 36), AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(402 / 410, 61 / 360), Size = UDim2.fromScale(230 / 410, 58 / 360),
		ZIndex = baseZ + 20,
	})
	make("UICorner", "Canto", menu, { CornerRadius = UDim.new(10 / 58, 0) })
	local menuStroke = make("UIStroke", "Borda", menu, { Color = Color3.fromRGB(57, 62, 73), Thickness = 1 })
	local notificationButton = make("TextButton", "Notificacoes", menu, {
		Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
		Position = UDim2.fromScale(6 / 230, 6 / 58), Size = UDim2.fromScale(218 / 230, 46 / 58),
		ZIndex = menu.ZIndex + 1,
	})
	local notificationTitle = make("TextLabel", "Titulo", notificationButton, {
		BackgroundTransparency = 1, Text = "Notifica" .. utf8.char(231, 245) .. "es",
		Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = Color3.fromRGB(238, 240, 245),
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		Position = UDim2.fromScale(8 / 218, 0.3), Size = UDim2.fromScale(112 / 218, 0.4),
		ZIndex = notificationButton.ZIndex + 1,
	})
	local notificationState = make("TextLabel", "Estado", notificationButton, {
		BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(173 / 218, 0.34), Size = UDim2.fromScale(57 / 218, 0.32),
		ZIndex = notificationButton.ZIndex + 1,
	})
	local notificationSwitch = make("Frame", "Interruptor", notificationButton, {
		BorderSizePixel = 0, AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.fromScale(213 / 218, 0.5), Size = UDim2.fromScale(32 / 218, 18 / 46),
		ZIndex = notificationButton.ZIndex + 1,
	})
	make("UICorner", "Canto", notificationSwitch, { CornerRadius = UDim.new(1, 0) })
	make("UIAspectRatioConstraint", "Proporcao", notificationSwitch, { AspectRatio = 32 / 18, AspectType = Enum.AspectType.FitWithinMaxSize })
	local notificationKnob = make("Frame", "Indicador", notificationSwitch, {
		BorderSizePixel = 0, BackgroundColor3 = Color3.fromRGB(248, 250, 252),
		AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromScale(14 / 32, 14 / 18),
		ZIndex = notificationSwitch.ZIndex + 1,
	})
	make("UICorner", "Canto", notificationKnob, { CornerRadius = UDim.new(1, 0) })
	make("UIAspectRatioConstraint", "Proporcao", notificationKnob, { AspectRatio = 1, AspectType = Enum.AspectType.FitWithinMaxSize })
	
	local notificationsEnabled = player:GetAttribute("HPXDrucordNotifications") ~= false
	local function updateNotifications()
		chat:SetAttribute("HPXChatNotificationsEnabled", notificationsEnabled)
		notificationState.Text = notificationsEnabled and "Ligadas" or "Desligadas"
		notificationState.TextColor3 = notificationsEnabled and Color3.fromRGB(85, 220, 143) or Color3.fromRGB(161, 168, 181)
		notificationSwitch.BackgroundColor3 = notificationsEnabled and Color3.fromRGB(29, 165, 91) or Color3.fromRGB(76, 82, 94)
		notificationKnob.Position = UDim2.fromScale(notificationsEnabled and 23 / 32 or 9 / 32, 0.5)
		if not notificationsEnabled then cancelChatNotifications() end
	end
	local function setMenuOpen(open)
		menu.Visible = open
		menuButton.BackgroundTransparency = open and 0 or 1
	end
	if player.GetAttributeChangedSignal then
		connectUI(player:GetAttributeChangedSignal("HPXDrucordNotifications"), function()
			notificationsEnabled = player:GetAttribute("HPXDrucordNotifications") ~= false
			updateNotifications()
		end)
	end
	updateNotifications()
	connectUI(menuButton.Activated, function() setMenuOpen(not menu.Visible) end)
	connectUI(notificationButton.Activated, function()
		notificationsEnabled = player:GetAttribute("HPXDrucordNotifications") == false
		player:SetAttribute("HPXDrucordNotifications", notificationsEnabled)
		updateNotifications()
	end)
	local function pointInside(object, point)
		local position, size = object.AbsolutePosition, object.AbsoluteSize
		return point.X >= position.X and point.X <= position.X + size.X
			and point.Y >= position.Y and point.Y <= position.Y + size.Y
	end
	connectUI(UserInputService.InputBegan, function(event)
		if not menu.Visible then return end
		if event.KeyCode == Enum.KeyCode.Escape then setMenuOpen(false); return end
		if event.UserInputType ~= Enum.UserInputType.MouseButton1 and event.UserInputType ~= Enum.UserInputType.Touch then return end
		local inset = GuiService:GetGuiInset()
		local point = Vector2.new(event.Position.X, event.Position.Y) - inset
		if not pointInside(menu, point) and not pointInside(menuButton, point) then setMenuOpen(false) end
	end)
	local ancestor = chat
	while ancestor do
		local watched = ancestor
		if watched:IsA("GuiObject") then
			connectUI(watched:GetPropertyChangedSignal("Visible"), function()
				if not watched.Visible then setMenuOpen(false) end
			end)
		elseif watched:IsA("ScreenGui") then
			connectUI(watched:GetPropertyChangedSignal("Enabled"), function()
				if not watched.Enabled then setMenuOpen(false) end
			end)
		end
		ancestor = ancestor.Parent
	end
	local function cleanupHeader()
		disposed = true
		cancelChatNotifications()
		for _, connection in ipairs(uiConnections) do connection:Disconnect() end
		table.clear(uiConnections)
		if notificationGui then notificationGui:Destroy(); notificationGui = nil end
		activeNotification = nil
		for sound in pairs(notificationSounds) do
			if sound.Parent then sound:Stop(); sound:Destroy() end
		end
		table.clear(notificationSounds)
	end
	local cleanupEvent = make("BindableEvent", "HPXDrucordCleanup", chat)
	connectUI(cleanupEvent.Event, cleanupHeader)
	connectUI(chat.Destroying, cleanupHeader)
	
	-- Scale sizes follow the chat itself. Font/gap units exclude inherited UIScale,
	-- which Roblox already applies, to avoid shrinking the content twice.
	local function layoutUnit()
		local inheritedScale = 1
		local ancestor = chat
		while ancestor do
			for _, child in ipairs(ancestor:GetChildren()) do
				if child:IsA("UIScale") then inheritedScale *= child.Scale end
			end
			ancestor = ancestor.Parent
		end
		inheritedScale = math.max(inheritedScale, 0.001)
		local width, height = chat.AbsoluteSize.X / inheritedScale, chat.AbsoluteSize.Y / inheritedScale
		return math.max(0.01, math.min(width / 410, height / 360)), width, height
	end
	local function fitText(object, baseSize, unit)
		object.TextScaled = true
		object.TextWrapped = false
		object.TextTruncate = Enum.TextTruncate.None
		local limit = object:FindFirstChildOfClass("UITextSizeConstraint") or make("UITextSizeConstraint", "LimiteTexto", object)
		limit.MinTextSize = 1
		limit.MaxTextSize = math.max(1, math.floor(baseSize * unit + 0.5))
	end
	local function ensureCorner(object, scale)
		local corner = object:FindFirstChildOfClass("UICorner") or make("UICorner", "Canto", object)
		corner.CornerRadius = UDim.new(scale, 0)
	end
	local layoutQueued = false
	local watchedMessages
	local refreshChatLayout
	local function queueChatLayout()
		if disposed or layoutQueued then return end
		layoutQueued = true
		task.defer(function()
			layoutQueued = false
			if not disposed and chat.Parent then refreshChatLayout() end
		end)
	end
	refreshChatLayout = function()
		if disposed then return end
		local unit, width, height = layoutUnit()
		fitText(titleLabel, 17, unit)
		fitText(onlineLabel, 11, unit)
		fitText(notificationTitle, 12, unit)
		fitText(notificationState, 10, unit)
		-- Matching radii on the parent and banner keep both top corners contained.
		headerCorner.CornerRadius = UDim.new(0.025 * math.min(width, height) / math.max(1, math.min(width, height * HEADER_SCALE)), 0)
		menuStroke.Thickness = unit
		input.AnchorPoint = Vector2.new(0, 0)
		input.Position = UDim2.fromScale(10 / 410, 310 / 360)
		input.Size = UDim2.fromScale(344 / 410, 38 / 360)
		input.TextScaled = false
		input.TextSize = math.max(1, math.floor(12 * unit + 0.5))
		local padding = input:FindFirstChildOfClass("UIPadding") or make("UIPadding", "Padding", input)
		padding.PaddingLeft, padding.PaddingRight = UDim.new(0.03, 0), UDim.new(0.02, 0)
		ensureCorner(input, 0.24)
		send.AnchorPoint = Vector2.new(1, 0)
		send.Position = UDim2.fromScale(400 / 410, 310 / 360)
		send.Size = UDim2.fromScale(38 / 410, 38 / 360)
		ensureCorner(send, 1)
		local sendAspect = send:FindFirstChildOfClass("UIAspectRatioConstraint") or make("UIAspectRatioConstraint", "Proporcao", send)
		sendAspect.AspectRatio, sendAspect.AspectType = 1, Enum.AspectType.FitWithinMaxSize
		local paper = send:FindFirstChild("HPXPaperIcon")
		if paper then paper.Size = UDim2.fromScale(0.74, 0.74) end
		local typingLabel = chat:FindFirstChild("digitando")
		if typingLabel then
			typingLabel.Position = UDim2.fromScale(10 / 410, 284 / 360)
			typingLabel.Size = UDim2.fromScale(390 / 410, 18 / 360)
			typingLabel.TextScaled = false
			typingLabel.TextSize = math.max(1, math.floor(11 * unit + 0.5))
		end
		local viewport = chat:FindFirstChild("Mensagens") or chat:FindFirstChild("messages")
		if not viewport or not viewport:IsA("GuiObject") then return end
		viewport.Position = UDim2.fromScale(10 / 410, 64 / 360)
		viewport.Size = UDim2.fromScale(390 / 410, 214 / 360)
		viewport.ZIndex = baseZ + 1
		if viewport:IsA("ScrollingFrame") then viewport.ScrollBarThickness = math.max(1, math.floor(3 * unit + 0.5)) end
		if watchedMessages ~= viewport then
			watchedMessages = viewport
			connectUI(viewport.ChildAdded, queueChatLayout)
			connectUI(viewport.ChildRemoved, queueChatLayout)
		end
		local list = viewport:FindFirstChildOfClass("UIListLayout")
		if list then list.Padding = UDim.new(0, 7 * unit) end
		-- Wrapped message heights are automatic; their font/padding units follow the
		-- chat size. No fixed frame offsets or scale/canvas feedback loops are used.
		for _, row in ipairs(viewport:GetChildren()) do
			local bubble = row:IsA("Frame") and row:FindFirstChild("Balao")
			if bubble and bubble:IsA("Frame") then
				row.Size, row.AutomaticSize = UDim2.fromScale(0.98, 0), Enum.AutomaticSize.Y
				bubble.Size, bubble.AutomaticSize = UDim2.fromScale(0.9, 0), Enum.AutomaticSize.Y
				bubble.ZIndex = viewport.ZIndex + 1
				ensureCorner(bubble, 0.18)
				local bubblePadding = bubble:FindFirstChildOfClass("UIPadding") or make("UIPadding", "Padding", bubble)
				bubblePadding.PaddingTop, bubblePadding.PaddingBottom = UDim.new(0, 7 * unit), UDim.new(0, 8 * unit)
				bubblePadding.PaddingLeft, bubblePadding.PaddingRight = UDim.new(0.03, 0), UDim.new(0.03, 0)
				local stack = bubble:FindFirstChildOfClass("UIListLayout") or make("UIListLayout", "Lista", bubble)
				stack.SortOrder, stack.Padding = Enum.SortOrder.LayoutOrder, UDim.new(0, 2 * unit)
				for order, name in ipairs({ "Nome", "Texto" }) do
					local label = bubble:FindFirstChild(name)
					if label and label:IsA("TextLabel") then
						label.Size, label.AutomaticSize = UDim2.fromScale(1, 0), Enum.AutomaticSize.Y
						label.LayoutOrder, label.TextScaled = order, false
						label.TextSize = math.max(1, math.floor(12 * unit + 0.5))
						label.ZIndex = bubble.ZIndex + 1
					end
				end
			end
		end
	end
	connectUI(chat:GetPropertyChangedSignal("AbsoluteSize"), queueChatLayout)
	connectUI(input:GetPropertyChangedSignal("AbsolutePosition"), queueChatLayout)
	connectUI(chat.ChildAdded, queueChatLayout)
	refreshChatLayout()
	
	local notificationEvent = chat:FindFirstChild("HPXDrucordNotification")
	if not notificationEvent or not notificationEvent:IsA("BindableEvent") then
		notificationEvent = make("BindableEvent", "HPXDrucordNotification", chat)
	end
	local function getChatNotificationGui()
		if notificationGui and notificationGui.Parent then return notificationGui end
		local panelGui = chat:FindFirstAncestorWhichIsA("ScreenGui")
		local guiParent = panelGui and panelGui.Parent or player:FindFirstChildOfClass("PlayerGui")
		if not guiParent then return nil end
		notificationGui = make("ScreenGui", "HPXDrucordAlerts", guiParent, {
			DisplayOrder = math.max(300, panelGui and (panelGui.DisplayOrder or 0) + 1 or 300),
			ResetOnSpawn = false, ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets,
			SafeAreaCompatibility = Enum.SafeAreaCompatibility.None,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		})
		return notificationGui
	end
	-- DRUCORD_NOTIFICATION_RENDERER_BEGIN
	local NOTIFICATION_DURATION = 2
	local NOTIFICATION_LOAD_TIMEOUT = 1.5
	local preloadFinished = false
	local function playMessageSound()
		if not notificationSound or not notificationSound.Parent or not notificationSound.IsLoaded then return false end
		notificationSound:Stop()
		notificationSound.TimePosition = 0
		notificationSound:Play()
		return true
	end
	local function renderMessageNotification(userId, displayName, content, withSound)
		if disposed or player:GetAttribute("HPXDrucordNotifications") == false
			or tostring(userId) == tostring(player.UserId) or not chat.Parent then return end
		local gui = getChatNotificationGui()
		if not gui then return end
		-- A burst keeps the latest message and restarts the cached notification tone.
		if activeNotification and activeNotification.Parent then activeNotification:Destroy() end
		if notificationSound and notificationSound.Parent then notificationSound:Stop(); notificationSound.TimePosition = 0 end
		local color = Color3.fromRGB(105, 153, 255)
		local toast = make("CanvasGroup", "ChatNotification", gui, {
			AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromScale(1.6, 0.97),
			Size = UDim2.fromScale(0.94, 0), AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0,
			GroupTransparency = 1, BorderSizePixel = 0,
		})
		activeNotification = toast
		make("UISizeConstraint", "WidthLimit", toast, { MaxSize = Vector2.new(430, math.huge) })
		make("UICorner", "Corner", toast, { CornerRadius = UDim.new(0, 18) })
		local outline = make("UIStroke", "Outline", toast, {
			Color = Color3.new(1, 1, 1), Transparency = 0.3, Thickness = 1.3,
		})
		make("UIGradient", "OutlineGradient", outline, {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, color), ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
				ColorSequenceKeypoint.new(1, color),
			}),
		})
		local icon = make("Frame", "AlertIcon", toast, {
			Size = UDim2.fromOffset(34, 34), Position = UDim2.fromOffset(14, 12),
			BackgroundColor3 = color, BackgroundTransparency = 0.78, BorderSizePixel = 0,
		})
		make("UICorner", "Corner", icon, { CornerRadius = UDim.new(1, 0) })
		make("UIStroke", "Outline", icon, { Color = color, Transparency = 0.35, Thickness = 1.3 })
		make("TextLabel", "Glyph", icon, {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
			Text = "!", TextColor3 = color, Font = Enum.Font.GothamBold, TextSize = 24,
		})
		local text = make("Frame", "Content", toast, {
			Position = UDim2.fromOffset(60, 10), Size = UDim2.new(1, -76, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
		})
		make("UIListLayout", "Layout", text, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4) })
		make("TextLabel", "Title", text, {
			Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, LayoutOrder = 1,
			Text = "Drucord", TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 16,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		})
		local message = make("TextLabel", "Message", text, {
			Size = UDim2.fromScale(1, 0), AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1, LayoutOrder = 2,
			Text = tostring(displayName) .. ": " .. tostring(content), TextColor3 = Color3.new(1, 1, 1),
			Font = Enum.Font.Gotham, TextSize = 13, TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
			TextTruncate = Enum.TextTruncate.AtEnd,
		})
		make("UISizeConstraint", "HeightLimit", message, {
			MaxSize = Vector2.new(math.huge, math.clamp(gui.AbsoluteSize.Y * 0.22, 32, 140)),
		})
		make("Frame", "Spacer", text, { Size = UDim2.new(1, 0, 0, 4), BackgroundTransparency = 1, LayoutOrder = 3 })
		local track = make("Frame", "ProgressTrack", text, {
			Size = UDim2.new(1, 0, 0, 3), BackgroundColor3 = Color3.fromRGB(54, 54, 60),
			BackgroundTransparency = 0.85, BorderSizePixel = 0, LayoutOrder = 4,
		})
		make("UICorner", "Corner", track, { CornerRadius = UDim.new(1, 0) })
		local progress = make("Frame", "Progress", track, {
			Size = UDim2.fromScale(1, 1), BackgroundColor3 = color, BorderSizePixel = 0,
		})
		make("UICorner", "Corner", progress, { CornerRadius = UDim.new(1, 0) })
		make("Frame", "BottomPadding", text, { Size = UDim2.new(1, 0, 0, 8), BackgroundTransparency = 1, LayoutOrder = 5 })
		if withSound then pcall(playMessageSound) end
		TweenService:Create(toast, TweenInfo.new(0.12, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Position = UDim2.fromScale(0.97, 0.97), GroupTransparency = 0,
		}):Play()
		TweenService:Create(progress, TweenInfo.new(NOTIFICATION_DURATION, Enum.EasingStyle.Linear), { Size = UDim2.fromScale(0, 1) }):Play()
		task.delay(NOTIFICATION_DURATION - 0.12, function()
			if disposed or activeNotification ~= toast or not toast.Parent then return end
			TweenService:Create(toast, TweenInfo.new(0.12, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
				Position = UDim2.fromScale(1.6, 0.97), GroupTransparency = 1,
			}):Play()
		end)
		task.delay(NOTIFICATION_DURATION, function()
			if activeNotification ~= toast then return end
			activeNotification = nil
			if toast.Parent then toast:Destroy() end
			if notificationSound and notificationSound.Parent then notificationSound:Stop(); notificationSound.TimePosition = 0 end
		end)
	end
	local function showMessageNotification(userId, displayName, content)
		if disposed or player:GetAttribute("HPXDrucordNotifications") == false
			or tostring(userId) == tostring(player.UserId) or not chat.Parent then return end
		local generation = notificationGeneration
		local request = {}
		local delivered = false
		local function deliver(ready)
			if delivered then return end
			delivered = true
			pendingNotifications[request] = nil
			if disposed or generation ~= notificationGeneration or not chat.Parent
				or player:GetAttribute("HPXDrucordNotifications") == false then return end
			renderMessageNotification(userId, displayName, content, ready)
		end
		if notificationSound and notificationSound.IsLoaded then
			deliver(true)
		elseif preloadFinished then
			-- A failed/unavailable sound must never start after a silent popup.
			deliver(false)
		else
			pendingNotifications[request] = deliver
			task.delay(NOTIFICATION_LOAD_TIMEOUT, function() deliver(false) end)
		end
	end
	local function flushPendingNotifications(ready)
		local deliveries = {}
		for _, deliver in pairs(pendingNotifications) do table.insert(deliveries, deliver) end
		for _, deliver in ipairs(deliveries) do deliver(ready) end
	end
	local function prepareMessageSound()
		local sound = make("Sound", "HPXDrucordMessageSound", SoundService, {
			SoundId = "rbxassetid://116421256176747", Volume = 0.65,
			Looped = false, PlayOnRemove = false,
		})
		notificationSound = sound
		notificationSounds[sound] = true
		connectUI(sound.Loaded, function()
			if disposed or notificationSound ~= sound or not sound.Parent then return end
			preloadFinished = true
			flushPendingNotifications(true)
		end)
		preloadFinished = sound.IsLoaded
		if not preloadFinished then
			task.defer(function()
				if disposed or not sound.Parent then return end
				pcall(function() ContentProvider:PreloadAsync({ sound }) end)
				if disposed or notificationSound ~= sound or not sound.Parent then return end
				preloadFinished = true
				flushPendingNotifications(sound.IsLoaded)
			end)
		end
	end
	prepareMessageSound()
	-- DRUCORD_NOTIFICATION_RENDERER_END
	connectUI(notificationEvent.Event, showMessageNotification)
	local function notifyMessage(userId, displayName, content)
		-- Polling always finds the current renderer after the header is updated.
		local event = chat:FindFirstChild("HPXDrucordNotification")
		if event and event:IsA("BindableEvent") then event:Fire(userId, displayName, content) end
	end
	
	-- DRUCORD_HEADER_END
	
	-- Keep an existing chat's input, messages and polling; only its header is updated.
	if alreadyBound then return end
	chat:SetAttribute("HPXChatBound", true)
	
	input.Font = Enum.Font.FredokaOne
	input.TextScaled = false
	input.TextWrapped = false
	input.MultiLine = false
	input.TextSize = 12
	input.TextXAlignment = Enum.TextXAlignment.Left
	input.TextYAlignment = Enum.TextYAlignment.Center
	input.ClearTextOnFocus = false
	input.PlaceholderText = "Digite uma mensagem..."
	input.PlaceholderColor3 = Color3.fromRGB(169, 174, 194)
	input.TextColor3 = Color3.fromRGB(248, 249, 255)
	local inputPadding = input:FindFirstChildOfClass("UIPadding") or Instance.new("UIPadding")
	inputPadding.PaddingLeft = UDim.new(0.03, 0)
	inputPadding.PaddingRight = UDim.new(0.02, 0)
	inputPadding.Parent = input
	local inputCorner = input:FindFirstChildOfClass("UICorner") or Instance.new("UICorner")
	inputCorner.CornerRadius = UDim.new(0.24, 0)
	inputCorner.Parent = input
	
	if send:IsA("ImageButton") then
		send.ImageTransparency = 1
		local icon = send:FindFirstChild("HPXPaperIcon") or Instance.new("ImageLabel")
		icon.Name = "HPXPaperIcon"
		icon.BackgroundTransparency = 1
		icon.Image = "rbxassetid://93003913676840"
		icon.ImageColor3 = Color3.fromRGB(10, 35, 20)
		icon.ScaleType = Enum.ScaleType.Fit
		icon.AnchorPoint = Vector2.new(0.5, 0.5)
		icon.Position = UDim2.fromScale(0.5, 0.5)
		icon.Size = UDim2.fromScale(0.74, 0.74)
		icon.ZIndex = send.ZIndex + 1
		icon.Parent = send
	end
	local sendCorner = send:FindFirstChildOfClass("UICorner") or Instance.new("UICorner")
	sendCorner.CornerRadius = UDim.new(1, 0)
	sendCorner.Parent = send
	
	local typing = chat:FindFirstChild("digitando") or Instance.new("TextLabel")
	typing.Name = "digitando"
	typing.BackgroundTransparency = 1
	typing.Position = UDim2.fromScale(10 / 410, 284 / 360)
	typing.Size = UDim2.fromScale(390 / 410, 18 / 360)
	typing.Text = ""
	typing.TextColor3 = Color3.fromRGB(180, 185, 205)
	typing.Font = Enum.Font.GothamMedium
	typing.TextScaled = false
	typing.TextWrapped = false
	typing.TextTruncate = Enum.TextTruncate.AtEnd
	typing.TextSize = 11
	typing.TextXAlignment = Enum.TextXAlignment.Left
	typing.ZIndex = baseZ + 2
	typing.Parent = chat
	
	local messages = chat:FindFirstChild("Mensagens") or Instance.new("ScrollingFrame")
	messages.Name = "Mensagens"
	messages.BackgroundTransparency = 1
	messages.BorderSizePixel = 0
	messages.Position = UDim2.fromScale(10 / 410, 64 / 360)
	messages.Size = UDim2.fromScale(390 / 410, 214 / 360)
	messages.AutomaticCanvasSize = Enum.AutomaticSize.Y
	messages.CanvasSize = UDim2.new()
	messages.ScrollBarThickness = 3
	messages.ScrollBarImageColor3 = Color3.fromRGB(116, 128, 163)
	messages.ClipsDescendants = true
	messages.ZIndex = baseZ + 1
	messages.Parent = chat
	
	refreshChatLayout()
	
	local layout = messages:FindFirstChildOfClass("UIListLayout") or Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 7 * layoutUnit())
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout.Parent = messages
	
	local http = (type(request) == "function" and request)
		or (type(http_request) == "function" and http_request)
		or (syn and type(syn.request) == "function" and syn.request)
	local token
	local seen = {}
	local focused = false
	local displayed = {}
	local messageOrder = 0
	local historyLoaded = false
	local writing = " est" .. utf8.char(225) .. " digitando..."
	local writingPlural = " est" .. utf8.char(227) .. "o digitando..."
	
	local function api(method, path, body, authorized)
		if not http then return nil, 0 end
		local headers = { ["Content-Type"] = "application/json" }
		if authorized and token then headers.Authorization = "Bearer " .. token end
		local options = {
			Url = "https://hpxpainnel-source-vercel.vercel.app" .. path,
			Method = method,
			Headers = headers,
			Timeout = 10,
		}
		if body then options.Body = HttpService:JSONEncode(body) end
		local ok, response = pcall(http, options)
		if not ok or type(response) ~= "table" then return nil, 0 end
		local code = tonumber(response.StatusCode or response.Status) or 0
		local decoded, data = pcall(HttpService.JSONDecode, HttpService, response.Body or "")
		return decoded and data or nil, code
	end
	
	local function ensureSession()
		if token then return true end
		if not http then return false end
		local data, code = api("POST", "/api/presence/session", {
			userId = tostring(player.UserId), username = player.Name, displayName = player.DisplayName,
		}, false)
		if code == 201 and type(data) == "table" and type(data.token) == "string" then
			token = data.token
			return true
		end
		return false
	end
	
	local function nameColor(userId)
		local hue = (tonumber(userId) or 0) % 360 / 360
		return Color3.fromHSV(hue, 0.48, 1)
	end
	
	local function scrollToBottom()
		task.defer(function()
			if messages.Parent then
				messages.CanvasPosition = Vector2.new(0, math.max(0, messages.AbsoluteCanvasSize.Y))
			end
		end)
	end
	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(scrollToBottom)
	
	local function addMessage(userId, displayName, content)
		messageOrder += 1
		local row = Instance.new("Frame")
		row.Name = "Mensagem"
		row.LayoutOrder = messageOrder
		row.BackgroundTransparency = 1
		row.Size = UDim2.fromScale(0.98, 0)
		row.AutomaticSize = Enum.AutomaticSize.Y
		row.Parent = messages
	
		local bubble = Instance.new("Frame")
		bubble.Name = "Balao"
		bubble.BackgroundColor3 = Color3.fromRGB(48, 54, 77)
		bubble.BackgroundTransparency = 0.1
		bubble.BorderSizePixel = 0
		bubble.Size = UDim2.fromScale(0.9, 0)
		bubble.AutomaticSize = Enum.AutomaticSize.Y
		bubble.ZIndex = messages.ZIndex + 1
		bubble.Parent = row
		local bubbleCorner = Instance.new("UICorner")
		bubbleCorner.CornerRadius = UDim.new(0.18, 0)
		bubbleCorner.Parent = bubble
		local padding = Instance.new("UIPadding")
		padding.PaddingTop = UDim.new(0, 7 * layoutUnit())
		padding.PaddingBottom = UDim.new(0, 8 * layoutUnit())
		padding.PaddingLeft = UDim.new(0.03, 0)
		padding.PaddingRight = UDim.new(0.03, 0)
		padding.Parent = bubble
		local stack = Instance.new("UIListLayout")
		stack.Padding = UDim.new(0, 2 * layoutUnit())
		stack.SortOrder = Enum.SortOrder.LayoutOrder
		stack.Parent = bubble
	
		local name = Instance.new("TextLabel")
		name.Name = "Nome"
		name.BackgroundTransparency = 1
		name.Size = UDim2.fromScale(1, 0)
		name.AutomaticSize = Enum.AutomaticSize.Y
		name.Text = tostring(displayName)
		name.TextColor3 = nameColor(userId)
		name.Font = Enum.Font.FredokaOne
		name.TextScaled = false
		name.TextSize = 12
		name.TextXAlignment = Enum.TextXAlignment.Left
		name.ZIndex = bubble.ZIndex + 1
		name.Parent = bubble
	
		local body = Instance.new("TextLabel")
		body.Name = "Texto"
		body.BackgroundTransparency = 1
		body.Size = UDim2.fromScale(1, 0)
		body.AutomaticSize = Enum.AutomaticSize.Y
		body.Text = tostring(content)
		body.TextWrapped = true
		body.TextColor3 = Color3.fromRGB(235, 238, 249)
		body.Font = Enum.Font.GothamMedium
		body.TextScaled = false
		body.TextSize = 12
		body.TextXAlignment = Enum.TextXAlignment.Left
		body.TextYAlignment = Enum.TextYAlignment.Top
		body.ZIndex = bubble.ZIndex + 1
		body.Parent = bubble
	
		table.insert(displayed, row)
		if #displayed > 80 then table.remove(displayed, 1):Destroy() end
		queueChatLayout()
		scrollToBottom()
	end
	
	local function refresh()
		if not token then return end
		local count = api("GET", "/api/presence/count", nil, true)
		if onlineLabel and type(count) == "table" and type(count.online) == "number" then
			onlineLabel.Text = "Participantes: " .. tostring(count.online)
		end
		local data = api("GET", "/api/chat/messages", nil, true)
		if type(data) == "table" and type(data.messages) == "table" then
			for _, item in ipairs(data.messages) do
				if not seen[item.id] then
					seen[item.id] = true
					addMessage(item.userId, item.displayName, item.message)
					if historyLoaded then notifyMessage(item.userId, item.displayName, item.message) end
				end
			end
			historyLoaded = true
		end
		local state = api("GET", "/api/chat/typing", nil, true)
		if type(state) == "table" and type(state.users) == "table" and (not focused or not input.Text:match("%S")) then
			local names = {}
			for _, user in ipairs(state.users) do table.insert(names, tostring(user.displayName)) end
			if #names == 1 then
				typing.Text = names[1] .. writing
			elseif #names > 1 then
				typing.Text = table.concat(names, " e ") .. writingPlural
			else
				typing.Text = ""
			end
		end
	end
	
	local typingRevision = 0
	local lastTypingSent = 0
	local function updateTyping()
		typingRevision += 1
		local revision = typingRevision
		local hasText = input.Text:match("%S") ~= nil
		typing.Text = focused and hasText and (player.DisplayName .. writing) or ""
		if typing.Text ~= "" then
			task.delay(2.5, function()
				if typingRevision == revision then typing.Text = "" end
			end)
		end
		if token and focused and hasText and os.clock() - lastTypingSent >= 2 then
			lastTypingSent = os.clock()
			task.spawn(function() api("POST", "/api/chat/typing", { typing = true }, true) end)
		end
	end
	
	input.Focused:Connect(function()
		focused = true
		updateTyping()
	end)
	input:GetPropertyChangedSignal("Text"):Connect(updateTyping)
	
	local function submit()
		local content = input.Text:sub(1, 300)
		if not content:match("%S") then return end
		if http then
			if not ensureSession() then
				typing.Text = "Sem conexão com o chat. Tente novamente."
				return
			end
			local data, code = api("POST", "/api/chat/messages", { message = content }, true)
			if code ~= 201 or not data then
				typing.Text = type(data) == "table" and data.error or "Falha ao enviar. Tente novamente."
				return
			end
			seen[data.id] = true
		end
		input.Text = ""
		typing.Text = ""
		addMessage(player.UserId, player.DisplayName, content)
	end
	
	input.FocusLost:Connect(function(enterPressed)
		focused = false
		updateTyping()
		if enterPressed then submit() end
		if token then task.spawn(function() api("POST", "/api/chat/typing", { typing = false }, true) end) end
	end)
	send.Activated:Connect(submit)
	
	local incoming = chat:FindFirstChild("HPXMensagemRecebida") or Instance.new("BindableEvent")
	incoming.Name = "HPXMensagemRecebida"
	incoming.Parent = chat
	incoming.Event:Connect(function(userId, displayName, content)
		addMessage(userId, displayName, content)
		notifyMessage(userId, displayName, content)
	end)
	
	if http then
		-- O loader de presença já mantém a sessão do painel. O chat só consulta
		-- sua API quando a aba de chat está realmente aberta, evitando polling
		-- duplicado enquanto o painel está parado em outra aba.
		local chatFrame = chat.Parent
		task.spawn(function()
			while chat.Parent do
				if chatFrame.Visible and ensureSession() then refresh() end
				task.wait(60)
			end
			if token then api("POST", "/api/presence/end", {}, true) end
		end)
		task.spawn(function()
			while chat.Parent do
				task.wait(60)
				if chatFrame.Visible and token then
					local _, code = api("POST", "/api/presence/heartbeat", {}, true)
					if code == 401 then token = nil end
				end
			end
		end)
	end
	
end
local function SPGPYQS_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.movi.AtalhosManager
    local script = Instance.new("LocalScript")
    script.Name = "AtalhosManager"
    script.Parent = Converted["_movi"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	_G.HPX_Atalhos = _G.HPX_Atalhos or {}
end
local function QQRFR_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.movi.ScrollingFrame.reverseButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_reverseButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- Versão independente, escrita para este painel.
	-- LocalScript dentro do botão; TextButton/TextBox 'tecla' para o atalho.
	
	local Players = game:GetService('Players')
	local UIS = game:GetService('UserInputService')
	local RunService = game:GetService('RunService')
	
	local player = Players.LocalPlayer
	local button = script.Parent
	local shortcut = button:FindFirstChild('tecla')
		or button:FindFirstChild('keybutton')
		or button:FindFirstChild('key')
		or button.Parent:FindFirstChild('atalhotempoButton')
	
	assert(button:IsA('GuiButton'), 'Coloque este LocalScript dentro do botão.')
	
	local HISTORY_SECONDS = 30
	local RECORD_FPS = 30
	local REWIND_SPEED = 1
	
	-- Vazio: usa as animações que já existem no personagem.
	local CUSTOM_WALK_ID = ''
	
	local OWNER = 'VoltarNoTempo'
	local STEP = 1 / RECORD_FPS
	local CAPACITY = math.ceil(HISTORY_SECONDS * RECORD_FPS) + 2
	
	_G.HPX_Atalhos = _G.HPX_Atalhos or {}
	
	-- cor original + cor enquanto estiver voltando
	local COR_ORIGINAL = button.BackgroundColor3
	local COR_REWIND = Color3.fromRGB(0, 170, 0)
	
	local rewinding, choosing, writing, destroyed = false, false, false, false
	local key, character, humanoid, root, animator
	
	local history, first, count, clock, nextRecord =
		table.create(CAPACITY), 1, 0, 0, 0
	
	local cursor, index, current, saved = 0, 0, nil, nil
	
	local activeTrack, activeId
	local animationCache = {}
	local connections = {}
	local deathConnection
	
	local generation = 0
	local walkId, jumpId, fallId
	
	---------------------------------------------------
	-- CONEXÕES
	---------------------------------------------------
	
	local function connect(signal, callback)
		local connection = signal:Connect(callback)
		table.insert(connections, connection)
		return connection
	end
	
	---------------------------------------------------
	-- BOTÃO
	---------------------------------------------------
	
	local function refreshButton()
		button.BackgroundColor3 =
			rewinding and COR_REWIND or COR_ORIGINAL
	end
	
	---------------------------------------------------
	-- TECLA
	---------------------------------------------------
	
	local function label(text)
		if shortcut
			and (
				shortcut:IsA('TextButton')
					or shortcut:IsA('TextBox')
					or shortcut:IsA('TextLabel')
			) then
	
			writing = true
			shortcut.Text = text
			writing = false
		end
	end
	
	local function refreshKey()
		label(key and key.Name or '-')
	end
	
	---------------------------------------------------
	-- HISTÓRICO
	---------------------------------------------------
	
	local function physical(i)
		return ((first + i - 2) % CAPACITY) + 1
	end
	
	local function frame(i)
		return history[physical(i)]
	end
	
	local function clearHistory()
		table.clear(history)
		first, count, clock, nextRecord = 1, 0, 0, 0
		current = nil
	end
	
	local function push(value)
		if count < CAPACITY then
			count += 1
			history[physical(count)] = value
		else
			history[first] = value
			first = first % CAPACITY + 1
		end
	end
	
	---------------------------------------------------
	-- ANIMAÇÕES
	---------------------------------------------------
	
	local function stopVisual()
		if activeTrack then
			activeTrack:Stop(0.1)
		end
	
		activeTrack, activeId = nil, nil
	end
	
	local function clearAnimations()
		stopVisual()
	
		for _, entry in pairs(animationCache) do
			if entry.track then
				entry.track:Destroy()
			end
	
			entry.animation:Destroy()
		end
	
		table.clear(animationCache)
	end
	
	local function animationFrom(folderName)
		local animate = character and character:FindFirstChild('Animate')
		local folder = animate and animate:FindFirstChild(folderName)
		local animation = folder and folder:FindFirstChildWhichIsA('Animation', true)
	
		return animation and animation.AnimationId or nil
	end
	
	local function validId(id)
		return type(id) == 'string'
			and id:match('%d+')
			and not id:match('^rbxassetid://0$')
	end
	
	local function showAnimation(id, speed)
		if not validId(id) or not animator then
			stopVisual()
			return
		end
	
		if activeId == id and activeTrack and activeTrack.IsPlaying then
			activeTrack:AdjustSpeed(speed)
			return
		end
	
		stopVisual()
	
		local entry = animationCache[id]
	
		if not entry then
			local animation = Instance.new('Animation')
			animation.AnimationId = id
	
			local ok, track = pcall(function()
				return animator:LoadAnimation(animation)
			end)
	
			entry = {
				animation = animation,
				track = ok and track or nil
			}
	
			animationCache[id] = entry
	
			if not ok then
				warn('[TEMPO] Não foi possível carregar animação:', id, track)
			end
		end
	
		if not entry.track then
			return
		end
	
		activeId, activeTrack = id, entry.track
	
		activeTrack.Priority = Enum.AnimationPriority.Action4
		activeTrack.Looped = true
		activeTrack:Play(0.1, 1, speed)
	end
	
	local function recordedLocomotion()
		if not animator then
			return nil, 1
		end
	
		local best, weight = nil, -1
	
		for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
			if track.Priority.Value <= Enum.AnimationPriority.Movement.Value
				and track.WeightCurrent > weight
				and track.Animation then
	
				best, weight = track, track.WeightCurrent
			end
		end
	
		if best then
			return best.Animation.AnimationId, math.abs(best.Speed)
		end
	
		return nil, 1
	end
	
	---------------------------------------------------
	-- GRAVAR
	---------------------------------------------------
	
	local function record()
		local id, speed = recordedLocomotion()
	
		push({
			time = clock,
			cf = root.CFrame,
			velocity = root.AssemblyLinearVelocity,
			angular = root.AssemblyAngularVelocity,
			state = humanoid:GetState(),
			grounded = humanoid.FloorMaterial ~= Enum.Material.Air,
			animation = id,
			animationSpeed = speed
		})
	
		while count > 1
			and clock - frame(2).time > HISTORY_SECONDS do
	
			history[first] = nil
			first = first % CAPACITY + 1
			count -= 1
		end
	end
	
	---------------------------------------------------
	-- APLICAR VOLTA
	---------------------------------------------------
	
	local function apply()
		while index > 1 and frame(index).time > cursor do
			index -= 1
		end
	
		local a, b =
			frame(index),
			frame(math.min(index + 1, count))
	
		if not a or not b then
			return
		end
	
		local duration = b.time - a.time
	
		local alpha =
			duration > 0
			and math.clamp(
				(cursor - a.time) / duration,
				0,
				1
			)
			or 0
	
		local selected =
			alpha < 0.5 and a or b
	
		local cf =
			a.cf:Lerp(b.cf, alpha)
	
		root.CFrame = cf
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	
		current = current or {}
	
		current.time, current.cf = cursor, cf
	
		current.velocity =
			a.velocity:Lerp(b.velocity, alpha)
	
		current.angular =
			a.angular:Lerp(b.angular, alpha)
	
		current.state, current.grounded =
			selected.state, selected.grounded
	
		current.animation, current.animationSpeed =
			selected.animation, selected.animationSpeed
	
		local distance =
			b.cf.Position - a.cf.Position
	
		local speed =
			duration > 0
			and Vector3.new(
				distance.X,
				0,
				distance.Z
			).Magnitude / duration
			or 0
	
		if cursor <= frame(1).time then
			stopVisual()
			return
		end
	
		if not selected.grounded then
	
			local id =
				selected.state == Enum.HumanoidStateType.Jumping
				and jumpId
				or fallId
	
			showAnimation(id, 1)
	
		elseif speed > 0.5 then
	
			local id =
				CUSTOM_WALK_ID ~= ''
				and CUSTOM_WALK_ID
				or selected.animation
				or walkId
	
			local rhythm =
				selected.animation
				and selected.animationSpeed
				or speed / 16
	
			if CUSTOM_WALK_ID ~= '' then
				rhythm = speed / 16
			end
	
			showAnimation(
				id,
				math.clamp(
					rhythm * REWIND_SPEED,
					0.25,
					2.5
				)
			)
	
		else
			stopVisual()
		end
	end
	
	---------------------------------------------------
	-- PARAR DE VOLTAR
	---------------------------------------------------
	
	local function stop()
		if not rewinding then
			return
		end
	
		rewinding = false
		refreshButton()
	
		stopVisual()
	
		local keep =
			math.clamp(index, 1, count)
	
		for i = count, keep + 1, -1 do
			history[physical(i)] = nil
		end
	
		count, clock, nextRecord =
			keep, cursor, cursor + STEP
	
		if current then
			if current.time > frame(count).time then
				push(current)
			else
				history[physical(count)] = current
			end
		end
	
		if root and root.Parent and saved then
			root.Anchored = saved.anchored
	
			if current and not root.Anchored then
				root.AssemblyLinearVelocity = current.velocity
				root.AssemblyAngularVelocity = current.angular
			end
		end
	
		if humanoid and humanoid.Parent and saved then
			humanoid.AutoRotate = saved.autoRotate
	
			if current and humanoid.Health > 0 then
				humanoid:ChangeState(current.state)
			end
		end
	
		if saved
			and saved.animate
			and saved.animate.Parent then
	
			saved.animate.Enabled =
				saved.animateEnabled
		end
	
		saved, current = nil, nil
	end
	
	---------------------------------------------------
	-- COMEÇAR A VOLTAR
	---------------------------------------------------
	
	local function start()
		if rewinding
			or not root
			or not root.Parent
			or not humanoid
			or humanoid.Health <= 0 then
	
			return
		end
	
		if humanoid.SeatPart then
			warn('[TEMPO] Saia do assento antes de usar.')
			return
		end
	
		if count < 2 then
			warn('[TEMPO] Ande um pouco para gravar o caminho.')
			return
		end
	
		animator =
			humanoid:FindFirstChildOfClass('Animator')
	
		if not animator then
			warn('[TEMPO] Animator não encontrado.')
			return
		end
	
		walkId =
			animationFrom('walk')
			or animationFrom('run')
	
		jumpId, fallId =
			animationFrom('jump'),
			animationFrom('fall')
	
		local animate =
			character:FindFirstChild('Animate')
	
		if not animate
			or not animate:IsA('LocalScript') then
	
			animate = nil
		end
	
		saved = {
			anchored = root.Anchored,
			autoRotate = humanoid.AutoRotate,
			animate = animate,
			animateEnabled = animate and animate.Enabled
		}
	
		if animate then
			animate.Enabled = false
		end
	
		for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
			if track.Priority.Value <= Enum.AnimationPriority.Movement.Value then
				track:Stop(0.1)
			end
		end
	
		cursor, index, current =
			frame(count).time,
			count,
			nil
	
		rewinding = true
	
		refreshButton()
	
		root.Anchored = true
		humanoid.AutoRotate = false
	
		apply()
	end
	
	---------------------------------------------------
	-- PERSONAGEM
	---------------------------------------------------
	
	local function setup(newCharacter)
		generation += 1
	
		local version = generation
	
		stop()
		clearAnimations()
		clearHistory()
	
		if deathConnection then
			deathConnection:Disconnect()
			deathConnection = nil
		end
	
		character, humanoid, root, animator =
			nil, nil, nil, nil
	
		local h =
			newCharacter:WaitForChild('Humanoid', 10)
	
		local r =
			newCharacter:WaitForChild('HumanoidRootPart', 10)
	
		if destroyed
			or version ~= generation
			or player.Character ~= newCharacter
			or not h
			or not r then
	
			return
		end
	
		character, humanoid, root =
			newCharacter, h, r
	
		animator =
			h:FindFirstChildOfClass('Animator')
	
		deathConnection =
			h.Died:Connect(function()
				stop()
				clearHistory()
			end)
	end
	
	connect(player.CharacterAdded, setup)
	
	connect(player.CharacterRemoving, function(old)
		if old ~= character then
			return
		end
	
		generation += 1
	
		stop()
		clearAnimations()
		clearHistory()
	
		if deathConnection then
			deathConnection:Disconnect()
			deathConnection = nil
		end
	
		character, humanoid, root, animator =
			nil, nil, nil, nil
	end)
	
	---------------------------------------------------
	-- SISTEMA DE ATALHO
	---------------------------------------------------
	
	local function teclaValida(code)
		if not code
			or code == Enum.KeyCode.Unknown then
	
			return false
		end
	
		local nome = code.Name
	
		-- somente uma letra ou número
		if #nome ~= 1 then
			return false
		end
	
		local n = string.byte(nome)
	
		return (n >= 48 and n <= 57)
			or (n >= 65 and n <= 90)
	end
	
	local function assign(code)
		if not teclaValida(code) then
			refreshKey()
			return
		end
	
		local owner =
			_G.HPX_Atalhos[code.Name]
	
		choosing = false
	
		-- tecla usada em outro botão
		if owner and owner ~= OWNER then
	
			label('USADA')
	
			task.delay(1.2, function()
				if not destroyed
					and not choosing then
	
					refreshKey()
				end
			end)
	
			-- Desfoca mesmo se a tecla estiver ocupada.
			if shortcut and shortcut:IsA('TextBox') and shortcut:IsFocused() then
				shortcut:ReleaseFocus()
			end
			return
		end
	
		stop()
	
		-- libera tecla antiga
		if key
			and _G.HPX_Atalhos[key.Name] == OWNER then
	
			_G.HPX_Atalhos[key.Name] = nil
		end
	
		key = code
	
		_G.HPX_Atalhos[key.Name] = OWNER
	
		refreshKey()
	
		-- Mesmo comportamento do botao Correr: salvou, sai do TextBox.
		if shortcut and shortcut:IsA('TextBox') and shortcut:IsFocused() then
			shortcut:ReleaseFocus()
		end
	end
	
	---------------------------------------------------
	-- CAMPO DA TECLA
	---------------------------------------------------
	
	if shortcut and shortcut:IsA('TextButton') then
	
		connect(shortcut.Activated, function()
			stop()
			choosing = true
			label('...')
		end)
	
	elseif shortcut and shortcut:IsA('TextBox') then
	
		shortcut.TextEditable = true
		shortcut.ClearTextOnFocus = false
	
		-- Ao clicar, prepara o campo para uma nova letra imediatamente.
		connect(shortcut.Focused, function()
			stop()
			choosing = true
			writing = true
			shortcut.Text = ''
			writing = false
		end)
	
		-- NÃO DEIXA DIGITAR MAIS DE UMA TECLA
		connect(
			shortcut:GetPropertyChangedSignal('Text'),
			function()
	
				if writing then
					return
				end
	
				local texto =
					string.upper(shortcut.Text or '')
	
				local primeiro =
					texto:sub(1, 1)
	
				writing = true
				shortcut.Text = primeiro
				writing = false
	
				if primeiro == '' then
					return
				end
	
				local n =
					string.byte(primeiro)
	
				-- apenas A-Z e 0-9
				if not (
					(n >= 48 and n <= 57)
						or
						(n >= 65 and n <= 90)
					) then
	
					writing = true
					shortcut.Text = ''
					writing = false
	
					return
				end
	
				local code =
					Enum.KeyCode[primeiro]
	
				if code then
					assign(code)
				end
			end
		)
	
		connect(shortcut.FocusLost, function()
			choosing = false
			if not writing then
				refreshKey()
			end
		end)
	
	else
	
		warn(
			'[TEMPO] Falta TextButton ou TextBox chamado tecla.'
		)
	
	end
	
	---------------------------------------------------
	-- SEGURAR BOTÃO = VOLTAR
	---------------------------------------------------
	
	connect(button.InputBegan, function(input)
	
		-- Clicar no campo do atalho nao inicia o rewind.
		if shortcut and shortcut:IsA('GuiObject') and shortcut.Visible then
			local pos, size = shortcut.AbsolutePosition, shortcut.AbsoluteSize
			local mouse = input.Position
			if mouse.X >= pos.X and mouse.X <= pos.X + size.X
				and mouse.Y >= pos.Y and mouse.Y <= pos.Y + size.Y then
				return
			end
		end
	
		if input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch then
	
			start()
		end
	end)
	
	---------------------------------------------------
	-- SOLTAR BOTÃO = PARAR
	---------------------------------------------------
	
	connect(button.InputEnded, function(input)
	
		if input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch then
	
			stop()
		end
	end)
	
	---------------------------------------------------
	-- SEGURAR TECLA = VOLTAR
	---------------------------------------------------
	
	connect(UIS.InputBegan, function(input, processed)
	
		if input.UserInputType ~= Enum.UserInputType.Keyboard then
			return
		end
	
		if choosing then
			if not UIS:GetFocusedTextBox() then
				assign(input.KeyCode)
			end
	
			return
		end
	
		if not processed
			and not UIS:GetFocusedTextBox()
			and key == input.KeyCode then
	
			start()
		end
	end)
	
	---------------------------------------------------
	-- SOLTAR TECLA = PARAR
	---------------------------------------------------
	
	connect(UIS.InputEnded, function(input)
	
		if input.UserInputType == Enum.UserInputType.Keyboard
			and key == input.KeyCode then
	
			stop()
		end
	end)
	
	connect(UIS.WindowFocusReleased, stop)
	connect(UIS.TextBoxFocused, stop)
	
	---------------------------------------------------
	-- VOLTAR NO TEMPO
	---------------------------------------------------
	
	connect(RunService.PreSimulation, function(dt)
	
		if not rewinding then
			return
		end
	
		if not root
			or not root.Parent
			or humanoid.Health <= 0 then
	
			stop()
			return
		end
	
		cursor =
			math.max(
				frame(1).time,
				cursor - dt * REWIND_SPEED
			)
	
		apply()
	end)
	
	---------------------------------------------------
	-- GRAVAÇÃO AUTOMÁTICA
	---------------------------------------------------
	
	connect(RunService.PostSimulation, function(dt)
	
		-- agora não precisa clicar para ativar a gravação
		if rewinding
			or not root
			or not root.Parent
			or humanoid.Health <= 0 then
	
			return
		end
	
		clock += dt
	
		if clock >= nextRecord then
			nextRecord = clock + STEP
			record()
		end
	end)
	
	---------------------------------------------------
	-- DESTRUIR
	---------------------------------------------------
	
	script.Destroying:Connect(function()
	
		destroyed = true
		generation += 1
	
		stop()
		clearAnimations()
	
		if deathConnection then
			deathConnection:Disconnect()
		end
	
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
	
		if key
			and _G.HPX_Atalhos[key.Name] == OWNER then
	
			_G.HPX_Atalhos[key.Name] = nil
		end
	
		table.clear(history)
	end)
	
	---------------------------------------------------
	-- INICIAR
	---------------------------------------------------
	
	refreshKey()
	refreshButton()
	
	if player.Character then
		task.spawn(setup, player.Character)
	end
end
local function GGKJ_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.movi.ScrollingFrame.clicktpButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_clicktpButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	
	local Players = game:GetService("Players")
	local UserInputService = game:GetService("UserInputService")
	
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui")
	local mouse = player:GetMouse()
	
	---------------------------------------------------
	-- SISTEMA GLOBAL DE ATALHOS
	---------------------------------------------------
	
	_G.HPX_Atalhos = _G.HPX_Atalhos or {}
	
	local OWNER = "ClickTP"
	
	---------------------------------------------------
	-- REFERÊNCIAS
	---------------------------------------------------
	
	local clickTpButton = script.Parent
	local moviFrame = clickTpButton.Parent
	
	local mainFrame =
		clickTpButton:FindFirstAncestor("mainFrame")
	
	local atalhoButton =
		moviFrame:FindFirstChild("atalhotpButton")
		or clickTpButton:FindFirstChild("keybutton")
		or clickTpButton:FindFirstChild("key")
		or clickTpButton:FindFirstChild("tecla")
	
	---------------------------------------------------
	-- VARIÁVEIS
	---------------------------------------------------
	
	local clickTpAtivado = false
	local escolhendoTecla = false
	local teclaAtalho = nil
	local atualizandoTextoTecla = false
	local avisoNumero = 0
	
	---------------------------------------------------
	-- CORES
	---------------------------------------------------
	
	local corOriginal = clickTpButton.BackgroundColor3
	local corAtiva = Color3.fromRGB(0, 170, 0)
	
	---------------------------------------------------
	-- ATUALIZAR BOTÃO
	---------------------------------------------------
	
	local function atualizarBotao()
	
		if clickTpAtivado then
			clickTpButton.BackgroundColor3 = corAtiva
		else
			clickTpButton.BackgroundColor3 = corOriginal
		end
	
	end
	
	---------------------------------------------------
	-- ATUALIZAR TEXTO DA TECLA
	---------------------------------------------------
	
	local function atualizarAtalho()
	
		if not atalhoButton then
			return
		end
	
		atualizandoTextoTecla = true
	
		atalhoButton.Text =
			teclaAtalho and teclaAtalho.Name or "-"
	
		atualizandoTextoTecla = false
	
	end
	
	---------------------------------------------------
	-- VALIDAR TECLA
	---------------------------------------------------
	
	local function obterTeclaDoTexto(texto)
	
		if type(texto) ~= "string" then
			return nil
		end
	
		local nome = string.upper(texto)
	
		if #nome ~= 1 then
			return nil
		end
	
		local codigo = string.byte(nome)
	
		if not (
			(codigo >= 48 and codigo <= 57)
				or (codigo >= 65 and codigo <= 90)
			) then
			return nil
		end
	
		return Enum.KeyCode[nome]
	
	end
	
	---------------------------------------------------
	-- MOSTRAR TECLA USADA
	---------------------------------------------------
	
	local function mostrarTeclaUsada()
	
		if not atalhoButton then
			return
		end
	
		avisoNumero += 1
		local avisoAtual = avisoNumero
	
		atualizandoTextoTecla = true
		atalhoButton.Text = "USADA"
		atualizandoTextoTecla = false
	
		task.delay(1.2, function()
	
			if avisoAtual ~= avisoNumero then
				return
			end
	
			if not atalhoButton.Parent then
				return
			end
	
			atualizarAtalho()
	
		end)
	
	end
	
	---------------------------------------------------
	-- DEFINIR TECLA
	---------------------------------------------------
	
	local function definirTecla(keyCode)
	
		if not keyCode
			or keyCode == Enum.KeyCode.Unknown then
			return false
		end
	
		local nome = keyCode.Name
	
		---------------------------------------------------
		-- APENAS A-Z E 0-9
		---------------------------------------------------
	
		if obterTeclaDoTexto(nome) ~= keyCode then
			return false
		end
	
		---------------------------------------------------
		-- VERIFICAR TECLA OCUPADA
		---------------------------------------------------
	
		local dono = _G.HPX_Atalhos[nome]
	
		if dono and dono ~= OWNER then
	
			escolhendoTecla = false
			mostrarTeclaUsada()
	
			return false
		end
	
		---------------------------------------------------
		-- REMOVER TECLA ANTIGA
		---------------------------------------------------
	
		if teclaAtalho then
	
			local nomeAntigo = teclaAtalho.Name
	
			if _G.HPX_Atalhos[nomeAntigo] == OWNER then
	
				_G.HPX_Atalhos[nomeAntigo] = nil
	
			end
	
		end
	
		---------------------------------------------------
		-- REGISTRAR NOVA TECLA
		---------------------------------------------------
	
		teclaAtalho = keyCode
		_G.HPX_Atalhos[nome] = OWNER
	
		escolhendoTecla = false
		avisoNumero += 1
	
		atualizarAtalho()
	
		if atalhoButton
			and atalhoButton:IsA("TextBox")
			and atalhoButton:IsFocused() then
	
			atalhoButton:ReleaseFocus()
	
		end
	
		return true
	
	end
	
	---------------------------------------------------
	-- ATIVAR / DESATIVAR CLICK TP
	---------------------------------------------------
	
	local function alternarClickTP()
	
		clickTpAtivado = not clickTpAtivado
	
		atualizarBotao()
	
	end
	
	---------------------------------------------------
	-- BOTÃO CLICK TP
	---------------------------------------------------
	
	clickTpButton.MouseButton1Click:Connect(function()
	
		alternarClickTP()
	
	end)
	
	---------------------------------------------------
	-- CAMPO DE ATALHO
	---------------------------------------------------
	
	if atalhoButton then
	
		---------------------------------------------------
		-- TEXTBOX
		---------------------------------------------------
	
		if atalhoButton:IsA("TextBox") then
	
			atalhoButton.TextEditable = true
			atalhoButton.ClearTextOnFocus = false
	
			atalhoButton:GetPropertyChangedSignal("Text"):Connect(function()
	
				if atualizandoTextoTecla then
					return
				end
	
				local texto = atalhoButton.Text or ""
	
				local primeiroCaractere =
					string.upper(texto:sub(1, 1))
	
				local tecla =
					obterTeclaDoTexto(primeiroCaractere)
	
				atualizandoTextoTecla = true
	
				atalhoButton.Text =
					tecla and primeiroCaractere or ""
	
				atualizandoTextoTecla = false
	
				if tecla then
					definirTecla(tecla)
				end
	
			end)
	
			atalhoButton.FocusLost:Connect(function()
	
				if atalhoButton.Text ~= "USADA" then
					atualizarAtalho()
				end
	
			end)
	
			---------------------------------------------------
			-- TEXTBUTTON
			---------------------------------------------------
	
		elseif atalhoButton:IsA("TextButton") then
	
			atalhoButton.MouseButton1Click:Connect(function()
	
				escolhendoTecla = true
	
				atalhoButton.Text = "..."
	
			end)
	
		end
	
	end
	
	---------------------------------------------------
	-- SISTEMA DE TECLADO
	---------------------------------------------------
	
	UserInputService.InputBegan:Connect(function(input, gameProcessed)
	
		if input.UserInputType ~= Enum.UserInputType.Keyboard then
			return
		end
	
		---------------------------------------------------
		-- ESCOLHER NOVA TECLA
		---------------------------------------------------
	
		if escolhendoTecla then
	
			if input.KeyCode == Enum.KeyCode.Escape then
	
				escolhendoTecla = false
				atualizarAtalho()
	
				return
			end
	
			local teclaNova =
				obterTeclaDoTexto(input.KeyCode.Name)
	
			if teclaNova then
				definirTecla(teclaNova)
			end
	
			return
		end
	
		---------------------------------------------------
		-- NÃO ATIVAR ENQUANTO DIGITA
		---------------------------------------------------
	
		if gameProcessed then
			return
		end
	
		if UserInputService:GetFocusedTextBox() then
			return
		end
	
		---------------------------------------------------
		-- ATIVAR / DESATIVAR PELO ATALHO
		---------------------------------------------------
	
		if teclaAtalho
			and input.KeyCode == teclaAtalho
			and _G.HPX_Atalhos[teclaAtalho.Name] == OWNER then
	
			alternarClickTP()
	
		end
	
	end)
	
	---------------------------------------------------
	-- DETECTAR CLIQUES NA INTERFACE
	---------------------------------------------------
	
	local function clicouNaInterface()
	
		local posicao = UserInputService:GetMouseLocation()
	
		-- CORRIGIDO:
		-- GetGuiObjectsAtPosition pertence ao PlayerGui,
		-- não ao GuiService.
	
		local objetos = playerGui:GetGuiObjectsAtPosition(
			posicao.X,
			posicao.Y
		)
	
		for _, objeto in ipairs(objetos) do
	
			if objeto.Visible then
	
				---------------------------------------------------
				-- IGNORAR CLIQUES DENTRO DO PAINEL HPX
				---------------------------------------------------
	
				if mainFrame then
	
					if objeto == mainFrame
						or objeto:IsDescendantOf(mainFrame) then
	
						return true
	
					end
	
				end
	
				---------------------------------------------------
				-- IGNORAR CLIQUES NO CLICK TP
				---------------------------------------------------
	
				if objeto == clickTpButton
					or objeto:IsDescendantOf(clickTpButton) then
	
					return true
	
				end
	
				---------------------------------------------------
				-- IGNORAR OUTROS ELEMENTOS INTERATIVOS
				---------------------------------------------------
	
				if objeto:IsA("GuiButton")
					or objeto:IsA("TextBox")
					or objeto.Active then
	
					return true
	
				end
	
			end
	
		end
	
		return false
	
	end
	
	---------------------------------------------------
	-- CLICK TELEPORT ORIGINAL
	---------------------------------------------------
	
	mouse.Button1Down:Connect(function()
	
		if not clickTpAtivado then
			return
		end
	
		---------------------------------------------------
		-- IGNORAR DIGITAÇÃO
		---------------------------------------------------
	
		if UserInputService:GetFocusedTextBox() then
			return
		end
	
		---------------------------------------------------
		-- NÃO TELEPORTAR AO CLICAR NA GUI
		---------------------------------------------------
	
		if clicouNaInterface() then
			return
		end
	
		---------------------------------------------------
		-- PERSONAGEM
		---------------------------------------------------
	
		local character = player.Character
	
		if not character then
			return
		end
	
		local root =
			character:FindFirstChild("HumanoidRootPart")
	
		if not root then
			return
		end
	
		---------------------------------------------------
		-- POSIÇÃO DO MOUSE
		---------------------------------------------------
	
		local hit = mouse.Hit
	
		if not hit then
			return
		end
	
		local pos = hit.Position
	
		---------------------------------------------------
		-- TELEPORTAR
		---------------------------------------------------
	
		root.CFrame = CFrame.new(
			pos.X,
			pos.Y + 3,
			pos.Z
		)
	
	end)
	
	---------------------------------------------------
	-- LIMPEZA
	---------------------------------------------------
	
	script.Destroying:Connect(function()
	
		if teclaAtalho
			and _G.HPX_Atalhos[teclaAtalho.Name] == OWNER then
	
			_G.HPX_Atalhos[teclaAtalho.Name] = nil
	
		end
	
	end)
	
	---------------------------------------------------
	-- INICIAR
	---------------------------------------------------
	
	atualizarBotao()
	atualizarAtalho()
	
end
local function DJTB_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.movi.ScrollingFrame.EspButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_EspButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- ESP + Atalho sem tecla repetida
	-- Coloque este LocalScript dentro do EspButton
	
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	
	local player = Players.LocalPlayer
	local camera = workspace.CurrentCamera
	
	_G.HPX_Atalhos = _G.HPX_Atalhos or {}
	
	---------------------------------------------------
	-- REFERÊNCIAS
	---------------------------------------------------
	
	local espButton = script.Parent
	local movi = espButton.Parent
	local bindButton = espButton:FindFirstChild("keybutton")
		or espButton:FindFirstChild("key")
		or espButton:FindFirstChild("tecla")
		or movi:FindFirstChild("BindButton")
	
	---------------------------------------------------
	-- VARIÁVEIS
	---------------------------------------------------
	
	local espAtivo = false
	local teclaAtual = nil
	local escolhendoTecla = false
	local atualizandoTextoTecla = false
	
	local gui
	local markers = {}
	local renderConnection
	
	---------------------------------------------------
	-- CONFIGURAÇÕES
	---------------------------------------------------
	
	local MARKER_SIZE = 24
	local ALTURA_ACIMA_DA_CABECA = 1.1
	
	local DISTANCIA_TRANSPARENTE = 8
	local DISTANCIA_MAXIMA = 120
	
	---------------------------------------------------
	-- COR ORIGINAL DO BOTÃO
	---------------------------------------------------
	
	local corOriginal = espButton.BackgroundColor3
	local corAtiva = Color3.fromRGB(0, 170, 0)
	
	---------------------------------------------------
	-- BOTÕES
	---------------------------------------------------
	
	local function atualizarBotoes()
	
		-- Não altera mais o texto do botão,
		-- porque você já tem um Label com o nome.
	
		if espAtivo then
			espButton.BackgroundColor3 = corAtiva
		else
			espButton.BackgroundColor3 = corOriginal
		end
	
		if bindButton and (bindButton:IsA("TextButton") or bindButton:IsA("TextLabel")) then
			if teclaAtual then
				bindButton.Text = teclaAtual.Name
			else
				bindButton.Text = "-"
			end
	
		elseif bindButton and bindButton:IsA("TextBox") then
			if teclaAtual then
				atualizandoTextoTecla = true
				bindButton.Text = teclaAtual.Name
				atualizandoTextoTecla = false
			else
				atualizandoTextoTecla = true
				bindButton.Text = "-"
				atualizandoTextoTecla = false
			end
		end
	end
	
	local function obterTeclaDoTexto(texto)
		if type(texto) ~= "string" or texto == "" then
			return nil
		end
	
		local letra = string.upper(texto:sub(1, 1))
	
		if #letra ~= 1 then
			return nil
		end
	
		local codigo = string.byte(letra)
	
		if (codigo >= 48 and codigo <= 57)
			or (codigo >= 65 and codigo <= 90) then
	
			return Enum.KeyCode[letra]
		end
	
		return nil
	end
	
	local function confirmarTecla(keyCode)
		if not keyCode or keyCode == Enum.KeyCode.Unknown then return false end
		local nome = keyCode.Name
		if not nome:match("^[A-Z0-9]$") then return false end
	
		local dono = _G.HPX_Atalhos[nome]
		if dono and dono ~= "ESP" then
			escolhendoTecla = false
			if bindButton and bindButton:IsA("TextBox") and bindButton:IsFocused() then
				bindButton:ReleaseFocus()
			end
			if bindButton then
				atualizandoTextoTecla = true
				bindButton.Text = "USADA"
				atualizandoTextoTecla = false
			end
			task.delay(1.2, function()
				if espButton.Parent then atualizarBotoes() end
			end)
			return false
		end
	
		if teclaAtual and _G.HPX_Atalhos[teclaAtual.Name] == "ESP" then
			_G.HPX_Atalhos[teclaAtual.Name] = nil
		end
		teclaAtual = keyCode
		_G.HPX_Atalhos[nome] = "ESP"
		escolhendoTecla = false
		atualizarBotoes()
	
		-- Solta o campo imediatamente: o proximo Z liga o ESP.
		if bindButton and bindButton:IsA("TextBox") and bindButton:IsFocused() then
			bindButton:ReleaseFocus()
		end
		return true
	end
	
	---------------------------------------------------
	-- CRIAR MARKER
	---------------------------------------------------
	
	local function criarMarker(p)
	
		if p == player then
			return
		end
	
		if markers[p] then
			return
		end
	
		if not gui then
			return
		end
	
		local btn = Instance.new("ImageButton")
	
		btn.Name = "ESP_" .. p.Name
	
		btn.Size = UDim2.new(
			0,
			MARKER_SIZE,
			0,
			MARKER_SIZE
		)
	
		btn.AnchorPoint = Vector2.new(0.5, 0.5)
	
		btn.BackgroundColor3 = Color3.fromRGB(47, 47, 71)
		btn.BorderSizePixel = 0
	
		btn.Visible = false
	
		btn.Parent = gui
	
		local corner = Instance.new("UICorner")
	
		corner.CornerRadius = UDim.new(1, 0)
		corner.Parent = btn
	
		local stroke = Instance.new("UIStroke")
	
		stroke.Thickness = 2
		stroke.Color = Color3.fromRGB(164, 164, 188)
		stroke.Parent = btn
	
		btn.Image =
			"https://www.roblox.com/headshot-thumbnail/image?userId="
			.. p.UserId
			.. "&width=420&height=420&format=png"
	
		markers[p] = btn
	
		btn.MouseButton1Click:Connect(function()
	
			local myChar = player.Character
			local target = p.Character
	
			if myChar
				and target
				and target:FindFirstChild("HumanoidRootPart") then
	
				myChar:PivotTo(
					target.HumanoidRootPart.CFrame
						+ Vector3.new(2, 0, 0)
				)
			end
		end)
	end
	
	---------------------------------------------------
	-- PEGAR POSIÇÃO ACIMA DA CABEÇA
	---------------------------------------------------
	
	local function getPosicaoAcimaDaCabeca(char)
	
		local head = char:FindFirstChild("Head")
	
		if head then
			return head.Position
				+ Vector3.new(
					0,
					ALTURA_ACIMA_DA_CABECA,
					0
				)
		end
	
		local cf, size = char:GetBoundingBox()
	
		return cf.Position
			+ Vector3.new(
				0,
				size.Y / 2 + 0.7,
				0
			)
	end
	
	---------------------------------------------------
	-- LIGAR ESP
	---------------------------------------------------
	
	local function ligarESP()
	
		if gui then
			return
		end
	
		gui = Instance.new("ScreenGui")
	
		gui.Name = "ESP_Gui"
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
	
		gui.Parent = player:WaitForChild("PlayerGui")
	
		for _, p in pairs(Players:GetPlayers()) do
			criarMarker(p)
		end
	
		renderConnection = RunService.RenderStepped:Connect(function()
	
			camera = workspace.CurrentCamera
	
			local myChar = player.Character
			local myRoot =
				myChar
				and myChar:FindFirstChild("HumanoidRootPart")
	
			for p, btn in pairs(markers) do
	
				local char = p.Character
				local root =
					char
					and char:FindFirstChild("HumanoidRootPart")
	
				if char and root and myRoot then
	
					local worldPos =
						getPosicaoAcimaDaCabeca(char)
	
					local screenPos, onScreen =
						camera:WorldToViewportPoint(worldPos)
	
					if onScreen and screenPos.Z > 0 then
	
						btn.Visible = true
	
						btn.Position =
							UDim2.fromOffset(
								screenPos.X,
								screenPos.Y
							)
	
						local dist =
							(
								myRoot.Position
								- root.Position
							).Magnitude
	
						local transparencia
	
						if dist <= DISTANCIA_TRANSPARENTE then
	
							transparencia = 0.92
	
						else
	
							transparencia =
								math.clamp(
									1
									- (
										dist
										/ DISTANCIA_MAXIMA
									),
									0.15,
									0.92
								)
						end
	
						btn.ImageTransparency =
							transparencia
	
						btn.BackgroundTransparency =
							transparencia
	
						local stroke =
							btn:FindFirstChildOfClass("UIStroke")
	
						if stroke then
							stroke.Transparency =
								transparencia
						end
	
					else
	
						btn.Visible = false
					end
	
				else
	
					btn.Visible = false
				end
			end
		end)
	end
	
	---------------------------------------------------
	-- DESLIGAR ESP
	---------------------------------------------------
	
	local function desligarESP()
	
		if renderConnection then
			renderConnection:Disconnect()
			renderConnection = nil
		end
	
		for _, btn in pairs(markers) do
			btn:Destroy()
		end
	
		markers = {}
	
		if gui then
			gui:Destroy()
			gui = nil
		end
	end
	
	---------------------------------------------------
	-- TOGGLE ESP
	---------------------------------------------------
	
	local function toggleESP()
	
		espAtivo = not espAtivo
	
		if espAtivo then
			ligarESP()
		else
			desligarESP()
		end
	
		atualizarBotoes()
	end
	
	---------------------------------------------------
	-- BOTÃO ESP
	---------------------------------------------------
	
	espButton.MouseButton1Click:Connect(function()
	
		toggleESP()
	
	end)
	
	---------------------------------------------------
	-- BOTÃO ATALHO - IGUAL AO BOTÃO CORRER
	---------------------------------------------------
	
	if bindButton and bindButton:IsA("TextBox") then
		bindButton.ClearTextOnFocus = false
		bindButton.TextEditable = true
	
		bindButton.Focused:Connect(function()
			escolhendoTecla = true
			atualizandoTextoTecla = true
			bindButton.Text = ""
			atualizandoTextoTecla = false
		end)
	
		bindButton:GetPropertyChangedSignal("Text"):Connect(function()
			if atualizandoTextoTecla then return end
			local letra = (bindButton.Text or ""):upper():sub(1,1)
			local novaTecla = obterTeclaDoTexto(letra)
			atualizandoTextoTecla = true
			bindButton.Text = novaTecla and letra or ""
			atualizandoTextoTecla = false
			if novaTecla then confirmarTecla(novaTecla) end
		end)
	
		bindButton.FocusLost:Connect(function()
			escolhendoTecla = false
			-- Evita apagar USADA antes da mensagem terminar
			if bindButton.Text ~= "USADA" then atualizarBotoes() end
		end)
	
	elseif bindButton and bindButton:IsA("TextButton") then
		bindButton.MouseButton1Click:Connect(function()
			escolhendoTecla = true
			bindButton.Text = "..."
		end)
	end
	
	---------------------------------------------------
	-- TECLADO
	---------------------------------------------------
	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
	
		-- Seleção por TextButton (TextBox usa mudança de Text acima)
		if escolhendoTecla and bindButton and not bindButton:IsA("TextBox") then
			if input.KeyCode == Enum.KeyCode.Escape then
				escolhendoTecla = false
				atualizarBotoes()
			elseif obterTeclaDoTexto(input.KeyCode.Name) then
				confirmarTecla(input.KeyCode)
			end
			return
		end
	
		if gameProcessed or UserInputService:GetFocusedTextBox() then return end
		if teclaAtual and input.KeyCode == teclaAtual
			and _G.HPX_Atalhos[teclaAtual.Name] == "ESP" then
			toggleESP()
		end
	end)
	
	---------------------------------------------------
	-- PLAYER ENTROU
	---------------------------------------------------
	
	Players.PlayerAdded:Connect(function(p)
	
		if espAtivo then
			criarMarker(p)
		end
	end)
	
	---------------------------------------------------
	-- PLAYER SAIU
	---------------------------------------------------
	
	Players.PlayerRemoving:Connect(function(p)
	
		if markers[p] then
	
			markers[p]:Destroy()
			markers[p] = nil
	
		end
	end)
	
	---------------------------------------------------
	-- INICIAR
	---------------------------------------------------
	
	atualizarBotoes()
end
local function IZZVP_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.movi.ScrollingFrame.NoclipButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_NoclipButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local Players = game:GetService("Players")
local PhysicsService = game:GetService("PhysicsService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = assert(Players.LocalPlayer, "Execute no cliente Roblox")
local noclipButton = script.Parent
local moviFrame = noclipButton.Parent

local atalhoButton = moviFrame:FindFirstChild("atalhoNoclipButton")
    or noclipButton:FindFirstChild("keybutton")
    or noclipButton:FindFirstChild("key")
    or noclipButton:FindFirstChild("tecla")

_G.HPX_Atalhos = _G.HPX_Atalhos or {}
local OWNER = "Noclip"
local NOCLIP_GROUP = "HPXNoclip"
local SCAN_INTERVAL = 0.08

local originalColor = noclipButton.BackgroundColor3
local activeColor = Color3.fromRGB(0, 170, 0)
local noclipAtivado = false
local escolhendoTecla = false
local teclaAtalho = nil
local atualizandoTextoTecla = false
local avisoNumero = 0
local heartbeatConnection = nil
local characterAddedConnection = nil
local characterDescendantConnection = nil
local trackedCharacter = nil
local characterParts = {}
local nearbyBlockers = {}
local overlapParams = OverlapParams.new()
overlapParams.FilterType = Enum.RaycastFilterType.Exclude
overlapParams.MaxParts = 128

local function atualizarBotao()
    noclipButton.BackgroundColor3 = noclipAtivado and activeColor or originalColor
end

local function atualizarAtalho()
    if not atalhoButton or not atalhoButton.Parent then
        return
    end
    atualizandoTextoTecla = true
    local numberNames = {
        Zero = "0", One = "1", Two = "2", Three = "3", Four = "4",
        Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9",
    }
    atalhoButton.Text = teclaAtalho and (numberNames[teclaAtalho.Name] or teclaAtalho.Name) or "-"
    atualizandoTextoTecla = false
end

local function obterTeclaDoTexto(texto)
    local nome = string.upper((texto or ""):sub(1, 1))
    if #nome ~= 1 then
        return nil
    end

    local codigo = string.byte(nome)
    if codigo >= 48 and codigo <= 57 then
        local nomes = { "Zero", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine" }
        return Enum.KeyCode[nomes[codigo - 47]]
    end
    if codigo >= 65 and codigo <= 90 then
        return Enum.KeyCode[nome]
    end
    return nil
end

local function mostrarTeclaUsada()
    if not atalhoButton then
        return
    end

    avisoNumero += 1
    local avisoAtual = avisoNumero
    atualizandoTextoTecla = true
    atalhoButton.Text = "USADA"
    atualizandoTextoTecla = false
    task.delay(1.2, function()
        if avisoAtual == avisoNumero and atalhoButton.Parent then
            atualizarAtalho()
        end
    end)
end

local function ensureCollisionGroup()
    pcall(function()
        PhysicsService:RegisterCollisionGroup(NOCLIP_GROUP)
    end)

    local ok, groups = pcall(function()
        return PhysicsService:GetRegisteredCollisionGroups()
    end)
    if not ok then
        return
    end

    for _, group in ipairs(groups) do
        local name = group.name or group.Name
        if name then
            pcall(function()
                PhysicsService:CollisionGroupSetCollidable(NOCLIP_GROUP, name, false)
            end)
        end
    end
end

local function restaurarBloqueadores()
    for part, previous in pairs(nearbyBlockers) do
        if part.Parent then
            pcall(function()
                part.CanCollide = previous
            end)
        end
    end
    table.clear(nearbyBlockers)
end

local function restaurarPersonagem()
    for part, previous in pairs(characterParts) do
        if part.Parent then
            pcall(function()
                part.CanCollide = previous.canCollide
                part.CollisionGroup = previous.collisionGroup
            end)
        end
    end
    table.clear(characterParts)
end

local function aplicarParteDoPersonagem(part)
    if not part:IsA("BasePart") then
        return
    end

    if characterParts[part] == nil then
        characterParts[part] = {
            canCollide = part.CanCollide,
            collisionGroup = part.CollisionGroup,
        }
    end

    pcall(function()
        part.CanCollide = false
        part.CollisionGroup = NOCLIP_GROUP
    end)
end

local function acompanharPersonagem(character)
    if characterDescendantConnection then
        characterDescendantConnection:Disconnect()
        characterDescendantConnection = nil
    end

    restaurarPersonagem()
    trackedCharacter = character
    if not character or not noclipAtivado then
        return
    end

    overlapParams.FilterDescendantsInstances = { character }
    for _, part in ipairs(character:GetDescendants()) do
        aplicarParteDoPersonagem(part)
    end
    characterDescendantConnection = character.DescendantAdded:Connect(aplicarParteDoPersonagem)
end

local function escanearBloqueadores(rootPart)
    local character = trackedCharacter or player.Character
    if not character then
        return
    end

    overlapParams.FilterDescendantsInstances = { character }
    local seen = {}
    local boxCFrame = rootPart.CFrame * CFrame.new(0, 0.5, -1)
    local boxSize = Vector3.new(8, 5, 10)

    for _, part in ipairs(workspace:GetPartBoundsInBox(boxCFrame, boxSize, overlapParams)) do
        if part:IsA("BasePart") and not part:IsDescendantOf(character) then
            local model = part:FindFirstAncestorOfClass("Model")
            local humanoid = model and model:FindFirstChildOfClass("Humanoid")
            local tracked = nearbyBlockers[part] ~= nil
            if not humanoid and (part.CanCollide or tracked) then
                seen[part] = true
                if not tracked then
                    nearbyBlockers[part] = part.CanCollide
                end
                part.CanCollide = false
            end
        end
    end

    for part, previous in pairs(nearbyBlockers) do
        if not seen[part] or not part.Parent then
            if part.Parent then
                pcall(function()
                    part.CanCollide = previous
                end)
            end
            nearbyBlockers[part] = nil
        end
    end
end

local function aplicarNoclip()
    local character = player.Character
    if not character then
        return
    end
    if trackedCharacter ~= character then
        acompanharPersonagem(character)
    end

    for part in pairs(characterParts) do
        aplicarParteDoPersonagem(part)
    end

    local rootPart = character:FindFirstChild("HumanoidRootPart")
    if rootPart then
        escanearBloqueadores(rootPart)
    end
end

local function desligarNoclip()
    if heartbeatConnection then
        heartbeatConnection:Disconnect()
        heartbeatConnection = nil
    end
    if characterDescendantConnection then
        characterDescendantConnection:Disconnect()
        characterDescendantConnection = nil
    end
    restaurarBloqueadores()
    restaurarPersonagem()
    trackedCharacter = nil
end

local function ligarNoclip()
    ensureCollisionGroup()
    acompanharPersonagem(player.Character)
    aplicarNoclip()

    if heartbeatConnection then
        heartbeatConnection:Disconnect()
    end
    local nextScan = 0
    heartbeatConnection = RunService.Heartbeat:Connect(function()
        if not noclipAtivado then
            return
        end

        local now = os.clock()
        if now < nextScan then
            return
        end
        nextScan = now + SCAN_INTERVAL
        aplicarNoclip()
    end)
end

local function alternarNoclip()
    noclipAtivado = not noclipAtivado
    if noclipAtivado then
        ligarNoclip()
    else
        desligarNoclip()
    end
    atualizarBotao()
end

local function definirTecla(keyCode)
    if not keyCode or keyCode == Enum.KeyCode.Unknown then
        return false
    end

    local nome = keyCode.Name
    local dono = _G.HPX_Atalhos[nome]
    if dono and dono ~= OWNER then
        escolhendoTecla = false
        mostrarTeclaUsada()
        return false
    end

    if teclaAtalho and _G.HPX_Atalhos[teclaAtalho.Name] == OWNER then
        _G.HPX_Atalhos[teclaAtalho.Name] = nil
    end

    teclaAtalho = keyCode
    _G.HPX_Atalhos[nome] = OWNER
    escolhendoTecla = false
    avisoNumero += 1
    atualizarAtalho()

    if atalhoButton and atalhoButton:IsA("TextBox") and atalhoButton:IsFocused() then
        atalhoButton:ReleaseFocus()
    end
    return true
end

noclipButton.Activated:Connect(function()
    if not escolhendoTecla then
        alternarNoclip()
    end
end)

if atalhoButton and atalhoButton:IsA("TextBox") then
    atalhoButton.TextEditable = true
    atalhoButton.ClearTextOnFocus = false
    local initialKey = obterTeclaDoTexto(atalhoButton.Text)
    if initialKey then
        definirTecla(initialKey)
    end

    atalhoButton:GetPropertyChangedSignal("Text"):Connect(function()
        if atualizandoTextoTecla then
            return
        end
        local first = string.upper((atalhoButton.Text or ""):sub(1, 1))
        local keyCode = obterTeclaDoTexto(first)
        atualizandoTextoTecla = true
        atalhoButton.Text = keyCode and first or ""
        atualizandoTextoTecla = false
        if keyCode then
            definirTecla(keyCode)
        end
    end)
    atalhoButton.FocusLost:Connect(function()
        if atalhoButton.Text ~= "USADA" then
            atualizarAtalho()
        end
    end)
elseif atalhoButton and atalhoButton:IsA("TextButton") then
    atalhoButton.Activated:Connect(function()
        escolhendoTecla = true
        atalhoButton.Text = "..."
    end)
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.UserInputType ~= Enum.UserInputType.Keyboard then
        return
    end

    if escolhendoTecla then
        if input.KeyCode == Enum.KeyCode.Escape then
            escolhendoTecla = false
            atualizarAtalho()
        else
            definirTecla(input.KeyCode)
        end
        return
    end

    if gameProcessed or UserInputService:GetFocusedTextBox() then
        return
    end
    if teclaAtalho and input.KeyCode == teclaAtalho and _G.HPX_Atalhos[teclaAtalho.Name] == OWNER then
        alternarNoclip()
    end
end)

characterAddedConnection = player.CharacterAdded:Connect(function(character)
    if noclipAtivado then
        task.defer(function()
            acompanharPersonagem(character)
            aplicarNoclip()
        end)
    end
end)

player.CharacterRemoving:Connect(function(character)
    if character == trackedCharacter then
        desligarNoclip()
    end
end)

script.Destroying:Connect(function()
    if teclaAtalho and _G.HPX_Atalhos[teclaAtalho.Name] == OWNER then
        _G.HPX_Atalhos[teclaAtalho.Name] = nil
    end
    noclipAtivado = false
    desligarNoclip()
    if characterAddedConnection then
        characterAddedConnection:Disconnect()
        characterAddedConnection = nil
    end
end)

atualizarBotao()
atualizarAtalho()

end
local function BRLDK_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.movi.ScrollingFrame.FantasmaVerButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_FantasmaVerButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- Um unico LocalScript dentro de FantasmaVerButton.
	-- O detector e o popup sao criados apenas ao ativar o botao.
	local function iniciarFantasma(startup)
		local Players = game:GetService("Players")
		local UIS = game:GetService("UserInputService")
		local RunService = game:GetService("RunService")
		local LP = Players.LocalPlayer
		local PlayerGui = LP and LP:FindFirstChildOfClass("PlayerGui")
		if not startup.enabled or not PlayerGui then return nil end
	
		local CFG = startup.config or {
			CorFantasma = Color3.fromRGB(120, 205, 255),
			Intensidade = 100, Transparencia = 40, Mostrar = true,
			LimiteParte = 0.95, LimiteAtivar = 0.60, LimiteDesativar = 0.35,
		}
		startup.config = CFG
		local TEMA = {
			Fundo = Color3.fromRGB(9, 14, 32),
			Secundario = Color3.fromRGB(25, 31, 49),
			Caixa = Color3.fromRGB(52, 63, 92), Azul = Color3.fromRGB(37, 99, 235),
			Texto = Color3.new(1, 1, 1), Apagado = Color3.fromRGB(175, 188, 215),
		}
		local rodando = true
		local registros, conexoes, conexoesPlayers, visiveis = {}, {}, {}, {}
		local renderID = "HPX_Ghost_" .. LP.UserId
		local renderLigado = false
		local pasta, gui, funcaoMouse, pararRuntime
		local mouseAnterior = _G.HPX_MouseSobrePainel
		local controller = {}
	
		local function conectar(sinal, fn, lista)
			local c = sinal:Connect(fn)
			table.insert(lista or conexoes, c)
			return c
		end
		local function desconectar(lista)
			for _, c in ipairs(lista) do c:Disconnect() end
			table.clear(lista)
		end
		local corpo = {
			Head = true, Torso = true, UpperTorso = true, LowerTorso = true,
			LeftArm = true, RightArm = true, LeftLeg = true, RightLeg = true,
			LeftUpperArm = true, LeftLowerArm = true, LeftHand = true,
			RightUpperArm = true, RightLowerArm = true, RightHand = true,
			LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true,
			RightUpperLeg = true, RightLowerLeg = true, RightFoot = true,
		}
		local function parteCorpo(obj, character)
			return obj.Parent == character and corpo[(obj.Name:gsub("%s+", ""))] == true
		end
		local function acessorioCabeca(acc)
			local tipo = acc.AccessoryType
			if tipo == Enum.AccessoryType.Hair or tipo == Enum.AccessoryType.Hat
				or tipo == Enum.AccessoryType.Face then return true end
			if tipo == Enum.AccessoryType.Unknown then
				for _, obj in ipairs(acc:GetDescendants()) do
					if obj:IsA("Attachment") and (obj.Name == "HatAttachment"
						or obj.Name == "HairAttachment" or obj.Name == "FaceFrontAttachment"
						or obj.Name == "FaceCenterAttachment") then return true end
				end
			end
			return false
		end
		local function permitido(obj, character)
			if not obj:IsA("BasePart") then return false end
			if obj.Parent == character then return parteCorpo(obj, character) end
			if obj:FindFirstAncestorOfClass("Tool") then return false end
			local acc = obj:FindFirstAncestorOfClass("Accessory")
			return acc ~= nil and acc.Parent == character and acessorioCabeca(acc)
		end
		local function atualizarPeca(original, copia)
			copia.Color = CFG.Intensidade == 100 and CFG.CorFantasma
				or original.Color:Lerp(CFG.CorFantasma, CFG.Intensidade / 100)
			copia.Transparency = CFG.Transparencia / 100
			copia.LocalTransparencyModifier = 0
		end
		local function atualizarTodos()
			for _, info in pairs(registros) do
				for original, copia in pairs(info.partes) do
					if original.Parent and copia.Parent then atualizarPeca(original, copia) end
				end
			end
		end
		local function copiarPeca(original)
			local anterior = original.Archivable
			original.Archivable = true
			local ok, copia = pcall(function() return original:Clone() end)
			original.Archivable = anterior
			if not ok or not copia then return nil end
			for _, obj in ipairs(copia:GetDescendants()) do
				if obj:IsA("LuaSourceContainer") or obj:IsA("JointInstance")
					or obj:IsA("Constraint") or obj:IsA("BodyMover")
					or obj:IsA("Attachment") or obj:IsA("WrapLayer") or obj:IsA("WrapTarget")
					or obj:IsA("SurfaceAppearance") or obj:IsA("ParticleEmitter")
					or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Sound")
					or obj:IsA("BillboardGui") or obj:IsA("SurfaceGui")
					or obj:IsA("Highlight") or obj:IsA("Humanoid") or obj:IsA("Animator")
					or obj:IsA("Decal") or obj:IsA("Texture") then
					obj:Destroy()
				elseif obj:IsA("SpecialMesh") then
					obj.TextureId = ""
					obj.VertexColor = Vector3.new(1, 1, 1)
				end
			end
			if copia:IsA("MeshPart") then copia.TextureID = "" end
			copia.Material = Enum.Material.SmoothPlastic
			copia.Reflectance = 0
			copia.Anchored = true
			copia.CanCollide = false
			copia.CanTouch = false
			copia.CanQuery = false
			copia.CastShadow = false
			copia.Massless = true
			copia.CFrame = original.CFrame
			atualizarPeca(original, copia)
			return copia
		end
		local function criarNome(player, head, modelo)
			local bill = Instance.new("BillboardGui")
			bill.Name = "HPX_GhostName"
			bill.Adornee = head
			bill.Size = UDim2.fromOffset(180, 38)
			bill.StudsOffsetWorldSpace = Vector3.new(0, 2.3, 0)
			bill.AlwaysOnTop = true
			bill.MaxDistance = 100
			bill.Parent = modelo
			local label = Instance.new("TextLabel")
			label.Size = UDim2.fromScale(1, 1)
			label.BackgroundTransparency = 1
			label.Text = player.DisplayName
			label.Font = Enum.Font.GothamBold
			label.TextSize = 14
			label.TextColor3 = TEMA.Texto
			label.TextStrokeTransparency = 0.3
			label.Parent = bill
			return bill
		end
		local function sincronizar(info)
			for original, copia in pairs(info.partes) do
				if original.Parent and copia.Parent then
					copia.CFrame = original.CFrame
					if copia.Size ~= original.Size then copia.Size = original.Size end
				end
			end
		end
		local function atualizarRender()
			local necessario = rodando and next(visiveis) ~= nil
			if necessario and not renderLigado then
				renderLigado = true
				RunService:BindToRenderStep(renderID, Enum.RenderPriority.Character.Value + 2, function()
					if not rodando then return end
					for info in pairs(visiveis) do sincronizar(info) end
				end)
			elseif not necessario and renderLigado then
				renderLigado = false
				RunService:UnbindFromRenderStep(renderID)
			end
		end
		local function criarCopia(info, original)
			if not rodando or registros[info.player] ~= info or not info.observadas[original] then return end
			if info.partes[original] or not original.Parent then return end
			local copia = copiarPeca(original)
			if not copia then return end
			copia.Parent = info.modelo
			info.partes[original] = copia
			if original.Name == "Head" and original.Parent == info.character then
				info.nome = criarNome(info.player, copia, info.modelo)
			end
			conectar(original:GetPropertyChangedSignal("Color"), function()
				if rodando and CFG.Intensidade < 100 and copia.Parent then
					atualizarPeca(original, copia)
				end
			end, info.observadas[original])
		end
		local function mostrar(info, estado)
			if not rodando then return end
			if info.visivel == estado then return end
			if estado then
				if not info.modelo then
					info.modelo = Instance.new("Model")
					info.modelo.Name = "HPX_Ghost_" .. info.player.Name
				end
				for original in pairs(info.observadas) do criarCopia(info, original) end
				if not pasta then
					pasta = Instance.new("Folder")
					pasta.Name = "HPX_Fantasmas"
					pasta.Parent = workspace
				end
				sincronizar(info)
				info.modelo.Parent = pasta
				visiveis[info] = true
			else
				visiveis[info] = nil
				if info.modelo then info.modelo.Parent = nil end
			end
			info.visivel = estado
			atualizarRender()
		end
		local function avaliar(info)
			if not rodando or registros[info.player] ~= info or not info.character.Parent then return end
			local total, ocultas = 0, 0
			for p in pairs(info.corpo) do
				if parteCorpo(p, info.character) then
					total = total + 1
					if math.max(p.Transparency, p.LocalTransparencyModifier) >= CFG.LimiteParte then
						ocultas = ocultas + 1
					end
				end
			end
			if total == 0 then
				info.detectado = false
				mostrar(info, false)
				return
			end
			local percentual = ocultas / total
			if not info.detectado and percentual >= CFG.LimiteAtivar then
				info.detectado = true
			elseif info.detectado and percentual < CFG.LimiteDesativar then
				info.detectado = false
			end
			mostrar(info, info.detectado and CFG.Mostrar)
		end
		local function solicitar(info)
			if not rodando or info.pendente then return end
			info.pendente = true
			task.defer(function()
				info.pendente = false
				if rodando and registros[info.player] == info then avaliar(info) end
			end)
		end
		local function adicionarParte(info, original)
			if not rodando or registros[info.player] ~= info then return end
			if info.observadas[original] or not permitido(original, info.character) then return end
			local lista = {}
			info.observadas[original] = lista
			if parteCorpo(original, info.character) then
				info.corpo[original] = true
				conectar(original:GetPropertyChangedSignal("Transparency"), function() solicitar(info) end, lista)
				conectar(original:GetPropertyChangedSignal("LocalTransparencyModifier"), function() solicitar(info) end, lista)
			end
			if info.visivel then criarCopia(info, original) end
		end
		local function removerParte(info, original)
			if not rodando or registros[info.player] ~= info then return end
			local lista = info.observadas[original]
			if not lista then return end
			desconectar(lista)
			info.observadas[original] = nil
			info.corpo[original] = nil
			local copia = info.partes[original]
			info.partes[original] = nil
			if copia then copia:Destroy() end
			if original.Name == "Head" and info.nome then
				info.nome:Destroy()
				info.nome = nil
			end
			solicitar(info)
		end
		local function limpar(player)
			local info = registros[player]
			if not info then return end
			registros[player] = nil
			visiveis[info] = nil
			desconectar(info.conexoes)
			for _, lista in pairs(info.observadas) do desconectar(lista) end
			if info.modelo then info.modelo:Destroy() end
			atualizarRender()
		end
		local function configurarPersonagem(player, character)
			if not rodando or player.Parent ~= Players or player.Character ~= character then return end
			limpar(player)
			local info = {
				player = player, character = character, modelo = nil,
				partes = {}, observadas = {}, corpo = {}, conexoes = {},
				detectado = false, visivel = false, pendente = false,
			}
			registros[player] = info
			conectar(character.DescendantAdded, function(obj)
				if obj:IsA("BasePart") then
					adicionarParte(info, obj)
					solicitar(info)
				elseif obj:IsA("Attachment") and obj.Parent and obj.Parent:IsA("BasePart") then
					adicionarParte(info, obj.Parent)
				end
			end, info.conexoes)
			conectar(character.DescendantRemoving, function(obj) removerParte(info, obj) end, info.conexoes)
			for _, obj in ipairs(character:GetDescendants()) do
				if obj:IsA("BasePart") then adicionarParte(info, obj) end
			end
			avaliar(info)
		end
		local function configurarPlayer(player)
			if not rodando or conexoesPlayers[player] then return end
			local lista = {}
			conexoesPlayers[player] = lista
			conectar(player.CharacterAdded, function(character)
				task.defer(configurarPersonagem, player, character)
			end, lista)
			conectar(player.CharacterRemoving, function(character)
				local info = registros[player]
				if info and info.character == character then limpar(player) end
			end, lista)
			if player.Character then task.defer(configurarPersonagem, player, player.Character) end
		end
		local function removerPlayer(player)
			limpar(player)
			local lista = conexoesPlayers[player]
			if lista then desconectar(lista); conexoesPlayers[player] = nil end
		end
		function controller.Destroy()
			if not rodando then return end
			rodando = false
			desconectar(conexoes)
			local lista = {}
			for player in pairs(conexoesPlayers) do lista[#lista + 1] = player end
			for _, player in ipairs(lista) do removerPlayer(player) end
			atualizarRender()
			if _G.HPX_MouseSobrePainel == funcaoMouse then _G.HPX_MouseSobrePainel = mouseAnterior end
			if _G.HPX_GhostPopup == controller then _G.HPX_GhostPopup = nil end
			if _G.HPX_AzulStop == pararRuntime then _G.HPX_AzulStop = nil end
			if pasta then pasta:Destroy(); pasta = nil end
			if gui then gui:Destroy(); gui = nil end
			if startup.controller == controller then startup.controller = nil end
		end
		startup.controller = controller
	
		gui = Instance.new("ScreenGui")
		gui.Name = "HPX_GhostPanel_Popup"
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.DisplayOrder = 500
		gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		gui.Parent = PlayerGui
	
		local function canto(obj,raio)
			local c = Instance.new("UICorner")
			c.CornerRadius = UDim.new(0,raio)
			c.Parent = obj
		end
	
		local function texto(parent,valor,tamanho)
			local l = Instance.new("TextLabel")
			l.BackgroundTransparency = 1
			l.Text = valor
			l.Font = Enum.Font.GothamBold
			l.TextSize = tamanho
			l.TextColor3 = TEMA.Texto
			l.TextXAlignment = Enum.TextXAlignment.Left
			l.Parent = parent
			return l
		end
	
		local painel = Instance.new("Frame")
		painel.Name = "Painel"
		painel.Size = UDim2.fromOffset(300,370)
		painel.AnchorPoint = Vector2.new(1,0.5)
		painel.Position = UDim2.new(1,-20,0.5,0)
		painel.BackgroundColor3 = TEMA.Fundo
		painel.BorderSizePixel = 0
		painel.Active = true
		painel.ClipsDescendants = true
		painel.Parent = gui
		canto(painel,12)
	
		local borda = Instance.new("UIStroke")
		borda.Color = TEMA.Caixa
		borda.Thickness = 1
		borda.Parent = painel
	
		local bloqueador = Instance.new("TextButton")
		bloqueador.Size = UDim2.fromScale(1,1)
		bloqueador.BackgroundTransparency = 1
		bloqueador.Text = ""
		bloqueador.Active = true
		-- Block clicks on the panel while leaving mouse locking to Roblox.
		bloqueador.Modal = false
		bloqueador.AutoButtonColor = false
		bloqueador.ZIndex = 1
		bloqueador.Parent = painel
	
		local topo = Instance.new("Frame")
		topo.Size = UDim2.new(1,0,0,48)
		topo.BackgroundColor3 = TEMA.Secundario
		topo.BorderSizePixel = 0
		topo.Active = true
		topo.ZIndex = 2
		topo.Parent = painel
		canto(topo,12)
	
		local titulo = texto(topo,"HPX  |  GHOST",15)
		titulo.Position = UDim2.fromOffset(16,0)
		titulo.Size = UDim2.new(1,-65,1,0)
		titulo.ZIndex = 3
	
		local minimizar = Instance.new("TextButton")
		minimizar.Size = UDim2.fromOffset(30,28)
		minimizar.Position = UDim2.new(1,-40,0,10)
		minimizar.BackgroundColor3 = TEMA.Caixa
		minimizar.Text = "−"
		minimizar.TextColor3 = TEMA.Texto
		minimizar.TextSize = 20
		minimizar.ZIndex = 4
		minimizar.Parent = topo
		canto(minimizar,6)
	
		-- Bolinha com fantasminha para restaurar o popup
		local abrir = Instance.new("TextButton")
		abrir.Name = "GhostBolinha"
		abrir.Size = UDim2.fromOffset(52, 52)
		abrir.AnchorPoint = Vector2.new(1, 0.5)
		abrir.Position = UDim2.new(1, -20, 0.5, 0)
		abrir.BackgroundColor3 = TEMA.Azul
		abrir.Text = "👻"
		abrir.Font = Enum.Font.GothamBold
		abrir.TextSize = 30
		abrir.TextColor3 = TEMA.Texto
		abrir.Visible = false
		abrir.Active = true
		abrir.AutoButtonColor = true
		abrir.Parent = gui
		canto(abrir, 100)
	
		local bordaBolinha = Instance.new("UIStroke")
		bordaBolinha.Color = TEMA.Texto
		bordaBolinha.Thickness = 1.5
		bordaBolinha.Parent = abrir
	
		-- O popup e construido apenas durante a ativacao.
		gui.Enabled = false
	
		conectar(minimizar.MouseButton1Click, function()
			painel.Visible = false
			abrir.Visible = true
		end)
	
		conectar(abrir.MouseButton1Click, function()
			painel.Visible = true
			abrir.Visible = false
		end)
	
		--------------------------------------------------
		-- BLOQUEAR CLIQUES
		--------------------------------------------------
	
		local function dentro(pos,obj)
			if not obj.Visible then return false end
	
			local p = obj.AbsolutePosition
			local s = obj.AbsoluteSize
	
			return pos.X >= p.X
				and pos.X <= p.X+s.X
				and pos.Y >= p.Y
				and pos.Y <= p.Y+s.Y
		end
	
		funcaoMouse = function(pos)
			pos = pos or UIS:GetMouseLocation()
			if rodando and gui and gui.Enabled and (dentro(pos,painel) or dentro(pos,abrir)) then return true end
			if type(mouseAnterior) == "function" then return mouseAnterior(pos) end
			return false
		end
	
		_G.HPX_MouseSobrePainel = funcaoMouse
	
		--------------------------------------------------
		-- ARRASTAR
		--------------------------------------------------
	
		local arrastando = false
		local inicioMouse
		local inicioPos
		local toque
	
		conectar(topo.InputBegan,function(input)
			if input.UserInputType ~= Enum.UserInputType.MouseButton1
				and input.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
	
			if dentro(input.Position,minimizar) then return end
	
			arrastando = true
			inicioMouse = input.Position
			inicioPos = painel.Position
			toque = input.UserInputType == Enum.UserInputType.Touch
				and input or nil
		end)
	
		conectar(UIS.InputChanged,function(input)
			if not arrastando then return end
	
			if toque then
				if input ~= toque then return end
			elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then
				return
			end
	
			local delta = input.Position-inicioMouse
	
			painel.Position = UDim2.new(
				inicioPos.X.Scale,
				inicioPos.X.Offset+delta.X,
				inicioPos.Y.Scale,
				inicioPos.Y.Offset+delta.Y
			)
		end)
	
		conectar(UIS.InputEnded,function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1
				or (toque and input == toque) then
				arrastando = false
				toque = nil
			end
		end)
	
		--------------------------------------------------
		-- SLIDERS
		--------------------------------------------------
	
		local function slider(nome,y,minimo,maximo,inicial,callback)
			local area = Instance.new("Frame")
			area.Size = UDim2.new(1,-32,0,53)
			area.Position = UDim2.fromOffset(16,y)
			area.BackgroundTransparency = 1
			area.Active = true
			area.ZIndex = 2
			area.Parent = painel
	
			local label = texto(area,nome,12)
			label.Size = UDim2.new(1,-65,0,20)
			label.ZIndex = 3
	
			local valorLabel = texto(area,tostring(inicial),12)
			valorLabel.Size = UDim2.fromOffset(55,20)
			valorLabel.Position = UDim2.new(1,-55,0,0)
			valorLabel.TextXAlignment = Enum.TextXAlignment.Right
			valorLabel.ZIndex = 3
	
			local trilho = Instance.new("TextButton")
			trilho.Size = UDim2.new(1,-12,0,8)
			trilho.Position = UDim2.fromOffset(6,32)
			trilho.BackgroundColor3 = TEMA.Caixa
			trilho.BorderSizePixel = 0
			trilho.Text = ""
			trilho.AutoButtonColor = false
			trilho.ZIndex = 3
			trilho.Parent = area
			canto(trilho,5)
	
			local preenchimento = Instance.new("Frame")
			preenchimento.BackgroundColor3 = TEMA.Azul
			preenchimento.BorderSizePixel = 0
			preenchimento.ZIndex = 4
			preenchimento.Parent = trilho
			canto(preenchimento,5)
	
			local bolinha = Instance.new("TextButton")
			bolinha.Size = UDim2.fromOffset(16,16)
			bolinha.AnchorPoint = Vector2.new(0.5,0.5)
			bolinha.BackgroundColor3 = TEMA.Texto
			bolinha.Text = ""
			bolinha.AutoButtonColor = false
			bolinha.ZIndex = 5
			bolinha.Parent = trilho
			canto(bolinha,8)
	
			local segurando = false
			local toqueSlider
	
			local function atualizarPosicao(valor)
				local pct = (valor-minimo)/(maximo-minimo)
				preenchimento.Size = UDim2.fromScale(pct,1)
				bolinha.Position = UDim2.fromScale(pct,0.5)
				valorLabel.Text = tostring(valor)
			end
	
			atualizarPosicao(inicial)
	
			local function mudar(x)
				local pct = math.clamp(
					(x-trilho.AbsolutePosition.X)
						/math.max(trilho.AbsoluteSize.X,1),
					0,1
				)
	
				local valor = math.floor(
					minimo+pct*(maximo-minimo)+0.5
				)
	
				atualizarPosicao(valor)
				callback(valor)
			end
	
			local function iniciar(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1
					or input.UserInputType == Enum.UserInputType.Touch then
	
					segurando = true
					toqueSlider = input.UserInputType ==
						Enum.UserInputType.Touch and input or nil
					mudar(input.Position.X)
				end
			end
	
			conectar(trilho.InputBegan,iniciar)
			conectar(bolinha.InputBegan,iniciar)
	
			conectar(UIS.InputChanged,function(input)
				if not segurando then return end
	
				if toqueSlider then
					if input ~= toqueSlider then return end
				elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then
					return
				end
	
				mudar(input.Position.X)
			end)
	
			conectar(UIS.InputEnded,function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1
					or (toqueSlider and input == toqueSlider) then
					segurando = false
					toqueSlider = nil
				end
			end)
		end
	
		slider("Transparência",65,0,95,CFG.Transparencia,function(v)
			CFG.Transparencia = v
			atualizarTodos()
		end)
	
		slider("Intensidade da cor",126,0,100,CFG.Intensidade,function(v)
			CFG.Intensidade = v
			atualizarTodos()
		end)
	
		--------------------------------------------------
		-- SELETOR HEX
		--------------------------------------------------
	
		local labelCor = texto(painel,"Cor do fantasma (HEX)",12)
		labelCor.Position = UDim2.fromOffset(16,192)
		labelCor.Size = UDim2.fromOffset(260,22)
		labelCor.ZIndex = 3
	
		local previa = Instance.new("Frame")
		previa.Size = UDim2.fromOffset(42,36)
		previa.Position = UDim2.fromOffset(16,220)
		previa.BackgroundColor3 = CFG.CorFantasma
		previa.BorderSizePixel = 0
		previa.ZIndex = 3
		previa.Parent = painel
		canto(previa,7)
	
		local hexBox = Instance.new("TextBox")
		hexBox.Size = UDim2.fromOffset(142,36)
		hexBox.Position = UDim2.fromOffset(68,220)
		hexBox.BackgroundColor3 = TEMA.Secundario
		hexBox.TextColor3 = TEMA.Texto
		hexBox.PlaceholderText = "#78CDFF"
		hexBox.PlaceholderColor3 = TEMA.Apagado
		hexBox.Text = "#" .. CFG.CorFantasma:ToHex():upper()
		hexBox.Font = Enum.Font.GothamBold
		hexBox.TextSize = 14
		hexBox.ClearTextOnFocus = false
		hexBox.BorderSizePixel = 0
		hexBox.Active = true
		hexBox.ZIndex = 3
		hexBox.Parent = painel
		canto(hexBox,7)
	
		local aplicar = Instance.new("TextButton")
		aplicar.Size = UDim2.fromOffset(64,36)
		aplicar.Position = UDim2.fromOffset(220,220)
		aplicar.BackgroundColor3 = TEMA.Azul
		aplicar.Text = "OK"
		aplicar.TextColor3 = TEMA.Texto
		aplicar.Font = Enum.Font.GothamBold
		aplicar.TextSize = 13
		aplicar.ZIndex = 3
		aplicar.Parent = painel
		canto(aplicar,7)
	
		local function aplicarHex(codigo)
			codigo = codigo:gsub("%s+","")
				:gsub("#",""):upper()
	
			if #codigo ~= 6 or codigo:find("[^0-9A-F]") then
				hexBox.TextColor3 = Color3.fromRGB(255,90,90)
				return
			end
	
			local ok,cor = pcall(function()
				return Color3.fromHex(codigo)
			end)
	
			if not ok then return end
	
			CFG.CorFantasma = cor
			previa.BackgroundColor3 = cor
			hexBox.Text = "#"..codigo
			hexBox.TextColor3 = TEMA.Texto
	
			atualizarTodos()
		end
	
		conectar(aplicar.MouseButton1Click,function()
			aplicarHex(hexBox.Text)
		end)
	
		conectar(hexBox.FocusLost,function(enter)
			if enter then aplicarHex(hexBox.Text) end
		end)
	
		local cores = {
			"#78CDFF",
			"#FF66AA",
			"#AA77FF",
			"#00FF99",
			"#FFFFFF"
		}
	
		for i,codigo in ipairs(cores) do
			local btn = Instance.new("TextButton")
			btn.Size = UDim2.fromOffset(31,24)
			btn.Position = UDim2.fromOffset(
				16+(i-1)*47,272
			)
			btn.BackgroundColor3 = Color3.fromHex(
				codigo:sub(2)
			)
			btn.Text = ""
			btn.ZIndex = 3
			btn.Parent = painel
			canto(btn,6)
	
			conectar(btn.MouseButton1Click,function()
				aplicarHex(codigo)
			end)
		end
	
		--------------------------------------------------
		-- TOGGLE
		--------------------------------------------------
	
		local toggle = Instance.new("TextButton")
		toggle.Size = UDim2.new(1,-32,0,38)
		toggle.Position = UDim2.fromOffset(16,312)
		toggle.BackgroundColor3 = CFG.Mostrar and TEMA.Azul or TEMA.Caixa
		toggle.Text = CFG.Mostrar and "FANTASMAS: VISÍVEIS" or "FANTASMAS: OCULTOS"
		toggle.Font = Enum.Font.GothamBold
		toggle.TextSize = 12
		toggle.TextColor3 = TEMA.Texto
		toggle.ZIndex = 3
		toggle.Parent = painel
		canto(toggle,8)
	
		conectar(toggle.MouseButton1Click,function()
			CFG.Mostrar = not CFG.Mostrar
	
			toggle.Text = CFG.Mostrar
				and "FANTASMAS: VISÍVEIS"
				or "FANTASMAS: OCULTOS"
	
			toggle.BackgroundColor3 = CFG.Mostrar
				and TEMA.Azul
				or TEMA.Caixa
	
			for _,info in pairs(registros) do
				mostrar(info,info.detectado and CFG.Mostrar)
			end
		end)
	
		function controller.Abrir()
			if not rodando then return false end
			gui.Enabled = true
			painel.Visible = true
			abrir.Visible = false
			return true
		end
		function controller.Fechar()
			if not rodando then return false end
			gui.Enabled = false
			return true
		end
		function controller.Alternar()
			if not rodando then return false end
			if gui.Enabled then controller.Fechar() else controller.Abrir() end
			return gui.Enabled
		end
		function controller.EstaAberto()
			return rodando and gui ~= nil and gui.Enabled
		end
		pararRuntime = function() startup.setEnabled(false) end
		_G.HPX_AzulStop = pararRuntime
		_G.HPX_GhostPopup = controller
		conectar(Players.PlayerAdded, configurarPlayer)
		conectar(Players.PlayerRemoving, removerPlayer)
		for _, player in ipairs(Players:GetPlayers()) do configurarPlayer(player) end
		return controller
	end
	
	-- Desligado, apenas os eventos do botao e do atalho ficam conectados.
	local UIS = game:GetService("UserInputService")
	local botao = script.Parent
	assert(botao and botao:IsA("GuiButton"), "Coloque este LocalScript dentro de FantasmaVerButton.")
	
	local anterior = _G.HPX_GhostBootstrap
	if type(anterior) == "table" and type(anterior.cancel) == "function" then anterior.cancel() end
	if type(_G.HPX_AzulStop) == "function" then pcall(_G.HPX_AzulStop) end
	
	_G.HPX_Atalhos = _G.HPX_Atalhos or {}
	local registros = _G.HPX_Atalhos
	local NOME = "VerFantasma"
	local corOriginal = botao.BackgroundColor3
	local corAtiva = Color3.fromRGB(0, 170, 0)
	local keybutton = botao:FindFirstChild("keybutton") or botao:FindFirstChild("atalhoButton")
		or botao:FindFirstChild("key") or botao:FindFirstChild("tecla")
	if keybutton and not (keybutton:IsA("TextBox") or keybutton:IsA("TextButton") or keybutton:IsA("TextLabel")) then
		keybutton = keybutton:FindFirstChildWhichIsA("TextBox", true)
			or keybutton:FindFirstChildWhichIsA("TextButton", true)
			or keybutton:FindFirstChildWhichIsA("TextLabel", true)
	end
	local startup = { enabled = false, vivo = true, conexoes = {} }
	_G.HPX_GhostBootstrap = startup
	local teclaAtual, escolhendo, editandoTexto, keyPress = nil, false, false, false
	local suppressedKey
	local digitos = { Zero = "0", One = "1", Two = "2", Three = "3", Four = "4",
		Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9" }
	local aviso = 0
	local function ligar(sinal, fn)
		local c = sinal:Connect(fn)
		table.insert(startup.conexoes, c)
		return c
	end
	local function atualizarBotao()
		if not botao.Parent then return end
		botao.BackgroundColor3 = startup.enabled and corAtiva or corOriginal
		botao:SetAttribute("HPXGhostEnabled", startup.enabled)
	end
	local function textoTecla(texto)
		if not keybutton or not keybutton.Parent then return end
		editandoTexto = true
		keybutton.Text = texto
		editandoTexto = false
	end
	local function atualizarTecla()
		textoTecla(teclaAtual and (digitos[teclaAtual.Name] or teclaAtual.Name) or "-")
	end
	local function teclaValida(tecla)
		return tecla and tecla ~= Enum.KeyCode.Unknown
			and (tecla.Name:match("^[A-Z0-9]$") ~= nil or digitos[tecla.Name] ~= nil)
	end
	local function confirmar(tecla)
		if not teclaValida(tecla) then return end
		local nome = tecla.Name
		if registros[nome] and registros[nome] ~= NOME then
			aviso = aviso + 1
			local atual = aviso
			textoTecla("USADA")
			task.delay(1.2, function()
				if startup.vivo and aviso == atual then atualizarTecla() end
			end)
			return
		end
		if teclaAtual and registros[teclaAtual.Name] == NOME then registros[teclaAtual.Name] = nil end
		teclaAtual = tecla
		suppressedKey = tecla
		registros[nome] = NOME
		escolhendo = false
		aviso = aviso + 1
		atualizarTecla()
		if keybutton and keybutton:IsA("TextBox") and keybutton:IsFocused() then keybutton:ReleaseFocus() end
	end
	function startup.setEnabled(value)
		if not startup.vivo then return end
		local enabled = value == true
		if enabled == startup.enabled then return end
		startup.enabled = enabled
		if enabled then
			local ok, controller = pcall(iniciarFantasma, startup)
			if ok and controller then
				controller.Abrir()
			else
				startup.enabled = false
				if startup.controller then startup.controller.Destroy() end
			end
		elseif startup.controller then
			startup.controller.Destroy()
		end
		atualizarBotao()
	end
	function startup.cancel()
		if not startup.vivo then return end
		startup.vivo = false
		startup.enabled = false
		if startup.controller then startup.controller.Destroy() end
		if teclaAtual and registros[teclaAtual.Name] == NOME then registros[teclaAtual.Name] = nil end
		for _, c in ipairs(startup.conexoes) do c:Disconnect() end
		table.clear(startup.conexoes)
		atualizarBotao()
		if _G.HPX_GhostBootstrap == startup then _G.HPX_GhostBootstrap = nil end
	end
	ligar(botao.Activated, function()
		if not escolhendo and not keyPress then startup.setEnabled(not startup.enabled) end
	end)
	if keybutton then
		ligar(keybutton.InputBegan, function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				keyPress = true
			end
		end)
		if keybutton:IsA("TextBox") then
			keybutton.ClearTextOnFocus = false
			ligar(keybutton.Focused, function() escolhendo = true; textoTecla("") end)
			ligar(keybutton:GetPropertyChangedSignal("Text"), function()
				if editandoTexto or not escolhendo then return end
				local letra = keybutton.Text:upper():match("[A-Z0-9]")
				if not letra then return end
				for nome, digito in pairs(digitos) do
					if digito == letra then confirmar(Enum.KeyCode[nome]); return end
				end
				confirmar(Enum.KeyCode[letra])
			end)
			ligar(keybutton.FocusLost, function() escolhendo = false; atualizarTecla() end)
		elseif keybutton:IsA("TextButton") then
			ligar(keybutton.Activated, function() escolhendo = true; textoTecla("...") end)
		end
	end
	ligar(UIS.InputBegan, function(input, processado)
		if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
		if escolhendo then
			if input.KeyCode == Enum.KeyCode.Escape then escolhendo = false; atualizarTecla()
			else confirmar(input.KeyCode) end
			return
		end
		if processado or UIS:GetFocusedTextBox() or input.KeyCode == suppressedKey then return end
		if teclaAtual and input.KeyCode == teclaAtual and registros[teclaAtual.Name] == NOME then
			startup.setEnabled(not startup.enabled)
		end
	end)
	ligar(UIS.InputEnded, function(input)
		if input.KeyCode == suppressedKey then suppressedKey = nil end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			task.defer(function() if startup.vivo then keyPress = false end end)
		end
	end)
	ligar(botao:GetAttributeChangedSignal("HPXGhostEnabled"), function()
		startup.setEnabled(botao:GetAttribute("HPXGhostEnabled") == true)
	end)
	ligar(script.Destroying, startup.cancel)
	ligar(botao.Destroying, startup.cancel)
	atualizarTecla()
	atualizarBotao()
	
end
local function UPHBNMQ_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.movi.ScrollingFrame.VoarButton.Fly
    local script = Instance.new("LocalScript")
    script.Name = "Fly"
    script.Parent = Converted["_VoarButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	print("[Hpxfly] luz.lua carregado; aguardando o botao Voar")
	
	local function isTouchInput(inputService)
		return inputService.TouchEnabled
			and (not inputService.KeyboardEnabled or inputService.PreferredInput == Enum.PreferredInput.Touch)
	end
	
	-- The controller is constructed only after a click on the panel's Voar button.
	local function initializeFly(activationButton, startup)
		local FlyController = {}
		local Players = game:GetService("Players")
		local RunService = game:GetService("RunService")
		local UserInputService = game:GetService("UserInputService")
		local TweenService = game:GetService("TweenService")
		local HttpService = game:GetService("HttpService")
		local SoundService = game:GetService("SoundService")
		local TextService = game:GetService("TextService")
		local localPlayer = Players.LocalPlayer
		if not game:IsLoaded() then
			game.Loaded:Wait()
		end
		while not localPlayer do
			task.wait()
			localPlayer = Players.LocalPlayer
		end
		-- Register the running instance only after initialization finishes. A stale
		-- RUNNING flag must not prevent a recreated panel from connecting its button.
		local runtime = {
			killed = false,
			guiOpen = false,
			guiOpenedOnce = false,
			hpxFlyEnabled = false,
			hpxCapturingFlyKey = false,
			fpTweeningOut = false,
			fpCameraGen = 0,
		}
		local function isMainFlyButtonEnabled()
			return not runtime.killed
				and not startup.cancelled
				and startup.enabled
				and runtime.hpxFlyEnabled
				and activationButton
				and activationButton.Parent
				and activationButton:GetAttribute("HPXFlyEnabled") == true
		end
		runtime.fadingTracks = {}
		runtime.suppressBlockDefaultAnimsUntil = 0
		runtime.replicatedIdleSwitchGeneration = 0
		local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
		local humanoid = character:WaitForChild("Humanoid")
		local rootPart = character:WaitForChild("HumanoidRootPart")
		local animator = humanoid:WaitForChild("Animator")
		if startup.cancelled or not activationButton.Parent then
			return
		end
		if humanoid.RigType ~= Enum.HumanoidRigType.R15 then
			return
		end
		local idleAnimations = {
			ChillLevitate = {
				AnimationId = "rbxassetid://125815409725539",
				Start = 1,
				End = 2.6,
				PlaybackSpeed = 0.5,
			},
			MustacheMark = {
				AnimationId = "rbxassetid://77807262438365",
				Start = 0.1,
				End = 3,
				PlaybackSpeed = 1,
			},
			ZombieMark = { AnimationId = "rbxassetid://75532269733454", Start = 0.1, End = 3, PlaybackSpeed = 1 },
			RelaxedFly = { AnimationId = "rbxassetid://132783162476851", Start = 0.1, End = 5, PlaybackSpeed = 1 },
			TrackSuitMark = {
				AnimationId = "rbxassetid://125313210961391",
				Start = 0.1,
				End = 4,
				PlaybackSpeed = 1,
			},
			LongHairMark = {
				AnimationId = "rbxassetid://101003076314239",
				Start = 0.1,
				End = 4,
				PlaybackSpeed = 1,
			},
			FlaxanMark = { AnimationId = "rbxassetid://108933593456838", Start = 0.1, End = 4, PlaybackSpeed = 1 },
			MasklessMark = {
				AnimationId = "rbxassetid://72952994235315",
				Start = 0.1,
				End = 4,
				PlaybackSpeed = 1,
			},
			ViltrimiteMark = {
				AnimationId = "rbxassetid://124574039035034",
				Start = 0.1,
				End = 5,
				PlaybackSpeed = 1,
			},
			PrisonerMark = {
				AnimationId = "rbxassetid://98385196315632",
				Start = 1,
				End = 4,
				PlaybackSpeed = 0.6,
			},
			TargetMark = {
				AnimationId = "rbxassetid://122741335712327",
				Start = 1,
				End = 5.5,
				PlaybackSpeed = 0.6,
			},
			NoGoggles = { AnimationId = "rbxassetid://77715558557237", Start = 1, End = 5, PlaybackSpeed = 0.7 },
			SheistyMark = {
				AnimationId = "rbxassetid://121605966423204",
				Start = 1,
				End = 3.9,
				PlaybackSpeed = 0.6,
			},
			AnnoyedIdle = {
				AnimationId = "rbxassetid://93326430026112",
				Start = 0.2,
				End = 3,
				PlaybackSpeed = 1.2,
			},
			UpsideDown = { AnimationId = "rbxassetid://100566641677826", Start = 0.1, End = 3, PlaybackSpeed = 1 },
			Conquest = {
				AnimationId = "rbxassetid://91850736796162",
				Start = 0.5,
				End = 2.5,
				PlaybackSpeed = 0.7,
			},
			MohawkMark = {
				AnimationId = "rbxassetid://116733977004098",
				Start = 0.5,
				End = 3.5,
				PlaybackSpeed = 1,
			},
			BulletProofMark = {
				AnimationId = "rbxassetid://95218435498795",
				Start = 0.5,
				End = 3.5,
				PlaybackSpeed = 1,
			},
			Sinisterv3 = {
				AnimationId = "rbxassetid://110525048751383",
				Start = 0.5,
				End = 3.5,
				PlaybackSpeed = 1,
			},
			BaldMark = {
				AnimationId = "rbxassetid://76797102013719",
				Start = 0.5,
				End = 3.5,
				PlaybackSpeed = 1,
			},
			ViltrimiteIdle = {
				AnimationId = "rbxassetid://92901321263182",
				Start = 0.1,
				End = 4,
				PlaybackSpeed = 1,
			},
			Thragg = { AnimationId = "rbxassetid://114708567078493", Start = 0, End = 2, PlaybackSpeed = 0.3 },
			CasualFloat = {
				AnimationId = "rbxassetid://130104867308995",
				Start = 0.1,
				End = 2.8,
				PlaybackSpeed = 0.6,
			},
			Sinister2 = { AnimationId = "rbxassetid://120442396223948", Start = 0.1, End = 2, PlaybackSpeed = 1 },
			BasicIdle = { AnimationId = "rbxassetid://95101792406607", Start = 0.1, End = 2, PlaybackSpeed = 0.3 },
			PreparedIdle = {
				AnimationId = "rbxassetid://74775170766222",
				Start = 0.1,
				End = 3,
				PlaybackSpeed = 0.3,
			},
			MainInvincible = {
				AnimationId = "rbxassetid://85659907860049",
				Start = 1.6,
				End = 3,
				PlaybackSpeed = 1,
			},
			HomelanderV2 = {
				AnimationId = "rbxassetid://126046533185038",
				Start = 0.1,
				End = 4,
				PlaybackSpeed = 1,
			},
			IntimidatingFly = {
				AnimationId = "rbxassetid://113644780745425",
				Start = 0,
				End = 3,
				PlaybackSpeed = 1,
			},
			OmniMan = { AnimationId = "rbxassetid://117018025684593", Start = 0, End = 2, PlaybackSpeed = 0.8 },
			SmugFly = { AnimationId = "rbxassetid://83065143783783", Start = 0, End = 4, PlaybackSpeed = 0.9 },
			MetroMan = { AnimationId = "rbxassetid://112816775283756", Start = 0, End = 3, PlaybackSpeed = 1 },
			LaidBackFlight = {
				AnimationId = "rbxassetid://130754299055067",
				Start = 0,
				End = 3,
				PlaybackSpeed = 1,
			},
			AuraFarming = {
				AnimationId = "rbxassetid://125294976115462",
				Start = 0,
				End = 4,
				PlaybackSpeed = 1,
			},
			DemonicFlight = {
				AnimationId = "rbxassetid://98789048056989",
				Start = 0,
				End = 4,
				PlaybackSpeed = 1,
			},
			CockyFlight = {
				AnimationId = "rbxassetid://121210361161914",
				Start = 0,
				End = 3,
				PlaybackSpeed = 1,
			},
			MainMarkII = { AnimationId = "rbxassetid://74775071938710", Start = 0, End = 4, PlaybackSpeed = 1 },
			AggressiveFlight = {
				AnimationId = "rbxassetid://95062290362918",
				Start = 0,
				End = 3,
				PlaybackSpeed = 1,
			},
			AltMark19 = { AnimationId = "rbxassetid://133330377145015", Start = 0, End = 4, PlaybackSpeed = 1 },
			LuffyGear5 = { AnimationId = "rbxassetid://87158263011660", Start = 0, End = 4, PlaybackSpeed = 1 },
			SpiderManPose = { AnimationId = "rbxassetid://117370624301002", Start = 0, End = 4, PlaybackSpeed = 1 },
			Aizen = { AnimationId = "rbxassetid://83896268225208", Start = 0, End = 4, PlaybackSpeed = 1 },
		}
		local D = {
			Sinister2 = true,
			ViltrimiteMark = true,
			MustacheMark = true,
			Thragg = true,
			ZombieMark = true,
			RelaxedFly = true,
			AnnoyedIdle = true,
			BulletProofMark = true,
			LongHairMark = true,
			Sinisterv3 = true,
			MasklessMark = true,
			FlaxanMark = true,
			IntimidatingFly = true,
			OmniMan = true,
			SmugFly = true,
			MetroMan = true,
			LaidBackFlight = true,
			AuraFarming = true,
			DemonicFlight = true,
			CockyFlight = true,
			MainMarkII = true,
			AggressiveFlight = true,
			AltMark19 = true,
			LuffyGear5 = true,
			SpiderManPose = true,
			Aizen = true,
		}
		runtime.LEGACY_FORMAT_IDLES = {
			Conquest = true,
			ChillLevitate = true,
			CasualFloat = true,
			MohawkMark = true,
			BaldMark = true,
			PrisonerMark = true,
			TargetMark = true,
			SheistyMark = true,
			LuffyGear5 = true,
			UpsideDown = true,
			PreparedIdle = true,
			BasicIdle = true,
			ViltrimiteIdle = true,
		}
		runtime.SLOW_REPLICATION_IDLES = { TrackSuitMark = true, NoGoggles = true }
		local B = {
			{ label = "CASUAL", names = { "RelaxedFly", "LaidBackFlight", "ChillLevitate", "CasualFloat" } },
			{ label = "CONFIANTE E ESTILOSO", names = { "CockyFlight", "SmugFly", "AuraFarming" } },
			{
				label = "INTENSO",
				names = { "IntimidatingFly", "AnnoyedIdle", "DemonicFlight", "AggressiveFlight", "Conquest" },
			},
			{
				label = "MARCAS E VARIAÇÕES",
				names = {
					"ViltrimiteMark",
					"TrackSuitMark",
					"BaldMark",
					"LongHairMark",
					"FlaxanMark",
					"MasklessMark",
					"BulletProofMark",
					"PrisonerMark",
					"TargetMark",
					"SheistyMark",
					"NoGoggles",
					"AltMark19",
					"MainMarkII",
					"MainInvincible",
					"MohawkMark",
					"MustacheMark",
					"Sinister2",
					"Sinisterv3",
					"ZombieMark",
				},
			},
			{
				label = "POSES EXCLUSIVAS",
				names = {
					"UpsideDown",
					"Thragg",
					"PreparedIdle",
					"BasicIdle",
					"ViltrimiteIdle",
					"MetroMan",
					"OmniMan",
					"SpiderManPose",
				},
			},
			{ label = "ANIME", names = { "Aizen", "LuffyGear5" } },
			{ label = "HOMELANDER", names = { "HomelanderV2" } },
		}
		local Z = {
			MustacheMark = "Marca de Bigode",
			Thragg = "Thragg",
			RelaxedFly = "Voo Relaxado",
			ZombieMark = "Marca Zumbi",
			ChillLevitate = "Levitação Relaxante",
			ViltrimiteMark = "Marca Viltrimite",
			NoGoggles = "Sem Óculos",
			TargetMark = "Marca Alvo",
			Sinisterv3 = "Sinistro v3",
			TrackSuitMark = "Marca de Moletom",
			BaldMark = "Marca Careca",
			LongHairMark = "Marca Cabelo Longo",
			FlaxanMark = "Marca Flaxan",
			MasklessMark = "Marca Sem Máscara",
			BulletProofMark = "Marca Blindada",
			PrisonerMark = "Marca Prisioneiro",
			UpsideDown = "De Cabeça para Baixo",
			CasualFloat = "Flutuação Casual",
			SheistyMark = "Marca Suspeita",
			PreparedIdle = "Pose Preparada",
			AnnoyedIdle = "Pose Irritada",
			ViltrimiteIdle = "Pose Viltrimite",
			Sinister2 = "Sinistro 2",
			Conquest = "Conquista",
			MohawkMark = "Marca Moicano",
			MainInvincible = "Principal Hpxfly",
			BasicIdle = "Pose Básica",
			HomelanderV2 = "Pose do Homelander",
			IntimidatingFly = "Voo Intimidante",
			OmniMan = "Homem Omni",
			SmugFly = "Voo Confiante",
			MetroMan = "Homem Metro",
			LaidBackFlight = "Voo Tranquilo",
			AuraFarming = "Coleta de Aura",
			DemonicFlight = "Voo Demoníaco",
			CockyFlight = "Voo Arrogante",
			MainMarkII = "Marca Principal II",
			AggressiveFlight = "Voo Agressivo",
			AltMark19 = "Marca Alternativa 19",
			LuffyGear5 = "Gear 5 Luffy",
			SpiderManPose = "Pose do Homem-Aranha",
		}
		local F = {
			Homelander = { AnimationId = "rbxassetid://123190971900678", LiftStart = 0.7, LiftEnd = 1.9 },
			Backflip = { AnimationId = "rbxassetid://117373674181293", LiftStart = 0.3, LiftEnd = 1.3 },
			StandardJump = { AnimationId = "rbxassetid://114876124622442", LiftStart = 0.5, LiftEnd = 1.4 },
			SuperheroTakeoff = { AnimationId = "rbxassetid://121819878437751", LiftStart = 0.7, LiftEnd = 1.4 },
			SuperheroTakeoff2 = { AnimationId = "rbxassetid://91788124131212", LiftStart = 0.4, LiftEnd = 1 },
			YujiJumps = {
				AnimationId = "rbxassetid://139982320267456",
				LiftStart = 1,
				LiftEnd = 1.6,
				BlendToIdle = true,
			},
			CleanTakeoff = { AnimationId = "rbxassetid://113636384951824", LiftStart = 0.7, LiftEnd = 1.4 },
		}
		local v = {
			"Homelander",
			"Backflip",
			"StandardJump",
			"SuperheroTakeoff",
			"SuperheroTakeoff2",
			"YujiJumps",
			"CleanTakeoff",
		}
		local q = {
			Homelander = "Homelander",
			Backflip = "Mortal",
			StandardJump = "Salto Padrão",
			SuperheroTakeoff = "Decolagem de Super-herói",
			SuperheroTakeoff2 = "Decolagem de Super-herói 2",
			YujiJumps = "Saltos do Yuji",
			CleanTakeoff = "Decolagem Limpa",
		}
		local h = {
			{ id = "HL1", name = "Acelerador Homelander 1", animId = "rbxassetid://115250948577308", speed = 1 },
			{ id = "HL2", name = "Acelerador Homelander 2", animId = "rbxassetid://92365791487740", speed = 1 },
			{ id = "HL3", name = "Acelerador Homelander 3", animId = "rbxassetid://133595981289603", speed = 1 },
			{ id = "HL4", name = "Acelerador Homelander 4", animId = "rbxassetid://101291673584393", speed = 1 },
			{ id = "OM1", name = "Acelerador Marca Omni 1", animId = "rbxassetid://101291673584393", speed = 1 },
			{ id = "OM2", name = "Acelerador Marca Omni 2", animId = "rbxassetid://99148979036185", speed = 1 },
			{ id = "OM3", name = "Acelerador Marca Omni 3", animId = "rbxassetid://122539086743264", speed = 1 },
			{ id = "OM4", name = "Acelerador Marca Omni 4", animId = "rbxassetid://135173907834391", speed = 1 },
			{ id = "SB1", name = "Acelerador Simples", animId = "rbxassetid://80551120256872", speed = 1 },
			{ id = "SB2", name = "Acelerador Simples II", animId = "rbxassetid://140087168717341", speed = 1 },
			{ id = "TY1", name = "Acelerador Estilizado", animId = "rbxassetid://137006704296145", speed = 1 },
			{ id = "CAT1", name = "Acelerador Gato 1", animId = "rbxassetid://115467469253904", speed = 1 },
			{ id = "CAT2", name = "Acelerador Gato 2", animId = "rbxassetid://139048574848085", speed = 1 },
			{ id = "SUB1", name = "Subaru - Subindo Escadas", animId = "rbxassetid://94802123174526", speed = 1 },
			{ id = "SM1", name = "Acelerador Marca Listrada", animId = "rbxassetid://106345021112927", speed = 1 },
			{ id = "AG1", name = "Acelerador Agressivo", animId = "rbxassetid://120303626369803", speed = 1 },
			{
				id = "IS1",
				name = "Voo Show do Hpxfly",
				animId = "rbxassetid://119001805544665",
				speed = 1,
			},
		}
		local W = {}
		for U, C in ipairs(h) do
			W[C.id] = C
		end
		local c = {
			Homelander = { "HL1", "HL2", "HL3", "HL4" },
			["Omni-Mark"] = { "OM1", "OM2", "OM3", "OM4" },
			Spotlight = { "SB1", "TY1", "AG1", "IS1" },
			Gato = { "CAT1", "CAT2" },
			Subaru = { "SUB1", "SUB1", "SUB1", "SUB1" },
		}
		local f = { "Homelander", "Omni-Mark", "Spotlight", "Gato", "Subaru" }
		local d = "Subaru"
		local y = { "SUB1", "SUB1", "SUB1", "SUB1" }
		local w = {
			{ AnimationId = "rbxassetid://101291673584393", PlaybackSpeed = 1 },
			{ AnimationId = "rbxassetid://99148979036185", PlaybackSpeed = 1 },
			{ AnimationId = "rbxassetid://122539086743264", PlaybackSpeed = 1 },
			{ AnimationId = "rbxassetid://135173907834391", PlaybackSpeed = 1 },
		}
		function FlyController.applyBoostAnimSelections()
			for U = 1, 4, 1 do
				local C = W[y[U]]
				if C then
					w[U].AnimationId = C.animId
					w[U].PlaybackSpeed = C.speed
				end
			end
		end
		local flightConfig = {
			TILT_GYRO_ANGLE = 12,
			BACK_TILT_ANGLE = 20,
			BASE_SPEED = 50,
			BOOST_SPEEDS = { 100, 250, 400, 600 },
			CRASH_SPEED_THRESHOLD = 55,
			CRASH_CONTACT_THRESHOLD = 2.5,
			BOOST_CHARGE_TIMES = { 0.5, 0.45, 0.1, 0 },
			BOOST_CHARGE_FACTORS = { 0.12, 0.12, 0.65, 1 },
			FOV_BASE = 70,
			FOV_WALKING = 75,
			FOV_CRUISE = 82,
			FOV_BOOST1 = 92,
			FOV_BOOST2 = 105,
			FOV_BOOST3 = 118,
			FOV_BOOST4 = 135,
			FOV_LERP_SPEED = 6,
			CRASH_DIVE_ANGLE_DEFAULT = 55,
			SKIM_HEIGHT = 2,
			SKIM_MIN_GAP = 0.8,
			BOOST_SWAY_ROLL = math.rad(12),
			BOOST_SWAY_SPEED = 2.2,
			BOOST_BANK_ROLL = math.rad(30),
			BOOST_TURN_YAW = math.rad(10),
			LEAN_SMOOTHING = 6,
			CAM_TURN_FULL_RATE = math.rad(160),
			SPIRAL_DURATION = 1.1,
			SPIRAL_MIN_GAP = 6,
			SPIRAL_MAX_GAP = 14,
			LEAN_ROLL_START = 0.5,
			LEAN_ROLL_CHANCE = 0.7,
			ROLL_COOLDOWN = 1.5,
			FLUCT_AMOUNT = 0.07,
			BODY_SHAKE_MAX = 5,
			LAND_SHAKE_PER_STUD = 0.0125,
			LAND_SHAKE_MIN = 0.08,
			LAND_SHAKE_MAX = 0.75,
			LAND_SCAN_RANGE = 100,
			LAND_FOOT_THRESHOLD = 0.5,
			LAND_FAST_THRESHOLD = 20,
			LAND_SLOW_THRESHOLD = 5,
			LAND_MAX_SPEED = 220,
			LAND_SLOW_SPEED = 10,
			LAND_HEIGHT_SCALE = 0.55,
			HEAD_PART_NAME = "Head",
			FP_SENSITIVITY = 0.004,
			KEY_TOGGLE = Enum.KeyCode.F,
			KEY_FORWARD = Enum.KeyCode.W,
			KEY_BACK = Enum.KeyCode.S,
			KEY_LEFT = Enum.KeyCode.A,
			KEY_RIGHT = Enum.KeyCode.D,
			KEY_UP = Enum.KeyCode.Space,
			KEY_DOWN = Enum.KeyCode.LeftControl,
			KEY_BOOST = Enum.KeyCode.Q,
			KEY_MENU = Enum.KeyCode.M,
			KEY_QUICK_CRASH = Enum.KeyCode.C,
			KEY_QUICK_WALL = Enum.KeyCode.Y,
			KEY_QUICK_FP = Enum.KeyCode.V,
			SCRIPT_VERSION = "v2.0",
			VERSION_CHECK_URL = "https://raw.githubusercontent.com/396abc/Script/refs/heads/main/InvincibleFlyVersionPC.lua",
			CRASH_ANIM_ID = "rbxassetid://110827092007294",
			CRASH_SOUND_ID = "rbxassetid://136318713426170",
			NOTIFICATION_SOUND_ID = "rbxassetid://131390520971848",
			WALL_SFX_FLASHBANG = "rbxassetid://18939003571",
			WALL_SFX_IMPACT_EXTRA = "rbxassetid://128515243701252",
			WALL_FLASH_MIN_ALPHA = 0.5,
			WALL_FLASH_MAX_ALPHA = 0.97,
			WALL_FLASH_MIN_DURATION = 5,
			WALL_FLASH_MAX_DURATION = 20,
		}
		local flightState = {
			flying = false,
			transitioning = false,
			boostLevel = 0,
			wasMoving = false,
			isCharging = false,
			speedScale = 1,
			currentFOV = flightConfig.FOV_BASE,
			isFirstPerson = false,
			fpWanted = false,
			fpYaw = 0,
			fpPitch = 0,
			takingOff = false,
			crashEnabled = true,
			takeoffsEnabled = true,
			smoothLandingsEnabled = true,
			hoverEnabled = true,
			sfxEnabled = true,
			sfxVolume = 1,
			vfxEnabled = true,
			wallImpactEnabled = true,
			boostShakeIntensity = 1,
			boostChargeDelayEnabled = true,
			idlePendingRefly = false,
			quickTogglesEnabled = false,
			driftAmount = 0,
			lastBoostedTime = 0,
			fpShakePitch = 0,
			fpShakeYaw = 0,
			fpShakeRoll = 0,
			fpShakeOffsetX = 0,
			fpShakeOffsetY = 0,
			fpShakeTrauma = 0,
			isDead = false,
		}
		function FlyController.isSubaruBoostActive()
			local level = flightState.boostLevel
			return flightState.flying and level >= 1 and level <= 4 and y[level] == "SUB1"
		end
		local movementKeys = { F = 0, B = 0, L = 0, R = 0, U = 0, D = 0 }
		function FlyController.readTouchStick()
			-- O PlayerModule mais novo publica o movimento pelo Input Action System.
			local moveAction = runtime.touchMoveAction
			if not (moveAction and moveAction.Parent) and os.clock() >= (runtime.nextTouchActionLookup or 0) then
				runtime.nextTouchActionLookup = os.clock() + 1
				local starterModule = game:GetService("StarterPlayer"):FindFirstChild("PlayerModule")
				local contexts = localPlayer:FindFirstChild("InputContexts")
					or (starterModule and starterModule:FindFirstChild("InputContexts"))
				local characterContext = contexts and contexts:FindFirstChild("CharacterContext")
				local candidate = characterContext and characterContext:FindFirstChild("MoveAction")
				moveAction = candidate and candidate:IsA("InputAction") and candidate or nil
				runtime.touchMoveAction = moveAction
			end
			if moveAction and moveAction.Parent and moveAction.Enabled then
				local axis = moveAction:GetState()
				if typeof(axis) == "Vector2" then
					return Vector3.new(axis.X, 0, -axis.Y)
				end
			end
	
			-- No PlayerModule classico, o vetor do thumbstick ja e relativo a camera.
			if not runtime.lookedUpTouchControls then
				runtime.lookedUpTouchControls = true
				task.defer(function()
					local playerScripts = localPlayer:FindFirstChildOfClass("PlayerScripts")
					local playerModule = playerScripts and playerScripts:FindFirstChild("PlayerModule")
					if not playerModule or not playerModule:IsA("ModuleScript") then return end
					local ok, controls = pcall(function()
						return require(playerModule):GetControls()
					end)
					if ok and type(controls) == "table" and type(controls.GetMoveVector) == "function" then
						runtime.touchControls = controls
					end
				end)
			end
			if runtime.touchControls then
				local axis = runtime.touchControls:GetMoveVector()
				if typeof(axis) == "Vector3" then
					return Vector3.new(axis.X, 0, axis.Z)
				end
			end
			return nil
		end
		function FlyController.getMovementInput(cameraFrame)
			local keys = Vector3.new(
				movementKeys.L + movementKeys.R,
				movementKeys.U + movementKeys.D,
				movementKeys.F + movementKeys.B
			)
			if keys.Magnitude > 0 or not isTouchInput(UserInputService) then
				return keys, 1
			end
			local stick = FlyController.readTouchStick()
			if not stick and humanoid and cameraFrame then
				local direction = humanoid.MoveDirection
				local right = cameraFrame.RightVector
				local flatRight = Vector3.new(right.X, 0, right.Z)
				if flatRight.Magnitude > 0.001 then
					flatRight = flatRight.Unit
					local flatForward = Vector3.new(flatRight.Z, 0, -flatRight.X)
					stick = Vector3.new(direction:Dot(flatRight), 0, -direction:Dot(flatForward))
				end
			end
			stick = stick or Vector3.zero
			return stick, math.min(stick.Magnitude, 1)
		end
		function FlyController.updateBoostLevel(level)
			flightState.boostLevel = level
			if startup.onBoostLevelChanged then
				startup.onBoostLevelChanged(level)
			end
		end
		local r = 1
		local k = 1
		local m = 1
		local M = 1
		local T = 1
		local a = 0.8
		local z = 2.9
		local S = a
		local K = z
		local b, I
		local x = {}
		local g = { active = nil, replicated = nil, lastTiltDir = 0 }
		local R = "RelaxedFly"
		local s = "Homelander"
		local j = nil
		local firstPersonState = { conn = nil, mouseConn = nil, hidden = {} }
		local G = (isfile and (isfolder and (writefile and (readfile and makefolder)))) and true or false
		do
			local function U(U, C)
				if type(U) ~= "function" then
					return U
				end
				return function(J, ...)
					if type(J) ~= "string" then
						return C
					end
					local E, N = pcall(U, J, ...)
					if E then
						return N
					end
					return C
				end
			end
			isfolder = U(isfolder, false)
			isfile = U(isfile, false)
			makefolder = U(makefolder, nil)
			writefile = U(writefile, nil)
			readfile = U(readfile, nil)
		end
		runtime.SETTINGS_DIR = "InvincibleFly_FE"
		runtime.SETTINGS_FILE = "InvincibleFly_FE/settings.json"
		function runtime.ensureSettingsFolder()
			local U = runtime.SETTINGS_DIR
			if type(U) ~= "string" or U == "" then
				U = "InvincibleFly_FE"
			end
			if type(isfolder) ~= "function" or type(makefolder) ~= "function" then
				return false
			end
			local C, J = pcall(isfolder, U)
			if C and J == true then
				return true
			end
			pcall(makefolder, U)
			local E, N = pcall(isfolder, U)
			return E and N == true
		end
		runtime.ANNOUNCE_FILE = "InvincibleFly_FE/v15_announcement_read.json"
		local n = {
			{ id = "fly", label = "Alternar Voo", labelKey = "bind_fly", cfg = "KEY_TOGGLE", default = "F" },
			{ id = "boost", label = "Alternar Acelerador", labelKey = "bind_boost", cfg = "KEY_BOOST", default = "Q" },
			{ id = "up", label = "Subir", labelKey = "bind_up", cfg = "KEY_UP", default = "Space" },
			{
				id = "down",
				label = "Descer",
				labelKey = "bind_down",
				cfg = "KEY_DOWN",
				default = "LeftControl",
			},
			{
				id = "quickCrash",
				label = "Alternar Quedas",
				labelKey = "label_quick_toggle_crash",
				cfg = "KEY_QUICK_CRASH",
				default = "C",
				quickToggle = true,
			},
			{
				id = "quickWall",
				label = "Alternar Impactos",
				labelKey = "label_quick_toggle_wall",
				cfg = "KEY_QUICK_WALL",
				default = "Y",
				quickToggle = true,
			},
			{
				id = "quickFp",
				label = "Alternar Primeira Pessoa",
				labelKey = "label_quick_toggle_fp",
				cfg = "KEY_QUICK_FP",
				default = "V",
				quickToggle = true,
			},
		}
		local i = { "KEY_FORWARD", "KEY_BACK", "KEY_LEFT", "KEY_RIGHT" }
		function FlyController.isShiftKeyName(name)
			return name == "LeftShift" or name == "RightShift"
		end
		function FlyController.defaultSettings()
			local U = {
				binds = {},
				enableFlyKey = "Unbound",
				crashEnabled = true,
				takeoffsEnabled = true,
				smoothLandingsEnabled = true,
				hoverEnabled = true,
				sfxEnabled = true,
				vfxEnabled = true,
				wallImpactEnabled = false,
				fpWanted = false,
				boostShakeIntensity = 1,
				boostChargeDelayEnabled = true,
				quickTogglesEnabled = false,
				driftAmount = 0,
				crashDiveAngle = 55,
				speedFluctuation = true,
				camBankEnabled = true,
				leanRollsEnabled = false,
				spiralsEnabled = false,
				bodyShake = 1,
				wallDefaultOffApplied = true,
				diveDefault55Applied = true,
				currentIdle = "RelaxedFly",
				currentTakeoff = "Homelander",
				boostPreset = "Subaru",
				boostLevelIds = { "SUB1", "SUB1", "SUB1", "SUB1" },
				subaruImpulse1Applied = true,
				speedMultipliers = { Base = 1, Boost1 = 1, Boost2 = 1, Boost3 = 1, Boost4 = 1 },
				hover = { Height = a, Speed = z },
			}
			for C, J in ipairs(n) do
				U.binds[J.id] = J.default
			end
			return U
		end
		function FlyController.saveSettings(U)
			if not G then
				return
			end
			pcall(function()
				writefile(runtime.SETTINGS_FILE, HttpService:JSONEncode(U))
			end)
		end
		function FlyController.loadSettingsFile()
			local C = FlyController.defaultSettings()
			if not G then
				return C
			end
			pcall(function()
				runtime.ensureSettingsFolder()
				if not isfile(runtime.SETTINGS_FILE) then
					writefile(runtime.SETTINGS_FILE, HttpService:JSONEncode(C))
				end
			end)
			pcall(function()
				local U = HttpService:JSONDecode(readfile(runtime.SETTINGS_FILE))
				if type(U) ~= "table" then
					return
				end
				if type(U.binds) == "table" then
					for J, E in ipairs(n) do
						local N = U.binds[E.id]
						if type(N) == "string" then
							if N == "Unbound" or N == "None" then
								C.binds[E.id] = "Unbound"
							else
								local U, J = pcall(function()
									return Enum.KeyCode[N]
								end)
								if U and J then
									C.binds[E.id] = N
								end
							end
						end
					end
				end
				if type(U.enableFlyKey) == "string" then
					if U.enableFlyKey == "Unbound" or U.enableFlyKey == "None" then
						C.enableFlyKey = "Unbound"
					else
						local validKey, keyCode = pcall(function()
							return Enum.KeyCode[U.enableFlyKey]
						end)
						if validKey and keyCode then
							C.enableFlyKey = U.enableFlyKey
						end
					end
				end
				if type(U.crashEnabled) == "boolean" then
					C.crashEnabled = U.crashEnabled
				end
				if type(U.takeoffsEnabled) == "boolean" then
					C.takeoffsEnabled = U.takeoffsEnabled
				end
				if type(U.smoothLandingsEnabled) == "boolean" then
					C.smoothLandingsEnabled = U.smoothLandingsEnabled
				end
				if type(U.hoverEnabled) == "boolean" then
					C.hoverEnabled = U.hoverEnabled
				end
				if type(U.sfxEnabled) == "boolean" then
					C.sfxEnabled = U.sfxEnabled
				end
				if type(U.sfxVolume) == "number" then
					C.sfxVolume = math.clamp(U.sfxVolume, 0, 1)
				end
				if type(U.vfxEnabled) == "boolean" then
					C.vfxEnabled = U.vfxEnabled
				end
				if type(U.wallImpactEnabled) == "boolean" then
					C.wallImpactEnabled = U.wallImpactEnabled
				end
				if type(U.fpWanted) == "boolean" then
					C.fpWanted = U.fpWanted
				end
				if type(U.boostShakeIntensity) == "number" then
					C.boostShakeIntensity = math.clamp(U.boostShakeIntensity, 0, 3)
				end
				if type(U.boostChargeDelayEnabled) == "boolean" then
					C.boostChargeDelayEnabled = U.boostChargeDelayEnabled
				end
				if type(U.quickTogglesEnabled) == "boolean" then
					C.quickTogglesEnabled = U.quickTogglesEnabled
				end
				if type(U.driftAmount) == "number" then
					C.driftAmount = math.clamp(U.driftAmount, 0, 1)
				end
				if type(U.crashDiveAngle) == "number" then
					C.crashDiveAngle = math.clamp(U.crashDiveAngle, 10, 80)
				end
				if U.diveDefault55Applied ~= true and C.crashDiveAngle == 40 then
					C.crashDiveAngle = 55
				end
				if type(U.bodyShake) == "number" then
					C.bodyShake = math.clamp(U.bodyShake, 0, 2)
				end
				for J, E in ipairs({
					"speedFluctuation",
					"camBankEnabled",
					"leanRollsEnabled",
					"spiralsEnabled",
					}) do
					if type(U[E]) == "boolean" then
						C[E] = U[E]
					end
				end
				if U.wallDefaultOffApplied ~= true then
					C.wallImpactEnabled = false
				end
				if type(U.currentIdle) == "string" and idleAnimations[U.currentIdle] then
					C.currentIdle = U.currentIdle
				end
				if type(U.currentTakeoff) == "string" and F[U.currentTakeoff] then
					C.currentTakeoff = U.currentTakeoff
				end
				if type(U.boostPreset) == "string" and (c[U.boostPreset] or U.boostPreset == "Custom") then
					C.boostPreset = U.boostPreset
				end
				if type(U.boostLevelIds) == "table" then
					local J = {}
					for E = 1, 4, 1 do
						local N = U.boostLevelIds[E]
						J[E] = (type(N) == "string" and W[N]) and N or C.boostLevelIds[E]
					end
					C.boostLevelIds = J
				end
				if U.subaruImpulse1Applied ~= true then
					for level = 1, 4 do
						C.boostLevelIds[level] = "SUB1"
					end
					C.boostPreset = "Subaru"
					C.subaruImpulse1Applied = true
				end
				if C.boostPreset == "Subaru" then
					for level = 1, 4 do
						C.boostLevelIds[level] = "SUB1"
					end
				end
				if type(U.speedMultipliers) == "table" then
					for U, J in pairs(U.speedMultipliers) do
						if type(J) == "number" then
							C.speedMultipliers[U] = J
						end
					end
				end
				if type(U.hover) == "table" then
					if type(U.hover.Height) == "number" then
						C.hover.Height = U.hover.Height
					end
					if type(U.hover.Speed) == "number" then
						C.hover.Speed = U.hover.Speed
					end
				end
			end)
			-- Migrate old Shift shortcuts without overwriting other custom bindings.
			local usedKeys = { [flightConfig.KEY_MENU.Name] = true }
			for _, configName in ipairs(i) do
				usedKeys[flightConfig[configName].Name] = true
			end
			for _, bind in ipairs(n) do
				local name = C.binds[bind.id]
				if name and not FlyController.isShiftKeyName(name) then
					usedKeys[name] = true
				end
			end
			local bindsChanged = false
			if FlyController.isShiftKeyName(C.enableFlyKey) then
				C.enableFlyKey = "Unbound"
				bindsChanged = true
			elseif C.enableFlyKey then
				usedKeys[C.enableFlyKey] = true
			end
			for _, bind in ipairs(n) do
				if FlyController.isShiftKeyName(C.binds[bind.id]) then
					local replacement = usedKeys[bind.default] and "Unbound" or bind.default
					C.binds[bind.id] = replacement
					usedKeys[replacement] = true
					bindsChanged = true
				end
			end
			if bindsChanged then
				FlyController.saveSettings(C)
			end
			return C
		end
		local savedSettings = FlyController.loadSettingsFile()
		-- The panel owns its enable shortcut; a saved flight key must never enable it.
		function FlyController.applyBinds()
			for U, C in ipairs(n) do
				local J = savedSettings.binds[C.id]
				if J and (J ~= "Unbound" and J ~= "None") then
					local U, E = pcall(function()
						return Enum.KeyCode[J]
					end)
					if U and E then
						flightConfig[C.cfg] = E
					end
				else
					flightConfig[C.cfg] = nil
				end
			end
		end
		FlyController.applyBinds()
		flightState.crashEnabled = savedSettings.crashEnabled
		flightState.takeoffsEnabled = savedSettings.takeoffsEnabled
		flightState.smoothLandingsEnabled = savedSettings.smoothLandingsEnabled
		flightState.hoverEnabled = savedSettings.hoverEnabled
		flightState.sfxEnabled = savedSettings.sfxEnabled
		flightState.sfxVolume = savedSettings.sfxVolume or 1
		flightState.vfxEnabled = savedSettings.vfxEnabled
		flightState.wallImpactEnabled = savedSettings.wallImpactEnabled
		flightState.fpWanted = savedSettings.fpWanted or false
		flightState.boostShakeIntensity = savedSettings.boostShakeIntensity or 1
		flightState.boostChargeDelayEnabled = (savedSettings.boostChargeDelayEnabled ~= false)
		flightState.quickTogglesEnabled = (savedSettings.quickTogglesEnabled == true)
		flightState.driftAmount = savedSettings.driftAmount or 0
		flightState.crashDiveAngle = savedSettings.crashDiveAngle or flightConfig.CRASH_DIVE_ANGLE_DEFAULT
		flightState.speedFluctuation = savedSettings.speedFluctuation ~= false
		flightState.camBankEnabled = savedSettings.camBankEnabled ~= false
		flightState.leanRollsEnabled = savedSettings.leanRollsEnabled == true
		flightState.spiralsEnabled = savedSettings.spiralsEnabled == true
		flightState.bodyShake = savedSettings.bodyShake or 1
		R = savedSettings.currentIdle
		s = savedSettings.currentTakeoff
		d = savedSettings.boostPreset
		y = { table.unpack(savedSettings.boostLevelIds) }
		FlyController.applyBoostAnimSelections()
		r = savedSettings.speedMultipliers.Base or 1
		k = savedSettings.speedMultipliers.Boost1 or 1
		m = savedSettings.speedMultipliers.Boost2 or 1
		M = savedSettings.speedMultipliers.Boost3 or 1
		T = savedSettings.speedMultipliers.Boost4 or 1
		S = savedSettings.hover.Height or a
		K = savedSettings.hover.Speed or z
		function FlyController.persistSettings()
			savedSettings.enableFlyKey = startup.key and startup.key.Name or "Unbound"
			savedSettings.crashEnabled = flightState.crashEnabled
			savedSettings.takeoffsEnabled = flightState.takeoffsEnabled
			savedSettings.smoothLandingsEnabled = flightState.smoothLandingsEnabled
			savedSettings.hoverEnabled = flightState.hoverEnabled
			savedSettings.sfxEnabled = flightState.sfxEnabled
			savedSettings.sfxVolume = flightState.sfxVolume
			savedSettings.vfxEnabled = flightState.vfxEnabled
			savedSettings.wallImpactEnabled = flightState.wallImpactEnabled
			savedSettings.fpWanted = flightState.fpWanted
			savedSettings.boostShakeIntensity = flightState.boostShakeIntensity
			savedSettings.boostChargeDelayEnabled = flightState.boostChargeDelayEnabled
			savedSettings.quickTogglesEnabled = flightState.quickTogglesEnabled
			savedSettings.driftAmount = flightState.driftAmount
			savedSettings.crashDiveAngle = flightState.crashDiveAngle
			savedSettings.speedFluctuation = flightState.speedFluctuation
			savedSettings.camBankEnabled = flightState.camBankEnabled
			savedSettings.leanRollsEnabled = flightState.leanRollsEnabled
			savedSettings.spiralsEnabled = flightState.spiralsEnabled
			savedSettings.bodyShake = flightState.bodyShake
			savedSettings.wallDefaultOffApplied = true
			savedSettings.diveDefault55Applied = true
			savedSettings.currentIdle = R
			savedSettings.currentTakeoff = s
			savedSettings.boostPreset = d
			savedSettings.boostLevelIds = { table.unpack(y) }
			savedSettings.subaruImpulse1Applied = true
			savedSettings.speedMultipliers = { Base = r, Boost1 = k, Boost2 = m, Boost3 = M, Boost4 = T }
			savedSettings.hover = { Height = S, Speed = K }
			FlyController.saveSettings(savedSettings)
		end
		function FlyController.prettyKeyName(U)
			if not U then
				return "Sem tecla"
			end
			return (U.Name:gsub("(%l)(%u)", "%1 %2"))
		end
		function FlyController.loadAnim(U)
			local C = Instance.new("Animation")
			C.AnimationId = U
			return animator:LoadAnimation(C)
		end
		local Cg = 0.35
		function FlyController.fadeOutAndDestroy(U, C)
			if not U then
				return
			end
			C = C or Cg
			runtime.fadingTracks[U] = true
			pcall(function()
				if U.IsPlaying then
					U:Stop(C)
				end
			end)
			task.delay(C + 0.05, function()
				pcall(function()
					U:Destroy()
				end)
				runtime.fadingTracks[U] = nil
			end)
		end
		function FlyController.cacheAnimationId(C)
			if not C then
				return
			end
			task.spawn(function()
				local E, N = pcall(function()
					return FlyController.loadAnim(C)
				end)
				if not (E and N) then
					return
				end
				N.Priority = Enum.AnimationPriority.Idle
				local A = pcall(function()
					N:Play(0, 0, 1)
				end)
				RunService.Heartbeat:Wait()
				pcall(function()
					N:Stop(0)
				end)
				pcall(function()
					N:Destroy()
				end)
			end)
		end
		function FlyController.cacheSelectedAnimations()
			local C = idleAnimations[R]
			if C then
				FlyController.cacheAnimationId(C.AnimationId)
			end
			local J = F[s]
			if J then
				FlyController.cacheAnimationId(J.AnimationId)
			end
			for C = 1, 4, 1 do
				local J = W[y[C]]
				if J then
					FlyController.cacheAnimationId(J.animId)
				end
			end
		end
		function FlyController.cacheAllAnimations()
			local C = { flightConfig.CRASH_ANIM_ID }
			for U, J in pairs(idleAnimations) do
				C[#C + 1] = J.AnimationId
			end
			for U, J in ipairs(h) do
				C[#C + 1] = J.animId
			end
			for U, J in pairs(F) do
				C[#C + 1] = J.AnimationId
			end
			local E = {}
			for C, J in ipairs(C) do
				local N, A = pcall(function()
					return FlyController.loadAnim(J)
				end)
				if N and A then
					A.Priority = Enum.AnimationPriority.Idle
					pcall(function()
						A:Play(0, 0, 1)
					end)
					E[#E + 1] = A
				end
			end
			RunService.Heartbeat:Wait()
			for U, C in ipairs(E) do
				pcall(function()
					C:Stop(0)
				end)
				pcall(function()
					C:Destroy()
				end)
			end
		end
		function FlyController.blockDefaultAnims()
			if not animator or not animator.Parent then
				return
			end
			if os.clock() < runtime.suppressBlockDefaultAnimsUntil then
				return
			end
			for U, C in ipairs(animator:GetPlayingAnimationTracks()) do
				if C ~= g.active and (C ~= g.replicated and not runtime.fadingTracks[C]) then
					pcall(function()
						C:Stop(0)
					end)
				end
			end
		end
		function FlyController.resetFOV(U)
			(TweenService:Create(
				workspace.CurrentCamera,
				TweenInfo.new(U or 0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
				{ FieldOfView = flightConfig.FOV_BASE }
				)):Play()
			flightState.currentFOV = flightConfig.FOV_BASE
		end
		local Jg = nil
		local Eg = nil
		function runtime.ensureReplicatedIdleAnimInstance(U)
			if runtime.replicatedIdleAnimInstance and runtime.replicatedIdleAnimInstance.Parent == U then
				return runtime.replicatedIdleAnimInstance
			end
			local C = U:FindFirstChild("ReplicatedIdle")
			if not C then
				C = Instance.new("Animation")
				C.Name = "ReplicatedIdle"
				C.Parent = U
			end
			runtime.replicatedIdleAnimInstance = C
			return C
		end
		function FlyController.cleanupIdlePlayback()
			if Jg then
				pcall(function()
					Jg:Disconnect()
				end)
				Jg = nil
			end
			if Eg then
				pcall(function()
					Eg:Disconnect()
				end)
				Eg = nil
			end
			if g.active then
				FlyController.fadeOutAndDestroy(g.active, Cg)
				g.active = nil
			end
			if g.replicated then
				FlyController.fadeOutAndDestroy(g.replicated, Cg)
				g.replicated = nil
			end
		end
		function FlyController.hardResetIdlePlayback()
			if Jg then
				pcall(function()
					Jg:Disconnect()
				end)
				Jg = nil
			end
			if Eg then
				pcall(function()
					Eg:Disconnect()
				end)
				Eg = nil
			end
			if g.active then
				FlyController.fadeOutAndDestroy(g.active, Cg)
				g.active = nil
			end
			if g.replicated then
				pcall(function()
					g.replicated:Stop(0)
				end)
				pcall(function()
					g.replicated:Destroy()
				end)
				g.replicated = nil
			end
		end
		function FlyController.playCurrentIdle(C)
			if not humanoid or not humanoid.Parent then
				return
			end
			FlyController.cleanupIdlePlayback()
			runtime.replicatedIdleSwitchGeneration = runtime.replicatedIdleSwitchGeneration + 1
			local E = runtime.replicatedIdleSwitchGeneration
			local N = idleAnimations[R]
			if not N then
				return
			end
			local A = R
			local o = Instance.new("Animation")
			o.AnimationId = N.AnimationId
			local t, L = pcall(function()
				return animator:LoadAnimation(o)
			end)
			if not t or not L then
				return
			end
			g.active = L
			L.Looped = false
			pcall(function()
				L:Play(C or Cg, 1, N.PlaybackSpeed)
				L.TimePosition = N.Start
			end)
			if D[A] then
				local U = humanoid.Parent
				if U then
					local C = runtime.ensureReplicatedIdleAnimInstance(U)
					C.AnimationId = N.AnimationId
					task.spawn(function()
						task.wait(0.15)
						if runtime.replicatedIdleSwitchGeneration ~= E then
							return
						end
						if not U or not U.Parent then
							return
						end
						if C.AnimationId ~= N.AnimationId then
							return
						end
						local A = animator:LoadAnimation(C)
						if runtime.replicatedIdleSwitchGeneration ~= E then
							pcall(function()
								A:Destroy()
							end)
							return
						end
						g.replicated = A
						A.Looped = true
						A:Play(0.05, 1, N.PlaybackSpeed)
						pcall(function()
							A.TimePosition = N.Start
						end)
						for U, C in ipairs({ 0.3, 0.8 }) do
							task.spawn(function()
								task.wait(C)
								if runtime.replicatedIdleSwitchGeneration ~= E then
									return
								end
								if g.replicated ~= A then
									return
								end
								pcall(function()
									A:AdjustWeight(1, 0.05)
								end)
							end)
						end
						local o, t = N.Start, N.End
						local L = true
						Eg = RunService.Heartbeat:Connect(function(U)
							if g.replicated ~= A then
								if Eg then
									Eg:Disconnect()
									Eg = nil
								end
								return
							end
							local C, J = pcall(function()
								return A.TimePosition
							end)
							if not C or not J then
								return
							end
							if L and J >= t then
								pcall(function()
									A.TimePosition = t
									A:AdjustSpeed(0)
									L = false
								end)
							elseif not L then
								local C = J - (U * N.PlaybackSpeed)
								if C <= o then
									pcall(function()
										A.TimePosition = o
										A:AdjustSpeed(N.PlaybackSpeed)
										L = true
									end)
								else
									pcall(function()
										A.TimePosition = C
									end)
								end
							end
						end)
					end)
				end
			end
			local X = true
			local H = (A == "BasicIdle")
			local O = N.PlaybackSpeed
			Jg = RunService.Heartbeat:Connect(function(C)
				if not flightState.flying or not g.active or g.active ~= L then
					if Jg then
						Jg:Disconnect()
						Jg = nil
					end
					return
				end
				if not humanoid or not humanoid.Parent then
					FlyController.cleanupIdlePlayback()
					return
				end
				local J, E = pcall(function()
					return L.TimePosition
				end)
				if not J or not E then
					FlyController.cleanupIdlePlayback()
					return
				end
				local A, o = N.Start, N.End
				if H then
					if X and E >= o then
						pcall(function()
							L.TimePosition = A
							L:AdjustSpeed(O)
							if not L.IsPlaying then
								L:Play(Cg, 1, O)
							end
							X = true
						end)
					elseif not X and E <= A then
						pcall(function()
							L.TimePosition = A
							L:AdjustSpeed(O)
							X = true
						end)
					end
					pcall(function()
						L:AdjustSpeed(O)
					end)
				else
					if X and E >= o then
						pcall(function()
							L.TimePosition = o
							L:AdjustSpeed(0)
							X = false
						end)
					elseif not X then
						local U = E - (C * N.PlaybackSpeed)
						if U <= A then
							pcall(function()
								L.TimePosition = A
								L:AdjustSpeed(N.PlaybackSpeed)
								X = true
							end)
						else
							pcall(function()
								L.TimePosition = U
							end)
						end
					end
				end
				if not L.IsPlaying then
					pcall(function()
						L:Play(Cg, 1, H and O or (X and N.PlaybackSpeed or 0))
					end)
				end
			end)
		end
		function FlyController.playBoostLevelAnim(C)
			if not humanoid or not humanoid.Parent then
				return
			end
			FlyController.cleanupIdlePlayback()
			local J = w[C]
			if not J then
				return
			end
			local E = Instance.new("Animation")
			E.AnimationId = J.AnimationId
			local N, A = pcall(function()
				return animator:LoadAnimation(E)
			end)
			if not N or not A then
				return
			end
			g.active = A
			A.Looped = true
			A.Priority = Enum.AnimationPriority.Action4
			pcall(function()
				A:Play(Cg, 1, J.PlaybackSpeed)
			end)
		end
		local gear5AuraAttachments = {}
		function FlyController.stopGear5Aura()
			for index = #gear5AuraAttachments, 1, -1 do
				local attachment = gear5AuraAttachments[index]
				pcall(function()
					attachment:Destroy()
				end)
				gear5AuraAttachments[index] = nil
			end
		end
		function FlyController.updateGear5Aura()
			local luffyPoseSelected = R == "LuffyGear5"
			if runtime.killed or not flightState.flying or not flightState.vfxEnabled or not luffyPoseSelected then
				FlyController.stopGear5Aura()
				return
			end
			for _, attachment in ipairs(gear5AuraAttachments) do
				if attachment.Parent then
					return
				end
			end
			FlyController.stopGear5Aura()
	
			local upperTorso = character:FindFirstChild("UpperTorso") or rootPart
			local lowerTorso = character:FindFirstChild("LowerTorso") or rootPart
			local function addAuraEmitter(part, name, position, rate, size, transparency, speed, lifetime, color)
				local attachment = Instance.new("Attachment")
				attachment.Name = name .. "Attachment"
				attachment.Position = position
				attachment.Parent = part
				table.insert(gear5AuraAttachments, attachment)
	
				local emitter = Instance.new("ParticleEmitter")
				emitter.Name = name
				emitter.Texture = "rbxasset://textures/particles/smoke_main.dds"
				emitter.Color = color
				emitter.LightEmission = 0.08
				emitter.LightInfluence = 0.65
				emitter.Orientation = Enum.ParticleOrientation.FacingCamera
				emitter.EmissionDirection = Enum.NormalId.Top
				emitter.SpreadAngle = Vector2.new(180, 180)
				emitter.Size = size
				emitter.Transparency = transparency
				emitter.Speed = speed
				emitter.Lifetime = lifetime
				emitter.Rate = rate
				emitter.Drag = 1.2
				emitter.Acceleration = Vector3.new(0, 1.2, 0)
				emitter.RotSpeed = NumberRange.new(-28, 28)
				emitter.Rotation = NumberRange.new(0, 360)
				emitter.LockedToPart = true
				emitter.Parent = attachment
			end
	
			addAuraEmitter(
				lowerTorso,
				"IFlyGear5Smoke",
				Vector3.new(0, 0, 0),
				5,
				NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0.9),
					NumberSequenceKeypoint.new(0.45, 2),
					NumberSequenceKeypoint.new(1, 3.2),
				}),
				NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0.58),
					NumberSequenceKeypoint.new(0.5, 0.78),
					NumberSequenceKeypoint.new(1, 1),
				}),
				NumberRange.new(0.7, 1.4),
				NumberRange.new(1.2, 1.8),
				ColorSequence.new(Color3.fromRGB(205, 210, 220), Color3.fromRGB(245, 245, 250))
			)
			addAuraEmitter(
				upperTorso,
				"IFlyGear5WhiteMist",
				Vector3.new(0, 0.1, 0),
				5,
				NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1),
					NumberSequenceKeypoint.new(0.5, 2.3),
					NumberSequenceKeypoint.new(1, 3.6),
				}),
				NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0.72),
					NumberSequenceKeypoint.new(0.45, 0.82),
					NumberSequenceKeypoint.new(1, 1),
				}),
				NumberRange.new(0.2, 0.65),
				NumberRange.new(1.2, 1.7),
				ColorSequence.new(Color3.fromRGB(245, 248, 255), Color3.fromRGB(255, 255, 255))
			)
			local head = character:FindFirstChild("Head")
			if head then
				addAuraEmitter(
					head,
					"IFlyGear5HeadMist",
					Vector3.new(0, 0.45, 0),
					2,
					NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0.7),
						NumberSequenceKeypoint.new(0.5, 1.7),
						NumberSequenceKeypoint.new(1, 2.6),
					}),
					NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0.82),
						NumberSequenceKeypoint.new(0.5, 0.84),
						NumberSequenceKeypoint.new(1, 1),
					}),
					NumberRange.new(0.2, 0.55),
					NumberRange.new(1.1, 1.5),
					ColorSequence.new(Color3.fromRGB(248, 250, 255), Color3.fromRGB(255, 255, 255))
				)
			end
			-- Small puffs around the torso keep the smoke from becoming one solid cloud.
			for _, offset in ipairs({
				Vector3.new(1.25, 0.15, 0),
				Vector3.new(-1.25, 0.15, 0),
				Vector3.new(0, 0.15, 1.05),
				Vector3.new(0, 0.15, -1.05),
				}) do
				addAuraEmitter(
					upperTorso,
					"IFlyGear5AuraPuff",
					offset,
					0.8,
					NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0.8),
						NumberSequenceKeypoint.new(0.45, 1.7),
						NumberSequenceKeypoint.new(1, 2.7),
					}),
					NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0.65),
						NumberSequenceKeypoint.new(0.5, 0.82),
						NumberSequenceKeypoint.new(1, 1),
					}),
					NumberRange.new(0.2, 0.55),
					NumberRange.new(1.1, 1.6),
					ColorSequence.new(Color3.fromRGB(230, 235, 245), Color3.fromRGB(255, 255, 255))
				)
			end
		end
		function FlyController.getHead()
			return character and character:FindFirstChild(flightConfig.HEAD_PART_NAME)
		end
		function FlyController.hideCharacterParts()
			firstPersonState.hidden = {}
			local U = localPlayer.Character
			if not U then
				return
			end
			local C = {}
			local function J(U)
				C[U] = true
			end
			local E = U:FindFirstChild(flightConfig.HEAD_PART_NAME)
			if E then
				J(E)
				for U, C in ipairs(E:GetDescendants()) do
					if C:IsA("BasePart") or C:IsA("Decal") or C:IsA("Texture") then
						J(C)
					end
				end
			end
			for U, C in ipairs(U:GetDescendants()) do
				if C:IsA("Accessory") then
					local U = C:FindFirstChild("Handle")
					if U and U:IsA("BasePart") then
						local C = E and E.Position.Y or 0
						local N = math.abs(U.Position.Y - C) < 2
						if N then
							J(U)
							for U, C in ipairs(U:GetDescendants()) do
								if C:IsA("Decal") or C:IsA("Texture") then
									J(C)
								end
							end
						end
					end
				end
			end
			for U in pairs(C) do
				local C = U.LocalTransparencyModifier
				firstPersonState.hidden[#firstPersonState.hidden + 1] = { obj = U, val = C, target = 1 }
				pcall(function()
					U.LocalTransparencyModifier = 1
				end)
			end
			for U, J in ipairs(U:GetDescendants()) do
				if J:IsA("BasePart") and not C[J] then
					firstPersonState.hidden[#firstPersonState.hidden + 1] =
						{ obj = J, val = J.LocalTransparencyModifier, target = 0 }
					pcall(function()
						J.LocalTransparencyModifier = 0
					end)
				end
			end
		end
		function FlyController.restoreCharacterParts()
			for U, C in ipairs(firstPersonState.hidden) do
				pcall(function()
					C.obj.LocalTransparencyModifier = C.val
				end)
			end
			firstPersonState.hidden = {}
		end
		function FlyController.enterFirstPerson()
			if flightState.isFirstPerson then
				return
			end
			if not flightState.flying and not flightState.takingOff then
				return
			end
			local C = FlyController.getHead()
			if not C then
				return
			end
			flightState.isFirstPerson = true
			local N = workspace.CurrentCamera.CFrame
			local A = N.LookVector
			flightState.fpYaw = math.atan2(-A.X, -A.Z)
			flightState.fpPitch = math.asin(math.clamp(A.Y, -1, 1))
			local o = workspace.CurrentCamera
			firstPersonState.savedCameraType = o.CameraType
			firstPersonState.savedCameraSubject = o.CameraSubject
			firstPersonState.savedFOV = o.FieldOfView
			firstPersonState.savedCameraDistance = ((o.CFrame.Position - C.Position)).Magnitude
			local t = o.CFrame
			local L = 0
			local X = 0.45
			local H = 2.5
			local e = false
			runtime.fpCameraGen = runtime.fpCameraGen + 1
			local O = runtime.fpCameraGen
			o.CameraType = Enum.CameraType.Scriptable
			firstPersonState.mouseConn = UserInputService.InputChanged:Connect(function(U)
				if not flightState.isFirstPerson then
					return
				end
				if U.UserInputType == Enum.UserInputType.MouseMovement then
					flightState.fpYaw = flightState.fpYaw - U.Delta.X * flightConfig.FP_SENSITIVITY
					flightState.fpPitch = math.clamp(
						flightState.fpPitch - U.Delta.Y * flightConfig.FP_SENSITIVITY,
						math.rad(-80),
						math.rad(80)
					)
				end
			end)
			firstPersonState.conn = RunService.RenderStepped:Connect(function(C)
				if runtime.killed then
					return
				end
				if not flightState.isFirstPerson then
					return
				end
				if runtime.fpCameraGen ~= O then
					if firstPersonState.conn then
						firstPersonState.conn:Disconnect()
						firstPersonState.conn = nil
					end
					return
				end
				local J = FlyController.getHead()
				if not J then
					return
				end
				local subaruBeatOffset = 0
				if FlyController.isSubaruBoostActive() and runtime.subaruBeatStartedAt then
					local beatPhase = ((os.clock() - runtime.subaruBeatStartedAt) % 0.4) / 0.4
					local beatZoom = (1 - math.cos(beatPhase * math.pi * 2)) * 0.5
					subaruBeatOffset = -0.18 * beatZoom
				end
				local N = (
					(
						(CFrame.new(J.CFrame.Position) * CFrame.Angles(0, flightState.fpYaw, 0))
							* CFrame.Angles(flightState.fpPitch, 0, 0)
					) * CFrame.new(flightState.fpShakeOffsetX, flightState.fpShakeOffsetY, subaruBeatOffset)
				)
					* CFrame.Angles(flightState.fpShakePitch, flightState.fpShakeYaw, flightState.fpShakeRoll)
				if L < X then
					L = L + C
					local E = math.clamp(L / X, 0, 1)
					E = 1 - (1 - E) ^ 3
					local A = t:Lerp(N, E)
					workspace.CurrentCamera.CFrame = A
					if not e and ((A.Position - J.CFrame.Position)).Magnitude < H then
						e = true
						FlyController.hideCharacterParts()
					end
				else
					workspace.CurrentCamera.CFrame = N
					if not e then
						e = true
						FlyController.hideCharacterParts()
					end
				end
			end)
			firstPersonState.enforceConn = RunService.Heartbeat:Connect(function()
				if runtime.killed then
					return
				end
				if not flightState.isFirstPerson then
					return
				end
				if runtime.fpCameraGen ~= O then
					if firstPersonState.enforceConn then
						firstPersonState.enforceConn:Disconnect()
						firstPersonState.enforceConn = nil
					end
					return
				end
				for U, C in ipairs(firstPersonState.hidden) do
					pcall(function()
						if C.obj.LocalTransparencyModifier ~= C.target then
							C.obj.LocalTransparencyModifier = C.target
						end
					end)
				end
			end)
		end
		function FlyController.tweenOutOfFirstPerson(C)
			local E = workspace.CurrentCamera
			local N = E.CFrame
			local A = N.LookVector
			local o = firstPersonState.savedCameraDistance or 12
			runtime.fpTweeningOut = true
			runtime.fpCameraGen = runtime.fpCameraGen + 1
			local t = runtime.fpCameraGen
			local L = 0
			local X = 0.3
			local e
			e = RunService.RenderStepped:Connect(function(J)
				if runtime.fpCameraGen ~= t then
					if e then
						e:Disconnect()
						e = nil
					end
					runtime.fpTweeningOut = false
					return
				end
				L = L + J
				local E = math.clamp(L / X, 0, 1)
				E = 1 - (1 - E) ^ 2
				local O = FlyController.getHead()
				local P = pcall(function()
					local U = N
					if O then
						local C = O.Position
						local J = (C - A * o) + Vector3.new(0, 2, 0)
						local E = J - C
						local N = RaycastParams.new()
						N.FilterDescendantsInstances = { character }
						N.FilterType = Enum.RaycastFilterType.Exclude
						local t = workspace:Raycast(C, E, N)
						if t then
							local U = math.max(((t.Position - C)).Magnitude - 0.5, 1)
							J = (C - A * U) + Vector3.new(0, 2, 0)
						end
						U = CFrame.new(J, C)
					end
					workspace.CurrentCamera.CFrame = N:Lerp(U, E)
				end)
				if not P or E >= 1 then
					if e then
						e:Disconnect()
						e = nil
					end
					runtime.fpTweeningOut = false
					if C then
						pcall(C)
					end
				end
			end)
		end
		function FlyController.exitFirstPerson()
			if not flightState.isFirstPerson then
				return
			end
			flightState.isFirstPerson = false
			flightState.fpShakePitch = 0
			flightState.fpShakeYaw = 0
			flightState.fpShakeRoll = 0
			flightState.fpShakeOffsetX = 0
			flightState.fpShakeOffsetY = 0
			if firstPersonState.mouseConn then
				firstPersonState.mouseConn:Disconnect()
				firstPersonState.mouseConn = nil
			end
			if firstPersonState.conn then
				firstPersonState.conn:Disconnect()
				firstPersonState.conn = nil
			end
			if firstPersonState.enforceConn then
				firstPersonState.enforceConn:Disconnect()
				firstPersonState.enforceConn = nil
			end
			FlyController.restoreCharacterParts()
			FlyController.tweenOutOfFirstPerson(function()
				local U = workspace.CurrentCamera
				pcall(function()
					U.CameraType = firstPersonState.savedCameraType or Enum.CameraType.Custom
					U.CameraSubject = firstPersonState.savedCameraSubject or humanoid
				end)
			end)
		end
		function FlyController.targetFOVForSpeed(U)
			if U < 10 then
				return flightConfig.FOV_BASE
			elseif U < 40 then
				return flightConfig.FOV_BASE
					+ (flightConfig.FOV_WALKING - flightConfig.FOV_BASE) * ((U - 10) / 30)
			elseif U < 90 then
				return flightConfig.FOV_WALKING
					+ (flightConfig.FOV_CRUISE - flightConfig.FOV_WALKING) * ((U - 40) / 50)
			elseif U < 170 then
				return flightConfig.FOV_CRUISE
					+ (flightConfig.FOV_BOOST1 - flightConfig.FOV_CRUISE) * ((U - 90) / 80)
			elseif U < 300 then
				return flightConfig.FOV_BOOST1
					+ (flightConfig.FOV_BOOST2 - flightConfig.FOV_BOOST1) * ((U - 170) / 130)
			elseif U < 490 then
				return flightConfig.FOV_BOOST2
					+ (flightConfig.FOV_BOOST3 - flightConfig.FOV_BOOST2) * ((U - 300) / 190)
			else
				return flightConfig.FOV_BOOST3
					+ (flightConfig.FOV_BOOST4 - flightConfig.FOV_BOOST3) * math.clamp((U - 490) / 110, 0, 1)
			end
		end
		function FlyController.updateFOV(C)
			if not b or not b.Parent then
				return
			end
			local J = FlyController.targetFOVForSpeed(b.Velocity.Magnitude)
			if FlyController.isSubaruBoostActive() and runtime.subaruBeatStartedAt then
				local beatPhase = ((os.clock() - runtime.subaruBeatStartedAt) % 0.4) / 0.4
				local beatZoom = (1 - math.cos(beatPhase * math.pi * 2)) * 0.5
				J = J - beatZoom * 4
			end
			flightState.currentFOV = flightState.currentFOV
				+ (J - flightState.currentFOV) * math.min(flightConfig.FOV_LERP_SPEED * C, 1)
			workspace.CurrentCamera.FieldOfView = flightState.currentFOV
		end
		local Ng = { "LeftFoot", "RightFoot" }
		function runtime.getPartLowestWorldPoint(U)
			local C = U.CFrame
			local J = U.Size * 0.5
			local E, N = math.huge, nil
			for U, A in ipairs({ -1, 1 }) do
				for U, o in ipairs({ -1, 1 }) do
					for U, t in ipairs({ -1, 1 }) do
						local L = C * Vector3.new(A * J.X, o * J.Y, t * J.Z)
						if L.Y < E then
							E = L.Y
							N = L
						end
					end
				end
			end
			return E, N
		end
		function FlyController.getLowestPointOf(U)
			local C = localPlayer.Character
			if not C then
				return nil, nil
			end
			local J, E = nil, nil
			for U, N in ipairs(U) do
				local A = C:FindFirstChild(N)
				if A and A:IsA("BasePart") then
					local U, C = runtime.getPartLowestWorldPoint(A)
					if not J or U < J then
						J = U
						E = C
					end
				end
			end
			return J, E
		end
		runtime.FOOT_POINT_MAX_HORIZ_DIST = 2.5
		function FlyController.getFootY(C)
			local J, E
			if R == "UpsideDown" and not C then
				J, E = FlyController.getLowestPointOf({ "Head" })
			end
			if not J then
				J, E = FlyController.getLowestPointOf(Ng)
			end
			if not J then
				J = rootPart.Position.Y - 3
				E = Vector3.new(rootPart.Position.X, J, rootPart.Position.Z)
			end
			if E and (rootPart and rootPart.Parent) then
				local U = rootPart.Position
				local C, J = E.X - U.X, E.Z - U.Z
				local N = math.sqrt(C * C + J * J)
				if N > runtime.FOOT_POINT_MAX_HORIZ_DIST then
					local A = runtime.FOOT_POINT_MAX_HORIZ_DIST / N
					E = Vector3.new(U.X + C * A, E.Y, U.Z + J * A)
				end
			end
			return J, E
		end
		function runtime.ensureFootTracker()
			if runtime.footTrackerPart and runtime.footTrackerPart.Parent then
				return runtime.footTrackerPart
			end
			local U = Instance.new("Part")
			U.Name = "IFlyFootTracker"
			U.Anchored = true
			U.CanCollide = false
			U.CanQuery = false
			U.CanTouch = false
			U.CastShadow = false
			U.Transparency = 1
			U.Size = Vector3.new(3.5, 1.2, 3)
			U.Parent = workspace
			runtime.footTrackerPart = U
			return U
		end
		function runtime.startFootTracker()
			runtime.ensureFootTracker()
			if runtime.footTrackerConn then
				return
			end
			runtime.footTrackerConn = RunService.Heartbeat:Connect(function()
				if runtime.killed then
					if runtime.footTrackerConn then
						runtime.footTrackerConn:Disconnect()
						runtime.footTrackerConn = nil
					end
					return
				end
				if not runtime.footTrackerPart or not runtime.footTrackerPart.Parent then
					return
				end
				local C, J = FlyController.getFootY()
				if J then
					runtime.footTrackerPart.CFrame = CFrame.new(J.X, J.Y, J.Z)
				end
			end)
		end
		function runtime.stopFootTracker()
			if runtime.footTrackerConn then
				runtime.footTrackerConn:Disconnect()
				runtime.footTrackerConn = nil
			end
		end
		function FlyController.findGroundY(C, J)
			local E = RaycastParams.new()
			E.FilterDescendantsInstances = { character }
			E.FilterType = Enum.RaycastFilterType.Exclude
			E.RespectCanCollide = true
			local N, A = FlyController.getFootY(C)
			N = N or rootPart.Position.Y
			local o = A and A.X or rootPart.Position.X
			local t = A and A.Z or rootPart.Position.Z
			local L = N + 0.5
			if J and J > L then
				L = J
			end
			local X = Vector3.new(o, L, t)
			local l = workspace:Raycast(X, Vector3.new(0, -flightConfig.LAND_SCAN_RANGE, 0), E)
			return l and l.Position.Y or nil
		end
		function FlyController.createPhysics()
			b = Instance.new("BodyVelocity")
			b.Name = "IFlyVel"
			b.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
			b.Velocity = Vector3.zero
			b.Parent = rootPart
			I = Instance.new("BodyGyro")
			I.Name = "IFlyGyro"
			I.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
			I.P = 12000
			I.D = 600
			I.CFrame = rootPart.CFrame
			I.Parent = rootPart
		end
		function FlyController.destroyPhysics()
			if b and b.Parent then
				b:Destroy()
			end
			if I and I.Parent then
				I:Destroy()
			end
			b, I = nil, nil
		end
		local Ag = {
			Enum.HumanoidStateType.Jumping,
			Enum.HumanoidStateType.Climbing,
			Enum.HumanoidStateType.GettingUp,
			Enum.HumanoidStateType.Running,
			Enum.HumanoidStateType.RunningNoPhysics,
			Enum.HumanoidStateType.Seated,
			Enum.HumanoidStateType.Swimming,
		}
		function FlyController.blockHumanoidStates()
			if not humanoid or not humanoid.Parent then
				return
			end
			for U, C in ipairs(Ag) do
				pcall(function()
					humanoid:SetStateEnabled(C, false)
				end)
			end
			pcall(function()
				humanoid.Sit = false
			end)
		end
		function FlyController.restoreHumanoidStates()
			if not humanoid or not humanoid.Parent then
				return
			end
			for U, C in ipairs(Ag) do
				pcall(function()
					humanoid:SetStateEnabled(C, true)
				end)
			end
		end
		function FlyController.zeroVelocity()
			rootPart.AssemblyLinearVelocity = Vector3.zero
			rootPart.AssemblyAngularVelocity = Vector3.zero
		end
		local og = { emitter = nil, part = nil, conn = nil }
		function FlyController.createSpeedLines()
			og.part = Instance.new("Part")
			og.part.Name = "IFlySpeedLines"
			og.part.Anchored = true
			og.part.CanCollide = false
			og.part.CanTouch = false
			og.part.CanQuery = false
			og.part.CastShadow = false
			og.part.Transparency = 1
			og.part.Size = Vector3.new(1, 1, 1)
			og.part.Parent = workspace
			og.emitter = Instance.new("ParticleEmitter")
			og.emitter.Texture = "rbxassetid://2597342345"
			og.emitter.Orientation = Enum.ParticleOrientation.VelocityParallel
			og.emitter.EmissionDirection = Enum.NormalId.Front
			og.emitter.SpreadAngle = Vector2.new(90, 90)
			og.emitter.Rate = 0
			og.emitter.Lifetime = NumberRange.new(0.25, 0.45)
			og.emitter.Speed = NumberRange.new(100, 180)
			og.emitter.LightEmission = 1
			og.emitter.LightInfluence = 0
			og.emitter.Size = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0),
				NumberSequenceKeypoint.new(0.1, 0.85),
				NumberSequenceKeypoint.new(0.9, 0.85),
				NumberSequenceKeypoint.new(1, 0),
			})
			og.emitter.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.1, 0),
				NumberSequenceKeypoint.new(0.9, 0),
				NumberSequenceKeypoint.new(1, 1),
			})
			og.emitter.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
			})
			og.emitter.RotSpeed = NumberRange.new(0, 0)
			og.emitter.Parent = og.part
		end
		function FlyController.speedLinesToIntensity(U)
			if U < 60 then
				return 0
			end
			if U < 120 then
				return ((U - 60) / 60) * 0.35
			end
			if U < 220 then
				return 0.35 + ((U - 120) / 100) * 0.3
			end
			if U < 380 then
				return 0.65 + ((U - 220) / 160) * 0.25
			end
			if U < 600 then
				return 0.9 + ((U - 380) / 220) * 0.1
			end
			local C = (flightConfig.BOOST_SPEEDS[4] or 600) * 3
			if C <= 600 then
				return 1
			end
			local J = math.clamp((U - 600) / (C - 600), 0, 1)
			return 1 + J * 0.6
		end
		function FlyController.startSpeedLinesLoop()
			if not flightState.vfxEnabled then
				return
			end
			if not og.part then
				FlyController.createSpeedLines()
			end
			local C = -1
			og.conn = RunService.RenderStepped:Connect(function()
				if
					not flightState.flying
					or not rootPart
					or not rootPart.Parent
					or not og.part
					or not og.part.Parent
				then
					if og.emitter and C ~= 0 then
						og.emitter.Rate = 0
						C = 0
					end
					return
				end
				local J = (b and b.Parent) and b.Velocity.Magnitude or 0
				local E = FlyController.speedLinesToIntensity(J)
				local N = math.floor(E * 280)
				local A = workspace.CurrentCamera
				local o = A.CFrame.LookVector
				local t = flightConfig.BOOST_SPEEDS[4] or 600
				local L = 1 + J / 1200
				local X = 15 + J * 0.08
				if J > t then
					local U = J - t
					L = L + U / 400
					X = X + U * 0.25
				end
				local l, H = 100 * L, 180 * L
				og.emitter.Speed = NumberRange.new(l, H)
				local e = (H * 0.45) * 0.75
				X = math.min(X, e)
				local P = A.CFrame.Position + o * X
				og.part.CFrame = CFrame.lookAt(P, A.CFrame.Position)
				if N ~= C then
					og.emitter.Rate = N
					C = N
				end
			end)
		end
		function FlyController.stopSpeedLines()
			if og.conn then
				og.conn:Disconnect()
				og.conn = nil
			end
			if og.emitter then
				og.emitter.Rate = 0
			end
			if og.part and og.part.Parent then
				og.part:Destroy()
				og.part = nil
				og.emitter = nil
			end
		end
		local cameraShakeState = { trauma = 0, shakeUntil = 0, conn = nil, seed = math.random(1000, 9999) }
		function FlyController.noiseVal(U, C, J)
			return (math.sin(U * C + J) * 0.5 + math.sin((U * C) * 2.1 + J * 1.3) * 0.3)
				+ math.sin((U * C) * 3.7 + J * 2.7) * 0.2
		end
		local Lg = { 0.35, 0.55, 0.85, 1 }
		function FlyController.triggerBoostShake(U)
			local C = Lg[U] * flightState.boostShakeIntensity
			cameraShakeState.trauma = math.min(cameraShakeState.trauma + C, 1)
			flightState.fpShakeTrauma = math.min(flightState.fpShakeTrauma + C, 1)
		end
		function FlyController.startShakeLoop()
			if cameraShakeState.conn then
				return
			end
			cameraShakeState.conn = RunService.RenderStepped:Connect(function(C)
				if runtime.killed then
					return
				end
				if not flightState.flying and os.clock() > cameraShakeState.shakeUntil then
					return
				end
				if flightState.isFirstPerson then
					return
				end
				if runtime.fpTweeningOut then
					return
				end
				local J = workspace.CurrentCamera
				local E = os.clock()
				local N = (b and b.Parent) and b.Velocity.Magnitude or 0
				local A = math.clamp((N - 50) / 420, 0, 1)
				local o = ((A * A) * 0.006) * flightState.boostShakeIntensity
				cameraShakeState.trauma =
					math.max(0, cameraShakeState.trauma - C * (2.5 + cameraShakeState.trauma * 3))
				local t = (cameraShakeState.trauma * cameraShakeState.trauma) * 0.05
				local L = o * FlyController.noiseVal(E, 18, cameraShakeState.seed)
					+ t * FlyController.noiseVal(E, 22, cameraShakeState.seed + 100)
				local X = o * FlyController.noiseVal(E, 15, cameraShakeState.seed + 50)
					+ t * FlyController.noiseVal(E, 25, cameraShakeState.seed + 200)
				local H = (o * 0.4) * FlyController.noiseVal(E, 12, cameraShakeState.seed + 75)
					+ (t * 0.5) * FlyController.noiseVal(E, 20, cameraShakeState.seed + 300)
				if math.abs(L) < 0.0001 and (math.abs(X) < 0.0001 and math.abs(H) < 0.0001) then
					return
				end
				J.CFrame = J.CFrame * CFrame.Angles(L, X, H)
			end)
		end
		function FlyController.stopShake()
			cameraShakeState.trauma = 0
			if cameraShakeState.conn then
				cameraShakeState.conn:Disconnect()
				cameraShakeState.conn = nil
			end
		end
		local Xg = { seed = math.random(1000, 9999), conn = nil }
		function FlyController.startFpShakeLoop()
			if Xg.conn then
				return
			end
			Xg.conn = RunService.RenderStepped:Connect(function(C)
				if not flightState.flying and os.clock() > cameraShakeState.shakeUntil then
					flightState.fpShakePitch, flightState.fpShakeYaw, flightState.fpShakeRoll = 0, 0, 0
					flightState.fpShakeOffsetX, flightState.fpShakeOffsetY = 0, 0
					return
				end
				if not flightState.isFirstPerson then
					flightState.fpShakePitch, flightState.fpShakeYaw, flightState.fpShakeRoll = 0, 0, 0
					flightState.fpShakeOffsetX, flightState.fpShakeOffsetY = 0, 0
					return
				end
				local J = os.clock()
				local E = (b and b.Parent) and b.Velocity.Magnitude or 0
				local N = math.clamp((E - 40) / 260, 0, 1)
				local A = ((N * N) * 0.014) * flightState.boostShakeIntensity
				flightState.fpShakeTrauma =
					math.max(0, flightState.fpShakeTrauma - C * (2.5 + flightState.fpShakeTrauma * 3))
				local o = (flightState.fpShakeTrauma * flightState.fpShakeTrauma) * 0.09
				flightState.fpShakePitch = A * FlyController.noiseVal(J, 18, Xg.seed)
					+ o * FlyController.noiseVal(J, 22, Xg.seed + 100)
				flightState.fpShakeYaw = A * FlyController.noiseVal(J, 15, Xg.seed + 50)
					+ o * FlyController.noiseVal(J, 25, Xg.seed + 200)
				flightState.fpShakeRoll = (A * 0.4) * FlyController.noiseVal(J, 12, Xg.seed + 75)
					+ (o * 0.5) * FlyController.noiseVal(J, 20, Xg.seed + 300)
				local t = (A + o) * 1.4
				flightState.fpShakeOffsetX = t * FlyController.noiseVal(J, 16, Xg.seed + 400)
				flightState.fpShakeOffsetY = t * FlyController.noiseVal(J, 19, Xg.seed + 500)
			end)
		end
		function FlyController.stopFpShakeLoop()
			flightState.fpShakeTrauma = 0
			flightState.fpShakePitch, flightState.fpShakeYaw, flightState.fpShakeRoll = 0, 0, 0
			flightState.fpShakeOffsetX, flightState.fpShakeOffsetY = 0, 0
			if Xg.conn then
				Xg.conn:Disconnect()
				Xg.conn = nil
			end
		end
		local motionBlurState = { blur = nil, conn = nil, lastLook = Vector3.new(0, 0, -1) }
		function FlyController.createMotionBlur()
			local U = workspace.CurrentCamera
			motionBlurState.blur = Instance.new("BlurEffect")
			motionBlurState.blur.Size = 0
			motionBlurState.blur.Parent = U
		end
		function FlyController.startMotionBlurLoop()
			if not flightState.vfxEnabled then
				return
			end
			if not motionBlurState.blur then
				FlyController.createMotionBlur()
			end
			local C = 0
			motionBlurState.lastLook = workspace.CurrentCamera.CFrame.LookVector
			motionBlurState.conn = RunService.Heartbeat:Connect(function(U)
				if not flightState.flying then
					C = C * 0.85
					if motionBlurState.blur then
						motionBlurState.blur.Size = C
					end
					return
				end
				local J = workspace.CurrentCamera
				local E = J.CFrame.LookVector
				local N = ((E - motionBlurState.lastLook)).Magnitude
				motionBlurState.lastLook = E
				local A = (b and b.Parent) and b.Velocity.Magnitude or 0
				local o = math.clamp((A - 100) / 500, 0, 1) * 4
				local t = math.clamp(N * 55, 0, 5)
				local L = o + t
				local X = math.min(U * 14, 1)
				local l = math.min(U * 6, 1)
				local H = L > C and X or l
				C = C + (L - C) * H
				if motionBlurState.blur then
					motionBlurState.blur.Size = math.max(0, C)
				end
			end)
		end
		function FlyController.stopMotionBlur()
			if motionBlurState.conn then
				motionBlurState.conn:Disconnect()
				motionBlurState.conn = nil
			end
			if motionBlurState.blur and motionBlurState.blur.Parent then
				(TweenService:Create(
					motionBlurState.blur,
					TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ Size = 0 }
					)):Play()
				task.delay(0.5, function()
					pcall(function()
						motionBlurState.blur:Destroy()
					end)
					motionBlurState.blur = nil
				end)
			end
		end
		local Hg = nil
		local eg = { low = nil, high = nil, conns = {} }
		local Og = false
		local Pg = {
			{ id = "rbxassetid://6341248673", startAt = 0, endAt = nil, vol = 1 },
			{ id = "rbxassetid://9120698415", startAt = 2, endAt = 4, vol = 1.3 },
			{ id = "rbxassetid://9119382493", startAt = 0.6, endAt = 4.5, vol = 1.6 },
			{ id = "rbxassetid://114634327719464", startAt = 0, endAt = 5, vol = 2 },
		}
		function FlyController.getSoundParent()
			if not Hg or not Hg.Parent then
				Hg = Instance.new("Folder")
				Hg.Name = "IFlySounds"
				Hg.Parent = SoundService
			end
			return Hg
		end
		function FlyController.sfxVol(U)
			return (U or 1) * (flightState.sfxVolume or 1)
		end
		function FlyController.makeSoundLocal(C, J, E)
			local N = Instance.new("Sound")
			N.SoundId = C
			N.Looped = J or false
			N.Volume = E or 1
			N.Parent = FlyController.getSoundParent()
			return N
		end
		function FlyController.fadeVolume(U, C, J)
			if not U or not U.Parent then
				return
			end
			(TweenService:Create(U, TweenInfo.new(J, Enum.EasingStyle.Linear), { Volume = C })):Play()
		end
		function FlyController.createAmbientSounds()
			eg.low = FlyController.makeSoundLocal("rbxassetid://119669684568685", true, 0)
			eg.high = FlyController.makeSoundLocal("rbxassetid://139956407844683", true, 0)
			eg.low:Play()
			eg.high:Play()
		end
		local subaruFlightSound = nil
		local subaruMusicTargetVolume = nil
		local nextSubaruShakeAt = 0
		function FlyController.stopSubaruFlightMusic(keepBeatClock)
			local sound = subaruFlightSound
			subaruFlightSound = nil
			subaruMusicTargetVolume = nil
			if not keepBeatClock then
				nextSubaruShakeAt = 0
				runtime.subaruBeatStartedAt = nil
			end
			if not sound or not sound.Parent then
				return
			end
			pcall(function()
				(TweenService:Create(sound, TweenInfo.new(0.35, Enum.EasingStyle.Linear), { Volume = 0 })):Play()
			end)
			task.delay(0.4, function()
				pcall(function()
					sound:Stop()
					sound:Destroy()
				end)
			end)
		end
		function FlyController.updateSubaruFlightEffects()
			if not FlyController.isSubaruBoostActive() then
				FlyController.stopSubaruFlightMusic()
				return
			end
			if not runtime.subaruBeatStartedAt then
				runtime.subaruBeatStartedAt = os.clock()
			end
			if not flightState.sfxEnabled then
				FlyController.stopSubaruFlightMusic(true)
			else
				if not subaruFlightSound or not subaruFlightSound.Parent then
					subaruFlightSound = Instance.new("Sound")
					subaruFlightSound.Name = "HPXSubaruFlightMusic"
					subaruFlightSound.SoundId = "rbxassetid://139482077675551"
					subaruFlightSound.Looped = true
					subaruFlightSound.Volume = 0
					subaruFlightSound.Parent = SoundService
					subaruFlightSound:Play()
					runtime.subaruBeatStartedAt = os.clock()
					nextSubaruShakeAt = runtime.subaruBeatStartedAt
					subaruMusicTargetVolume = nil
				end
	
				local targetVolume = FlyController.sfxVol(0.45)
				if subaruMusicTargetVolume == nil or math.abs(subaruMusicTargetVolume - targetVolume) > 0.01 then
					subaruMusicTargetVolume = targetVolume
					local volumeTween = TweenService:Create(
						subaruFlightSound,
						TweenInfo.new(0.45, Enum.EasingStyle.Linear),
						{ Volume = targetVolume }
					)
					volumeTween:Play()
				end
			end
	
			local now = os.clock()
			if now >= nextSubaruShakeAt then
				FlyController.triggerBoostShake(1)
				nextSubaruShakeAt = now + 0.4
			end
		end
		function FlyController.cacheAllSounds()
			local U = {
				flightConfig.CRASH_SOUND_ID,
				flightConfig.NOTIFICATION_SOUND_ID,
				flightConfig.WALL_SFX_FLASHBANG,
				flightConfig.WALL_SFX_IMPACT_EXTRA,
				"rbxassetid://139482077675551",
				"rbxassetid://119669684568685",
				"rbxassetid://139956407844683",
				"rbxassetid://91992256988574",
			}
			for C, J in ipairs(Pg) do
				U[#U + 1] = J.id
			end
			local C = Instance.new("Folder")
			C.Name = "IFlySoundCache"
			C.Parent = SoundService
			local E = {}
			for U, J in ipairs(U) do
				local N, A = pcall(function()
					local U = Instance.new("Sound")
					U.SoundId = J
					U.Volume = 0
					U.Parent = C
					return U
				end)
				if N and A then
					pcall(function()
						A:Play()
					end)
					E[#E + 1] = A
				end
			end
			RunService.Heartbeat:Wait()
			for U, C in ipairs(E) do
				pcall(function()
					C:Stop()
				end)
				pcall(function()
					C:Destroy()
				end)
			end
			pcall(function()
				C:Destroy()
			end)
		end
		function FlyController.updateAmbientWind(U, C, J)
			if not eg.low or not eg.low.Parent then
				return
			end
			if not J then
				eg.low.Volume = eg.low.Volume * 0.85
				eg.high.Volume = eg.high.Volume * 0.85
				return
			end
			local E = Og and 0.2 or 1
			local N, A
			if U <= 2 then
				N = (C * 0.7) * E
				A = 0
			else
				N = math.max(0, (1 - (U - 2)) * 0.3) * E
				A = (C * 0.8) * E
			end
			local o = flightState.sfxVolume or 1
			eg.low.Volume = eg.low.Volume + (N * o - eg.low.Volume) * 0.07
			eg.high.Volume = eg.high.Volume + (A * o - eg.high.Volume) * 0.07
		end
		function FlyController.startSoundLoop()
			if not flightState.sfxEnabled then
				return
			end
			FlyController.createAmbientSounds()
			local C = RunService.Heartbeat:Connect(function()
				if not eg.low or not eg.low.Parent then
					return
				end
				if not flightState.flying then
					eg.low.Volume = eg.low.Volume * 0.88
					eg.high.Volume = eg.high.Volume * 0.88
					return
				end
				local C = (b and b.Parent) and b.Velocity.Magnitude or 0
				local N = math.clamp((C - 60) / 540, 0, 1)
				FlyController.updateAmbientWind(flightState.boostLevel, N, flightState.wasMoving)
			end)
			eg.conns[#eg.conns + 1] = C
		end
		function FlyController.stopSounds()
			FlyController.stopSubaruFlightMusic()
			for U, C in ipairs(eg.conns) do
				pcall(function()
					C:Disconnect()
				end)
			end
			eg.conns = {}
			if eg.low then
				FlyController.fadeVolume(eg.low, 0, 0.5)
				task.delay(0.6, function()
					pcall(function()
						eg.low:Stop()
						eg.low:Destroy()
					end)
					eg.low = nil
				end)
			end
			if eg.high then
				FlyController.fadeVolume(eg.high, 0, 0.5)
				task.delay(0.6, function()
					pcall(function()
						eg.high:Stop()
						eg.high:Destroy()
					end)
					eg.high = nil
				end)
			end
			if Hg then
				task.delay(1, function()
					pcall(function()
						Hg:Destroy()
					end)
					Hg = nil
				end)
			end
			Og = false
		end
		function FlyController.playBoostSound(C)
			if not flightState.sfxEnabled then
				return
			end
			local J = Pg[C]
			if not J then
				return
			end
			Og = true
			local E = FlyController.makeSoundLocal(J.id, false, 0)
			E.TimePosition = J.startAt or 0
			if C == 1 then
				E.PlaybackSpeed = 1.35
			end
			E:Play();
			(TweenService:Create(
				E,
				TweenInfo.new(0.12, Enum.EasingStyle.Linear),
				{ Volume = FlyController.sfxVol(J.vol) }
				)):Play()
			local A
			if J.endAt then
				A = J.endAt - (J.startAt or 0)
				local U = math.max(0, A - 0.2)
				task.delay(U, function()
					pcall(function()
						(TweenService:Create(E, TweenInfo.new(0.22, Enum.EasingStyle.Linear), { Volume = 0 })):Play()
						task.delay(0.25, function()
							pcall(function()
								E:Stop()
								E:Destroy()
							end)
						end)
					end)
				end)
			else
				A = 3
				E.Ended:Connect(function()
					pcall(function()
						E:Destroy()
					end)
				end)
			end
			task.delay(A, function()
				Og = false
			end)
		end
		function FlyController.playSonicBoom()
			if not flightState.sfxEnabled then
				return
			end
			local C = FlyController.makeSoundLocal("rbxasset://sounds/action_footsteps_plastic.mp3", false, 0)
			C.PlaybackSpeed = 0.3
			C:Play();
			(TweenService:Create(
				C,
				TweenInfo.new(0.08, Enum.EasingStyle.Linear),
				{ Volume = FlyController.sfxVol(0.5) }
				)):Play()
			task.delay(0.6, function()
				pcall(function()
					(TweenService:Create(C, TweenInfo.new(0.35, Enum.EasingStyle.Linear), { Volume = 0 })):Play()
					task.delay(0.4, function()
						pcall(function()
							C:Stop()
							C:Destroy()
						end)
					end)
				end)
			end)
		end
		local ug = nil
		function FlyController.createFlashGui()
			if ug then
				return
			end
			local U = Instance.new("ScreenGui")
			U.Name = "IFlyFlash"
			U.ResetOnSpawn = false
			U.IgnoreGuiInset = true
			U.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			U.Parent = localPlayer.PlayerGui
			local C = Instance.new("Frame")
			C.Name = "Flash"
			C.Size = UDim2.new(1, 0, 1, 0)
			C.Position = UDim2.new(0, 0, 0, 0)
			C.BackgroundColor3 = Color3.new(1, 1, 1)
			C.BackgroundTransparency = 1
			C.BorderSizePixel = 0
			C.ZIndex = 10
			C.Parent = U
			ug = U
		end
		function FlyController.doFlash(C, J, E)
			if not flightState.vfxEnabled then
				return
			end
			FlyController.createFlashGui()
			local A = ug and ug:FindFirstChild("Flash")
			if not A then
				return
			end
			A.BackgroundTransparency = 1
			(TweenService:Create(
				A,
				TweenInfo.new(J, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
				{ BackgroundTransparency = 1 - C }
				)):Play()
			task.delay(J, function()
				pcall(function()
					(TweenService:Create(
						A,
						TweenInfo.new(E, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
						{ BackgroundTransparency = 1 }
						)):Play()
				end)
			end)
		end
		function FlyController.destroyFlash()
			if ug then
				pcall(function()
					ug:Destroy()
				end)
				ug = nil
			end
		end
		function FlyController.triggerPostDecelShake(C)
			local J = math.clamp(0.7 + (C - 1) * 0.1, 0.7, 1) * flightState.boostShakeIntensity
			cameraShakeState.trauma = math.min(cameraShakeState.trauma + J, 1)
			flightState.fpShakeTrauma = math.min(flightState.fpShakeTrauma + J, 1)
			FlyController.doFlash(0.25 + (C - 1) * 0.05, 0.04, 0.35 + C * 0.05)
		end
		local Dg = nil
		local Bg = { flying = nil, loading = nil }
		local Zg = 10
		function FlyController.uiTween(U, C, J, E, A)
			local o = TweenService:Create(
				U,
				TweenInfo.new(J or 0.25, E or Enum.EasingStyle.Quint, A or Enum.EasingDirection.Out),
				C
			)
			o:Play()
			return o
		end
		function FlyController.getNotifGui()
			if Dg and Dg.Parent then
				return Dg
			end
			local U = Instance.new("ScreenGui")
			U.Name = "IFlyNotify"
			-- Keeps notifications above the menu instead of letting the panel cover them.
			U.DisplayOrder = 200
			U.ResetOnSpawn = false
			U.IgnoreGuiInset = true
			U.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			local parented = false
			if type(gethui) == "function" then
				parented = pcall(function()
					local hui = gethui()
					assert(hui, "gethui returned no parent")
					U.Parent = hui
					assert(U.Parent == hui, "notification GUI parent rejected")
				end)
			end
			if not parented then
				parented = pcall(function()
					local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
						or localPlayer:WaitForChild("PlayerGui", 10)
					assert(playerGui, "PlayerGui unavailable")
					U.Parent = playerGui
					assert(U.Parent == playerGui, "PlayerGui rejected notifications")
				end)
			end
			if not parented then
				parented = pcall(function()
					local coreGui = game:GetService("CoreGui")
					if syn and type(syn.protect_gui) == "function" then
						syn.protect_gui(U)
					end
					U.Parent = coreGui
					assert(U.Parent == coreGui, "CoreGui rejected notifications")
				end)
			end
			if not parented then
				U:Destroy()
				error("[Hpxfly] Nao foi possivel criar a GUI de notificacoes")
			end
			Dg = U
			return U
		end
		function FlyController.buildIconGlyph(U, C, E)
			if C == "success" then
				local C = Instance.new("Frame")
				C.Size = UDim2.new(0, 8, 0, 2.5)
				C.Position = UDim2.new(0.28, 0, 0.56, 0)
				C.AnchorPoint = Vector2.new(0, 0.5)
				C.Rotation = 45
				C.BackgroundColor3 = E
				C.BorderSizePixel = 0
				C.Parent = U;
				(Instance.new("UICorner", C)).CornerRadius = UDim.new(1, 0)
				local J = Instance.new("Frame")
				J.Size = UDim2.new(0, 14, 0, 2.5)
				J.Position = UDim2.new(0.46, 0, 0.46, 0)
				J.AnchorPoint = Vector2.new(0, 0.5)
				J.Rotation = -45
				J.BackgroundColor3 = E
				J.BorderSizePixel = 0
				J.Parent = U;
				(Instance.new("UICorner", J)).CornerRadius = UDim.new(1, 0)
			elseif C == "error" then
				local C = Instance.new("Frame")
				C.Size = UDim2.new(0, 16, 0, 2.5)
				C.Position = UDim2.new(0.5, 0, 0.5, 0)
				C.AnchorPoint = Vector2.new(0.5, 0.5)
				C.Rotation = 45
				C.BackgroundColor3 = E
				C.BorderSizePixel = 0
				C.Parent = U;
				(Instance.new("UICorner", C)).CornerRadius = UDim.new(1, 0)
				local J = Instance.new("Frame")
				J.Size = UDim2.new(0, 16, 0, 2.5)
				J.Position = UDim2.new(0.5, 0, 0.5, 0)
				J.AnchorPoint = Vector2.new(0.5, 0.5)
				J.Rotation = -45
				J.BackgroundColor3 = E
				J.BorderSizePixel = 0
				J.Parent = U;
				(Instance.new("UICorner", J)).CornerRadius = UDim.new(1, 0)
			elseif C == "loading" then
				local C = Instance.new("Frame")
				C.Size = UDim2.new(0, 18, 0, 18)
				C.Position = UDim2.new(0.5, 0, 0.5, 0)
				C.AnchorPoint = Vector2.new(0.5, 0.5)
				C.BackgroundTransparency = 1
				C.Parent = U;
				(Instance.new("UICorner", C)).CornerRadius = UDim.new(1, 0)
				local N = Instance.new("UIStroke")
				N.Color = E
				N.Thickness = 2.5
				N.Transparency = 0.15
				N.Parent = C
				local A = Instance.new("UIGradient")
				A.Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0),
					NumberSequenceKeypoint.new(0.7, 0.2),
					NumberSequenceKeypoint.new(1, 1),
				})
				A.Parent = N
				task.spawn(function()
					while C.Parent do
						A.Rotation = (os.clock() * 220) % 360
						RunService.Heartbeat:Wait()
					end
				end)
			elseif C == "reset" then
				local C = Instance.new("Frame")
				C.Size = UDim2.new(0, 16, 0, 16)
				C.Position = UDim2.new(0.5, 0, 0.5, 0)
				C.AnchorPoint = Vector2.new(0.5, 0.5)
				C.BackgroundTransparency = 1
				C.Parent = U;
				(Instance.new("UICorner", C)).CornerRadius = UDim.new(1, 0)
				local J = Instance.new("UIStroke")
				J.Color = E
				J.Thickness = 2.5
				J.Transparency = 0.1
				J.Parent = C
				local N = Instance.new("UIGradient")
				N.Rotation = 90
				N.Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0.3),
					NumberSequenceKeypoint.new(1, 1),
				})
				N.Parent = J
			else
				local C = Instance.new("Frame")
				C.Size = UDim2.new(0, 8, 0, 8)
				C.Position = UDim2.new(0.5, 0, 0.5, 0)
				C.AnchorPoint = Vector2.new(0.5, 0.5)
				C.BackgroundColor3 = E
				C.BorderSizePixel = 0
				C.Parent = U;
				(Instance.new("UICorner", C)).CornerRadius = UDim.new(1, 0)
			end
		end
		function FlyController.repositionNotifySlot(C)
			local J = Bg[C]
			if not J or not J.Parent then
				return
			end
			-- Top-right placement avoids the Roblox chat/player-list area and the bottom bar.
			local E = 26
			if C == "loading" and (Bg.flying and Bg.flying.Parent) then
				E = (E + Bg.flying.AbsoluteSize.Y) + Zg
			end
			local A = UDim2.new(1, -26, 0, E)
			J:SetAttribute("HomeY", E)
			if not J:GetAttribute("Entering") then
				FlyController.uiTween(J, { Position = A }, 0.3, Enum.EasingStyle.Quint)
			end
		end
		function FlyController.markAnnouncementRead()
			if not G then
				return
			end
			pcall(function()
				runtime.ensureSettingsFolder()
				writefile(runtime.ANNOUNCE_FILE, '{"read":true}')
			end)
		end
		function FlyController.hasReadAnnouncement()
			if not G then
				return true
			end
			local U, C = pcall(function()
				return readfile(runtime.ANNOUNCE_FILE)
			end)
			if not U or not C then
				return false
			end
			local J, E = pcall(function()
				return HttpService:JSONDecode(C)
			end)
			return J and (E and E.read == true)
		end
		runtime.guiHintShown = false
		runtime.GUI_HINT_MAX_COUNT = 3
		runtime.guiHintCountFile = "InvincibleFly_FE/gui_hint_count.json"
		function runtime.getGuiHintCount()
			if not G then
				return 0
			end
			local U, C = pcall(function()
				return readfile(runtime.guiHintCountFile)
			end)
			if not U or not C then
				return 0
			end
			local J, E = pcall(function()
				return HttpService:JSONDecode(C)
			end)
			if J and (E and type(E.count) == "number") then
				return E.count
			end
			return 0
		end
		function runtime.incrementGuiHintCount()
			if not G then
				return
			end
			local U = runtime.getGuiHintCount() + 1
			pcall(function()
				runtime.ensureSettingsFolder()
				writefile(runtime.guiHintCountFile, HttpService:JSONEncode({ count = U }))
			end)
		end
		runtime.crashHintFile = "InvincibleFly_FE/crash_hint_shown.json"
		function runtime.hasSeenCrashHint()
			if not G then
				return true
			end
			local U, C = pcall(function()
				return readfile(runtime.crashHintFile)
			end)
			if not U or not C then
				return false
			end
			local J, E = pcall(function()
				return HttpService:JSONDecode(C)
			end)
			return J and (E and E.seen == true)
		end
		function runtime.markCrashHintSeen()
			if not G then
				return
			end
			pcall(function()
				runtime.ensureSettingsFolder()
				writefile(runtime.crashHintFile, '{"seen":true}')
			end)
		end
		function FlyController.showAnnouncement(C, J, E)
			if FlyController.hasReadAnnouncement() then
				return
			end
			local N = Instance.new("ScreenGui")
			N.Name = "IFlyAnnouncement"
			N.ResetOnSpawn = false
			N.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			N.DisplayOrder = 50
			if gethui then
				N.Parent = gethui()
			elseif syn and syn.protect_gui then
				syn.protect_gui(N)
				N.Parent = game:GetService("CoreGui")
			else
				N.Parent = game:GetService("CoreGui")
			end
			local A = Instance.new("Frame")
			A.Size = UDim2.new(1, 0, 1, 0)
			A.BackgroundColor3 = Color3.new(0, 0, 0)
			A.BackgroundTransparency = 1
			A.BorderSizePixel = 0
			A.Parent = N
			FlyController.uiTween(A, { BackgroundTransparency = 0.45 }, 0.5, Enum.EasingStyle.Sine)
			local o = Instance.new("CanvasGroup")
			o.Size = UDim2.new(0, 420, 0, 0)
			o.AutomaticSize = Enum.AutomaticSize.Y
			o.AnchorPoint = Vector2.new(0.5, 0.5)
			o.Position = UDim2.new(0.5, 0, 0.52, 0)
			o.BackgroundTransparency = 1
			o.GroupTransparency = 0
			o.BorderSizePixel = 0
			o.Parent = N
			local t = Instance.new("Frame")
			t.Size = UDim2.new(1, 0, 1, 0)
			t.AutomaticSize = Enum.AutomaticSize.Y
			t.BackgroundColor3 = Color3.fromRGB(10, 15, 30)
			t.BackgroundTransparency = 0.04
			t.BorderSizePixel = 0
			t.Parent = o;
			(Instance.new("UICorner", t)).CornerRadius = UDim.new(0, 18)
			local L = Instance.new("UIStroke")
			L.Color = Color3.fromRGB(0, 0, 255)
			L.Transparency = 0.3
			L.Thickness = 1.5
			L.Parent = t
			local X = Instance.new("Frame")
			X.Size = UDim2.new(1, 0, 0, 4)
			X.BackgroundColor3 = Color3.fromRGB(0, 0, 255)
			X.BorderSizePixel = 0
			X.Parent = t;
			(Instance.new("UICorner", X)).CornerRadius = UDim.new(0, 18)
			local l = Instance.new("UIGradient")
			l.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 255)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 0, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 255)),
			})
			l.Parent = X
			local H = Instance.new("UIPadding")
			H.PaddingLeft = UDim.new(0, 28)
			H.PaddingRight = UDim.new(0, 28)
			H.PaddingTop = UDim.new(0, 28)
			H.PaddingBottom = UDim.new(0, 24)
			H.Parent = t
			local e = Instance.new("UIListLayout")
			e.SortOrder = Enum.SortOrder.LayoutOrder
			e.Padding = UDim.new(0, 12)
			e.Parent = t
			local O = Instance.new("TextLabel")
			O.Size = UDim2.new(1, 0, 0, 14)
			O.BackgroundTransparency = 1
			O.Text = E or ""
			O.TextColor3 = Color3.fromRGB(255, 255, 255)
			O.Font = Enum.Font.GothamBold
			O.TextSize = 11
			O.TextXAlignment = Enum.TextXAlignment.Left
			O.LayoutOrder = 1
			O.Parent = t
			local P = Instance.new("TextLabel")
			P.Size = UDim2.new(1, 0, 0, 0)
			P.AutomaticSize = Enum.AutomaticSize.Y
			P.BackgroundTransparency = 1
			P.Text = C
			P.TextColor3 = Color3.fromRGB(255, 255, 255)
			P.Font = Enum.Font.GothamBold
			P.TextSize = 22
			P.TextWrapped = true
			P.TextXAlignment = Enum.TextXAlignment.Left
			P.LayoutOrder = 2
			P.Parent = t
			local u = Instance.new("Frame")
			u.Size = UDim2.new(1, 0, 0, 1)
			u.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			u.BackgroundTransparency = 0.82
			u.BorderSizePixel = 0
			u.LayoutOrder = 3
			u.Parent = t
			local D = Instance.new("TextLabel")
			D.Size = UDim2.new(1, 0, 0, 0)
			D.AutomaticSize = Enum.AutomaticSize.Y
			D.BackgroundTransparency = 1
			D.Text = J
			D.TextColor3 = Color3.fromRGB(255, 255, 255)
			D.Font = Enum.Font.Gotham
			D.TextSize = 14
			D.TextWrapped = true
			D.LineHeight = 1.4
			D.TextXAlignment = Enum.TextXAlignment.Left
			D.LayoutOrder = 4
			D.Parent = t
			local B = Instance.new("TextButton")
			B.Size = UDim2.new(1, 0, 0, 42)
			B.BackgroundColor3 = Color3.fromRGB(0, 0, 255)
			B.BackgroundTransparency = 0.3
			B.Text = "Got it"
			B.TextColor3 = Color3.fromRGB(255, 255, 255)
			B.Font = Enum.Font.GothamBold
			B.TextSize = 13
			B.AutoButtonColor = false
			B.LayoutOrder = 5
			B.Parent = t;
			(Instance.new("UICorner", B)).CornerRadius = UDim.new(0, 12)
			B.MouseEnter:Connect(function()
				FlyController.uiTween(B, { BackgroundTransparency = 0.15 }, 0.15, Enum.EasingStyle.Sine)
			end)
			B.MouseLeave:Connect(function()
				FlyController.uiTween(B, { BackgroundTransparency = 0.3 }, 0.15, Enum.EasingStyle.Sine)
			end)
			local function Z()
				FlyController.markAnnouncementRead()
				FlyController.uiTween(A, { BackgroundTransparency = 1 }, 0.35, Enum.EasingStyle.Sine)
				FlyController.uiTween(
					o,
					{ GroupTransparency = 1, Position = UDim2.new(0.5, 0, 0.54, 0) },
					0.35,
					Enum.EasingStyle.Quint
				)
				task.delay(0.4, function()
					pcall(function()
						N:Destroy()
					end)
				end)
			end
			B.MouseButton1Click:Connect(Z)
			A.InputBegan:Connect(function(U)
				if U.UserInputType == Enum.UserInputType.MouseButton1 then
					Z()
				end
			end)
			o.Position = UDim2.new(0.5, 0, 0.56, 0)
			o.GroupTransparency = 1
			FlyController.uiTween(
				o,
				{ Position = UDim2.new(0.5, 0, 0.5, 0), GroupTransparency = 0 },
				0.45,
				Enum.EasingStyle.Back
			)
		end
		function FlyController.notify(C, E, N, A, o, L, X)
			o = o or 3
			N = N or Color3.fromRGB(0, 0, 255)
			A = A or "info"
			L = L or "flying"
			if not Bg[L] then
				L = "flying"
			end
			if flightState.sfxEnabled then
				pcall(function()
					local notificationSound = FlyController.makeSoundLocal(flightConfig.NOTIFICATION_SOUND_ID, false, 0)
					notificationSound.Volume = math.clamp((flightState.sfxVolume or 1) * 0.65, 0, 1)
					notificationSound:Play()
					task.delay(1.5, function()
						pcall(function()
							notificationSound:Stop()
							notificationSound:Destroy()
						end)
					end)
				end)
			end
			local l = FlyController.getNotifGui()
			if Bg[L] and Bg[L].Parent then
				local C = Bg[L]
				Bg[L] = nil
				pcall(function()
					FlyController.uiTween(C, {
						Position = C.Position + UDim2.new(0, C.AbsoluteSize.X + 40, 0, 0),
						GroupTransparency = 1,
					}, 0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
				end)
				task.delay(0.26, function()
					pcall(function()
						C:Destroy()
					end)
				end)
			end
			local H, e = 280, 430
			local O, P, u, D = 14, 12, 16, 12
			local B, Z = 34, 12
			local F = (O + B) + Z
			local v = (e - F) - u
			local q = (TextService:GetTextSize(C, 16, Enum.Font.GothamBold, Vector2.new(v, math.huge))).X
			local h = 0
			if E and E ~= "" then
				h = (TextService:GetTextSize(E, 13, Enum.Font.Gotham, Vector2.new(v, math.huge))).X
			end
			local W = (F + math.max(q, h)) + u
			local c = math.clamp(W, H, e)
			local f = Instance.new("CanvasGroup")
			f.Size = UDim2.new(0, c, 0, 0)
			f.AutomaticSize = Enum.AutomaticSize.Y
			f.Position = UDim2.new(1, c + 32, 0, 26)
			f.AnchorPoint = Vector2.new(1, 0)
			f.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			f.BackgroundTransparency = 0
			f.GroupTransparency = 1
			f.BorderSizePixel = 0
			f.Parent = l
			f:SetAttribute("Entering", true)
			Bg[L] = f;
			(Instance.new("UICorner", f)).CornerRadius = UDim.new(0, 18)
			local y = Instance.new("UIStroke")
			y.Color = Color3.new(1, 1, 1)
			y.Transparency = 0.3
			y.Thickness = 1.3
			y.Parent = f
			local w = Instance.new("UIGradient")
			w.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 255)),
				ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 0, 255)),
				ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 255)),
			})
			w.Parent = y
			local Y = Instance.new("UIGradient")
			Y.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(225, 225, 230)),
			})
			Y.Rotation = 105
			Y.Parent = f
			local V = Instance.new("Frame")
			V.Size = UDim2.new(0, B, 0, B)
			V.Position = UDim2.new(0, O, 0, P)
			V.BackgroundColor3 = N
			V.BackgroundTransparency = 0.78
			V.Parent = f;
			(Instance.new("UICorner", V)).CornerRadius = UDim.new(1, 0)
			local Q = Instance.new("UIStroke")
			Q.Color = N
			Q.Transparency = 0.35
			Q.Thickness = 1.3
			Q.Parent = V
			FlyController.buildIconGlyph(V, A, N)
			local r = Instance.new("Frame")
			r.Size = UDim2.new(1, -(F + u), 0, 0)
			r.AutomaticSize = Enum.AutomaticSize.Y
			r.Position = UDim2.new(0, F, 0, P - 2)
			r.BackgroundTransparency = 1
			r.Parent = f
			local k = Instance.new("UIListLayout")
			k.SortOrder = Enum.SortOrder.LayoutOrder
			k.Padding = UDim.new(0, 3)
			k.Parent = r
			local m = Instance.new("TextLabel")
			m.Size = UDim2.new(1, 0, 0, 16)
			m.LayoutOrder = 1
			m.BackgroundTransparency = 1
			m.Text = C
			m.TextColor3 = Color3.fromRGB(255, 255, 255)
			m.Font = Enum.Font.GothamBold
			m.TextSize = 16
			m.TextXAlignment = Enum.TextXAlignment.Left
			m.TextTruncate = Enum.TextTruncate.AtEnd
			m.Parent = r
			local M = Instance.new("TextLabel")
			M.Size = UDim2.new(1, 0, 0, 0)
			M.AutomaticSize = Enum.AutomaticSize.Y
			M.LayoutOrder = 2
			M.BackgroundTransparency = 1
			M.Text = E or ""
			M.TextColor3 = Color3.fromRGB(255, 255, 255)
			M.Font = Enum.Font.Gotham
			M.TextSize = 13
			M.TextWrapped = true
			M.TextXAlignment = Enum.TextXAlignment.Left
			M.TextYAlignment = Enum.TextYAlignment.Top
			if E and E ~= "" then
				M.Parent = r
			end
			local T = Instance.new("Frame")
			T.Size = UDim2.new(1, 0, 0, 7)
			T.BackgroundTransparency = 1
			T.LayoutOrder = 3
			T.Parent = r
			local a = Instance.new("Frame")
			a.Size = UDim2.new(1, 0, 0, 3)
			a.LayoutOrder = 4
			a.BackgroundColor3 = Color3.fromRGB(54, 54, 60)
			a.BackgroundTransparency = 0.85
			a.BorderSizePixel = 0
			a.Parent = r;
			(Instance.new("UICorner", a)).CornerRadius = UDim.new(1, 0)
			local z = Instance.new("Frame")
			z.Size = UDim2.new(1, 0, 1, 0)
			z.BackgroundColor3 = N
			z.BorderSizePixel = 0
			z.Parent = a;
			(Instance.new("UICorner", z)).CornerRadius = UDim.new(1, 0)
			local S = Instance.new("UIGradient")
			S.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, N),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
			})
			S.Parent = z
			local K = Instance.new("Frame")
			K.Size = UDim2.new(1, 0, 0, D)
			K.LayoutOrder = 5
			K.BackgroundTransparency = 1
			K.Parent = r
			V.Size = UDim2.new(0, 0, 0, 0)
			V.Position = UDim2.new(0, O + B / 2, 0, P + B / 2)
			local b = 26
			if L == "loading" and (Bg.flying and Bg.flying.Parent) then
				b = (b + Bg.flying.AbsoluteSize.Y) + Zg
			end
			FlyController.uiTween(
				f,
				{ Position = UDim2.new(1, -26, 0, b), GroupTransparency = 0 },
				0.42,
				Enum.EasingStyle.Back
			)
			task.delay(0.42, function()
				f:SetAttribute("Entering", nil)
				if L == "flying" then
					FlyController.repositionNotifySlot("loading")
				end
			end)
			task.delay(0.1, function()
				pcall(function()
					FlyController.uiTween(
						V,
						{ Size = UDim2.new(0, B, 0, B), Position = UDim2.new(0, O, 0, P) },
						0.5,
						Enum.EasingStyle.Elastic
					)
				end)
			end)
			if L == "flying" then
				task.spawn(function()
					local C = f.AbsoluteSize.Y
					while f.Parent do
						if f.AbsoluteSize.Y ~= C then
							C = f.AbsoluteSize.Y
							FlyController.repositionNotifySlot("loading")
						end
						RunService.Heartbeat:Wait()
					end
				end)
			end
			task.spawn(function()
				local U = os.clock()
				while f.Parent do
					w.Rotation = ((os.clock() - U) * 40) % 360
					Q.Transparency = 0.3 + 0.25 * (0.5 + 0.5 * math.sin((os.clock() - U) * 3))
					RunService.Heartbeat:Wait()
				end
			end)
			FlyController.uiTween(z, { Size = UDim2.new(0, 0, 1, 0) }, o, Enum.EasingStyle.Linear)
			local I = false
			local function x()
				if I then
					return
				end
				I = true
				if Bg[L] ~= f then
					return
				end
				Bg[L] = nil
				pcall(function()
					FlyController.uiTween(
						f,
						{ Position = f.Position + UDim2.new(0, c + 40, 0, 0), GroupTransparency = 1 },
						0.32,
						Enum.EasingStyle.Quint,
						Enum.EasingDirection.In
					)
				end)
				task.delay(0.38, function()
					pcall(function()
						f:Destroy()
					end)
					if L == "flying" then
						FlyController.repositionNotifySlot("loading")
					end
				end)
			end
			if X then
				pcall(function()
					f.Active = true
					f.InputBegan:Connect(function(U)
						if
							U.UserInputType == Enum.UserInputType.MouseButton1
							or U.UserInputType == Enum.UserInputType.Touch
						then
							pcall(X)
							x()
						end
					end)
				end)
			end
			task.delay(o, x)
		end
		function runtime.parseVersionParts(U)
			local C = {}
			for U in (tostring(U)):gmatch("%d+") do
				table.insert(C, tonumber(U))
			end
			return C
		end
		function runtime.isRemoteVersionNewer(U, C)
			local J, E = runtime.parseVersionParts(U), runtime.parseVersionParts(C)
			local N = math.max(#J, #E)
			for U = 1, N, 1 do
				local C, N = J[U] or 0, E[U] or 0
				if C > N then
					return true
				end
				if C < N then
					return false
				end
			end
			return false
		end
		function runtime.fetchUrl(U)
			local C, J
			C, J = pcall(function()
				return game:HttpGet(U, true)
			end)
			if C and (type(J) == "string" and J ~= "") then
				return J
			end
			C, J = pcall(function()
				return HttpService:GetAsync(U)
			end)
			if C and (type(J) == "string" and J ~= "") then
				return J
			end
			local E = (typeof(request) == "function" and request)
				or (typeof(http_request) == "function" and http_request)
			if E then
				C, J = pcall(function()
					local C = E({ Url = U, Method = "GET" })
					return C and C.Body
				end)
				if C and (type(J) == "string" and J ~= "") then
					return J
				end
			end
			if syn and typeof(syn.request) == "function" then
				C, J = pcall(function()
					local C = syn.request({ Url = U, Method = "GET" })
					return C and C.Body
				end)
				if C and (type(J) == "string" and J ~= "") then
					return J
				end
			end
			return nil
		end
		function runtime.checkForUpdate()
			if runtime.killed then
				return false
			end
			if runtime.updateNoticeShown then
				return true
			end
			local C = runtime.fetchUrl(flightConfig.VERSION_CHECK_URL)
			if type(C) ~= "string" then
				return false
			end
			local J = C:match("%S+")
			if not J or J == "" then
				return false
			end
			if runtime.isRemoteVersionNewer(J, flightConfig.SCRIPT_VERSION) then
				runtime.updateNoticeShown = true
				pcall(function()
					FlyController.notify(
						"HPX Fly",
						"Existe uma versao mais recente. Execute o script novamente para atualizar.",
						Color3.fromRGB(0, 0, 255),
						"error",
						8
					)
				end)
				return true
			end
			return false
		end
		local Fg = Color3.fromRGB(255, 255, 255)
		local vg = Color3.fromRGB(10, 15, 30)
		local hg = Color3.fromRGB(0, 0, 255)
		local Wg = Color3.fromRGB(255, 255, 255)
		local cg = Color3.fromRGB(255, 255, 255)
		local fg = Color3.fromRGB(255, 255, 255)
		local dg = Color3.fromRGB(255, 255, 255)
		local yg = Color3.fromRGB(0, 0, 255)
		local wg = Color3.fromRGB(255, 255, 255)
		local Yg = hg
		local Vg
		local Qg
		local rg
		function FlyController._buildSettingsUI()
			rg = {
				open = false,
				capturing = nil,
				inputLockUntil = 0,
				container = nil,
				card = nil,
				buttons = {},
			}
			local viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
			-- Larger default card while still fitting on compact displays.
			local C = math.clamp(viewport.X - 32, 260, 500)
			local A = math.clamp(viewport.Y - 32, 360, 760)
			local widthScale = math.min(C / math.max(viewport.X, 1), 0.95)
			local heightScale = math.min(A / math.max(viewport.Y, 1), 0.95)
			local o = 0.2
			local X
			local function H()
				if X and X.Parent then
					X.Enabled = true
					return X
				end
				local U = Instance.new("ScreenGui")
				U.Name = "IFlyMenu"
				U.DisplayOrder = 100
				U.Enabled = true
				U.ResetOnSpawn = false
				U.IgnoreGuiInset = true
				U.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
				local parented = false
				if type(gethui) == "function" then
					parented = pcall(function()
						U.Parent = gethui()
						assert(U.Parent, "GUI parent unavailable")
					end)
				end
				if not parented then
					parented = pcall(function()
						local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
							or localPlayer:WaitForChild("PlayerGui", 10)
						assert(playerGui, "PlayerGui unavailable")
						U.Parent = playerGui
						assert(U.Parent == playerGui, "PlayerGui rejected the menu")
					end)
				end
				if not parented then
					parented = pcall(function()
						local coreGui = game:GetService("CoreGui")
						U.Parent = coreGui
						assert(U.Parent == coreGui, "CoreGui rejected the menu")
					end)
				end
				if not parented then
					U:Destroy()
					error("[Hpxfly] Nao foi possivel criar o painel no PlayerGui ou CoreGui")
				end
				X = U
				return U
			end
			local function O(C)
				local J = C.Size
				FlyController.uiTween(C, { Size = J - UDim2.new(0, 6, 0, 4) }, 0.07, Enum.EasingStyle.Quad)
				task.delay(0.08, function()
					pcall(function()
						FlyController.uiTween(C, { Size = J }, 0.25, Enum.EasingStyle.Back)
					end)
				end)
			end
			local function P()
				rg.capturing = nil
				rg.inputLockUntil = os.clock() + o
			end
			local function D(C, N, A)
				if rg.capturing then
					return
				end
				rg.capturing = C
				A = A or N:FindFirstChildOfClass("UIStroke")
				N.Text = "pressione uma tecla"
				FlyController.uiTween(
					N,
					{ BackgroundColor3 = hg, BackgroundTransparency = 0.55 },
					0.2,
					Enum.EasingStyle.Sine
				)
				if A then
					A.Color = hg
				end
				task.spawn(function()
					local E = os.clock()
					while rg.capturing == C and N.Parent do
						if A then
							A.Transparency = 0.1 + 0.35 * (0.5 + 0.5 * math.sin((os.clock() - E) * 6))
						end
						RunService.Heartbeat:Wait()
					end
					if A then
						A.Color = Color3.fromRGB(0, 0, 255)
						A.Transparency = 0.5
					end
					pcall(function()
						FlyController.uiTween(
							N,
							{ BackgroundColor3 = Color3.fromRGB(10, 15, 30), BackgroundTransparency = 0.08 },
							0.25,
							Enum.EasingStyle.Sine
						)
					end)
				end)
				local function o()
					N.Text = FlyController.prettyKeyName(flightConfig[C.cfg])
					P()
				end
				local t
				t = UserInputService.InputBegan:Connect(function(J)
					if J.UserInputType ~= Enum.UserInputType.Keyboard then
						return
					end
					local E = J.KeyCode
					if FlyController.isShiftKeyName(E.Name) then
						N.Text = "Shift reservado ao Roblox"
						return
					end
					t:Disconnect()
					if E == Enum.KeyCode.Escape or E == Enum.KeyCode.Unknown then
						o()
						return
					end
					for C, J in ipairs(i) do
						if flightConfig[J] == E then
							FlyController.notify(
								"Tecla em uso",
								FlyController.prettyKeyName(E) .. " ja esta sendo usada para movimento",
								yg,
								"error",
								2.5
							)
							o()
							return
						end
					end
					local A = nil
					for U, J in ipairs(n) do
						if J.id ~= C.id and flightConfig[J.cfg] == E then
							A = J
							break
						end
					end
					local L = flightConfig[C.cfg]
					local nextFlyKey = flightConfig.KEY_TOGGLE
					if C.id == "fly" then
						nextFlyKey = E
					elseif A and A.id == "fly" then
						nextFlyKey = L
					end
					if nextFlyKey and runtime.canUsePanelFlyKey and not runtime.canUsePanelFlyKey(nextFlyKey) then
						FlyController.notify("Tecla em uso", "Essa tecla ja esta reservada no painel HPX", yg, "error", 2.5)
						o()
						return
					end
					flightConfig[C.cfg] = E
					savedSettings.binds[C.id] = E.Name
					if A then
						flightConfig[A.cfg] = L
						savedSettings.binds[A.id] = L.Name
						local C = rg.buttons[A.id]
						if C then
							C.Text = FlyController.prettyKeyName(L)
						end
					end
					if runtime.syncPanelFlyKey then
						runtime.syncPanelFlyKey()
					end
					FlyController.saveSettings(savedSettings)
					N.Text = FlyController.prettyKeyName(E)
					P()
					O(N)
					e()
					if A then
						FlyController.notify(
							"Teclas trocadas",
							C.label
								.. (
									" \226\134\146 "
									.. (
										FlyController.prettyKeyName(E)
										.. (
											"  |  "
											.. (A.label .. (" \226\134\146 " .. FlyController.prettyKeyName(L)))
										)
									)
								),
							wg,
							"success",
							3
						)
					else
						FlyController.notify(
							"Tecla salva",
							C.label .. ("  \226\134\146  " .. FlyController.prettyKeyName(E)),
							wg,
							"success",
							2
						)
					end
				end)
			end
			local function w(C, J, E)
				local N = Instance.new("Frame")
				N.Size = UDim2.new(0, 44, 0, 24)
				N.BackgroundColor3 = J and hg or Color3.fromRGB(0, 0, 255)
				N.BackgroundTransparency = 0.25
				N.ClipsDescendants = true
				N.Active = true
				N.Parent = C;
				(Instance.new("UICorner", N)).CornerRadius = UDim.new(1, 0)
				local A = Instance.new("UIStroke")
				A.Color = hg
				A.Transparency = 0.6
				A.Thickness = 1
				A.Parent = N
				local o = Instance.new("Frame")
				o.Size = UDim2.new(0, 18, 0, 18)
				o.Position = J and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
				o.BackgroundColor3 = Color3.new(1, 1, 1)
				o.Parent = N;
				(Instance.new("UICorner", o)).CornerRadius = UDim.new(1, 0)
				local t = Instance.new("UIStroke")
				t.Color = Color3.fromRGB(0, 0, 0)
				t.Transparency = 0.85
				t.Thickness = 1
				t.Parent = o
				local L = J
				N.InputBegan:Connect(function(C)
					if
						C.UserInputType == Enum.UserInputType.MouseButton1
						or C.UserInputType == Enum.UserInputType.Touch
					then
						L = not L
						local C = L and hg or Color3.fromRGB(0, 0, 255)
						local J = L and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
						FlyController.uiTween(N, { BackgroundColor3 = C }, 0.25, Enum.EasingStyle.Sine)
						FlyController.uiTween(o, { Position = J }, 0.25, Enum.EasingStyle.Back)
						E(L)
					end
				end)
				return {
					set = function(C)
						if L == C then
							return
						end
						L = C
						local J = L and hg or Color3.fromRGB(0, 0, 255)
						local E = L and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
						FlyController.uiTween(N, { BackgroundColor3 = J }, 0.25, Enum.EasingStyle.Sine)
						FlyController.uiTween(o, { Position = E }, 0.25, Enum.EasingStyle.Back)
					end,
				}
			end
			function runtime.wireSlider(U, C, J)
				local N = Instance.new("TextButton")
				N.Name = "SliderHitbox"
				N.Text = ""
				N.AutoButtonColor = false
				N.BackgroundTransparency = 1
				N.AnchorPoint = Vector2.new(0, 0.5)
				N.Size = UDim2.new(1, 16, 0, 30)
				N.Position = UDim2.new(0, -8, 0.5, 0)
				N.ZIndex = U.ZIndex + 5
				N.Parent = U
				local A, o, t = nil, nil, true
				local function L()
					if not A then
						return
					end
					A = nil
					if o then
						pcall(function()
							o.ScrollingEnabled = t
						end)
					end
					o = nil
					if J then
						pcall(J)
					end
				end
				N.InputBegan:Connect(function(J)
					local E = J.UserInputType
					if E ~= Enum.UserInputType.MouseButton1 and E ~= Enum.UserInputType.Touch then
						return
					end
					if A then
						return
					end
					A = J
					o = U:FindFirstAncestorOfClass("ScrollingFrame")
					if o then
						t = o.ScrollingEnabled
						o.ScrollingEnabled = false
					end
					C(J.Position.X)
				end)
				local X = UserInputService.InputChanged:Connect(function(U)
					if not A then
						return
					end
					if A.UserInputType == Enum.UserInputType.Touch then
						if U ~= A then
							return
						end
					elseif U.UserInputType ~= Enum.UserInputType.MouseMovement then
						return
					end
					C(U.Position.X)
				end)
				local l = UserInputService.InputEnded:Connect(function(U)
					if not A then
						return
					end
					if
						U == A
						or (
							A.UserInputType == Enum.UserInputType.MouseButton1
								and U.UserInputType == Enum.UserInputType.MouseButton1
						)
					then
						L()
					end
				end)
				N.Destroying:Connect(function()
					X:Disconnect()
					l:Disconnect()
				end)
			end
			local function Q(C, J, E, N, A, o, t, L)
				local X = Instance.new("Frame")
				X.Size = UDim2.new(1, 0, 0, 58)
				X.BackgroundColor3 = Fg
				X.BackgroundTransparency = 0.9
				X.BorderSizePixel = 0
				X.LayoutOrder = J
				X.Parent = C;
				(Instance.new("UICorner", X)).CornerRadius = UDim.new(0, 13)
				local H = Instance.new("UIStroke", X)
				H.Color = Color3.new(1, 1, 1)
				H.Transparency = 0.86
				H.Thickness = 1
				X.MouseEnter:Connect(function()
					FlyController.uiTween(X, { BackgroundTransparency = 0.8 }, 0.15, Enum.EasingStyle.Sine)
					FlyController.uiTween(H, { Transparency = 0.62 }, 0.15, Enum.EasingStyle.Sine)
				end)
				X.MouseLeave:Connect(function()
					FlyController.uiTween(X, { BackgroundTransparency = 0.9 }, 0.2, Enum.EasingStyle.Sine)
					FlyController.uiTween(H, { Transparency = 0.86 }, 0.2, Enum.EasingStyle.Sine)
				end)
				local e = Instance.new("TextLabel", X)
				e.Size = UDim2.new(0.6, 0, 0, 20)
				e.Position = UDim2.new(0, 14, 0, 6)
				e.BackgroundTransparency = 1
				e.Text = E
				e.TextColor3 = cg
				e.TextSize = 12
				e.Font = Enum.Font.GothamMedium
				e.TextXAlignment = Enum.TextXAlignment.Left
				local O = Instance.new("TextLabel", X)
				O.Size = UDim2.new(0.38, -16, 0, 20)
				O.Position = UDim2.new(0.62, 0, 0, 6)
				O.BackgroundTransparency = 1
				O.TextColor3 = Color3.fromRGB(255, 255, 255)
				O.TextSize = 12
				O.Font = Enum.Font.GothamBold
				O.TextXAlignment = Enum.TextXAlignment.Right
				local function P(U)
					return o and string.format("%.1f", U)
						or ("x" .. string.format(U >= 100 and "%.0f" or "%.2f", U))
				end
				O.Text = P(N())
				local u = Instance.new("Frame", X)
				u.Size = UDim2.new(1, -28, 0, 6)
				u.Position = UDim2.new(0, 14, 0, 38)
				u.BackgroundColor3 = Color3.new(1, 1, 1)
				u.BackgroundTransparency = 0.88
				u.BorderSizePixel = 0
				(Instance.new("UICorner", u)).CornerRadius = UDim.new(1, 0)
				local D = Instance.new("Frame", u)
				D.Name = "Fill"
				D.BackgroundColor3 = hg
				D.BorderSizePixel = 0
				(Instance.new("UICorner", D)).CornerRadius = UDim.new(1, 0)
				local B = Instance.new("Frame", u)
				B.Size = UDim2.new(0, 14, 0, 14)
				B.AnchorPoint = Vector2.new(0.5, 0.5)
				B.BackgroundColor3 = Color3.new(1, 1, 1)
				B.BorderSizePixel = 0
				B.ZIndex = 2
				(Instance.new("UICorner", B)).CornerRadius = UDim.new(1, 0)
				local Z = Instance.new("UIStroke", B)
				Z.Color = hg
				Z.Thickness = 1.5
				local function F(C, J)
					C = math.max(C, o and t or 0.01)
					A(C)
					O.Text = P(C)
					local E = math.clamp((C - t) / (L - t), 0, 1)
					FlyController.uiTween(D, { Size = UDim2.new(E, 0, 1, 0) }, 0.1, Enum.EasingStyle.Sine)
					B.Position = UDim2.new(E, 0, 0.5, 0)
					if not J then
						FlyController.persistSettings()
					end
				end
				do
					local U = math.clamp((N() - t) / (L - t), 0, 1)
					D.Size = UDim2.new(U, 0, 1, 0)
					B.Position = UDim2.new(U, 0, 0.5, 0)
				end
				local function v(U)
					local C = u.AbsoluteSize.X
					local J = u.AbsolutePosition.X
					local E = math.clamp(U - J, 0, C)
					local N = E / math.max(C, 1)
					F(t + (L - t) * N, true)
				end
				runtime.wireSlider(u, v, FlyController.persistSettings)
				return { container = X, fill = D, valueLabel = O, apply = F }
			end
			local function b(C, E)
				local N = vg
				local A = Color3.fromRGB(0, 0, 255)
				local o = Color3.fromRGB(10, 15, 30)
				local t = Color3.fromRGB(0, 0, 255)
				local L = hg
				local X = Fg
				local l = cg
				local H = Fg
				local e = Instance.new("Frame")
				e.Size = UDim2.new(1, 0, 1, 0)
				e.BackgroundTransparency = 1
				e.Visible = false
				e.Parent = C
				local P = Instance.new("Frame")
				P.Size = UDim2.new(1, 0, 0, 26)
				P.BackgroundTransparency = 1
				P.Parent = e
				local u = Instance.new("TextLabel")
				u.Size = UDim2.new(1, -70, 1, 0)
				u.Position = UDim2.new(0, 2, 0, 0)
				u.BackgroundTransparency = 1
				u.Text = E.headerText
				u.TextColor3 = dg
				u.TextSize = 10
				u.Font = Enum.Font.GothamBold
				u.TextXAlignment = Enum.TextXAlignment.Left
				u.Parent = P
				local D = Instance.new("Frame")
				D.Size = UDim2.new(0, 40, 0, 18)
				D.Position = UDim2.new(1, -44, 0.5, -9)
				D.BackgroundColor3 = Fg
				D.BackgroundTransparency = 0.72
				D.Parent = P;
				(Instance.new("UICorner", D)).CornerRadius = UDim.new(1, 0)
				local B = Instance.new("UIStroke", D)
				B.Color = Color3.new(1, 1, 1)
				B.Transparency = 0.75
				B.Thickness = 1
				local Z = Instance.new("TextLabel", D)
				Z.Size = UDim2.new(1, 0, 1, 0)
				Z.BackgroundTransparency = 1
				local F = {}
				local v = 0
				if E.groups then
					for U, C in ipairs(E.groups) do
						table.insert(F, { isHeader = true, label = C.label })
						for U, C in ipairs(C.names) do
							table.insert(F, { isHeader = false, name = C })
							v = v + 1
						end
					end
				else
					for U, C in ipairs(E.order) do
						table.insert(F, { isHeader = false, name = C })
						v = v + 1
					end
				end
				Z.Text = tostring(v)
				Z.TextColor3 = fg
				Z.TextSize = 10
				Z.Font = Enum.Font.GothamBold
				local q = 0
				local h = nil
				if E.searchable then
					q = 34
					local U = Instance.new("Frame")
					U.Size = UDim2.new(1, 0, 0, 30)
					U.Position = UDim2.new(0, 0, 0, 28)
					U.BackgroundColor3 = Fg
					U.BackgroundTransparency = 0.86
					U.Parent = e;
					(Instance.new("UICorner", U)).CornerRadius = UDim.new(0, 10)
					local C = Instance.new("UIStroke", U)
					C.Color = Color3.new(1, 1, 1)
					C.Transparency = 0.8
					C.Thickness = 1
					local J = Instance.new("Frame")
					J.Size = UDim2.new(0, 11, 0, 11)
					J.Position = UDim2.new(0, 10, 0.5, -8)
					J.BackgroundTransparency = 1
					J.Parent = U;
					(Instance.new("UICorner", J)).CornerRadius = UDim.new(1, 0)
					local E = Instance.new("UIStroke", J)
					E.Color = dg
					E.Thickness = 1.5
					local N = Instance.new("Frame")
					N.Size = UDim2.new(0, 6, 0, 1.5)
					N.Position = UDim2.new(0, 18, 0.5, 2)
					N.Rotation = 45
					N.BackgroundColor3 = dg
					N.BorderSizePixel = 0
					N.Parent = U
					h = Instance.new("TextBox")
					h.Size = UDim2.new(1, -34, 1, 0)
					h.Position = UDim2.new(0, 28, 0, 0)
					h.BackgroundTransparency = 1
					h.Text = ""
					h.PlaceholderText = "Buscar poses\226\128\166"
					h.PlaceholderColor3 = dg
					h.TextColor3 = cg
					h.Font = Enum.Font.GothamMedium
					h.TextSize = 12
					h.TextXAlignment = Enum.TextXAlignment.Left
					h.ClearTextOnFocus = false
					h.Parent = U
				end
				local W = Instance.new("ScrollingFrame")
				W.Name = "AnimationScroller"
				W.Size = UDim2.new(1, 0, 1, -(30 + q))
				W.Position = UDim2.new(0, 0, 0, 30 + q)
				W.BackgroundTransparency = 1
				W.ScrollBarThickness = 4
				W.ScrollingDirection = Enum.ScrollingDirection.Y
				W.VerticalScrollBarInset = Enum.ScrollBarInset.Always
				W.ScrollBarImageColor3 = hg
				W.ScrollBarImageTransparency = 0.35
				W.CanvasSize = UDim2.new(0, 0, 0, 0)
				W.AutomaticCanvasSize = Enum.AutomaticSize.Y
				W.Parent = e
				local c = Instance.new("UIListLayout")
				c.Padding = UDim.new(0, 7)
				c.SortOrder = Enum.SortOrder.LayoutOrder
				c.Parent = W
				local f = Instance.new("UIPadding")
				f.PaddingRight = UDim.new(0, 16)
				f.PaddingTop = UDim.new(0, 2)
				f.PaddingBottom = UDim.new(0, 6)
				f.Parent = W
				local d = {}
				local function y(C, J, E, e)
					local O = E and 0 or 0.3
					local function P(C, J)
						if E then
							for U, J in pairs(J) do
								pcall(function()
									C[U] = J
								end)
							end
						else
							FlyController.uiTween(C, J, O, Enum.EasingStyle.Quint)
						end
					end
					if J then
						C.selGrad.Color = e
							and ColorSequence.new({
								ColorSequenceKeypoint.new(0, o),
								ColorSequenceKeypoint.new(1, t),
							})
							or ColorSequence.new({
								ColorSequenceKeypoint.new(0, N),
								ColorSequenceKeypoint.new(1, A),
							})
						C.selStrokeGrad.Color = e
							and ColorSequence.new({
								ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 255)),
								ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 255, 255)),
								ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 0, 255)),
								ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 255, 255)),
								ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 255)),
							})
							or ColorSequence.new({
								ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 255)),
								ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 255, 255)),
								ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 0, 255)),
								ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 255, 255)),
								ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 255)),
							})
						P(C.selBg, { BackgroundTransparency = 0.04 })
						P(
							C.glow,
							{ ImageTransparency = 0.62, ImageColor3 = e and L or Color3.fromRGB(0, 0, 255) }
						)
						P(C.baseStroke, { Transparency = 1 })
						P(C.selStroke, { Transparency = 0.25 })
						P(C.label, { TextColor3 = Color3.fromRGB(255, 255, 255) })
						C.label.Font = Enum.Font.GothamBold
						P(C.ring, { BackgroundTransparency = 1 })
						P(C.ringStroke, {
							Transparency = 0.25,
							Color = e and l or hg,
						})
						P(C.dot, {
							BackgroundTransparency = 0,
							BackgroundColor3 = e and H or hg,
						})
						P(C.chevron, { TextTransparency = 1 })
						P(C.sheen, {
							BackgroundTransparency = 0,
							BackgroundColor3 = e and X or hg,
						})
					else
						P(C.selBg, { BackgroundTransparency = 1 })
						P(C.glow, { ImageTransparency = 1 })
						P(C.baseStroke, { Transparency = 0.86 })
						P(C.selStroke, { Transparency = 1 })
						P(C.label, { TextColor3 = cg })
						C.label.Font = Enum.Font.GothamMedium
						P(C.ringStroke, { Transparency = 1 })
						P(C.dot, { BackgroundTransparency = 1 })
						P(C.sheen, { BackgroundTransparency = 1 })
					end
				end
				local function w(U)
					local C = E.getCurrent()
					for J, N in pairs(d) do
						local A = (J == C)
						y(N, A, U, A and (E.isPending and E.isPending(J)))
					end
				end
				local Y = {}
				local V = nil
				for C, J in ipairs(F) do
					if J.isHeader then
						local U = Instance.new("Frame")
						U.Size = UDim2.new(1, 0, 0, 22)
						U.BackgroundTransparency = 1
						U.LayoutOrder = C
						U.Parent = W
						local E = Instance.new("Frame")
						E.Size = UDim2.new(0, 3, 0, 11)
						E.Position = UDim2.new(0, 2, 0.5, -5)
						E.BackgroundColor3 = hg
						E.BorderSizePixel = 0
						E.Parent = U;
						(Instance.new("UICorner", E)).CornerRadius = UDim.new(1, 0)
						local N = Instance.new("TextLabel")
						N.Size = UDim2.new(1, -16, 1, 0)
						N.Position = UDim2.new(0, 12, 0, 0)
						N.BackgroundTransparency = 1
						N.Text = J.label
						N.TextColor3 = dg
						N.TextSize = 10
						N.Font = Enum.Font.GothamBold
						N.TextXAlignment = Enum.TextXAlignment.Left
						N.Parent = U
						V = { frame = U, names = {} }
						table.insert(Y, V)
					else
						local o = J.name
						if V then
							table.insert(V.names, o)
						end
						local t = E.displayNames[o] or o
						local L = Instance.new("TextButton")
						L.Name = o
						L.Size = UDim2.new(1, 0, 0, 46)
						L.BackgroundColor3 = Fg
						L.BackgroundTransparency = 0.9
						L.Text = ""
						L.AutoButtonColor = false
						L.ClipsDescendants = false
						L.LayoutOrder = C
						L.Parent = W;
						(Instance.new("UICorner", L)).CornerRadius = UDim.new(0, 13)
						local X = Instance.new("ImageLabel")
						X.BackgroundTransparency = 1
						X.Image = "rbxassetid://6014261993"
						X.ImageColor3 = Color3.fromRGB(0, 0, 255)
						X.ImageTransparency = 1
						X.ScaleType = Enum.ScaleType.Slice
						X.SliceCenter = Rect.new(49, 49, 450, 450)
						X.Size = UDim2.new(1, 26, 1, 26)
						X.Position = UDim2.new(0, -13, 0, -11)
						X.ZIndex = 0
						X.Parent = L
						local l = Instance.new("Frame")
						l.Size = UDim2.new(1, 0, 1, 0)
						l.BackgroundColor3 = Color3.new(1, 1, 1)
						l.BackgroundTransparency = 1
						l.BorderSizePixel = 0
						l.ZIndex = 1
						l.Parent = L;
						(Instance.new("UICorner", l)).CornerRadius = UDim.new(0, 13)
						local H = Instance.new("UIGradient")
						H.Color = ColorSequence.new({
							ColorSequenceKeypoint.new(0, N),
							ColorSequenceKeypoint.new(1, A),
						})
						H.Rotation = 22
						H.Parent = l
						local e = Instance.new("Frame")
						e.Size = UDim2.new(1, 0, 1, 0)
						e.BackgroundColor3 = hg
						e.BackgroundTransparency = 1
						e.BorderSizePixel = 0
						e.ZIndex = 2
						e.Parent = L;
						(Instance.new("UICorner", e)).CornerRadius = UDim.new(0, 13)
						local P = Instance.new("UIGradient")
						P.Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 1),
							NumberSequenceKeypoint.new(0.42, 1),
							NumberSequenceKeypoint.new(0.5, 0.82),
							NumberSequenceKeypoint.new(0.58, 1),
							NumberSequenceKeypoint.new(1, 1),
						})
						P.Parent = e
						local u = Instance.new("UIStroke")
						u.Color = Color3.new(1, 1, 1)
						u.Transparency = 0.86
						u.Thickness = 1
						u.Parent = L
						local D = Instance.new("Frame")
						D.Size = UDim2.new(1, 0, 1, 0)
						D.BackgroundTransparency = 1
						D.ZIndex = 3
						D.Parent = L;
						(Instance.new("UICorner", D)).CornerRadius = UDim.new(0, 13)
						local B = Instance.new("UIStroke")
						B.Color = Color3.new(1, 1, 1)
						B.Transparency = 1
						B.Thickness = 1.4
						B.Parent = D
						local Z = Instance.new("UIGradient")
						Z.Color = ColorSequence.new({
							ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 255)),
							ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 255, 255)),
							ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 0, 255)),
							ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 255, 255)),
							ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 255)),
						})
						Z.Parent = B
						local F = Instance.new("TextLabel")
						F.Size = UDim2.new(1, -76, 1, 0)
						F.Position = UDim2.new(0, 16, 0, 0)
						F.BackgroundTransparency = 1
						F.Text = t
						F.TextColor3 = cg
						F.TextSize = 17
						F.TextScaled = true
						F.TextWrapped = false
						F.Font = Enum.Font.GothamMedium
						F.TextXAlignment = Enum.TextXAlignment.Left
						F.TextTruncate = Enum.TextTruncate.None
						local labelSizeConstraint = Instance.new("UITextSizeConstraint")
						labelSizeConstraint.MinTextSize = 12
						labelSizeConstraint.MaxTextSize = 17
						labelSizeConstraint.Parent = F
						F.ZIndex = 4
						F.Parent = L
						local v = Instance.new("TextLabel")
						v.Size = UDim2.new(0, 18, 1, 0)
						v.Position = UDim2.new(1, -28, 0, 0)
						v.BackgroundTransparency = 1
						v.Text = "\226\128\186"
						v.TextColor3 = fg
						v.TextSize = 18
						v.Font = Enum.Font.GothamBold
						v.TextTransparency = 1
						v.ZIndex = 4
						v.Parent = L
						local q = Instance.new("Frame")
						q.Size = UDim2.new(0, 20, 0, 20)
						q.Position = UDim2.new(1, -32, 0.5, -10)
						q.BackgroundTransparency = 1
						q.ZIndex = 4
						q.Parent = L;
						(Instance.new("UICorner", q)).CornerRadius = UDim.new(1, 0)
						local h = Instance.new("UIStroke", q)
						h.Color = hg
						h.Transparency = 1
						h.Thickness = 1.6
						local c = Instance.new("Frame", q)
						c.Size = UDim2.new(0, 8, 0, 8)
						c.Position = UDim2.new(0.5, -4, 0.5, -4)
						c.BackgroundColor3 = hg
						c.BackgroundTransparency = 1
						c.ZIndex = 4
						(Instance.new("UICorner", c)).CornerRadius = UDim.new(1, 0)
						local f = {
							button = L,
							selBg = l,
							selGrad = H,
							sheen = e,
							sheenGrad = P,
							baseStroke = u,
							selStroke = B,
							selStrokeGrad = Z,
							glow = X,
							label = F,
							ring = q,
							ringStroke = h,
							dot = c,
							chevron = v,
						}
						d[o] = f
						L.MouseEnter:Connect(function()
							if E.getCurrent() == o then
								return
							end
							if E.hoverGate and not E.hoverGate() then
								return
							end
							FlyController.uiTween(
								L,
								{ BackgroundTransparency = 0.78 },
								0.15,
								Enum.EasingStyle.Sine
							)
							FlyController.uiTween(u, { Transparency = 0.6 }, 0.15, Enum.EasingStyle.Sine)
							FlyController.uiTween(v, { TextTransparency = 0.35 }, 0.15, Enum.EasingStyle.Sine)
						end)
						L.MouseLeave:Connect(function()
							FlyController.uiTween(L, { BackgroundTransparency = 0.9 }, 0.2, Enum.EasingStyle.Sine)
							if E.getCurrent() ~= o then
								FlyController.uiTween(u, { Transparency = 0.86 }, 0.2, Enum.EasingStyle.Sine)
							end
							FlyController.uiTween(v, { TextTransparency = 1 }, 0.2, Enum.EasingStyle.Sine)
						end)
						L.MouseButton1Click:Connect(function()
							O(L)
							E.onSelect(o, function()
								w(false)
							end)
						end)
					end
				end
				w(true)
				task.spawn(function()
					local U = os.clock()
					while e.Parent do
						if e.Visible then
							local C = d[E.getCurrent()]
							if C then
								local J = os.clock() - U
								C.sheenGrad.Offset = Vector2.new(math.sin(J * 0.55) * 0.9, 0)
								C.selStrokeGrad.Rotation = (J * 42) % 360
								C.ringStroke.Transparency = 0.2 + 0.25 * (0.5 + 0.5 * math.sin(J * 2.4))
							end
						end
						RunService.Heartbeat:Wait()
					end
				end)
				if h then
					local function U()
						local U = ((h.Text:lower()):gsub("^%s+", "")):gsub("%s+$", "")
						for C, J in ipairs(Y) do
							local N = (U == "")
							for C, J in ipairs(J.names) do
								local A = d[J]
								if A then
									local C = ((E.displayNames[J] or J)):lower()
									local o = U == "" or C:find(U, 1, true) ~= nil
									A.button.Visible = o
									if o then
										N = true
									end
								end
							end
							J.frame.Visible = N
						end
					end
					(h:GetPropertyChangedSignal("Text")):Connect(U)
				end
				return e, w
			end
			local function I(C)
				local J, E = b(C, {
					groups = B,
					searchable = true,
					displayNames = Z,
					headerText = "ESCOLHA SUA POSE",
					getCurrent = function()
						return R
					end,
					isPending = function()
						return flightState.idlePendingRefly
					end,
					onSelect = function(C, J)
						if R == C then
							return
						end
						local E = idleAnimations[C]
						if E then
							FlyController.cacheAnimationId(E.AnimationId)
						end
						R = C
						FlyController.updateGear5Aura()
						FlyController.persistSettings()
						if flightState.flying and runtime.LEGACY_FORMAT_IDLES[C] then
							flightState.idlePendingRefly = true
							J()
							FlyController.notify(
								"Animacao na fila",
								"Esta animacao usa um formato antigo. Pouse e decole novamente, ou alterne o voo, para ela funcionar.",
								wg,
								"info",
								4
							)
							return
						end
						flightState.idlePendingRefly = false
						J()
						if flightState.flying and runtime.SLOW_REPLICATION_IDLES[C] then
							FlyController.notify(
								"Atencao",
								"Esta animacao pode parecer lenta para outros jogadores no inicio, mas funciona normalmente quando terminar de carregar.",
								hg,
								"info",
								4
							)
						end
						if flightState.flying then
							runtime.suppressBlockDefaultAnimsUntil = os.clock() + 0.3
							FlyController.hardResetIdlePlayback()
							FlyController.playCurrentIdle()
						end
					end,
				})
				j = J:FindFirstChild("AnimationScroller")
				rg.refreshIdlesList = E
				return J
			end
			local function x(C)
				local J = Instance.new("Frame")
				J.Size = UDim2.new(1, 0, 1, 0)
				J.BackgroundTransparency = 1
				J.Visible = false
				J.Parent = C
				local E = Instance.new("Frame")
				E.Size = UDim2.new(1, 0, 0, 28)
				E.BackgroundColor3 = Fg
				E.BackgroundTransparency = 0.9
				E.Parent = J;
				(Instance.new("UICorner", E)).CornerRadius = UDim.new(0, 8)
				local N = Instance.new("TextLabel")
				N.Size = UDim2.new(1, -56, 1, 0)
				N.Position = UDim2.new(0, 10, 0, 0)
				N.BackgroundTransparency = 1
				N.Text = "Animação de Decolagem"
				N.TextColor3 = fg
				N.TextSize = 11
				N.Font = Enum.Font.GothamSemibold
				N.TextXAlignment = Enum.TextXAlignment.Left
				N.Parent = E
				local A = Instance.new("Frame")
				A.Size = UDim2.new(0, 36, 0, 18)
				A.Position = UDim2.new(1, -46, 0.5, -9)
				A.BackgroundColor3 = flightState.takeoffsEnabled and hg or Fg
				A.BackgroundTransparency = flightState.takeoffsEnabled and 0.2 or 0.8
				A.Parent = E;
				(Instance.new("UICorner", A)).CornerRadius = UDim.new(1, 0)
				local o = Instance.new("Frame")
				o.Size = UDim2.new(0, 14, 0, 14)
				o.Position = flightState.takeoffsEnabled and UDim2.new(1, -16, 0.5, -7)
					or UDim2.new(0, 2, 0.5, -7)
				o.BackgroundColor3 = Color3.new(1, 1, 1)
				o.Parent = A;
				(Instance.new("UICorner", o)).CornerRadius = UDim.new(1, 0)
				local t = Instance.new("TextButton")
				t.Size = UDim2.new(1, 0, 1, 0)
				t.BackgroundTransparency = 1
				t.Text = ""
				t.Parent = A
				local function L(C)
					FlyController.uiTween(
						A,
						{ BackgroundColor3 = C and hg or Fg, BackgroundTransparency = C and 0.2 or 0.8 },
						0.15,
						Enum.EasingStyle.Sine
					)
					FlyController.uiTween(
						o,
						{ Position = C and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7) },
						0.15,
						Enum.EasingStyle.Sine
					)
				end
				rg.takeoffTabSwitch = L
				t.MouseButton1Click:Connect(function()
					flightState.takeoffsEnabled = not flightState.takeoffsEnabled
					FlyController.persistSettings()
					L(flightState.takeoffsEnabled)
					if rg.takeoffToggleHandle then
						rg.takeoffToggleHandle.set(flightState.takeoffsEnabled)
					end
				end)
				local X = Instance.new("Frame")
				X.Size = UDim2.new(1, 0, 1, -34)
				X.Position = UDim2.new(0, 0, 0, 34)
				X.BackgroundTransparency = 1
				X.Parent = J
				local l = b(X, {
					order = v,
					displayNames = q,
					headerText = "ESCOLHA A DECOLAGEM",
					getCurrent = function()
						return s
					end,
					onSelect = function(C, J)
						if s == C then
							return
						end
						local E = F[C]
						if E then
							FlyController.cacheAnimationId(E.AnimationId)
						end
						s = C
						FlyController.persistSettings()
						J()
						FlyController.notify("Decolagem selecionada", q[C] or C, hg, "success", 1.5)
					end,
				})
				l.Visible = true
				return J
			end
			local function g(C, J)
				local N = Instance.new("Frame")
				N.Size = UDim2.new(1, 0, 1, 0)
				N.BackgroundTransparency = 1
				N.Visible = false
				N.Parent = C
				local A = nil
				local o = nil
				local function t()
					if A then
						local C = A
						A = nil
						o = nil
						C.ClipsDescendants = true
						FlyController.uiTween(
							C,
							{
								Size = C:GetAttribute("InlineDropdown") and UDim2.new(1, 0, 0, 0)
									or UDim2.new(0, C.AbsoluteSize.X, 0, 0),
								BackgroundTransparency = 1,
							},
							0.18,
							Enum.EasingStyle.Quint
						)
						for U, C in ipairs(C:GetDescendants()) do
							if C:IsA("TextLabel") or C:IsA("TextButton") then
								pcall(function()
									C.TextTransparency = 1
								end)
								pcall(function()
									C.BackgroundTransparency = 1
								end)
							end
							if C:IsA("UIStroke") then
								pcall(function()
									C.Transparency = 1
								end)
							end
						end
						task.delay(0.22, function()
							pcall(function()
								C:Destroy()
							end)
						end)
					end
				end
				rg.closeBoostDropdown = t
				UserInputService.InputBegan:Connect(function(U, C)
					if not A then
						return
					end
					if
						U.UserInputType ~= Enum.UserInputType.MouseButton1
						and U.UserInputType ~= Enum.UserInputType.Touch
					then
						return
					end
					local J = U.Position
					local function E(U)
						if not U or not U.Parent then
							return false
						end
						local C, E = pcall(function()
							return U.AbsolutePosition
						end)
						local N, A = pcall(function()
							return U.AbsoluteSize
						end)
						if not C or not N then
							return false
						end
						return J.X >= E.X and (J.X <= E.X + A.X and (J.Y >= E.Y and J.Y <= E.Y + A.Y))
					end
					if E(A) or E(o) then
						return
					end
					t()
				end)
				local function L(C, E, N)
					if A and o == C then
						t()
						return
					end
					t()
					o = C
					local inline = C:GetAttribute("InlineDropdown") == true
					local L = Color3.fromRGB(10, 15, 30)
					local X = Color3.fromRGB(0, 0, 255)
					local l = Color3.fromRGB(255, 255, 255)
					local H = Color3.fromRGB(255, 255, 255)
					local e = Instance.new("Frame")
					e.Name = "BoostDropdown"
					e.BackgroundColor3 = L
					e.BackgroundTransparency = 0.02
					e.BorderSizePixel = 0
					e.Size = inline and UDim2.new(1, 0, 0, 0) or UDim2.new(0, C.AbsoluteSize.X, 0, 0)
					e.ZIndex = 20
					e.ClipsDescendants = true
					e:SetAttribute("InlineDropdown", inline)
					e.LayoutOrder = C.LayoutOrder + 1
					e.Parent = inline and C.Parent or J;
					(Instance.new("UICorner", e)).CornerRadius = UDim.new(0, 13)
					local P = Instance.new("UIStroke")
					P.Color = Color3.new(1, 1, 1)
					P.Transparency = 0.76
					P.Thickness = 1
					P.Parent = e
					local D = Instance.new("Frame")
					D.Size = UDim2.new(1, 0, 1, 0)
					D.BackgroundTransparency = 1
					D.ClipsDescendants = true
					D.ZIndex = 20
					D.Parent = e
					if not inline then
						local B = C.AbsolutePosition
						local Z = J.AbsolutePosition
						local F = B.X - Z.X
						local v = ((B.Y - Z.Y) + C.AbsoluteSize.Y) + 6
						local q = J.AbsoluteSize.X
						if F + C.AbsoluteSize.X > q - 8 then
							F = (q - C.AbsoluteSize.X) - 8
						end
						e.Position = UDim2.new(0, F, 0, v)
					end
					local h = Instance.new("ScrollingFrame")
					h.Size = UDim2.new(1, -8, 1, -8)
					h.Position = UDim2.new(0, 4, 0, 4)
					h.BackgroundTransparency = 1
					h.ScrollBarThickness = 3
					h.ScrollingDirection = Enum.ScrollingDirection.Y
					h.VerticalScrollBarInset = Enum.ScrollBarInset.Always
					h.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 255)
					h.ScrollBarImageTransparency = 0.35
					h.CanvasSize = UDim2.new(0, 0, 0, 0)
					h.AutomaticCanvasSize = Enum.AutomaticSize.Y
					h.ZIndex = 21
					h.Parent = D
					local W = Instance.new("UIListLayout")
					W.Padding = UDim.new(0, 6)
					W.Parent = h
					local c = Instance.new("UIPadding")
					c.PaddingTop = UDim.new(0, 2)
					c.PaddingBottom = UDim.new(0, 2)
					c.PaddingRight = UDim.new(0, 12)
					c.Parent = h
					local f = 42
					for C, J in ipairs(E) do
						local E = J.label == N
						local A = Instance.new("TextButton")
						A.Size = UDim2.new(1, 0, 0, f)
						A.BackgroundColor3 = E and X or Fg
						A.BackgroundTransparency = E and 0.18 or 0.9
						A.Text = ""
						A.AutoButtonColor = false
						A.ZIndex = 21
						A.Parent = h;
						(Instance.new("UICorner", A)).CornerRadius = UDim.new(0, 11)
						local stroke = Instance.new("UIStroke")
						stroke.Color = E and hg or Color3.new(1, 1, 1)
						stroke.Transparency = E and 0.28 or 0.86
						stroke.Thickness = E and 1.2 or 1
						stroke.Parent = A
						if E then
							local U = Instance.new("Frame")
							U.Size = UDim2.new(0, 3, 0.55, 0)
							U.Position = UDim2.new(0, 7, 0.225, 0)
							U.BackgroundColor3 = hg
							U.BorderSizePixel = 0
							U.ZIndex = 22
							U.Parent = A;
							(Instance.new("UICorner", U)).CornerRadius = UDim.new(1, 0)
							local C = Instance.new("UIStroke")
							C.Color = hg
							C.Transparency = 0.5
							C.Thickness = 2
							C.Parent = U
						end
						local o = Instance.new("TextLabel")
						o.Size = UDim2.new(1, -18, 1, 0)
						o.Position = UDim2.new(0, E and 20 or 14, 0, 0)
						o.BackgroundTransparency = 1
						o.Text = J.label
						o.TextColor3 = E and l or H
						o.Font = E and Enum.Font.GothamBold or Enum.Font.Gotham
						o.TextSize = 14
						o.TextScaled = true
						o.TextWrapped = false
						o.TextXAlignment = Enum.TextXAlignment.Left
						o.TextTruncate = Enum.TextTruncate.AtEnd
						local optionSizeConstraint = Instance.new("UITextSizeConstraint")
						optionSizeConstraint.MinTextSize = 11
						optionSizeConstraint.MaxTextSize = 15
						optionSizeConstraint.Parent = o
						o.ZIndex = 22
						o.Parent = A
						A.MouseEnter:Connect(function()
							if not E then
								FlyController.uiTween(
									A,
									{ BackgroundColor3 = X, BackgroundTransparency = 0.55 },
									0.12,
									Enum.EasingStyle.Sine
								)
								FlyController.uiTween(o, { TextColor3 = l }, 0.12, Enum.EasingStyle.Sine)
							end
						end)
						A.MouseLeave:Connect(function()
							if not E then
								FlyController.uiTween(
									A,
									{ BackgroundColor3 = Fg, BackgroundTransparency = 0.9 },
									0.12,
									Enum.EasingStyle.Sine
								)
								FlyController.uiTween(o, { TextColor3 = H }, 0.12, Enum.EasingStyle.Sine)
							end
						end)
						local e = J
						A.MouseButton1Click:Connect(function()
							t()
							e.onSelect()
						end)
					end
					local d = math.min(#E * (f + 6) + 12, 240)
					A = e
					FlyController.uiTween(
						e,
						{ Size = inline and UDim2.new(1, 0, 0, d) or UDim2.new(0, C.AbsoluteSize.X, 0, d) },
						0.22,
						Enum.EasingStyle.Quint
					)
				end
				local X = Instance.new("ScrollingFrame")
				X.Size = UDim2.new(1, 0, 1, 0)
				X.BackgroundTransparency = 1
				X.ScrollBarThickness = 5
				X.ScrollingDirection = Enum.ScrollingDirection.Y
				X.VerticalScrollBarInset = Enum.ScrollBarInset.Always
				X.ScrollBarImageColor3 = hg
				X.ScrollBarImageTransparency = 0.3
				X.CanvasSize = UDim2.new(0, 0, 0, 0)
				X.AutomaticCanvasSize = Enum.AutomaticSize.Y
				X.Parent = N
				local l = Instance.new("UIListLayout")
				l.SortOrder = Enum.SortOrder.LayoutOrder
				l.Padding = UDim.new(0, 10)
				l.Parent = X
				local boostScrollPadding = Instance.new("UIPadding")
				boostScrollPadding.PaddingRight = UDim.new(0, 12)
				boostScrollPadding.Parent = X
				local function H(U, C)
					local J = Instance.new("TextLabel")
					J.Size = UDim2.new(1, 0, 0, 14)
					J.BackgroundTransparency = 1
					J.Text = U
					J.TextColor3 = dg
					J.TextSize = 10
					J.Font = Enum.Font.GothamBold
					J.TextXAlignment = Enum.TextXAlignment.Left
					J.LayoutOrder = C
					J.Parent = X
				end
				H("PREDEFINICAO", 1)
				local e = Instance.new("TextButton")
				e.Size = UDim2.new(1, 0, 0, 46)
				e.BackgroundColor3 = Fg
				e.BackgroundTransparency = 0.9
				e.Text = ""
				e.AutoButtonColor = false
				e.LayoutOrder = 2
				e:SetAttribute("InlineDropdown", true)
				e.Parent = X;
				(Instance.new("UICorner", e)).CornerRadius = UDim.new(0, 13)
				local O = Instance.new("UIStroke")
				O.Color = Color3.new(1, 1, 1)
				O.Transparency = 0.86
				O.Thickness = 1
				O.Parent = e
				local P = Instance.new("TextLabel")
				P.Name = "PresetName"
				P.Size = UDim2.new(1, -44, 1, 0)
				P.Position = UDim2.new(0, 16, 0, 0)
				P.BackgroundTransparency = 1
				P.Text = d == "Custom" and "Personalizado" or d
				P.TextColor3 = cg
				P.Font = Enum.Font.GothamBold
				P.TextSize = 15
				P.TextXAlignment = Enum.TextXAlignment.Left
				P.TextTruncate = Enum.TextTruncate.AtEnd
				P.Parent = e
				local u = Instance.new("TextLabel")
				u.Size = UDim2.new(0, 28, 1, 0)
				u.Position = UDim2.new(1, -32, 0, 0)
				u.BackgroundTransparency = 1
				u.Text = "\226\150\188"
				u.TextColor3 = Color3.fromRGB(255, 255, 255)
				u.Font = Enum.Font.GothamBold
				u.TextSize = 14
				u.Parent = e
				local function D()
					local C = {}
					for J, E in ipairs(f) do
						local N = E
						table.insert(C, {
							label = N,
							onSelect = function()
								local C = c[N]
								if not C then
									return
								end
								d = N
								for J = 1, 4, 1 do
									local selectedId = C[J]
									if selectedId then
										y[J] = selectedId
										local E = W[selectedId]
										if E then
											FlyController.cacheAnimationId(E.animId)
										end
									end
								end
								FlyController.applyBoostAnimSelections()
								FlyController.persistSettings()
								P.Text = N
								for U = 1, 4, 1 do
									local C = X:FindFirstChild("LvlRow" .. U, true)
									if C then
										local J = C:FindFirstChild("CurLabel", true)
										local E = W[y[U]]
										if J then
											J.Text = E and E.name or "?"
										end
									end
								end
								FlyController.notify("Predefinicao de impulso", N, hg, "success", 1.5)
							end,
						})
					end
					if d == "Custom" then
						table.insert(C, 1, { label = "Personalizado (modificado)", onSelect = function() end })
					end
					return C
				end
				e.MouseButton1Click:Connect(function()
					L(e, D(), d == "Custom" and "Personalizado (modificado)" or d)
				end)
				local B = Instance.new("TextButton")
				B.Size = UDim2.new(1, 0, 0, 28)
				B.BackgroundTransparency = 1
				B.Text = ""
				B.AutoButtonColor = false
				B.LayoutOrder = 4
				B.Parent = X
				local Z = Instance.new("Frame")
				Z.AnchorPoint = Vector2.new(0, 0.5)
				Z.Size = UDim2.new(0.18, 0, 0, 1)
				Z.Position = UDim2.new(0, 0, 0.5, 0)
				Z.BackgroundColor3 = dg
				Z.BackgroundTransparency = 0.5
				Z.BorderSizePixel = 0
				Z.Parent = B
				local F = Instance.new("Frame")
				F.AnchorPoint = Vector2.new(1, 0.5)
				F.Size = UDim2.new(0.18, 0, 0, 1)
				F.Position = UDim2.new(1, 0, 0.5, 0)
				F.BackgroundColor3 = dg
				F.BackgroundTransparency = 0.5
				F.BorderSizePixel = 0
				F.Parent = B
				local v = Instance.new("TextLabel")
				v.AnchorPoint = Vector2.new(0.5, 0.5)
				v.Size = UDim2.new(0.64, 0, 1, 0)
				v.Position = UDim2.new(0.5, 0, 0.5, 0)
				v.BackgroundTransparency = 1
				v.Text = "AVANÇADO  \226\150\182"
				v.TextColor3 = dg
				v.Font = Enum.Font.GothamBold
				v.TextSize = 10
				v.Parent = B
				B.MouseEnter:Connect(function()
					FlyController.uiTween(v, { TextColor3 = fg }, 0.15, Enum.EasingStyle.Sine)
				end)
				B.MouseLeave:Connect(function()
					FlyController.uiTween(v, { TextColor3 = dg }, 0.15, Enum.EasingStyle.Sine)
				end)
				local q = Instance.new("Frame")
				q.Name = "AdvancedBody"
				q.Size = UDim2.new(1, 0, 0, 0)
				q.BackgroundTransparency = 1
				q.ClipsDescendants = true
				q.LayoutOrder = 5
				q.Visible = false
				q.Parent = X
				local w = Instance.new("UIListLayout")
				w.SortOrder = Enum.SortOrder.LayoutOrder
				w.Padding = UDim.new(0, 6)
				w.Parent = q
				local Y = { "Impulso 1", "Impulso 2", "Impulso 3", "Impulso 4" }
				local V = 0
				for C = 1, 4, 1 do
					local J = Instance.new("Frame")
					J.Name = "LvlRow" .. C
					J.Size = UDim2.new(1, 0, 0, 44)
					J.BackgroundColor3 = Fg
					J.BackgroundTransparency = 0.9
					J.LayoutOrder = C
					J.Parent = q;
					(Instance.new("UICorner", J)).CornerRadius = UDim.new(0, 10)
					local E = Instance.new("UIStroke")
					E.Color = Color3.new(1, 1, 1)
					E.Transparency = 0.76
					E.Thickness = 1
					E.Parent = J
					local N = Instance.new("TextLabel")
					N.Size = UDim2.new(0.36, 0, 1, 0)
					N.Position = UDim2.new(0, 12, 0, 0)
					N.BackgroundTransparency = 1
					N.Text = Y[C]
					N.TextColor3 = cg
					N.Font = Enum.Font.GothamBold
					N.TextSize = 12
					N.TextXAlignment = Enum.TextXAlignment.Left
					N.Parent = J
					local A = Instance.new("TextButton")
					A.Size = UDim2.new(0.6, -8, 0.6, 0)
					A.Position = UDim2.new(0.38, 0, 0.2, 0)
					A.BackgroundColor3 = Fg
					A.BackgroundTransparency = 0.76
					A.Text = ""
					A.AutoButtonColor = false
					A.Parent = J;
					(Instance.new("UICorner", A)).CornerRadius = UDim.new(0, 8)
					local o = Instance.new("UIStroke")
					o.Color = hg
					o.Transparency = 0.55
					o.Thickness = 1
					o.Parent = A
					local t = W[y[C]]
					local X = Instance.new("TextLabel")
					X.Name = "CurLabel"
					X.Size = UDim2.new(1, -22, 1, 0)
					X.Position = UDim2.new(0, 8, 0, 0)
					X.BackgroundTransparency = 1
					X.Text = t and t.name or "?"
					X.TextColor3 = fg
					X.Font = Enum.Font.Gotham
					X.TextSize = 13
					X.TextScaled = true
					X.TextWrapped = false
					X.TextXAlignment = Enum.TextXAlignment.Left
					X.TextTruncate = Enum.TextTruncate.None
					local currentNameSizeConstraint = Instance.new("UITextSizeConstraint")
					currentNameSizeConstraint.MinTextSize = 9
					currentNameSizeConstraint.MaxTextSize = 13
					currentNameSizeConstraint.Parent = X
					X.Parent = A
					local l = Instance.new("TextLabel")
					l.Size = UDim2.new(0, 16, 1, 0)
					l.Position = UDim2.new(1, -18, 0, 0)
					l.BackgroundTransparency = 1
					l.Text = "\226\150\188"
					l.TextColor3 = Color3.fromRGB(255, 255, 255)
					l.Font = Enum.Font.GothamBold
					l.TextSize = 11
					l.Parent = A
					local H = C
					local e = X
					A.MouseButton1Click:Connect(function()
						local C = {}
						for J, E in ipairs(h) do
							local N = E
							table.insert(C, {
								label = N.name,
								onSelect = function()
									y[H] = N.id
									FlyController.cacheAnimationId(N.animId)
									local C = false
									for U, J in pairs(c) do
										if J then
											local E = true
											for U = 1, 4, 1 do
												if J[U] and y[U] ~= J[U] then
													E = false
													break
												end
											end
											if E then
												C = true
												d = U
												break
											end
										end
									end
									if not C then
										d = "Custom"
									end
									FlyController.applyBoostAnimSelections()
									FlyController.persistSettings()
									local J = W[N.id]
									e.Text = J and J.name or "?"
									P.Text = d == "Custom" and "Personalizado" or d
									FlyController.notify("Impulso " .. H, N.name, hg, "success", 1.5)
								end,
							})
						end
						local J = ((W[y[H]] or {})).name or ""
						L(A, C, J)
					end)
					V = (V + 44) + 6
				end
				X.InputBegan:Connect(function(U)
					if
						U.UserInputType == Enum.UserInputType.MouseButton1
						or U.UserInputType == Enum.UserInputType.Touch
					then
						if A and A.Parent then
							local position = U.Position
							local origin = A.AbsolutePosition
							local size = A.AbsoluteSize
							if
								position.X >= origin.X
								and position.X <= origin.X + size.X
								and position.Y >= origin.Y
								and position.Y <= origin.Y + size.Y
							then
								return
							end
						end
						t()
					end
				end)
				local Q = false
				B.MouseButton1Click:Connect(function()
					t()
					Q = not Q
					v.Text = "AVANÇADO" .. (Q and "  \226\150\188" or "  \226\150\182")
					if Q then
						q.Visible = true
						FlyController.uiTween(
							q,
							{ Size = UDim2.new(1, 0, 0, V + 8) },
							0.3,
							Enum.EasingStyle.Quint
						)
					else
						FlyController.uiTween(q, { Size = UDim2.new(1, 0, 0, 0) }, 0.25, Enum.EasingStyle.Quint)
						task.delay(0.28, function()
							if not Q then
								q.Visible = false
							end
						end)
					end
				end)
				return N
			end
			local function p(C)
				local E = Instance.new("ScrollingFrame")
				E.Size = UDim2.new(1, 0, 1, 0)
				E.BackgroundTransparency = 1
				E.ScrollBarThickness = 3
				E.ScrollingDirection = Enum.ScrollingDirection.Y
				E.VerticalScrollBarInset = Enum.ScrollBarInset.Always
				E.ScrollBarImageColor3 = hg
				E.ScrollBarImageTransparency = 0.5
				E.CanvasSize = UDim2.new(0, 0, 0, 0)
				E.AutomaticCanvasSize = Enum.AutomaticSize.Y
				E.Visible = false
				E.Parent = C
				local N = Instance.new("UIListLayout")
				N.Padding = UDim.new(0, 8)
				N.SortOrder = Enum.SortOrder.LayoutOrder
				N.Parent = E
				local function A(U, C)
					local J = Instance.new("Frame")
					J.Size = UDim2.new(1, 0, 0, 22)
					J.BackgroundTransparency = 1
					J.LayoutOrder = C
					J.Parent = E
					local N = Instance.new("Frame")
					N.Size = UDim2.new(0, 3, 0, 11)
					N.Position = UDim2.new(0, 2, 0.5, -5)
					N.BackgroundColor3 = hg
					N.BorderSizePixel = 0
					N.Parent = J;
					(Instance.new("UICorner", N)).CornerRadius = UDim.new(1, 0)
					local A = Instance.new("UIGradient")
					A.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 255)),
						ColorSequenceKeypoint.new(1, hg),
					})
					A.Rotation = 90
					A.Parent = N
					local o = Instance.new("TextLabel")
					o.Size = UDim2.new(0, 0, 1, 0)
					o.AutomaticSize = Enum.AutomaticSize.X
					o.Position = UDim2.new(0, 12, 0, 0)
					o.BackgroundTransparency = 1
					o.Text = U
					o.TextColor3 = fg
					o.TextSize = 10
					o.Font = Enum.Font.GothamBold
					o.TextXAlignment = Enum.TextXAlignment.Left
					o.Parent = J
					local L = Instance.new("Frame")
					L.AnchorPoint = Vector2.new(1, 0.5)
					L.Position = UDim2.new(1, -8, 0.5, 0)
					L.BackgroundColor3 = Color3.new(1, 1, 1)
					L.BackgroundTransparency = 0.8
					L.BorderSizePixel = 0
					L.Parent = J;
					(Instance.new("UICorner", L)).CornerRadius = UDim.new(1, 0)
					local X = Instance.new("UIGradient")
					X.Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 1),
						NumberSequenceKeypoint.new(1, 0.35),
					})
					X.Parent = L
					local l = (TextService:GetTextSize(U, 10, Enum.Font.GothamBold, Vector2.new(1000, 22))).X
					L.Size = UDim2.new(1, -((12 + l) + 16), 0, 1)
					return J
				end
				local function o(C, J, E, N)
					local A = Instance.new("Frame")
					A.Size = UDim2.new(1, 0, 0, 44)
					A.BackgroundColor3 = Fg
					A.BackgroundTransparency = 0.9
					A.BorderSizePixel = 0
					A.LayoutOrder = C;
					(Instance.new("UICorner", A)).CornerRadius = UDim.new(0, 13)
					local o = Instance.new("UIStroke", A)
					o.Color = Color3.new(1, 1, 1)
					o.Transparency = 0.86
					o.Thickness = 1
					local t = Instance.new("TextLabel", A)
					t.Size = UDim2.new(1, -70, 1, 0)
					t.Position = UDim2.new(0, 16, 0, 0)
					t.BackgroundTransparency = 1
					t.Text = J
					t.TextColor3 = cg
					t.TextSize = 12
					t.Font = Enum.Font.GothamMedium
					t.TextXAlignment = Enum.TextXAlignment.Left
					local L = Instance.new("Frame", A)
					L.Size = UDim2.new(0, 44, 0, 24)
					L.Position = UDim2.new(1, -58, 0.5, -12)
					L.BackgroundTransparency = 1
					local X = w(L, E, N)
					A.MouseEnter:Connect(function()
						FlyController.uiTween(A, { BackgroundTransparency = 0.8 }, 0.15, Enum.EasingStyle.Sine)
						FlyController.uiTween(o, { Transparency = 0.62 }, 0.15, Enum.EasingStyle.Sine)
					end)
					A.MouseLeave:Connect(function()
						FlyController.uiTween(A, { BackgroundTransparency = 0.9 }, 0.2, Enum.EasingStyle.Sine)
						FlyController.uiTween(o, { Transparency = 0.86 }, 0.2, Enum.EasingStyle.Sine)
					end)
					return { frame = A, toggle = X }
				end
				local function L(C, J, E, N, A, o)
					A = A or 0
					o = o or 1
					local t = Instance.new("Frame")
					t.Size = UDim2.new(1, 0, 0, 58)
					t.BackgroundColor3 = Fg
					t.BackgroundTransparency = 0.9
					t.BorderSizePixel = 0
					t.LayoutOrder = C;
					(Instance.new("UICorner", t)).CornerRadius = UDim.new(0, 13)
					local L = Instance.new("UIStroke", t)
					L.Color = Color3.new(1, 1, 1)
					L.Transparency = 0.86
					L.Thickness = 1
					t.MouseEnter:Connect(function()
						FlyController.uiTween(t, { BackgroundTransparency = 0.8 }, 0.15, Enum.EasingStyle.Sine)
						FlyController.uiTween(L, { Transparency = 0.62 }, 0.15, Enum.EasingStyle.Sine)
					end)
					t.MouseLeave:Connect(function()
						FlyController.uiTween(t, { BackgroundTransparency = 0.9 }, 0.2, Enum.EasingStyle.Sine)
						FlyController.uiTween(L, { Transparency = 0.86 }, 0.2, Enum.EasingStyle.Sine)
					end)
					local X = Instance.new("TextLabel", t)
					X.Size = UDim2.new(0.6, 0, 0, 20)
					X.Position = UDim2.new(0, 14, 0, 6)
					X.BackgroundTransparency = 1
					X.Text = J
					X.TextColor3 = cg
					X.TextSize = 12
					X.Font = Enum.Font.GothamMedium
					X.TextXAlignment = Enum.TextXAlignment.Left
					local H = Instance.new("TextLabel", t)
					H.Size = UDim2.new(0.38, -14, 0, 20)
					H.Position = UDim2.new(0.62, 0, 0, 6)
					H.BackgroundTransparency = 1
					H.TextColor3 = Color3.fromRGB(255, 255, 255)
					H.TextSize = 12
					H.Font = Enum.Font.GothamBold
					H.TextXAlignment = Enum.TextXAlignment.Right
					local function e(U)
						return math.floor(U * 100 + 0.5) .. "%"
					end
					H.Text = e(E())
					local O = Instance.new("Frame", t)
					O.Size = UDim2.new(1, -28, 0, 6)
					O.Position = UDim2.new(0, 14, 0, 38)
					O.BackgroundColor3 = Color3.new(1, 1, 1)
					O.BackgroundTransparency = 0.88
					O.BorderSizePixel = 0
					(Instance.new("UICorner", O)).CornerRadius = UDim.new(1, 0)
					local P = Instance.new("Frame", O)
					P.BackgroundColor3 = hg
					P.BorderSizePixel = 0
					(Instance.new("UICorner", P)).CornerRadius = UDim.new(1, 0)
					local u = Instance.new("Frame", O)
					u.Size = UDim2.new(0, 14, 0, 14)
					u.AnchorPoint = Vector2.new(0.5, 0.5)
					u.BackgroundColor3 = Color3.new(1, 1, 1)
					u.BorderSizePixel = 0
					u.ZIndex = 2
					(Instance.new("UICorner", u)).CornerRadius = UDim.new(1, 0)
					local D = Instance.new("UIStroke", u)
					D.Color = hg
					D.Thickness = 1.5
					local function B(U)
						U = math.clamp(U, 0, 1)
						P.Size = UDim2.new(U, 0, 1, 0)
						u.Position = UDim2.new(U, 0, 0.5, 0)
						local C = A + (o - A) * U
						H.Text = e(C)
						N(C)
					end
					B((E() - A) / (o - A))
					local Z = false
					local function F(U)
						local C = (U - O.AbsolutePosition.X) / math.max(O.AbsoluteSize.X, 1)
						B(C)
					end
					runtime.wireSlider(O, F, FlyController.persistSettings)
					local v = {
						setVal = function(U)
							B((U - A) / (o - A))
						end,
					}
					return { frame = t, slider = v }
				end
				local function X(C, J, N)
					local A = Instance.new("TextButton")
					A.Size = UDim2.new(1, 0, 0, 26)
					A.BackgroundColor3 = yg
					A.BackgroundTransparency = 0.94
					A.Text = J
					A.TextColor3 = fg
					A.TextSize = 10
					A.Font = Enum.Font.GothamBold
					A.AutoButtonColor = false
					A.LayoutOrder = C
					A.Parent = E;
					(Instance.new("UICorner", A)).CornerRadius = UDim.new(0, 10)
					local o = Instance.new("UIStroke", A)
					o.Color = yg
					o.Transparency = 0.78
					o.Thickness = 1
					A.MouseEnter:Connect(function()
						FlyController.uiTween(A, { BackgroundTransparency = 0.78 }, 0.15, Enum.EasingStyle.Sine)
						FlyController.uiTween(o, { Transparency = 0.4 }, 0.15, Enum.EasingStyle.Sine)
					end)
					A.MouseLeave:Connect(function()
						FlyController.uiTween(A, { BackgroundTransparency = 0.94 }, 0.2, Enum.EasingStyle.Sine)
						FlyController.uiTween(o, { Transparency = 0.78 }, 0.2, Enum.EasingStyle.Sine)
					end)
					A.MouseButton1Click:Connect(function()
						if rg.capturing then
							return
						end
						O(A)
						N()
					end)
					return A
				end
				local function H(C, J, E)
					local N = Instance.new("Frame")
					N.Size = UDim2.new(1, 0, 0, 42)
					N.BackgroundColor3 = Fg
					N.BackgroundTransparency = 0.9
					N.BorderSizePixel = 0
					N.LayoutOrder = J
					N.Parent = C;
					(Instance.new("UICorner", N)).CornerRadius = UDim.new(0, 13)
					local A = Instance.new("UIStroke", N)
					A.Color = Color3.new(1, 1, 1)
					A.Transparency = 0.86
					A.Thickness = 1
					N.MouseEnter:Connect(function()
						FlyController.uiTween(N, { BackgroundTransparency = 0.8 }, 0.15, Enum.EasingStyle.Sine)
						FlyController.uiTween(A, { Transparency = 0.62 }, 0.15, Enum.EasingStyle.Sine)
					end)
					N.MouseLeave:Connect(function()
						FlyController.uiTween(N, { BackgroundTransparency = 0.9 }, 0.2, Enum.EasingStyle.Sine)
						FlyController.uiTween(A, { Transparency = 0.86 }, 0.2, Enum.EasingStyle.Sine)
					end)
					local o = Instance.new("TextLabel", N)
					o.Size = UDim2.new(1, -150, 1, 0)
					o.Position = UDim2.new(0, 16, 0, 0)
					o.BackgroundTransparency = 1
					o.Text = E.label
					o.TextColor3 = cg
					o.TextSize = 12
					o.Font = Enum.Font.GothamMedium
					o.TextXAlignment = Enum.TextXAlignment.Left
					local t = Instance.new("TextButton", N)
					t.Size = UDim2.new(0, 78, 0, 26)
					t.Position = UDim2.new(1, -116, 0.5, -13)
					t.BackgroundColor3 = Color3.fromRGB(10, 15, 30)
					t.BackgroundTransparency = 0.12
					t.Text = FlyController.prettyKeyName(flightConfig[E.cfg])
					t.TextColor3 = Color3.fromRGB(255, 255, 255)
					t.TextSize = 11
					t.Font = Enum.Font.GothamBold
					t.AutoButtonColor = false
					(Instance.new("UICorner", t)).CornerRadius = UDim.new(0, 8)
					local L = Instance.new("UIStroke", t)
					L.Color = Color3.fromRGB(0, 0, 255)
					L.Transparency = 0.5
					L.Thickness = 1
					t.MouseEnter:Connect(function()
						FlyController.uiTween(L, { Transparency = 0.15 }, 0.15, Enum.EasingStyle.Sine)
					end)
					t.MouseLeave:Connect(function()
						if rg.capturing ~= E then
							FlyController.uiTween(L, { Transparency = 0.5 }, 0.2, Enum.EasingStyle.Sine)
						end
					end)
					t.MouseButton1Click:Connect(function()
						O(t)
						D(E, t, L)
					end)
					local X = Instance.new("TextButton", N)
					X.Size = UDim2.new(0, 26, 0, 26)
					X.Position = UDim2.new(1, -34, 0.5, -13)
					X.BackgroundColor3 = Fg
					X.BackgroundTransparency = 0.88
					X.Text = "\195\151"
					X.TextColor3 = Color3.fromRGB(255, 255, 255)
					X.TextSize = 14
					X.Font = Enum.Font.GothamBold
					X.AutoButtonColor = false
					(Instance.new("UICorner", X)).CornerRadius = UDim.new(0, 8)
					local l = Instance.new("UIStroke", X)
					l.Color = yg
					l.Transparency = 0.7
					l.Thickness = 1
					X.MouseEnter:Connect(function()
						FlyController.uiTween(l, { Transparency = 0.3 }, 0.15, Enum.EasingStyle.Sine)
					end)
					X.MouseLeave:Connect(function()
						FlyController.uiTween(l, { Transparency = 0.7 }, 0.2, Enum.EasingStyle.Sine)
					end)
					X.MouseButton1Click:Connect(function()
						if rg.capturing then
							return
						end
						O(X)
						flightConfig[E.cfg] = nil
						savedSettings.binds[E.id] = "Unbound"
						if E.id == "fly" and runtime.syncPanelFlyKey then
							runtime.syncPanelFlyKey()
						end
						FlyController.persistSettings()
						t.Text = "Sem tecla"
						e()
					end)
					rg.buttons[E.id] = t
					return N
				end
				A("TECLAS", 0)
				for U, C in ipairs(n) do
					if not C.quickToggle then
						H(E, U, C)
					end
				end
				local P = X(#n + 0, "Restaurar teclas padrão", function()
					for C, J in ipairs(n) do
						local E, N = pcall(function()
							return Enum.KeyCode[J.default]
						end)
						if E and N then
							flightConfig[J.cfg] = N
							savedSettings.binds[J.id] = J.default
						end
						local A = rg.buttons[J.id]
						if A then
							A.Text = FlyController.prettyKeyName(flightConfig[J.cfg])
						end
					end
					if runtime.syncPanelFlyKey then
						runtime.syncPanelFlyKey()
					end
					FlyController.persistSettings()
					e()
					FlyController.notify("Teclas restauradas", "Todas as teclas voltaram ao padrao", hg, "success", 2)
				end)
				local u = #n + 1
				A("ALTERNÂNCIAS RÁPIDAS", u)
				u = u + 1
				local B = u
				u = u + 1
				local Z = u
				u = u + 1
				local F = 42
				local v = 6
				local q = {}
				for U, C in ipairs(n) do
					if C.quickToggle then
						table.insert(q, C)
					end
				end
				local h = (F * #q) + (v * math.max(#q - 1, 0))
				local W = Instance.new("Frame")
				W.BackgroundTransparency = 1
				W.ClipsDescendants = true
				W.LayoutOrder = Z
				W.Size = UDim2.new(1, 0, 0, flightState.quickTogglesEnabled and h or 0)
				W.Visible = flightState.quickTogglesEnabled
				W.Parent = E
				local c = Instance.new("UIListLayout")
				c.SortOrder = Enum.SortOrder.LayoutOrder
				c.Padding = UDim.new(0, v)
				c.Parent = W
				for U, C in ipairs(q) do
					H(W, U, C)
				end
				local f = o(B, "Ativar alternâncias rápidas", flightState.quickTogglesEnabled, function(C)
					flightState.quickTogglesEnabled = C
					FlyController.persistSettings()
					if C then
						W.Visible = true
						FlyController.uiTween(W, { Size = UDim2.new(1, 0, 0, h) }, 0.3, Enum.EasingStyle.Quint)
					else
						FlyController.uiTween(W, { Size = UDim2.new(1, 0, 0, 0) }, 0.25, Enum.EasingStyle.Quint)
						task.delay(0.28, function()
							if not flightState.quickTogglesEnabled then
								W.Visible = false
							end
						end)
					end
				end)
				f.frame.Parent = E
				local d = X(u, "Restaurar alternâncias rápidas", function()
					for C, J in ipairs(q) do
						local E, N = pcall(function()
							return Enum.KeyCode[J.default]
						end)
						if E and N then
							flightConfig[J.cfg] = N
							savedSettings.binds[J.id] = J.default
						end
						local A = rg.buttons[J.id]
						if A then
							A.Text = FlyController.prettyKeyName(flightConfig[J.cfg])
						end
					end
					FlyController.persistSettings()
					e()
					FlyController.notify(
						"Atalhos rapidos restaurados",
						"Os atalhos rapidos voltaram ao padrao",
						hg,
						"success",
						2
					)
				end)
				u = u + 1
				A("ÁUDIO", u)
				u = u + 1
				local y = o(u, "Efeitos sonoros", flightState.sfxEnabled, function(C)
					flightState.sfxEnabled = C
					FlyController.persistSettings()
				end)
				y.frame.Parent = E
				local b = y.toggle
				u = u + 1
				local I = L(u, "Volume dos efeitos", function()
					return flightState.sfxVolume
				end, function(C)
					flightState.sfxVolume = math.clamp(C, 0, 1)
					FlyController.persistSettings()
				end, 0, 1)
				I.frame.Parent = E
				local x = I.slider
				u = u + 1
				local g = X(u, "Restaurar áudio padrão", function()
					flightState.sfxEnabled = true
					flightState.sfxVolume = 1
					b.set(true)
					x.setVal(1)
					FlyController.persistSettings()
				end)
				u = u + 1
				A("VISUAIS", u)
				u = u + 1
				local R = o(u, "Efeitos visuais", flightState.vfxEnabled, function(C)
					flightState.vfxEnabled = C
					FlyController.updateGear5Aura()
					FlyController.persistSettings()
				end)
				R.frame.Parent = E
				local s = R.toggle
				u = u + 1
				local j = Q(E, u, "Tremor do corpo", function()
					return flightState.bodyShake
				end, function(U)
					flightState.bodyShake = math.clamp(U, 0, 2)
				end, false, 0, 2)
				u = u + 1
				A("VOO", u)
				u = u + 1
				local p = o(u, "Aterrissagens de impacto", flightState.crashEnabled, function(C)
					flightState.crashEnabled = C
					FlyController.persistSettings()
				end)
				p.frame.Parent = E
				local G = p.toggle
				rg.crashToggleHandle = G
				u = u + 1
				local i = o(u, "Impactos na parede", flightState.wallImpactEnabled, function(C)
					flightState.wallImpactEnabled = C
					FlyController.persistSettings()
				end)
				i.frame.Parent = E
				local Cg = i.toggle
				rg.wallToggleHandle = Cg
				u = u + 1
				rg.scrollToCrashSettings = function()
					local C = p.frame
					local J = i.frame
					local N = (C.AbsolutePosition.Y - E.AbsolutePosition.Y) + E.CanvasPosition.Y
					local A = ((J.AbsolutePosition.Y - E.AbsolutePosition.Y) + E.CanvasPosition.Y)
						+ J.AbsoluteSize.Y
					local o = (N + A) / 2
					local t = o - E.AbsoluteSize.Y / 2
					local L = math.max(0, E.AbsoluteCanvasSize.Y - E.AbsoluteSize.Y)
					t = math.clamp(t, 0, L)
					FlyController.uiTween(E, { CanvasPosition = Vector2.new(0, t) }, 0.4, Enum.EasingStyle.Quint)
				end
				local Jg = o(u, "Animacao de decolagem", flightState.takeoffsEnabled, function(C)
					flightState.takeoffsEnabled = C
					FlyController.persistSettings()
					if rg.takeoffTabSwitch then
						rg.takeoffTabSwitch(C)
					end
				end)
				Jg.frame.Parent = E
				local Eg = Jg.toggle
				rg.takeoffToggleHandle = Eg
				u = u + 1
				local Ng = o(u, "Pousos suaves", flightState.smoothLandingsEnabled, function(C)
					flightState.smoothLandingsEnabled = C
					FlyController.persistSettings()
				end)
				Ng.frame.Parent = E
				local Ag = Ng.toggle
				u = u + 1
				local og = Q(E, u, "Tremor da tela no impulso", function()
					return flightState.boostShakeIntensity
				end, function(C)
					flightState.boostShakeIntensity = C
					FlyController.persistSettings()
				end, false, 0, 3)
				u = u + 1
				local tg = X(u, "Restaurar tremor da tela", function()
					flightState.boostShakeIntensity = 1
					og.apply(1)
					FlyController.persistSettings()
				end)
				u = u + 1
				local Lg = o(u, "Primeira pessoa", flightState.fpWanted, function(C)
					flightState.fpWanted = C
					if C then
						if flightState.flying then
							FlyController.enterFirstPerson()
						else
							FlyController.notify(
								"Primeira pessoa",
								"Funciona apenas durante o voo e sera ativada assim que voce decolar.",
								Yg,
								"info",
								3
							)
						end
					else
						FlyController.exitFirstPerson()
					end
				end)
				Lg.frame.Parent = E
				local Xg = Lg.toggle
				local lg
				lg = RunService.Heartbeat:Connect(function()
					if runtime.killed or not E.Parent then
						lg:Disconnect()
						return
					end
					if Xg then
						Xg.set(flightState.fpWanted)
					end
				end)
				u = u + 1
				local Hg = L(u, "Deslizamento", function()
					return flightState.driftAmount
				end, function(C)
					flightState.driftAmount = math.clamp(C, 0, 1)
					FlyController.persistSettings()
				end, 0, 1)
				Hg.frame.Parent = E
				local eg = Hg.slider
				u = u + 1
				local Og = X(u, "Restaurar deslizamento", function()
					flightState.driftAmount = 0
					eg.setVal(0)
					FlyController.persistSettings()
				end)
				u = u + 1
				do
					local C = Instance.new("TextButton")
					C.Size = UDim2.new(1, 0, 0, 34)
					C.BackgroundColor3 = Fg
					C.BackgroundTransparency = 0.88
					C.AutoButtonColor = false
					C.Text = ""
					C.LayoutOrder = u
					u = u + 1
					C.Parent = E;
					(Instance.new("UICorner", C)).CornerRadius = UDim.new(0, 12)
					local J = Instance.new("UIStroke", C)
					J.Color = hg
					J.Transparency = 0.7
					J.Thickness = 1
					local N = Instance.new("TextLabel", C)
					N.Size = UDim2.new(1, -28, 1, 0)
					N.Position = UDim2.new(0, 14, 0, 0)
					N.BackgroundTransparency = 1
					N.TextColor3 = Color3.fromRGB(255, 255, 255)
					N.TextSize = 11
					N.Font = Enum.Font.GothamBold
					N.TextXAlignment = Enum.TextXAlignment.Left
					N.Text = "AVANÇADO  \226\150\182"
					local t = Instance.new("Frame")
					t.Size = UDim2.new(1, 0, 0, 0)
					t.AutomaticSize = Enum.AutomaticSize.Y
					t.BackgroundTransparency = 1
					t.Visible = false
					t.LayoutOrder = u
					u = u + 1
					t.Parent = E
					local L = Instance.new("UIListLayout")
					L.Padding = UDim.new(0, 8)
					L.SortOrder = Enum.SortOrder.LayoutOrder
					L.Parent = t
					C.MouseButton1Click:Connect(function()
						t.Visible = not t.Visible
						N.Text = "AVANÇADO  " .. (t.Visible and "\226\150\188" or "\226\150\182")
					end)
					local l = 0
					local function H(U)
						l = l + 1
						U.LayoutOrder = l
						U.Parent = t
						return U
					end
					local function e(C, J, E)
						local N = o(0, C, flightState[J], function(C)
							flightState[J] = C
							FlyController.persistSettings()
							if E then
								E(C)
							end
						end)
						H(N.frame)
						return N.toggle
					end
					H(A("ATERRISSAGENS DE IMPACTO", 0))
					local O = Q(t, 0, "Angulo maximo de mergulho (graus)", function()
						return flightState.crashDiveAngle
					end, function(U)
						flightState.crashDiveAngle = math.floor(math.clamp(U, 10, 80) + 0.5)
					end, true, 10, 80)
					H(O.container)
					local P = Instance.new("TextLabel")
					P.Size = UDim2.new(1, 0, 0, 0)
					P.AutomaticSize = Enum.AutomaticSize.Y
					P.BackgroundTransparency = 1
					P.Text =
						"Define o quanto voce pode se afastar da queda vertical e ainda causar uma aterrissagem de impacto. Em angulos menores, voce desliza pelo chao."
					P.TextColor3 = dg
					P.TextSize = 10
					P.Font = Enum.Font.Gotham
					P.TextWrapped = true
					P.TextXAlignment = Enum.TextXAlignment.Left
					H(P)
					H(X(0, "Restaurar angulo de impacto", function()
						flightState.crashDiveAngle = flightConfig.CRASH_DIVE_ANGLE_DEFAULT
						O.apply(flightConfig.CRASH_DIVE_ANGLE_DEFAULT)
					end))
					H(A("SENSACAO DE VOO", 0))
					local D = e("Variacao de velocidade", "speedFluctuation")
					local B = e("Atraso para carregar impulso", "boostChargeDelayEnabled")
					local Z = e("Inclinar a camera nas curvas", "camBankEnabled")
					H(A("GIROS", 0))
					local F = e("Girar em inclinacoes fortes", "leanRollsEnabled")
					local v = e("Espirais aleatorias no impulso", "spiralsEnabled")
					H(X(0, "Restaurar ajustes avancados", function()
						flightState.crashDiveAngle = flightConfig.CRASH_DIVE_ANGLE_DEFAULT
						O.apply(flightConfig.CRASH_DIVE_ANGLE_DEFAULT)
						flightState.speedFluctuation = true
						D.set(true)
						flightState.boostChargeDelayEnabled = true
						B.set(true)
						flightState.camBankEnabled = true
						Z.set(true)
						flightState.leanRollsEnabled = false
						F.set(false)
						flightState.spiralsEnabled = false
						v.set(false)
						FlyController.persistSettings()
					end))
				end
				A("MULTIPLICADORES DE VELOCIDADE", u)
				u = u + 1
				local Pg = Q(E, u, "Velocidade base", function()
					return r
				end, function(U)
					r = U
				end, false, 0.1, 10)
				u = u + 1
				local ug = Q(E, u, "Boost 1", function()
					return k
				end, function(U)
					k = U
				end, false, 0.1, 10)
				u = u + 1
				local Dg = Q(E, u, "Boost 2", function()
					return m
				end, function(U)
					m = U
				end, false, 0.1, 10)
				u = u + 1
				local Bg = Q(E, u, "Boost 3", function()
					return M
				end, function(U)
					M = U
				end, false, 0.1, 10)
				u = u + 1
				local Zg = Q(E, u, "Boost 4", function()
					return T
				end, function(U)
					T = U
				end, false, 0.1, 10)
				u = u + 1
				local vg = X(u, "Restaurar velocidades", function()
					r, k, m = 1, 1, 1
					M, T = 1, 1
					Pg.apply(1)
					ug.apply(1)
					Dg.apply(1)
					Bg.apply(1)
					Zg.apply(1)
					FlyController.persistSettings()
				end)
				u = u + 1
				A("FLUTUACAO", u)
				u = u + 1
				local qg = o(u, "Flutuar", flightState.hoverEnabled, function(C)
					flightState.hoverEnabled = C
					FlyController.persistSettings()
				end)
				qg.frame.Parent = E
				local Wg = qg.toggle
				u = u + 1
				local wg = Q(E, u, "Altura da flutuacao", function()
					return S
				end, function(U)
					S = U
				end, true, 0.5, 2)
				u = u + 1
				local Vg = Q(E, u, "Velocidade da flutuacao", function()
					return K
				end, function(U)
					K = U
				end, true, 1, 5)
				u = u + 1
				local Qg = X(u, "Restaurar flutuacao", function()
					flightState.hoverEnabled = true
					Wg.set(true)
					S = a
					K = z
					wg.apply(a)
					Vg.apply(z)
					FlyController.persistSettings()
				end)
				u = u + 1
				A("CREDITOS", u)
				u = u + 1
				local mg = Instance.new("Frame")
				mg.Size = UDim2.new(1, 0, 0, 52)
				mg.BackgroundColor3 = Color3.fromRGB(10, 15, 30)
				mg.BackgroundTransparency = 0.04
				mg.LayoutOrder = u
				mg.Parent = E;
				(Instance.new("UICorner", mg)).CornerRadius = UDim.new(0, 13)
				local Mg = Instance.new("UIStroke", mg)
				Mg.Color = hg
				Mg.Transparency = 0.5
				Mg.Thickness = 1
				local Tg = Instance.new("TextLabel", mg)
				Tg.Size = UDim2.new(1, -28, 1, -12)
				Tg.Position = UDim2.new(0, 14, 0, 6)
				Tg.BackgroundTransparency = 1
				Tg.Text = "Criado Druts.dev"
				Tg.TextColor3 = fg
				Tg.TextSize = 14
				Tg.Font = Enum.Font.GothamBold
				Tg.TextWrapped = false
				Tg.TextXAlignment = Enum.TextXAlignment.Left
				Tg.TextYAlignment = Enum.TextYAlignment.Center
				return E
			end
			local function G()
				if rg.container and rg.container.Parent then
					return
				end
				local o = H()
				local t = Instance.new("CanvasGroup")
				t.Name = "Panel"
				t.AnchorPoint = Vector2.new(0.5, 0.5)
				t.Size = UDim2.fromScale(widthScale, heightScale)
				t.Position = UDim2.fromScale(0.5, 0.5)
				t.BackgroundTransparency = 1
				t.GroupTransparency = 1
				t.Visible = false
				t.Parent = o
				rg.container = t
				local X = Instance.new("Frame")
				X.Size = UDim2.new(1, 0, 1, 0)
				X.BackgroundColor3 = vg
				X.BackgroundTransparency = 0
				X.BorderSizePixel = 0
				X.ClipsDescendants = true
				X.Parent = t
				rg.card = X;
				(Instance.new("UICorner", X)).CornerRadius = UDim.new(0, 22)
				local Jd=false
				local Ed=nil
				local Nd=nil
				X.InputBegan:Connect(function(U)
					if U.UserInputType==Enum.UserInputType.MouseButton1 or U.UserInputType==Enum.UserInputType.Touch then
						Jd=true
						Ed=U.Position
						Nd=t.Position
					end
				end)
				X.InputEnded:Connect(function(U)
					if U.UserInputType==Enum.UserInputType.MouseButton1 or U.UserInputType==Enum.UserInputType.Touch then
						Jd=false
					end
				end)
				UserInputService.InputChanged:Connect(function(U)
					if not Jd then return end
					if U.UserInputType~=Enum.UserInputType.MouseMovement and U.UserInputType~=Enum.UserInputType.Touch then return end
					local C=U.Position-Ed
					if C.Magnitude>10 then
						t.Position=UDim2.new(Nd.X.Scale,Nd.X.Offset+C.X,Nd.Y.Scale,Nd.Y.Offset+C.Y)
					end
				end)
				local pg = Instance.new("Frame")
				pg.Name = "PanelBorder"
				pg.Size = UDim2.new(1, 0, 1, 0)
				pg.BackgroundTransparency = 1
				pg.BorderSizePixel = 0
				pg.ZIndex = 10
				pg.Parent = t;
				(Instance.new("UICorner", pg)).CornerRadius = UDim.new(0, 22)
				local l = Instance.new("UIStroke")
				l.Thickness = 2
				l.Transparency = 0.34
				l.Color = Color3.fromRGB(0, 0, 255)
				l.Parent = pg
				local V = Instance.new("Frame")
				V.Size = UDim2.new(1, -28, 0, 38)
				V.Position = UDim2.new(0, 14, 0, 6)
				V.BackgroundColor3 = vg
				V.BackgroundTransparency = 0.08
				V.Parent = X;
				(Instance.new("UICorner", V)).CornerRadius = UDim.new(0, 12)
				local Q = Instance.new("UIStroke")
				Q.Color = hg
				Q.Transparency = 0.55
				Q.Thickness = 1
				Q.Parent = V
				local r = Instance.new("Frame")
				r.Size = UDim2.new(0.25, -4, 1, -4)
				r.Position = UDim2.new(0, 2, 0, 2)
				r.BackgroundColor3 = hg
				r.BackgroundTransparency = 0.02
				r.BorderSizePixel = 0
				r.Parent = V;
				(Instance.new("UICorner", r)).CornerRadius = UDim.new(0, 10)
				local k = Instance.new("UIStroke")
				k.Color = hg
				k.Transparency = 0.7
				k.Thickness = 1
				k.Parent = r
				local function m(U, C, J)
					local E = Instance.new("TextButton")
					E.Size = UDim2.new(0.25, -4, 1, 0)
					E.Position = C
					E.BackgroundTransparency = 1
					E.Text = U
					E.Font = Enum.Font.GothamBold
					E.TextSize = 14
					E.TextScaled = true
					E.TextWrapped = false
					E.TextTruncate = Enum.TextTruncate.AtEnd
					E.TextColor3 = J and cg or fg
					E.AutoButtonColor = false
					E.Parent = V
					local sizeConstraint = Instance.new("UITextSizeConstraint")
					sizeConstraint.MinTextSize = 12
					sizeConstraint.MaxTextSize = 14
					sizeConstraint.Parent = E
					return E
				end
				local M = m("POSES", UDim2.new(0, 2, 0, 0), true)
				local T = m("DECOLAR", UDim2.new(0.25, 2, 0, 0), false)
				local a = m("IMPULSOS", UDim2.new(0.5, 2, 0, 0), false)
				local z = m("AJUSTES", UDim2.new(0.75, 2, 0, 0), false)
				local K = Instance.new("Frame")
				K.Size = UDim2.new(1, -28, 1, -60)
				K.Position = UDim2.new(0, 14, 0, 56)
				K.BackgroundTransparency = 1
				K.Parent = X
				local b = I(K)
				local R = x(K)
				local s = g(K, X)
				local j = p(K)
				local G = {
					idles = UDim2.new(0, 2, 0, 2),
					takeoffs = UDim2.new(0.25, 2, 0, 2),
					boosts = UDim2.new(0.5, 2, 0, 2),
					settings = UDim2.new(0.75, 2, 0, 2),
				}
				local n = { idles = M, takeoffs = T, boosts = a, settings = z }
				local i = { idles = b, takeoffs = R, boosts = s, settings = j }
				local Ug = "idles"
				local function Cg(C)
					if Ug == C then
						return
					end
					if rg.closeBoostDropdown then
						pcall(rg.closeBoostDropdown)
					end
					Ug = C
					FlyController.uiTween(r, { Position = G[C] }, 0.3, Enum.EasingStyle.Quint)
					for J, E in pairs(n) do
						FlyController.uiTween(
							E,
							{ TextColor3 = (J == C) and cg or fg },
							0.2,
							Enum.EasingStyle.Sine
						)
					end
					for U, J in pairs(i) do
						J.Visible = (U == C)
					end
				end
				rg.switchTab = Cg
				M.MouseButton1Click:Connect(function()
					Cg("idles")
				end)
				T.MouseButton1Click:Connect(function()
					Cg("takeoffs")
				end)
				a.MouseButton1Click:Connect(function()
					Cg("boosts")
				end)
				z.MouseButton1Click:Connect(function()
					Cg("settings")
				end)
				b.Visible = true
			end
			Qg = function()
				G()
				local C = rg.container
				local N = rg.slidePosition or C.Position
				rg.slidePosition = N
				rg.slideTween = nil
				rg.open = true
				runtime.guiOpen = true
				runtime.guiOpenedOnce = true
				C.Visible = true
				C.Position = N + UDim2.new(0, 0, 0, 26)
				C.GroupTransparency = 1
				local openTween = FlyController.uiTween(C, { Position = N }, 0.45, Enum.EasingStyle.Back)
				rg.slideTween = openTween
				openTween.Completed:Once(function()
					if rg.slideTween == openTween then
						rg.slidePosition = nil
						rg.slideTween = nil
					end
				end)
				FlyController.uiTween(C, { GroupTransparency = 0 }, 0.3, Enum.EasingStyle.Sine)
			end
			local function Jg()
				local C = rg.container
				if not C then
					return
				end
				rg.open = false
				runtime.guiOpen = false
				local J = rg.slidePosition or C.Position
				rg.slidePosition = J
				rg.slideTween = nil
				local closeTween = FlyController.uiTween(
					C,
					{ Position = J + UDim2.new(0, 0, 0, 26) },
					0.3,
					Enum.EasingStyle.Quint,
					Enum.EasingDirection.In
				)
				rg.slideTween = closeTween
				FlyController.uiTween(C, { GroupTransparency = 1 }, 0.25, Enum.EasingStyle.Sine)
				task.delay(0.32, function()
					if rg.slideTween == closeTween and C.Parent then
						C.Visible = false
						C.Position = J
						rg.slidePosition = nil
						rg.slideTween = nil
					end
				end)
			end
			Vg = function()
				if runtime.killed then
					return false
				end
				local wasOpen = rg.open
				local ok, message = xpcall(function()
					if rg.open then
						Jg()
					else
						Qg()
					end
				end, debug.traceback)
				if not ok then
					if not wasOpen then
						pcall(function()
							if rg.container then
								rg.container:Destroy()
							end
						end)
						rg.container = nil
						rg.card = nil
						rg.slidePosition = nil
						rg.slideTween = nil
						rg.open = false
						runtime.guiOpen = false
					end
					warn("[Hpxfly] Nao foi possivel abrir/fechar o painel:\n" .. tostring(message))
				end
				return ok
			end
			function runtime.openPanel()
				if runtime.killed then
					return false
				end
				if rg.open then
					return true
				end
				return Vg()
			end
			function runtime.toggleFlyMenu()
				if not isMainFlyButtonEnabled() or startup.capturing then
					return
				end
				Vg()
			end
			function runtime.handleMenuInput(input)
				if input.KeyCode == flightConfig.KEY_MENU
					and not rg.capturing and os.clock() >= rg.inputLockUntil
					and not UserInputService:GetFocusedTextBox() then
					runtime.toggleFlyMenu()
					return true
				end
				return false
			end
		end
		FlyController._buildSettingsUI()
		function runtime.maybeShowCrashHint()
			if runtime.crashHintShown then
				return
			end
			if runtime.hasSeenCrashHint() then
				return
			end
			runtime.crashHintShown = true
			runtime.markCrashHintSeen()
			task.delay(1.8, function()
				if runtime.killed then
					return
				end
				pcall(function()
					FlyController.notify(
						"HPX Fly",
						"As aterrissagens de impacto e colisoes com paredes podem ser desativadas em Ajustes.",
						Yg,
						"info",
						8,
						"flying",
						function()
							if runtime.killed then
								return
							end
							if not rg.open then
								Vg()
							end
							if rg.switchTab then
								rg.switchTab("settings")
							end
							task.wait()
							if rg.scrollToCrashSettings then
								rg.scrollToCrashSettings()
							end
						end
					)
				end)
			end)
		end
		function FlyController.clearTilt()
			g.lastTiltDir = 0
			if flightState.flying and (not g.active or not g.active.IsPlaying) then
				FlyController.playCurrentIdle()
			end
		end
		function FlyController.updateTilt(C)
			if C == g.lastTiltDir then
				return
			end
			g.lastTiltDir = C
			if C == 0 then
				if flightState.flying and (not g.active or not g.active.IsPlaying) then
					FlyController.playCurrentIdle()
				end
			end
		end
		function FlyController.boostMultiplierFor(U)
			if U == 1 then
				return k
			elseif U == 2 then
				return m
			elseif U == 3 then
				return M
			elseif U == 4 then
				return T
			end
			return 1
		end
		function FlyController.currentSpeed()
			if flightState.boostLevel == 0 then
				return (flightConfig.BASE_SPEED * r) * flightState.speedScale
			end
			local C = flightConfig.BOOST_SPEEDS[flightState.boostLevel] or flightConfig.BASE_SPEED
			return (C * FlyController.boostMultiplierFor(flightState.boostLevel)) * flightState.speedScale
		end
		local kg = 10
		local mg = -1
		local Mg = {
			ring = {
				meshId = "rbxassetid://643098245",
				textureId = "rbxassetid://1370489482",
				offset = Vector3.new(0, 0, 0),
				originalSize = Vector3.new(25, 8, 25),
				color = Color3.fromRGB(220, 38, 52),
				scale = 0.2,
				expandSize = 2.5,
				expandDuration = 2,
				fadeDelay = 0.3,
				fadeDuration = 0.7,
			},
			glow = {
				meshId = "rbxassetid://4316118084",
				textureId = "rbxassetid://1370489482",
				offset = Vector3.new(0, 8, 0),
				originalSize = Vector3.new(24, 26, 24),
				color = Color3.fromRGB(132, 14, 28),
				scale = 0.3,
				expandSize = 2,
				expandDuration = 1,
				fadeDelay = 0.5,
				fadeDuration = 0.8,
			},
			electricity = {
				meshId = "rbxassetid://903888897",
				textureId = "rbxassetid://1370489482",
				offset = Vector3.new(0, 28, 0),
				originalSize = Vector3.new(48, 32, 58),
				color = Color3.fromRGB(255, 255, 255),
				scale = 0.2,
				expandSize = 2,
				expandDuration = 2,
				fadeDelay = 0.4,
				fadeDuration = 0.9,
			},
		}
		function FlyController.spawnShockwaveMesh(U, C, J)
			local E = (C - (J.LookVector * kg)) + Vector3.new(0, mg, 0)
			local A = ((C - E)).Unit
			local o = CFrame.lookAt(E, E + A)
			local t = o + (U.offset * U.scale)
			local L = t * CFrame.Angles(math.rad(90), 0, 0)
			local X = Instance.new("Part")
			X.Size = U.originalSize * U.scale
			X.CFrame = L
			X.Anchored = true
			X.CanCollide = false
			X.CanQuery = false
			X.Material = Enum.Material.ForceField
			X.Color = U.color
			X.Transparency = 0.45
			X.Parent = workspace
			local l = Instance.new("SpecialMesh", X)
			l.MeshType = Enum.MeshType.FileMesh
			l.MeshId = U.meshId
			l.TextureId = U.textureId
			l.Scale = Vector3.new(U.scale, U.scale, U.scale)
			local H = U.scale * U.expandSize;
			(TweenService:Create(
				l,
				TweenInfo.new(U.expandDuration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
				{ Scale = Vector3.new(H, H, H) }
				)):Play()
			task.delay(U.fadeDelay, function()
				(TweenService:Create(
					X,
					TweenInfo.new(U.fadeDuration, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ Transparency = 1 }
					)):Play()
			end)
			local e = X.CFrame
			local O = true
			task.spawn(function()
				while O do
					X.CFrame = e * CFrame.Angles(0, math.rad(math.random(0, 360)), 0)
					task.wait(math.random(4, 12) / 100)
				end
			end)
			task.delay(1.5, function()
				O = false
				pcall(function()
					X:Destroy()
				end)
			end)
		end
		function FlyController.spawnShockwave()
			if not flightState.vfxEnabled then
				return
			end
			if not rootPart or not rootPart.Parent then
				return
			end
			local C = rootPart.Position
			local J = rootPart.CFrame
			for E, N in pairs(Mg) do
				task.spawn(function()
					FlyController.spawnShockwaveMesh(N, C, J)
				end)
			end
		end
		function FlyController.setBoost(C)
			C = math.clamp(C, 0, #flightConfig.BOOST_SPEEDS)
			if flightState.isCharging then
				return
			end
			if C == 0 then
				FlyController.updateBoostLevel(0)
				flightState.speedScale = 1
				FlyController.clearTilt()
				FlyController.playCurrentIdle()
				return
			end
			local E = flightState.boostChargeDelayEnabled and (flightConfig.BOOST_CHARGE_TIMES[C] or 0) or 0
			FlyController.updateBoostLevel(C)
			flightState.lastBoostedTime = os.clock()
			FlyController.clearTilt()
			FlyController.playBoostLevelAnim(C)
			FlyController.triggerBoostShake(C)
			if E <= 0 then
				flightState.speedScale = 1
				flightState.isCharging = false
				FlyController.playBoostSound(C)
				FlyController.triggerPostDecelShake(C)
				FlyController.spawnShockwave()
				return
			end
			flightState.isCharging = true
			local N = flightState.speedScale
			local A = 0
			local o = C
			local t
			t = RunService.Heartbeat:Connect(function(J)
				A = A + J
				if A < E then
					local U = 1 - (1 - A / E) ^ 3
					local J = flightConfig.BOOST_CHARGE_FACTORS[C] or 0.12
					flightState.speedScale = N + (J - N) * U
				else
					t:Disconnect()
					flightState.speedScale = 1
					flightState.isCharging = false
					if flightState.boostLevel == o and flightState.flying then
						FlyController.triggerPostDecelShake(C)
						FlyController.playBoostSound(C)
						FlyController.spawnShockwave()
					end
				end
			end)
			x[#x + 1] = t
		end
		function FlyController.cycleBoost(maxLevel)
			if not flightState.flying then
				return
			end
			if flightState.transitioning then
				return
			end
			if flightState.isCharging then
				return
			end
			if CW and CW.locked then
				return
			end
			if WI and WI.locked then
				return
			end
			if flightState.boostLevel == 0 then
				local camera = workspace.CurrentCamera
				local movement = FlyController.getMovementInput(camera and camera.CFrame)
				if movement.Magnitude <= 0.01 then return end
			end
			local limit = maxLevel or #flightConfig.BOOST_SPEEDS
			local nextLevel = flightState.boostLevel < limit and flightState.boostLevel + 1 or 1
			FlyController.setBoost(nextLevel)
		end
		local Tg = { "rbxassetid://71884395081016", "rbxassetid://138938963755476" }
		local ag = 40
		local zg = { conn = nil, locked = false }
		local Sg = { locked = false, conn = nil }
		local Kg
		function FlyController.spawnCrackDecal(U, C, E, N)
			if not flightState.vfxEnabled then
				return
			end
			N = math.clamp(N or 1, 0.65, 2.4)
			do
				local J = RaycastParams.new()
				J.FilterDescendantsInstances = { character }
				J.FilterType = Enum.RaycastFilterType.Exclude
				J.RespectCanCollide = true
				local N = E.Unit
				local A = math.abs(N:Dot(Vector3.new(0, 1, 0))) < 0.95 and Vector3.new(0, 1, 0)
					or Vector3.new(1, 0, 0)
				local o = (N:Cross(A)).Unit
				local t = (o:Cross(N)).Unit
				local L = { Vector3.new(0, 0, 0), o * 0.7, -o * 0.7, t * 0.7, -t * 0.7 }
				local X = nil
				for U, E in ipairs(L) do
					local A = (C + N * 5) + E
					X = workspace:Raycast(A, -N * 10, J)
					if X then
						break
					end
				end
				if X then
					C = X.Position
					E = X.Normal
					U = X.Instance
				end
			end
			local A = E.Unit
			local o = math.abs(A:Dot(Vector3.new(0, 1, 0))) < 0.95 and Vector3.new(0, 1, 0)
				or Vector3.new(1, 0, 0)
			local t = (A:Cross(o)).Unit
			local L = (t:Cross(A)).Unit
			local X = CFrame.fromMatrix(C + A * 0.05, t, L, -A)
			local function l(U, C, J)
				local E, N = pcall(function()
					return U.CFrame:PointToObjectSpace(C)
				end)
				local A, o = pcall(function()
					return U.CFrame:VectorToObjectSpace(J)
				end)
				if not (E and A) then
					return math.huge
				end
				local t = U.Size * 0.5
				local L = math.huge
				for U, C in ipairs({ "X", "Y", "Z" }) do
					local J, E, A = N[C], o[C], t[C]
					if math.abs(E) > 1e-05 then
						local U = math.max((-A - J) / E, (A - J) / E)
						if U >= 0 then
							L = math.min(L, U)
						end
					end
				end
				return L
			end
			local e = RaycastParams.new()
			e.FilterDescendantsInstances = { character }
			e.FilterType = Enum.RaycastFilterType.Exclude
			e.RespectCanCollide = true
			local function O(J, E)
				if U and U:IsA("BasePart") then
					return math.min(l(U, C, J), E)
				end
				local N = 0
				local o = 6
				for U = 1, o, 1 do
					local t = E * (U / o)
					local L = C + J * t
					local X = workspace:Raycast(L + A * 1, -A * 2.5, e)
					local l = X ~= nil
					if l and X.Instance ~= workspace.Terrain then
						if not X.Instance:IsA("BasePart") then
							l = false
						elseif X.Instance.Transparency >= 0.95 then
							l = false
						end
					end
					if l then
						N = t
					else
						break
					end
				end
				return N
			end
			local P = 50
			for U, C in ipairs(Tg) do
				local E = (U == 1) and 0 or 45
				local A = math.rad(E)
				local o = (10 + U * 2) * N
				local l = (o * (math.abs(math.cos(A)) + math.abs(math.sin(A)))) * 0.5
				local H = O(t, l)
				local e = O(-t, l)
				local u = O(L, l)
				local D = O(-L, l)
				local B = math.max(H + e, 0.2)
				local Z = math.max(u + D, 0.2)
				local F = (H - e) * 0.5
				local v = (u - D) * 0.5
				local q = Instance.new("Part")
				q.Name = "IFlyCrack"
				q.Anchored = true
				q.CanCollide = false
				q.CanQuery = false
				q.CanTouch = false
				q.CastShadow = false
				q.Size = Vector3.new(o, o, 0.05)
				q.CFrame = X
				q.Transparency = 1
				q.Parent = workspace
				local h = Instance.new("SurfaceGui")
				h.Face = Enum.NormalId.Front
				h.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
				h.PixelsPerStud = P
				h.LightInfluence = 0
				h.Parent = q
				local W = Instance.new("Frame")
				W.AnchorPoint = Vector2.new(0.5, 0.5)
				W.Size = UDim2.new(0, B * P, 0, Z * P)
				W.Position = UDim2.new(0.5, F * P, 0.5, -v * P)
				W.BackgroundTransparency = 1
				W.ClipsDescendants = true
				W.Parent = h
				local c = Instance.new("ImageLabel")
				c.BackgroundTransparency = 1
				c.Image = C
				c.AnchorPoint = Vector2.new(0.5, 0.5)
				c.Size = UDim2.new(0, o * P, 0, o * P)
				c.Position = UDim2.new(0.5, -F * P, 0.5, v * P)
				c.Rotation = E
				c.ImageTransparency = 0
				c.Parent = W
				task.spawn(function()
					local C, E = 0, (U == 1) and 45 or 35
					while C < E do
						local U = RunService.Heartbeat:Wait()
						C = C + U
						local N = math.clamp(C / E, 0, 1)
						pcall(function()
							c.ImageTransparency = N * N
						end)
					end
					pcall(function()
						q:Destroy()
					end)
				end)
			end
		end
		function runtime.tryGetTerrainColor(U)
			local C, J = pcall(function()
				return workspace.Terrain:GetMaterialColor(U)
			end)
			if C then
				return true, J
			end
			return false, nil
		end
		function FlyController.spawnCrashEffect(J, E, A, o)
			if not flightState.vfxEnabled then
				return
			end
			o = math.clamp(o or 1, 0.65, 2.4)
			local t = o
			local L = RaycastParams.new()
			L.FilterDescendantsInstances = { character }
			L.FilterType = Enum.RaycastFilterType.Exclude
			L.RespectCanCollide = true
			local X = Enum.Material.Concrete
			local e = Color3.fromRGB(130, 130, 130)
			local O = true
			local P = workspace:Raycast(E + Vector3.new(0, 2, 0), Vector3.new(0, -5, 0), L)
			if P then
				if P.Instance == workspace.Terrain then
					X = P.Material
					local U, C = runtime.tryGetTerrainColor(P.Material)
					if U then
						e = C
					else
						O = false
					end
				elseif P.Instance and P.Instance:IsA("BasePart") then
					X = P.Instance.Material
					e = P.Instance.Color
				end
			end
			local u = A.Unit
			FlyController.spawnCrackDecal(J, E, A, o)
			local D = RaycastParams.new()
			local B = { character }
			for U, C in ipairs(Players:GetPlayers()) do
				if C.Character then
					table.insert(B, C.Character)
				end
			end
			D.FilterDescendantsInstances = B
			D.FilterType = Enum.RaycastFilterType.Exclude
			D.RespectCanCollide = true
			local function Z(U, C, J, A, o, t, L)
				local H = (math.random() * math.pi) * 2
				for O = 1, C, 1 do
					local P = (H + ((O / C) * math.pi) * 2) + ((math.random() - 0.5) * ((math.pi * 2) / C)) * 0.5
					local u = U * (0.9 + math.random() * 0.25)
					local B = math.cos(P) * u
					local Z = math.sin(P) * u
					local F = Vector3.new(E.X + B, E.Y + 6, E.Z + Z)
					local v = workspace:Raycast(F, Vector3.new(0, -14, 0), D)
					if v then
						local U, H = X, e
						local P = true
						if v.Instance == workspace.Terrain then
							U = v.Material
							local C, J = runtime.tryGetTerrainColor(v.Material)
							if C then
								H = J
							else
								P = false
							end
						elseif v.Instance:IsA("BasePart") then
							U = v.Instance.Material
							H = v.Instance.Color
						end
						if P then
							local X = J + math.random() * (A - J)
							local l = X * (1.1 + math.random() * 0.6)
							local e = X * (0.55 + math.random() * 0.35)
							local P = Instance.new("Part")
							P.Name = "IFlyCraterRock"
							P.Anchored = true
							P.CanCollide = false
							P.CanQuery = false
							P.CanTouch = false
							P.CastShadow = true
							P.Material = U
							P.Color = H
							P.Size = Vector3.new(X, l, e)
							local u = v.Position
							local D = CFrame.lookAt(u, Vector3.new(E.X, u.Y, E.Z))
							local B = math.rad(o + math.random() * (t - o))
							local Z =
								CFrame.Angles(0, math.rad(math.random(-12, 12)), math.rad(math.random(-8, 8)))
							local F = (D * CFrame.Angles(B, 0, 0)) * Z
							P.CFrame = F * CFrame.new(0, -(l + L), 0)
							P.Parent = workspace
							local q = (O / C) * 0.08 + math.random() * 0.05
							task.delay(q, function()
								if not P.Parent then
									return
								end
								(TweenService:Create(
									P,
									TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
									{ CFrame = F * CFrame.new(0, -l * 0.45, 0) }
									)):Play()
							end)
							task.delay(ag + math.random() * 4, function()
								if not P.Parent then
									return
								end
								P.CanCollide = false
								(TweenService:Create(
									P,
									TweenInfo.new(1.1, Enum.EasingStyle.Back, Enum.EasingDirection.In),
									{ CFrame = F * CFrame.new(0, -(l + L), 0) }
									)):Play()
								task.delay(1.2, function()
									pcall(function()
										P:Destroy()
									end)
								end)
							end)
						end
					end
				end
			end
			if O then
				Z(4.2 * o, math.clamp(math.floor(9 * o + 0.5), 6, 16), 1.6 * t, 2.6 * t, 18, 38, 2 * t)
				Z(6.8 * o, math.clamp(math.floor(14 * o + 0.5), 9, 24), 0.8 * t, 1.5 * t, 30, 55, 1.5 * t)
			end
			local F = O and math.clamp(math.floor(10 * o + 0.5), 6, 20) or 0
			for U = 1, F, 1 do
				local C = (math.random() * math.pi) * 2
				local J = (1.5 + math.random() * 2.5) * o
				local A = math.cos(C) * J
				local L = math.sin(C) * J
				local H = Vector3.new(E.X + A, E.Y + 6, E.Z + L)
				local O = workspace:Raycast(H, Vector3.new(0, -12, 0), D)
				local P = O and O.Position.Y or E.Y
				local u, B = X, e
				local Z = true
				if O then
					if O.Instance == workspace.Terrain then
						u = O.Material
						local U, C = runtime.tryGetTerrainColor(O.Material)
						if U then
							B = C
						else
							Z = false
						end
					elseif O.Instance:IsA("BasePart") then
						u = O.Instance.Material
						B = O.Instance.Color
					end
				end
				if Z then
					local U = (math.random(30, 70) / 100) * t
					local C = Instance.new("Part")
					C.Name = "IFlyCraterChunk"
					C.Anchored = false
					C.CanCollide = true
					C.CanQuery = false
					C.CastShadow = true
					C.Material = u
					C.Color = B
					C.Size = Vector3.new(U, U * (0.6 + math.random() * 0.8), U)
					C.CFrame = CFrame.new(E.X + A, P + 1, E.Z + L)
						* CFrame.Angles(
							math.rad(math.random(0, 360)),
							math.rad(math.random(0, 360)),
							math.rad(math.random(0, 360))
						)
					C.Parent = workspace
					local J = (Vector3.new(A, 0, L)).Unit
					C.AssemblyLinearVelocity = (J * math.random(18, 35) + Vector3.new(0, math.random(12, 26), 0))
						* o
					C.AssemblyAngularVelocity =
						Vector3.new(math.random(-15, 15), math.random(-15, 15), math.random(-15, 15))
					task.spawn(function()
						task.wait(8 + math.random() * 6)
						if not C or not C.Parent then
							return
						end
						(
							TweenService:Create(
								C,
								TweenInfo.new(1.2, Enum.EasingStyle.Linear),
								{ Transparency = 1 }
							)
						):Play()
						task.wait(1.3)
						pcall(function()
							C:Destroy()
						end)
					end)
				end
			end
			local v = Instance.new("Part")
			v.Anchored = true
			v.CanCollide = false
			v.CanQuery = false
			v.Size = Vector3.new(1, 1, 1)
			v.Transparency = 1
			v.CFrame = CFrame.new(E + u * 0.5)
			v.Parent = workspace
			local q = Instance.new("ParticleEmitter")
			q.Texture = "rbxasset://textures/particles/smoke_main.dds"
			q.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, e),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(180, 175, 170)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(220, 215, 210)),
			})
			q.LightEmission = 0.1
			q.LightInfluence = 0.8
			q.Size = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 2 * t),
				NumberSequenceKeypoint.new(0.5, 6 * t),
				NumberSequenceKeypoint.new(1, 0),
			})
			q.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.2),
				NumberSequenceKeypoint.new(0.6, 0.6),
				NumberSequenceKeypoint.new(1, 1),
			})
			q.Speed = NumberRange.new(4 * o, 12 * o)
			q.SpreadAngle = Vector2.new(55, 55)
			q.Lifetime = NumberRange.new(1.2, 2.8)
			q.Rate = 0
			q.Parent = v
			q:Emit(math.floor(50 * o + 0.5))
			task.delay(4, function()
				pcall(function()
					v:Destroy()
				end)
			end)
		end
		function FlyController.triggerCrashLanding(C, E, A)
			if zg.locked then
				return
			end
			if Sg.locked then
				return
			end
			if C ~= workspace.Terrain then
				if not C or not C:IsA("BasePart") then
					return
				end
				if not C.CanCollide then
					return
				end
			end
			zg.locked = true
			pcall(runtime.maybeShowCrashHint)
			FlyController.resetFOV(0.4)
			local o = rootPart and rootPart.AssemblyLinearVelocity.Magnitude or 0
			if b and b.Parent then
				o = math.max(o, b.Velocity.Magnitude)
			end
			local t = math.clamp((0.3 + flightState.boostLevel * 0.3) + o / 400, 0.65, 2.4)
			if zg.conn then
				zg.conn:Disconnect()
				zg.conn = nil
			end
			flightState.flying = false
			FlyController.stopGear5Aura()
			FlyController.stopSubaruAura()
			FlyController.clearSubaruStairs()
			flightState.transitioning = false
			FlyController.updateBoostLevel(0)
			flightState.speedScale = 1
			flightState.isCharging = false
			movementKeys.F = 0
			movementKeys.B = 0
			movementKeys.L = 0
			movementKeys.R = 0
			movementKeys.U = 0
			movementKeys.D = 0
			for U = #x, 1, -1 do
				pcall(function()
					x[U]:Disconnect()
				end)
				table.remove(x, U)
			end
			if flightState.isFirstPerson then
				FlyController.exitFirstPerson()
			end
			FlyController.destroyPhysics()
			FlyController.stopSpeedLines()
			FlyController.stopShake()
			FlyController.stopFpShakeLoop()
			FlyController.stopMotionBlur()
			FlyController.stopSounds()
			FlyController.cleanupIdlePlayback()
			rootPart.AssemblyLinearVelocity = Vector3.zero
			rootPart.AssemblyAngularVelocity = Vector3.zero
			local L = workspace.CurrentCamera.CFrame.LookVector
			local X = Vector3.new(L.X, 0, L.Z)
			if X.Magnitude < 0.01 then
				X = Vector3.new(0, 0, -1)
			end
			X = X.Unit
			local P = E.Y + 3.1
			local u = Vector3.new(E.X, P, E.Z)
			rootPart.CFrame = CFrame.new(u, u + X)
			local D = Instance.new("BodyPosition")
			D.Name = "CrashBP"
			D.Position = u
			D.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
			D.P = 100000
			D.D = 5000
			D.Parent = rootPart
			local B = Instance.new("BodyGyro")
			B.Name = "CrashBG"
			B.CFrame = CFrame.new(u, u + X)
			B.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
			B.P = 100000
			B.D = 5000
			B.Parent = rootPart
			humanoid.WalkSpeed = 0
			humanoid.JumpPower = 0
			humanoid.PlatformStand = false
			humanoid.AutoRotate = false
			FlyController.blockHumanoidStates()
			cameraShakeState.trauma = math.min(0.4 + t * 0.5, 1.6)
			cameraShakeState.shakeUntil = os.clock() + 3.5
			FlyController.doFlash(0.75, 0.02, 0.9)
			FlyController.startShakeLoop()
			FlyController.startFpShakeLoop()
			FlyController.spawnCrashEffect(C, E, A, t)
			task.spawn(function()
				if not flightState.sfxEnabled then
					return
				end
				local C = FlyController.makeSoundLocal(flightConfig.CRASH_SOUND_ID, false, 0)
				C.TimePosition = 2.4
				C:Play();
				(TweenService:Create(C, TweenInfo.new(0.1), { Volume = FlyController.sfxVol(1) })):Play()
				C.Ended:Connect(function()
					pcall(function()
						C:Destroy()
					end)
				end)
			end)
			task.spawn(function()
				RunService.Heartbeat:Wait()
				RunService.Heartbeat:Wait()
				local C = FlyController.loadAnim(flightConfig.CRASH_ANIM_ID)
				C.Looped = false
				C.Priority = Enum.AnimationPriority.Action4
				C:Play(0)
				local E = 0
				while C.Length <= 0 and E < 20 do
					RunService.Heartbeat:Wait()
					E = E + 1
				end
				local N = C.Length > 0 and C.Length or 6
				pcall(function()
					C.TimePosition = 3
				end)
				local A = math.max(1, N - 3)
				task.wait(A)
				pcall(function()
					C:Stop(0.3)
				end)
				local o = RaycastParams.new()
				o.FilterDescendantsInstances = { character }
				o.FilterType = Enum.RaycastFilterType.Exclude
				o.RespectCanCollide = true
				local t = workspace:Raycast(Vector3.new(u.X, u.Y + 3, u.Z), Vector3.new(0, -8, 0), o)
				if t then
					local U = t.Position.Y + 3.1
					local C = Vector3.new(u.X, U, u.Z)
					rootPart.CFrame = CFrame.new(C, C + X)
				end
				pcall(function()
					D:Destroy()
				end)
				pcall(function()
					B:Destroy()
				end)
				RunService.Heartbeat:Wait()
				if
					runtime.killed
					or flightState.isDead
					or not humanoid
					or not humanoid.Parent
					or humanoid.Health <= 0
				then
					zg.locked = false
					flightState.transitioning = false
					return
				end
				humanoid.WalkSpeed = 16
				humanoid.JumpPower = 50
				humanoid.PlatformStand = false
				humanoid.AutoRotate = true
				FlyController.resetFOV(0.8)
				FlyController.stopShake()
				FlyController.stopFpShakeLoop()
				FlyController.restoreHumanoidStates()
				zg.locked = false
				flightState.transitioning = false
			end)
		end
		function FlyController.startCrashWatcher()
			if zg.conn then
				zg.conn:Disconnect()
				zg.conn = nil
			end
			local E = RaycastParams.new()
			local N = { character }
			for U, C in ipairs(Players:GetPlayers()) do
				if C.Character then
					table.insert(N, C.Character)
				end
			end
			E.FilterDescendantsInstances = N
			E.FilterType = Enum.RaycastFilterType.Exclude
			E.RespectCanCollide = true
			local function A()
				if not flightState.flying then
					return
				end
				if zg.locked then
					return
				end
				if Sg.locked then
					return
				end
				if not flightState.crashEnabled then
					return
				end
				if not b or not b.Parent then
					return
				end
				local C = (os.clock() - flightState.lastBoostedTime) < 0.5
				local J = flightState.boostLevel >= 1
					or C
					or b.Velocity.Magnitude >= flightConfig.CRASH_SPEED_THRESHOLD
				if not J then
					return
				end
				if not runtime.isCrashDive(b.Velocity) then
					return
				end
				local N, A = FlyController.getFootY()
				if not N then
					return
				end
				local o = Vector3.new(A and A.X or rootPart.Position.X, N + 0.5, A and A.Z or rootPart.Position.Z)
				local t = workspace:Raycast(o, Vector3.new(0, -5, 0), E)
				if not t then
					return
				end
				if t.Normal:Dot(Vector3.new(0, 1, 0)) < 0.75 then
					return
				end
				if t.Instance ~= workspace.Terrain then
					if not t.Instance:IsA("BasePart") then
						return
					end
					if not t.Instance.CanCollide then
						return
					end
					if t.Instance.Transparency >= 0.95 then
						return
					end
				end
				local L = (flightState.boostLevel >= 1 or C) and flightConfig.CRASH_CONTACT_THRESHOLD * 2.4
					or flightConfig.CRASH_CONTACT_THRESHOLD
				if N - t.Position.Y > L then
					return
				end
				if zg.conn then
					zg.conn:Disconnect()
					zg.conn = nil
				end
				FlyController.triggerCrashLanding(t.Instance, t.Position, t.Normal)
			end
			local o
			o = RunService.Heartbeat:Connect(function()
				A()
			end)
			zg.conn = o
			if rootPart then
				local C
				C = rootPart.Touched:Connect(function(J)
					if not flightState.flying or zg.locked or not flightState.crashEnabled then
						return
					end
					if not J or not J.Parent then
						return
					end
					if not J.CanCollide then
						return
					end
					local N = (os.clock() - flightState.lastBoostedTime) < 0.5
					local A = flightState.boostLevel >= 1
						or N
						or b and b.Velocity.Magnitude >= flightConfig.CRASH_SPEED_THRESHOLD
					if not A then
						return
					end
					if not b or not runtime.isCrashDive(b.Velocity) then
						return
					end
					local o, t = FlyController.getFootY()
					if not o then
						return
					end
					local L =
						Vector3.new(t and t.X or rootPart.Position.X, o + 0.5, t and t.Z or rootPart.Position.Z)
					local X = workspace:Raycast(L, Vector3.new(0, -3, 0), E)
					if not X then
						return
					end
					if X.Normal:Dot(Vector3.new(0, 1, 0)) < 0.75 then
						return
					end
					if
						X.Instance ~= workspace.Terrain
						and (X.Instance:IsA("BasePart") and X.Instance.Transparency >= 0.95)
					then
						return
					end
					if o - X.Position.Y > flightConfig.CRASH_CONTACT_THRESHOLD + 0.5 then
						return
					end
					C:Disconnect()
					if zg.conn then
						zg.conn:Disconnect()
						zg.conn = nil
					end
					FlyController.triggerCrashLanding(X.Instance, X.Position, X.Normal)
				end)
				local J = zg.conn
				zg.conn = {
					Disconnect = function()
						pcall(function()
							J:Disconnect()
						end)
						pcall(function()
							C:Disconnect()
						end)
					end,
				}
			end
		end
		function FlyController.stopCrashWatcher()
			if zg.conn then
				zg.conn:Disconnect()
				zg.conn = nil
			end
			zg.locked = false
		end
		local bg = {}
		local Ig = {}
		local xg = nil
		function FlyController.applyRagdoll(U)
			if not character or not humanoid then
				return
			end
			bg = {}
			Ig = {}
			pcall(function()
				humanoid:ChangeState(Enum.HumanoidStateType.Physics)
			end)
			if g.active then
				pcall(function()
					g.active:Stop(0)
				end)
				g.active = nil
			end
			if g.replicated then
				pcall(function()
					g.replicated:Stop(0)
				end)
				g.replicated = nil
			end
			if Jg then
				pcall(function()
					Jg:Disconnect()
				end)
				Jg = nil
			end
			xg = RunService.Heartbeat:Connect(function()
				if runtime.killed then
					if xg then
						xg:Disconnect()
						xg = nil
					end
					return
				end
				if
					not humanoid
					or not humanoid.Parent
					or humanoid.Health <= 0
					or humanoid:GetState() == Enum.HumanoidStateType.Dead
				then
					if xg then
						xg:Disconnect()
						xg = nil
					end
					return
				end
				pcall(function()
					humanoid:ChangeState(Enum.HumanoidStateType.Physics)
				end)
			end)
			humanoid.PlatformStand = true
			humanoid.AutoRotate = false
			for U, C in ipairs(character:GetDescendants()) do
				if C:IsA("BasePart") then
					table.insert(Ig, { part = C, wasCanCollide = C.CanCollide })
					if C.Name ~= "HumanoidRootPart" then
						pcall(function()
							C.CanCollide = true
						end)
					end
				end
			end
			for U, C in ipairs(character:GetDescendants()) do
				if C:IsA("Motor6D") then
					pcall(function()
						C.Enabled = false
					end)
					table.insert(bg, C)
				end
			end
			if U and U.Magnitude > 0 then
				for C, J in ipairs(character:GetDescendants()) do
					if J:IsA("BasePart") then
						local C = J.Position - rootPart.Position
						pcall(function()
							J.AssemblyLinearVelocity = U
								+ Vector3.new(
									((math.random() - 0.5) * C.Magnitude) * 0.6,
									((math.random() - 0.5) * C.Magnitude) * 0.3,
									((math.random() - 0.5) * C.Magnitude) * 0.6
								)
						end)
					end
				end
			end
		end
		function FlyController.removeRagdoll()
			if xg then
				xg:Disconnect()
				xg = nil
			end
			for U, C in ipairs(bg) do
				pcall(function()
					C.Enabled = true
				end)
			end
			bg = {}
			for U, C in ipairs(Ig) do
				pcall(function()
					C.part.CanCollide = C.wasCanCollide
				end)
			end
			Ig = {}
			if humanoid and humanoid.Parent then
				humanoid.PlatformStand = false
				humanoid.AutoRotate = true
				if humanoid.Health > 0 and humanoid:GetState() ~= Enum.HumanoidStateType.Dead then
					pcall(function()
						humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
					end)
					FlyController.restoreHumanoidStates()
				end
			end
		end
		function FlyController.spawnWallCrack(C, J, E, N)
			if not flightState.vfxEnabled then
				return
			end
			N = math.clamp(N, 0.5, 2.4)
			FlyController.spawnCrackDecal(C, J, E, N)
		end
		function FlyController.spawnWallRockRing(U, J, E, A, o, t, L, X, e, O, P, u)
			if not flightState.vfxEnabled then
				return
			end
			E = math.clamp(E, 0.5, 2.4)
			local D = J.Unit
			local B = math.abs(D:Dot(Vector3.new(1, 0, 0))) < 0.98 and Vector3.new(1, 0, 0)
				or Vector3.new(0, 0, 1)
			local Z = (D:Cross(B)).Unit
			local F = (Z:Cross(D)).Unit
			local v = RaycastParams.new()
			local q = { character }
			for U, C in ipairs(Players:GetPlayers()) do
				if C.Character then
					table.insert(q, C.Character)
				end
			end
			v.FilterDescendantsInstances = q
			v.FilterType = Enum.RaycastFilterType.Exclude
			v.RespectCanCollide = true
			local h = (math.random() * math.pi) * 2
			for C = 1, L, 1 do
				local J = (h + ((C / L) * math.pi) * 2) + ((math.random() - 0.5) * ((math.pi * 2) / L)) * 0.5
				local E = t * (0.9 + math.random() * 0.25)
				local H = math.cos(J) * E
				local B = math.sin(J) * E
				local q = Z * H + F * B
				local W = (U + q) + D * 3
				local c = workspace:Raycast(W, -D * 6, v)
				if c then
					local J = c.Position
					local E, t = A, o
					local q = true
					if c.Instance == workspace.Terrain then
						E = c.Material
						local U, C = runtime.tryGetTerrainColor(E)
						if U then
							t = C
						else
							q = false
						end
					elseif c.Instance:IsA("BasePart") then
						E = c.Instance.Material
						t = c.Instance.Color
					end
					if q then
						local A = X + math.random() * (e - X)
						local o = A * (1.1 + math.random() * 0.6)
						local l = A * (0.55 + math.random() * 0.35)
						local q = workspace:Raycast(J - D * 0.05, -D * 8, v)
						local h = q and ((J - q.Position)).Magnitude or 4
						local W = math.max(0.3, ((h - 0.1) - u) / 0.45)
						o = math.min(o, W)
						local c = ((J - U)):Dot(D)
						local f = U + D * c
						local d = (f - J)
						if d.Magnitude < 0.01 then
							d = Z * H + F * B
							if d.Magnitude < 0.01 then
								d = Z
							end
						end
						local y = d.Unit
						local w = D
						if math.abs(y:Dot(w)) > 0.95 then
							w = F
						end
						local Y = (w:Cross(y)).Unit
						w = (y:Cross(Y)).Unit
						local V = CFrame.fromMatrix(J, Y, w, -y)
						local Q = math.rad(O + math.random() * (P - O))
						local r = CFrame.Angles(0, math.rad(math.random(-12, 12)), math.rad(math.random(-8, 8)))
						local k = (V * CFrame.Angles(-Q, 0, 0)) * r
						local m = Instance.new("Part")
						m.Name = "IFlyWallRock"
						m.Anchored = true
						m.CanCollide = false
						m.CanQuery = false
						m.CanTouch = false
						m.CastShadow = true
						m.Material = E
						m.Color = t
						m.Size = Vector3.new(A, o, l)
						m.CFrame = k * CFrame.new(0, -(o + u), 0)
						m.Parent = workspace
						local M = (C / L) * 0.08 + math.random() * 0.05
						task.delay(M, function()
							if not m.Parent then
								return
							end
							(TweenService:Create(
								m,
								TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
								{ CFrame = k * CFrame.new(0, -o * 0.45, 0) }
								)):Play()
						end)
						task.delay(ag + math.random() * 4, function()
							if not m.Parent then
								return
							end
							m.CanCollide = false
							(TweenService:Create(
								m,
								TweenInfo.new(1.1, Enum.EasingStyle.Back, Enum.EasingDirection.In),
								{ CFrame = k * CFrame.new(0, -(o + u), 0) }
								)):Play()
							task.delay(1.2, function()
								pcall(function()
									m:Destroy()
								end)
							end)
						end)
					end
				end
			end
		end
		function FlyController.triggerWallImpact(C, J, E, N)
			if Sg.locked then
				return
			end
			if C ~= workspace.Terrain then
				if not C or not C:IsA("BasePart") then
					return
				end
				if not C.CanCollide then
					return
				end
				if C.Transparency >= 0.95 then
					return
				end
			end
			Sg.locked = true
			zg.locked = true
			pcall(runtime.maybeShowCrashHint)
			local A = rootPart and rootPart.AssemblyLinearVelocity or Vector3.zero
			local o = math.clamp(0.4 + N / 300, 0.5, 2.4)
			local t = math.clamp(0.4 + N / 100, 0.6, 4)
			if zg.conn then
				zg.conn:Disconnect()
				zg.conn = nil
			end
			Kg()
			Sg.locked = true
			flightState.flying = false
			FlyController.stopGear5Aura()
			FlyController.stopSubaruAura()
			FlyController.clearSubaruStairs()
			flightState.transitioning = false
			FlyController.updateBoostLevel(0)
			flightState.speedScale = 1
			flightState.isCharging = false
			movementKeys.F = 0
			movementKeys.B = 0
			movementKeys.L = 0
			movementKeys.R = 0
			movementKeys.U = 0
			movementKeys.D = 0
			for U = #x, 1, -1 do
				pcall(function()
					x[U]:Disconnect()
				end)
				table.remove(x, U)
			end
			if flightState.isFirstPerson then
				FlyController.exitFirstPerson()
			end
			FlyController.stopSpeedLines()
			FlyController.stopShake()
			FlyController.stopFpShakeLoop()
			FlyController.stopMotionBlur()
			FlyController.stopSounds()
			FlyController.resetFOV(0)
			if rootPart and rootPart.Parent then
				rootPart.AssemblyLinearVelocity = Vector3.zero
				rootPart.AssemblyAngularVelocity = Vector3.zero
			end
			if b and b.Parent then
				b.Velocity = Vector3.zero
			end
			FlyController.destroyPhysics()
			FlyController.cleanupIdlePlayback()
			FlyController.blockHumanoidStates()
			humanoid.AutoRotate = false
			local L = flightConfig.BOOST_SPEEDS[#flightConfig.BOOST_SPEEDS] or 600
			local X = math.clamp(N / L, 0, 1)
			local P = flightConfig.WALL_FLASH_MIN_ALPHA
				+ (flightConfig.WALL_FLASH_MAX_ALPHA - flightConfig.WALL_FLASH_MIN_ALPHA) * X
			local u = flightConfig.WALL_FLASH_MIN_DURATION
				+ (flightConfig.WALL_FLASH_MAX_DURATION - flightConfig.WALL_FLASH_MIN_DURATION) * X
			FlyController.doFlash(P, 0.02, u)
			cameraShakeState.trauma = math.min(1 + X * 0.6, 1.6)
			flightState.fpShakeTrauma = math.min(1 + X * 0.6, 1.6)
			cameraShakeState.shakeUntil = (os.clock() + t) + 0.5
			FlyController.startShakeLoop()
			FlyController.startFpShakeLoop()
			if flightState.sfxEnabled then
				local function C(U, C, J)
					local E = Instance.new("Sound")
					E.SoundId = U
					E.PlaybackSpeed = C
					E.Volume = J
					E.Looped = false
					E.Parent = rootPart
					E:Play()
					E.Ended:Connect(function()
						pcall(function()
							E:Destroy()
						end)
					end)
					task.delay(20, function()
						pcall(function()
							E:Destroy()
						end)
					end)
				end
				C(flightConfig.WALL_SFX_FLASHBANG, 0.7, FlyController.sfxVol(1))
				C(flightConfig.WALL_SFX_IMPACT_EXTRA, 1, FlyController.sfxVol(0.6))
			end
			FlyController.spawnWallCrack(C, J, E, o)
			local D = Enum.Material.Concrete
			local B = Color3.fromRGB(140, 134, 128)
			local Z = true
			local F = RaycastParams.new()
			F.FilterDescendantsInstances = { character }
			F.FilterType = Enum.RaycastFilterType.Exclude
			local v = workspace:Raycast(J + E * 0.5, -E * 2, F)
			if v then
				if v.Instance == workspace.Terrain then
					D = v.Material
					local U, C = runtime.tryGetTerrainColor(D)
					if U then
						B = C
					else
						Z = false
					end
				elseif v.Instance:IsA("BasePart") then
					D = v.Instance.Material
					B = v.Instance.Color
				end
			end
			local q = o
			if Z then
				FlyController.spawnWallRockRing(
					J,
					E,
					o,
					D,
					B,
					4.2 * o,
					math.clamp(math.floor(9 * o + 0.5), 6, 16),
					1.6 * q,
					2.6 * q,
					18,
					38,
					1.2 * q
				)
				FlyController.spawnWallRockRing(
					J,
					E,
					o,
					D,
					B,
					6.8 * o,
					math.clamp(math.floor(14 * o + 0.5), 9, 24),
					0.8 * q,
					1.5 * q,
					30,
					55,
					0.8 * q
				)
			end
			if flightState.vfxEnabled then
				local U = Instance.new("Part")
				U.Anchored = true
				U.CanCollide = false
				U.CanQuery = false
				U.Size = Vector3.new(1, 1, 1)
				U.Transparency = 1
				U.CFrame = CFrame.new(J + E * 0.3)
				U.Parent = workspace
				local C = Instance.new("ParticleEmitter")
				C.Texture = "rbxasset://textures/particles/smoke_main.dds"
				C.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, B),
					ColorSequenceKeypoint.new(0.5, Color3.fromRGB(180, 175, 170)),
					ColorSequenceKeypoint.new(1, Color3.fromRGB(220, 215, 210)),
				})
				C.LightEmission = 0.1
				C.LightInfluence = 0.8
				C.Size = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 2 * o),
					NumberSequenceKeypoint.new(0.5, 5 * o),
					NumberSequenceKeypoint.new(1, 0),
				})
				C.Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0.2),
					NumberSequenceKeypoint.new(0.6, 0.6),
					NumberSequenceKeypoint.new(1, 1),
				})
				C.Speed = NumberRange.new(4 * o, 12 * o)
				C.SpreadAngle = Vector2.new(65, 65)
				C.Lifetime = NumberRange.new(0.8, 2.2)
				C.Rate = 0
				C.Parent = U
				C:Emit(math.floor(40 * o))
				task.delay(3.5, function()
					pcall(function()
						U:Destroy()
					end)
				end)
			end
			local h = math.clamp(N * 0.12, 4, 28)
			local W = E * h + Vector3.new(0, h * 0.22, 0)
			FlyController.applyRagdoll(W)
			task.delay(t, function()
				if runtime.killed or flightState.isDead then
					return
				end
				pcall(function()
					FlyController.removeRagdoll()
				end)
				if humanoid and (humanoid.Parent and humanoid.Health > 0) then
					humanoid.WalkSpeed = 16
					humanoid.JumpPower = 50
					humanoid.AutoRotate = true
					FlyController.restoreHumanoidStates()
				end
				FlyController.resetFOV(0.5)
				FlyController.stopShake()
				FlyController.stopFpShakeLoop()
				Sg.locked = false
				zg.locked = false
				flightState.transitioning = false
			end)
		end
		function FlyController.startWallImpactWatcher()
			if Sg.conn then
				Sg.conn:Disconnect()
				Sg.conn = nil
			end
			if not rootPart then
				return
			end
			local E = RaycastParams.new()
			local N = { character }
			for U, C in ipairs(Players:GetPlayers()) do
				if C.Character then
					table.insert(N, C.Character)
				end
			end
			E.FilterDescendantsInstances = N
			E.FilterType = Enum.RaycastFilterType.Exclude
			E.RespectCanCollide = true
			Sg.conn = RunService.Heartbeat:Connect(function(C)
				if not flightState.flying then
					return
				end
				if Sg.locked then
					return
				end
				if not flightState.wallImpactEnabled then
					return
				end
				if not b or not b.Parent then
					return
				end
				local J = b.Velocity.Magnitude
				if J < 30 then
					return
				end
				local N = (os.clock() - flightState.lastBoostedTime) < 0.5
				if flightState.boostLevel < 1 and not N then
					return
				end
				local A = b.Velocity.Unit
				local o = math.max(2.5, (J * C) * 1.5)
				local t = workspace:Raycast(rootPart.Position, A * o, E)
				if not t then
					return
				end
				local L = t.Normal
				if math.abs(L.Y) > 0.7 and L.Y > 0 then
					return
				end
				if t.Instance ~= workspace.Terrain then
					if not t.Instance:IsA("BasePart") then
						return
					end
					if not t.Instance.CanCollide then
						return
					end
					if t.Instance.Transparency >= 0.95 then
						return
					end
				end
				if -A:Dot(L) < 0.25 then
					return
				end
				Sg.conn:Disconnect()
				Sg.conn = nil
				FlyController.triggerWallImpact(t.Instance, t.Position, t.Normal, J)
			end)
		end
		Kg = function()
			if Sg.conn then
				Sg.conn:Disconnect()
				Sg.conn = nil
			end
			Sg.locked = false
		end
		function runtime.isCrashDive(U)
			if not U or U.Magnitude < 1 then
				return false
			end
			return -U.Unit.Y
				>= math.cos(math.rad(flightState.crashDiveAngle or flightConfig.CRASH_DIVE_ANGLE_DEFAULT))
		end
		function runtime.crashWouldTrigger(U)
			if not flightState.crashEnabled or not runtime.isCrashDive(U) then
				return false
			end
			local C = (os.clock() - flightState.lastBoostedTime) < 0.5
			return flightState.boostLevel >= 1 or C or U.Magnitude >= flightConfig.CRASH_SPEED_THRESHOLD
		end
		function runtime.resetFlightExtras()
			runtime.flyT = 0
			runtime.baseVel = (b and b.Parent) and b.Velocity or Vector3.zero
			runtime.baseCF = nil
			runtime.hoverBlend, runtime.hoverPhase = 0, 0
			runtime.lean, runtime.camTurn, runtime.lastCamYaw = 0, 0, nil
			runtime.swayT, runtime.swayBlend = 0, 0
			runtime.spiralProgress, runtime.spiralDir = -1, 1
			runtime.nextSpiralAt = (os.clock() + flightConfig.SPIRAL_MIN_GAP)
				+ math.random() * (flightConfig.SPIRAL_MAX_GAP - flightConfig.SPIRAL_MIN_GAP)
			runtime.rollCooldownUntil = 0
			local U = { character }
			for C, J in ipairs(Players:GetPlayers()) do
				if J.Character then
					U[#U + 1] = J.Character
				end
			end
			local J = RaycastParams.new()
			J.FilterDescendantsInstances = U
			J.FilterType = Enum.RaycastFilterType.Exclude
			J.RespectCanCollide = true
			runtime.skimParams = J
		end
		function runtime.speedFluct()
			if not flightState.speedFluctuation then
				return 1
			end
			local U = runtime.flyT or 0
			return 1
				+ flightConfig.FLUCT_AMOUNT
				* ((0.55 * math.sin(U * 1.1) + 0.3 * math.sin(U * 2.7 + 1.3)) + 0.15 * math.sin(U * 5.3 + 2.1))
		end
		function runtime.flightVelocityExtras(C, J)
			local E = runtime.baseVel
			if E.Y < 0 and not runtime.crashWouldTrigger(E) then
				local C, J = FlyController.getFootY()
				if C and (J and runtime.skimParams) then
					local U = workspace:Raycast(
						Vector3.new(J.X, C + 0.5, J.Z),
						Vector3.new(0, -(flightConfig.SKIM_HEIGHT + 0.5), 0),
						runtime.skimParams
					)
					if U and U.Normal.Y > 0.45 then
						local J = U.Normal
						local N = E:Dot(J)
						if N < 0 then
							local U = E.Magnitude
							local C = E - J * N
							E = C.Magnitude > 0.5 and C.Unit * U or C
						end
						local A = C - U.Position.Y
						if A < flightConfig.SKIM_MIN_GAP then
							E = E + J * ((flightConfig.SKIM_MIN_GAP - A) * 12)
						end
						runtime.baseVel = E
					end
				end
			end
			local N = (not J and (flightState.hoverEnabled and flightState.boostLevel == 0)) and 1 or 0
			runtime.hoverBlend = runtime.hoverBlend + (N - runtime.hoverBlend) * math.min(C * 3, 1)
			local A = 0
			if runtime.hoverBlend > 0.001 then
				runtime.hoverPhase = runtime.hoverPhase + C * K
				A = (math.sin(runtime.hoverPhase) * S) * runtime.hoverBlend
			else
				runtime.hoverPhase = 0
			end
			return E + Vector3.new(0, A, 0)
		end
		function runtime.boostOrientation(U, C, J, E)
			local N = flightState.boostLevel > 0 and C
			local A = E.LookVector
			local o = math.atan2(-A.X, -A.Z)
			local t = 0
			if runtime.lastCamYaw and U > 0 then
				local C = o - runtime.lastCamYaw
				if C > math.pi then
					C = C - 2 * math.pi
				elseif C < -math.pi then
					C = C + 2 * math.pi
				end
				t = math.clamp((-C / U) / flightConfig.CAM_TURN_FULL_RATE, -1, 1)
			end
			runtime.lastCamYaw = o
			runtime.camTurn = runtime.camTurn + (t - runtime.camTurn) * math.min(U * 8, 1)
			local L = math.min(flightConfig.LEAN_SMOOTHING * U, 1)
			local X = 0
			if N then
				X = J
				if flightState.camBankEnabled then
					X = X + runtime.camTurn
				end
				X = math.clamp(X, -1, 1)
			end
			runtime.lean = runtime.lean + (X - runtime.lean) * L
			runtime.swayT = runtime.swayT + U
			runtime.swayBlend = runtime.swayBlend + ((N and 1 or 0) - runtime.swayBlend) * L
			local H = (math.sin(runtime.swayT * flightConfig.BOOST_SWAY_SPEED) * flightConfig.BOOST_SWAY_ROLL)
				* runtime.swayBlend
			local e = os.clock()
			local O = N and (not flightState.isCharging and not flightState.isFirstPerson)
			if runtime.spiralProgress < 0 then
				if not O then
					runtime.nextSpiralAt = math.max(runtime.nextSpiralAt, e + 2)
				elseif e >= runtime.rollCooldownUntil then
					local C = math.abs(runtime.lean)
					local J = 0
					if flightState.leanRollsEnabled and C > flightConfig.LEAN_ROLL_START then
						J = flightConfig.LEAN_ROLL_CHANCE
							* math.min((C - flightConfig.LEAN_ROLL_START) / (1 - flightConfig.LEAN_ROLL_START), 1)
					end
					if J > 0 and math.random() < 1 - (1 - J) ^ U then
						runtime.spiralProgress = 0
						runtime.spiralDir = runtime.lean > 0 and -1 or 1
					elseif flightState.spiralsEnabled and e >= runtime.nextSpiralAt then
						runtime.spiralProgress = 0
						runtime.spiralDir = (math.random() < 0.5) and -1 or 1
					end
				end
			else
				runtime.spiralProgress = runtime.spiralProgress + U / flightConfig.SPIRAL_DURATION
				if runtime.spiralProgress >= 1 then
					runtime.spiralProgress = -1
					runtime.rollCooldownUntil = e + flightConfig.ROLL_COOLDOWN
					runtime.nextSpiralAt = (e + flightConfig.SPIRAL_MIN_GAP)
						+ math.random() * (flightConfig.SPIRAL_MAX_GAP - flightConfig.SPIRAL_MIN_GAP)
				end
			end
			local P = 0
			if runtime.spiralProgress >= 0 then
				local U = runtime.spiralProgress
				P = ((runtime.spiralDir * math.pi) * 2) * ((U * U) * (3 - 2 * U))
			end
			return CFrame.Angles(0, -runtime.lean * flightConfig.BOOST_TURN_YAW, 0)
				* CFrame.Angles(0, 0, (-runtime.lean * flightConfig.BOOST_BANK_ROLL + H) + P)
		end
		function runtime.bodyShakeCF()
			if not b or not b.Parent then
				return CFrame.identity
			end
			local C = (
				math.rad(flightConfig.BODY_SHAKE_MAX)
					* math.clamp((b.Velocity.Magnitude - 100) / 500, 0, 1) ^ 1.5
			) * (flightState.bodyShake or 1)
			if C <= 0 then
				return CFrame.identity
			end
			local J = runtime.flyT or 0
			return CFrame.Angles(
				C * FlyController.noiseVal(J, 14, 11),
				(C * 0.6) * FlyController.noiseVal(J, 11, 37),
				C * FlyController.noiseVal(J, 17, 73)
			)
		end
		function runtime.landShake(C)
			if not C or C <= 2 then
				return
			end
			local J = math.clamp(
				C * flightConfig.LAND_SHAKE_PER_STUD,
				flightConfig.LAND_SHAKE_MIN,
				flightConfig.LAND_SHAKE_MAX
			) * flightState.boostShakeIntensity
			cameraShakeState.trauma = math.min(cameraShakeState.trauma + J, flightConfig.LAND_SHAKE_MAX)
			cameraShakeState.shakeUntil = (os.clock() + 0.4) + J * 0.8
			FlyController.startShakeLoop()
		end
		function runtime.watchTouchdown()
			if not rootPart or not humanoid then
				return
			end
			local U = rootPart.Position.Y
			local C = os.clock()
			local E
			E = RunService.Heartbeat:Connect(function()
				if
					runtime.killed
					or flightState.flying
					or not humanoid
					or not humanoid.Parent
					or humanoid.Health <= 0
					or not rootPart
					or not rootPart.Parent
					or os.clock() - C > 15
				then
					E:Disconnect()
					return
				end
				U = math.max(U, rootPart.Position.Y)
				if humanoid.FloorMaterial ~= Enum.Material.Air then
					E:Disconnect()
					runtime.landShake(U - rootPart.Position.Y)
				end
			end)
		end
		function FlyController.stopSubaruAura()
			local aura = runtime.subaruAura
			runtime.subaruAura = nil
			if not aura then
				return
			end
			if aura.highlight then
				pcall(function()
					aura.highlight:Destroy()
				end)
			end
			if aura.light then
				pcall(function()
					aura.light:Destroy()
				end)
			end
		end
		function FlyController.updateSubaruAura()
			local active = flightState.flying
				and flightState.vfxEnabled
				and FlyController.isSubaruBoostActive()
				and not runtime.killed
				and character
				and rootPart
				and rootPart.Parent
			if not active then
				FlyController.stopSubaruAura()
				FlyController.clearSubaruStairs()
				return
			end
	
			if runtime.subaruAura and runtime.subaruAura.character == character then
				return
			end
			FlyController.stopSubaruAura()
			FlyController.clearSubaruStairs()
	
			local highlight = Instance.new("Highlight")
			highlight.Name = "HPXSubaruFlightAura"
			highlight.Adornee = character
			highlight.FillColor = Color3.fromRGB(0, 255, 100)
			highlight.FillTransparency = 0.9
			highlight.OutlineColor = Color3.fromRGB(0, 255, 100)
			highlight.OutlineTransparency = 0.04
			highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			highlight.Parent = character
	
			local light = Instance.new("PointLight")
			light.Name = "HPXSubaruFlightAuraLight"
			light.Color = Color3.fromRGB(0, 255, 100)
			light.Brightness = 0.8
			light.Range = 7
			light.Shadows = false
			light.Parent = rootPart
	
			runtime.subaruAura = {
				character = character,
				highlight = highlight,
				light = light,
			}
		end
		function FlyController.clearSubaruStairs()
			local stairs = runtime.subaruStairs
			runtime.subaruStairs = nil
			if not stairs then
				return
			end
			for _, entry in ipairs(stairs) do
				if entry.aura then
					pcall(function() entry.aura:Destroy() end)
				end
				if entry.step then
					pcall(function() entry.step:Destroy() end)
				end
			end
		end
		function FlyController.updateSubaruStairs()
			if not flightState.flying
				or not flightState.vfxEnabled
				or not FlyController.isSubaruBoostActive()
				or not rootPart
				or not rootPart.Parent then
				FlyController.clearSubaruStairs()
				return
			end
	
			local leftFoot = character and character:FindFirstChild("LeftFoot")
			local rightFoot = character and character:FindFirstChild("RightFoot")
			local feetPosition
			if leftFoot and rightFoot and leftFoot:IsA("BasePart") and rightFoot:IsA("BasePart") then
				feetPosition = (leftFoot.Position + rightFoot.Position) * 0.5
			elseif leftFoot and leftFoot:IsA("BasePart") then
				feetPosition = leftFoot.Position
			elseif rightFoot and rightFoot:IsA("BasePart") then
				feetPosition = rightFoot.Position
			else
				local footOffset = (humanoid and humanoid.HipHeight or 2) + rootPart.Size.Y * 0.5 + 0.4
				feetPosition = rootPart.Position - Vector3.new(0, footOffset, 0)
			end
	
			local direction = runtime.baseVel or rootPart.AssemblyLinearVelocity
			if direction.Magnitude < 3 then
				direction = rootPart.CFrame.LookVector
			end
			local forward = Vector3.new(direction.X, 0, direction.Z)
			if forward.Magnitude < 0.1 then
				forward = Vector3.new(0, 0, -1)
			else
				forward = forward.Unit
			end
	
			local stepCount = 10
			local stepSpacing = 1.35
			local stepRise = 0.38
			local trackLength = stepCount * stepSpacing
			local travel = (runtime.flyT * (stepSpacing / 0.2)) % trackLength
			local stepBlack = Color3.fromRGB(8, 8, 12)
			local stepGreen = Color3.fromRGB(0, 255, 100)
			local stairs = runtime.subaruStairs
			if not stairs then
				stairs = {}
				runtime.subaruStairs = stairs
			end
	
			for index = 1, stepCount do
				local entry = stairs[index]
				if not entry or not entry.aura or not entry.step or not entry.aura.Parent or not entry.step.Parent then
					if entry then
						if entry.aura then entry.aura:Destroy() end
						if entry.step then entry.step:Destroy() end
					end
					local aura = Instance.new("Part")
					aura.Name = "HPXSubaruFlightStepAura"
					aura.Size = Vector3.new(2.3, 0.1, 1.35)
					aura.Anchored = true
					aura.CanCollide = false
					aura.CanTouch = false
					aura.CanQuery = false
					aura.CastShadow = false
					aura.Material = Enum.Material.Neon
					aura.Color = Color3.fromRGB(0, 255, 100)
					aura.Transparency = 0.12
					aura.Parent = workspace
	
					local step = Instance.new("Part")
					step.Name = "HPXSubaruFlightStep"
					step.Size = Vector3.new(2.1, 0.28, 1.15)
					step.Anchored = true
					step.CanCollide = false
					step.CanTouch = false
					step.CanQuery = false
					step.CastShadow = false
					step.Material = Enum.Material.SmoothPlastic
					step.Color = Color3.fromRGB(8, 8, 12)
					step.Transparency = 0.02
					step.Parent = workspace
	
					local outline = Instance.new("Highlight")
					outline.Name = "HPXSubaruFlightStepOutline"
					outline.Adornee = step
					outline.FillTransparency = 1
					outline.OutlineColor = Color3.fromRGB(0, 255, 100)
					outline.OutlineTransparency = 0.02
					outline.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					outline.Parent = step
	
					entry = { aura = aura, step = step, outline = outline }
					stairs[index] = entry
				end
				if not entry.outline or not entry.outline.Parent then
					entry.outline = entry.step:FindFirstChildOfClass("Highlight")
				end
	
				local distance = (((index - 1) * stepSpacing + travel) % trackLength) - (trackLength * 0.5)
				local height = (distance / stepSpacing) * stepRise
				local position = feetPosition + forward * distance + Vector3.new(0, height - 0.2, 0)
				local frame = CFrame.lookAt(position, position + forward)
				entry.aura.CFrame = frame * CFrame.new(0, -0.13, 0)
				entry.step.CFrame = frame * CFrame.new(0, 0.035, 0)
	
				local fade = math.clamp((math.abs(distance) - (trackLength * 0.5 - stepSpacing)) / stepSpacing, 0, 1)
				local greenFade = math.clamp((fade - 0.12) / 0.88, 0, 1)
				entry.aura.Transparency = 0.48 + fade * 0.52
				entry.step.Color = stepBlack:Lerp(stepGreen, greenFade)
				entry.step.Transparency = 0.02 + fade * 0.98
				if entry.outline and entry.outline.Parent then
					entry.outline.OutlineTransparency = 0.12 + fade * 0.88
				end
			end
	
			for index = #stairs, stepCount + 1, -1 do
				local entry = stairs[index]
				if entry then
					if entry.aura then entry.aura:Destroy() end
					if entry.step then entry.step:Destroy() end
				end
				stairs[index] = nil
			end
		end
		local gg = 0
		function FlyController.startFlightLoop()
			runtime.resetFlightExtras()
			local C = RunService.RenderStepped:Connect(function(C)
				if not flightState.flying or not rootPart or not rootPart.Parent then
					return
				end
				if not b or not I then
					return
				end
				runtime.flyT = runtime.flyT + C
				FlyController.updateSubaruAura()
				pcall(FlyController.updateSubaruFlightEffects)
				local J = workspace.CurrentCamera
				local E = J.CFrame
				local N, inputStrength = FlyController.getMovementInput(E)
				local A = N.Magnitude > 0.01
				if flightState.wasMoving and not A then
					if flightState.boostLevel > 0 then
						flightState.isCharging = false
						flightState.speedScale = 1
						FlyController.setBoost(0)
					elseif flightState.boostLevel == 0 then
						if not g.active or not g.active.IsPlaying then
							FlyController.playCurrentIdle()
						end
					end
				end
				flightState.wasMoving = A
				local o = Vector3.zero
				if A then
					o = E:VectorToWorldSpace(N.Unit) * FlyController.currentSpeed() * runtime.speedFluct() * inputStrength
				end
				local t = 5.5 - (flightState.driftAmount * 4.7)
				runtime.baseVel = runtime.baseVel:Lerp(o, math.min(C * t, 1))
				b.Velocity = runtime.flightVelocityExtras(C, A)
				FlyController.updateSubaruStairs()
				local L = 0
				if flightState.boostLevel == 0 and not flightState.isCharging then
					if N.Z > 0.01 then
						L = 2
					elseif math.abs(N.Z) <= 0.01 and math.abs(N.X) > 0.01 then
						L = math.sign(N.X)
					end
				end
				FlyController.updateTilt(L)
				local X = CFrame.lookAt(rootPart.Position, rootPart.Position + E.LookVector, E.UpVector)
				if flightState.boostLevel >= 3 then
					X = X * CFrame.Angles(math.rad(-15), 0, 0)
				end
				if g.lastTiltDir == -1 then
					X = X * CFrame.Angles(0, 0, math.rad(flightConfig.TILT_GYRO_ANGLE))
				elseif g.lastTiltDir == 1 then
					X = X * CFrame.Angles(0, 0, math.rad(-flightConfig.TILT_GYRO_ANGLE))
				elseif g.lastTiltDir == 2 then
					X = X * CFrame.Angles(math.rad(flightConfig.BACK_TILT_ANGLE), 0, 0)
				end
				X = X * runtime.boostOrientation(C, A, N.X, E)
				runtime.baseCF = ((runtime.baseCF or I.CFrame)):Lerp(X, math.min(C * 4.5, 1))
				I.CFrame = runtime.baseCF * runtime.bodyShakeCF()
				FlyController.updateFOV(C)
				FlyController.blockDefaultAnims()
			end)
			x[#x + 1] = C
		end
		function FlyController.spawnLandingEffect(U)
			if not flightState.vfxEnabled then
				return
			end
			local C = RaycastParams.new()
			C.FilterDescendantsInstances = { character }
			C.FilterType = Enum.RaycastFilterType.Exclude
			C.RespectCanCollide = true
			local J = workspace:Raycast(rootPart.Position, Vector3.new(0, -10, 0), C)
			if not J then
				return
			end
			local E = J.Position
			local A = J.Normal
			local o = A.Unit
			local t = math.abs(o:Dot(Vector3.new(1, 0, 0))) < 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 0, 1)
			local L = (o:Cross(t)).Unit
			local X = (L:Cross(o)).Unit
			local l = CFrame.fromMatrix(E, L, o, -X)
			local e = l * CFrame.Angles(0, 0, math.rad(90))
			local P = Instance.new("Part")
			P.Anchored = true
			P.CanCollide = false
			P.CanQuery = false
			P.CastShadow = false
			P.Shape = Enum.PartType.Cylinder
			P.Size = Vector3.new(0.25, 2, 2)
			P.CFrame = CFrame.new(E + o * 0.05) * (e - e.Position)
			P.Material = Enum.Material.Neon
			P.Color = Color3.fromRGB(220, 225, 235)
			P.Transparency = 0.1
			P.Parent = workspace
			local u = math.clamp(U / 20, 6, 20);
			(TweenService:Create(
				P,
				TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
				{ Size = Vector3.new(0.1, u, u), Transparency = 1 }
				)):Play()
			task.delay(0.55, function()
				pcall(function()
					P:Destroy()
				end)
			end)
		end
		function FlyController.doLanding(C)
			local E = FlyController.findGroundY()
			local N = E and (rootPart.Position.Y - E) or math.huge
			if not E or N > 50 then
				FlyController.destroyPhysics()
				humanoid.PlatformStand = false
				humanoid.AutoRotate = true
				FlyController.cleanupIdlePlayback()
				if C then
					C()
				end
				runtime.watchTouchdown()
				return
			end
			local A = {}
			for U, C in ipairs(character:GetDescendants()) do
				if C:IsA("BasePart") and C.CanCollide then
					A[#A + 1] = C
					pcall(function()
						C.CanCollide = false
					end)
				end
			end
			local function o()
				for U, C in ipairs(A) do
					pcall(function()
						if C.Parent then
							C.CanCollide = true
						end
					end)
				end
				A = {}
			end
			local t = nil
			if I then
				local U = I.CFrame.LookVector
				local C = Vector3.new(U.X, 0, U.Z)
				if C.Magnitude > 0.01 then
					t = CFrame.new(Vector3.zero, C.Unit)
				end
			end
			if not t then
				local U = rootPart.CFrame.LookVector
				local C = Vector3.new(U.X, 0, U.Z)
				if C.Magnitude < 0.01 then
					C = Vector3.new(0, 0, -1)
				end
				t = CFrame.new(Vector3.zero, C.Unit)
			end
			FlyController.destroyPhysics()
			humanoid.WalkSpeed = 0
			humanoid.JumpPower = 0
			humanoid.PlatformStand = true
			humanoid.AutoRotate = false
			local L = Instance.new("BodyVelocity")
			L.Name = "IFlyLandBV"
			L.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
			L.Velocity = Vector3.zero
			L.Parent = rootPart
			local X = Instance.new("BodyGyro")
			X.Name = "IFlyLandGyro"
			X.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
			X.P = 50000
			X.D = 1000
			X.CFrame = CFrame.new(rootPart.Position) * t
			X.Parent = rootPart
			local P = false
			local u = FlyController.getFootY() or rootPart.Position.Y - 3
			local D
			D = RunService.Heartbeat:Connect(function()
				if P then
					return
				end
				if not rootPart or not rootPart.Parent then
					D:Disconnect()
					o()
					return
				end
				X.CFrame = CFrame.new(rootPart.Position) * t
				local J = FlyController.getFootY() or rootPart.Position.Y - 3
				local N = math.max(J, u) + 1
				local A = FlyController.findGroundY(nil, N)
				if A then
					E = A
				end
				u = J
				local H = J
				local e = H - E
				if e <= flightConfig.LAND_FOOT_THRESHOLD then
					P = true
					D:Disconnect()
					o()
					local J = math.abs(L.Velocity.Y)
					local N = Vector3.new(rootPart.Position.X, E + (rootPart.Position.Y - H), rootPart.Position.Z)
					rootPart.CFrame = CFrame.new(N) * t
					rootPart.AssemblyLinearVelocity = Vector3.zero
					rootPart.AssemblyAngularVelocity = Vector3.zero
					L:Destroy()
					X:Destroy()
					FlyController.spawnLandingEffect(J)
					runtime.landShake((runtime.unflyTopY or rootPart.Position.Y) - rootPart.Position.Y)
					FlyController.cleanupIdlePlayback()
					if C then
						C()
					end
					return
				end
				local B
				if e > flightConfig.LAND_FAST_THRESHOLD then
					B = math.min(
						flightConfig.LAND_MAX_SPEED
							+ (e - flightConfig.LAND_FAST_THRESHOLD) * flightConfig.LAND_HEIGHT_SCALE,
						500
					)
				elseif e > flightConfig.LAND_SLOW_THRESHOLD then
					local U = (e - flightConfig.LAND_SLOW_THRESHOLD)
						/ (flightConfig.LAND_FAST_THRESHOLD - flightConfig.LAND_SLOW_THRESHOLD)
					B = flightConfig.LAND_SLOW_SPEED
						+ ((flightConfig.LAND_MAX_SPEED - flightConfig.LAND_SLOW_SPEED) * U) * U
				else
					B = flightConfig.LAND_SLOW_SPEED
				end
				L.Velocity = Vector3.new(0, -B, 0)
			end)
		end
		function FlyController.spawnGroundEffect()
			if not flightState.vfxEnabled then
				return
			end
			local U = RaycastParams.new()
			U.FilterDescendantsInstances = { character }
			U.FilterType = Enum.RaycastFilterType.Exclude
			local C = workspace:Raycast(rootPart.Position, Vector3.new(0, -50, 0), U)
			if not C then
				return
			end
			local J = C.Position
			local E = C.Normal
			local A = E.Unit
			local o = math.abs(A:Dot(Vector3.new(1, 0, 0))) < 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 0, 1)
			local t = (A:Cross(o)).Unit
			local L = (t:Cross(A)).Unit
			local X = CFrame.fromMatrix(J, t, A, -L)
			local l = X * CFrame.Angles(0, 0, math.rad(90))
			local function e(U, C, E, o, t, L, X)
				task.delay(X, function()
					local X = Instance.new("Part")
					X.Name = "IFlyRing"
					X.Anchored = true
					X.CanCollide = false
					X.CanQuery = false
					X.CastShadow = false
					X.Shape = Enum.PartType.Cylinder
					X.Size = Vector3.new(E, U, U)
					X.CFrame = CFrame.new(J + A * 0.05) * (l - l.Position)
					X.Material = Enum.Material.Neon
					X.Color = t
					X.Transparency = L
					X.Parent = workspace;
					(TweenService:Create(
						X,
						TweenInfo.new(o, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
						{ Size = Vector3.new(E * 0.3, C, C), Transparency = 1 }
						)):Play()
					task.delay(o + 0.05, function()
						pcall(function()
							X:Destroy()
						end)
					end)
				end)
			end
			e(4, 18, 0.28, 0.7, Color3.fromRGB(225, 230, 240), 0.15, 0)
			e(3, 12, 0.2, 0.55, Color3.fromRGB(210, 218, 235), 0.2, 0.07)
			e(2, 7, 0.14, 0.4, Color3.fromRGB(245, 248, 255), 0.1, 0.14)
			local P = Instance.new("Part")
			P.Name = "IFlyDisc"
			P.Anchored = true
			P.CanCollide = false
			P.CanQuery = false
			P.CastShadow = false
			P.Shape = Enum.PartType.Cylinder
			P.Size = Vector3.new(0.08, 3, 3)
			P.CFrame = CFrame.new(J + A * 0.03) * (l - l.Position)
			P.Material = Enum.Material.Neon
			P.Color = Color3.fromRGB(240, 243, 250)
			P.Transparency = 0.3
			P.Parent = workspace;
			(TweenService:Create(
				P,
				TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
				{ Size = Vector3.new(0.05, 10, 10), Transparency = 1 }
				)):Play()
			task.delay(0.3, function()
				pcall(function()
					P:Destroy()
				end)
			end)
			local u = 12
			local D = 1.2
			for C = 1, u, 1 do
				local A = ((C / u) * math.pi) * 2
				local o = math.cos(A) * D
				local t = math.sin(A) * D
				local L = Vector3.new(J.X + o, J.Y + 3, J.Z + t)
				local X = workspace:Raycast(L, Vector3.new(0, -8, 0), U)
				local l = X and X.Position.Y or J.Y
				local H = X and X.Normal or E
				local e = Instance.new("Part")
				e.Name = "IFlyShard"
				e.Anchored = false
				e.CanCollide = false
				e.CanQuery = false
				e.CastShadow = false
				local O = (C % 3 == 0)
				e.Size = O
					and Vector3.new(
						math.random(8, 16) / 100,
						math.random(25, 55) / 100,
						math.random(8, 16) / 100
					)
					or Vector3.new(
						math.random(12, 28) / 100,
						math.random(10, 20) / 100,
						math.random(12, 28) / 100
					)
				local P = H.Unit
				local B = math.abs(P:Dot(Vector3.new(1, 0, 0))) < 0.9 and Vector3.new(1, 0, 0)
					or Vector3.new(0, 0, 1)
				local Z = (P:Cross(B)).Unit
				local F = (Z:Cross(P)).Unit
				local v = CFrame.Angles(
					math.rad(math.random(-25, 25)),
					math.rad(math.random(0, 360)),
					math.rad(math.random(-25, 25))
				)
				e.CFrame = CFrame.fromMatrix(Vector3.new(J.X + o, l, J.Z + t), Z, P, -F) * v
				if X and X.Instance then
					local U = X.Instance
					if U:IsA("BasePart") then
						e.Material = U.Material
						local C, J, E = U.Color.R, U.Color.G, U.Color.B
						e.Color = Color3.new(math.min(C * 1.15, 1), math.min(J * 1.15, 1), math.min(E * 1.15, 1))
					else
						e.Material = Enum.Material.SmoothPlastic
						e.Color = Color3.fromRGB(170, 175, 185)
					end
				else
					e.Material = Enum.Material.SmoothPlastic
					e.Color = Color3.fromRGB(170, 175, 185)
				end
				e.Parent = workspace
				local q = (Vector3.new(o, 0, t)).Unit
				local h = O and math.random(8, 16) or math.random(4, 10)
				e.AssemblyLinearVelocity = q * math.random(6, 16) + Vector3.new(0, h, 0)
				e.AssemblyAngularVelocity =
					Vector3.new(math.random(-10, 10), math.random(-10, 10), math.random(-10, 10))
				task.spawn(function()
					task.wait(math.random(20, 45) / 100)
					if not e or not e.Parent then
						return
					end
					(TweenService:Create(e, TweenInfo.new(0.4, Enum.EasingStyle.Linear), { Transparency = 1 })):Play()
					task.wait(0.45)
					pcall(function()
						e:Destroy()
					end)
				end)
			end
			local B = Instance.new("Part")
			B.Anchored = true
			B.CanCollide = false
			B.CanQuery = false
			B.CastShadow = false
			B.Size = Vector3.new(1, 1, 1)
			B.CFrame = CFrame.new(J + E * 0.3)
			B.Transparency = 1
			B.Parent = workspace
			local Z = Instance.new("ParticleEmitter")
			Z.Texture = "rbxasset://textures/particles/smoke_main.dds"
			Z.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(220, 220, 225)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
			})
			Z.LightEmission = 0.6
			Z.LightInfluence = 0.3
			Z.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 2), NumberSequenceKeypoint.new(1, 0) })
			Z.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.1),
				NumberSequenceKeypoint.new(0.5, 0.5),
				NumberSequenceKeypoint.new(1, 1),
			})
			Z.Speed = NumberRange.new(4, 12)
			Z.SpreadAngle = Vector2.new(55, 55)
			Z.Lifetime = NumberRange.new(0.5, 1.1)
			Z.Rate = 0
			Z.RotSpeed = NumberRange.new(-90, 90)
			Z.Rotation = NumberRange.new(0, 360)
			Z.Parent = B
			Z:Emit(30)
			task.delay(1.5, function()
				pcall(function()
					B:Destroy()
				end)
			end)
		end
		local Rg = 0.9
		function FlyController.doTakeoff(C)
			if runtime.killed then return end
			if not isMainFlyButtonEnabled() then
				flightState.takingOff = false
				FlyController.exitFirstPerson()
				return
			end
			flightState.transitioning = true
			humanoid.WalkSpeed = 0
			humanoid.JumpPower = 0
			humanoid.PlatformStand = true
			humanoid.AutoRotate = false
			FlyController.blockHumanoidStates()
			movementKeys.F = 0
			movementKeys.B = 0
			movementKeys.L = 0
			movementKeys.R = 0
			movementKeys.U = 0
			movementKeys.D = 0
			FlyController.zeroVelocity()
			local E = F[s] or F.Homelander
			local A, o = rootPart.Position.X, rootPart.Position.Z
			local t, L, X = rootPart.CFrame:ToEulerAnglesYXZ()
			local l = Instance.new("BodyPosition")
			l.Name = "IFlyTakeoffPin"
			l.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
			l.Position = rootPart.Position
			l.P = 50000
			l.D = 1000
			l.Parent = rootPart
			local H = Instance.new("BodyGyro")
			H.Name = "IFlyTakeoffRotPin"
			H.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
			H.P = 50000
			H.D = 1000
			H.CFrame = CFrame.Angles(0, L, 0)
			H.Parent = rootPart
			local P = math.max(E.LiftStart - 0.1, 0)
			task.delay(P, function()
				if rootPart and rootPart.Parent then
					FlyController.spawnGroundEffect()
				end
			end)
			task.delay(P, function()
				if not flightState.sfxEnabled then
					return
				end
				local C = FlyController.makeSoundLocal("rbxassetid://91992256988574", false, 0)
				C:Play();
				(TweenService:Create(
					C,
					TweenInfo.new(0.12, Enum.EasingStyle.Linear),
					{ Volume = FlyController.sfxVol(0.45) }
					)):Play()
				task.delay(0.8, function()
					pcall(function()
						(TweenService:Create(
							C,
							TweenInfo.new(2, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
							{ Volume = 0 }
							)):Play()
						task.delay(2.1, function()
							pcall(function()
								C:Stop()
								C:Destroy()
							end)
						end)
					end)
				end)
			end)
			local u = FlyController.loadAnim(E.AnimationId)
			u.Looped = false
			u.Priority = Enum.AnimationPriority.Action4
			u:Play(Cg, 1, 1)
			local D = rootPart.Position.Y
			local B = D + 7
			local Z = 0
			local v = math.max(E.LiftEnd - E.LiftStart, 0.05)
			local q = false
			local h = false
			task.delay(E.LiftStart, function()
				q = true
			end)
			local W = rootPart.Position
			local c = RunService.Heartbeat:Connect(function(C)
				if not rootPart or not rootPart.Parent then
					return
				end
				W = rootPart.Position
				if q then
					Z = math.min(Z + C, v)
					local J = Z / v
					local N = 1 - (1 - J) ^ 3
					local t = D + (B - D) * N
					l.Position = Vector3.new(A, t, o)
					if E.BlendToIdle and not h then
						h = true
						flightState.flying = true
						FlyController.fadeOutAndDestroy(u, v)
						FlyController.playCurrentIdle()
					end
				else
					l.Position = Vector3.new(A, W.Y, o)
				end
			end)
			task.wait(E.LiftEnd)
			c:Disconnect()
			l:Destroy()
			H:Destroy()
			if not E.BlendToIdle then
				FlyController.fadeOutAndDestroy(u, Rg)
			end
			local f, d, y = rootPart.CFrame:ToEulerAnglesYXZ()
			rootPart.CFrame = CFrame.new(W) * CFrame.Angles(0, d, 0)
			flightState.transitioning = false
			if C then
				C(E.BlendToIdle)
			end
		end
		function FlyController.activateFlight(C)
			if runtime.killed then return end
			if not isMainFlyButtonEnabled() then
				flightState.flying = false
				flightState.takingOff = false
				flightState.transitioning = false
				FlyController.cleanupIdlePlayback()
				FlyController.exitFirstPerson()
				FlyController.restoreHumanoidStates()
				humanoid.PlatformStand = false
				humanoid.AutoRotate = true
				humanoid.WalkSpeed = 16
				humanoid.JumpPower = 50
				return
			end
			flightState.flying = true
			FlyController.updateGear5Aura()
			flightState.takingOff = false
			FlyController.updateBoostLevel(0)
			flightState.speedScale = 1
			flightState.wasMoving = false
			flightState.isCharging = false
			flightState.currentFOV = flightConfig.FOV_BASE
			flightState.idlePendingRefly = false
			if rg and rg.refreshIdlesList then
				pcall(function()
					rg.refreshIdlesList(false)
				end)
			end
			movementKeys.F = 0
			movementKeys.B = 0
			movementKeys.L = 0
			movementKeys.R = 0
			movementKeys.U = 0
			movementKeys.D = 0
			humanoid.PlatformStand = true
			humanoid.AutoRotate = false
			FlyController.blockHumanoidStates()
			FlyController.createPhysics()
			workspace.CurrentCamera.FieldOfView = flightConfig.FOV_BASE
			if C == "skip" then
			elseif C == "airborne" then
				FlyController.playCurrentIdle(1.25)
			elseif C == "takeoff" then
				FlyController.playCurrentIdle(Rg)
			else
				FlyController.playCurrentIdle()
			end
			FlyController.startFlightLoop()
			FlyController.startSpeedLinesLoop()
			FlyController.startShakeLoop()
			FlyController.startFpShakeLoop()
			FlyController.startCrashWatcher()
			FlyController.startWallImpactWatcher()
			FlyController.startMotionBlurLoop()
			FlyController.startSoundLoop()
			runtime.startFootTracker()
			if flightState.fpWanted and not flightState.isFirstPerson then
				FlyController.enterFirstPerson()
			end
		end
		function FlyController.startFlight()
			if not isMainFlyButtonEnabled() then
				return
			end
			if flightState.flying or flightState.transitioning then
				return
			end
			if zg.locked or Sg.locked then
				FlyController.notify("Can't Fly", "Recovering from impact\226\128\166", yg, "error", 1.5)
				return
			end
			if not flightState.takeoffsEnabled then
				FlyController.activateFlight()
				return
			end
			local C = FlyController.findGroundY(true)
			local J = FlyController.getFootY(true)
			local E = (not C) or (J and (J - C) > 4)
			if E then
				FlyController.activateFlight("airborne")
			else
				flightState.takingOff = true
				if flightState.fpWanted and not flightState.isFirstPerson then
					FlyController.enterFirstPerson()
				end
				task.spawn(function()
					FlyController.doTakeoff(function(C)
						FlyController.activateFlight(C and "skip" or "takeoff")
					end)
				end)
			end
		end
		function FlyController.stopFlight()
			if not flightState.flying or flightState.transitioning then
				return
			end
			if flightState.boostLevel > 0 and startup.enabled then
				return
			end
			flightState.flying = false
			FlyController.stopGear5Aura()
			FlyController.stopSubaruAura()
			FlyController.clearSubaruStairs()
			flightState.transitioning = true
			FlyController.updateBoostLevel(0)
			flightState.speedScale = 1
			flightState.wasMoving = false
			flightState.isCharging = false
			flightState.idlePendingRefly = false
			if rg and rg.refreshIdlesList then
				pcall(function()
					rg.refreshIdlesList(false)
				end)
			end
			movementKeys.F = 0
			movementKeys.B = 0
			movementKeys.L = 0
			movementKeys.R = 0
			movementKeys.U = 0
			movementKeys.D = 0
			FlyController.clearTilt()
			for U = #x, 1, -1 do
				pcall(function()
					x[U]:Disconnect()
				end)
				table.remove(x, U)
			end
			if flightState.isFirstPerson then
				FlyController.exitFirstPerson()
			end
			if b then
				b.Velocity = Vector3.zero
			end
			if I then
				I.MaxTorque = Vector3.zero
			end
			FlyController.stopSpeedLines()
			FlyController.stopShake()
			FlyController.stopFpShakeLoop()
			FlyController.stopMotionBlur()
			FlyController.stopSounds()
			FlyController.destroyFlash()
			FlyController.stopCrashWatcher()
			Kg()
			runtime.unflyTopY = rootPart.Position.Y
			local function C()
				humanoid.WalkSpeed = 16
				humanoid.JumpPower = 50
				humanoid.PlatformStand = false
				humanoid.AutoRotate = true
				FlyController.restoreHumanoidStates()
				FlyController.resetFOV(0.8)
				flightState.transitioning = false
				runtime.stopFootTracker()
			end
			if flightState.smoothLandingsEnabled then
				FlyController.doLanding(C)
			else
				FlyController.destroyPhysics()
				FlyController.cleanupIdlePlayback()
				C()
				runtime.watchTouchdown()
			end
		end
		local hpxFlyOwner = "Fly"
		if type(_G.HPX_Atalhos) ~= "table" then
			_G.HPX_Atalhos = {}
		end
		local hpxShortcutMap = _G.HPX_Atalhos
		local function isPanelFlyKeyValid(keyCode)
			if not keyCode or keyCode == Enum.KeyCode.Unknown then
				return false
			end
			local name = keyCode.Name
			if #name ~= 1 then
				return false
			end
			local byte = string.byte(name)
			return (byte >= 48 and byte <= 57) or (byte >= 65 and byte <= 90)
		end
		function runtime.canUsePanelFlyKey(keyCode)
			if not keyCode then
				return true
			end
			if not isPanelFlyKeyValid(keyCode) then
				return false
			end
			if keyCode == flightConfig.KEY_MENU then
				return false
			end
			if keyCode == startup.key then
				return false
			end
			local owner = hpxShortcutMap[keyCode.Name]
			return not owner or owner == hpxFlyOwner
		end
		local function updatePanelFlyKeyText()
			if rg.buttons and rg.buttons.fly then
				rg.buttons.fly.Text = FlyController.prettyKeyName(flightConfig.KEY_TOGGLE)
			end
		end
		function runtime.syncPanelFlyKey()
			local keyCode = flightConfig.KEY_TOGGLE
			if keyCode and not runtime.canUsePanelFlyKey(keyCode) then
				keyCode = nil
				flightConfig.KEY_TOGGLE = nil
				savedSettings.binds.fly = "Unbound"
				FlyController.persistSettings()
			end
			local previousKey = runtime.panelRegisteredFlyKey
			if previousKey and hpxShortcutMap[previousKey.Name] == hpxFlyOwner then
				hpxShortcutMap[previousKey.Name] = nil
			end
			runtime.panelRegisteredFlyKey = nil
			if keyCode then
				hpxShortcutMap[keyCode.Name] = hpxFlyOwner
				runtime.panelRegisteredFlyKey = keyCode
			end
			updatePanelFlyKeyText()
			return true
		end
		local function startFlyServices()
			if runtime.flyServicesStarted or runtime.killed then
				return
			end
			runtime.flyServicesStarted = true
			task.spawn(FlyController.cacheSelectedAnimations)
			task.spawn(FlyController.cacheAllAnimations)
			task.spawn(FlyController.cacheAllSounds)
			task.spawn(function()
				task.wait(10)
				while not runtime.killed and runtime.hpxFlyEnabled do
					if runtime.checkForUpdate() then
						break
					end
					task.wait(300)
				end
			end)
			task.delay(60, function()
				if runtime.killed or not runtime.hpxFlyEnabled then
					return
				end
				if runtime.guiOpenedOnce or runtime.guiHintShown then
					return
				end
				if runtime.getGuiHintCount() >= runtime.GUI_HINT_MAX_COUNT then
					return
				end
				runtime.guiHintShown = true
				runtime.incrementGuiHintCount()
				pcall(function()
					FlyController.notify(
						"HPX Fly",
						"Nao consegue abrir o painel? Toque nesta notificacao ou pressione "
							.. (FlyController.prettyKeyName(flightConfig.KEY_MENU) .. " para abri-lo."),
						Yg,
						"info",
						8,
						"flying",
						function()
							if not runtime.killed then
								Vg()
							end
						end
					)
				end)
			end)
		end
		local function setPanelFlyEnabled(enabled)
			if runtime.killed then
				return
			end
			runtime.hpxFlyEnabled = enabled == true
			if runtime.panelFlyButton and runtime.panelFlyButton.Parent then
				pcall(function()
					runtime.panelFlyButton.BackgroundColor3 = runtime.hpxFlyEnabled
						and Color3.fromRGB(0, 170, 0)
						or runtime.panelFlyOriginalColor
				end)
			end
			if runtime.hpxFlyEnabled then
				startFlyServices()
				pcall(function()
					FlyController.notify(
						"HPX Fly",
						"Script ativado. Tecla de voo: " .. FlyController.prettyKeyName(flightConfig.KEY_TOGGLE)
							.. ". Ajustes e animacoes: " .. FlyController.prettyKeyName(flightConfig.KEY_MENU) .. ".",
						Yg,
						"success",
						4
					)
				end)
			else
				if flightState.transitioning then
					task.spawn(function()
						while flightState.transitioning and not runtime.killed and not runtime.hpxFlyEnabled do
							task.wait()
						end
						if not runtime.killed and not runtime.hpxFlyEnabled and flightState.flying then
							FlyController.stopFlight()
						end
					end)
				elseif flightState.flying then
					FlyController.stopFlight()
				end
			end
		end
		local function findPanelFlyButton()
			if activationButton and activationButton.Parent then
				return activationButton
			end
			local ownButton
			pcall(function()
				if script and script.Parent and script.Parent:IsA("GuiButton") then
					ownButton = script.Parent
				end
			end)
			if ownButton then
				return ownButton
			end
			local roots = {}
			pcall(function()
				local current = script
				while current do
					if current:IsA("GuiButton") then
						local name = string.lower(current.Name)
						if name == "voarbutton" or name == "flybutton" or name == "voar" or name == "fly" then
							table.insert(roots, current.Parent or current)
							break
						end
					end
					current = current.Parent
				end
			end)
			pcall(function()
				local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
				if playerGui then
					table.insert(roots, playerGui)
				end
			end)
			pcall(function()
				if type(gethui) == "function" then
					table.insert(roots, gethui())
				end
			end)
			pcall(function()
				table.insert(roots, game:GetService("CoreGui"))
			end)
			local function findNamedButton(root)
				local bestButton, bestScore
				local descendants = {}
				if root:IsA("GuiButton") then
					table.insert(descendants, root)
				end
				pcall(function()
					for _, descendant in ipairs(root:GetDescendants()) do
						table.insert(descendants, descendant)
					end
				end)
				for _, candidate in ipairs(descendants) do
					if candidate:IsA("GuiButton") then
						local name = string.lower(candidate.Name)
						local label = ""
						if candidate:IsA("TextButton") then
							label = string.lower(candidate.Text)
						end
						local score
						if name == "voarbutton" or (name:find("voar", 1, true) and name:find("button", 1, true)) then
							score = 1
						elseif name == "flybutton" or (name:find("fly", 1, true) and name:find("button", 1, true)) then
							score = 2
						elseif name == "voar" or label:find("voar", 1, true) then
							score = 3
						elseif name == "fly" or label:find("fly", 1, true) then
							score = 4
						end
						if score and (not bestScore or score < bestScore) then
							bestButton, bestScore = candidate, score
						end
					end
				end
				return bestButton
			end
			-- Search the main HPX panel first so similarly named controls in other GUIs
			-- cannot be mistaken for its flight button.
			for _, root in ipairs(roots) do
				local mainFrame
				pcall(function()
					if root.Name == "mainFrame" then
						mainFrame = root
					else
						mainFrame = root:FindFirstChild("mainFrame", true)
					end
				end)
				if mainFrame then
					local candidate = findNamedButton(mainFrame)
					if candidate then
						return candidate
					end
				end
			end
			for _, root in ipairs(roots) do
				local candidate = findNamedButton(root)
				if candidate then
					return candidate
				end
			end
			return nil
		end
		local function findHpxMainFrame()
			local current = runtime.panelFlyButton or findPanelFlyButton()
			while current do
				if current.Name == "mainFrame" and current:IsA("GuiObject") then
					return current
				end
				current = current.Parent
			end
			local roots = {}
			pcall(function()
				local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
				if playerGui then
					table.insert(roots, playerGui)
				end
			end)
			pcall(function()
				if type(gethui) == "function" then
					table.insert(roots, gethui())
				end
			end)
			pcall(function()
				table.insert(roots, game:GetService("CoreGui"))
			end)
			for _, root in ipairs(roots) do
				local frame
				pcall(function()
					frame = root:FindFirstChild("mainFrame", true)
				end)
				if frame and frame:IsA("GuiObject") then
					return frame
				end
			end
			return nil
		end
		function runtime.toggleHpxMainPanel()
			local frame = runtime.hpxMainFrame
			if not frame or not frame.Parent then
				frame = findHpxMainFrame()
				runtime.hpxMainFrame = frame
			end
			if not frame then
				return false
			end
			local screenGui = frame:FindFirstAncestorOfClass("ScreenGui")
			if screenGui and not screenGui.Enabled then
				screenGui.Enabled = true
				frame.Visible = true
			else
				frame.Visible = not frame.Visible
			end
			return true
		end
		function runtime.attachPanelFlyControls()
			local button = findPanelFlyButton()
			if not button then return false end
			runtime.panelFlyButton = button
			runtime.panelFlyOriginalColor = startup.originalColor
			runtime.syncPanelFlyKey()
			return true
		end
		function runtime.toggleFlight()
			if not isMainFlyButtonEnabled() or startup.capturing or rg.capturing
				or os.clock() < rg.inputLockUntil or UserInputService:GetFocusedTextBox() then
				return
			end
			if flightState.flying then
				FlyController.stopFlight()
			else
				FlyController.startFlight()
			end
		end
		if startup.cancelled or not activationButton.Parent then return end
		runtime.inputBegan = UserInputService.InputBegan:Connect(function(C, J)
			local mainButtonEnabled = isMainFlyButtonEnabled()
			if not mainButtonEnabled
				or startup.capturing or UserInputService:GetFocusedTextBox() then
				return
			end
			if runtime.handleMenuInput(C) then
				return
			end
			if J then
				return
			end
			if rg.capturing then
				return
			end
			if os.clock() < rg.inputLockUntil then
				return
			end
			local E = C.KeyCode
			if E == Enum.KeyCode.Unknown then
				return
			end
			if E == flightConfig.KEY_TOGGLE then
				if runtime.panelRegisteredFlyKey ~= E
					or hpxShortcutMap[E.Name] ~= hpxFlyOwner then
					return
				end
				runtime.toggleFlight()
				return
			elseif E == flightConfig.KEY_BOOST then
				FlyController.cycleBoost()
			elseif E == flightConfig.KEY_FORWARD then
				movementKeys.F = -1
			elseif E == flightConfig.KEY_BACK then
				movementKeys.B = 1
			elseif E == flightConfig.KEY_LEFT then
				movementKeys.L = -1
			elseif E == flightConfig.KEY_RIGHT then
				movementKeys.R = 1
			elseif E == flightConfig.KEY_UP then
				movementKeys.U = 1
			elseif E == flightConfig.KEY_DOWN then
				movementKeys.D = -1
			elseif flightState.quickTogglesEnabled and E == flightConfig.KEY_QUICK_CRASH then
				flightState.crashEnabled = not flightState.crashEnabled
				FlyController.persistSettings()
				if rg.crashToggleHandle then
					rg.crashToggleHandle.set(flightState.crashEnabled)
				end
				FlyController.notify(
					"Aterrissagens de impacto",
					flightState.crashEnabled and "Ativadas" or "Desativadas",
					hg,
					"info",
					1.5
				)
			elseif flightState.quickTogglesEnabled and E == flightConfig.KEY_QUICK_WALL then
				flightState.wallImpactEnabled = not flightState.wallImpactEnabled
				FlyController.persistSettings()
				if rg.wallToggleHandle then
					rg.wallToggleHandle.set(flightState.wallImpactEnabled)
				end
				FlyController.notify(
					"Impactos na parede",
					flightState.wallImpactEnabled and "Ativados" or "Desativados",
					hg,
					"info",
					1.5
				)
			elseif flightState.quickTogglesEnabled and E == flightConfig.KEY_QUICK_FP then
				flightState.fpWanted = not flightState.fpWanted
				if flightState.fpWanted then
					if flightState.flying then
						FlyController.enterFirstPerson()
					else
						FlyController.notify(
							"Primeira pessoa",
							"Funciona apenas durante o voo e sera ativada assim que voce decolar.",
							Yg,
							"info",
							3
						)
					end
				else
					FlyController.exitFirstPerson()
				end
			end
		end)
		runtime.inputEnded = UserInputService.InputEnded:Connect(function(U)
			if runtime.killed then
				return
			end
			-- Always release movement, even when a menu or text box consumed key-up.
			local J = U.KeyCode
			if J == Enum.KeyCode.Unknown then
				return
			end
			if J == flightConfig.KEY_FORWARD then
				movementKeys.F = 0
			elseif J == flightConfig.KEY_BACK then
				movementKeys.B = 0
			elseif J == flightConfig.KEY_LEFT then
				movementKeys.L = 0
			elseif J == flightConfig.KEY_RIGHT then
				movementKeys.R = 0
			elseif J == flightConfig.KEY_UP then
				movementKeys.U = 0
			elseif J == flightConfig.KEY_DOWN then
				movementKeys.D = 0
			end
		end)
		function FlyController.onDied()
			if runtime.killed then
				return
			end
			if flightState.isDead then
				return
			end
			flightState.isDead = true
			if xg then
				xg:Disconnect()
				xg = nil
			end
			flightState.flying = false
			FlyController.stopGear5Aura()
			FlyController.stopSubaruAura()
			FlyController.clearSubaruStairs()
			flightState.transitioning = false
			flightState.isCharging = false
			FlyController.updateBoostLevel(0)
			flightState.speedScale = 1
			movementKeys.F = 0
			movementKeys.B = 0
			movementKeys.L = 0
			movementKeys.R = 0
			movementKeys.U = 0
			movementKeys.D = 0
			for U = #x, 1, -1 do
				pcall(function()
					x[U]:Disconnect()
				end)
				table.remove(x, U)
			end
			local C = flightState.isFirstPerson
			if firstPersonState.conn then
				firstPersonState.conn:Disconnect()
				firstPersonState.conn = nil
			end
			if firstPersonState.mouseConn then
				firstPersonState.mouseConn:Disconnect()
				firstPersonState.mouseConn = nil
			end
			if firstPersonState.enforceConn then
				firstPersonState.enforceConn:Disconnect()
				firstPersonState.enforceConn = nil
			end
			flightState.isFirstPerson = false
			if C then
				pcall(function()
					FlyController.tweenOutOfFirstPerson(function()
						pcall(function()
							local U = workspace.CurrentCamera
							U.CameraType = firstPersonState.savedCameraType or Enum.CameraType.Custom
							U.CameraSubject = firstPersonState.savedCameraSubject or humanoid
						end)
					end)
				end)
			end
			FlyController.destroyPhysics()
			FlyController.stopSpeedLines()
			FlyController.stopShake()
			FlyController.stopFpShakeLoop()
			FlyController.stopMotionBlur()
			FlyController.stopSounds()
			FlyController.stopCrashWatcher()
			Kg()
			runtime.stopFootTracker()
			zg.locked = false
			Sg.locked = false
			for U, C in ipairs(bg) do
				pcall(function()
					C.Enabled = true
				end)
			end
			bg = {}
			for U, C in ipairs(Ig) do
				pcall(function()
					C.part.CanCollide = C.wasCanCollide
				end)
			end
			Ig = {}
			FlyController.cleanupIdlePlayback()
			FlyController.destroyFlash()
			FlyController.restoreCharacterParts()
			pcall(function()
				workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
				workspace.CurrentCamera.FieldOfView = flightConfig.FOV_BASE
			end)
			flightState.currentFOV = flightConfig.FOV_BASE
		end
		function FlyController.connectDeath()
			humanoid.Died:Connect(FlyController.onDied)
		end
		FlyController.connectDeath()
		runtime.charAdded = localPlayer.CharacterAdded:Connect(function(C)
			if runtime.killed then
				return
			end
			if firstPersonState.conn then
				firstPersonState.conn:Disconnect()
				firstPersonState.conn = nil
			end
			if firstPersonState.mouseConn then
				firstPersonState.mouseConn:Disconnect()
				firstPersonState.mouseConn = nil
			end
			if firstPersonState.enforceConn then
				firstPersonState.enforceConn:Disconnect()
				firstPersonState.enforceConn = nil
			end
			FlyController.stopGear5Aura()
			FlyController.stopSubaruAura()
			FlyController.clearSubaruStairs()
			cameraShakeState.shakeUntil = 0
			flightState.isFirstPerson = false
			FlyController.restoreCharacterParts()
			pcall(function()
				workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
			end)
			character = C
			humanoid = C:WaitForChild("Humanoid")
			rootPart = C:WaitForChild("HumanoidRootPart")
			animator = humanoid:WaitForChild("Animator")
			pcall(function()
				workspace.CurrentCamera.CameraSubject = humanoid
				workspace.CurrentCamera.FieldOfView = flightConfig.FOV_BASE
			end)
			flightState.flying = false
			flightState.transitioning = false
			FlyController.updateBoostLevel(0)
			flightState.speedScale = 1
			flightState.wasMoving = false
			flightState.isCharging = false
			flightState.currentFOV = flightConfig.FOV_BASE
			flightState.isFirstPerson = false
			flightState.isDead = false
			flightState.fpYaw = 0
			flightState.fpPitch = 0
			g.active = nil
			g.replicated = nil
			g.lastTiltDir = 0
			runtime.replicatedIdleAnimInstance = nil
			firstPersonState.conn = nil
			firstPersonState.mouseConn = nil
			firstPersonState.hidden = {}
			Sg.locked = false
			zg.locked = false
			bg = {}
			Ig = {}
			if xg then
				xg:Disconnect()
				xg = nil
			end
			FlyController.stopSpeedLines()
			FlyController.stopShake()
			FlyController.stopFpShakeLoop()
			FlyController.stopMotionBlur()
			FlyController.stopSounds()
			FlyController.destroyFlash()
			FlyController.stopCrashWatcher()
			Kg()
			runtime.stopFootTracker()
			for U, C in ipairs(x) do
				pcall(function()
					C:Disconnect()
				end)
			end
			x = {}
			FlyController.destroyPhysics()
			FlyController.connectDeath()
		end)
		runtime.destroyGuis = function()
			local U = {}
			pcall(function()
				if gethui then
					table.insert(U, gethui())
				end
			end)
			pcall(function()
				table.insert(U, game:GetService("CoreGui"))
			end)
			pcall(function()
				local C = localPlayer:FindFirstChildOfClass("PlayerGui")
				if C then
					table.insert(U, C)
				end
			end)
			local C = {
				IFlyMenu = true,
				IFlyNotify = true,
				IFlyFlash = true,
				IFlyAnnouncement = true,
			}
			for U, J in ipairs(U) do
				pcall(function()
					for U, J in ipairs(J:GetChildren()) do
						if C[J.Name] then
							J:Destroy()
						end
					end
				end)
			end
		end
		runtime.cleanup = function()
			if runtime.killed then
				return
			end
			runtime.killed = true
			FlyController.stopGear5Aura()
			FlyController.stopSubaruAura()
			FlyController.clearSubaruStairs()
			runtime.guiOpen = false
			runtime.hpxCapturingFlyKey = false
			pcall(function()
				if runtime.panelFlyCaptureConnection then
					runtime.panelFlyCaptureConnection:Disconnect()
					runtime.panelFlyCaptureConnection = nil
				end
				local keyCode = runtime.panelRegisteredFlyKey
				if keyCode and hpxShortcutMap[keyCode.Name] == hpxFlyOwner then
					hpxShortcutMap[keyCode.Name] = nil
				end
				if runtime.panelFlyButton and runtime.panelFlyButton.Parent then
					runtime.panelFlyButton.BackgroundColor3 = runtime.panelFlyOriginalColor
				end
			end)
			flightState.flying = false
			flightState.transitioning = false
			flightState.isFirstPerson = false
			for U, C in ipairs({ "inputBegan", "inputEnded", "charAdded", "panelFlyKeyInputConnection", "panelFlyClickConnection" }) do
				pcall(function()
					if runtime[C] then
						runtime[C]:Disconnect()
					end
				end)
			end
			pcall(function()
				if firstPersonState.conn then
					firstPersonState.conn:Disconnect()
					firstPersonState.conn = nil
				end
			end)
			pcall(function()
				if firstPersonState.mouseConn then
					firstPersonState.mouseConn:Disconnect()
					firstPersonState.mouseConn = nil
				end
			end)
			pcall(function()
				if firstPersonState.enforceConn then
					firstPersonState.enforceConn:Disconnect()
					firstPersonState.enforceConn = nil
				end
			end)
			pcall(FlyController.stopShake)
			pcall(FlyController.stopFpShakeLoop)
			pcall(FlyController.stopSpeedLines)
			pcall(FlyController.stopMotionBlur)
			pcall(FlyController.stopSounds)
			pcall(FlyController.stopCrashWatcher)
			pcall(Kg)
			pcall(runtime.stopFootTracker)
			pcall(function()
				if runtime.footTrackerPart then
					runtime.footTrackerPart:Destroy()
					runtime.footTrackerPart = nil
				end
			end)
			pcall(FlyController.cleanupIdlePlayback)
			pcall(function()
				if runtime.replicatedIdleAnimInstance then
					runtime.replicatedIdleAnimInstance:Destroy()
					runtime.replicatedIdleAnimInstance = nil
				end
			end)
			pcall(function()
				if xg then
					xg:Disconnect()
					xg = nil
				end
			end)
			pcall(FlyController.removeRagdoll)
			for U = #x, 1, -1 do
				pcall(function()
					x[U]:Disconnect()
				end)
				table.remove(x, U)
			end
			pcall(FlyController.destroyPhysics)
			pcall(FlyController.destroyFlash)
			pcall(FlyController.restoreCharacterParts)
			pcall(function()
				if character then
					for U, C in ipairs(character:GetDescendants()) do
						if C:IsA("BasePart") then
							pcall(function()
								C.CanCollide = true
							end)
						end
					end
				end
			end)
			pcall(function()
				if humanoid and humanoid.Parent then
					humanoid.WalkSpeed = 16
					humanoid.JumpPower = 50
					humanoid.PlatformStand = false
					humanoid.AutoRotate = true
				end
			end)
			pcall(FlyController.restoreHumanoidStates)
			pcall(function()
				local U = workspace.CurrentCamera
				U.CameraType = Enum.CameraType.Custom
				U.FieldOfView = flightConfig.FOV_BASE
				if humanoid and humanoid.Parent then
					U.CameraSubject = humanoid
				end
			end)
			runtime.destroyGuis()
			pcall(function()
				local U = (getgenv and getgenv()) or _G
				if U.INVINCIBLE_FLY_CLEANUP == runtime.cleanup then
					U.INVINCIBLE_FLY_RUNNING = false
					U.INVINCIBLE_FLY_CLEANUP = nil
					U.INVINCIBLE_FLY_OPEN_PANEL = nil
					U.AlreadyRunningInvincibleFly = nil
				end
			end)
		end
		pcall(function()
			local C = (getgenv and getgenv()) or _G
			if type(C.INVINCIBLE_FLY_CLEANUP) == "function" then
				local ok, message = pcall(C.INVINCIBLE_FLY_CLEANUP)
				if not ok then
					warn("[Hpxfly] Falha ao encerrar a instancia anterior: " .. tostring(message))
				end
			end
			C.INVINCIBLE_FLY_CLEANUP = runtime.cleanup
			C.INVINCIBLE_FLY_OPEN_PANEL = runtime.openPanel
			C.AlreadyRunningInvincibleFly = function()
				pcall(function()
					FlyController.notify("HPX Fly", "O painel ja esta em execucao.", yg, "error", 3)
				end)
			end
			C.INVINCIBLE_FLY_RUNNING = true
		end)
		local attached, message = pcall(runtime.attachPanelFlyControls)
		if not attached or not message then
			runtime.cleanup()
			error("[Hpxfly] Falha ao conectar o botao Voar: " .. tostring(message))
		end
		startup.canBindKey = function(key)
			if key == flightConfig.KEY_TOGGLE or key == flightConfig.KEY_MENU then return false end
			for _, name in ipairs(i) do
				if flightConfig[name] == key then return false end
			end
			for _, bind in ipairs(n) do
				if flightConfig[bind.cfg] == key then return false end
			end
			return true
		end
		startup.onKeyChanged = FlyController.persistSettings
		startup.applyEnabled = setPanelFlyEnabled
		setPanelFlyEnabled(startup.enabled)
		startup.toggleFlight = runtime.toggleFlight
		startup.toggleFlyMenu = runtime.toggleFlyMenu
		startup.cycleMobileBoost = function()
			if isMainFlyButtonEnabled() then
				FlyController.cycleBoost(3)
			end
		end
		return runtime.cleanup
	end
	
	-- Only this small click listener runs when the HPX panel opens.
	local environment = (getgenv and getgenv()) or _G
	local previousStartup = environment.INVINCIBLE_FLY_BOOTSTRAP
	if type(previousStartup) == "table" and type(previousStartup.cancel) == "function" then
		previousStartup.cancel()
	end
	if type(environment.INVINCIBLE_FLY_CLEANUP) == "function" then
		local ok, message = pcall(environment.INVINCIBLE_FLY_CLEANUP)
		if not ok then
			warn("[Hpxfly] Falha ao encerrar a instancia anterior: " .. tostring(message))
		end
	end
	environment.INVINCIBLE_FLY_RUNNING = false
	
	local startup = { cancelled = false, loading = false, enabled = false, connections = {} }
	environment.INVINCIBLE_FLY_BOOTSTRAP = startup
	function startup.cancel()
		startup.cancelled = true
		startup.enabled = false
		if startup.setFlyKeyGate then
			startup.setFlyKeyGate(true)
		end
		if startup.activationButton and startup.activationButton.Parent then
			pcall(function()
				startup.activationButton:SetAttribute("HPXFlyEnabled", false)
			end)
		end
		for _, connection in ipairs(startup.connections) do
			connection:Disconnect()
		end
		startup.connections = {}
		if startup.key and _G.HPX_Atalhos and _G.HPX_Atalhos[startup.key.Name] == "FlyEnabled" then
			_G.HPX_Atalhos[startup.key.Name] = nil
		end
		if startup.cleanup then
			startup.cleanup()
			startup.cleanup = nil
		end
		if startup.cleanupMobile then
			pcall(startup.cleanupMobile)
			startup.cleanupMobile = nil
		end
		if environment.INVINCIBLE_FLY_BOOTSTRAP == startup then
			environment.INVINCIBLE_FLY_BOOTSTRAP = nil
		end
	end
	
	local function isFlyActivationButton(candidate)
		if not candidate or not candidate:IsA("GuiButton") then
			return false
		end
		local name = string.lower(candidate.Name):gsub("%s+", "")
		if name == "voarbutton" or name == "flybutton" or name == "voar" or name == "fly" then
			return true
		end
		local label = candidate:IsA("TextButton") and candidate.Text or ""
		if label == "" then
			local textLabel = candidate:FindFirstChildWhichIsA("TextLabel", true)
			label = textLabel and textLabel.Text or ""
		end
		label = string.lower(label):gsub("%s+", "")
		return label == "voar" or label == "fly"
	end
	
	local function findActivationButton()
		if script and isFlyActivationButton(script.Parent) then
			return script.Parent
		end
		local roots = {}
		local player = game:GetService("Players").LocalPlayer
		if player then
			local playerGui = player:FindFirstChildOfClass("PlayerGui")
			if playerGui then
				table.insert(roots, playerGui)
			end
		end
		pcall(function()
			if type(gethui) == "function" then
				table.insert(roots, gethui())
			end
			table.insert(roots, game:GetService("CoreGui"))
		end)
		-- Prefer a button with an explicit fly name over a label match.
		for _, root in ipairs(roots) do
			for _, candidate in ipairs(root:GetDescendants()) do
				local name = string.lower(candidate.Name)
				if candidate:IsA("GuiButton") and (name == "voarbutton" or name == "flybutton") then
					return candidate
				end
			end
		end
		for _, root in ipairs(roots) do
			for _, candidate in ipairs(root:GetDescendants()) do
				if isFlyActivationButton(candidate) then
					return candidate
				end
			end
		end
	end
	
	local function bindActivationButton(button)
		local inputService = game:GetService("UserInputService")
		local contextActionService = game:GetService("ContextActionService")
		local localPlayer = game:GetService("Players").LocalPlayer
		if not localPlayer then
			warn("[Hpxfly] LocalPlayer ainda nao esta disponivel; botoes mobile nao foram criados")
			return
		end
		local flyKeyGateName = "HPX_FlyDisabled_FKey"
		local flyKeyGateBound = false
		_G.HPX_Atalhos = _G.HPX_Atalhos or {}
		local shortcuts = _G.HPX_Atalhos
		startup.activationButton = button
		pcall(function()
			button.Active = true
			button.Selectable = true
		end)
		pcall(function()
			button:SetAttribute("HPXFlyEnabled", false)
		end)
		startup.originalColor = button.BackgroundColor3
		local keyButton
		for _, candidate in ipairs(button:GetDescendants()) do
			local name = string.lower(candidate.Name)
			if (candidate:IsA("TextBox") or candidate:IsA("TextButton"))
				and (name == "keybutton" or name == "key" or name == "tecla" or name == "atalho") then
				keyButton = candidate
				break
			end
		end
		if not keyButton and button.Parent then
			for _, candidate in ipairs(button.Parent:GetChildren()) do
				local name = string.lower(candidate.Name)
				if (candidate:IsA("TextBox") or candidate:IsA("TextButton"))
					and (name == "atalhoflybutton" or name == "atalhovoarbutton" or name == "atalhovoobutton") then
					keyButton = candidate
					break
				end
			end
		end
		local function connect(signal, callback)
			table.insert(startup.connections, signal:Connect(callback))
		end
		local function setFlyKeyGate(blocked)
			if blocked then
				if flyKeyGateBound then return end
				contextActionService:BindActionAtPriority(
					flyKeyGateName,
					function()
						return Enum.ContextActionResult.Sink
					end,
					false,
					10000,
					Enum.KeyCode.F
				)
				flyKeyGateBound = true
			else
				contextActionService:UnbindAction(flyKeyGateName)
				flyKeyGateBound = false
			end
		end
		startup.setFlyKeyGate = setFlyKeyGate
		local mobileGui
		local function updateButton()
			if button.Parent then
				setFlyKeyGate(not startup.enabled)
				button:SetAttribute("HPXFlyEnabled", startup.enabled == true)
				button.BackgroundColor3 = startup.enabled and Color3.fromRGB(0, 170, 0) or startup.originalColor
			end
			if mobileGui and mobileGui.Parent then
				-- Os controles extras so aparecem quando o botao principal fica verde
				-- e o dispositivo esta usando entrada de toque, como o atalho do menu.
				mobileGui.Enabled = startup.enabled == true and isTouchInput(inputService)
			end
		end
		local updatingText = false
		local function setText(text)
			if not keyButton or not keyButton.Parent then return end
			updatingText = true
			keyButton.Text = text
			updatingText = false
		end
		local function updateKeyText()
			setText(startup.key and startup.key.Name or "-")
		end
		local function keyFromText(text)
			local name = string.upper(text or "")
			if not name:match("^[A-Z0-9]$") then return nil end
			local ok, key = pcall(function() return Enum.KeyCode[name] end)
			return ok and key or nil
		end
		local defaultReserved = { F = true, M = true, W = true, A = true, S = true, D = true,
			Q = true, C = true, Y = true, V = true }
		local notice = 0
		local function defineKey(key)
			if not key or keyFromText(key.Name) ~= key then return end
			local available = startup.canBindKey and startup.canBindKey(key)
			if not startup.canBindKey then available = not defaultReserved[key.Name] end
			local owner = shortcuts[key.Name]
			notice = notice + 1
			startup.capturing = false
			startup.suppressedKey = key
			if not available or (owner and owner ~= "FlyEnabled") then
				setText("USADA")
				local currentNotice = notice
				task.delay(1.2, function()
					if not startup.cancelled and notice == currentNotice then updateKeyText() end
				end)
			else
				if startup.key and shortcuts[startup.key.Name] == "FlyEnabled" then
					shortcuts[startup.key.Name] = nil
				end
				startup.key = key
				shortcuts[key.Name] = "FlyEnabled"
				updateKeyText()
				if startup.onKeyChanged then startup.onKeyChanged() end
			end
			if keyButton and keyButton:IsA("TextBox") and keyButton:IsFocused() then
				keyButton:ReleaseFocus()
			end
		end
		local pendingMobileActions = {}
		local function runMobileAction(name)
			if startup.cancelled or not startup.enabled then return end
			local action = startup[name]
			if action then
				action()
			elseif startup.loading then
				pendingMobileActions[name] = not pendingMobileActions[name]
			end
		end
		local function toggle(source)
			if startup.cancelled then
				return
			end
			startup.enabled = not startup.enabled
			if not startup.enabled then table.clear(pendingMobileActions) end
			updateButton()
			if startup.applyEnabled then
				startup.applyEnabled(startup.enabled)
				return
			end
			if startup.loading or not startup.enabled then
				return
			end
			startup.loading = true
			task.defer(function()
				if startup.cancelled or not button.Parent or not startup.enabled then
					startup.loading = false
					return
				end
				local ok, result = xpcall(function()
					return initializeFly(button, startup)
				end, debug.traceback)
				startup.loading = false
				if startup.cancelled then
					if ok and type(result) == "function" then result() end
					return
				end
				if ok and result then
					startup.cleanup = type(result) == "function" and result or nil
					local pendingFlight = pendingMobileActions.toggleFlight
					local pendingMenu = pendingMobileActions.toggleFlyMenu
					table.clear(pendingMobileActions)
					if pendingFlight then task.defer(runMobileAction, "toggleFlight") end
					if pendingMenu then task.defer(runMobileAction, "toggleFlyMenu") end
				else
					table.clear(pendingMobileActions)
					startup.enabled = false
					updateButton()
					if not ok then
						warn("[Hpxfly] Nao foi possivel iniciar o voo:\n" .. tostring(result))
					end
				end
			end)
		end
		local function destroyOldMobileGui()
			local roots = {}
			local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
			if playerGui then
				table.insert(roots, playerGui)
			end
			pcall(function()
				if type(gethui) == "function" then
					table.insert(roots, gethui())
				end
			end)
			pcall(function()
				table.insert(roots, game:GetService("CoreGui"))
			end)
			for _, root in ipairs(roots) do
				pcall(function()
					local old = root:FindFirstChild("HPXFlyMobileControls")
					if old then
						old:Destroy()
					end
				end)
			end
		end
		local function makeMobileButton(parent, name, imageId)
			local control = Instance.new("TextButton")
			control.Name = name
			control.AnchorPoint = Vector2.new(0.5, 0.5)
			control.Size = UDim2.fromScale(0, 0)
			control.BackgroundColor3 = Color3.fromRGB(10, 15, 30)
			control.BorderSizePixel = 0
			control.AutoButtonColor = false
			control.Active = true
			control.Text = ""
			control.Parent = parent
			local corner = Instance.new("UICorner")
			corner.CornerRadius = UDim.new(0.5, 0)
			corner.Parent = control
			for index, layer in ipairs({ { 8, 0.94 }, { 4, 0.78 } }) do
				local glow = Instance.new("UIStroke")
				glow.Name = "BrilhoAzul" .. index
				glow.Color = Color3.fromRGB(25, 65, 190)
				glow.Thickness = layer[1]
				glow.Transparency = layer[2]
				glow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				glow.Parent = control
			end
			local stroke = Instance.new("UIStroke")
			stroke.Name = "BordaNeon"
			stroke.Color = Color3.fromRGB(25, 65, 190)
			stroke.Thickness = 2
			stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			stroke.Parent = control
	
			local badge = Instance.new("Frame")
			badge.Name = "FundoDoIcone"
			badge.AnchorPoint = Vector2.new(0.5, 0.5)
			badge.Position = UDim2.fromScale(0.5, 0.5)
			badge.Size = UDim2.fromScale(0.72, 0.72)
			badge.BackgroundColor3 = Color3.fromRGB(134, 159, 205)
			badge.BorderSizePixel = 0
			badge.Parent = control
			local badgeCorner = Instance.new("UICorner")
			badgeCorner.CornerRadius = UDim.new(0.5, 0)
			badgeCorner.Parent = badge
	
			if imageId then
				local icon = Instance.new("ImageLabel")
				icon.Name = "Icone"
				icon.AnchorPoint = Vector2.new(0.5, 0.5)
				icon.Position = UDim2.fromScale(0.5, 0.5)
				icon.Size = UDim2.fromScale(0.78, 0.78)
				icon.BackgroundTransparency = 1
				icon.Image = imageId
				icon.ScaleType = Enum.ScaleType.Fit
				icon.Parent = badge
			end
			return control, badge, stroke
		end
		local function setupMobileControls()
			destroyOldMobileGui()
			local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
				or localPlayer:WaitForChild("PlayerGui", 10)
			if not playerGui then
				warn("[Hpxfly] PlayerGui nao encontrado; botoes mobile nao foram criados")
				return
			end
			if startup.cancelled or not button.Parent then return end
			mobileGui = Instance.new("ScreenGui")
			mobileGui.Name = "HPXFlyMobileControls"
			mobileGui.DisplayOrder = 10000
			mobileGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
			mobileGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
			mobileGui.ClipToDeviceSafeArea = true
			mobileGui.ResetOnSpawn = false
			mobileGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			mobileGui.Enabled = false
			local jumpConnections = {}
			startup.cleanupMobile = function()
				for _, connection in ipairs(jumpConnections) do connection:Disconnect() end
				startup.onBoostLevelChanged = nil
				if mobileGui then
					mobileGui:Destroy()
					mobileGui = nil
				end
			end
			local parented = pcall(function()
				mobileGui.Parent = playerGui
			end)
			if not parented or not mobileGui.Parent then
				local fallback
				pcall(function()
					if type(gethui) == "function" then
						fallback = gethui()
					end
				end)
				fallback = fallback or game:GetService("CoreGui")
				parented = pcall(function()
					mobileGui.Parent = fallback
				end)
			end
			if not parented or not mobileGui.Parent then
				mobileGui:Destroy()
				mobileGui = nil
				return
			end
			local bounds = Instance.new("Frame")
			bounds.Name = "LimitesDaTela"
			bounds.BackgroundTransparency = 1
			bounds.Size = UDim2.fromScale(1, 1)
			bounds.Active = false
			bounds.Parent = mobileGui
	
			local hudEditing = false
			local editRevision = 0
			local jumpButton
			local shortcutLayouts = {}
			local function jumpLayout(slot, size, diameter)
				local compactScreen = math.min(size.X, size.Y) <= 500
				local fallbackSize = compactScreen and 70 or 120
				local jumpSize = Vector2.new(fallbackSize, fallbackSize)
				local jumpCenter = Vector2.new(
					size.X - fallbackSize + 10,
					size.Y - fallbackSize * 0.5 - (compactScreen and 20 or fallbackSize * 0.75)
				)
				if jumpButton and jumpButton.AbsoluteSize.X > 0 and jumpButton.AbsoluteSize.Y > 0 then
					jumpSize = jumpButton.AbsoluteSize
					jumpCenter = jumpButton.AbsolutePosition - bounds.AbsolutePosition + jumpSize * 0.5
				end
				local gap = 10
				local step = diameter + gap
				local top = jumpCenter.Y - (jumpSize.Y + diameter) * 0.5 - gap
				local side = (jumpSize.X + diameter) * 0.5 + gap
				local flyX = jumpCenter.X + step * 0.35
				if slot == "gear" then
					return Vector2.new(flyX - step, top)
				elseif slot == "fly" then
					return Vector2.new(flyX, top)
				elseif slot == "boost" then
					return Vector2.new(jumpCenter.X - side, jumpCenter.Y)
				end
				local right = jumpCenter.X + side
				if right + diameter * 0.5 + 8 <= size.X then
					return Vector2.new(right, jumpCenter.Y)
				end
				return Vector2.new(flyX, top - step)
			end
			local function layoutShortcuts()
				for _, layout in ipairs(shortcutLayouts) do layout() end
			end
			local function refreshJumpButton()
				if not mobileGui or not mobileGui.Parent then return end
				local touchGui = playerGui:FindFirstChild("TouchGui")
				local candidate = touchGui and touchGui:FindFirstChild("JumpButton", true)
				if not candidate then
					local touchFrame = playerGui:FindFirstChild("TouchControlFrame", true)
					candidate = touchFrame and touchFrame:FindFirstChild("JumpButton", true)
				end
				if candidate and not candidate:IsA("GuiButton") then candidate = nil end
				if candidate ~= jumpButton then
					for _, connection in ipairs(jumpConnections) do connection:Disconnect() end
					table.clear(jumpConnections)
					jumpButton = candidate
					if jumpButton then
						table.insert(jumpConnections, jumpButton:GetPropertyChangedSignal("AbsolutePosition"):Connect(layoutShortcuts))
						table.insert(jumpConnections, jumpButton:GetPropertyChangedSignal("AbsoluteSize"):Connect(layoutShortcuts))
					end
				end
				layoutShortcuts()
			end
	
			local function bindDraggableButton(control, slot, action)
				local gestures = setmetatable({}, { __mode = "k" })
				local pointer
				local diameter = 0
				local customized = false
				local function finishPointer(canceled)
					if not pointer then return end
					local gesture = gestures[pointer]
					gesture.canceled = canceled or pointer.UserInputState == Enum.UserInputState.Cancel
					pointer = nil
				end
				local function moveTo(center, size)
					local shortSide = math.min(size.X, size.Y)
					if shortSide <= 0 or shortSide < diameter then return end
					local edge = math.min(8, (shortSide - diameter) * 0.5) + diameter * 0.5
					control.Position = UDim2.fromScale(
						math.clamp(center.X, edge, size.X - edge) / size.X,
						math.clamp(center.Y, edge, size.Y - edge) / size.Y
					)
				end
				local function positionInPixels(size)
					return Vector2.new(control.Position.X.Scale * size.X, control.Position.Y.Scale * size.Y)
				end
				local function fitShortcut()
					if not control.Parent then return end
					finishPointer(true)
					local size = bounds.AbsoluteSize
					local shortSide = math.min(size.X, size.Y)
					if shortSide <= 0 then return end
					diameter = math.min(shortSide, math.clamp(shortSide * 0.09, 36, 48))
					control.Size = UDim2.fromScale(diameter / size.X, diameter / size.Y)
					local center = customized and positionInPixels(size) or jumpLayout(slot, size, diameter)
					moveTo(center, size)
				end
				local function updateDrag(input)
					local gesture = gestures[pointer]
					local delta = Vector2.new(input.Position.X, input.Position.Y) - gesture.start
					if not gesture.dragged and delta.Magnitude < math.max(8, diameter * 0.22) then return end
					gesture.dragged = true
					if hudEditing and gesture.editRevision == editRevision then
						customized = true
						moveTo(gesture.center + delta, bounds.AbsoluteSize)
					end
				end
				connect(control.InputBegan, function(input)
					if not mobileGui.Enabled or diameter == 0 then return end
					if input.UserInputType ~= Enum.UserInputType.Touch
						and input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
					if pointer and (pointer.UserInputState == Enum.UserInputState.End
						or pointer.UserInputState == Enum.UserInputState.Cancel) then
						finishPointer(false)
					end
					if pointer == input then return end
					if pointer then
						gestures[input] = { canceled = true }
						return
					end
					pointer = input
					gestures[input] = {
						start = Vector2.new(input.Position.X, input.Position.Y),
						center = positionInPixels(bounds.AbsoluteSize),
						editRevision = editRevision,
					}
				end)
				connect(inputService.InputChanged, function(input)
					if not pointer then return end
					local mouseDrag = pointer.UserInputType == Enum.UserInputType.MouseButton1
						and input.UserInputType == Enum.UserInputType.MouseMovement
					if input == pointer or mouseDrag then updateDrag(input) end
				end)
				connect(inputService.InputEnded, function(input)
					if not pointer then return end
					local mouseRelease = pointer.UserInputType == Enum.UserInputType.MouseButton1
						and input.UserInputType == Enum.UserInputType.MouseButton1
					if input ~= pointer and not mouseRelease then return end
					if mouseRelease then gestures[input] = gestures[pointer] end
					if input.UserInputType == Enum.UserInputType.Touch
						and input.UserInputState ~= Enum.UserInputState.Cancel then
						updateDrag(input)
					end
					finishPointer(input.UserInputState == Enum.UserInputState.Cancel)
				end)
				connect(inputService.WindowFocusReleased, function() finishPointer(true) end)
				connect(mobileGui:GetPropertyChangedSignal("Enabled"), function()
					if mobileGui.Enabled then
						fitShortcut()
					else
						finishPointer(true)
					end
				end)
				connect(control.Activated, function(input)
					if not mobileGui.Enabled then return end
					if input and input.UserInputState == Enum.UserInputState.Cancel then return end
					local gesture = input and gestures[input]
					if pointer and input and input ~= pointer then return end
					if gesture and (gesture.dragged or gesture.canceled or gesture.activated) then return end
					if gesture then gesture.activated = true end
					if not hudEditing or slot == "lock" then action() end
				end)
				table.insert(shortcutLayouts, fitShortcut)
			end
	
			local fly, _, flyBorder = makeMobileButton(bounds, "FlyButton", "rbxassetid://75673737775696")
			local config, _, configBorder = makeMobileButton(bounds, "ConfigButton", "rbxassetid://133788644718440")
			local boost, boostBadge, boostBorder = makeMobileButton(bounds, "BoostButton")
			local lock, lockBadge, lockBorder = makeMobileButton(bounds, "LockButton")
	
			local boostLabel = Instance.new("TextLabel")
			boostLabel.Name = "Nivel"
			boostLabel.BackgroundTransparency = 1
			boostLabel.Size = UDim2.fromScale(1, 1)
			boostLabel.Font = Enum.Font.GothamBold
			boostLabel.TextScaled = true
			boostLabel.TextColor3 = Color3.fromRGB(10, 15, 30)
			boostLabel.Parent = boostBadge
			startup.onBoostLevelChanged = function(level)
				boostLabel.Text = "B" .. tostring(level)
			end
			startup.onBoostLevelChanged(0)
	
			local ink = Color3.fromRGB(10, 15, 30)
			local shackle = Instance.new("Frame")
			shackle.Name = "Arco"
			shackle.AnchorPoint = Vector2.new(0.5, 0.5)
			shackle.Size = UDim2.fromScale(0.36, 0.43)
			shackle.BackgroundTransparency = 1
			shackle.Parent = lockBadge
			local arcCorner = Instance.new("UICorner")
			arcCorner.CornerRadius = UDim.new(0.5, 0)
			arcCorner.Parent = shackle
			local arcStroke = Instance.new("UIStroke")
			arcStroke.Color = ink
			arcStroke.Thickness = 2
			arcStroke.Parent = shackle
			local lockBody = Instance.new("Frame")
			lockBody.Name = "Corpo"
			lockBody.AnchorPoint = Vector2.new(0.5, 0.5)
			lockBody.Position = UDim2.fromScale(0.5, 0.64)
			lockBody.Size = UDim2.fromScale(0.59, 0.38)
			lockBody.BackgroundColor3 = ink
			lockBody.BorderSizePixel = 0
			lockBody.ZIndex = shackle.ZIndex + 1
			lockBody.Parent = lockBadge
			local bodyCorner = Instance.new("UICorner")
			bodyCorner.CornerRadius = UDim.new(0.25, 0)
			bodyCorner.Parent = lockBody
			local function updateLock()
				local accent = hudEditing and Color3.fromRGB(250, 181, 77) or Color3.fromRGB(25, 65, 190)
				for _, border in ipairs({flyBorder, configBorder, boostBorder, lockBorder}) do
					border.Color = accent
				end
				lockBadge.BackgroundColor3 = hudEditing and accent or Color3.fromRGB(134, 159, 205)
				shackle.Position = hudEditing and UDim2.fromScale(0.63, 0.32) or UDim2.fromScale(0.5, 0.41)
				shackle.Rotation = hudEditing and 24 or 0
				lock:SetAttribute("EditandoHUD", hudEditing)
			end
			updateLock()
			bindDraggableButton(fly, "fly", function() runMobileAction("toggleFlight") end)
			bindDraggableButton(config, "gear", function() runMobileAction("toggleFlyMenu") end)
			bindDraggableButton(boost, "boost", function()
				if startup.cycleMobileBoost then startup.cycleMobileBoost() end
			end)
			bindDraggableButton(lock, "lock", function()
				hudEditing = not hudEditing
				editRevision = editRevision + 1
				updateLock()
			end)
	
			connect(bounds:GetPropertyChangedSignal("AbsoluteSize"), layoutShortcuts)
			connect(bounds:GetPropertyChangedSignal("AbsolutePosition"), layoutShortcuts)
			connect(playerGui.DescendantAdded, function(child)
				if child.Name == "JumpButton" or child.Name == "TouchGui" then refreshJumpButton() end
			end)
			connect(playerGui.DescendantRemoving, function(child)
				if child == jumpButton then task.defer(refreshJumpButton) end
			end)
			refreshJumpButton()
			task.defer(refreshJumpButton)
			connect(inputService:GetPropertyChangedSignal("TouchEnabled"), updateButton)
			connect(inputService:GetPropertyChangedSignal("KeyboardEnabled"), updateButton)
			connect(inputService:GetPropertyChangedSignal("PreferredInput"), updateButton)
			print("[Hpxfly] HUD mobile criado: Voar, Config, Boost e Cadeado")
			updateButton()
		end
		local mobileOk, mobileError = pcall(setupMobileControls)
		if not mobileOk then
			warn("[Hpxfly] Falha nos botoes mobile: " .. tostring(mobileError))
		end
		local lastButtonToggle = 0
		local function handleFlyButtonInput()
			if startup.capturing or os.clock() - lastButtonToggle < 0.25 then
				return
			end
			lastButtonToggle = os.clock()
			toggle("clique no botao Voar")
		end
		connect(button.Activated, handleFlyButtonInput)
		connect(button.InputBegan, function(input)
			if input.UserInputType == Enum.UserInputType.Touch then
				handleFlyButtonInput()
			end
		end)
		if keyButton then
			connect(keyButton.InputBegan, function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1
					or input.UserInputType == Enum.UserInputType.Touch then
					startup.keyPress = true
				end
			end)
			if keyButton:IsA("TextBox") then
				keyButton.TextEditable = true
				keyButton.ClearTextOnFocus = false
				connect(keyButton.Focused, function()
					startup.capturing = true
					setText("")
				end)
				connect(keyButton:GetPropertyChangedSignal("Text"), function()
					if updatingText or not startup.capturing then return end
					local key = keyFromText((keyButton.Text or ""):sub(1, 1))
					if key then defineKey(key) else setText("") end
				end)
				connect(keyButton.FocusLost, function()
					startup.capturing = false
					if keyButton.Text ~= "USADA" then updateKeyText() end
				end)
			else
				connect(keyButton.MouseButton1Click, function()
					startup.capturing = true
					setText("...")
				end)
			end
		end
		connect(inputService.InputBegan, function(input, processed)
			if startup.cancelled or input.UserInputType ~= Enum.UserInputType.Keyboard then return end
			if startup.capturing then
				if input.KeyCode == Enum.KeyCode.Escape then
					startup.capturing = false
					updateKeyText()
					if keyButton:IsA("TextBox") and keyButton:IsFocused() then keyButton:ReleaseFocus() end
				else
					defineKey(keyFromText(input.KeyCode.Name))
				end
				return
			end
			if processed or inputService:GetFocusedTextBox() or startup.suppressedKey == input.KeyCode then return end
			if startup.key and input.KeyCode == startup.key and shortcuts[startup.key.Name] == "FlyEnabled" then
				toggle("atalho " .. input.KeyCode.Name)
			end
		end)
		connect(inputService.InputEnded, function(input)
			if input.KeyCode == startup.suppressedKey then startup.suppressedKey = nil end
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				task.defer(function() startup.keyPress = false end)
			end
		end)
		updateButton()
		updateKeyText()
	end
	
	local activationButton = findActivationButton()
	if activationButton then
		bindActivationButton(activationButton)
	else
		task.spawn(function()
			while not startup.cancelled do
				local button = findActivationButton()
				if button then
					bindActivationButton(button)
					return
				end
				task.wait(0.25)
			end
		end)
	end
	
end
local function BVYHU_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.movi.ScrollingFrame.EmotesButton.emotes
    local script = Instance.new("LocalScript")
    script.Name = "emotes"
    script.Parent = Converted["_EmotesButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local button = script.Parent
	local Players = game:GetService("Players")
	local UIS = game:GetService("UserInputService")
	local AvatarEditorService = game:GetService("AvatarEditorService")
	local HttpService = game:GetService("HttpService")
	local TweenService = game:GetService("TweenService")
	local RunService = game:GetService("RunService")
	
	local LocalPlayer = Players.LocalPlayer
	local currentTrack = nil
	local emoteRequestId = 0
	local escolhendoTecla = false
	local gui = button:FindFirstAncestorOfClass("ScreenGui")
	
	-- Evita painéis antigos e conexões visuais duplicadas quando o script é recarregado.
	local painelAntigo = gui and gui:FindFirstChild("EmotePanel")
	if painelAntigo then
		painelAntigo:Destroy()
	end
	
	local frameManual = gui and gui:FindFirstChild("EmoteFrame", true)
	-- Script-built interface; the old manual frame is hidden to prevent duplicates.
	if frameManual and frameManual:IsA("GuiObject") then
		frameManual.Visible = false
	end
	local usarFrameManual = false
	
	_G.HPX_Atalhos = _G.HPX_Atalhos or {}
	local ATALHO_OWNER = "Emotes"
	local atalhoButton = button:FindFirstChild("keybutton")
		or button:FindFirstChild("key")
		or button:FindFirstChild("tecla")
	local teclaAtalho = nil
	local atualizandoTextoTecla = false
	local avisoNumero = 0
	
	local favoritos = {}
	local randomEmotes = {}
	local searchResults = {}
	local searchCache = {}
	local catalogCache = {}
	local catalogCacheOrder = {}
	local lastRenderedQuery = nil
	local searchVersion = 0
	local randomLoading = false
	local randomFetchFailed = false
	local randomLoadQueued = false
	local randomProgressToken = nil
	local random = Random.new()
	
	local FAVORITES_FILE = "HPX_Emote_Favoritos_" .. LocalPlayer.UserId .. ".json"
	local INITIAL_EMOTE_COUNT = 20
	local RANDOM_BATCH_SIZE = 20
	local SEARCH_RESULTS_LIMIT = 120
	local SEARCH_QUERY_LIMIT = 60
	local CATALOG_CACHE_LIMIT = 40
	local RANDOM_SEARCH_TERMS = {
		"",
		"emote",
		"dance",
		"pose",
		"wave",
		"laugh",
		"celebrate",
		"groove",
		"style",
		"sit",
	}
	local STAR_FILLED = "★"
	local STAR_EMPTY = "☆"
	local COLORS = {
		panel = Color3.fromRGB(24, 30, 45),
		header = Color3.fromRGB(10, 15, 30),
		border = Color3.fromRGB(36, 0, 54),
		card = Color3.fromRGB(52, 61, 83),
		cardHover = Color3.fromRGB(70, 81, 111),
		cardBorder = Color3.fromRGB(70, 81, 111),
		search = Color3.fromRGB(45, 53, 72),
		searchBorder = Color3.fromRGB(70, 81, 111),
		text = Color3.fromRGB(245, 247, 252),
		muted = Color3.fromRGB(180, 185, 197),
		star = Color3.fromRGB(255, 211, 83),
	}
	
	local function limparNome(nome)
		nome = tostring(nome or "")
		for _, estrela in ipairs({ "★", "☆", "⭐" }) do
			local prefixo = estrela .. " "
			if nome:sub(1, #prefixo) == prefixo then
				return nome:sub(#prefixo + 1)
			end
		end
		return nome
	end
	
	local function normalizarTexto(texto)
		texto = limparNome(texto):lower()
	
		local substituicoes = {
			["á"] = "a", ["à"] = "a", ["ã"] = "a", ["â"] = "a",
			["ä"] = "a", ["å"] = "a",
			["é"] = "e", ["è"] = "e", ["ê"] = "e", ["ë"] = "e",
			["í"] = "i", ["ì"] = "i", ["î"] = "i", ["ï"] = "i",
			["ó"] = "o", ["ò"] = "o", ["õ"] = "o", ["ô"] = "o", ["ö"] = "o",
			["ú"] = "u", ["ù"] = "u", ["û"] = "u", ["ü"] = "u",
			["ç"] = "c",
		}
	
		for letra, simples in pairs(substituicoes) do
			texto = texto:gsub(letra, simples)
		end
	
		return texto:gsub("%s+", " "):match("^%s*(.-)%s*$") or ""
	end
	
	local TERM_ALIASES = {
		gato = { "gato", "cat", "kitten", "kitty", "gatinho", "gatinha" },
		cat = { "cat", "gato", "kitten", "kitty", "gatinho", "gatinha" },
		kitten = { "kitten", "kitty", "cat", "gato", "gatinho", "gatinha" },
		gatinho = { "gatinho", "gatinha", "gato", "cat", "kitten", "kitty" },
		gatinha = { "gatinha", "gatinho", "gato", "cat", "kitten", "kitty" },
		danca = { "danca", "dance", "dancing", "dança" },
		dance = { "dance", "dancing", "danca", "dança" },
		dancing = { "dancing", "dance", "danca", "dança" },
		fofo = { "fofo", "fofa", "cute", "adorable" },
		cute = { "cute", "adorable", "fofo", "fofa" },
		feliz = { "feliz", "happy", "joy", "celebrate" },
		happy = { "happy", "feliz", "joy", "celebrate" },
		acenar = { "acenar", "wave", "hello", "hi" },
		wave = { "wave", "hello", "hi", "acenar" },
		rir = { "rir", "laugh", "laughing", "funny" },
		laugh = { "laugh", "laughing", "funny", "rir" },
		sentar = { "sentar", "sit", "sitting" },
		sit = { "sit", "sitting", "sentar" },
		deitar = { "deitar", "lay", "lying", "lie" },
		lay = { "lay", "lying", "lie", "deitar" },
		pular = { "pular", "jump", "jumping" },
		jump = { "jump", "jumping", "pular" },
		beijo = { "beijo", "kiss", "kissing" },
		kiss = { "kiss", "kissing", "beijo" },
		abraco = { "abraco", "hug", "hugging", "abraçar" },
		hug = { "hug", "hugging", "abraco", "abraçar" },
		chorar = { "chorar", "cry", "crying", "sad" },
		cry = { "cry", "crying", "sad", "chorar" },
		pose = { "pose", "posing" },
		celebracao = { "celebracao", "celebrate", "celebration", "comemorar" },
		celebrate = { "celebrate", "celebration", "celebracao", "comemorar" },
	}
	
	local function adicionarTermoUnico(lista, vistos, termo)
		termo = normalizarTexto(termo)
		if termo ~= "" and not vistos[termo] then
			vistos[termo] = true
			table.insert(lista, termo)
		end
	end
	
	local function criarTermosBusca(texto)
		local busca = normalizarTexto(texto)
		if busca == "" then
			return { "" }
		end
	
		local termos = { busca }
		local palavras = {}
		for palavra in busca:gmatch("%S+") do
			table.insert(palavras, palavra)
		end
	
		for _, palavra in ipairs(palavras) do
			local aliases = TERM_ALIASES[palavra]
			if aliases then
				local novosTermos = {}
				local vistos = {}
	
				for _, termoAtual in ipairs(termos) do
					for _, alias in ipairs(aliases) do
						local padrao = palavra:gsub("(%W)", "%%%1")
						local substituido = termoAtual:gsub(padrao, alias, 1)
						adicionarTermoUnico(novosTermos, vistos, substituido)
						if #novosTermos >= 16 then
							break
						end
					end
					if #novosTermos >= 16 then
						break
					end
				end
	
				termos = novosTermos
			end
		end
	
		local resultado = {}
		local vistos = {}
		for _, termo in ipairs(termos) do
			adicionarTermoUnico(resultado, vistos, termo)
			if #resultado >= 8 then
				break
			end
		end
		return resultado
	end
	
	local function nomeCombinaBusca(nome, id, termos)
		local nomeNormalizado = normalizarTexto(nome)
		for _, termo in ipairs(termos) do
			if termo == ""
				or nomeNormalizado:find(termo, 1, true)
				or tostring(id):find(termo, 1, true) then
				return true
			end
		end
		return false
	end
	
	local function idValido(id)
		return tonumber(id) ~= nil and tonumber(id) > 0
	end
	
	local function normalizarFavoritos()
		local limpos = {}
	
		for chave, info in pairs(favoritos) do
			local nome
			local id
	
			if type(info) == "table" then
				nome = info[1] or info.name
				id = info[2] or info.id or chave
			else
				nome = info
				id = chave
			end
	
			id = tonumber(id)
			if idValido(id) then
				limpos[tostring(id)] = {
					limparNome(nome or tostring(id)),
					id,
				}
			end
		end
	
		favoritos = limpos
	end
	
	-- Carrega favoritos salvos sem quebrar arquivos antigos.
	if isfile and readfile and isfile(FAVORITES_FILE) then
		local ok, data = pcall(function()
			return HttpService:JSONDecode(readfile(FAVORITES_FILE))
		end)
	
		if ok and type(data) == "table" then
			favoritos = data
			normalizarFavoritos()
		end
	end
	
	local function salvarFavoritos()
		if writefile then
			pcall(function()
				writefile(FAVORITES_FILE, HttpService:JSONEncode(favoritos))
			end)
		end
	end
	
	local function favoritar(nome, id)
		id = tonumber(id)
		if not idValido(id) then
			return
		end
	
		local chave = tostring(id)
		if favoritos[chave] then
			favoritos[chave] = nil
		else
			favoritos[chave] = {
				limparNome(nome),
				id,
			}
		end
	
		salvarFavoritos()
	end
	
	local function ordenarPorNome(lista)
		table.sort(lista, function(a, b)
			return normalizarTexto(a[1]) < normalizarTexto(b[1])
		end)
		return lista
	end
	
	local function favoritosComoLista(texto, termosBusca)
		local resultado = {}
		local busca = normalizarTexto(texto)
		local termos = termosBusca or criarTermosBusca(busca)
	
		for id, info in pairs(favoritos) do
			local nome = limparNome(info[1])
			if busca == "" or nomeCombinaBusca(nome, id, termos) then
				table.insert(resultado, { nome, tonumber(info[2]) or tonumber(id) })
			end
		end
	
		return ordenarPorNome(resultado)
	end
	
	-- PAINEL
	local emoteBox = Instance.new("Frame")
	if not usarFrameManual then
		emoteBox.Name = "EmotePanel"
		emoteBox.Parent = gui
		emoteBox.Size = UDim2.fromScale(0.34, 0.82)
		emoteBox.Position = UDim2.new(0.98, 0, 0.5, 0)
		emoteBox.AnchorPoint = Vector2.new(1, 0.5)
		emoteBox.BackgroundColor3 = COLORS.panel
		emoteBox.BackgroundTransparency = 0.24
		emoteBox.BorderSizePixel = 0
	end
	emoteBox.Visible = false
	emoteBox.Active = true
	if not usarFrameManual then
		emoteBox.ClipsDescendants = true
	end
	
	if not usarFrameManual then
		local panelAspect = Instance.new("UIAspectRatioConstraint")
		panelAspect.Name = "EmotePanelAspect"
		panelAspect.AspectRatio = 0.88
		panelAspect.AspectType = Enum.AspectType.FitWithinMaxSize
		panelAspect.DominantAxis = Enum.DominantAxis.Width
		panelAspect.Parent = emoteBox
	
		local function atualizarTamanhoPainel()
			local tela = gui.AbsoluteSize
			if tela.X <= 0 or tela.Y <= 0 then
				return
			end
	
			local largura = math.min(math.max(tela.X * 0.34, 300), tela.X * 0.92, 456)
			local altura = math.min(tela.Y * 0.82, 520)
			emoteBox.Size = UDim2.fromScale(largura / tela.X, altura / tela.Y)
		end
	
		local resizeConnection = gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(atualizarTamanhoPainel)
		emoteBox.Destroying:Once(function()
			resizeConnection:Disconnect()
		end)
		atualizarTamanhoPainel()
	end
	
	local corner = emoteBox:FindFirstChildOfClass("UICorner")
	if not corner and not usarFrameManual then
		corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 15)
		corner.Parent = emoteBox
	end
	
	local stroke = emoteBox:FindFirstChildOfClass("UIStroke")
	if not stroke and not usarFrameManual then
		stroke = Instance.new("UIStroke")
		stroke.Parent = emoteBox
	end
	
	local borderGradient
	local borderGlowOuter
	local borderGlowInner
	if not usarFrameManual and stroke then
		stroke.Name = "BordaNeon"
		stroke.Color = Color3.fromRGB(255, 255, 255)
		stroke.Thickness = 2
		stroke.Transparency = 0
		stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	
		borderGradient = stroke:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient")
		borderGradient.Name = "BordaNeonGradient"
		borderGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 65, 190)),
			ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(25, 65, 190)),
			ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 65, 190)),
		})
		borderGradient.Rotation = 0
		borderGradient.Parent = stroke
	
		borderGlowOuter = Instance.new("UIStroke")
		borderGlowOuter.Name = "BordaGlowExterna"
		borderGlowOuter.Color = Color3.fromRGB(25, 65, 190)
		borderGlowOuter.Transparency = 0.88
		borderGlowOuter.Thickness = 8
		borderGlowOuter.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		borderGlowOuter.Parent = emoteBox
	
		borderGlowInner = Instance.new("UIStroke")
		borderGlowInner.Name = "BordaGlowInterna"
		borderGlowInner.Color = Color3.fromRGB(25, 65, 190)
		borderGlowInner.Transparency = 0.76
		borderGlowInner.Thickness = 4
		borderGlowInner.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		borderGlowInner.Parent = emoteBox
	end
	
	local panelGradient = emoteBox:FindFirstChildOfClass("UIGradient")
	if not panelGradient and not usarFrameManual then
		panelGradient = Instance.new("UIGradient")
		panelGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(38, 48, 70)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(17, 23, 38)),
		})
		panelGradient.Rotation = 90
		panelGradient.Parent = emoteBox
	end
	
	if borderGradient then
		task.spawn(function()
			local inicioBorda = os.clock()
			while emoteBox.Parent do
				local tempo = os.clock() - inicioBorda
				borderGradient.Rotation = (tempo * 42) % 360
				local pulso = 0.5 + 0.5 * math.sin(tempo * 2.4)
				borderGlowOuter.Transparency = 0.90 - pulso * 0.08
				borderGlowInner.Transparency = 0.80 - pulso * 0.10
				RunService.Heartbeat:Wait()
			end
		end)
	end
	
	-- CABEÇALHO
	local topBar = emoteBox:FindFirstChild("TopBar")
	local topBarCriado = not topBar
	if not topBar then
		topBar = Instance.new("Frame")
		topBar.Name = "TopBar"
		topBar.Parent = emoteBox
	end
	if not usarFrameManual or topBarCriado then
		topBar.Size = UDim2.new(1, 0, 0, 60)
		topBar.BackgroundColor3 = COLORS.header
		topBar.BackgroundTransparency = 0.04
		topBar.BorderSizePixel = 0
		topBar.Active = true
	
		local topCorner = topBar:FindFirstChildOfClass("UICorner") or Instance.new("UICorner")
		topCorner.CornerRadius = UDim.new(0, 13)
		topCorner.Parent = topBar
	
		local headerGradient = topBar:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient")
		headerGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 29, 50)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(7, 11, 23)),
		})
		headerGradient.Rotation = 90
		headerGradient.Parent = topBar
	end
	
	local favButton = topBar:FindFirstChild("FavoritesButton")
	local favButtonCriado = not favButton
	if not favButton then
		favButton = Instance.new("TextButton")
		favButton.Name = "FavoritesButton"
		favButton.Parent = topBar
	end
	if not usarFrameManual or favButtonCriado then
		favButton.Size = UDim2.fromOffset(42, 42)
		favButton.Position = UDim2.fromOffset(10, 9)
		favButton.BackgroundTransparency = 1
		favButton.Text = STAR_FILLED
		favButton.TextColor3 = COLORS.star
		favButton.TextScaled = true
		favButton.Font = Enum.Font.GothamBold
		favButton.AutoButtonColor = false
		favButton.ZIndex = 3
	end
	
	local title = topBar:FindFirstChild("EmoteTitle")
	local titleCriado = not title
	if not title then
		title = Instance.new("TextLabel")
		title.Name = "EmoteTitle"
		title.Parent = topBar
	end
	if not usarFrameManual or titleCriado then
		title.BackgroundTransparency = 1
		title.Size = UDim2.new(1, -150, 1, 0)
		title.Position = UDim2.fromOffset(66, 0)
		title.Text = "Emotes"
		title.TextColor3 = COLORS.text
		title.Font = Enum.Font.GothamBold
		title.TextSize = 34
		title.TextXAlignment = Enum.TextXAlignment.Center
		title.ZIndex = 2
	end
	
	local closeButton = topBar:FindFirstChild("CloseButton")
	local closeButtonCriado = not closeButton
	if not closeButton then
		closeButton = Instance.new("TextButton")
		closeButton.Name = "CloseButton"
		closeButton.Parent = topBar
	end
	if not usarFrameManual or closeButtonCriado then
		closeButton.Size = UDim2.fromOffset(44, 44)
		closeButton.Position = UDim2.new(1, -56, 0, 8)
		closeButton.BackgroundTransparency = 1
		closeButton.Text = "×"
		closeButton.TextColor3 = COLORS.text
		closeButton.Font = Enum.Font.Gotham
		closeButton.TextSize = 44
		closeButton.AutoButtonColor = false
		closeButton.ZIndex = 3
	end
	
	-- BOTÃO DA TECLA: continua disponível, mas não cria uma segunda aba.
	local panelKeyButton = Instance.new("TextButton")
	panelKeyButton.Name = "HotkeyButton"
	panelKeyButton.Parent = emoteBox
	panelKeyButton.Size = UDim2.fromOffset(72, 28)
	panelKeyButton.Position = UDim2.new(1, -88, 1, -43)
	panelKeyButton.Text = "-"
	panelKeyButton.Font = Enum.Font.GothamBold
	panelKeyButton.TextSize = 12
	panelKeyButton.BackgroundColor3 = COLORS.search
	panelKeyButton.BackgroundTransparency = 0.08
	panelKeyButton.TextColor3 = COLORS.text
	panelKeyButton.AutoButtonColor = true
	panelKeyButton.ZIndex = 4
	
	local keyCorner = Instance.new("UICorner")
	keyCorner.CornerRadius = UDim.new(0, 8)
	keyCorner.Parent = panelKeyButton
	
	local keyButton = atalhoButton or panelKeyButton
	if atalhoButton then
		panelKeyButton.Visible = false
	end
	
	if usarFrameManual then
		-- O layout manual manda: os elementos criados pelo script ficam ocultos.
		if topBarCriado then
			topBar.Visible = false
		end
		if favButtonCriado then
			favButton.Visible = false
		end
		if titleCriado then
			title.Visible = false
		end
		if closeButtonCriado then
			closeButton.Visible = false
		end
		panelKeyButton.Visible = false
	
		local estrelaManual = emoteBox:FindFirstChild("FavoritesButton", true)
			or emoteBox:FindFirstChild("StarButton", true)
			or emoteBox:FindFirstChild("Star", true)
		if not estrelaManual then
			for _, filho in ipairs(emoteBox:GetChildren()) do
				if filho:IsA("ImageButton") then
					estrelaManual = filho
					break
				end
			end
		end
		if estrelaManual and estrelaManual:IsA("GuiButton") then
			favButton = estrelaManual
			favButton.Visible = true
		end
	end
	
	-- LISTA ÚNICA: favoritos ficam sempre antes dos aleatórios.
	-- Layout compacto inspirado no frame manual: cards em cima, estrela e busca embaixo.
	if not usarFrameManual then
		topBar.Size = UDim2.new(1, -24, 0, 24)
		topBar.Position = UDim2.fromOffset(12, 0)
		topBar.BackgroundTransparency = 1
		topBar.ZIndex = 4
		title.Visible = false
		closeButton.Visible = false
	
		local dragGrip = Instance.new("Frame")
		dragGrip.Name = "DragGrip"
		dragGrip.AnchorPoint = Vector2.new(0.5, 0.5)
		dragGrip.Position = UDim2.fromScale(0.5, 0.5)
		dragGrip.Size = UDim2.fromOffset(32, 4)
		dragGrip.BackgroundColor3 = COLORS.muted
		dragGrip.BackgroundTransparency = 0.35
		dragGrip.BorderSizePixel = 0
		dragGrip.ZIndex = 5
		dragGrip.Parent = topBar
	
		local gripCorner = Instance.new("UICorner")
		gripCorner.CornerRadius = UDim.new(1, 0)
		gripCorner.Parent = dragGrip
	
		favButton.Parent = emoteBox
		favButton.Visible = true
		favButton.Size = UDim2.fromOffset(34, 34)
		favButton.Position = UDim2.new(0, 10, 1, -46)
		favButton.AnchorPoint = Vector2.new(0, 0)
		favButton.BackgroundTransparency = 1
		favButton.Text = STAR_FILLED
		favButton.TextColor3 = COLORS.star
		favButton.TextScaled = true
		favButton.Font = Enum.Font.GothamBold
		favButton.AutoButtonColor = false
		favButton.ZIndex = 4
	end
	
	local contentFrame = Instance.new("Frame")
	contentFrame.Name = "EmoteContent"
	contentFrame.Parent = emoteBox
	contentFrame.Size = UDim2.new(1, -24, 1, -80)
	contentFrame.Position = UDim2.fromOffset(12, 24)
	contentFrame.BackgroundTransparency = 1
	contentFrame.BorderSizePixel = 0
	contentFrame.ClipsDescendants = true
	contentFrame.ZIndex = 1
	
	local manualScroll = usarFrameManual and emoteBox:FindFirstChild("ScrollingFrame", true)
	local scroll = manualScroll or Instance.new("ScrollingFrame")
	if not manualScroll then
		scroll.Name = "EmoteScroll"
		scroll.Parent = contentFrame
		scroll.Size = UDim2.fromScale(1, 1)
		scroll.Position = UDim2.fromScale(0, 0)
		scroll.BackgroundTransparency = 1
		scroll.BorderSizePixel = 0
		scroll.ScrollBarThickness = 6
		scroll.VerticalScrollBarInset = Enum.ScrollBarInset.Always
		scroll.ScrollBarImageColor3 = COLORS.cardHover
		scroll.CanvasSize = UDim2.new()
	end
	scroll.Active = true
	scroll.ScrollingDirection = Enum.ScrollingDirection.Y
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.None
	scroll.ZIndex = 1
	
	local FILEIRAS_VISIVEIS = 3
	local ESPACO_ENTRE_CARDS = 6
	local MARGEM_GRADE = 3
	
	local grid = scroll:FindFirstChildOfClass("UIGridLayout") or Instance.new("UIGridLayout")
	grid.Parent = scroll
	if not usarFrameManual then
		grid.CellPadding = UDim2.fromOffset(ESPACO_ENTRE_CARDS, ESPACO_ENTRE_CARDS)
		grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
		grid.SortOrder = Enum.SortOrder.LayoutOrder
	end
	
	local scrollPadding = scroll:FindFirstChildOfClass("UIPadding") or Instance.new("UIPadding")
	scrollPadding.Parent = scroll
	if not usarFrameManual then
		scrollPadding.PaddingLeft = UDim.new(0, MARGEM_GRADE)
		scrollPadding.PaddingRight = UDim.new(0, MARGEM_GRADE)
		scrollPadding.PaddingTop = UDim.new(0, MARGEM_GRADE)
		scrollPadding.PaddingBottom = UDim.new(0, MARGEM_GRADE)
	
		local function atualizarGrade()
			local tamanho = scroll.AbsoluteSize
			if tamanho.X <= 0 or tamanho.Y <= 0 then
				return
			end
	
			local larguraDisponivel = tamanho.X - scroll.ScrollBarThickness - 2 * MARGEM_GRADE
			local colunas = larguraDisponivel >= 400 and 3 or 2
			local larguraCard = math.max(1, math.floor((larguraDisponivel - (colunas - 1) * ESPACO_ENTRE_CARDS) / colunas))
			local alturaDisponivel = tamanho.Y - 2 * MARGEM_GRADE - (FILEIRAS_VISIVEIS - 1) * ESPACO_ENTRE_CARDS
			local alturaCard = math.max(1, math.floor(alturaDisponivel / FILEIRAS_VISIVEIS))
	
			grid.FillDirectionMaxCells = colunas
			-- A altura usa a área visível, pois o canvas cresce conforme a lista.
			grid.CellSize = UDim2.new(larguraCard / tamanho.X, 0, 0, alturaCard)
		end
	
		scroll:GetPropertyChangedSignal("AbsoluteSize"):Connect(atualizarGrade)
		atualizarGrade()
	end
	
	-- Use the manually designed frame as the card template when available.
	local templateEmote = (
		scroll:FindFirstChild("Emote")
			or scroll:FindFirstChild("EmoteTemplate")
			or emoteBox:FindFirstChild("Emote", true)
			or emoteBox:FindFirstChild("EmoteTemplate", true)
	)
	if templateEmote and templateEmote:IsA("GuiObject") then
		templateEmote.Visible = false
		templateEmote.LayoutOrder = -100000
		templateEmote.Parent = emoteBox
	end
	
	-- EmoteContent termina antes do rodape; nenhum frame extra fica por cima.
	
	-- PESQUISA FICA FIXA NO RODAPÉ.
	local manualSearch = usarFrameManual
		and (emoteBox:FindFirstChild("TextBox") or emoteBox:FindFirstChildWhichIsA("TextBox", true))
	local search = manualSearch or Instance.new("TextBox")
	if not manualSearch then
		search.Name = "SearchEmotes"
		search.Parent = emoteBox
		search.Size = atalhoButton
			and UDim2.new(0.72, 0, 0, 34)
			or UDim2.new(0.72, 0, 0, 34)
		search.AnchorPoint = Vector2.new(0.5, 1)
		search.Position = UDim2.new(0.5, 18, 1, -10)
		search.PlaceholderText = "Procurar..."
		search.PlaceholderColor3 = COLORS.muted
		search.Text = ""
		search.ClearTextOnFocus = false
		search.TextEditable = true
		search.Selectable = true
		search.BackgroundColor3 = COLORS.search
		search.BackgroundTransparency = 0.08
		search.TextColor3 = COLORS.text
		search.TextStrokeTransparency = 1
		search.Font = Enum.Font.GothamBold
		search.TextSize = 13
		search.TextXAlignment = Enum.TextXAlignment.Center
		search.TextTruncate = Enum.TextTruncate.AtEnd
		search.ZIndex = 3
	else
		search.ZIndex = 3
		search.ClearTextOnFocus = false
		search.TextEditable = true
		search.Selectable = true
		if search.Text == "Procurar..." or search.Text == "Pesquisar Emotes..." then
			search.Text = ""
		end
		if search.PlaceholderText == "" then
			search.PlaceholderText = "Pesquisar Emotes..."
		end
	end
	
	if not usarFrameManual then
		local searchCorner = search:FindFirstChildOfClass("UICorner") or Instance.new("UICorner")
		searchCorner.CornerRadius = UDim.new(0, 18)
		searchCorner.Parent = search
	
		local searchStroke = search:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke")
		searchStroke.Parent = search
		searchStroke.Color = COLORS.searchBorder
		searchStroke.Thickness = 2
	
		local searchPadding = search:FindFirstChildOfClass("UIPadding") or Instance.new("UIPadding")
		searchPadding.Parent = search
		searchPadding.PaddingLeft = UDim.new(0, 20)
		searchPadding.PaddingRight = UDim.new(0, 14)
	end
	
	local emptyLabel = Instance.new("TextLabel")
	emptyLabel.Parent = contentFrame
	emptyLabel.Name = "EmptyMessage"
	emptyLabel.BackgroundTransparency = 1
	emptyLabel.Size = UDim2.fromScale(1, 1)
	emptyLabel.Position = UDim2.fromScale(0, 0)
	emptyLabel.Text = ""
	emptyLabel.TextColor3 = Color3.fromRGB(205, 205, 210)
	emptyLabel.Font = Enum.Font.Gotham
	emptyLabel.TextSize = 17
	emptyLabel.TextWrapped = true
	emptyLabel.TextYAlignment = Enum.TextYAlignment.Center
	emptyLabel.Visible = false
	emptyLabel.ZIndex = 5
	
	-- Progresso incremental: os cards entram um por vez enquanto o jogador rola.
	local loadingTrack = Instance.new("Frame")
	loadingTrack.Name = "LoadingTrack"
	loadingTrack.Parent = emoteBox
	loadingTrack.Size = UDim2.new(0.34, 0, 0, 3)
	loadingTrack.AnchorPoint = Vector2.new(0.5, 0)
	loadingTrack.Position = UDim2.new(0.5, 0, 1, -51)
	loadingTrack.BackgroundColor3 = COLORS.search
	loadingTrack.BackgroundTransparency = 0.05
	loadingTrack.BorderSizePixel = 0
	loadingTrack.Visible = false
	loadingTrack.ZIndex = 6
	
	local loadingTrackCorner = Instance.new("UICorner")
	loadingTrackCorner.CornerRadius = UDim.new(1, 0)
	loadingTrackCorner.Parent = loadingTrack
	
	local loadingFill = Instance.new("Frame")
	loadingFill.Name = "LoadingFill"
	loadingFill.Parent = loadingTrack
	loadingFill.Size = UDim2.new(0, 0, 1, 0)
	loadingFill.BackgroundColor3 = COLORS.star
	loadingFill.BorderSizePixel = 0
	loadingFill.ZIndex = 7
	
	local loadingFillCorner = Instance.new("UICorner")
	loadingFillCorner.CornerRadius = UDim.new(1, 0)
	loadingFillCorner.Parent = loadingFill
	
	local loadingPercent = Instance.new("TextLabel")
	loadingPercent.Name = "LoadingPercent"
	loadingPercent.Parent = emoteBox
	loadingPercent.Size = UDim2.fromOffset(42, 10)
	loadingPercent.AnchorPoint = Vector2.new(0, 0)
	loadingPercent.Position = UDim2.new(0.67, 6, 1, -55)
	loadingPercent.BackgroundTransparency = 1
	loadingPercent.Text = "0%"
	loadingPercent.TextColor3 = COLORS.muted
	loadingPercent.Font = Enum.Font.GothamBold
	loadingPercent.TextSize = 10
	loadingPercent.TextXAlignment = Enum.TextXAlignment.Left
	loadingPercent.Visible = false
	loadingPercent.ZIndex = 7
	
	local progressTween
	
	local function iniciarProgresso()
		randomProgressToken = (randomProgressToken or 0) + 1
		local token = randomProgressToken
		if usarFrameManual then
			return token
		end
	
		loadingTrack.Visible = true
		loadingPercent.Visible = true
		loadingFill.Size = UDim2.new(0, 0, 1, 0)
		loadingPercent.Text = "0%"
	
		return token
	end
	
	local function atualizarProgresso(token, valor)
		if token ~= randomProgressToken then
			return
		end
		if usarFrameManual then
			return
		end
	
		valor = math.clamp(valor, 0, 1)
		if progressTween then
			progressTween:Cancel()
		end
	
		progressTween = TweenService:Create(
			loadingFill,
			TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{ Size = UDim2.new(valor, 0, 1, 0) }
		)
		progressTween:Play()
		loadingPercent.Text = string.format("%d%%", math.floor(valor * 100 + 0.5))
	end
	
	local function finalizarProgresso(token)
		if token ~= randomProgressToken then
			return
		end
		if usarFrameManual then
			return
		end
	
		atualizarProgresso(token, 1)
		task.delay(0.25, function()
			if token == randomProgressToken then
				loadingTrack.Visible = false
				loadingPercent.Visible = false
			end
		end)
	end
	
	local canvasUpdateQueued = false
	
	local function atualizarCanvas()
		if canvasUpdateQueued then
			return
		end
	
		canvasUpdateQueued = true
		task.defer(function()
			canvasUpdateQueued = false
			if grid.Parent then
				local margemVertical = scrollPadding.PaddingTop.Offset + scrollPadding.PaddingBottom.Offset
				scroll.CanvasSize = UDim2.fromOffset(0, grid.AbsoluteContentSize.Y + margemVertical)
			end
		end)
	end
	
	grid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(atualizarCanvas)
	
	local function limparBotoes()
		for _, filho in ipairs(scroll:GetChildren()) do
			local nome = filho.Name or ""
			local ehCard = filho ~= templateEmote
				and (filho:GetAttribute("EmoteCard") == true or nome:sub(1, 6) == "Emote_")
			if ehCard or (not templateEmote and (filho:IsA("GuiButton") or (filho:IsA("TextLabel") and filho ~= emptyLabel))) then
				filho:Destroy()
			end
		end
	end
	
	local function atualizarEstrela(star, id)
		star.Text = favoritos[tostring(id)] and STAR_FILLED or STAR_EMPTY
		star.TextColor3 = favoritos[tostring(id)]
			and COLORS.star
			or COLORS.muted
	end
	
	local function tocarEmote(nome, id)
		emoteRequestId += 1
		local meuPedido = emoteRequestId
	
		local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hum then
			return
		end
	
		if hum.RigType == Enum.HumanoidRigType.R6 then
			warn("Emote só funciona em R15")
			return
		end
	
		if currentTrack and typeof(currentTrack) == "Instance" and currentTrack:IsA("AnimationTrack") then
			currentTrack:Stop(0)
		end
		currentTrack = nil
	
		local idNumber = tonumber(id)
		if not idNumber then
			return
		end
	
		local nomeLimpo = limparNome(nome)
		local desc = hum:FindFirstChildOfClass("HumanoidDescription")
		if not desc then
			desc = Instance.new("HumanoidDescription")
			desc.Parent = hum
		end
	
		pcall(function()
			desc:AddEmote(nomeLimpo, idNumber)
		end)
	
		local ok, primeiro, segundo = pcall(function()
			return hum:PlayEmoteAndGetAnimTrackById(idNumber)
		end)
	
		if ok then
			local novoTrack = nil
			if typeof(primeiro) == "Instance" and primeiro:IsA("AnimationTrack") then
				novoTrack = primeiro
			elseif typeof(segundo) == "Instance" and segundo:IsA("AnimationTrack") then
				novoTrack = segundo
			end
	
			if meuPedido ~= emoteRequestId then
				if novoTrack then
					novoTrack:Stop(0)
				end
				return
			end
	
			if novoTrack then
				currentTrack = novoTrack
				return
			end
		end
	
		if meuPedido ~= emoteRequestId then
			return
		end
	
		local okNome = pcall(function()
			hum:PlayEmote(nomeLimpo)
		end)
		if not okNome then
			warn("Não conseguiu tocar:", nomeLimpo, idNumber)
		end
	end
	
	local pesquisarCatalogo, atualizarLista
	
	local function encontrarFilho(root, nomes)
		for _, nome in ipairs(nomes) do
			local encontrado = root:FindFirstChild(nome, true)
			if encontrado then
				return encontrado
			end
		end
		return nil
	end
	
	local function ajustarNomeDoCard(txt, nome)
		txt.Size = UDim2.new(1, -14, 0.44, -7)
		txt.Position = UDim2.new(0, 7, 0.56, 2)
		txt.Text = limparNome(nome)
		txt.TextXAlignment = Enum.TextXAlignment.Left
		txt.TextYAlignment = Enum.TextYAlignment.Bottom
		txt.TextTruncate = Enum.TextTruncate.None
		txt.TextWrapped = true
		txt.TextScaled = true
	
		local nameConstraint = txt:FindFirstChildOfClass("UITextSizeConstraint") or Instance.new("UITextSizeConstraint")
		nameConstraint.MinTextSize = 1
		nameConstraint.MaxTextSize = 15
		nameConstraint.Parent = txt
	end
	
	local function criarBotao(nome, id, ordem, animar)
		id = tonumber(id)
		if not idValido(id) then
			return
		end
	
		local idString = tostring(id)
	
		if templateEmote then
			local btn = templateEmote:Clone()
			btn.Name = "Emote_" .. idString
			btn:SetAttribute("EmoteCard", true)
			btn.Visible = true
			btn.Parent = scroll
			btn.LayoutOrder = ordem
	
			local img = encontrarFilho(btn, { "EmoteThumbnail", "Thumbnail", "ImageLabel" })
				or btn:FindFirstChildWhichIsA("ImageLabel", true)
			if not img then
				img = Instance.new("ImageLabel")
				img.Name = "EmoteThumbnail"
				img.Parent = btn
				img.Size = UDim2.new(1, -12, 0.62, 0)
				img.Position = UDim2.fromOffset(6, 6)
				img.BackgroundTransparency = 1
				img.ZIndex = 1
			end
			if img and img:IsA("ImageLabel") then
				img.Visible = true
				img.ImageTransparency = 0
				img.BackgroundTransparency = 1
				img.Image = "rbxthumb://type=Asset&id=" .. idString .. "&w=420&h=420"
				img.ScaleType = Enum.ScaleType.Fit
				img.ZIndex = math.max(img.ZIndex, 3)
			end
	
			local labels = {}
			for _, filho in ipairs(btn:GetDescendants()) do
				if filho:IsA("TextLabel") then
					table.insert(labels, filho)
				end
			end
	
			local txt = encontrarFilho(btn, { "EmoteName", "NameLabel", "Nome" }) or labels[1]
			if not txt then
				txt = Instance.new("TextLabel")
				txt.Name = "EmoteName"
				txt.Parent = btn
				txt.BackgroundTransparency = 1
				txt.TextColor3 = COLORS.text
				txt.Font = Enum.Font.GothamBold
			end
			if txt and txt:IsA("TextLabel") then
				txt.Visible = true
				txt.TextTransparency = 0
				txt.ZIndex = math.max(txt.ZIndex, 4)
				ajustarNomeDoCard(txt, nome)
			end
	
			local free = encontrarFilho(btn, { "FreeLabel", "PriceLabel", "Gratis", "Free" }) or labels[2]
			if free and free:IsA("TextLabel") then
				free.Visible = false
			end
	
			local hitbox = btn:IsA("GuiButton") and btn or nil
			if not hitbox then
				hitbox = Instance.new("TextButton")
				hitbox.Name = "EmoteHitbox"
				hitbox.Parent = btn
				hitbox.Size = UDim2.fromScale(1, 1)
				hitbox.BackgroundTransparency = 1
				hitbox.BorderSizePixel = 0
				hitbox.Text = ""
				hitbox.ZIndex = 0
			end
	
			local star = encontrarFilho(btn, { "FavoriteButton", "StarButton", "Star" })
			if not star and not usarFrameManual then
				star = Instance.new("TextButton")
				star.Name = "FavoriteButton"
				star.Parent = btn
				star.Size = UDim2.fromOffset(26, 26)
				star.Position = UDim2.new(1, -31, 0, 6)
				star.BackgroundTransparency = 1
				star.BorderSizePixel = 0
				star.TextScaled = true
				star.Font = Enum.Font.GothamBold
				star.AutoButtonColor = false
				star.ZIndex = 4
			end
	
			if star and star:IsA("TextButton") then
				star.Size = UDim2.fromOffset(26, 26)
				star.Position = UDim2.new(1, -31, 0, 6)
				star.AnchorPoint = Vector2.new(0, 0)
				star.BackgroundTransparency = 1
				star.BorderSizePixel = 0
				star.TextScaled = true
				star.AutoButtonColor = false
				star.ZIndex = 5
				atualizarEstrela(star, id)
				star.Activated:Connect(function()
					favoritar(nome, id)
					atualizarEstrela(star, id)
					atualizarLista()
				end)
			end
	
			hitbox.Activated:Connect(function()
				tocarEmote(nome, id)
			end)
	
			if animar then
				local entrada = Instance.new("UIScale")
				entrada.Scale = 0
				entrada.Parent = btn
				TweenService:Create(
					entrada,
					TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
					{ Scale = 1 }
				):Play()
			end
	
			return
		end
	
		local btn = Instance.new("TextButton")
		btn.Name = "Emote_" .. idString
		btn.Parent = scroll
		btn.LayoutOrder = ordem
		btn.BackgroundColor3 = COLORS.card
		btn.BackgroundTransparency = 0.08
		btn.BorderSizePixel = 0
		btn.Text = ""
		btn.AutoButtonColor = true
		btn.ClipsDescendants = true
		btn.ZIndex = 1
	
		if animar then
			local entrada = Instance.new("UIScale")
			entrada.Scale = 0
			entrada.Parent = btn
			TweenService:Create(
				entrada,
				TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
				{ Scale = 1 }
			):Play()
		end
	
		local btnCorner = Instance.new("UICorner")
		btnCorner.CornerRadius = UDim.new(0, 14)
		btnCorner.Parent = btn
	
		local cardStroke = Instance.new("UIStroke")
		cardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		cardStroke.Color = COLORS.cardBorder
		cardStroke.Thickness = 1
		cardStroke.Parent = btn
	
		btn.MouseEnter:Connect(function()
			btn.BackgroundColor3 = COLORS.cardHover
			btn.BackgroundTransparency = 0
			cardStroke.Color = COLORS.searchBorder
		end)
	
		btn.MouseLeave:Connect(function()
			btn.BackgroundColor3 = COLORS.card
			btn.BackgroundTransparency = 0.08
			cardStroke.Color = COLORS.cardBorder
		end)
	
		local img = Instance.new("ImageLabel")
		img.Name = "EmoteThumbnail"
		img.Parent = btn
		img.Size = UDim2.new(1, -18, 0.56, -5)
		img.Position = UDim2.fromOffset(9, 5)
		img.BackgroundTransparency = 1
		img.ScaleType = Enum.ScaleType.Fit
		img.Image = "rbxthumb://type=Asset&id=" .. idString .. "&w=420&h=420"
		img.ZIndex = 1
	
		local txt = Instance.new("TextLabel")
		txt.Name = "EmoteName"
		txt.BackgroundTransparency = 1
		txt.TextColor3 = COLORS.text
		txt.Font = Enum.Font.GothamBold
		txt.ZIndex = 2
		ajustarNomeDoCard(txt, nome)
		txt.Parent = btn
	
		local star = Instance.new("TextButton")
		star.Name = "FavoriteButton"
		star.Parent = btn
		star.Size = UDim2.fromOffset(26, 26)
		star.Position = UDim2.new(1, -31, 0, 6)
		star.BackgroundTransparency = 1
		star.TextScaled = true
		star.Font = Enum.Font.GothamBold
		star.AutoButtonColor = false
		star.ZIndex = 4
		atualizarEstrela(star, id)
	
		star.Activated:Connect(function()
			favoritar(nome, id)
			atualizarEstrela(star, id)
			atualizarLista()
		end)
	
		btn.Activated:Connect(function()
			tocarEmote(nome, id)
		end)
	end
	
	local function adicionarUnico(destino, vistos, nome, id)
		id = tonumber(id)
		if not idValido(id) then
			return
		end
	
		local chave = tostring(id)
		if not vistos[chave] then
			vistos[chave] = true
			table.insert(destino, { limparNome(nome), id })
		end
	end
	
	local function filtrarCache(lista, termos)
		local resultado = {}
		local vistos = {}
	
		for _, info in ipairs(lista or {}) do
			if nomeCombinaBusca(info[1], info[2], termos) then
				adicionarUnico(resultado, vistos, info[1], info[2])
			end
		end
	
		return resultado
	end
	
	local function obterCacheParcial(busca, termos)
		local melhorLista = nil
		local melhorTamanho = -1
	
		for consultaAnterior, lista in pairs(searchCache) do
			if consultaAnterior ~= ""
				and #consultaAnterior < #busca
				and busca:sub(1, #consultaAnterior) == consultaAnterior
				and #lista > melhorTamanho then
				melhorLista = filtrarCache(lista, termos)
				melhorTamanho = #lista
			end
		end
	
		return melhorLista
	end
	
	local function listaAtual()
		local resultado = {}
		local vistos = {}
		local busca = normalizarTexto(search.Text)
		local termosBusca = criarTermosBusca(search.Text)
	
		for _, info in ipairs(favoritosComoLista(busca, termosBusca)) do
			adicionarUnico(resultado, vistos, info[1], info[2])
		end
	
		if busca == "" then
			for _, info in ipairs(randomEmotes) do
				adicionarUnico(resultado, vistos, info[1], info[2])
			end
		else
			for _, info in ipairs(searchResults) do
				adicionarUnico(resultado, vistos, info[1], info[2])
			end
		end
	
		return resultado
	end
	
	atualizarLista = function(mensagem)
		limparBotoes()
	
		local lista = listaAtual()
		for ordem, info in ipairs(lista) do
			criarBotao(info[1], info[2], ordem)
		end
	
		emptyLabel.Text = mensagem or ""
		emptyLabel.Visible = #lista == 0 and mensagem ~= nil
		atualizarCanvas()
	end
	
	local function adicionarNovosEmotesGradualmente(token)
		local lista = listaAtual()
		local existentes = {}
		local maiorOrdem = 0
	
		for _, filho in ipairs(scroll:GetChildren()) do
			local nome = filho.Name or ""
			if filho ~= templateEmote
				and (filho:GetAttribute("EmoteCard") == true or nome:sub(1, 6) == "Emote_") then
				existentes[filho.Name] = true
				maiorOrdem = math.max(maiorOrdem, filho.LayoutOrder or 0)
			end
		end
	
		local novos = {}
		for _, info in ipairs(lista) do
			local id = tonumber(info[2])
			local nomeBotao = id and ("Emote_" .. tostring(id))
			if nomeBotao and not existentes[nomeBotao] then
				table.insert(novos, info)
			end
		end
	
		if #novos == 0 then
			finalizarProgresso(token)
			atualizarCanvas()
			return
		end
	
		for indice, info in ipairs(novos) do
			maiorOrdem += 1
			criarBotao(info[1], info[2], maiorOrdem, true)
			atualizarProgresso(token, indice / #novos)
			if indice % 6 == 0 or indice == #novos then
				atualizarCanvas()
			end
			task.wait(0.025)
		end
	
		finalizarProgresso(token)
	end
	
	local function obterCatalogo(texto, limite)
		local limiteSolicitado = tonumber(limite) or 30
		local chaveCache = normalizarTexto(texto) .. "|" .. tostring(limiteSolicitado)
		if catalogCache[chaveCache] ~= nil then
			return catalogCache[chaveCache]
		end
	
		local ok, paginas = pcall(function()
			local params = CatalogSearchParams.new()
			params.SearchKeyword = texto or ""
			params.AssetTypes = { Enum.AvatarAssetType.EmoteAnimation }
			params.SortType = Enum.CatalogSortType.Relevance
			-- O SearchCatalog aceita no máximo 30 itens por página.
			params.Limit = math.min(30, math.max(10, tonumber(limite) or 30))
			return AvatarEditorService:SearchCatalog(params)
		end)
	
		if not ok or not paginas then
			return {}
		end
	
		local resultado = {}
		local vistos = {}
		local paginasLidas = 0
	
		while #resultado < limiteSolicitado and paginasLidas < 3 do
			local okPagina, pagina = pcall(function()
				return paginas:GetCurrentPage()
			end)
			if not okPagina or type(pagina) ~= "table" then
				break
			end
	
			for _, item in ipairs(pagina) do
				if item and item.Name and item.Id then
					adicionarUnico(resultado, vistos, item.Name, item.Id)
				end
			end
			paginasLidas += 1
	
			if #resultado >= limiteSolicitado then
				break
			end
	
			local okFinished, terminou = pcall(function()
				return paginas.IsFinished
			end)
			if not okFinished or terminou then
				break
			end
	
			local avancou = pcall(function()
				paginas:AdvanceToNextPageAsync()
			end)
			if not avancou then
				break
			end
		end
	
		catalogCache[chaveCache] = resultado
		table.insert(catalogCacheOrder, chaveCache)
		if #catalogCacheOrder > CATALOG_CACHE_LIMIT then
			local chaveAntiga = table.remove(catalogCacheOrder, 1)
			catalogCache[chaveAntiga] = nil
		end
		return resultado
	end
	
	local function embaralhar(lista)
		for i = #lista, 2, -1 do
			local j = random:NextInteger(1, i)
			lista[i], lista[j] = lista[j], lista[i]
		end
		return lista
	end
	
	local function carregarAleatorios(quantidade)
		if randomLoading or randomFetchFailed or #randomEmotes >= quantidade then
			return false, nil
		end
	
		randomLoading = true
		local progressToken = iniciarProgresso()
		atualizarProgresso(progressToken, 0.08)
		local antes = #randomEmotes
		local necessarios = math.max(1, quantidade - antes)
		local metaCandidatos = necessarios + #favoritosComoLista("") + 10
		local limiteCatalogo = math.min(100, math.max(30, metaCandidatos * 2))
		local candidatos = {}
		local candidatosVistos = {}
		local termos = {}
	
		for _, termo in ipairs(RANDOM_SEARCH_TERMS) do
			table.insert(termos, termo)
		end
		embaralhar(termos)
	
		for _, termo in ipairs(termos) do
			for _, info in ipairs(obterCatalogo(termo, limiteCatalogo)) do
				adicionarUnico(candidatos, candidatosVistos, info[1], info[2])
			end
			atualizarProgresso(progressToken, math.min(0.55, 0.08 + (#candidatos / math.max(1, metaCandidatos)) * 0.47))
	
			if #candidatos >= metaCandidatos then
				break
			end
		end
	
		embaralhar(candidatos)
	
		local vistos = {}
		for id in pairs(favoritos) do
			vistos[id] = true
		end
		for _, info in ipairs(randomEmotes) do
			vistos[tostring(info[2])] = true
		end
	
		for _, info in ipairs(candidatos) do
			if #randomEmotes >= quantidade then
				break
			end
			adicionarUnico(randomEmotes, vistos, info[1], info[2])
			atualizarProgresso(
				progressToken,
				0.55 + (math.min(1, #randomEmotes / math.max(1, quantidade)) * 0.1)
			)
		end
	
		if #randomEmotes == antes then
			randomFetchFailed = true
		end
		randomLoading = false
		return true, progressToken
	end
	
	pesquisarCatalogo = function(texto, forcar)
		local busca = normalizarTexto(texto)
	
		if not forcar and lastRenderedQuery == busca then
			return
		end
	
		searchVersion += 1
		local minhaVersao = searchVersion
		local minhaBusca = busca
		lastRenderedQuery = busca
	
		if busca == "" then
			searchResults = {}
			local quantidadeInicial = math.max(0, INITIAL_EMOTE_COUNT - #favoritosComoLista(""))
			atualizarLista()
			task.spawn(function()
				local carregou, progressToken = carregarAleatorios(quantidadeInicial)
				if carregou then
					if normalizarTexto(search.Text) == "" then
						adicionarNovosEmotesGradualmente(progressToken)
					else
						finalizarProgresso(progressToken)
					end
				end
			end)
			return
		end
	
		local termosBusca = criarTermosBusca(busca)
		local cache = searchCache[busca]
		if cache then
			searchResults = cache
			atualizarLista()
			if not forcar then
				return
			end
		else
			local cacheParcial = obterCacheParcial(busca, termosBusca)
			searchResults = cacheParcial or {}
			atualizarLista(cacheParcial and nil or "Pesquisando emotes...")
		end
	
		task.spawn(function()
			local resultado = {}
			local vistos = {}
	
			for _, termo in ipairs(termosBusca) do
				if minhaVersao ~= searchVersion or minhaBusca ~= normalizarTexto(search.Text) then
					return
				end
	
				for _, info in ipairs(obterCatalogo(termo, SEARCH_QUERY_LIMIT)) do
					adicionarUnico(resultado, vistos, info[1], info[2])
					if #resultado >= SEARCH_RESULTS_LIMIT then
						break
					end
				end
				if #resultado >= SEARCH_RESULTS_LIMIT then
					break
				end
			end
	
			-- Guarda consultas anteriores mesmo quando o usuário já digitou outra letra.
			-- Isso permite filtrar progressivamente sem apagar a lista a cada tecla.
			searchCache[busca] = resultado
	
			if minhaVersao ~= searchVersion or minhaBusca ~= normalizarTexto(search.Text) then
				return
			end
	
			searchResults = resultado
			if #resultado == 0 and #favoritosComoLista(busca, termosBusca) == 0 then
				atualizarLista("Nenhum emote encontrado.")
			else
				atualizarLista()
			end
		end)
	end
	
	-- Carrega os emotes equipados do jogador como favoritos iniciais.
	local function carregarEmotesDoPlayer()
		local ok, desc = pcall(function()
			return Players:GetHumanoidDescriptionFromUserId(LocalPlayer.UserId)
		end)
	
		if ok and desc then
			local okEmotes, emotesDoJogador = pcall(function()
				return desc:GetEmotes()
			end)
	
			if okEmotes and type(emotesDoJogador) == "table" then
				for nome, ids in pairs(emotesDoJogador) do
					if type(ids) == "table" then
						for _, id in ipairs(ids) do
							local numero = tonumber(id)
							if idValido(numero) and not favoritos[tostring(numero)] then
								favoritos[tostring(numero)] = { limparNome(nome), numero }
							end
						end
					else
						local numero = tonumber(ids)
						if idValido(numero) and not favoritos[tostring(numero)] then
							favoritos[tostring(numero)] = { limparNome(nome), numero }
						end
					end
				end
				salvarFavoritos()
			end
		end
	
		pesquisarCatalogo(search.Text)
	end
	
	favButton.Activated:Connect(function()
		-- A estrela não troca de aba: ela leva aos favoritos, que ficam no topo da lista.
		scroll.CanvasPosition = Vector2.new(0, 0)
	end)
	
	closeButton.Activated:Connect(function()
		emoteBox.Visible = false
	end)
	
	local debounceVersion = 0
	search:GetPropertyChangedSignal("Text"):Connect(function()
		debounceVersion += 1
		local minhaVersao = debounceVersion
	
		task.delay(0.15, function()
			if minhaVersao == debounceVersion then
				pesquisarCatalogo(search.Text)
			end
		end)
	end)
	
	scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		local fim = scroll.CanvasPosition.Y + scroll.AbsoluteSize.Y
		if fim >= scroll.AbsoluteCanvasSize.Y - 100
			and normalizarTexto(search.Text) == ""
			and not randomLoading
			and not randomLoadQueued then
			randomLoadQueued = true
			task.spawn(function()
				local quantidadeAtual = math.max(#randomEmotes, INITIAL_EMOTE_COUNT - #favoritosComoLista(""))
				local carregou, progressToken = carregarAleatorios(quantidadeAtual + RANDOM_BATCH_SIZE)
				if carregou then
					if normalizarTexto(search.Text) == "" then
						adicionarNovosEmotesGradualmente(progressToken)
					else
						finalizarProgresso(progressToken)
					end
				end
				randomLoadQueued = false
			end)
		end
	end)
	
	local function obterTeclaDoTexto(texto)
		if type(texto) ~= "string" then
			return nil
		end
	
		local nome = string.upper(texto)
		if #nome ~= 1 then
			return nil
		end
	
		local codigo = string.byte(nome)
		if not codigo
			or not ((codigo >= 48 and codigo <= 57) or (codigo >= 65 and codigo <= 90)) then
			return nil
		end
	
		return Enum.KeyCode[nome]
	end
	
	local function atualizarAtalho()
		if not keyButton or not keyButton.Parent then
			return
		end
	
		atualizandoTextoTecla = true
		keyButton.Text = teclaAtalho and teclaAtalho.Name or "-"
		atualizandoTextoTecla = false
	end
	
	local function mostrarTeclaUsada()
		if not keyButton or not keyButton.Parent then
			return
		end
	
		avisoNumero += 1
		local meuAviso = avisoNumero
	
		atualizandoTextoTecla = true
		keyButton.Text = "USADA"
		atualizandoTextoTecla = false
	
		task.delay(1.2, function()
			if meuAviso == avisoNumero and keyButton.Parent then
				atualizarAtalho()
			end
		end)
	end
	
	local function definirTecla(keyCode)
		if not keyCode or keyCode == Enum.KeyCode.Unknown then
			return false
		end
	
		local nome = keyCode.Name
		if obterTeclaDoTexto(nome) ~= keyCode then
			return false
		end
	
		local dono = _G.HPX_Atalhos[nome]
		if dono and dono ~= ATALHO_OWNER then
			escolhendoTecla = false
			mostrarTeclaUsada()
			return false
		end
	
		if teclaAtalho and _G.HPX_Atalhos[teclaAtalho.Name] == ATALHO_OWNER then
			_G.HPX_Atalhos[teclaAtalho.Name] = nil
		end
	
		teclaAtalho = keyCode
		_G.HPX_Atalhos[nome] = ATALHO_OWNER
		escolhendoTecla = false
		avisoNumero += 1
		atualizarAtalho()
	
		if keyButton:IsA("TextBox") and keyButton:IsFocused() then
			keyButton:ReleaseFocus()
		end
	
		return true
	end
	
	local function alternarPainel()
		emoteBox.Visible = not emoteBox.Visible
		if emoteBox.Visible then
			pesquisarCatalogo(search.Text)
		end
	end
	
	button.Activated:Connect(alternarPainel)
	
	if keyButton:IsA("TextBox") then
		keyButton.TextEditable = true
		keyButton.ClearTextOnFocus = false
	
		keyButton:GetPropertyChangedSignal("Text"):Connect(function()
			if atualizandoTextoTecla then
				return
			end
	
			local primeiroCaractere = string.upper((keyButton.Text or ""):sub(1, 1))
			local tecla = obterTeclaDoTexto(primeiroCaractere)
	
			atualizandoTextoTecla = true
			keyButton.Text = tecla and primeiroCaractere or ""
			atualizandoTextoTecla = false
	
			if tecla then
				definirTecla(tecla)
			end
		end)
	
		keyButton.FocusLost:Connect(function()
			if keyButton.Text ~= "USADA" then
				atualizarAtalho()
			end
		end)
	else
		keyButton.Activated:Connect(function()
			escolhendoTecla = true
			keyButton.Text = "..."
		end)
	end
	
	UIS.InputBegan:Connect(function(input, gameProcessed)
		if input.UserInputType ~= Enum.UserInputType.Keyboard then
			return
		end
	
		if escolhendoTecla then
			if input.KeyCode == Enum.KeyCode.Escape then
				escolhendoTecla = false
				atualizarAtalho()
				return
			end
	
			definirTecla(obterTeclaDoTexto(input.KeyCode.Name))
			return
		end
	
		if gameProcessed or UIS:GetFocusedTextBox() then
			return
		end
	
		if teclaAtalho
			and input.KeyCode == teclaAtalho
			and _G.HPX_Atalhos[teclaAtalho.Name] == ATALHO_OWNER then
			alternarPainel()
		end
	end)
	
	script.Destroying:Connect(function()
		if teclaAtalho and _G.HPX_Atalhos[teclaAtalho.Name] == ATALHO_OWNER then
			_G.HPX_Atalhos[teclaAtalho.Name] = nil
		end
	end)
	
	atualizarAtalho()
	
	-- ARRASTAR O PAINEL PELO TOPO
	do
		local dragDetector = Instance.new("UIDragDetector")
		dragDetector.DragStyle = Enum.UIDragDetectorDragStyle.TranslatePlane
		dragDetector.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		dragDetector.Parent = topBar
	
		local inicioArraste
		local posicaoInicial
	
		local function posicionarPainel(posicao, deslocamento)
			local tela = gui.AbsoluteSize
			if tela.X <= 0 or tela.Y <= 0 then
				return
			end
	
			local tamanho = emoteBox.AbsoluteSize
			local ancora = emoteBox.AnchorPoint
			local minX = tamanho.X * ancora.X
			local minY = tamanho.Y * ancora.Y
			local x = math.clamp(
				posicao.X.Scale * tela.X + posicao.X.Offset + deslocamento.X,
				minX,
				minX + math.max(0, tela.X - tamanho.X)
			)
			local y = math.clamp(
				posicao.Y.Scale * tela.Y + posicao.Y.Offset + deslocamento.Y,
				minY,
				minY + math.max(0, tela.Y - tamanho.Y)
			)
	
			emoteBox.Position = UDim2.fromScale(x / tela.X, y / tela.Y)
		end
	
		dragDetector.DragStart:Connect(function(posicao)
			inicioArraste = posicao
			posicaoInicial = emoteBox.Position
		end)
	
		dragDetector.DragContinue:Connect(function(posicao)
			if inicioArraste and emoteBox.Visible then
				posicionarPainel(posicaoInicial, posicao - inicioArraste)
			end
		end)
	
		dragDetector.DragEnd:Connect(function()
			inicioArraste = nil
		end)
	
		emoteBox:GetPropertyChangedSignal("Visible"):Connect(function()
			inicioArraste = nil
		end)
	
		local function ajustarLimites()
			if emoteBox.Parent then
				posicionarPainel(emoteBox.Position, Vector2.zero)
			end
		end
	
		emoteBox:GetPropertyChangedSignal("AbsoluteSize"):Connect(ajustarLimites)
		local telaConnection = gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			task.defer(ajustarLimites)
		end)
		emoteBox.Destroying:Once(function()
			telaConnection:Disconnect()
		end)
	end
	
	task.spawn(carregarEmotesDoPlayer)
	
end
local function OPHFPLH_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.movi.ScrollingFrame.waterButton.cliente
    local script = Instance.new("LocalScript")
    script.Name = "cliente"
    script.Parent = Converted["_waterButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- LocalScript para ficar dentro de waterButton.
-- O botao ativa/desativa o andar na agua e o keybutton define um atalho.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local button = script.Parent
local player = assert(Players.LocalPlayer, "Execute no cliente Roblox")
local env = type(getgenv) == "function" and getgenv() or _G

if type(env.RoVibesWaterPanel) == "table" and type(env.RoVibesWaterPanel.Shutdown) == "function" then
    pcall(env.RoVibesWaterPanel.Shutdown)
    env.RoVibesWaterPanel = nil
end

_G.HPX_Atalhos = _G.HPX_Atalhos or {}
local OWNER = "AndarAgua"
local CONFIG = {
    WaterTile = 4,
    WaterInterval = 0.28,
    TerrainRefreshInterval = 0.45,
    WaterRadius = 24,
    WaterDepth = 20,
    WaterHeight = 12,
    MaxWaterTiles = 64,
    WaterPartRadius = 20,
}

local state = {
    alive = true,
    active = false,
    featureConns = {},
    uiConns = {},
    tiles = {},
    changedParts = {},
    waterClock = 0,
    terrainClock = CONFIG.TerrainRefreshInterval,
    lastSamplePosition = nil,
    overlapParams = OverlapParams.new(),
}
state.overlapParams.FilterType = Enum.RaycastFilterType.Exclude
state.overlapParams.MaxParts = 128

local keyButton = button:FindFirstChild("keybutton", true)
    or button:FindFirstChild("keybuton", true)
    or button:FindFirstChild("key", true)
    or button:FindFirstChild("tecla", true)

local originalColor = button.BackgroundColor3
local activeColor = Color3.fromRGB(0, 170, 0)
local activeState = env.RoVibesWaterActive == true
local chosenKey = nil
local capturingKey = false
local changingKeyText = false
local warningSequence = 0

local function connectTo(bucket, signal, callback)
    local connection = signal:Connect(callback)
    bucket[#bucket + 1] = connection
    return connection
end

local function disconnectBucket(bucket)
    for _, connection in ipairs(bucket) do
        pcall(function()
            connection:Disconnect()
        end)
    end
    table.clear(bucket)
end

local function restoreChangedParts()
    for part, previous in pairs(state.changedParts) do
        if part.Parent then
            pcall(function()
                part.CanCollide = previous
            end)
        end
    end
    table.clear(state.changedParts)
end

local function isWaterPart(part)
    return part:IsA("BasePart")
        and part.Transparency < 0.98
        and string.find(string.lower(part.Name), "water", 1, true) ~= nil
end

local function scanNearbyWaterParts(character, rootPart)
    state.overlapParams.FilterDescendantsInstances = { character }
    local seen = {}
    local boxCFrame = rootPart.CFrame * CFrame.new(0, 0.5, 0)
    local boxSize = Vector3.new(CONFIG.WaterPartRadius, 5, CONFIG.WaterPartRadius)

    for _, part in ipairs(workspace:GetPartBoundsInBox(boxCFrame, boxSize, state.overlapParams)) do
        if isWaterPart(part) then
            seen[part] = true
            if state.changedParts[part] == nil and part.CanCollide == false then
                state.changedParts[part] = false
            end
            if state.changedParts[part] ~= nil then
                part.CanCollide = true
            end
        end
    end

    for part, previous in pairs(state.changedParts) do
        if not seen[part] or not part.Parent then
            if part.Parent then
                pcall(function()
                    part.CanCollide = previous
                end)
            end
            state.changedParts[part] = nil
        end
    end
end

local function updateTiles(surfaces)
    local count = math.min(#surfaces, CONFIG.MaxWaterTiles)
    for index = 1, count do
        local tile = state.tiles[index]
        if not tile then
            tile = Instance.new("Part")
            tile.Name = "RoVibesWaterTile"
            tile.Anchored = true
            tile.CanCollide = true
            tile.CanQuery = false
            tile.CanTouch = false
            tile.Transparency = 1
            tile.Size = Vector3.new(CONFIG.WaterTile, 1, CONFIG.WaterTile)
            tile.Parent = workspace
            state.tiles[index] = tile
        end

        local surface = surfaces[index]
        tile.CFrame = CFrame.new(surface.x, surface.y - 0.5, surface.z)
        tile.CanCollide = true
    end

    for index = count + 1, #state.tiles do
        state.tiles[index].CanCollide = false
    end
end

local function sampleTerrain(position)
    local region = Region3.new(
        Vector3.new(position.X - CONFIG.WaterRadius, position.Y - CONFIG.WaterDepth, position.Z - CONFIG.WaterRadius),
        Vector3.new(position.X + CONFIG.WaterRadius, position.Y + CONFIG.WaterHeight, position.Z + CONFIG.WaterRadius)
    ):ExpandToGrid(CONFIG.WaterTile)

    local ok, materials, occupancy = pcall(function()
        return workspace.Terrain:ReadVoxels(region, CONFIG.WaterTile)
    end)
    if not ok or not materials or not materials[1] or not materials[1][1] then
        return
    end

    local base = region.CFrame.Position - region.Size / 2
    local surfaces = {}
    for x = 1, #materials do
        for z = 1, #materials[x][1] do
            for y = #materials[x], 1, -1 do
                local material = materials[x][y][z]
                if material == Enum.Material.Water and occupancy[x][y][z] > 0.05 then
                    if y == #materials[x] or materials[x][y + 1][z] == Enum.Material.Air then
                        local px = base.X + (x - 0.5) * CONFIG.WaterTile
                        local pz = base.Z + (z - 0.5) * CONFIG.WaterTile
                        surfaces[#surfaces + 1] = {
                            x = px,
                            z = pz,
                            y = base.Y + (y - 1) * CONFIG.WaterTile + occupancy[x][y][z] * CONFIG.WaterTile,
                            distance = (px - position.X) ^ 2 + (pz - position.Z) ^ 2,
                        }
                    end
                    break
                elseif material ~= Enum.Material.Air then
                    break
                end
            end
        end
    end

    table.sort(surfaces, function(a, b)
        return a.distance < b.distance
    end)
    updateTiles(surfaces)
end

local function waterStep(deltaTime)
    local character = player.Character
    local rootPart = character and character:FindFirstChild("HumanoidRootPart")
    if not rootPart then
        state.lastSamplePosition = nil
        return
    end

    scanNearbyWaterParts(character, rootPart)
    state.terrainClock += deltaTime
    local position = rootPart.Position
    local movedEnough = not state.lastSamplePosition
        or (position - state.lastSamplePosition).Magnitude >= 3
    if state.terrainClock >= CONFIG.TerrainRefreshInterval or movedEnough then
        state.terrainClock = 0
        state.lastSamplePosition = position
        sampleTerrain(position)
    end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid and humanoid:GetState() == Enum.HumanoidStateType.Swimming then
        local velocity = rootPart.AssemblyLinearVelocity
        if velocity.Y < 25 then
            rootPart.AssemblyLinearVelocity = Vector3.new(velocity.X, 42, velocity.Z)
        end
    end
end

local function clearWater()
    disconnectBucket(state.featureConns)

    for _, tile in ipairs(state.tiles) do
        if tile and tile.Parent then
            tile:Destroy()
        end
    end
    table.clear(state.tiles)
    restoreChangedParts()
    state.waterClock = 0
    state.terrainClock = CONFIG.TerrainRefreshInterval
    state.lastSamplePosition = nil
end

local function setButton(active)
    button.BackgroundColor3 = active and activeColor or originalColor
    button:SetAttribute("HPXWaterActive", active)
end

local function setActive(active)
    clearWater()
    activeState = active == true
    state.active = activeState
    env.RoVibesWaterActive = activeState

    if activeState then
        connectTo(state.featureConns, RunService.Heartbeat, function(deltaTime)
            if not state.alive or not state.active then
                return
            end
            state.waterClock += deltaTime
            if state.waterClock < CONFIG.WaterInterval then
                return
            end
            state.waterClock = 0
            local ok, err = pcall(waterStep, deltaTime)
            if not ok then
                warn("[HPX Agua] Falha: " .. tostring(err))
            end
        end)
    end

    setButton(activeState)
end

local function keyName(keyCode)
    if not keyCode then
        return nil
    end
    local numberNames = {
        Zero = "0", One = "1", Two = "2", Three = "3", Four = "4",
        Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9",
    }
    return numberNames[keyCode.Name] or keyCode.Name
end

local function parseKey(text)
    local value = string.upper((text or ""):sub(1, 1))
    if #value ~= 1 then
        return nil
    end

    local code = string.byte(value)
    if code >= 48 and code <= 57 then
        local names = { "Zero", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine" }
        return Enum.KeyCode[names[code - 47]]
    end
    if code >= 65 and code <= 90 then
        return Enum.KeyCode[value]
    end
    return nil
end

local function refreshKeyText()
    if not keyButton or not keyButton.Parent then
        return
    end
    changingKeyText = true
    keyButton.Text = chosenKey and keyName(chosenKey) or "-"
    changingKeyText = false
end

local function setKey(keyCode)
    if not keyCode or keyCode == Enum.KeyCode.Unknown then
        return false
    end

    local visibleName = keyName(keyCode)
    local owner = _G.HPX_Atalhos[visibleName]
    if owner and owner ~= OWNER then
        warningSequence += 1
        local sequence = warningSequence
        if keyButton then
            changingKeyText = true
            keyButton.Text = "USADA"
            changingKeyText = false
        end
        task.delay(1.2, function()
            if sequence == warningSequence then
                refreshKeyText()
            end
        end)
        return false
    end

    if chosenKey then
        local oldName = keyName(chosenKey)
        if _G.HPX_Atalhos[oldName] == OWNER then
            _G.HPX_Atalhos[oldName] = nil
        end
    end

    chosenKey = keyCode
    _G.HPX_Atalhos[visibleName] = OWNER
    capturingKey = false
    refreshKeyText()
    if keyButton and keyButton:IsA("TextBox") and keyButton:IsFocused() then
        keyButton:ReleaseFocus()
    end
    return true
end

local function shutdown()
    if not state.alive then
        return
    end
    state.alive = false
    state.active = false
    clearWater()
    disconnectBucket(state.uiConns)
    setButton(false)

    if chosenKey and _G.HPX_Atalhos[keyName(chosenKey)] == OWNER then
        _G.HPX_Atalhos[keyName(chosenKey)] = nil
    end
end

connectTo(state.uiConns, button.Activated, function()
    if not capturingKey and state.alive then
        setActive(not activeState)
    end
end)

if keyButton and keyButton:IsA("TextBox") then
    keyButton.TextEditable = true
    keyButton.ClearTextOnFocus = false
    local initialKey = parseKey(keyButton.Text)
    if initialKey then
        setKey(initialKey)
    end

    connectTo(state.uiConns, keyButton:GetPropertyChangedSignal("Text"), function()
        if changingKeyText then
            return
        end
        local first = string.upper((keyButton.Text or ""):sub(1, 1))
        local keyCode = parseKey(first)
        changingKeyText = true
        keyButton.Text = keyCode and first or ""
        changingKeyText = false
        if keyCode then
            setKey(keyCode)
        end
    end)
    connectTo(state.uiConns, keyButton.FocusLost, refreshKeyText)
elseif keyButton and keyButton:IsA("TextButton") then
    local initialKey = parseKey(keyButton.Text)
    if initialKey then
        setKey(initialKey)
    end
    connectTo(state.uiConns, keyButton.Activated, function()
        capturingKey = true
        keyButton.Text = "..."
    end)
end

connectTo(state.uiConns, UserInputService.InputBegan, function(input, gameProcessed)
    if input.UserInputType ~= Enum.UserInputType.Keyboard then
        return
    end

    if capturingKey then
        if input.KeyCode == Enum.KeyCode.Escape then
            capturingKey = false
            refreshKeyText()
        else
            setKey(input.KeyCode)
        end
        return
    end

    if gameProcessed or UserInputService:GetFocusedTextBox() then
        return
    end
    if chosenKey and input.KeyCode == chosenKey and _G.HPX_Atalhos[keyName(chosenKey)] == OWNER then
        setActive(not activeState)
    end
end)

connectTo(state.uiConns, button.Destroying, shutdown)
setActive(activeState)

end
local function UPWT_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.movi.ScrollingFrame.RunButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_RunButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- HPX CORRER | Interface 100% Scale | LocalScript dentro de RunButton
	-- Mantem FlyAtivo, atalho exclusivo, speedBox e slider.
	local Players = game:GetService('Players')
	local UIS = game:GetService('UserInputService')
	local RunService = game:GetService('RunService')
	local player = Players.LocalPlayer
	local runButton = script.Parent
	assert(runButton:IsA('GuiButton'), 'O script deve ficar dentro do RunButton (TextButton/ImageButton).')
	
	_G.HPX_Atalhos = _G.HPX_Atalhos or {}
	local OWNER = 'Correr'
	local MIN_SPEED, MAX_SPEED, DEFAULT_SPEED = 16, 500, 50
	local BASE_WALK_SPEED = 16
	local velocidade = DEFAULT_SPEED
	local correndo, teclaAtual, atualizandoTecla, arrastando = false, nil, false, false
	local corOriginal, corAtiva = runButton.BackgroundColor3, Color3.fromRGB(0,170,0)
	local conexoes = {}
	local function conectar(signal, fn)
		local c = signal:Connect(fn)
		table.insert(conexoes,c)
		return c
	end
	
	local mainFrame = runButton:FindFirstAncestor('mainFrame')
	local flyState
	if mainFrame then
		local stalker = mainFrame:FindFirstChild('stalker')
		local cmds = stalker and stalker:FindFirstChild('Cmds',true)
		if cmds then
			flyState = cmds:FindFirstChild('FlyAtivo')
			if not flyState then
				flyState = Instance.new('BoolValue')
				flyState.Name = 'FlyAtivo'
				flyState.Parent = cmds
			end
		end
	end
	
	-- Remove controles antigos criados por versoes anteriores para evitar sobreposicao.
	for _, obj in ipairs(runButton:GetChildren()) do
		if obj.Name == 'HPX_RunLayout' then obj:Destroy() end
	end
	for _, nome in ipairs({'speed','keybutton','key'}) do
		local antigo = runButton:FindFirstChild(nome)
		if antigo and antigo:IsA('GuiObject') then antigo.Visible = false end
	end
	runButton.Text = ''
	runButton.ClipsDescendants = true
	runButton.AutoButtonColor = false
	
	local function criar(classe, nome, parent, props)
		local obj = Instance.new(classe)
		obj.Name = nome
		for k,v in pairs(props) do obj[k]=v end
		obj.Parent = parent
		return obj
	end
	local function arredondar(obj, pixels)
		criar('UICorner','Corner',obj,{CornerRadius=UDim.new(0,pixels)})
	end
	local function textoResponsivo(obj, maxSize, minSize)
		obj.TextScaled = true
		criar('UITextSizeConstraint','TextLimit',obj,{MinTextSize=minSize,MaxTextSize=maxSize})
	end
	local layout = criar('Frame','HPX_RunLayout',runButton,{
		BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Position=UDim2.fromScale(0,0),
		ClipsDescendants=true,Active=false
	})
	local titulo = criar('TextLabel','Titulo',layout,{
		BackgroundTransparency=1,Position=UDim2.fromScale(.065,.095),Size=UDim2.fromScale(.61,.38),
		Text='Correr',Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),
		TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center
	})
	textoResponsivo(titulo,23,8)
	
	local keyBox = criar('TextBox','Atalho',layout,{
		Position=UDim2.fromScale(.755,.12),Size=UDim2.fromScale(.19,.39),
		BackgroundColor3=Color3.fromRGB(34,43,64),BorderSizePixel=0,
		Text='',PlaceholderText='-',PlaceholderColor3=Color3.fromRGB(220,225,235),Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),
		TextXAlignment=Enum.TextXAlignment.Center,ClearTextOnFocus=false,
		TextEditable=true,ZIndex=3
	})
	arredondar(keyBox,8)
	textoResponsivo(keyBox,17,7)
	
	local track = criar('Frame','Barra',layout,{
		Position=UDim2.fromScale(.075,.695),Size=UDim2.fromScale(.54,.125),
		BackgroundColor3=Color3.fromRGB(34,43,64),BorderSizePixel=0,Active=true,ZIndex=2
	})
	arredondar(track,100)
	local fill = criar('Frame','Preenchimento',track,{
		Position=UDim2.fromScale(0,0),Size=UDim2.fromScale(0,1),
		BackgroundColor3=Color3.fromRGB(0,170,255),BorderSizePixel=0,ZIndex=3
	})
	arredondar(fill,100)
	local knob = criar('Frame','Bolinha',track,{
		AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(0,.5),
		Size=UDim2.fromScale(.115,2.0),BackgroundColor3=Color3.fromRGB(245,247,255),
		BorderSizePixel=0,Active=true,ZIndex=4
	})
	criar('UIAspectRatioConstraint','Circular',knob,{AspectRatio=1,AspectType=Enum.AspectType.FitWithinMaxSize})
	arredondar(knob,100)
	
	local speedBox = criar('TextBox','Valor',layout,{
		Position=UDim2.fromScale(.675,.615),Size=UDim2.fromScale(.27,.285),
		BackgroundColor3=Color3.fromRGB(34,43,64),BorderSizePixel=0,
		Text='50',Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),
		ClearTextOnFocus=false,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=3
	})
	arredondar(speedBox,8)
	textoResponsivo(speedBox,16,7)
	
	local function humanoid()
		local char = player.Character
		local h = char and char:FindFirstChildOfClass('Humanoid')
		return h and h.Health > 0 and h or nil
	end
	local function walkSpeed()
		return math.clamp(velocidade,BASE_WALK_SPEED,MAX_SPEED)
	end
	local function atualizarVisual()
		runButton.BackgroundColor3 = correndo and corAtiva or corOriginal
	end
	local function atualizarBarra()
		local p = math.clamp((velocidade-MIN_SPEED)/(MAX_SPEED-MIN_SPEED),0,1)
		fill.Size = UDim2.fromScale(p,1)
		knob.Position = UDim2.fromScale(p,.5)
		if not speedBox:IsFocused() then speedBox.Text = tostring(velocidade) end
	end
	local function definirVelocidade(valor)
		if not valor then return end
		velocidade = math.clamp(math.floor(valor+.5),MIN_SPEED,MAX_SPEED)
		atualizarBarra()
		if correndo then
			local h = humanoid()
			if h then h.WalkSpeed = walkSpeed() end
		end
	end
	local function desligar()
		correndo=false
		local h=humanoid()
		if h then h.WalkSpeed=BASE_WALK_SPEED end
		atualizarVisual()
	end
	local function alternar()
		if correndo then desligar(); return end
		if flyState and flyState.Value then return end
		local h=humanoid()
		if not h then return end
		correndo=true
		h.WalkSpeed=walkSpeed()
		atualizarVisual()
	end
	conectar(RunService.Heartbeat,function()
		if not correndo then return end
		local h=humanoid()
		local alvo=walkSpeed()
		if h and math.abs(h.WalkSpeed-alvo)>.1 then h.WalkSpeed=alvo end
	end)
	
	local numbers = {'Zero','One','Two','Three','Four','Five','Six','Seven','Eight','Nine'}
	local function codigo(texto)
		local ch=string.upper(tostring(texto or ''):sub(1,1))
		if ch:match('^[A-Z]$') then return Enum.KeyCode[ch] end
		if ch:match('^%d$') then return Enum.KeyCode[numbers[tonumber(ch)+1]] end
		return nil
	end
	local function exibicao(key)
		if not key then return '' end
		for i,n in ipairs(numbers) do if key.Name == n then return tostring(i-1) end end
		return key.Name
	end
	local function registro()
		if type(_G.HPX_Atalhos) ~= 'table' then _G.HPX_Atalhos = {} end
		return _G.HPX_Atalhos
	end
	-- O tracinho aparece apenas como PlaceholderText quando nao ha tecla.
	local function atualizarTecla()
		atualizandoTecla=true
		keyBox.Text=exibicao(teclaAtual)
		atualizandoTecla=false
	end
	local avisoId=0
	local function definirTecla(key)
		if not key then return end
		local reg=registro()
		local nome=exibicao(key)
		local dono=reg[nome] or reg[key.Name]
		if dono and dono~=OWNER then
			avisoId+=1
			local id=avisoId
			atualizandoTecla=true;keyBox.Text='USADA';atualizandoTecla=false
			task.delay(1.2,function() if id==avisoId and keyBox.Parent then atualizarTecla() end end)
			return
		end
		avisoId+=1
		if teclaAtual then
			local velho=exibicao(teclaAtual)
			if reg[velho]==OWNER then reg[velho]=nil end
			if reg[teclaAtual.Name]==OWNER then reg[teclaAtual.Name]=nil end
		end
		teclaAtual=key
		reg[nome]=OWNER
		atualizarTecla()
		if keyBox:IsFocused() then keyBox:ReleaseFocus() end
	end
	conectar(keyBox:GetPropertyChangedSignal('Text'),function()
		if atualizandoTecla or not keyBox:IsFocused() then return end
		local key=codigo(keyBox.Text)
		if key then definirTecla(key) end
	end)
	conectar(keyBox.FocusLost,atualizarTecla)
	conectar(speedBox.FocusLost,function()
		local value=tonumber(speedBox.Text)
		if value then definirVelocidade(value) else atualizarBarra() end
	end)
	
	local function ajustarPelaTela(x)
		if track.AbsoluteSize.X<=0 then return end
		local p=math.clamp((x-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)
		definirVelocidade(MIN_SPEED+(MAX_SPEED-MIN_SPEED)*p)
	end
	for _,gui in ipairs({track,knob}) do
		conectar(gui.InputBegan,function(input)
			if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
				arrastando=true
				ajustarPelaTela(input.Position.X)
			end
		end)
	end
	conectar(UIS.InputChanged,function(input)
		if arrastando and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
			ajustarPelaTela(input.Position.X)
		end
	end)
	conectar(UIS.InputEnded,function(input)
		if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
			arrastando=false
		end
	end)
	conectar(runButton.Activated,function()
		if arrastando or keyBox:IsFocused() or speedBox:IsFocused() then return end
		local mouse=UIS:GetMouseLocation()
		-- Nao alternar ao clicar nos campos ou na barra.
		local function dentro(obj)
			local p,s=obj.AbsolutePosition,obj.AbsoluteSize
			return mouse.X>=p.X and mouse.X<=p.X+s.X and mouse.Y>=p.Y and mouse.Y<=p.Y+s.Y
		end
		if dentro(track) or dentro(keyBox) or dentro(speedBox) then return end
		alternar()
	end)
	conectar(UIS.InputBegan,function(input,processed)
		if processed or UIS:GetFocusedTextBox() then return end
		if teclaAtual and input.UserInputType==Enum.UserInputType.Keyboard and input.KeyCode==teclaAtual then alternar() end
	end)
	if flyState then
		conectar(flyState:GetPropertyChangedSignal('Value'),function()
			if flyState.Value and correndo then desligar() end
		end)
	end
	conectar(player.CharacterAdded,function()
		if correndo then correndo=false;atualizarVisual() end
	end)
	conectar(script.Destroying,function()
		if correndo then desligar() end
		if teclaAtual then
			local reg=registro()
			if reg[exibicao(teclaAtual)]==OWNER then reg[exibicao(teclaAtual)]=nil end
			if reg[teclaAtual.Name]==OWNER then reg[teclaAtual.Name]=nil end
		end
		for _,c in ipairs(conexoes) do c:Disconnect() end
	end)
	
	atualizarBarra()
	atualizarTecla()
	atualizarVisual()
	print('[HPX CORRER] Scale pronto. Atalho e velocidade configuraveis.')
	
end
local function UIODM_fake_script() -- Fake Script: StarterGui.ScreenGui.mainFrame.movi.ScrollingFrame.GirarButton.LocalScript
    local script = Instance.new("LocalScript")
    script.Name = "LocalScript"
    script.Parent = Converted["_GirarButton"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- HPX GIRAR | Visual identico ao Correr, em Scale | LocalScript dentro de GirarButton
	-- Mantem FlyAtivo, atalho exclusivo, speedBox e slider.
	local Players = game:GetService('Players')
	local UIS = game:GetService('UserInputService')
	local RunService = game:GetService('RunService')
	local player = Players.LocalPlayer
	local girarButton = script.Parent
	assert(girarButton:IsA('GuiButton'), 'O script deve ficar dentro do GirarButton (TextButton/ImageButton).')
	
	_G.HPX_Atalhos = _G.HPX_Atalhos or {}
	local OWNER = 'Girar'
	local MIN_SPEED, MAX_SPEED, DEFAULT_SPEED = 50, 500, 50
	-- O ID 109911619869564 e um ITEM de catalogo do tipo EmoteAnimation.
	-- Nao funciona diretamente com Animator:LoadAnimation().
	-- Use o emote Spin equipado no avatar, ou informe abaixo um ID de CLIP valido.
	local CLIP_ANIMACAO_ID = ""  -- exemplo: "rbxassetid://SEU_ID_DE_ANIMACAO"
	local NOME_EMOTE_EQUIPADO = "Spin"
	local EMOTE_CATALOGO_ID = 109911619869564
	local velocidade = DEFAULT_SPEED
	local function velocidadeAnimacao() return velocidade / DEFAULT_SPEED end
	local girando, teclaAtual, atualizandoTecla, arrastando = false, nil, false, false
	local trackAnimacao = nil
	local rotacaoConnection, autoRotateAnterior = nil, nil
	local corOriginal, corAtiva = girarButton.BackgroundColor3, Color3.fromRGB(0,170,0)
	local conexoes = {}
	local function conectar(signal, fn)
		local c = signal:Connect(fn)
		table.insert(conexoes,c)
		return c
	end
	
	local mainFrame = girarButton:FindFirstAncestor('mainFrame')
	local flyState
	if mainFrame then
		local stalker = mainFrame:FindFirstChild('stalker')
		local cmds = stalker and stalker:FindFirstChild('Cmds',true)
		if cmds then
			flyState = cmds:FindFirstChild('FlyAtivo')
			if not flyState then
				flyState = Instance.new('BoolValue')
				flyState.Name = 'FlyAtivo'
				flyState.Parent = cmds
			end
		end
	end
	
	-- Remove controles antigos criados por versoes anteriores para evitar sobreposicao.
	for _, obj in ipairs(girarButton:GetChildren()) do
		if obj.Name == 'HPX_GirarLayout' or obj.Name:match('^HPX_Girar') then obj:Destroy() end
	end
	for _, nome in ipairs({'speed','keybutton','key'}) do
		local antigo = girarButton:FindFirstChild(nome)
		if antigo and antigo:IsA('GuiObject') then antigo.Visible = false end
	end
	girarButton.Text = ''
	girarButton.ClipsDescendants = true
	girarButton.AutoButtonColor = false
	
	local function criar(classe, nome, parent, props)
		local obj = Instance.new(classe)
		obj.Name = nome
		for k,v in pairs(props) do obj[k]=v end
		obj.Parent = parent
		return obj
	end
	local function arredondar(obj, pixels)
		criar('UICorner','Corner',obj,{CornerRadius=UDim.new(0,pixels)})
	end
	local function textoResponsivo(obj, maxSize, minSize)
		obj.TextScaled = true
		criar('UITextSizeConstraint','TextLimit',obj,{MinTextSize=minSize,MaxTextSize=maxSize})
	end
	local layout = criar('Frame','HPX_GirarLayout',girarButton,{
		BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Position=UDim2.fromScale(0,0),
		ClipsDescendants=true,Active=false
	})
	local titulo = criar('TextLabel','Titulo',layout,{
		BackgroundTransparency=1,Position=UDim2.fromScale(.065,.095),Size=UDim2.fromScale(.61,.38),
		Text='Girar',Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),
		TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center
	})
	textoResponsivo(titulo,23,8)
	
	local keyBox = criar('TextBox','Atalho',layout,{
		Position=UDim2.fromScale(.755,.12),Size=UDim2.fromScale(.19,.39),
		BackgroundColor3=Color3.fromRGB(34,43,64),BorderSizePixel=0,
		Text='',PlaceholderText='-',PlaceholderColor3=Color3.fromRGB(220,225,235),Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),
		TextXAlignment=Enum.TextXAlignment.Center,ClearTextOnFocus=false,
		TextEditable=true,ZIndex=3
	})
	arredondar(keyBox,8)
	textoResponsivo(keyBox,17,7)
	
	local track = criar('Frame','Barra',layout,{
		Position=UDim2.fromScale(.075,.695),Size=UDim2.fromScale(.54,.125),
		BackgroundColor3=Color3.fromRGB(34,43,64),BorderSizePixel=0,Active=true,ZIndex=2
	})
	arredondar(track,100)
	local fill = criar('Frame','Preenchimento',track,{
		Position=UDim2.fromScale(0,0),Size=UDim2.fromScale(0,1),
		BackgroundColor3=Color3.fromRGB(0,170,255),BorderSizePixel=0,ZIndex=3
	})
	arredondar(fill,100)
	local knob = criar('Frame','Bolinha',track,{
		AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(0,.5),
		Size=UDim2.fromScale(.115,2.0),BackgroundColor3=Color3.fromRGB(245,247,255),
		BorderSizePixel=0,Active=true,ZIndex=4
	})
	criar('UIAspectRatioConstraint','Circular',knob,{AspectRatio=1,AspectType=Enum.AspectType.FitWithinMaxSize})
	arredondar(knob,100)
	
	local speedBox = criar('TextBox','Valor',layout,{
		Position=UDim2.fromScale(.675,.615),Size=UDim2.fromScale(.27,.285),
		BackgroundColor3=Color3.fromRGB(34,43,64),BorderSizePixel=0,
		Text='50',Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),
		ClearTextOnFocus=false,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=3
	})
	arredondar(speedBox,8)
	textoResponsivo(speedBox,16,7)
	
	local function humanoid()
		local char = player.Character
		local h = char and char:FindFirstChildOfClass('Humanoid')
		return h and h.Health > 0 and h or nil
	end
	local function atualizarVisual()
		girarButton.BackgroundColor3 = girando and corAtiva or corOriginal
	end
	local function atualizarBarra()
		local p = math.clamp((velocidade-MIN_SPEED)/(MAX_SPEED-MIN_SPEED),0,1)
		fill.Size = UDim2.fromScale(p,1)
		knob.Position = UDim2.fromScale(p,.5)
		if not speedBox:IsFocused() then speedBox.Text = tostring(velocidade) end
	end
	local function definirVelocidade(valor)
		if not valor then return end
		velocidade = math.clamp(math.floor(valor+.5),MIN_SPEED,MAX_SPEED)
		atualizarBarra()
		if trackAnimacao and trackAnimacao.IsPlaying then
			trackAnimacao:AdjustSpeed(velocidadeAnimacao())
		end
	end
	local function iniciarRotacao()
		if rotacaoConnection then rotacaoConnection:Disconnect() end
		rotacaoConnection = RunService.RenderStepped:Connect(function(deltaTime)
			if not girando then return end
			local h = humanoid()
			local char = player.Character
			local root = char and char:FindFirstChild('HumanoidRootPart')
			if not h or not root then return end
			if trackAnimacao and trackAnimacao.IsPlaying then return end
			if h.AutoRotate then h.AutoRotate = false end
			local delta = math.clamp(deltaTime, 0, 0.05)
			local turn = math.rad(180) * velocidadeAnimacao() * delta
			root.CFrame = root.CFrame * CFrame.Angles(0, turn, 0)
			root.AssemblyAngularVelocity = Vector3.zero
		end)
		table.insert(conexoes, rotacaoConnection)
	end
	local function desligar()
		girando=false
		if rotacaoConnection then
			rotacaoConnection:Disconnect()
			rotacaoConnection = nil
		end
		if trackAnimacao then
			pcall(function() trackAnimacao:Stop(.12) end)
			trackAnimacao = nil
		end
		local h = humanoid()
		if h and autoRotateAnterior ~= nil then h.AutoRotate = autoRotateAnterior end
		autoRotateAnterior = nil
		atualizarVisual()
	end
	local function iniciarAnimacao(h)
		local animator = h:FindFirstChildOfClass('Animator')
		if not animator then
			warn('[HPX GIRAR] Animator nao encontrado no Humanoid.')
			return nil
		end
		if CLIP_ANIMACAO_ID ~= '' then
			local anim = Instance.new('Animation')
			anim.AnimationId = CLIP_ANIMACAO_ID
			local ok, result = pcall(function() return animator:LoadAnimation(anim) end)
			anim:Destroy()
			if not ok then
				warn('[HPX GIRAR] Falha ao carregar clip:', result)
				return nil
			end
			result.Looped = true
			result.Priority = Enum.AnimationPriority.Action
			result:Play(.1,1,velocidadeAnimacao())
			return result
		end
		-- O asset e um emote de catalogo, e nao um AnimationId.
		-- Tenta registra-lo no HumanoidDescription ANTES de tocar.
		-- A plataforma ainda pode exigir posse/permissao e permissao do jogo.
		local descricao = h:FindFirstChildOfClass('HumanoidDescription')
		if descricao then
			local jaExiste = false
			local okLista, emotes = pcall(function() return descricao:GetEmotes() end)
			if okLista and type(emotes) == 'table' then
				for _, ids in pairs(emotes) do
					for _, id in ipairs(ids) do
						if tonumber(id) == EMOTE_CATALOGO_ID then jaExiste = true end
					end
				end
			end
			if not jaExiste then
				local okAdicionar, erroAdicionar = pcall(function()
					descricao:AddEmote(NOME_EMOTE_EQUIPADO, EMOTE_CATALOGO_ID)
				end)
				if not okAdicionar then
					warn('[HPX GIRAR] Nao foi possivel registrar o emote:', erroAdicionar)
				end
			end
			local okEquipados, equipados = pcall(function() return descricao:GetEquippedEmotes() end)
			if okEquipados then
				local nomes, achou = {}, false
				for _, info in ipairs(equipados) do
					local nome = typeof(info)=='table' and info.Name or info
					if type(nome)=='string' then
						table.insert(nomes,nome)
						if nome==NOME_EMOTE_EQUIPADO then achou=true end
					end
				end
				if not achou then
					if #nomes >= 8 then table.remove(nomes,8) end
					table.insert(nomes,NOME_EMOTE_EQUIPADO)
					pcall(function() descricao:SetEquippedEmotes(nomes) end)
				end
			end
		else
			warn('[HPX GIRAR] HumanoidDescription nao encontrado. Equipe Spin no avatar.')
		end
		local antes = {}
		for _, track in ipairs(animator:GetPlayingAnimationTracks()) do antes[track] = true end
		local ok, err = pcall(function() h:PlayEmoteAsync(NOME_EMOTE_EQUIPADO) end)
		if not ok then
			warn('[HPX GIRAR] Spin indisponivel neste personagem. O Roblox pode exigir emote adquirido/equipado ou impedir alteracoes locais:', err)
			return nil
		end
		for tentativa=1,12 do
			for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
				if not antes[track] and track.IsPlaying then
					track.Looped = true
					track:AdjustSpeed(velocidadeAnimacao())
					return track
				end
			end
			task.wait(.05)
		end
		warn('[HPX GIRAR] Emote acionado, mas nao foi possivel identificar a faixa para mudar sua velocidade.')
		return nil
	end
	local inicializando = false
	local function alternar()
		if girando then desligar(); return end
		if inicializando or (flyState and flyState.Value) then return end
		local h=humanoid()
		if not h then return end
		autoRotateAnterior = h.AutoRotate
		h.AutoRotate = false
		girando=true
		inicializando = true
		local track = iniciarAnimacao(h)
		inicializando = false
		trackAnimacao = track
		iniciarRotacao()
		atualizarVisual()
		if track then
			local atual = track
			conectar(track.Stopped,function()
				if trackAnimacao == atual then
					trackAnimacao = nil
				end
			end)
		end
	end
	
	local numbers = {'Zero','One','Two','Three','Four','Five','Six','Seven','Eight','Nine'}
	local function codigo(texto)
		local ch=string.upper(tostring(texto or ''):sub(1,1))
		if ch:match('^[A-Z]$') then return Enum.KeyCode[ch] end
		if ch:match('^%d$') then return Enum.KeyCode[numbers[tonumber(ch)+1]] end
		return nil
	end
	local function exibicao(key)
		if not key then return '' end
		for i,n in ipairs(numbers) do if key.Name == n then return tostring(i-1) end end
		return key.Name
	end
	local function registro()
		if type(_G.HPX_Atalhos) ~= 'table' then _G.HPX_Atalhos = {} end
		return _G.HPX_Atalhos
	end
	-- O tracinho aparece apenas como PlaceholderText quando nao ha tecla.
	local function atualizarTecla()
		atualizandoTecla=true
		keyBox.Text=exibicao(teclaAtual)
		atualizandoTecla=false
	end
	local avisoId=0
	local function definirTecla(key)
		if not key then return end
		local reg=registro()
		local nome=exibicao(key)
		local dono=reg[nome] or reg[key.Name]
		if dono and dono~=OWNER then
			avisoId+=1
			local id=avisoId
			atualizandoTecla=true;keyBox.Text='USADA';atualizandoTecla=false
			task.delay(1.2,function() if id==avisoId and keyBox.Parent then atualizarTecla() end end)
			return
		end
		avisoId+=1
		if teclaAtual then
			local velho=exibicao(teclaAtual)
			if reg[velho]==OWNER then reg[velho]=nil end
			if reg[teclaAtual.Name]==OWNER then reg[teclaAtual.Name]=nil end
		end
		teclaAtual=key
		reg[nome]=OWNER
		atualizarTecla()
		if keyBox:IsFocused() then keyBox:ReleaseFocus() end
	end
	conectar(keyBox:GetPropertyChangedSignal('Text'),function()
		if atualizandoTecla or not keyBox:IsFocused() then return end
		local key=codigo(keyBox.Text)
		if key then definirTecla(key) end
	end)
	conectar(keyBox.FocusLost,atualizarTecla)
	conectar(speedBox.FocusLost,function()
		local value=tonumber(speedBox.Text)
		if value then definirVelocidade(value) else atualizarBarra() end
	end)
	
	local function ajustarPelaTela(x)
		if track.AbsoluteSize.X<=0 then return end
		local p=math.clamp((x-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)
		definirVelocidade(MIN_SPEED+(MAX_SPEED-MIN_SPEED)*p)
	end
	for _,gui in ipairs({track,knob}) do
		conectar(gui.InputBegan,function(input)
			if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
				arrastando=true
				ajustarPelaTela(input.Position.X)
			end
		end)
	end
	conectar(UIS.InputChanged,function(input)
		if arrastando and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
			ajustarPelaTela(input.Position.X)
		end
	end)
	conectar(UIS.InputEnded,function(input)
		if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
			arrastando=false
		end
	end)
	conectar(girarButton.Activated,function()
		if arrastando or keyBox:IsFocused() or speedBox:IsFocused() then return end
		local mouse=UIS:GetMouseLocation()
		-- Nao alternar ao clicar nos campos ou na barra.
		local function dentro(obj)
			local p,s=obj.AbsolutePosition,obj.AbsoluteSize
			return mouse.X>=p.X and mouse.X<=p.X+s.X and mouse.Y>=p.Y and mouse.Y<=p.Y+s.Y
		end
		if dentro(track) or dentro(keyBox) or dentro(speedBox) then return end
		alternar()
	end)
	conectar(UIS.InputBegan,function(input,processed)
		if processed or UIS:GetFocusedTextBox() then return end
		if teclaAtual and input.UserInputType==Enum.UserInputType.Keyboard and input.KeyCode==teclaAtual then alternar() end
	end)
	if flyState then
		conectar(flyState:GetPropertyChangedSignal('Value'),function()
			if flyState.Value and girando then desligar() end
		end)
	end
	conectar(player.CharacterAdded,function()
		if girando then desligar() end
	end)
	conectar(script.Destroying,function()
		if girando then desligar() end
		if teclaAtual then
			local reg=registro()
			if reg[exibicao(teclaAtual)]==OWNER then reg[exibicao(teclaAtual)]=nil end
			if reg[teclaAtual.Name]==OWNER then reg[teclaAtual.Name]=nil end
		end
		for _,c in ipairs(conexoes) do c:Disconnect() end
	end)
	
	atualizarBarra()
	atualizarTecla()
	atualizarVisual()
	print('[HPX GIRAR] Pronto. Emote Spin ativo com giro de seguranca.')
	
end

local function runHPXLocalScript(name, callback)
	task.spawn(function()
		local ok, err = pcall(callback)
		if not ok then
			warn("[HPX] Falha no modulo " .. name .. ": " .. tostring(err))
		end
	end)
end

runHPXLocalScript("MenuButtons", BISJ_fake_script)
runHPXLocalScript("FotoConfig", CGZPJES_fake_script)
runHPXLocalScript("H", UNWXH_fake_script)
runHPXLocalScript("Config", VHTGKW_fake_script)
runHPXLocalScript("Ping", JBVCWNT_fake_script)
runHPXLocalScript("FPS", NQLTF_fake_script)
runHPXLocalScript("Platform", OPOX_fake_script)
runHPXLocalScript("Naoya", PZEJBJM_fake_script)
runHPXLocalScript("Grimory", FFRPBC_fake_script)
runHPXLocalScript("Candy", WOMKHC_fake_script)
runHPXLocalScript("Bone", FZBIE_fake_script)
runHPXLocalScript("Lobo", QEQKZND_fake_script)
runHPXLocalScript("Luck", KDMOM_fake_script)
runHPXLocalScript("Chest", AXILJIA_fake_script)
runHPXLocalScript("PumpkinGun", LWCI_fake_script)
runHPXLocalScript("Stalker", JVNXJZ_fake_script)
runHPXLocalScript("Search", OOFNH_fake_script)
runHPXLocalScript("View", CPWRSQO_fake_script)
runHPXLocalScript("Sync", GEOPQDX_fake_script)
runHPXLocalScript("Teleport", GYBZ_fake_script)
runHPXLocalScript("Carinho", SKITDLY_fake_script)
runHPXLocalScript("Presence", OVGCELV_fake_script)
runHPXLocalScript("Chat", WITQIG_fake_script)
runHPXLocalScript("Shortcuts", SPGPYQS_fake_script)
runHPXLocalScript("Reverse", QQRFR_fake_script)
runHPXLocalScript("ClickTP", GGKJ_fake_script)
runHPXLocalScript("ESP", DJTB_fake_script)
runHPXLocalScript("Noclip", IZZVP_fake_script)
runHPXLocalScript("Ghost", BRLDK_fake_script)
runHPXLocalScript("Fly", UPHBNMQ_fake_script)
runHPXLocalScript("Emotes", BVYHU_fake_script)
runHPXLocalScript("Water", OPHFPLH_fake_script)
runHPXLocalScript("Run", UPWT_fake_script)
runHPXLocalScript("Spin", UIODM_fake_script)-- Please leave these comments in and leave credit, it took me a while to make this
