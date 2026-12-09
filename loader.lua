local P, Cam, RS, UIS = game:GetService("Players").LocalPlayer, 
workspace.CurrentCamera, game:GetService("RunService"), 
game:GetService("UserInputService") 
local Players = game:GetService("Players") 
local CG = game:GetService("CoreGui") 
local TS = game:GetService("TweenService")

if CG:FindFirstChild("DeltaUltimateUI") then CG.DeltaUltimateUI:Destroy() end 

local OWNER_NAME = "GG_gamerz002" 
local SCRIPT_TITLE = "⚡ ARJUN 甩飞 GUI ⚡" 
local ACCENT = Color3.fromRGB(255, 60, 90) 
local ACCENT_GLOW = Color3.fromRGB(255, 110, 70) 
local BG_DARK = Color3.fromRGB(18, 20, 28) 
local BG_LIGHT = Color3.fromRGB(26, 29, 40) 
local BG_INPUT = Color3.fromRGB(12, 14, 20) 
local TEXT_MAIN = Color3.fromRGB(245, 245, 250) 
local TEXT_SUB = Color3.fromRGB(170, 175, 190) 

local function tw(obj, props, time, style) TS:Create(obj, TweenInfo.new(time or 0.3, style or Enum.EasingStyle.Quint, Enum.EasingDirection.Out), props):Play() end 
local function c(cls, props) local i = Instance.new(cls); for k, v in pairs(props) do i[k] = v end; return i end 
local function corner(p, r) c("UICorner", {CornerRadius = UDim.new(0, r or 8), Parent = p}) end 
local function stroke(p, col, thick) c("UIStroke", {Color = col or Color3.fromRGB(40, 45, 60), Thickness = thick or 1, Parent = p}) end 
local function gradient(p, c1, c2, rot) c("UIGradient", {Color = ColorSequence.new{ColorSequenceKeypoint.new(0, c1), ColorSequenceKeypoint.new(1, c2)}, Rotation = rot or 0, Parent = p}) end 

local Gui = c("ScreenGui", {Name = "DeltaUltimateUI", ResetOnSpawn = false, Parent = pcall(function() return CG end) and CG or P:WaitForChild("PlayerGui")}) 
local NotifContainer = c("Frame", {Size = UDim2.new(0, 260, 1, -100), Position = UDim2.new(0, 15, 0, 50), BackgroundTransparency = 1, Parent = Gui}) 
c("UIListLayout", {Padding = UDim.new(0, 12), VerticalAlignment = Enum.VerticalAlignment.Top, Parent = NotifContainer}) 

local function Notify(title, msg, color) 
    local wrapper = c("Frame", {Size = UDim2.new(1, 0, 0, 65), BackgroundTransparency = 1, Parent = NotifContainer}) 
    local notif = c("Frame", {Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(-1.5, 0, 0, 0), BackgroundColor3 = BG_DARK, Parent = wrapper}) 
    corner(notif, 12); stroke(notif, Color3.fromRGB(45, 50, 65), 1.5) 
    local accent = c("Frame", {Size = UDim2.new(0, 5, 1, 0), BackgroundColor3 = color or ACCENT, Parent = notif}); corner(accent, 12) 
    gradient(accent, color or ACCENT, ACCENT_GLOW, 90) 
    c("TextLabel", {Size = UDim2.new(1, -24, 0, 20), Position = UDim2.new(0, 16, 0, 10), Text = title, TextColor3 = color or ACCENT, Font = Enum.Font.GothamBlack, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1, Parent = notif}) 
    c("TextLabel", {Size = UDim2.new(1, -24, 0, 20), Position = UDim2.new(0, 16, 0, 32), Text = msg, TextColor3 = TEXT_SUB, Font = Enum.Font.GothamMedium, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1, Parent = notif}) 
    tw(notif, {Position = UDim2.new(0, 0, 0, 0)}, 0.5, Enum.EasingStyle.Bounce) 
    task.delay(3.5, function() tw(notif, {Position = UDim2.new(-1.5, 0, 0, 0)}, 0.4, Enum.EasingStyle.Back) task.wait(0.4); wrapper:Destroy() end) 
end 

local Main = c("Frame", {Size = UDim2.new(0, 290, 0, 380), Position = UDim2.new(0.5, -145, 0.2, 0), BackgroundColor3 = BG_DARK, Active = true, Parent = Gui, ClipsDescendants = true}) 
corner(Main, 12); stroke(Main, ACCENT, 1.5) 
gradient(Main, Color3.fromRGB(24, 27, 36), Color3.fromRGB(14, 15, 22), 45) 

