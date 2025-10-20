local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ToolSelectorGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 400, 0, 500)
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -250)
mainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 10)
uiCorner.Parent = mainFrame

local tabContainer = Instance.new("Frame")
tabContainer.Name = "TabContainer"
tabContainer.Size = UDim2.new(1, -20, 0, 35)
tabContainer.Position = UDim2.new(0, 10, 0, 10)
tabContainer.BackgroundTransparency = 1
tabContainer.Parent = mainFrame

local toolsTabButton = Instance.new("TextButton")
toolsTabButton.Name = "ToolsTabButton"
toolsTabButton.Size = UDim2.new(0.33, -2, 1, 0)
toolsTabButton.Position = UDim2.new(0, 0, 0, 0)
toolsTabButton.BackgroundColor3 = Color3.fromRGB(50, 120, 200)
toolsTabButton.Text = "Tools"
toolsTabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toolsTabButton.TextSize = 16
toolsTabButton.Font = Enum.Font.GothamBold
toolsTabButton.Parent = tabContainer

local toolsTabCorner = Instance.new("UICorner")
toolsTabCorner.CornerRadius = UDim.new(0, 6)
toolsTabCorner.Parent = toolsTabButton

local teleportTabButton = Instance.new("TextButton")
teleportTabButton.Name = "TeleportTabButton"
teleportTabButton.Size = UDim2.new(0.33, -2, 1, 0)
teleportTabButton.Position = UDim2.new(0.33, 1, 0, 0)
teleportTabButton.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
teleportTabButton.Text = "Teleport"
teleportTabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
teleportTabButton.TextSize = 16
teleportTabButton.Font = Enum.Font.GothamBold
teleportTabButton.Parent = tabContainer

local teleportTabCorner = Instance.new("UICorner")
teleportTabCorner.CornerRadius = UDim.new(0, 6)
teleportTabCorner.Parent = teleportTabButton

local teamsTabButton = Instance.new("TextButton")
teamsTabButton.Name = "TeamsTabButton"
teamsTabButton.Size = UDim2.new(0.33, -2, 1, 0)
teamsTabButton.Position = UDim2.new(0.66, 2, 0, 0)
teamsTabButton.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
teamsTabButton.Text = "Teams"
teamsTabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
teamsTabButton.TextSize = 16
teamsTabButton.Font = Enum.Font.GothamBold
teamsTabButton.Parent = tabContainer

local teamsTabCorner = Instance.new("UICorner")
teamsTabCorner.CornerRadius = UDim.new(0, 6)
teamsTabCorner.Parent = teamsTabButton

local toggleButton = Instance.new("TextButton")
toggleButton.Name = "ToggleButton"
toggleButton.Size = UDim2.new(0, 40, 0, 40)
toggleButton.Position = UDim2.new(1, -50, 0, 5)
toggleButton.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
toggleButton.Text = "−"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.TextSize = 24
toggleButton.Font = Enum.Font.GothamBold
toggleButton.Parent = mainFrame

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 6)
toggleCorner.Parent = toggleButton

local toolsContent = Instance.new("Frame")
toolsContent.Name = "ToolsContent"
toolsContent.Size = UDim2.new(1, 0, 1, -55)
toolsContent.Position = UDim2.new(0, 0, 0, 55)
toolsContent.BackgroundTransparency = 1
toolsContent.Parent = mainFrame

local countLabel = Instance.new("TextLabel")
countLabel.Name = "CountLabel"
countLabel.Size = UDim2.new(1, -20, 0, 20)
countLabel.Position = UDim2.new(0, 10, 0, 5)
countLabel.BackgroundTransparency = 1
countLabel.Text = "Tools found: 0"
countLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
countLabel.TextSize = 14
countLabel.Font = Enum.Font.Gotham
countLabel.TextXAlignment = Enum.TextXAlignment.Left
countLabel.Parent = toolsContent

local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Name = "ToolList"
scrollFrame.Size = UDim2.new(1, -20, 1, -100)
scrollFrame.Position = UDim2.new(0, 10, 0, 30)
scrollFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 6
scrollFrame.Parent = toolsContent

local scrollCorner = Instance.new("UICorner")
scrollCorner.CornerRadius = UDim.new(0, 6)
scrollCorner.Parent = scrollFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 5)
listLayout.SortOrder = Enum.SortOrder.Name
listLayout.Parent = scrollFrame

