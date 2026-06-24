-- Serviços do Roblox
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Criando a Tela Principal
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MysticMenuFiel"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

-- Base Principal do Menu
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 820, 0, 490)
MainFrame.Position = UDim2.new(0.5, -410, 0.5, -245)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner_Main = Instance.new("UICorner")
UICorner_Main.CornerRadius = UDim.new(0, 10)
UICorner_Main.Parent = MainFrame

-------------------------------------------------------------------------------
-- BARRA LATERAL (Sidebar)
-------------------------------------------------------------------------------
local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 195, 1, 0)
Sidebar.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

local UICorner_Side = Instance.new("UICorner")
UICorner_Side.CornerRadius = UDim.new(0, 10)
UICorner_Side.Parent = Sidebar

-- Logo Mystic Menu (Ícone Corrigido)
local LogoIcon = Instance.new("ImageLabel")
LogoIcon.Size = UDim2.new(0, 24, 0, 24)
LogoIcon.Position = UDim2.new(0, 16, 0, 16)
LogoIcon.BackgroundTransparency = 1
LogoIcon.Image = "rbxassetid://10734947931" 
LogoIcon.ImageColor3 = Color3.fromRGB(220, 50, 50)
LogoIcon.Parent = Sidebar

local LogoText = Instance.new("TextLabel")
LogoText.Size = UDim2.new(0, 130, 0, 24)
LogoText.Position = UDim2.new(0, 46, 0, 16)
LogoText.BackgroundTransparency = 1
LogoText.Text = "Mystic<font color='rgb(220,50,50)'>Menu</font>"
LogoText.TextColor3 = Color3.fromRGB(255, 255, 255)
LogoText.Font = Enum.Font.GothamBold
LogoText.TextSize = 16
LogoText.TextXAlignment = Enum.TextXAlignment.Left
LogoText.RichText = true
LogoText.Parent = Sidebar

-- Lista com rolagem para as Categorias da Barra Lateral
local NavScroll = Instance.new("ScrollingFrame")
NavScroll.Size = UDim2.new(1, 0, 1, -115)
NavScroll.Position = UDim2.new(0, 0, 0, 55)
NavScroll.BackgroundTransparency = 1
NavScroll.BorderSizePixel = 0
NavScroll.ScrollBarThickness = 0
NavScroll.CanvasSize = UDim2.new(0, 0, 0, 420)
NavScroll.Parent = Sidebar

local UIList_Nav = Instance.new("UIListLayout")
UIList_Nav.Padding = UDim.new(0, 2)
UIList_Nav.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIList_Nav.Parent = NavScroll

-- Perfil do Jogador (Canto Inferior Esquerdo)
local UserProfile = Instance.new("Frame")
UserProfile.Size = UDim2.new(1, 0, 0, 55)
UserProfile.Position = UDim2.new(0, 0, 1, -55)
UserProfile.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
UserProfile.BorderSizePixel = 0
UserProfile.Parent = Sidebar

local AvatarImage = Instance.new("ImageLabel")
AvatarImage.Size = UDim2.new(0, 36, 0, 36)
AvatarImage.Position = UDim2.new(0, 15, 0.5, -18)
AvatarImage.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
AvatarImage.BorderSizePixel = 0
AvatarImage.Image = "rbxasset://textures/ui/GuiImagePlaceholder.png"
AvatarImage.Parent = UserProfile

local UICorner_Avatar = Instance.new("UICorner")
UICorner_Avatar.CornerRadius = UDim.new(0, 6)
UICorner_Avatar.Parent = AvatarImage

-- Carregar avatar real de forma assíncrona
task.spawn(function()
	local userId = player.UserId
	local thumbType = Enum.ThumbnailType.HeadShot
	local thumbSize = Enum.ThumbnailSize.Size420x420
	local content, isReady = Players:GetUserThumbnailAsync(userId, thumbType, thumbSize)
	if isReady then
		AvatarImage.Image = content
	end
end)

local UserText = Instance.new("TextLabel")
UserText.Size = UDim2.new(1, -65, 0, 20)
UserText.Position = UDim2.new(0, 60, 0.5, -16)
UserText.BackgroundTransparency = 1
UserText.Text = player.Name
UserText.TextColor3 = Color3.fromRGB(255, 255, 255)
UserText.Font = Enum.Font.GothamBold
UserText.TextSize = 12
UserText.TextXAlignment = Enum.TextXAlignment.Left
UserText.Parent = UserProfile