local Top = c("Frame", {Size = UDim2.new(1, 0, 0, 50), BackgroundColor3 = Color3.fromRGB(15, 17, 24), BackgroundTransparency = 0.3, Parent = Main}) 
local Title = c("TextLabel", {Size = UDim2.new(1, -40, 0, 22), Position = UDim2.new(0, 16, 0, 8), Text = SCRIPT_TITLE, TextColor3 = Color3.fromRGB(255, 255, 255), TextSize = 16, Font = Enum.Font.GothamBlack, TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1, Parent = Top}) 
gradient(Title, ACCENT, ACCENT_GLOW, 0) 
local SubLbl = c("TextLabel", {Size = UDim2.new(1, -40, 0, 12), Position = UDim2.new(0, 16, 0, 30), Text = "作者：Arjun (用户: GG_gamerz002)", TextSize = 9, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1, Parent = Top}) 
task.spawn(function() while task.wait() do SubLbl.TextColor3 = Color3.fromHSV(tick() % 4 / 4, 1, 1) end end) 

local MinBtn = c("TextButton", {Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(1, -38, 0, 11), BackgroundColor3 = BG_LIGHT, Text = "-", TextColor3 = Color3.fromRGB(255, 255, 255), TextSize = 16, Font = Enum.Font.GothamBold, Parent = Top, AutoButtonColor = false}) 
corner(MinBtn, 8); stroke(MinBtn, Color3.fromRGB(55, 60, 75)) 

local Div = c("Frame", {Size = UDim2.new(1, 0, 0, 2), Position = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0, Parent = Main}) 

-- 拖拽逻辑
local drag, dStart, sPos = false, nil, nil 
Top.InputBegan:Connect(function(i) if i.UserInputType.Name:find("Mouse") or i.UserInputType.Name == "Touch" then drag = true; dStart = i.Position; sPos = Main.Position end end) 
UIS.InputChanged:Connect(function(i) if drag and (i.UserInputType.Name:find("Mouse") or i.UserInputType.Name == "Touch") then local d = i.Position - dStart; Main.Position = UDim2.new(sPos.X.Scale, sPos.X.Offset + d.X, sPos.Y.Scale, sPos.Y.Offset + d.Y) end end) 
UIS.InputEnded:Connect(function(i) if i.UserInputType.Name:find("Mouse") or i.UserInputType.Name == "Touch" then drag = false end end) 

local Content = c("ScrollingFrame", {Size = UDim2.new(1, -16, 1, -65), Position = UDim2.new(0, 8, 0, 58), BackgroundTransparency = 1, CanvasSize = UDim2.new(0, 0, 0, 0), ScrollBarThickness = 2, ScrollBarImageColor3 = ACCENT, Parent = Main}) 
local Layout = c("UIListLayout", {Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = Content}) 
Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() Content.CanvasSize = UDim2.new(0, 0, 0, Layout.AbsoluteContentSize.Y + 20) end) 

local isMin = false 
MinBtn.MouseButton1Click:Connect(function() 
    isMin = not isMin 
    if isMin then 
        tw(Content, {CanvasPosition = Vector2.new(0,0)}, 0.2); task.wait(0.1); Content.Visible = false; tw(Main, {Size = UDim2.new(0, 290, 0, 50)}, 0.4, Enum.EasingStyle.Back) 
    else 
        tw(Main, {Size = UDim2.new(0, 290, 0, 380)}, 0.4, Enum.EasingStyle.Back); task.wait(0.2); Content.Visible = true 
    end 
    MinBtn.Text = isMin and "+" or "-" 
end) 

local curOrder = 0 
local function O() curOrder = curOrder + 10; return curOrder end 