local buttonContainer = Instance.new("Frame")
buttonContainer.Name = "ButtonContainer"
buttonContainer.Size = UDim2.new(1, -20, 0, 60)
buttonContainer.Position = UDim2.new(0, 10, 1, -70)
buttonContainer.BackgroundTransparency = 1
buttonContainer.Parent = toolsContent

local refreshButton = Instance.new("TextButton")
refreshButton.Name = "RefreshButton"
refreshButton.Size = UDim2.new(0.32, -5, 1, -30)
refreshButton.Position = UDim2.new(0, 0, 0, 0)
refreshButton.BackgroundColor3 = Color3.fromRGB(50, 120, 200)
refreshButton.Text = "Refresh"
refreshButton.TextColor3 = Color3.fromRGB(255, 255, 255)
refreshButton.TextSize = 16
refreshButton.Font = Enum.Font.GothamBold
refreshButton.Parent = buttonContainer

local refreshCorner = Instance.new("UICorner")
refreshCorner.CornerRadius = UDim.new(0, 6)
refreshCorner.Parent = refreshButton

local selectAllButton = Instance.new("TextButton")
selectAllButton.Name = "SelectAllButton"
selectAllButton.Size = UDim2.new(0.32, -5, 1, -30)
selectAllButton.Position = UDim2.new(0.34, 0, 0, 0)
selectAllButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
selectAllButton.Text = "Select All"
selectAllButton.TextColor3 = Color3.fromRGB(255, 255, 255)
selectAllButton.TextSize = 16
selectAllButton.Font = Enum.Font.GothamBold
selectAllButton.Parent = buttonContainer

local selectCorner = Instance.new("UICorner")
selectCorner.CornerRadius = UDim.new(0, 6)
selectCorner.Parent = selectAllButton

local giveButton = Instance.new("TextButton")
giveButton.Name = "GiveButton"
giveButton.Size = UDim2.new(0.32, -5, 1, -30)
giveButton.Position = UDim2.new(0.68, 0, 0, 0)
giveButton.BackgroundColor3 = Color3.fromRGB(50, 200, 100)
giveButton.Text = "Give Selected"
giveButton.TextColor3 = Color3.fromRGB(255, 255, 255)
giveButton.TextSize = 16
giveButton.Font = Enum.Font.GothamBold
giveButton.Parent = buttonContainer

local giveCorner = Instance.new("UICorner")
giveCorner.CornerRadius = UDim.new(0, 6)
giveCorner.Parent = giveButton

local teleportContent = Instance.new("Frame")
teleportContent.Name = "TeleportContent"
teleportContent.Size = UDim2.new(1, 0, 1, -55)
teleportContent.Position = UDim2.new(0, 0, 0, 55)
teleportContent.BackgroundTransparency = 1
teleportContent.Visible = false
teleportContent.Parent = mainFrame

local warningLabel = Instance.new("TextLabel")
warningLabel.Name = "WarningLabel"
warningLabel.Size = UDim2.new(1, -20, 0, 30)
warningLabel.Position = UDim2.new(0, 10, 0, 5)
warningLabel.BackgroundTransparency = 1
warningLabel.Text = "⚠️ You needa be inside truck or else it wont work dummy boy"
warningLabel.TextColor3 = Color3.fromRGB(255, 200, 100)
warningLabel.TextSize = 13
warningLabel.Font = Enum.Font.GothamBold
warningLabel.TextXAlignment = Enum.TextXAlignment.Left
warningLabel.Parent = teleportContent

local locations = {
    {name = "Slovenia", position = Vector3.new(-4092, 109, 22304)},
    {name = "Albania", position = Vector3.new(6857, 53, 6181)},
    {name = "Turkey", position = Vector3.new(6528, 124, -9751)},
    {name = "Serbia", position = Vector3.new(-1468, 65, 5693)},
    {name = "Macedonia", position = Vector3.new(4285, 124, 3082)},
    {name = "Croatia", position = Vector3.new(-4384, 107, 14492)},
    {name = "Bulgaria", position = Vector3.new(1699, 65, 961)},
    {name = "Greece", position = Vector3.new(15000, 67, 1315)}
}