local RoleText = Instance.new("TextLabel")
RoleText.Size = UDim2.new(1, -65, 0, 14)
RoleText.Position = UDim2.new(0, 60, 0.5, 2)
RoleText.BackgroundTransparency = 1
RoleText.Text = "Cliente"
RoleText.TextColor3 = Color3.fromRGB(220, 50, 50)
RoleText.Font = Enum.Font.GothamMedium
RoleText.TextSize = 11
RoleText.TextXAlignment = Enum.TextXAlignment.Left
RoleText.Parent = UserProfile

-------------------------------------------------------------------------------
-- BARRA SUPERIOR E ÁREA DE CONTEÚDO
-------------------------------------------------------------------------------
local Topbar = Instance.new("Frame")
Topbar.Size = UDim2.new(1, -195, 0, 50)
Topbar.Position = UDim2.new(0, 195, 0, 0)
Topbar.BackgroundTransparency = 1
Topbar.Parent = MainFrame

local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -220, 1, -65)
ContentArea.Position = UDim2.new(0, 210, 0, 55)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

-- Barra de Pesquisa Atualizada
local SearchContainer = Instance.new("Frame")
SearchContainer.Size = UDim2.new(0, 190, 0, 28)
SearchContainer.Position = UDim2.new(1, -210, 0.5, -14)
SearchContainer.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
SearchContainer.BorderSizePixel = 0
SearchContainer.Parent = Topbar

Instance.new("UICorner", SearchContainer).CornerRadius = UDim.new(0, 4)

local SearchIcon = Instance.new("ImageLabel")
SearchIcon.Size = UDim2.new(0, 12, 0, 12)
SearchIcon.Position = UDim2.new(0, 8, 0.5, -6)
SearchIcon.BackgroundTransparency = 1
SearchIcon.Image = "rbxassetid://10734950020"
SearchIcon.ImageColor3 = Color3.fromRGB(120, 120, 120)
SearchIcon.Parent = SearchContainer

local SearchBox = Instance.new("TextBox")
SearchBox.Size = UDim2.new(1, -26, 1, 0)
SearchBox.Position = UDim2.new(0, 24, 0, 0)
SearchBox.BackgroundTransparency = 1
SearchBox.PlaceholderText = "Buscar..."
SearchBox.PlaceholderColor3 = Color3.fromRGB(90, 90, 90)
SearchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SearchBox.Font = Enum.Font.Gotham
SearchBox.TextSize = 12
SearchBox.TextXAlignment = Enum.TextXAlignment.Left
SearchBox.Parent = SearchContainer

-------------------------------------------------------------------------------
-- LOGIC DE SISTEMA MULTI-ABAS E CONSTRUTORES
-------------------------------------------------------------------------------
local NavigationMap = {}
local CurrentPageKey = "Seu Veículo"
local CurrentSubTabKey = "Veículo"

local function createPageStructure()
	local frame = Instance.new("ScrollingFrame")
	frame.Size = UDim2.new(1, 0, 1, 0)
	frame.BackgroundTransparency = 1
	frame.BorderSizePixel = 0
	frame.ScrollBarThickness = 4
	frame.ScrollBarImageColor3 = Color3.fromRGB(40, 40, 40)
	frame.CanvasSize = UDim2.new(0, 0, 0, 0)
	frame.Visible = false
	frame.Parent = ContentArea
	
	local UIGrid = Instance.new("UIGridLayout")
	UIGrid.CellSize = UDim2.new(0, 188, 1, -10)
	UIGrid.CellPadding = UDim2.new(0, 12, 0, 0)
	UIGrid.SortOrder = Enum.SortOrder.LayoutOrder
	UIGrid.Parent = frame
	
	-- Auto ajuste do tamanho da área de rolagem vertical/horizontal dos painéis
	UIGrid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		frame.CanvasSize = UDim2.new(0, UIGrid.AbsoluteContentSize.X, 0, 0)
	end)
	
	return frame
end