local function AttachInfo(parentFrame, infoString, layoutOrderNum, btnPos) 
    local InfoBtn = c("TextButton", {Size = UDim2.new(0, 24, 0, 24), AnchorPoint = Vector2.new(1, 0.5), Position = btnPos, BackgroundColor3 = Color3.fromRGB(35, 38, 50), Text = "?", TextColor3 = ACCENT_GLOW, Font = Enum.Font.GothamBlack, TextSize = 12, Parent = parentFrame, AutoButtonColor = false}) 
    corner(InfoBtn, 12); stroke(InfoBtn, Color3.fromRGB(70, 75, 90)) 
    local InfoTxt = c("TextLabel", {Size = UDim2.new(1, 0, 0, 22), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = layoutOrderNum, BackgroundColor3 = Color3.fromRGB(30, 25, 35), Text = " " .. infoString, TextColor3 = Color3.fromRGB(255, 210, 120), Font = Enum.Font.GothamMedium, TextSize = 14, TextWrapped = true, Visible = false, BackgroundTransparency = 1, TextTransparency = 1, Parent = Content}) 
    corner(InfoTxt, 8); stroke(InfoTxt, Color3.fromRGB(255, 120, 60), 1) 
    c("UIPadding", {PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), Parent = InfoTxt}) 
    local InfoStroke = InfoTxt:FindFirstChildOfClass("UIStroke"); if InfoStroke then InfoStroke.Transparency = 1 end 
    InfoBtn.MouseButton1Click:Connect(function() 
        tw(InfoBtn, {Size = UDim2.new(0, 20, 0, 20)}, 0.1); task.wait(0.1); tw(InfoBtn, {Size = UDim2.new(0, 24, 0, 24)}, 0.2, Enum.EasingStyle.Bounce) 
        InfoTxt.Visible = true; tw(InfoTxt, {BackgroundTransparency = 0.1, TextTransparency = 0}, 0.3) 
        if InfoStroke then tw(InfoStroke, {Transparency = 0.1}, 0.3) end 
        local clickTime = tick(); InfoTxt:SetAttribute("LastToggled", clickTime) 
        task.delay(10, function() 
            if InfoTxt:GetAttribute("LastToggled") == clickTime and InfoTxt.Visible then 
                tw(InfoTxt, {BackgroundTransparency = 1, TextTransparency = 1}, 0.5) 
                if InfoStroke then tw(InfoStroke, {Transparency = 1}, 0.5) end 
                task.wait(0.5) 
                if InfoTxt:GetAttribute("LastToggled") == clickTime then InfoTxt.Visible = false end 
            end 
        end) 
    end) 
end 

local function MakeHeader(txt, infoText) 
    local order = O() 
    local container = c("Frame", {Size = UDim2.new(1, 0, 0, 24), LayoutOrder = order, BackgroundTransparency = 1, Parent = Content}) 
    local ribbon = c("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = ACCENT, BackgroundTransparency = 0.85, Parent = container}); corner(ribbon, 6) 
    c("UIGradient", {Color = ColorSequence.new(ACCENT), Transparency = NumberSequence.new{NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(1, 1)}, Parent = ribbon}) 
    c("Frame", {Size = UDim2.new(0, 4, 1, 0), Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = ACCENT, BorderSizePixel = 0, Parent = container}) 
    c("TextLabel", {Size = UDim2.new(1, -12, 1, 0), Position = UDim2.new(0, 12, 0, 0), Text = txt, TextColor3 = ACCENT_GLOW, Font = Enum.Font.GothamBlack, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1, Parent = container}) 
    if infoText then AttachInfo(container, infoText, order + 1, UDim2.new(1, -4, 0.5, 0)) end 
end 

local function MakeToggle(txt, def, infoText, cb) 
    local st = def; local order = O() 
    local btn = c("TextButton", {Size = UDim2.new(1, 0, 0, 42), LayoutOrder = order, BackgroundColor3 = BG_LIGHT, Text = "", AutoButtonColor = false, Parent = Content}); corner(btn, 10); stroke(btn, Color3.fromRGB(45, 50, 65)) 
    c("TextLabel", {Size = UDim2.new(0.65, 0, 1, 0), Position = UDim2.new(0, 14, 0, 0), Text = txt, TextColor3 = TEXT_MAIN, Font = Enum.Font.GothamSemibold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1, Parent = btn}) 
    local track = c("Frame", {Size = UDim2.new(0, 42, 0, 22), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), BackgroundColor3 = st and ACCENT or Color3.fromRGB(40, 44, 55), Parent = btn}); corner(track, 12) 
    local knob = c("Frame", {Size = UDim2.new(0, 18, 0, 18), Position = UDim2.new(0, st and 22 or 2, 0.5, -9), BackgroundColor3 = Color3.fromRGB(255, 255, 255), Parent = track}); corner(knob, 9) 
    local knobShad = c("Frame", {Size = UDim2.new(0, 18, 0, 18), Position = UDim2.new(0, 0, 0, 1), BackgroundColor3 = Color3.fromRGB(0,0,0), BackgroundTransparency = 0.8, ZIndex = knob.ZIndex - 1, Parent = knob}); corner(knobShad, 9) 
    if infoText then AttachInfo(btn, infoText, order + 1, UDim2.new(1, -62, 0.5, 0)) end 
    btn.MouseButton1Click:Connect(function() 
        st = not st; tw(track, {BackgroundColor3 = st and ACCENT or Color3.fromRGB(40, 44, 55)}, 0.25) 
        tw(knob, {Position = UDim2.new(0, st and 22 or 2, 0.5, -9)}, 0.25, Enum.EasingStyle.Back); cb(st) 
    end) 