local teleportScrollFrame = Instance.new("ScrollingFrame")
teleportScrollFrame.Name = "TeleportList"
teleportScrollFrame.Size = UDim2.new(1, -20, 1, -50)
teleportScrollFrame.Position = UDim2.new(0, 10, 0, 40)
teleportScrollFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
teleportScrollFrame.BorderSizePixel = 0
teleportScrollFrame.ScrollBarThickness = 6
teleportScrollFrame.Parent = teleportContent

local teleportScrollCorner = Instance.new("UICorner")
teleportScrollCorner.CornerRadius = UDim.new(0, 6)
teleportScrollCorner.Parent = teleportScrollFrame

local teleportListLayout = Instance.new("UIListLayout")
teleportListLayout.Padding = UDim.new(0, 8)
teleportListLayout.SortOrder = Enum.SortOrder.LayoutOrder
teleportListLayout.Parent = teleportScrollFrame

local teamsContent = Instance.new("Frame")
teamsContent.Name = "TeamsContent"
teamsContent.Size = UDim2.new(1, 0, 1, -55)
teamsContent.Position = UDim2.new(0, 0, 0, 55)
teamsContent.BackgroundTransparency = 1
teamsContent.Visible = false
teamsContent.Parent = mainFrame

local teamsList = {
    "Romanian Army", "Romanian Police", "Serbian Army", "Serbian Police", 
    "Slovenian Army", "Slovenian Police", "Staff", "Turkish Army", 
    "Turkish Police", "Vice President", "Bosnian Army", "Bosnian Police", 
    "Bulgarian Army", "Bulgarian Police", "Civilian", "Croatian Army", 
    "Croatian Police", "Government", "Greek Army", "Greek Police", 
    "Jailed", "Kosovar Army", "Kosovar Police", "Macedonian Army", 
    "Macedonian Police", "Montenegrin Army", "Montenegrin Police", 
    "PRESS", "President"
}

local teamsScrollFrame = Instance.new("ScrollingFrame")
teamsScrollFrame.Name = "TeamsList"
teamsScrollFrame.Size = UDim2.new(1, -20, 1, -20)
teamsScrollFrame.Position = UDim2.new(0, 10, 0, 10)
teamsScrollFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
teamsScrollFrame.BorderSizePixel = 0
teamsScrollFrame.ScrollBarThickness = 6
teamsScrollFrame.Parent = teamsContent

local teamsScrollCorner = Instance.new("UICorner")
teamsScrollCorner.CornerRadius = UDim.new(0, 6)
teamsScrollCorner.Parent = teamsScrollFrame

local teamsListLayout = Instance.new("UIListLayout")
teamsListLayout.Padding = UDim.new(0, 8)
teamsListLayout.SortOrder = Enum.SortOrder.Name
teamsListLayout.Parent = teamsScrollFrame

local function changeTeam(teamName)
    local args = {
        teamName
    }
    local remoteEvent = game:GetService("ReplicatedStorage"):WaitForChild("ChangeTeamAndRespawn")
    remoteEvent:FireServer(unpack(args))
    print("Attempting to change team to: " .. teamName)
end

for i, teamName in ipairs(teamsList) do
    local teamButton = Instance.new("TextButton")
    teamButton.Name = teamName
    teamButton.Size = UDim2.new(1, -10, 0, 35)
    teamButton.BackgroundColor3 = Color3.fromRGB(55, 55, 60)
    teamButton.Text = teamName
    teamButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    teamButton.TextSize = 16
    teamButton.Font = Enum.Font.GothamBold
    teamButton.LayoutOrder = i
    teamButton.Parent = teamsScrollFrame
    
    local teamButtonCorner = Instance.new("UICorner")
    teamButtonCorner.CornerRadius = UDim.new(0, 6)
    teamButtonCorner.Parent = teamButton
    
    local teamIcon = Instance.new("ImageLabel")
    teamIcon.Size = UDim2.new(0, 20, 0, 20)
    teamIcon.Position = UDim2.new(0, 10, 0.5, -10)
    teamIcon.BackgroundTransparency = 1
    teamIcon.Image = "rbxasset://textures/ui/GuiImagePlaceholder.png"
    teamIcon.ImageTransparency = 0.5
    teamIcon.Parent = teamButton
    
    teamButton.TextXAlignment = Enum.TextXAlignment.Center
    
    teamButton.MouseButton1Click:Connect(function()
        changeTeam(teamName)
    end)
end

teamsScrollFrame.CanvasSize = UDim2.new(0, 0, 0, teamsListLayout.AbsoluteContentSize.Y + 10)

