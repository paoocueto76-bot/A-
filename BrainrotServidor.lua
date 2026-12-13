-- ENCUENTRA UN BRAINROT | Script de servidor
-- Pega este código en un Script dentro de ServerScriptService.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local CONFIG = {
 {name="Tralalero Tralala", rarity="Común", chance=50, image="rbxassetid://0", reward=10, color=Color3.fromRGB(70,170,255)},
 {name="Bombardiro Crocodilo", rarity="Raro", chance=25, image="rbxassetid://0", reward=25, color=Color3.fromRGB(60,220,100)},
 {name="Tung Tung Tung Sahur", rarity="Épico", chance=15, image="rbxassetid://0", reward=60, color=Color3.fromRGB(180,80,255)},
 {name="Ballerina Cappuccina", rarity="Legendario", chance=8, image="rbxassetid://0", reward=150, color=Color3.fromRGB(255,190,50)},
 {name="Cappuccino Assassino", rarity="Mítico", chance=2, image="rbxassetid://0", reward=500, color=Color3.fromRGB(255,60,80)},
}
-- Edita rarity, chance e image en CONFIG. Chance total recomendado: 100.

local function part(parent, name, size, position, color)
 local p=Instance.new("Part")
 p.Name=name; p.Size=size; p.Position=position; p.Anchored=true
 p.Color=color; p.Material=Enum.Material.SmoothPlastic
 p.TopSurface=Enum.SurfaceType.Smooth; p.BottomSurface=Enum.SurfaceType.Smooth
 p.Parent=parent; return p
end

local old=Workspace:FindFirstChild("EncuentraBrainrotMap")
if old then old:Destroy() end
local map=Instance.new("Folder"); map.Name="EncuentraBrainrotMap"; map.Parent=Workspace
part(map,"BaseVerde",Vector3.new(180,2,130),Vector3.new(0,-1,0),Color3.fromRGB(30,210,75))
part(map,"PasarelaPrincipal",Vector3.new(14,1,100),Vector3.new(0,1,0),Color3.fromRGB(255,105,140))
part(map,"PasarelaPuenteElevada",Vector3.new(100,1,14),Vector3.new(0,13,0),Color3.fromRGB(255,105,140))
for _,x in ipairs({-7,7}) do part(map,"BarandaPasarela",Vector3.new(1,3,100),Vector3.new(x,3,0),Color3.fromRGB(255,170,190)) end
for _,z in ipairs({-7,7}) do part(map,"BarandaPuente",Vector3.new(100,3,1),Vector3.new(0,15,z),Color3.fromRGB(255,170,190)) end

local configFolder=ReplicatedStorage:FindFirstChild("BrainrotConfig") or Instance.new("Folder")
configFolder.Name="BrainrotConfig"; configFolder.Parent=ReplicatedStorage
for _,e in ipairs(CONFIG) do
 local f=Instance.new("Folder"); f.Name=e.name; f.Parent=configFolder
 for key,val in pairs({Rarity=e.rarity,Chance=e.chance,Image=e.image,Reward=e.reward}) do
  local v=(key=="Chance" or key=="Reward") and Instance.new("IntValue") or Instance.new("StringValue")
  v.Name=key; v.Value=val; v.Parent=f
 end
end

local function choose()
 local roll=math.random(1,100); local sum=0
 for _,e in ipairs(CONFIG) do sum+=e.chance; if roll<=sum then return e end end
 return CONFIG[1]
end
local function spawnBrainrot(e,lane)
 local model=Instance.new("Model"); model.Name=e.name; model.Parent=map
 local position=lane==1 and Vector3.new(0,4,math.random(-45,45)) or Vector3.new(math.random(-45,45),16,0)
 local body=part(model,"BrainrotBody",Vector3.new(3,4,3),position,e.color); model.PrimaryPart=body
 local gui=Instance.new("BillboardGui"); gui.Size=UDim2.new(0,190,0,100); gui.StudsOffset=Vector3.new(0,3,0); gui.AlwaysOnTop=true; gui.Parent=body
 local img=Instance.new("ImageLabel"); img.Size=UDim2.new(1,0,.65,0); img.BackgroundTransparency=1; img.Image=e.image; img.Parent=gui
 local label=Instance.new("TextLabel"); label.Size=UDim2.new(1,0,.35,0); label.Position=UDim2.new(0,0,.65,0); label.BackgroundTransparency=1
 label.Text=e.name.."\n"..e.rarity.." • "..e.chance.."%"; label.TextScaled=true; label.Font=Enum.Font.GothamBold; label.TextColor3=e.color; label.Parent=gui
 for k,v in pairs({Rarity=e.rarity,Chance=e.chance,Image=e.image}) do model:SetAttribute(k,v) end
 local prompt=Instance.new("ProximityPrompt"); prompt.ActionText="Recolectar"; prompt.ObjectText=e.name; prompt.HoldDuration=.25; prompt.MaxActivationDistance=12; prompt.Parent=body
 prompt.Triggered:Connect(function(player)
  local stats=player:FindFirstChild("leaderstats"); local cash=stats and stats:FindFirstChild("Cash")
  if cash then cash.Value+=e.reward end
  model:Destroy()
 end)
end
Players.PlayerAdded:Connect(function(player)
 local stats=Instance.new("Folder"); stats.Name="leaderstats"; stats.Parent=player
 local cash=Instance.new("IntValue"); cash.Name="Cash"; cash.Value=0; cash.Parent=stats
end)
task.spawn(function()
 while true do spawnBrainrot(choose(),1); spawnBrainrot(choose(),2); task.wait(5) end
end)