end 

local function MakeTextbox(txt, def, minVal, maxVal, infoText, cb) 
    local order = O() 
    local f = c("Frame", {Size = UDim2.new(1, 0, 0, 42), LayoutOrder = order, BackgroundColor3 = BG_LIGHT, Parent = Content}); corner(f, 10); stroke(f, Color3.fromRGB(45, 50, 65)) 
    c("TextLabel", {Size = UDim2.new(0.55, 0, 1, 0), Position = UDim2.new(0, 14, 0, 0), Text = txt, TextColor3 = TEXT_SUB, Font = Enum.Font.GothamSemibold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1, Parent = f}) 
    local box = c("TextBox", {Size = UDim2.new(0.28, 0, 0, 28), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), BackgroundColor3 = BG_INPUT, Text = tostring(def), TextColor3 = ACCENT_GLOW, Font = Enum.Font.GothamBlack, TextSize = 13, Parent = f}); corner(box, 6); stroke(box, Color3.fromRGB(65, 70, 85)) 
    if infoText then AttachInfo(f, infoText, order + 1, UDim2.new(1, -100, 0.5, 0)) end 
    box.FocusLost:Connect(function() local num = tonumber(box.Text); if num then num = math.clamp(num, minVal, maxVal); box.Text = tostring(num); cb(num) else box.Text = tostring(def); cb(def) end end) 
end 

local function MakeButton(txt, c1, c2, strokeCol, infoText, cb) 
    local order = O() 
    local row = c("Frame", {Size = UDim2.new(1, 0, 0, 40), LayoutOrder = order, BackgroundTransparency = 1, Parent = Content}) 
    local bg = c("Frame", {Size = UDim2.new(0.84, 0, 1, 0), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.42, 0, 0.5, 0), BackgroundColor3 = Color3.fromRGB(255, 255, 255), Parent = row}); corner(bg, 10); stroke(bg, strokeCol or ACCENT, 1.5); gradient(bg, c1 or ACCENT, c2 or ACCENT_GLOW, 45) 
    local btn = c("TextButton", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = txt, TextColor3 = Color3.fromRGB(255, 255, 255), Font = Enum.Font.GothamBlack, TextSize = 12, Parent = bg}) 
    c("UIStroke", {Color = Color3.fromRGB(0,0,0), Transparency = 0.5, Thickness = 1, Parent = btn}) 
    if infoText then AttachInfo(row, infoText, order + 1, UDim2.new(0.90, 28, 0.5, 0)) end 
    btn.MouseButton1Click:Connect(function() tw(bg, {Size = UDim2.new(0.80, 0, 0.9, 0)}, 0.1); task.wait(0.1); tw(bg, {Size = UDim2.new(0.84, 0, 1, 0)}, 0.2, Enum.EasingStyle.Bounce); cb() end) 
end 

local function MakeDualButtons(txt1, txt2, info1, info2, cb1, cb2) 
    local order = O() 
    local row = c("Frame", {Size = UDim2.new(1, 0, 0, 42), LayoutOrder = order, BackgroundTransparency = 1, Parent = Content}) 
    local bg1 = c("Frame", {Size = UDim2.new(0.40, 0, 1, 0), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.20, 0, 0.5, 0), BackgroundColor3 = Color3.fromRGB(255, 255, 255), Parent = row}); corner(bg1, 10); stroke(bg1, Color3.fromRGB(10, 130, 80), 1.5); gradient(bg1, Color3.fromRGB(15, 185, 110), Color3.fromRGB(45, 225, 140), 45) 
    local b1 = c("TextButton", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = txt1, TextColor3 = Color3.fromRGB(255, 255, 255), Font = Enum.Font.GothamBlack, TextSize = 14, Parent = bg1}) 
    c("UIStroke", {Color = Color3.fromRGB(0,0,0), Transparency = 0.5, Thickness = 1, Parent = b1}) 
    local bg2 = c("Frame", {Size = UDim2.new(0.40, 0, 1, 0), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.70, 0, 0.5, 0), BackgroundColor3 = Color3.fromRGB(255, 255, 255), Parent = row}); corner(bg2, 10); stroke(bg2, Color3.fromRGB(160, 25, 35), 1.5); gradient(bg2, Color3.fromRGB(225, 50, 60), Color3.fromRGB(255, 85, 95), 45) 
    local b2 = c("TextButton", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = txt2, TextColor3 = Color3.fromRGB(255, 255, 255), Font = Enum.Font.GothamBlack, TextSize = 14, Parent = bg2}) 
    c("UIStroke", {Color = Color3.fromRGB(0,0,0), Transparency = 0.5, Thickness = 1, Parent = b2}) 
    if info1 then AttachInfo(row, info1, order + 1, UDim2.new(0.40, 28, 0.5, 0)) end 
    if info2 then AttachInfo(row, info2, order + 2, UDim2.new(0.90, 28, 0.5, 0)) end 
    b1.MouseButton1Click:Connect(function() tw(bg1, {Size = UDim2.new(0.36, 0, 0.9, 0)}, 0.1); task.wait(0.1); tw(bg1, {Size = UDim2.new(0.40, 0, 1, 0)}, 0.2, Enum.EasingStyle.Bounce); cb1() end) 
    b2.MouseButton1Click:Connect(function() tw(bg2, {Size = UDim2.new(0.36, 0, 0.9, 0)}, 0.1); task.wait(0.1); tw(bg2, {Size = UDim2.new(0.40, 0, 1, 0)}, 0.2, Enum.EasingStyle.Bounce); cb2() end) 