local function findAChassisCar()
    local character = player.Character
    if not character then return nil end
    
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj.Name == "DriveSeat" and obj.Parent and obj.Parent:FindFirstChild("Body") then
            if obj.Occupant and obj.Occupant.Parent == character then
                return obj.Parent
            end
        end
    end
    return nil
end

local function fastTeleportCar(car, targetPos)
    local mainPart = car.Body:FindFirstChild("Chassis") or 
                     car.Body:FindFirstChild("Main") or 
                     car.Body:FindFirstChild("VehicleSeat") or
                     car.Body:FindFirstChildOfClass("Part")
    
    if not mainPart then
        warn("Error finding main part")
        return
    end
    
    local anchoredParts = {}
    for _, part in pairs(car:GetDescendants()) do
        if part:IsA("BasePart") and not part.Anchored then
            part.Anchored = true
            table.insert(anchoredParts, part)
        end
    end
    
    if not car.PrimaryPart then
        car.PrimaryPart = mainPart
    end
    
    car:SetPrimaryPartCFrame(CFrame.new(targetPos))
    
    wait(0.1)
    for _, part in pairs(anchoredParts) do
        if part and part.Parent then
            part.Anchored = false
        end
    end
end

local function teleportToLocation(targetPosition)
    local car = findAChassisCar()
    
    if car and car:FindFirstChild("Body") then
        fastTeleportCar(car, targetPosition)
        print("Teleported to location")
    else
        warn("truck not found or you aren't in the driver seat")
    end
end

for i, location in ipairs(locations) do
    local locationButton = Instance.new("TextButton")
    locationButton.Name = location.name
    locationButton.Size = UDim2.new(1, -10, 0, 45)
    locationButton.BackgroundColor3 = Color3.fromRGB(55, 55, 60)
    locationButton.Text = location.name
    locationButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    locationButton.TextSize = 18
    locationButton.Font = Enum.Font.GothamBold
    locationButton.LayoutOrder = i
    locationButton.Parent = teleportScrollFrame
    
    local locationCorner = Instance.new("UICorner")
    locationCorner.CornerRadius = UDim.new(0, 6)
    locationCorner.Parent = locationButton
    
    local posLabel = Instance.new("TextLabel")
    posLabel.Size = UDim2.new(1, -10, 0, 15)
    posLabel.Position = UDim2.new(0, 5, 1, -18)
    posLabel.BackgroundTransparency = 1
    posLabel.Text = string.format("%.0f, %.0f, %.0f", location.position.X, location.position.Y, location.position.Z)
    posLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
    posLabel.TextSize = 12
    posLabel.Font = Enum.Font.Gotham
    posLabel.Parent = locationButton
    
    locationButton.MouseButton1Click:Connect(function()
        teleportToLocation(location.position)
    end)
end

teleportScrollFrame.CanvasSize = UDim2.new(0, 0, 0, teleportListLayout.AbsoluteContentSize.Y + 10)

local toolData = {}
local isMinimized = false
local originalSize = mainFrame.Size
local currentTab = "Tools"

local UserInputService = game:GetService("UserInputService")
local dragging
local dragInput
local dragStart
local startPos

local function update(input)
    local delta = input.Position - dragStart
    mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

tabContainer.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

tabContainer.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

toggleButton.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    
    if isMinimized then
        mainFrame.Size = UDim2.new(0, 400, 0, 50)
        toggleButton.Text = "+"
        tabContainer.Visible = false
        toolsContent.Visible = false
        teleportContent.Visible = false
        teamsContent.Visible = false
    else
        mainFrame.Size = originalSize
        toggleButton.Text = "−"
        tabContainer.Visible = true
        if currentTab == "Tools" then
            toolsContent.Visible = true
            teleportContent.Visible = false
            teamsContent.Visible = false
        elseif currentTab == "Teleport" then
            toolsContent.Visible = false
            teleportContent.Visible = true
            teamsContent.Visible = false
        else
            toolsContent.Visible = false
            teleportContent.Visible = false
            teamsContent.Visible = true
        end
    end
end)

