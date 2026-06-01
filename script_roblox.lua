-- ================================================
-- SCRIPT ROBLOX - Gerador de Imagem por IA
-- Cole este script dentro de um LocalScript no StarterPlayerScripts
-- ================================================

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")

-- ⚠️ TROQUE PELA URL DO SEU SERVIDOR NO RAILWAY
local URL_SERVIDOR = "https://SEU-PROJETO.railway.app/gerar-imagem"

local player = Players.LocalPlayer

-- Cria a interface na tela
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AIImageGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = player.PlayerGui

-- Painel principal
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 400, 0, 200)
frame.Position = UDim2.new(0.5, -200, 1, -220)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

-- Título
local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1, 0, 0, 40)
titulo.Position = UDim2.new(0, 0, 0, 0)
titulo.BackgroundTransparency = 1
titulo.Text = "🤖 IA do Personagem"
titulo.TextColor3 = Color3.fromRGB(255, 255, 255)
titulo.TextSize = 18
titulo.Font = Enum.Font.GothamBold
titulo.Parent = frame

-- Campo de texto
local inputBox = Instance.new("TextBox")
inputBox.Size = UDim2.new(1, -20, 0, 50)
inputBox.Position = UDim2.new(0, 10, 0, 50)
inputBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
inputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
inputBox.PlaceholderText = "Ex: correndo e pulando muito alto..."
inputBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
inputBox.TextSize = 14
inputBox.Font = Enum.Font.Gotham
inputBox.ClearTextOnFocus = false
inputBox.Parent = frame

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 8)
inputCorner.Parent = inputBox

-- Botão gerar
local botao = Instance.new("TextButton")
botao.Size = UDim2.new(1, -20, 0, 44)
botao.Position = UDim2.new(0, 10, 0, 112)
botao.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
botao.TextColor3 = Color3.fromRGB(255, 255, 255)
botao.Text = "✨ Gerar Imagem"
botao.TextSize = 16
botao.Font = Enum.Font.GothamBold
botao.Parent = frame

local botaoCorner = Instance.new("UICorner")
botaoCorner.CornerRadius = UDim.new(0, 8)
botaoCorner.Parent = botao

-- Label de status
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 30)
status.Position = UDim2.new(0, 10, 0, 162)
status.BackgroundTransparency = 1
status.Text = ""
status.TextColor3 = Color3.fromRGB(180, 180, 180)
status.TextSize = 13
status.Font = Enum.Font.Gotham
status.Parent = frame

-- Função principal ao clicar no botão
botao.MouseButton1Click:Connect(function()
    local comando = inputBox.Text

    if comando == "" then
        status.Text = "⚠️ Digite um comando primeiro!"
        status.TextColor3 = Color3.fromRGB(255, 200, 0)
        return
    end

    status.Text = "⏳ Gerando imagem, aguarde..."
    status.TextColor3 = Color3.fromRGB(180, 180, 180)
    botao.Text = "Gerando..."
    botao.Active = false

    local corpo = HttpService:JSONEncode({
        comando = comando,
        personagem = player.Name
    })

    local sucesso, resposta = pcall(function()
        return HttpService:PostAsync(URL_SERVIDOR, corpo, Enum.HttpContentType.ApplicationJson)
    end)

    botao.Text = "✨ Gerar Imagem"
    botao.Active = true

    if sucesso then
        local dados = HttpService:JSONDecode(resposta)
        if dados.url then
            status.Text = "✅ Imagem gerada! Abrindo..."
            status.TextColor3 = Color3.fromRGB(100, 220, 100)

            -- Abre a imagem no navegador do jogador
            local starterGui = game:GetService("StarterGui")
            starterGui:SetCore("SendNotification", {
                Title = "Imagem Gerada!",
                Text = "Acesse: " .. dados.url,
                Duration = 10
            })
        else
            status.Text = "❌ Erro: " .. (dados.erro or "desconhecido")
            status.TextColor3 = Color3.fromRGB(255, 100, 100)
        end
    else
        status.Text = "❌ Erro de conexão com o servidor"
        status.TextColor3 = Color3.fromRGB(255, 100, 100)
    end
end)
