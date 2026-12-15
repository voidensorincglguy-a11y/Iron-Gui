local TweenService = game:GetService("TweenService")
local Buttons = 0

local Tabs = {}
Tabs.__index = Tabs

local LibGui = {}
LibGui.__index = LibGui

local success, result = pcall(gethui)

if not success then
    error("Executer Not supported!")
end

LibGui.new = function(Args: {Title: string})
    local self = setmetatable({}, LibGui)

    self.Size = UDim2.new(0.75, 0, 0.75, 0)

    self.Position = UDim2.new(0.15, 0, 0.15, 0)

    self.ScreenGui = Instance.new("ScreenGui", gethui())
    self.ScreenGui.Name = "LibGui"

    self.HomeTab = Instance.new("CanvasGroup", self.ScreenGui)
    self.HomeTab.Size = self.Size
    self.HomeTab.Position = self.Position
    self.HomeTab.BackgroundColor3 = Color3.fromRGB(30, 30, 30)

    local UICorner = Instance.new("UICorner", self.HomeTab)
    local UIStroke = Instance.new("UIStroke", self.HomeTab)
    UIStroke.Color = Color3.new(0.25, 0.25, 0.25)
    UIStroke.Transparency = 0.5

    local ExitButton = Instance.new("TextButton", self.HomeTab)
    ExitButton.Position = UDim2.new(1, -20, 0, 0)
    ExitButton.Text = "×"
    ExitButton.BorderSizePixel = 0
    ExitButton.BackgroundTransparency = 0
    ExitButton.Size = UDim2.new(0,20,0,20)
    ExitButton.TextColor3 = Color3.new(1,1,1)
    ExitButton.TextScaled = true
    ExitButton.ZIndex = 2
    ExitButton.BackgroundColor3 = self.HomeTab.BackgroundColor3
    ExitButton.Font = Enum.Font.Gotham

    local UCEB = Instance.new("UICorner", ExitButton)

    self.Title = Instance.new("TextLabel", self.HomeTab)
    self.Title.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    self.Title.Size = UDim2.new(0.1, 0, 0.075, 0)
    self.Title.Position = UDim2.new(0.16, 0, 0, 3)
    self.Title.Font = Enum.Font.Code
    self.Title.Text = Args.Title
    self.Title.TextColor3 = Color3.new(1,1,1)
    self.Title.TextSize = 13
    self.Title.TextXAlignment = Enum.TextXAlignment.Left
    self.Title.AutomaticSize = Enum.AutomaticSize.X
    self.Title.ZIndex = 2

    local UCT = Instance.new("UICorner", self.Title)
    UCT.CornerRadius = UDim.new(0, 3)

    local UST = Instance.new("UIStroke", self.Title)
    UST.Color = Color3.fromRGB(50, 50, 50)
    UST.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    self.FloatingButton = Instance.new("TextButton", self.ScreenGui)
    self.FloatingButton.Text = "Maximize"
    self.FloatingButton.TextSize = 16
    self.FloatingButton.TextWrap = true
    self.FloatingButton.Font = Enum.Font.Gotham
    self.FloatingButton.Size = UDim2.new(0.05, 0, 0.4, 0)
    self.FloatingButton.Position = UDim2.new(0, 0, 0.4, 0)
    self.FloatingButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    self.FloatingButton.BackgroundTransparency = 1
    self.FloatingButton.TextTransparency = 1
    self.FloatingButton.TextColor3 = Color3.new(1, 1, 1)

    local UCFB = Instance.new("UICorner", self.FloatingButton)

    local function Exit()
        local ti = TweenInfo.new(0.35, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
        local Tween = TweenService:Create(self.HomeTab, ti, {BackgroundTransparency = 1, Size = UDim2.new(0,0,0,0), Position = self.FloatingButton.Position})
        local Tween2 = TweenService:Create(self.FloatingButton, ti, {BackgroundTransparency = 0, TextTransparency = 0})
        Tween:Play()
        Tween2:Play()
    end

    local function Open()
        local ti = TweenInfo.new(0.35, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
        local Tween = TweenService:Create(self.HomeTab, ti, {BackgroundTransparency = 0, Size = self.Size, Position = self.Position})
        local Tween2 = TweenService:Create(self.FloatingButton, ti, {BackgroundTransparency = 1, TextTransparency = 1})
        Tween:Play()
        Tween2:Play()
    end

    ExitButton.MouseButton1Click:Connect(Exit)
    self.FloatingButton.MouseButton1Click:Connect(Open)

    self.ButtonTabs = Instance.new("Frame", self.HomeTab)
    self.ButtonTabs.Size = UDim2.new(0.15, 0, 1, 0)
    self.ButtonTabs.Name = "UIButtonlayout"
    self.ButtonTabs.BackgroundColor3 = Color3.fromRGB(10, 10, 10)

    local ULLBT = Instance.new("UIListLayout", self.ButtonTabs)
    ULLBT.Padding = UDim.new(0, 5)

    local UIPadding = Instance.new("UIPadding", self.ButtonTabs)
    UIPadding.PaddingLeft= UDim.new(0, 5)
    UIPadding.PaddingRight= UDim.new(0, 5)
    UIPadding.PaddingBottom= UDim.new(0, 5)
    UIPadding.PaddingTop= UDim.new(0, 5)

    local Invisible = Instance.new("Frame", self.ButtonTabs)
    Invisible.BackgroundTransparency = 1
    Invisible.Size = UDim2.new(1, 0, 0.1, 0)

    self.Tab = Instance.new("Frame", self.HomeTab)
    self.Tab.Size = UDim2.new(0.85, 0, 1, 0)
    self.Tab.Position = UDim2.new(0.15, 0, 0, 0)
    self.Tab.BackgroundTransparency = 1
    self.Tab.Name = "HomeTab"

    local UCBT = Instance.new("UICorner", self.ButtonTabs)
    UCBT.BottomRightRadius = UDim.new(0,0)
    UCBT.TopRightRadius = UDim.new(0,0)

    local USBT = Instance.new("UIStroke", self.ButtonTabs)
    USBT.Color = Color3.new(0.4, 0.4, 0.4)
    USBT.Transparency = 0.4
    return self
end

LibGui.CreateTab = function(self, Args: {Name: string})
    Buttons += 1
    local NewTab = setmetatable({}, Tabs)

    NewTab.Tab = Instance.new("ScrollingFrame", self.Tab)
    NewTab.Tab.BackgroundTransparency = 1
    NewTab.Tab.CanvasSize = UDim2.new(0,0,0,0)
    NewTab.Tab.AutomaticCanvasSize = Enum.AutomaticSize.Y
    NewTab.Tab.ScrollBarThickness = 0
    NewTab.Tab.Name = Args.Name
    NewTab.Tab.Size = UDim2.new(1, 0, 1, 0)
    NewTab.Tab.Visible = false

    NewTab.TabButton = Instance.new("TextButton", self.ButtonTabs)

    local Indent = Instance.new("Frame", NewTab.Tab)
    Indent.Size = UDim2.new(1, 0, 0.085, 0)
    Indent.BackgroundTransparency = 1

    local ULLT = Instance.new("UIListLayout", NewTab.Tab)
    ULLT.Padding = UDim.new(0, 5)

    local UPT = Instance.new("UIPadding", NewTab.Tab)
    UPT.PaddingLeft = UDim.new(0, 5)
    UPT.PaddingRight = UDim.new(0, 5)
    UPT.PaddingBottom = UDim.new(0, 5)
    UPT.PaddingTop = UDim.new(0, 5)
    NewTab.TabButton.Text = Args.Name
    NewTab.TabButton.Size = UDim2.new(1, 0, 0.1, 0)
    NewTab.TabButton.TextScaled = true
    NewTab.TabButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    NewTab.TabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    NewTab.TabButton.Font = Enum.Font.Code

    local USTB = Instance.new("UIStroke", NewTab.TabButton)
    USTB.Color = Color3.new(0.2, 0.2, 0.2)
    USTB.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    local UCTB = Instance.new("UICorner", NewTab.TabButton)
    UCTB.CornerRadius = UDim.new(0, 4)

    local function FindTab()
        for _, TabObject in self.Tab:GetChildren() do
            if TabObject:IsA("ScrollingFrame") then
                TabObject.Visible = TabObject == NewTab.Tab
            end
        end
    end

    NewTab.TabButton.MouseButton1Click:Connect(FindTab)
    return NewTab
end

Tabs.CreateToggle = function(NewTab, Args: {Name: string, callback: (...any) -> (...any)})
    local tweeninfo = TweenInfo.new(unpack({
        0.25,
        Enum.EasingStyle.Sine,
        Enum.EasingDirection.InOut
    }))

    local Structure = Instance.new("Frame", NewTab.Tab)
    Structure.Size = UDim2.new(1, 0, 0.1, 0)
    Structure.BackgroundColor3 = Color3.fromRGB(20, 20, 20)

    local UCS = Instance.new("UICorner", Structure)

    local USS = Instance.new("UIStroke", Structure)
    USS.Color = Color3.fromRGB(20, 20, 20)

    local Button = Instance.new("TextButton", Structure)
    Button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    Button.Size = UDim2.new(0.1, 0, 0.8, 0)
    Button.Text = ""
    Button.Position = UDim2.new(0.891, 0, 0.100000001, 0)

    local UCB = Instance.new("UICorner", Button)
    UCB.CornerRadius = UDim.new(0, 16) -- A little bit Circl-ish

    local USB = Instance.new("UIStroke", Button)
    USB.Color = Color3.fromRGB(255, 255, 255) -- White
    USB.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    local UPB = Instance.new("UIPadding", Button)
    UPB.PaddingLeft = UDim.new(0, 2)
    UPB.PaddingRight = UDim.new(0, 2)
    UPB.PaddingBottom = UDim.new(0, 2)
    UPB.PaddingTop = UDim.new(0, 2)

    local Frame = Instance.new("Frame", Button)
    Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Frame.Size = UDim2.new(0.4, 0, 1, 0)
    Frame.Position = UDim2.new(0.6, 0, 0, 0)

    local UCF = Instance.new("UICorner", Frame)
    UCF.CornerRadius = UDim.new(0, 16)

    local TextName = Instance.new("TextLabel", Structure)
    TextName.BackgroundTransparency = 1
    TextName.TextColor3 = Color3.new(1,1,1)
    TextName.Text = Args.Name
    TextName.Size = UDim2.new(0.05, 0, 0.5, 0)
    TextName.Font = Enum.Font.Gotham
    TextName.TextSize = 16
    TextName.Position = UDim2.new(0.02, 0, 0.3, 0)
    TextName.TextXAlignment = Enum.TextXAlignment.Left

    local State = false

    local function OnClick()
        local tween = not State and TweenService:Create(Frame, tweeninfo, {Position = UDim2.new(0, 0, 0, 0)}) or TweenService:Create(Frame, tweeninfo, {Position = UDim2.new(0.6, 0, 0, 0)})
        local tween2 = not State and TweenService:Create(Button, tweeninfo, {BackgroundColor3 = Color3.fromRGB(100, 140, 255)}) or TweenService:Create(Button, tweeninfo, {BackgroundColor3 = Color3.fromRGB(0,0,0)})
        State = not State
        task.spawn(Args.callback, State)
        tween:Play()
        tween2:Play()
    end

    Button.MouseButton1Click:Connect(OnClick)
end

Tabs.CreateTextBox = function(NewTab, Args: {Name: string, Text: string, PlaceholderText: string, callback: (...any) -> (...any)})
    local Structure = Instance.new("Frame", NewTab.Tab)
    Structure.Size = UDim2.new(1, 0, 0.1, 0)
    Structure.BackgroundColor3 = Color3.fromRGB(20, 20, 20)

    local UCS = Instance.new("UICorner", Structure)

    local USS = Instance.new("UIStroke", Structure)
    USS.Color = Color3.fromRGB(20, 20, 20)

    local TextBox = Instance.new("TextBox", Structure)
    TextBox.Text = Args.Text
    TextBox.PlaceholderText = Args.PlaceholderText
    TextBox.TextColor3 = Color3.new(1, 1, 1)
    TextBox.Font = Enum.Font.Code
    TextBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    TextBox.TextSize = 12
    TextBox.Size = UDim2.new(0.2, 0, 0.8, 0)
    TextBox.Position = UDim2.new(0.791, 0, 0.100000001, 0)

    local UCTB = Instance.new("UICorner", TextBox)

    local TextName = Instance.new("TextLabel", Structure)
    TextName.BackgroundTransparency = 1
    TextName.TextColor3 = Color3.new(1,1,1)
    TextName.Text = Args.Name
    TextName.Size = UDim2.new(0.05, 0, 0.5, 0)
    TextName.Font = Enum.Font.Gotham
    TextName.TextSize = 16
    TextName.Position = UDim2.new(0.02, 0, 0.3, 0)
    TextName.TextXAlignment = Enum.TextXAlignment.Left

    Args.callback(TextBox)


end

return LibGui