local function addPanel(containerPage, titleText, iconId, order)
	local Panel = Instance.new("Frame")
	Panel.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	Panel.BorderSizePixel = 0
	Panel.LayoutOrder = order
	Panel.Parent = containerPage
	
	Instance.new("UICorner", Panel).CornerRadius = UDim.new(0, 6)
	
	local HeaderIcon = Instance.new("ImageLabel")
	HeaderIcon.Size = UDim2.new(0, 14, 0, 14)
	HeaderIcon.Position = UDim2.new(0, 10, 0, 10)
	HeaderIcon.BackgroundTransparency = 1
	HeaderIcon.Image = iconId
	HeaderIcon.ImageColor3 = Color3.fromRGB(220, 50, 50)
	HeaderIcon.Parent = Panel
	
	local Title = Instance.new("TextLabel")
	Title.Size = UDim2.new(1, -30, 0, 14)
	Title.Position = UDim2.new(0, 28, 0, 10)
	Title.BackgroundTransparency = 1
	Title.Text = titleText
	Title.TextColor3 = Color3.fromRGB(255, 255, 255)
	Title.Font = Enum.Font.GothamBold
	Title.TextSize = 12
	Title.TextXAlignment = Enum.TextXAlignment.Left
	Title.Parent = Panel
	
	local List = Instance.new("ScrollingFrame")
	List.Name = "Container"
	List.Size = UDim2.new(1, -8, 1, -38)
	List.Position = UDim2.new(0, 4, 0, 32)
	List.BackgroundTransparency = 1
	List.BorderSizePixel = 0
	List.ScrollBarThickness = 2
	List.ScrollBarImageColor3 = Color3.fromRGB(45, 45, 45)
	List.Parent = Panel
	
	local UIList = Instance.new("UIListLayout")
	UIList.Padding = UDim.new(0, 2)
	UIList.Parent = List
	
	UIList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		List.CanvasSize = UDim2.new(0, 0, 0, UIList.AbsoluteContentSize.Y + 10)
	end)
	
	return List
end

local function addElementButton(panel, text)
	local Button = Instance.new("TextButton")
	Button.Name = text
	Button.Size = UDim2.new(1, -4, 0, 24)
	Button.BackgroundTransparency = 1
	Button.Text = text
	Button.TextColor3 = Color3.fromRGB(140, 140, 140)
	Button.Font = Enum.Font.Gotham
	Button.TextSize = 11
	Button.TextXAlignment = Enum.TextXAlignment.Left
	Button.Parent = panel
	
	Instance.new("UIPadding", Button).PaddingLeft = UDim.new(0, 8)
	
	Button.MouseEnter:Connect(function()
		TweenService:Create(Button, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
	end)
	Button.MouseLeave:Connect(function()
		TweenService:Create(Button, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(140, 140, 140)}):Play()
	end)
end

local function addElementInput(panel, placeholder, btnText)
	local Frame = Instance.new("Frame")
	Frame.Name = placeholder
	Frame.Size = UDim2.new(1, -4, 0, 26)
	Frame.BackgroundTransparency = 1
	Frame.Parent = panel
	
	local Box = Instance.new("TextBox")
	Box.Size = UDim2.new(0, 110, 1, 0)
	Box.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
	Box.PlaceholderText = placeholder
	Box.PlaceholderColor3 = Color3.fromRGB(70, 70, 70)
	Box.TextColor3 = Color3.fromRGB(255, 255, 255)
	Box.Font = Enum.Font.Gotham
	Box.TextSize = 11
	Box.Parent = Frame
	Instance.new("UICorner", Box).CornerRadius = UDim.new(0, 4)
	
	local Btn = Instance.new("TextButton")
	Btn.Size = UDim2.new(1, -114, 1, 0)
	Btn.Position = UDim2.new(0, 114, 0, 0)
	Btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	Btn.Text = btnText
	Btn.TextColor3 = Color3.fromRGB(200, 200, 200)
	Btn.Font = Enum.Font.GothamBold
	Btn.TextSize = 10
	Btn.Parent = Frame
	Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 4)
end

-------------------------------------------------------------------------------
-- RECONSTRUÇÃO DOS SUB-GRUPOS DA SIDEBAR
-------------------------------------------------------------------------------
local function addGroupLabel(text)
	local Label = Instance.new("TextLabel")
	Label.Size = UDim2.new(1, -30, 0, 24)
	Label.BackgroundTransparency = 1
	Label.Text = text
	Label.TextColor3 = Color3.fromRGB(80, 80, 80)
	Label.Font = Enum.Font.GothamBold
	Label.TextSize = 11
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.Parent = NavScroll
	
	Instance.new("UIPadding", Label).PaddingLeft = UDim.new(0, 15)