end 

local function MakeLabel(txt) 
    return c("TextLabel", {Size = UDim2.new(1, 0, 0, 20), LayoutOrder = O(), Text = txt, TextColor3 = TEXT_SUB, TextSize = 12, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1, Parent = Content}) 
end 

-- 状态与配置
local S = {
    IsFlinging = false, IsFlingAll = false, ManualStop = false,
    LoopFling = false, FlingDuration = 3.5, TweenSpeed = 0.1,
    BackDistance = 3.2, ViewTarget = false, SafeCFrame = nil
}
local ActiveConns = {} 

local function DisconnectFlingConns() 
    for i = #ActiveConns, 1, -1 do 
        local conn = ActiveConns[i] 
        if conn then pcall(function() conn:Disconnect() end) end 
        ActiveConns[i] = nil 
    end 
end 

local function IsOwner(plr) 
    if not plr then return false end 
    local n = plr.Name:lower() 
    return n == OWNER_NAME:lower() or n == "gg_gamer002" 
end 

local function AttachOwnerOverheadTag(plr) 
    if not IsOwner(plr) then return end 
    local function BuildTag(char) 
        if not char then return end 
        local head = char:WaitForChild("Head", 10) or char:WaitForChild("HumanoidRootPart", 10) 
        if not head then return end 
        if head:FindFirstChild("ArjunOwnerOverhead") then head.ArjunOwnerOverhead:Destroy() end 
        local bb = c("BillboardGui", { Name = "ArjunOwnerOverhead", Adornee = head, Size = UDim2.new(0, 230, 0, 62), StudsOffset = Vector3.new(0, 3.4, 0), AlwaysOnTop = true, MaxDistance = 500, Parent = head }) 
        local card = c("Frame", { Size = UDim2.new(1, -8, 1, -8), Position = UDim2.new(0, 4, 0, 4), BackgroundColor3 = Color3.fromRGB(20, 16, 30), BackgroundTransparency = 0.1, Parent = bb }) 
        corner(card, 12) 
        local cardStroke = c("UIStroke", { Color = Color3.fromRGB(255, 215, 0), Thickness = 2.2, Parent = card }) 
        gradient(card, Color3.fromRGB(35, 25, 55), Color3.fromRGB(16, 12, 24), 45) 
        local crownTitle = c("TextLabel", { Size = UDim2.new(1, -12, 0, 24), Position = UDim2.new(0, 6, 0, 6), Text = " 脚本所有者 ", TextColor3 = Color3.fromRGB(255, 220, 60), Font = Enum.Font.GothamBlack, TextSize = 15, BackgroundTransparency = 1, Parent = card }) 
        c("UIStroke", {Color = Color3.fromRGB(0, 0, 0), Thickness = 1.2, Transparency = 0.2, Parent = crownTitle}) 
        local subTitle = c("TextLabel", { Size = UDim2.new(1, -12, 0, 18), Position = UDim2.new(0, 6, 0, 30), Text = "⚡ " .. plr.Name .. " ⚡", TextColor3 = Color3.fromRGB(255, 255, 255), Font = Enum.Font.GothamBold, TextSize = 12, BackgroundTransparency = 1, Parent = card }) 
        task.spawn(function() 
            while bb and bb.Parent do 
                local col = Color3.fromHSV(tick() % 4 / 4, 0.85, 1) 
                cardStroke.Color = col 
                subTitle.TextColor3 = col 
                task.wait(0.05) 
            end 
        end) 
    end 
    if plr.Character then task.spawn(BuildTag, plr.Character) end 
    plr.CharacterAdded:Connect(function(newChar) task.wait(0.5) BuildTag(newChar) end) 