local function createToolEntry(tool)
    local entry = Instance.new("Frame")
    entry.Name = tool.Name
    entry.Size = UDim2.new(1, -10, 0, 35)
    entry.BackgroundColor3 = Color3.fromRGB(55, 55, 60)
    entry.BorderSizePixel = 0
    
    local entryCorner = Instance.new("UICorner")
    entryCorner.CornerRadius = UDim.new(0, 4)
    entryCorner.Parent = entry
    
    local checkbox = Instance.new("TextButton")
    checkbox.Name = "Checkbox"
    checkbox.Size = UDim2.new(0, 25, 0, 25)
    checkbox.Position = UDim2.new(0, 5, 0.5, -12.5)
    checkbox.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    checkbox.Text = ""
    checkbox.Parent = entry
    
    local checkCorner = Instance.new("UICorner")
    checkCorner.CornerRadius = UDim.new(0, 4)
    checkCorner.Parent = checkbox
    
    local checkmark = Instance.new("TextLabel")
    checkmark.Name = "Checkmark"
    checkmark.Size = UDim2.new(1, 0, 1, 0)
    checkmark.BackgroundTransparency = 1
    checkmark.Text = "✓"
    checkmark.TextColor3 = Color3.fromRGB(50, 200, 100)
    checkmark.TextSize = 20
    checkmark.Font = Enum.Font.GothamBold
    checkmark.Visible = false
    checkmark.Parent = checkbox
    
    local label = Instance.new("TextLabel")
    label.Name = "Label"
    label.Size = UDim2.new(1, -40, 1, 0)
    label.Position = UDim2.new(0, 35, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = tool.Name
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextSize = 14
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextTruncate = Enum.TextTruncate.AtEnd
    label.Parent = entry
    
    checkbox.MouseButton1Click:Connect(function()
        toolData[tool].selected = not toolData[tool].selected
        checkmark.Visible = toolData[tool].selected
    end)
    
    return entry
end

local function findAllTools()
    local tools = {}
    for _, item in pairs(game:GetDescendants()) do
        if item:IsA("Tool") then
            table.insert(tools, item)
        end
    end
    return tools
end

local function refreshToolList()
    for _, child in pairs(scrollFrame:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end
    
    toolData = {}
    
    local tools = findAllTools()
    
    for _, tool in pairs(tools) do
        toolData[tool] = {
            tool = tool,
            selected = false
        }
        
        local entry = createToolEntry(tool)
        entry.Parent = scrollFrame
    end
    
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 10)
    countLabel.Text = "Tools found: " .. #tools
end

refreshButton.MouseButton1Click:Connect(function()
    refreshToolList()
end)

local allSelected = false
selectAllButton.MouseButton1Click:Connect(function()
    allSelected = not allSelected
    
    for tool, data in pairs(toolData) do
        data.selected = allSelected
        local entry = scrollFrame:FindFirstChild(tool.Name)
        if entry then
            local checkmark = entry.Checkbox.Checkmark
            checkmark.Visible = allSelected
        end
    end
    
    selectAllButton.Text = allSelected and "Deselect All" or "Select All"
end)

giveButton.MouseButton1Click:Connect(function()
    local selectedCount = 0
    
    for tool, data in pairs(toolData) do
        if data.selected then
            local toolClone = tool:Clone()
            toolClone.Parent = player.Backpack
            selectedCount = selectedCount + 1
        end
    end
    
    if selectedCount > 0 then
        print("Gave " .. selectedCount .. " tools to player")
    end
end)

local function switchTab(tabName)
    if tabName == "Tools" then
        toolsContent.Visible = true
        teleportContent.Visible = false
        teamsContent.Visible = false
        toolsTabButton.BackgroundColor3 = Color3.fromRGB(50, 120, 200)
        teleportTabButton.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
        teamsTabButton.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
    elseif tabName == "Teleport" then
        toolsContent.Visible = false
        teleportContent.Visible = true
        teamsContent.Visible = false
        toolsTabButton.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
        teleportTabButton.BackgroundColor3 = Color3.fromRGB(50, 120, 200)
        teamsTabButton.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
    else
        toolsContent.Visible = false
        teleportContent.Visible = false
        teamsContent.Visible = true
        toolsTabButton.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
        teleportTabButton.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
        teamsTabButton.BackgroundColor3 = Color3.fromRGB(50, 120, 200)
    end
    currentTab = tabName
end

toolsTabButton.MouseButton1Click:Connect(function()
    switchTab("Tools")
end)

teleportTabButton.MouseButton1Click:Connect(function()
    switchTab("Teleport")
end)

teamsTabButton.MouseButton1Click:Connect(function()
    switchTab("Teams")
end)

refreshToolList()
