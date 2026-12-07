-- PACK DE 12 HALTERES ELEMENTAIS - Roblox Studio
-- Como usar: abra Roblox Studio > View/Exibir > Command Bar.
-- Cole o conteudo deste arquivo na Command Bar e pressione Enter.
-- Os 12 modelos serao criados em Workspace > Pack12Halteres.

local Workspace = game:GetService("Workspace")
local old = Workspace:FindFirstChild("Pack12Halteres")
if old then old:Destroy() end

local folder = Instance.new("Folder")
folder.Name = "Pack12Halteres"
folder.Parent = Workspace

local variants = {
    {name="01_Normal", color=Color3.fromRGB(45,45,52), accent=Color3.fromRGB(170,170,180), material=Enum.Material.Metal},
    {name="02_Fogo", color=Color3.fromRGB(210,45,15), accent=Color3.fromRGB(255,130,20), material=Enum.Material.Neon},
    {name="03_Gelo", color=Color3.fromRGB(70,185,255), accent=Color3.fromRGB(205,245,255), material=Enum.Material.Ice},
    {name="04_Raio", color=Color3.fromRGB(255,205,20), accent=Color3.fromRGB(255,250,120), material=Enum.Material.Neon},
    {name="05_Sombria", color=Color3.fromRGB(65,20,105), accent=Color3.fromRGB(190,60,255), material=Enum.Material.Neon},
    {name="06_Toxica", color=Color3.fromRGB(30,130,35), accent=Color3.fromRGB(100,255,35), material=Enum.Material.Neon},
    {name="07_Dourada", color=Color3.fromRGB(220,155,15), accent=Color3.fromRGB(255,225,90), material=Enum.Material.Metal},
    {name="08_Diamante", color=Color3.fromRGB(100,220,245), accent=Color3.fromRGB(235,255,255), material=Enum.Material.Glass},
    {name="09_ArcoIris", color=Color3.fromRGB(255,70,180), accent=Color3.fromRGB(70,220,255), material=Enum.Material.Neon},
    {name="10_Magma", color=Color3.fromRGB(65,35,28), accent=Color3.fromRGB(255,75,10), material=Enum.Material.CrackedLava},
    {name="11_Cosmica", color=Color3.fromRGB(20,35,115), accent=Color3.fromRGB(80,100,255), material=Enum.Material.Neon},
    {name="12_Mistica", color=Color3.fromRGB(105,35,155), accent=Color3.fromRGB(245,100,255), material=Enum.Material.Neon},
}

local function makePart(model, name, size, cframe, color, material, shape)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.CFrame = cframe
    p.Color = color
    p.Material = material
    p.Anchored = true
    p.CanCollide = true
    p.TopSurface = Enum.SurfaceType.Smooth
    p.BottomSurface = Enum.SurfaceType.Smooth
    if shape then p.Shape = shape end
    p.Parent = model
    return p
end

for index, v in ipairs(variants) do
    local model = Instance.new("Model")
    model.Name = v.name
    model.Parent = folder

    local col = (index - 1) % 4
    local row = math.floor((index - 1) / 4)
    local center = Vector3.new((col - 1.5) * 7, 3, (row - 1) * 7)
    local baseCF = CFrame.new(center)

    -- Barra central e discos nas duas pontas (eixo X).
    makePart(model, "Barra_Central", Vector3.new(4.2, 0.28, 0.28), baseCF, Color3.fromRGB(85,85,90), Enum.Material.Metal, Enum.PartType.Cylinder)
    for _, side in ipairs({-1, 1}) do
        local x = side * 1.75
        makePart(model, "Anilha_Grande", Vector3.new(0.62, 1.35, 1.35), baseCF * CFrame.new(x,0,0), v.color, v.material, Enum.PartType.Cylinder)
        makePart(model, "Anilha_Externa", Vector3.new(0.22, 1.05, 1.05), baseCF * CFrame.new(side * 2.13,0,0), v.accent, Enum.Material.Metal, Enum.PartType.Cylinder)
        makePart(model, "Trava", Vector3.new(0.18, 0.48, 0.48), baseCF * CFrame.new(side * 2.32,0,0), Color3.fromRGB(35,35,40), Enum.Material.Metal, Enum.PartType.Cylinder)
    end

    -- Faixa colorida no centro para diferenciar cada raridade.
    makePart(model, "Detalhe_Central", Vector3.new(0.16, 0.34, 0.34), baseCF, v.accent, Enum.Material.Neon, Enum.PartType.Cylinder)

    model.PrimaryPart = model:FindFirstChild("Barra_Central")
end

print("Pack12Halteres criado! Os 12 modelos estao em Workspace > Pack12Halteres.")