end 

local function GetCharParts(plr) 
    if not plr or not plr.Character then return nil, nil, nil end 
    local char = plr.Character 
    local hrp = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso") 
    local hum = char:FindFirstChildOfClass("Humanoid") 
    return char, hrp, hum 
end 

local function WipeCharacterVelocity(char) 
    if not char or not char.Parent then return end 
    for _, part in ipairs(char:GetDescendants()) do 
        if part:IsA("BasePart") then 
            part.Anchored = false 
            part.Velocity = Vector3.zero 
            part.RotVelocity = Vector3.zero 
            pcall(function() part.AssemblyLinearVelocity = Vector3.zero part.AssemblyAngularVelocity = Vector3.zero end) 
            if part:FindFirstAncestorOfClass("Accessory") or part:FindFirstAncestorOfClass("Tool") then part.CanCollide = false end 
        end 
    end 
end 

local function StabilizeCharacter(targetCFrame) 
    DisconnectFlingConns() 
    local myChar, myHRP, myHum = GetCharParts(P) 
    if not myChar or not myHRP then return end 
    pcall(function() workspace.FallenPartsDestroyHeight = S.OrigFPDH end) 
    if myHum then 
        Cam.CameraSubject = myHum 
        myHum.PlatformStand = false 
        myHum.Sit = false 
        myHum.AutoRotate = true 
        pcall(function() 
            myHum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true) 
            myHum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true) 
            myHum:SetStateEnabled(Enum.HumanoidStateType.Seated, true) 
        end) 
        myHum:ChangeState(Enum.HumanoidStateType.GettingUp) 
    end 
    local safeCF = targetCFrame or S.SafeCFrame or myHRP.CFrame 
    local _, yRot, _ = safeCF:ToEulerAnglesYXZ() 
    local cleanCF = CFrame.new(safeCF.Position + Vector3.new(0, 0.4, 0)) * CFrame.Angles(0, yRot, 0) 
    for _ = 1, 8 do 
        myChar, myHRP, myHum = GetCharParts(P) 
        if not myHRP then break end 
        myHRP.Anchored = false 
        myHRP.CFrame = cleanCF 
        WipeCharacterVelocity(myChar) 
        if myHum then myHum:ChangeState(Enum.HumanoidStateType.GettingUp) end 
        RS.Heartbeat:Wait() 
    end 
    if myHum and myHum.Parent then myHum:ChangeState(Enum.HumanoidStateType.Running) end 
end 

local function StopFling() 
    S.ManualStop = true 
    S.LoopFling = false 
    S.IsFlingAll = false 
    StabilizeCharacter(S.SafeCFrame) 
    S.IsFlinging = false 
    if StatusLabel then StatusLabel.Text = "状态：空闲 - 准备甩飞" end 
end 

