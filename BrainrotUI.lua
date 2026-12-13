-- ENCUENTRA UN BRAINROT | LocalScript de interfaz
-- Pega este código en un LocalScript dentro de StarterPlayer > StarterPlayerScripts.
local Players=game:GetService("Players")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local player=Players.LocalPlayer
local gui=Instance.new("ScreenGui"); gui.Name="BrainrotHUD"; gui.ResetOnSpawn=false; gui.Parent=player:WaitForChild("PlayerGui")
local function button(name,text,color,y)
 local b=Instance.new("TextButton"); b.Name=name; b.Text=text; b.Size=UDim2.new(0,125,0,48); b.Position=UDim2.new(0,15,0,y)
 b.BackgroundColor3=color; b.TextColor3=Color3.new(1,1,1); b.TextScaled=true; b.Font=Enum.Font.GothamBold; b.Parent=gui
 Instance.new("UICorner",b).CornerRadius=UDim.new(0,12); return b
end
local shop=button("ShopButton","🛒 TIENDA",Color3.fromRGB(235,35,35),140)
local index=button("IndexButton","📘 ÍNDICE",Color3.fromRGB(35,95,255),195)
local function panel(name,title)
 local f=Instance.new("Frame"); f.Name=name; f.Size=UDim2.new(0,320,0,350); f.Position=UDim2.new(.5,-160,.5,-175); f.BackgroundColor3=Color3.fromRGB(35,35,45); f.Visible=false; f.Parent=gui
 Instance.new("UICorner",f).CornerRadius=UDim.new(0,12)
 local h=Instance.new("TextLabel"); h.Size=UDim2.new(1,0,0,45); h.BackgroundTransparency=1; h.Text=title; h.TextColor3=Color3.new(1,1,1); h.TextScaled=true; h.Font=Enum.Font.GothamBold; h.Parent=f
 local close=Instance.new("TextButton"); close.Text="X"; close.Size=UDim2.new(0,35,0,35); close.Position=UDim2.new(1,-38,0,4); close.BackgroundColor3=Color3.fromRGB(220,50,50); close.TextColor3=Color3.new(1,1,1); close.Parent=f
 close.MouseButton1Click:Connect(function() f.Visible=false end); return f
end
local shopPanel=panel("ShopPanel","TIENDA")
local indexPanel=panel("IndexPanel","ÍNDICE DE BRAINROTS")
local shopText=Instance.new("TextLabel"); shopText.Size=UDim2.new(1,-20,1,-60); shopText.Position=UDim2.new(0,10,0,50); shopText.BackgroundTransparency=1
shopText.Text="Tienda\nRecolecta brainrots para ganar Cash.\n(Se pueden agregar compras aquí.)"; shopText.TextColor3=Color3.new(1,1,1); shopText.TextScaled=true; shopText.Parent=shopPanel
local scroll=Instance.new("ScrollingFrame"); scroll.Name="BrainrotEntries"; scroll.Size=UDim2.new(1,-16,1,-55); scroll.Position=UDim2.new(0,8,0,48); scroll.BackgroundTransparency=1; scroll.CanvasSize=UDim2.new(0,0,0,0); scroll.Parent=indexPanel
local layout=Instance.new("UIListLayout"); layout.Padding=UDim.new(0,5); layout.Parent=scroll
local folder=ReplicatedStorage:WaitForChild("BrainrotConfig")
for _,entry in ipairs(folder:GetChildren()) do
 local rarity=entry:FindFirstChild("Rarity"); local chance=entry:FindFirstChild("Chance"); local image=entry:FindFirstChild("Image")
 local row=Instance.new("TextLabel"); row.Size=UDim2.new(1,-8,0,55); row.BackgroundColor3=Color3.fromRGB(60,60,75); row.TextColor3=Color3.new(1,1,1); row.TextScaled=true; row.Font=Enum.Font.Gotham
 row.Text=entry.Name.." | "..(rarity and rarity.Value or "?").." | "..(chance and tostring(chance.Value) or "?").."%"; row.Parent=scroll
end
scroll.CanvasSize=UDim2.new(0,0,0,layout.AbsoluteContentSize.Y+10)
shop.MouseButton1Click:Connect(function() shopPanel.Visible=not shopPanel.Visible; indexPanel.Visible=false end)
index.MouseButton1Click:Connect(function() indexPanel.Visible=not indexPanel.Visible; shopPanel.Visible=false end)