end

local function registerSidebarCategory(name, iconId)
	local NavButton = Instance.new("TextButton")
	NavButton.Name = name .. "Btn"
	NavButton.Size = UDim2.new(0, 175, 0, 32)
	NavButton.BackgroundTransparency = 1
	NavButton.Text = "         " .. name
	NavButton.TextColor3 = Color3.fromRGB(140, 140, 140)
	NavButton.Font = Enum.Font.GothamMedium
	NavButton.TextSize = 12
	NavButton.TextXAlignment = Enum.TextXAlignment.Left
	NavButton.Parent = NavScroll
	
	local Icon = Instance.new("ImageLabel")
	Icon.Size = UDim2.new(0, 14, 0, 14)
	Icon.Position = UDim2.new(0, 12, 0.5, -7)
	Icon.BackgroundTransparency = 1
	Icon.Image = iconId
	Icon.ImageColor3 = Color3.fromRGB(100, 100, 100)
	Icon.Parent = NavButton
	
	NavigationMap[name] = {Button = NavButton, Icon = Icon, SubTabs = {}}
	
	NavButton.MouseButton1Click:Connect(function()
		CurrentPageKey = name
		-- Alternar visibilidade geral
		for k, v in pairs(NavigationMap) do
			v.Button.BackgroundTransparency = 1
			v.Button.TextColor3 = Color3.fromRGB(140, 140, 140)
			v.Icon.ImageColor3 = Color3.fromRGB(100, 100, 100)
			for subK, subV in pairs(v.SubTabs) do
				subV.PageFrame.Visible = false
				subV.TopButton.Visible = false
			end
		end
		
		NavButton.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
		NavButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		Icon.ImageColor3 = Color3.fromRGB(220, 50, 50)
		Instance.new("UICorner", NavButton).CornerRadius = UDim.new(0, 6)
		
		-- Mostrar a primeira sub-aba disponível desta categoria
		local first = true
		for subK, subV in pairs(NavigationMap[name].SubTabs) do
			subV.TopButton.Visible = true
			if first then
				subV.PageFrame.Visible = true
				subV.TopButton.TextColor3 = Color3.fromRGB(255, 255, 255)
				if subV.TopButton:FindFirstChild("Line") then subV.TopButton.Line.Visible = true end
				first = false
			else
				subV.TopButton.TextColor3 = Color3.fromRGB(130, 130, 130)
				if subV.TopButton:FindFirstChild("Line") then subV.TopButton.Line.Visible = false end
			end
		end
	end)
end

local function registerSubTab(categoryName, subTabName)
	local topBtn = Instance.new("TextButton")
	topBtn.Size = UDim2.new(0, 85, 0, 30)
	topBtn.BackgroundTransparency = 1
	topBtn.Text = subTabName
	topBtn.Font = Enum.Font.GothamMedium
	topBtn.TextSize = 12
	topBtn.TextColor3 = Color3.fromRGB(130, 130, 130)
	topBtn.Visible = false
	topBtn.Parent = Topbar
	
	local line = Instance.new("Frame")
	line.Name = "Line"
	line.Size = UDim2.new(0, 20, 0, 2)
	line.Position = UDim2.new(0.5, -10, 1, -2)
	line.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
	line.BorderSizePixel = 0
	line.Visible = false
	line.Parent = topBtn
	
	local pageFrame = createPageStructure()
	NavigationMap[categoryName].SubTabs[subTabName] = {TopButton = topBtn, PageFrame = pageFrame}
	
	topBtn.MouseButton1Click:Connect(function()
		for k, v in pairs(NavigationMap[categoryName].SubTabs) do
			v.PageFrame.Visible = false
			v.TopButton.TextColor3 = Color3.fromRGB(130, 130, 130)
			if v.TopButton:FindFirstChild("Line") then v.TopButton.Line.Visible = false end
		end
		pageFrame.Visible = true
		topBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		line.Visible = true
	end)
	
	return pageFrame
end