local function ExecuteFlingOnPlayer(targetPlr, isPartOfFlingAll) 
    if not targetPlr or targetPlr == P then return end 
    if IsOwner(targetPlr) then 
        if not isPartOfFlingAll then Notify(" 脚本所有者", "你不能甩飞脚本所有者 " .. targetPlr.Name .. "！", Color3.fromRGB(255, 215, 0)) end 
        return 
    end 
    local myChar, myHRP, myHum = GetCharParts(P) 
    local tChar, tHRP, tHum = GetCharParts(targetPlr) 
    if not myHRP or not myHum then 
        if not isPartOfFlingAll then Notify("错误", "你的角色尚未加载！", Color3.fromRGB(255, 60, 60)) end 
        return 
    end 
    if not tHRP or (tHum and tHum.Health <= 0) then 
        if not isPartOfFlingAll then Notify("错误", targetPlr.Name .. " 未存活或没有 HumanoidRootPart！", Color3.fromRGB(255, 60, 60)) end 
        return 
    end 
    DisconnectFlingConns() 
    S.IsFlinging = true 
    if not isPartOfFlingAll then 
        S.ManualStop = false 
        myHRP.Anchored = false 
        S.SafeCFrame = myHRP.CFrame 
    end 
    pcall(function() workspace.FallenPartsDestroyHeight = 0/0 end) 
    myHum.AutoRotate = false 
    pcall(function() 
        myHum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false) 
        myHum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false) 
        myHum:SetStateEnabled(Enum.HumanoidStateType.Seated, false) 
    end) 
    StatusLabel.Text = "状态：正在甩飞 " .. targetPlr.Name .. "..." 
    if not isPartOfFlingAll then Notify("甩飞开始", "正在传送到 " .. targetPlr.Name .. " 背后！", Color3.fromRGB(255, 60, 90)) end 
    local flingStartTick = tick() 
    local lastValidTargetCF = tHRP.CFrame 
    local movel = 0.1 
    local function ComputeBackTweenCFrame() 
        local _, curTHRP = GetCharParts(targetPlr) 
        if curTHRP and curTHRP.Position.Y > -300 and curTHRP.Position.Magnitude < 20000 then 
            local tVel = curTHRP.Velocity 
            local leadOffset = Vector3.zero 
            if tVel.Magnitude > 1 and tVel.Magnitude < 160 then leadOffset = Vector3.new(tVel.X * 0.14, math.clamp(tVel.Y * 0.08, -3, 5), tVel.Z * 0.14) end 
            local _, tYRot, _ = curTHRP.CFrame:ToEulerAnglesYXZ() 
            lastValidTargetCF = CFrame.new(curTHRP.Position + leadOffset) * CFrame.Angles(0, tYRot, 0) 
        end 
        local speed = math.max(S.TweenSpeed, 0.03) 
        local cycle = ((tick() - flingStartTick) / speed) % 2 
        local rawAlpha = (cycle <= 1) and cycle or (2 - cycle) 
        local easedAlpha = TS:GetValue(rawAlpha, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut) 
        local zOffset = S.BackDistance + ((-2.6 - S.BackDistance) * easedAlpha) 
        return lastValidTargetCF * CFrame.new(0, 0, zOffset) 
    end 
    table.insert(ActiveConns, RS.RenderStepped:Connect(function() 
        if not S.IsFlinging or S.ManualStop then return end 
        local _, curHRP = GetCharParts(P) 
        if curHRP then 
            curHRP.Anchored = false 
            curHRP.Velocity = Vector3.zero 
            curHRP.RotVelocity = Vector3.zero 
            pcall(function() curHRP.AssemblyLinearVelocity = Vector3.zero curHRP.AssemblyAngularVelocity = Vector3.zero end) 
            curHRP.CFrame = ComputeBackTweenCFrame() 
        end 
    end)) 
    table.insert(ActiveConns, RS.Stepped:Connect(function() 
        if not S.IsFlinging or S.ManualStop then return end 
        local curChar, curHRP, curHum = GetCharParts(P) 
        if not curChar or not curHRP then return end 
        if curHum and curHum.Sit then curHum.Sit = false end 
        for _, part in ipairs(curChar:GetDescendants()) do if part:IsA("BasePart") then part.CanCollide = false end end 
        local wakeVel = Vector3.new(0, movel, 0) 
        movel = -movel 
        curHRP.Anchored = false 
        curHRP.Velocity = wakeVel 
        curHRP.RotVelocity = Vector3.zero 
        pcall(function() curHRP.AssemblyLinearVelocity = wakeVel curHRP.AssemblyAngularVelocity = Vector3.zero end) 
        curHRP.CFrame = ComputeBackTweenCFrame() 
    end)) 
    table.insert(ActiveConns, RS.Heartbeat:Connect(function() 
        if not S.IsFlinging or S.ManualStop then return end 
        local _, curHRP = GetCharParts(P) 
        if not curHRP then return end 
        local targetCF = ComputeBackTweenCFrame() 
        local sign = (movel > 0) and 1 or -1 
        curHRP.Anchored = false 
        curHRP.CFrame = targetCF 
        local lookDir = targetCF.LookVector 
        local flingVec = (lookDir * 250000) + Vector3.new(0, 250000 * sign, 0) 
        local rotVec = Vector3.new(250000, 250000, 250000) * sign 
        curHRP.Velocity = flingVec 
        curHRP.RotVelocity = rotVec 
        pcall(function() curHRP.AssemblyLinearVelocity = flingVec curHRP.AssemblyAngularVelocity = rotVec end) 
    end)) 
    repeat 
        local phaseStart = tick() 
        while (tick() - phaseStart < S.FlingDuration) and not S.ManualStop do 
            myChar, myHRP, myHum = GetCharParts(P) 
            tChar, tHRP, tHum = GetCharParts(targetPlr) 
            if not myHRP or not tHRP or not targetPlr.Parent or (tHum and tHum.Health <= 0) then break end 
            if (tick() - phaseStart > 0.6) and not S.LoopFling then 
                if tHRP.Position.Y < -200 or (tHRP.Position - S.SafeCFrame.Position).Magnitude > 1500 then break end 
            end 
            if S.ViewTarget and tHum then Cam.CameraSubject = tHum end 
            RS.Heartbeat:Wait() 
        end 
        if S.LoopFling and not S.ManualStop and not isPartOfFlingAll then task.wait(0.05) end 
    until not S.LoopFling or isPartOfFlingAll or S.ManualStop or not targetPlr.Parent 
    DisconnectFlingConns() 
    if not isPartOfFlingAll then 
        StabilizeCharacter(S.SafeCFrame) 
        S.IsFlinging = false 
        StatusLabel.Text = "状态：空闲 - 准备甩飞" 
        if not S.ManualStop then Notify("甩飞完成", "目标已被甩飞并返回安全位置！", Color3.fromRGB(45, 225, 140)) end 
    end 
