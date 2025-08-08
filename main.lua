-- Serviços
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

-- Criar GUI
local gui = Instance.new("ScreenGui")
gui.Name = "MeuGUIFlutuante"
gui.ResetOnSpawn = false
gui.Enabled = false -- começa invisível
gui.Parent = CoreGui

-- Criar Frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 400, 0, 250)
frame.Position = UDim2.new(0.5, -200, 0.5, -125)
frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
frame.BorderSizePixel = 0
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.Parent = gui

-- Título
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundTransparency = 1
title.Text = "Interface Flutuante"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 24
title.Parent = frame

-- Botão de exemplo
local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 200, 0, 50)
button.Position = UDim2.new(0.5, -100, 0.5, -25)
button.BackgroundColor3 = Color3.fromRGB(60, 120, 220)
button.Text = "Clique aqui"
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.Font = Enum.Font.Gotham
button.TextSize = 20
button.Parent = frame

-- Ação do botão
button.MouseButton1Click:Connect(function()
    print("Botão clicado!")
end)

-- Toggle com tecla RightShift
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.RightShift and not gameProcessed then
        gui.Enabled = not gui.Enabled
    end
end)