-------------------------------------------------------------------------------
-- CONSTRUÇÃO DO MAPA COMPLETO DA INTERFACE (Mapeando com Separadores)
-------------------------------------------------------------------------------
addGroupLabel("Principal")
registerSidebarCategory("Seu Jogador", "rbxassetid://10747373157")
registerSidebarCategory("Seu Veículo", "rbxassetid://10734950339")
registerSidebarCategory("Suas Armas", "rbxassetid://10747367335")

addGroupLabel("Server")
registerSidebarCategory("Players Online", "rbxassetid://10747367335")
registerSidebarCategory("Servidor", "rbxassetid://10734949856")
registerSidebarCategory("Exploits", "rbxassetid://10734947931")

addGroupLabel("Outros")
registerSidebarCategory("Configurações", "rbxassetid://10734950020")

-- Alinhamento das sub-abas no topo de forma automática
local UIList_Top = Instance.new("UIListLayout")
UIList_Top.FillDirection = Enum.FillDirection.Horizontal
UIList_Top.Padding = UDim.new(0, 10)
UIList_Top.VerticalAlignment = Enum.VerticalAlignment.Center
UIList_Top.Parent = Topbar

local UIPadding_Top = Instance.new("UIPadding")
UIPadding_Top.PaddingLeft = UDim.new(0, 15)
UIPadding_Top.Parent = Topbar

-------------------------------------------------------------------------------
-- POPULANDO CADA SUB-ABA DE CADA CATEGORIA (Preenchimento Completo)
-------------------------------------------------------------------------------

-- 1. SEU JOGADOR
local jogPadrao = registerSubTab("Seu Jogador", "Geral")
local pJog1 = addPanel(jogPadrao, "Modificadores", "rbxassetid://10747373157", 1)
addElementButton(pJog1, "Godmode")
addElementButton(pJog1, "Invisibilidade")
addElementInput(pJog1, "Velocidade", "Definir")
addElementInput(pJog1, "Pulo", "Definir")

-- 2. SEU VEÍCULO (Sub-Aba Principal)
local veicPadrao = registerSubTab("Seu Veículo", "Veículo")
local pV1 = addPanel(veicPadrao, "Spawn", "rbxassetid://10734950339", 1)
local pV2 = addPanel(veicPadrao, "Veiculos Mod / Spawn", "rbxassetid://10734950339", 2)
local pV3 = addPanel(veicPadrao, "Outros", "rbxassetid://10734949856", 3)

addElementButton(pV1, "Reparar Veiculo")
addElementButton(pV1, "Reparar Motor")
addElementButton(pV1, "Tunar Veiculo")
addElementButton(pV1, "Deletar Veiculo")
addElementButton(pV1, "Remover Portas")
addElementButton(pV1, "Remover Rodas Do Veiculo")
addElementButton(pV1, "Quebrar Veiculo")
addElementButton(pV1, "Fuder Passageiros Do Veiculos")
addElementButton(pV1, "Jogar Passageiro Pro Espaço")
addElementButton(pV1, "Quebrar Veiculo Totalmente")
addElementButton(pV1, "Destrancar Veiculos")
addElementButton(pV1, "Trancar Veiculos")

addElementInput(pV2, "Nome Do Veiculo", "Spawn")
addElementButton(pV2, "Spawnar Veiculo")
addElementInput(pV2, "Nova Placa", "Alterar")
addElementButton(pV2, "Alterar Placa")
addElementButton(pV2, "Spawnar Veiculo [VISUAL]")

addElementButton(pV3, "Entrar Rapido No Veiculo")
addElementButton(pV3, "Não cair com veiculo")
addElementButton(pV3, "Buzina Boost")
addElementButton(pV3, "Super Freio")
addElementButton(pV3, "Super Handling")
addElementButton(pV3, "Nitro Veiculo")
addElementButton(pV3, "Piloto Automatico")
addElementButton(pV3, "Drift Mode")
addElementButton(pV3, "Veiculo Indestrutivel")

-- 2. SEU VEÍCULO (Sub-Aba Lista de Veículos)
local veicLista = registerSubTab("Seu Veículo", "Lista de Veículos")
local pVLista = addPanel(veicLista, "Veiculos Pré-Definidos", "rbxassetid://10734950339", 1)
addElementButton(pVLista, "Camaro")
addElementButton(pVLista, "Bmw X6")
addElementButton(pVLista, "Nissan Gtr")
addElementButton(pVLista, "Nissan Skyline")
addElementButton(pVLista, "Audi Rs7")
addElementButton(pVLista, "Audi Rs4")
addElementButton(pVLista, "BMW I8")
addElementButton(pVLista, "BMW M4")