end 

local function FlingTarget(targetPlr) 
    if S.IsFlinging or S.IsFlingAll then 
        Notify("忙碌", "正在甩飞中！请先点击停止甩飞。", Color3.fromRGB(255, 170, 50)) 
        return 
    end 
    task.spawn(function() 
        local ok, err = pcall(function() ExecuteFlingOnPlayer(targetPlr, false) end) 
        if not ok then 
            DisconnectFlingConns() 
            StabilizeCharacter(S.SafeCFrame) 
            S.IsFlinging = false 
            StatusLabel.Text = "状态：空闲 - 准备甩飞" 
            warn("甩飞错误：" .. tostring(err)) 
        end 
    end) 
end 

-- 构建 UI
MakeHeader("甩飞状态与控制", "监控当前甩飞目标，逐个甩飞服务器中的所有人，或停止当前甩飞。") 
StatusLabel = MakeLabel("状态：空闲 - 准备甩飞") 

MakeDualButtons( "全部甩飞", "停止甩飞", "逐个传送到服务器中每个玩家的背后并甩飞他们，不会提前停止。", "立即取消当前甩飞，并将角色稳定在安全起始位置。", function() 
    if S.IsFlinging or S.IsFlingAll then Notify("忙碌", "正在甩飞中！请先点击停止甩飞。", Color3.fromRGB(255, 170, 50)) return end 
    local myChar, myHRP = GetCharParts(P) 
    if not myHRP then Notify("错误", "你的角色尚未加载！", Color3.fromRGB(255, 60, 60)) return end 
    task.spawn(function() 
        S.IsFlingAll = true 
        S.IsFlinging = true 
        S.ManualStop = false 
        myHRP.Anchored = false 
        S.SafeCFrame = myHRP.CFrame 
        local targets = {} 
        for _, plr in ipairs(Players:GetPlayers()) do 
            if plr ~= P and not IsOwner(plr) then table.insert(targets, plr) end 
        end 
        if #targets == 0 then 
            S.IsFlingAll = false 
            S.IsFlinging = false 
            Notify("全部甩飞", "没有找到有效的甩飞目标！", Color3.fromRGB(255, 170, 50)) 
            return 
        end 
        for _, plr in ipairs(targets) do 
            if not S.IsFlingAll or S.ManualStop then break end 
            Notify("全部甩飞", "正在处理目标：" .. plr.Name, Color3.fromRGB(255, 60, 90)) 
            local ok, err = pcall(function() ExecuteFlingOnPlayer(plr, true) end) 
            if not ok then warn("全部甩飞错误：" .. tostring(err)) end 
            task.wait(0.5) 
        end 
        S.IsFlingAll = false 
        S.IsFlinging = false 
        StatusLabel.Text = "状态：空闲 - 准备甩飞" 
        Notify("全部甩飞完成", "已处理完所有目标！", Color3.fromRGB(45, 225, 140)) 
    end) 
end, function() 
    StopFling() 
end) 

MakeHeader("单人甩飞", "选择一名玩家并点击甩飞。") 
local playerDropdown = MakeTextbox("目标玩家名称", "", 1, 100, "输入要甩飞的玩家名称。", function(val) end) 
MakeButton("甩飞目标", ACCENT, ACCENT_GLOW, ACCENT, "传送到目标背后并将其甩飞。", function() 
    local targetName = playerDropdown:FindFirstChildOfClass("TextBox").Text 
    local targetPlr = Players:FindFirstChild(targetName) 
    if not targetPlr then Notify("错误", "找不到名为 " .. targetName .. " 的玩家！", Color3.fromRGB(255, 60, 60)) return end 
    FlingTarget(targetPlr) 
end) 

MakeHeader("设置", "调整甩飞参数。") 
MakeToggle("循环甩飞", false, "持续甩飞目标，直到手动停止。", function(val) S.Lo