-- 2. SEU VEÍCULO (Sub-Aba Tuning)
local veicTuning = registerSubTab("Seu Veículo", "Tuning")
local pVTuning = addPanel(veicTuning, "Performance", "rbxassetid://10734949856", 1)
addElementButton(pVTuning, "Motor Fase 3")
addElementButton(pVTuning, "Turbo Twin")
addElementButton(pVTuning, "Suspensão Hidráulica")

-- 3. SUAS ARMAS
local armasPadrao = registerSubTab("Suas Armas", "Arsenal")
local pArm1 = addPanel(armasPadrao, "Dar Armas", "rbxassetid://10734948411", 1)
addElementButton(pArm1, "Dar Todas as Armas")
addElementButton(pArm1, "Remover Armas")
addElementInput(pArm1, "Munição", "Setar")

-- 4. PLAYERS ONLINE
local playersPadrao = registerSubTab("Players Online", "Lista")
local pPlr1 = addPanel(playersPadrao, "Jogadores", "rbxassetid://10747367335", 1)
addElementButton(pPlr1, "Teleportar até todos")
addElementButton(pPlr1, "Spectate Aleatório")

-- 5. SERVIDOR
local servPadrao = registerSubTab("Servidor", "Info")
local pServ1 = addPanel(servPadrao, "Estadisticas", "rbxassetid://10734949856", 1)
addElementButton(pServ1, "Reingressar no Servidor")
addElementButton(pServ1, "Copiar JobId")

-- 6. EXPLOITS
local expPadrao = registerSubTab("Exploits", "Mundo")
local pExp1 = addPanel(expPadrao, "Opções de Ambiente", "rbxassetid://10734947931", 1)
addElementButton(pExp1, "Remover Limite de Mapa")
addElementButton(pExp1, "Bypass Anti-Cheat")

-- 7. CONFIGURAÇÕES
local confPadrao = registerSubTab("Configurações", "Menu")
local pConf1 = addPanel(confPadrao, "Customização", "rbxassetid://10734950020", 1)
addElementButton(pConf1, "Destruir Interface")
addElementButton(pConf1, "Resetar Padrões")

-------------------------------------------------------------------------------
-- FILTRO DA BARRA DE PESQUISA (Busca Dinâmica Universal)
-------------------------------------------------------------------------------
SearchBox.Changed:Connect(function(property)
	if property == "Text" then
		local query = SearchBox.Text:lower()
		for categoryName, catData in pairs(NavigationMap) do
			for subTabName, subData in pairs(catData.SubTabs) do
				if subData.PageFrame.Visible then
					for _, panelFrame in pairs(subData.PageFrame:GetChildren()) do
						if panelFrame:IsA("Frame") and panelFrame:FindFirstChild("Container") then
							for _, item in pairs(panelFrame.Container:GetChildren()) do
								if item:IsA("TextButton") or item:IsA("Frame") then
									if query == "" or item.Name:lower():find(query) then
										item.Visible = true
									else
										item.Visible = false
									end
								end
							end
						end
					end
				end
			end
		end
	end
end)

-- Inicialização e Gatilho da Página Inicial ("Seu Veículo")
NavigationMap["Seu Veículo"].Button.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
NavigationMap["Seu Veículo"].Button.TextColor3 = Color3.fromRGB(255, 255, 255)
NavigationMap["Seu Veículo"].Icon.ImageColor3 = Color3.fromRGB(220, 50, 50)
Instance.new("UICorner", NavigationMap["Seu Veículo"].Button).CornerRadius = UDim.new(0, 6)

NavigationMap["Seu Veículo"].SubTabs["Veículo"].TopButton.Visible = true
NavigationMap["Seu Veículo"].SubTabs["Veículo"].TopButton.TextColor3 = Color3.fromRGB(255, 255, 255)
NavigationMap["Seu Veículo"].SubTabs["Veículo"].TopButton.Line.Visible = true
NavigationMap["Seu Veículo"].SubTabs["Veículo"].PageFrame.Visible = true

NavigationMap["Seu Veículo"].SubTabs["Lista de Veículos"].TopButton.Visible = true
NavigationMap["Seu Veículo"].SubTabs["Tuning"].TopButton.Visible = true
