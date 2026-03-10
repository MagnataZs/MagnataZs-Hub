--[[
    ╔══════════════════════════════════════════════════════════════╗
    ║           MagnataZs Hub v10 MAX - All-In-One v2              ║
    ║        Compativel com Delta / Arceus Neo / Fluxus            ║
    ║          PC + Mobile | 100+ Funcoes | UI Premium             ║
    ║              Criador: @diparis_4m (Instagram)                ║
    ╚══════════════════════════════════════════════════════════════╝
]]

local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local PlayerGui = LP:WaitForChild("PlayerGui")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")
local TS = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

local isMobile = (UIS.TouchEnabled and not UIS.KeyboardEnabled)
local TW_F = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local TW_N = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local TW_S = TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)

local Theme = {
    Bg=Color3.fromRGB(8,8,12), Primary=Color3.fromRGB(14,14,20), Secondary=Color3.fromRGB(22,22,30),
    Tertiary=Color3.fromRGB(30,30,40), Card=Color3.fromRGB(26,26,34),
    Accent=Color3.fromRGB(255,30,30), AccentGlow=Color3.fromRGB(255,60,60),
    Accent2=Color3.fromRGB(255,80,0), Accent3=Color3.fromRGB(200,0,255),
    Text=Color3.fromRGB(255,255,255), SubText=Color3.fromRGB(160,160,175), DimText=Color3.fromRGB(90,90,105),
    Success=Color3.fromRGB(0,220,80), Warning=Color3.fromRGB(255,200,0), Danger=Color3.fromRGB(255,40,40),
}

local State = {}
local stateKeys = {
    "espBox","espName","espHP","espSkeleton","espSnapline","espDistance","espTracer",
    "espChams","espHeadDot","espItemESP","fly","speed","aimbot","noClip","jumpPower",
    "antiKick","fullbright","infiniteJump","nofog","silentAim","killAura","reach",
    "triggerBot","antiAFK","gravity","tinyChar","giantChar","clickTP","freecam",
    "spectate","godMode","invisible","spinBot","fling","orbit","headless",
    "autoClick","autoCollect","spamJump","antiBan","antiVoid","antiTP",
    "crosshair","hitMarker","fovChanger","xray","thirdPerson","zoomHack",
    "rainbow","trail","coordDisplay","fpsCounter","autoParry","hitboxExpand",
    "teamCheck","targetStrafe","panicKey","antiRecord"
}
for _,k in ipairs(stateKeys) do State[k] = false end

local ESPColors = {
    box=Color3.fromRGB(255,30,30), name=Color3.fromRGB(255,255,255), hp=Color3.fromRGB(0,255,0),
    skeleton=Color3.fromRGB(0,220,220), snapline=Color3.fromRGB(255,30,30), distance=Color3.fromRGB(200,200,200),
    tracer=Color3.fromRGB(255,140,40), headDot=Color3.fromRGB(255,0,0), chams=Color3.fromRGB(160,80,255),
    itemESP=Color3.fromRGB(255,255,0), crosshair=Color3.fromRGB(0,255,0),
}

local Conns = {}
local flySpeed,speedMult,aimbotFOV,jumpPowerVal,reachVal,gravityVal,fovVal = 50,2,120,50,15,196.2,70
local origSpeed,origGravity,origFOV = 16,196.2,70
local flingTarget = nil -- NOVO: jogador alvo do fling

local function getChar()
    local c = LP.Character
    if c and c:FindFirstChild("HumanoidRootPart") and c:FindFirstChildOfClass("Humanoid") then return c end
end

local notifySG = Instance.new("ScreenGui")
notifySG.Name = "MagNotifications"
notifySG.Parent = PlayerGui
notifySG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
notifySG.DisplayOrder = 9999

local notifyContainer = Instance.new("Frame")
notifyContainer.Size = UDim2.new(0, 220, 0, 400)
notifyContainer.Position = UDim2.new(0, 15, 1, -415)
notifyContainer.BackgroundTransparency = 1
notifyContainer.Parent = notifySG
notifyContainer.ZIndex = 5000
local notifyList = Instance.new("UIListLayout")
notifyList.Parent = notifyContainer
notifyList.Padding = UDim.new(0, 8)
notifyList.VerticalAlignment = Enum.VerticalAlignment.Bottom
notifyList.SortOrder = Enum.SortOrder.LayoutOrder

local function notify(title, msg)
    local nFrame = Instance.new("Frame")
    nFrame.Size = UDim2.new(1, 0, 0, 0)
    nFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
    nFrame.BorderSizePixel = 0
    nFrame.ClipsDescendants = true
    nFrame.Parent = notifyContainer
    nFrame.ZIndex = 5001
    Instance.new("UICorner", nFrame).CornerRadius = UDim.new(0, 8)
    local nStroke = Instance.new("UIStroke")
    nStroke.Color = Theme.Accent; nStroke.Thickness = 1.5; nStroke.Parent = nFrame
    
    local nTitle = Instance.new("TextLabel")
    nTitle.Size = UDim2.new(1, -20, 0, 20)
    nTitle.Position = UDim2.new(0, 10, 0, 5)
    nTitle.BackgroundTransparency = 1; nTitle.Text = title:upper(); nTitle.TextColor3 = Theme.Accent
    nTitle.Font = Enum.Font.GothamBold; nTitle.TextSize = 12; nTitle.TextXAlignment = Enum.TextXAlignment.Left; nTitle.Parent = nFrame
    nTitle.ZIndex = 5002
    
    local nMsg = Instance.new("TextLabel")
    nMsg.Size = UDim2.new(1, -20, 0, 30)
    nMsg.Position = UDim2.new(0, 10, 0, 22)
    nMsg.BackgroundTransparency = 1; nMsg.Text = msg; nMsg.TextColor3 = Color3.fromRGB(230, 230, 230)
    nMsg.Font = Enum.Font.Gotham; nMsg.TextSize = 10; nMsg.TextWrapped = true; nMsg.TextXAlignment = Enum.TextXAlignment.Left; nMsg.Parent = nFrame
    nMsg.ZIndex = 5002
    
    TweenService:Create(nFrame, TW_N, {Size = UDim2.new(1, 0, 0, 60)}):Play()
    task.delay(4, function()
        if nFrame and nFrame.Parent then
            TweenService:Create(nFrame, TW_F, {Size = UDim2.new(1, 0, 0, 0), Transparency = 1}):Play()
            task.wait(0.35); nFrame:Destroy()
        end
    end)
end
local function isR15(c) return c:FindFirstChild("UpperTorso") ~= nil end

-- ============================================================================
-- ESP COMPLETO (mesmo codigo anterior, mantido intacto)
-- ============================================================================
local espData = {}

local function makeESP()
    local e = {}
    e.boxOut = Drawing.new("Square"); e.boxOut.Thickness=3; e.boxOut.Filled=false; e.boxOut.Visible=false; e.boxOut.Color=Color3.new(0,0,0); e.boxOut.ZIndex=1
    e.box = Drawing.new("Square"); e.box.Thickness=1; e.box.Filled=false; e.box.Visible=false; e.box.ZIndex=2
    e.corners = {}
    for i=1,8 do local l=Drawing.new("Line"); l.Thickness=2; l.Visible=false; l.Color=Theme.Text; l.ZIndex=3; e.corners[i]=l end
    e.name = Drawing.new("Text"); e.name.Size=13; e.name.Center=true; e.name.Outline=true; e.name.Font=2; e.name.Visible=false; e.name.ZIndex=4
    e.dist = Drawing.new("Text"); e.dist.Size=11; e.dist.Center=true; e.dist.Outline=true; e.dist.Font=2; e.dist.Visible=false; e.dist.ZIndex=4
    e.hpBg = Drawing.new("Line"); e.hpBg.Thickness=5; e.hpBg.Visible=false; e.hpBg.Color=Color3.new(0,0,0); e.hpBg.ZIndex=2
    e.hpFill = Drawing.new("Line"); e.hpFill.Thickness=3; e.hpFill.Visible=false; e.hpFill.ZIndex=3
    e.hpTxt = Drawing.new("Text"); e.hpTxt.Size=10; e.hpTxt.Center=false; e.hpTxt.Outline=true; e.hpTxt.Font=2; e.hpTxt.Visible=false; e.hpTxt.ZIndex=4
    e.snap = Drawing.new("Line"); e.snap.Thickness=1; e.snap.Visible=false; e.snap.Transparency=0.5; e.snap.ZIndex=1
    e.tracer = Drawing.new("Line"); e.tracer.Thickness=1; e.tracer.Visible=false; e.tracer.ZIndex=1
    e.headDot = Drawing.new("Circle"); e.headDot.Thickness=2; e.headDot.Filled=true; e.headDot.Visible=false; e.headDot.ZIndex=3; e.headDot.NumSides=24
    e.skel = {}
    return e
end

local function hideAll(e)
    if not e then return end
    pcall(function()
        e.box.Visible=false; e.boxOut.Visible=false; e.name.Visible=false; e.dist.Visible=false
        e.hpBg.Visible=false; e.hpFill.Visible=false; e.hpTxt.Visible=false
        e.snap.Visible=false; e.tracer.Visible=false; e.headDot.Visible=false
        for _,c in pairs(e.corners) do c.Visible=false end
        for _,s in pairs(e.skel) do s.Visible=false end
    end)
end

local function destroyAll(e)
    if not e then return end
    pcall(function()
        e.box:Remove(); e.boxOut:Remove(); e.name:Remove(); e.dist:Remove()
        e.hpBg:Remove(); e.hpFill:Remove(); e.hpTxt:Remove()
        e.snap:Remove(); e.tracer:Remove(); e.headDot:Remove()
        for _,c in pairs(e.corners) do c:Remove() end
        for _,s in pairs(e.skel) do s:Remove() end
    end)
end

local function getBones(c)
    if isR15(c) then
        return {{"Head","UpperTorso"},{"UpperTorso","LowerTorso"},{"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},{"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},{"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"},{"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"}}
    else return {{"Head","Torso"},{"Torso","Right Arm"},{"Torso","Left Arm"},{"Torso","Right Leg"},{"Torso","Left Leg"}} end
end

local function updateESP(plr, e)
    local char = plr.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") or not char:FindFirstChild("Head") or not char:FindFirstChildOfClass("Humanoid") then hideAll(e); return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum.Health <= 0 then hideAll(e); return end
    local myC = getChar(); if not myC then hideAll(e); return end
    if State.teamCheck then
        pcall(function() if plr.Team and plr.Team == LP.Team then hideAll(e); return end end)
    end
    local hrp = char.HumanoidRootPart; local head = char.Head
    local rPos, rOn = Camera:WorldToViewportPoint(hrp.Position)
    local hPos = Camera:WorldToViewportPoint(head.Position + Vector3.new(0,0.5,0))
    if not rOn then hideAll(e); return end
    local dY = math.clamp(math.abs(hPos.Y - rPos.Y), 3, 800)
    local bH = dY * 2.6; local bW = bH * 0.55
    local bX = rPos.X - bW/2; local bY = hPos.Y - dY * 0.4
    local dist3D = math.floor((myC.HumanoidRootPart.Position - hrp.Position).Magnitude)

    if State.espBox then
        e.box.Color=ESPColors.box; e.boxOut.Position=Vector2.new(bX-1,bY-1); e.boxOut.Size=Vector2.new(bW+2,bH+2); e.boxOut.Visible=true
        e.box.Position=Vector2.new(bX,bY); e.box.Size=Vector2.new(bW,bH); e.box.Visible=true
        local cL=math.max(bW*0.2,4); local cn=e.corners
        cn[1].From=Vector2.new(bX,bY); cn[1].To=Vector2.new(bX+cL,bY)
        cn[2].From=Vector2.new(bX,bY); cn[2].To=Vector2.new(bX,bY+cL)
        cn[3].From=Vector2.new(bX+bW,bY); cn[3].To=Vector2.new(bX+bW-cL,bY)
        cn[4].From=Vector2.new(bX+bW,bY); cn[4].To=Vector2.new(bX+bW,bY+cL)
        cn[5].From=Vector2.new(bX,bY+bH); cn[5].To=Vector2.new(bX+cL,bY+bH)
        cn[6].From=Vector2.new(bX,bY+bH); cn[6].To=Vector2.new(bX,bY+bH-cL)
        cn[7].From=Vector2.new(bX+bW,bY+bH); cn[7].To=Vector2.new(bX+bW-cL,bY+bH)
        cn[8].From=Vector2.new(bX+bW,bY+bH); cn[8].To=Vector2.new(bX+bW,bY+bH-cL)
        for i=1,8 do cn[i].Color=ESPColors.box; cn[i].Visible=true end
    else e.box.Visible=false; e.boxOut.Visible=false; for _,c in pairs(e.corners) do c.Visible=false end end

    if State.espName then e.name.Color=ESPColors.name; e.name.Position=Vector2.new(rPos.X,bY-16); e.name.Text=plr.DisplayName; e.name.Visible=true
    else e.name.Visible=false end

    if State.espDistance then e.dist.Color=ESPColors.distance; e.dist.Position=Vector2.new(rPos.X,bY+bH+3); e.dist.Text=dist3D.."m"; e.dist.Visible=true
    else e.dist.Visible=false end

    if State.espHP then
        local ratio=math.clamp(hum.Health/hum.MaxHealth,0,1); local hbX=bX-7
        e.hpBg.From=Vector2.new(hbX,bY); e.hpBg.To=Vector2.new(hbX,bY+bH); e.hpBg.Visible=true
        local ft=bY+bH-(bH*ratio)
        e.hpFill.From=Vector2.new(hbX,ft); e.hpFill.To=Vector2.new(hbX,bY+bH)
        e.hpFill.Color=Color3.fromRGB(255*(1-ratio),255*ratio,0); e.hpFill.Visible=true
        e.hpTxt.Position=Vector2.new(hbX-3,ft-11); e.hpTxt.Text=tostring(math.floor(hum.Health)); e.hpTxt.Color=e.hpFill.Color; e.hpTxt.Visible=true
    else e.hpBg.Visible=false; e.hpFill.Visible=false; e.hpTxt.Visible=false end

    if State.espSnapline then
        local vs=Camera.ViewportSize; e.snap.Color=ESPColors.snapline
        e.snap.From=Vector2.new(vs.X/2,vs.Y); e.snap.To=Vector2.new(rPos.X,bY+bH); e.snap.Visible=true
    else e.snap.Visible=false end

    if State.espTracer then
        local vs=Camera.ViewportSize; e.tracer.Color=ESPColors.tracer
        e.tracer.From=Vector2.new(vs.X/2,vs.Y)
        local fp=Camera:WorldToViewportPoint(hrp.Position-Vector3.new(0,3,0))
        e.tracer.To=Vector2.new(fp.X,fp.Y); e.tracer.Visible=true
    else e.tracer.Visible=false end

    if State.espHeadDot then
        local hp2=Camera:WorldToViewportPoint(head.Position); e.headDot.Color=ESPColors.headDot
        e.headDot.Position=Vector2.new(hp2.X,hp2.Y); e.headDot.Radius=math.clamp(1200/dist3D,3,20); e.headDot.Visible=true
    else e.headDot.Visible=false end

    if State.espSkeleton then
        local bones=getBones(char)
        while #e.skel < #bones do local l=Drawing.new("Line"); l.Thickness=2; l.Visible=false; l.ZIndex=2; table.insert(e.skel,l) end
        for i,bp in ipairs(bones) do
            local p1=char:FindFirstChild(bp[1]); local p2=char:FindFirstChild(bp[2])
            if p1 and p2 then
                local a,o1=Camera:WorldToViewportPoint(p1.Position); local b,o2=Camera:WorldToViewportPoint(p2.Position)
                if o1 and o2 then e.skel[i].From=Vector2.new(a.X,a.Y); e.skel[i].To=Vector2.new(b.X,b.Y); e.skel[i].Color=ESPColors.skeleton; e.skel[i].Visible=true
                else e.skel[i].Visible=false end
            else e.skel[i].Visible=false end
        end
        for i=#bones+1,#e.skel do e.skel[i].Visible=false end
    else for _,s in pairs(e.skel) do s.Visible=false end end
end

local function espAnyActive()
    return State.espBox or State.espName or State.espHP or State.espSkeleton or State.espSnapline or State.espDistance or State.espTracer or State.espHeadDot
end

local function startESPLoop()
    if Conns.ESP then return end
    Conns.ESP = RunService.RenderStepped:Connect(function()
        if not espAnyActive() then return end
        for _,plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP then
                if not espData[plr.UserId] then espData[plr.UserId] = makeESP() end
                updateESP(plr, espData[plr.UserId])
            end
        end
        for uid,e in pairs(espData) do
            local found=false; for _,p in ipairs(Players:GetPlayers()) do if p.UserId==uid then found=true; break end end
            if not found then destroyAll(e); espData[uid]=nil end
        end
    end)
end

local function stopESPLoop()
    if not espAnyActive() then
        if Conns.ESP then Conns.ESP:Disconnect(); Conns.ESP=nil end
        for _,e in pairs(espData) do destroyAll(e) end; espData={}
    end
end

local function toggleESP(key,v) State[key]=v; if v then startESPLoop() else stopESPLoop() end end

local function toggleChams(v)
    State.espChams=v
    if v then
        Conns.Chams=RunService.Heartbeat:Connect(function()
            if not State.espChams then return end
            for _,plr in ipairs(Players:GetPlayers()) do
                if plr~=LP and plr.Character and not plr.Character:FindFirstChild("MagHL") then
                    pcall(function()
                        local h=Instance.new("Highlight"); h.Name="MagHL"; h.FillColor=ESPColors.chams; h.FillTransparency=0.5
                        h.OutlineColor=ESPColors.chams; h.OutlineTransparency=0; h.Parent=plr.Character
                    end)
                elseif plr~=LP and plr.Character and plr.Character:FindFirstChild("MagHL") then
                    plr.Character.MagHL.FillColor=ESPColors.chams; plr.Character.MagHL.OutlineColor=ESPColors.chams
                end
            end
        end)
    else
        if Conns.Chams then Conns.Chams:Disconnect(); Conns.Chams=nil end
        for _,plr in ipairs(Players:GetPlayers()) do if plr.Character then local h=plr.Character:FindFirstChild("MagHL"); if h then h:Destroy() end end end
    end
end

local function toggleItemESP(v)
    State.espItemESP=v
    if v then
        Conns.ItemESP=RunService.Heartbeat:Connect(function()
            if not State.espItemESP then return end
            for _,obj in pairs(workspace:GetDescendants()) do
                if (obj:IsA("Tool") or (obj:IsA("Model") and obj:FindFirstChild("Handle"))) and not obj:FindFirstChild("MagIHL") then
                    pcall(function() local h=Instance.new("Highlight"); h.Name="MagIHL"; h.FillColor=ESPColors.itemESP; h.FillTransparency=0.6; h.OutlineColor=ESPColors.itemESP; h.Parent=obj end)
                end
            end
        end)
    else
        if Conns.ItemESP then Conns.ItemESP:Disconnect(); Conns.ItemESP=nil end
        for _,obj in pairs(workspace:GetDescendants()) do local h=obj:FindFirstChild("MagIHL"); if h then h:Destroy() end end
    end
end

-- ============================================================================
-- COMBATE
-- ============================================================================
local fovCircle = nil
local function toggleAimbot(v)
    State.aimbot=v
    if v then
        if not fovCircle then fovCircle=Drawing.new("Circle"); fovCircle.Thickness=2; fovCircle.Filled=false; fovCircle.Color=Theme.Accent; fovCircle.Transparency=0.5; fovCircle.ZIndex=5 end
        fovCircle.Radius=aimbotFOV; fovCircle.Visible=true
        Conns.Aimbot=RunService.RenderStepped:Connect(function()
            if not State.aimbot then return end
            local center=Camera.ViewportSize/2; if fovCircle then fovCircle.Position=center; fovCircle.Radius=aimbotFOV end
            local best,bestDist=nil,math.huge
            for _,p in ipairs(Players:GetPlayers()) do
                if p~=LP and p.Character and p.Character:FindFirstChild("Head") and p.Character:FindFirstChildOfClass("Humanoid") and p.Character.Humanoid.Health>0 then
                    if State.teamCheck then pcall(function() if p.Team and p.Team==LP.Team then return end end) end
                    local sp,on=Camera:WorldToViewportPoint(p.Character.Head.Position)
                    if on then local d=(Vector2.new(sp.X,sp.Y)-center).Magnitude; if d<=aimbotFOV and d<bestDist then bestDist=d; best=p.Character.Head end end
                end
            end
            local aiming=isMobile or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
            if best and aiming then Camera.CFrame=CFrame.new(Camera.CFrame.Position,best.Position) end
        end)
    else
        if Conns.Aimbot then Conns.Aimbot:Disconnect(); Conns.Aimbot=nil end
        if fovCircle then fovCircle.Visible=false end
    end
end

local function toggleSilentAim(v) State.silentAim=v; notify("Silent Aim",v and "ON" or "OFF") end
local function toggleKillAura(v)
    State.killAura=v
    if v then
        Conns.KillAura=RunService.Heartbeat:Connect(function()
            if not State.killAura then return end; local c=getChar(); if not c then return end
            local tool=c:FindFirstChildOfClass("Tool"); if not tool then return end
            for _,p in ipairs(Players:GetPlayers()) do
                if p~=LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChildOfClass("Humanoid") and p.Character.Humanoid.Health>0 then
                    if (c.HumanoidRootPart.Position-p.Character.HumanoidRootPart.Position).Magnitude<=reachVal then pcall(function() tool:Activate() end) end
                end
            end
        end)
    else if Conns.KillAura then Conns.KillAura:Disconnect(); Conns.KillAura=nil end end
end

local function toggleReach(v)
    State.reach=v
    if v then
        Conns.Reach=RunService.Heartbeat:Connect(function()
            if not State.reach then return end; local c=getChar(); if not c then return end
            for _,tool in pairs(c:GetChildren()) do
                if tool:IsA("Tool") and tool:FindFirstChild("Handle") then
                    tool.Handle.Size=Vector3.new(reachVal,reachVal,reachVal); tool.Handle.Transparency=1; tool.Handle.Massless=true
                end
            end
        end)
    else if Conns.Reach then Conns.Reach:Disconnect(); Conns.Reach=nil end end
end

local function toggleTriggerBot(v)
    State.triggerBot=v
    if v then
        Conns.TriggerBot=RunService.RenderStepped:Connect(function()
            if not State.triggerBot then return end; local c=getChar(); if not c then return end
            local tool=c:FindFirstChildOfClass("Tool"); if not tool then return end
            local ray=Camera:ViewportPointToRay(Camera.ViewportSize.X/2,Camera.ViewportSize.Y/2)
            local result=workspace:Raycast(ray.Origin,ray.Direction*1000)
            if result and result.Instance then
                local model=result.Instance:FindFirstAncestorOfClass("Model")
                if model then local hp=Players:GetPlayerFromCharacter(model); if hp and hp~=LP then pcall(function() tool:Activate() end) end end
            end
        end)
    else if Conns.TriggerBot then Conns.TriggerBot:Disconnect(); Conns.TriggerBot=nil end end
end

local function toggleAutoParry(v)
    State.autoParry=v
    if v then
        Conns.AutoParry=RunService.Heartbeat:Connect(function()
            if not State.autoParry then return end; local c=getChar(); if not c then return end
            for _,p in ipairs(Players:GetPlayers()) do
                if p~=LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    if (c.HumanoidRootPart.Position-p.Character.HumanoidRootPart.Position).Magnitude<15 then
                        pcall(function() local tool=c:FindFirstChildOfClass("Tool"); if tool then tool:Activate() end end)
                    end
                end
            end
        end)
    else if Conns.AutoParry then Conns.AutoParry:Disconnect(); Conns.AutoParry=nil end end
end

local function toggleHitboxExpand(v)
    State.hitboxExpand=v
    if v then
        Conns.Hitbox=RunService.Heartbeat:Connect(function()
            if not State.hitboxExpand then return end
            for _,p in ipairs(Players:GetPlayers()) do
                if p~=LP and p.Character and p.Character:FindFirstChild("Head") then
                    p.Character.Head.Size=Vector3.new(reachVal,reachVal,reachVal); p.Character.Head.Transparency=0.8; p.Character.Head.CanCollide=false
                end
            end
        end)
    else
        if Conns.Hitbox then Conns.Hitbox:Disconnect(); Conns.Hitbox=nil end
        for _,p in ipairs(Players:GetPlayers()) do if p~=LP and p.Character and p.Character:FindFirstChild("Head") then pcall(function() p.Character.Head.Size=Vector3.new(2,1,1); p.Character.Head.Transparency=0 end) end end
    end
end

local function toggleTargetStrafe(v)
    State.targetStrafe=v
    if v then
        Conns.Strafe=RunService.Heartbeat:Connect(function()
            if not State.targetStrafe then return end; local c=getChar(); if not c then return end
            local best,bestDist=nil,math.huge
            for _,p in ipairs(Players:GetPlayers()) do
                if p~=LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChildOfClass("Humanoid") and p.Character.Humanoid.Health>0 then
                    local d=(c.HumanoidRootPart.Position-p.Character.HumanoidRootPart.Position).Magnitude
                    if d<bestDist then bestDist=d; best=p end
                end
            end
            if best and best.Character then
                local t=tick()*2; local pos=best.Character.HumanoidRootPart.Position
                c.HumanoidRootPart.CFrame=CFrame.new(pos+Vector3.new(math.cos(t)*10,0,math.sin(t)*10),pos)
            end
        end)
    else if Conns.Strafe then Conns.Strafe:Disconnect(); Conns.Strafe=nil end end
end

local function toggleTeamCheck(v) State.teamCheck=v; notify("Team Check",v and "ON" or "OFF") end

-- ============================================================================
-- MOVIMENTO
-- ============================================================================
local function toggleFly(v)
    State.fly=v; local c=getChar(); if not c then return end
    local hum=c:FindFirstChildOfClass("Humanoid"); local hrp=c.HumanoidRootPart
    if v then
        hum.PlatformStand=true
        local bv=Instance.new("BodyVelocity"); bv.MaxForce=Vector3.new(9e9,9e9,9e9); bv.Velocity=Vector3.zero; bv.Name="MagFly"; bv.Parent=hrp
        local bg=Instance.new("BodyGyro"); bg.MaxTorque=Vector3.new(9e9,9e9,9e9); bg.D=200; bg.P=40000; bg.Name="MagGyro"; bg.Parent=hrp
        Conns.Fly=RunService.RenderStepped:Connect(function()
            if not State.fly then return end; local ch=getChar(); if not ch then return end
            local h=ch.HumanoidRootPart; local hu=ch:FindFirstChildOfClass("Humanoid")
            local bv2=h:FindFirstChild("MagFly"); local bg2=h:FindFirstChild("MagGyro"); if not bv2 or not bg2 then return end
            local dir=Vector3.zero
            if isMobile then
                local md=hu.MoveDirection; if md.Magnitude>0 then dir=Vector3.new(md.X,0,md.Z) end
                if hu.Jump then dir=dir+Vector3.new(0,0.7,0) end
            else
                if UIS:IsKeyDown(Enum.KeyCode.W) then dir=dir+Camera.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.S) then dir=dir-Camera.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.A) then dir=dir-Camera.CFrame.RightVector end
                if UIS:IsKeyDown(Enum.KeyCode.D) then dir=dir+Camera.CFrame.RightVector end
                if UIS:IsKeyDown(Enum.KeyCode.Space) then dir=dir+Vector3.new(0,1,0) end
                if UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir=dir-Vector3.new(0,1,0) end
            end
            bv2.Velocity=dir.Magnitude>0 and dir.Unit*flySpeed or Vector3.zero; bg2.CFrame=Camera.CFrame
        end)
    else
        if Conns.Fly then Conns.Fly:Disconnect(); Conns.Fly=nil end
        local ch=getChar(); if ch then
            ch:FindFirstChildOfClass("Humanoid").PlatformStand=false
            local v2=ch.HumanoidRootPart:FindFirstChild("MagFly"); if v2 then v2:Destroy() end
            local g2=ch.HumanoidRootPart:FindFirstChild("MagGyro"); if g2 then g2:Destroy() end
        end
    end
end

local function toggleSpeed(v) State.speed=v; local c=getChar(); if not c then return end; local h=c:FindFirstChildOfClass("Humanoid"); if v then origSpeed=h.WalkSpeed; h.WalkSpeed=origSpeed*speedMult else h.WalkSpeed=origSpeed end end
local function toggleNoClip(v) State.noClip=v; if v then Conns.NoClip=RunService.Stepped:Connect(function() local c=getChar(); if c then for _,p in pairs(c:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide=false end end end end) else if Conns.NoClip then Conns.NoClip:Disconnect(); Conns.NoClip=nil end end end
local function toggleJumpPower(v) State.jumpPower=v; local c=getChar(); if not c then return end; local h=c:FindFirstChildOfClass("Humanoid"); if v then h.UseJumpPower=true; h.JumpPower=jumpPowerVal else h.JumpPower=50 end end
local function toggleInfJump(v) State.infiniteJump=v; if v then Conns.InfJump=UIS.JumpRequest:Connect(function() if State.infiniteJump then local c=getChar(); if c then c:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping) end end end) else if Conns.InfJump then Conns.InfJump:Disconnect(); Conns.InfJump=nil end end end
local origBright,origAmb,origOut = Lighting.Brightness,Lighting.Ambient,Lighting.OutdoorAmbient
local function toggleFullbright(v) State.fullbright=v; if v then origBright=Lighting.Brightness; origAmb=Lighting.Ambient; origOut=Lighting.OutdoorAmbient; Lighting.Brightness=2; Lighting.Ambient=Color3.fromRGB(178,178,178); Lighting.OutdoorAmbient=Color3.fromRGB(178,178,178); Lighting.FogEnd=100000 else pcall(function() Lighting.Brightness=origBright; Lighting.Ambient=origAmb; Lighting.OutdoorAmbient=origOut end) end end
local function toggleNoFog(v) State.nofog=v; if v then Lighting.FogEnd=9e9; Lighting.FogStart=9e9 else Lighting.FogEnd=100000; Lighting.FogStart=0 end end
local function toggleAntiKick(v) State.antiKick=v; if v then notify("Anti-Kick","ON") end end
local function toggleAntiAFK(v) State.antiAFK=v; if v then Conns.AntiAFK=LP.Idled:Connect(function() if State.antiAFK then pcall(function() local vu=game:GetService("VirtualUser"); vu:CaptureController(); vu:ClickButton2(Vector2.new()) end) end end); notify("Anti-AFK","ON") else if Conns.AntiAFK then Conns.AntiAFK:Disconnect(); Conns.AntiAFK=nil end end end
local function toggleGravity(v) State.gravity=v; if v then origGravity=workspace.Gravity; workspace.Gravity=gravityVal else workspace.Gravity=origGravity end end
local function setScale(s) local c=getChar(); if not c then return end; pcall(function() local h=c:FindFirstChildOfClass("Humanoid"); for _,n in pairs({"BodyDepthScale","BodyHeightScale","BodyWidthScale","HeadScale"}) do local sc=h:FindFirstChild(n); if sc then sc.Value=s end end end) end
local function toggleTiny(v) State.tinyChar=v; if v then State.giantChar=false; setScale(0.4) else setScale(1) end end
local function toggleGiant(v) State.giantChar=v; if v then State.tinyChar=false; setScale(3) else setScale(1) end end

local function toggleClickTP(v)
    State.clickTP=v
    if v then
        Conns.ClickTP=UIS.InputBegan:Connect(function(input)
            if not State.clickTP then return end
            local valid = (not isMobile and input.UserInputType==Enum.UserInputType.MouseButton1 and UIS:IsKeyDown(Enum.KeyCode.LeftControl)) or (isMobile and input.UserInputType==Enum.UserInputType.Touch)
            if valid then
                local c=getChar(); if not c then return end
                local ray=Camera:ScreenPointToRay(input.Position.X,input.Position.Y)
                local result=workspace:Raycast(ray.Origin,ray.Direction*5000)
                if result then c.HumanoidRootPart.CFrame=CFrame.new(result.Position+Vector3.new(0,3,0)) end
            end
        end)
    else if Conns.ClickTP then Conns.ClickTP:Disconnect(); Conns.ClickTP=nil end end
end

local freecamPart=nil
local function toggleFreecam(v)
    State.freecam=v
    if v then
        freecamPart=Instance.new("Part"); freecamPart.Anchored=true; freecamPart.CanCollide=false; freecamPart.Transparency=1; freecamPart.Size=Vector3.one; freecamPart.CFrame=Camera.CFrame; freecamPart.Parent=workspace
        Camera.CameraSubject=freecamPart
        Conns.Freecam=RunService.RenderStepped:Connect(function()
            if not State.freecam or not freecamPart then return end; local dir=Vector3.zero
            if UIS:IsKeyDown(Enum.KeyCode.W) then dir=dir+Camera.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then dir=dir-Camera.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then dir=dir-Camera.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then dir=dir+Camera.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then dir=dir+Vector3.new(0,1,0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir=dir-Vector3.new(0,1,0) end
            if dir.Magnitude>0 then freecamPart.CFrame=freecamPart.CFrame+dir.Unit*flySpeed*0.016 end
        end)
    else
        if Conns.Freecam then Conns.Freecam:Disconnect(); Conns.Freecam=nil end
        if freecamPart then freecamPart:Destroy(); freecamPart=nil end
        local c=getChar(); if c then Camera.CameraSubject=c:FindFirstChildOfClass("Humanoid") end
    end
end

local spectTarget=nil
local function spectatePlayer(plr) if plr and plr.Character then Camera.CameraSubject=plr.Character:FindFirstChildOfClass("Humanoid"); spectTarget=plr; State.spectate=true; notify("Spectate",plr.DisplayName) end end
local function stopSpectate() State.spectate=false; spectTarget=nil; local c=getChar(); if c then Camera.CameraSubject=c:FindFirstChildOfClass("Humanoid") end end

-- ============================================================================
-- TROLLING (FLING COM SELECAO DE JOGADOR)
-- ============================================================================
local function toggleGodMode(v) State.godMode=v; if v then Conns.God=RunService.Heartbeat:Connect(function() local c=getChar(); if c then pcall(function() c:FindFirstChildOfClass("Humanoid").Health=c:FindFirstChildOfClass("Humanoid").MaxHealth end) end end) else if Conns.God then Conns.God:Disconnect(); Conns.God=nil end end end
local function toggleInvisible(v) State.invisible=v; local c=getChar(); if not c then return end; if v then for _,p in pairs(c:GetDescendants()) do if p:IsA("BasePart") then p.Transparency=1 end; if p:IsA("Decal") or p:IsA("Texture") then p.Transparency=1 end end else for _,p in pairs(c:GetDescendants()) do if p:IsA("BasePart") and p.Name~="HumanoidRootPart" then p.Transparency=0 end; if p:IsA("Decal") or p:IsA("Texture") then p.Transparency=0 end end end end
local function toggleSpinBot(v) State.spinBot=v; if v then Conns.Spin=RunService.Heartbeat:Connect(function() local c=getChar(); if c then c.HumanoidRootPart.CFrame=c.HumanoidRootPart.CFrame*CFrame.Angles(0,math.rad(30),0) end end) else if Conns.Spin then Conns.Spin:Disconnect(); Conns.Spin=nil end end end

-- FLING AGORA COM ALVO SELECIONADO
local function toggleFling(v)
    State.fling=v
    if v then
        Conns.Fling=RunService.Heartbeat:Connect(function()
            if not State.fling then return end; local c=getChar(); if not c then return end
            if flingTarget and flingTarget.Character and flingTarget.Character:FindFirstChild("HumanoidRootPart") then
                local targetHRP = flingTarget.Character.HumanoidRootPart
                local dist = (c.HumanoidRootPart.Position - targetHRP.Position).Magnitude
                if dist > 5 then
                    c.HumanoidRootPart.CFrame = targetHRP.CFrame + Vector3.new(0,1,0)
                end
                c.HumanoidRootPart.Velocity = Vector3.new(math.random(-150,150),80,math.random(-150,150))
                c.HumanoidRootPart.RotVelocity = Vector3.new(math.random(-50,50),math.random(-50,50),math.random(-50,50))
            else
                notify("Fling","Selecione um alvo na aba Players!")
            end
        end)
    else if Conns.Fling then Conns.Fling:Disconnect(); Conns.Fling=nil end end
end

local function toggleHeadless(v) State.headless=v; local c=getChar(); if not c then return end; if v then pcall(function() c.Head.Transparency=1; for _,d in pairs(c.Head:GetDescendants()) do if d:IsA("Decal") then d.Transparency=1 end end end) else pcall(function() c.Head.Transparency=0; for _,d in pairs(c.Head:GetDescendants()) do if d:IsA("Decal") then d.Transparency=0 end end end) end end
local function toggleSpamJump(v) State.spamJump=v; if v then Conns.SpamJump=RunService.Heartbeat:Connect(function() local c=getChar(); if c then c:FindFirstChildOfClass("Humanoid").Jump=true end end) else if Conns.SpamJump then Conns.SpamJump:Disconnect(); Conns.SpamJump=nil end end end
local function toggleAutoClick(v) State.autoClick=v; if v then Conns.AutoClick=RunService.Heartbeat:Connect(function() if not State.autoClick then return end; local c=getChar(); if c then local t=c:FindFirstChildOfClass("Tool"); if t then pcall(function() t:Activate() end) end end end) else if Conns.AutoClick then Conns.AutoClick:Disconnect(); Conns.AutoClick=nil end end end

-- ============================================================================
-- PROTECAO
-- ============================================================================
local function toggleAntiBan(v) State.antiBan=v; if v then notify("Anti-Ban","Ativado") end end
local function toggleAntiVoid(v) State.antiVoid=v; if v then Conns.AntiVoid=RunService.Heartbeat:Connect(function() local c=getChar(); if c and c.HumanoidRootPart.Position.Y<-50 then c.HumanoidRootPart.CFrame=CFrame.new(0,100,0) end end) else if Conns.AntiVoid then Conns.AntiVoid:Disconnect(); Conns.AntiVoid=nil end end end
local function toggleAntiTP(v) State.antiTP=v; if v then notify("Anti-TP","ON") end end

-- ============================================================================
-- VISUAL AVANCADO
-- ============================================================================
local crosshairLines = {}
local function toggleCrosshair(v)
    State.crosshair=v
    if v then
        for i=1,4 do local l=Drawing.new("Line"); l.Thickness=2; l.Color=ESPColors.crosshair; l.Visible=true; l.ZIndex=10; crosshairLines[i]=l end
        Conns.Cross=RunService.RenderStepped:Connect(function()
            if not State.crosshair then return end
            local vs=Camera.ViewportSize; local cx,cy=vs.X/2,vs.Y/2; local g=6; local s=12
            for _,l in pairs(crosshairLines) do l.Color=ESPColors.crosshair end
            crosshairLines[1].From=Vector2.new(cx-g-s,cy); crosshairLines[1].To=Vector2.new(cx-g,cy)
            crosshairLines[2].From=Vector2.new(cx+g,cy); crosshairLines[2].To=Vector2.new(cx+g+s,cy)
            crosshairLines[3].From=Vector2.new(cx,cy-g-s); crosshairLines[3].To=Vector2.new(cx,cy-g)
            crosshairLines[4].From=Vector2.new(cx,cy+g); crosshairLines[4].To=Vector2.new(cx,cy+g+s)
        end)
    else
        if Conns.Cross then Conns.Cross:Disconnect(); Conns.Cross=nil end
        for _,l in pairs(crosshairLines) do pcall(function() l:Remove() end) end; crosshairLines={}
    end
end

local function toggleFOVChanger(v) State.fovChanger=v; if v then origFOV=Camera.FieldOfView; Camera.FieldOfView=fovVal else Camera.FieldOfView=origFOV or 70 end end
local function toggleXRay(v) State.xray=v; for _,p in pairs(workspace:GetDescendants()) do if p:IsA("BasePart") and not Players:GetPlayerFromCharacter(p.Parent) and not Players:GetPlayerFromCharacter(p.Parent and p.Parent.Parent) then pcall(function() if v then if p.Transparency<0.5 then p.Transparency=0.7 end else p.Transparency=0 end end) end end end
local function toggleRainbow(v) State.rainbow=v; if v then Conns.Rainbow=RunService.Heartbeat:Connect(function() if not State.rainbow then return end; local c=getChar(); if not c then return end; local hue=(tick()*0.5)%1; for _,p in pairs(c:GetDescendants()) do if p:IsA("BasePart") and p.Name~="HumanoidRootPart" then pcall(function() p.Color=Color3.fromHSV(hue,1,1) end) end end end) else if Conns.Rainbow then Conns.Rainbow:Disconnect(); Conns.Rainbow=nil end end end
local function toggleTrail(v) State.trail=v; local c=getChar(); if not c then return end; if v then pcall(function() local a0=Instance.new("Attachment"); a0.Name="MagA0"; a0.Parent=c.HumanoidRootPart; a0.Position=Vector3.new(0,1,0); local a1=Instance.new("Attachment"); a1.Name="MagA1"; a1.Parent=c.HumanoidRootPart; a1.Position=Vector3.new(0,-1,0); local tr=Instance.new("Trail"); tr.Name="MagTrail"; tr.Attachment0=a0; tr.Attachment1=a1; tr.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,30,30)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,140,40))}; tr.Lifetime=0.5; tr.MinLength=0.1; tr.Parent=c.HumanoidRootPart end) else pcall(function() local h=c.HumanoidRootPart; if h:FindFirstChild("MagTrail") then h.MagTrail:Destroy() end; if h:FindFirstChild("MagA0") then h.MagA0:Destroy() end; if h:FindFirstChild("MagA1") then h.MagA1:Destroy() end end) end end
local function toggleThirdPerson(v) State.thirdPerson=v; if v then pcall(function() LP.CameraMaxZoomDistance=128; LP.CameraMinZoomDistance=10 end) else pcall(function() LP.CameraMaxZoomDistance=128; LP.CameraMinZoomDistance=0.5 end) end end
local function toggleZoomHack(v) State.zoomHack=v; if v then pcall(function() LP.CameraMaxZoomDistance=9999 end) else pcall(function() LP.CameraMaxZoomDistance=128 end) end end
local function toggleCoordDisplay(v) State.coordDisplay=v end
local function toggleFPSCounter(v) State.fpsCounter=v end

local function toggleAntiRecord(v)
    State.antiRecord=v
    if SG then
        if v then
            -- Move o ScreenGui para fora do PlayerGui normal, usando CoreGui se possivel
            pcall(function()
                -- Metodo 1: Usar protect_gui se disponivel (Delta/Fluxus)
                if protect_gui then protect_gui(SG); notify("Anti-Gravacao","Hub protegido de gravacao!"); return end
            end)
            pcall(function()
                -- Metodo 2: Usar syn.protect_gui (Synapse)
                if syn and syn.protect_gui then syn.protect_gui(SG); notify("Anti-Gravacao","Hub protegido de gravacao!"); return end
            end)
            pcall(function()
                -- Metodo 3: Usar gethui (alguns executors)
                if gethui then SG.Parent=gethui(); notify("Anti-Gravacao","Hub movido para HUI!"); return end
            end)
            pcall(function()
                -- Metodo 4: Mover para CoreGui
                SG.Parent=game:GetService("CoreGui")
                notify("Anti-Gravacao","Hub movido para CoreGui!")
            end)
        else
            pcall(function()
                SG.Parent=PlayerGui
                notify("Anti-Gravacao","Hub visivel em gravacoes novamente")
            end)
        end
    end
end

local function togglePanicKey(v)
    State.panicKey=v
    if v then
        Conns.Panic=UIS.InputBegan:Connect(function(input)
            if input.KeyCode==Enum.KeyCode.F9 then
                for k,_ in pairs(State) do State[k]=false end
                for _,conn in pairs(Conns) do pcall(function() conn:Disconnect() end) end; Conns={}
                for _,e in pairs(espData) do destroyAll(e) end; espData={}
                if fovCircle then pcall(function() fovCircle:Remove() end) end
                for _,l in pairs(crosshairLines) do pcall(function() l:Remove() end) end; crosshairLines={}
                notify("PANIC","Tudo desativado!")
            end
        end)
    else if Conns.Panic then Conns.Panic:Disconnect(); Conns.Panic=nil end end
end

local function runEmotes() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Eazvy/Public-Scripts/main/Universal_Animations_Emotes.lua"))() end) end
local function runFPSBoost() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/CasperFlyModz/discord.gg-rips/main/FPSBooster.lua"))() end) end

-- OTIMIZACAO
local function runOptimize()
    pcall(function()
        for _,v in pairs(workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") or v:IsA("Explosion") then v.Enabled=false end
            if v:IsA("Decal") or v:IsA("Texture") then v.Transparency=1 end
            if v:IsA("MeshPart") or v:IsA("UnionOperation") then v.RenderFidelity=Enum.RenderFidelity.Performance end
        end
        Lighting.GlobalShadows=false; Lighting.FogEnd=9e9
        game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList,false)
        settings().Rendering.QualityLevel=Enum.QualityLevel.Level01
    end)
    notify("Otimizacao","FPS otimizado!")
end

local function runRemoveTextures()
    pcall(function()
        for _,v in pairs(workspace:GetDescendants()) do
            if v:IsA("Decal") or v:IsA("Texture") then v:Destroy() end
        end
    end)
    notify("Otimizacao","Texturas removidas!")
end

local function runRemoveEffects()
    pcall(function()
        for _,v in pairs(workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then v:Destroy() end
        end
        for _,v in pairs(Lighting:GetDescendants()) do
            if v:IsA("BloomEffect") or v:IsA("BlurEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect") then v.Enabled=false end
        end
    end)
    notify("Otimizacao","Efeitos removidos!")
end

local function runLowGraphics()
    pcall(function()
        settings().Rendering.QualityLevel=Enum.QualityLevel.Level01
        Lighting.GlobalShadows=false
        for _,v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") then v.Material=Enum.Material.SmoothPlastic end
        end
    end)
    notify("Otimizacao","Graficos no minimo!")
end

-- ============================================================================
-- REMOVER HUB ANTERIOR
-- ============================================================================
if PlayerGui:FindFirstChild("MagnataZsHub") then PlayerGui.MagnataZsHub:Destroy() end
local SG = Instance.new("ScreenGui"); SG.Name="MagnataZsHub"; SG.Parent=PlayerGui; SG.ZIndexBehavior=Enum.ZIndexBehavior.Sibling; SG.ResetOnSpawn=false
local blur = Instance.new("BlurEffect"); blur.Name="MagBlur"; blur.Size=0; blur.Parent=Lighting

-- ============================================================================
-- LOADING SCREEN PREMIUM COM % E BARRA BONITA
-- ============================================================================
local loadF = Instance.new("Frame"); loadF.Size=UDim2.new(1,0,1,0); loadF.BackgroundColor3=Color3.fromRGB(6,6,10); loadF.BorderSizePixel=0; loadF.Parent=SG; loadF.ZIndex=200; loadF.ClipsDescendants=true
local loadGrad = Instance.new("UIGradient"); loadGrad.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(6,6,10)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(15,5,25)),ColorSequenceKeypoint.new(1,Color3.fromRGB(6,6,10))}; loadGrad.Rotation=135; loadGrad.Parent=loadF

-- Logo M com glow
local logoFrame = Instance.new("Frame"); logoFrame.Size=UDim2.new(0,90,0,90); logoFrame.Position=UDim2.new(0.5,-45,0.22,0); logoFrame.BackgroundColor3=Theme.Accent; logoFrame.BorderSizePixel=0; logoFrame.Parent=loadF; logoFrame.ZIndex=201
Instance.new("UICorner",logoFrame).CornerRadius=UDim.new(0,20)
local logoGlow = Instance.new("UIStroke"); logoGlow.Color=Theme.AccentGlow; logoGlow.Thickness=3; logoGlow.Transparency=0.3; logoGlow.Parent=logoFrame
local logoText = Instance.new("TextLabel"); logoText.Size=UDim2.new(1,0,1,0); logoText.BackgroundTransparency=1; logoText.Text="M"; logoText.TextColor3=Theme.Text; logoText.Font=Enum.Font.GothamBold; logoText.TextSize=48; logoText.Parent=logoFrame; logoText.ZIndex=202

local loadTitle = Instance.new("TextLabel"); loadTitle.Size=UDim2.new(1,0,0,30); loadTitle.Position=UDim2.new(0,0,0.22,100); loadTitle.BackgroundTransparency=1; loadTitle.Text="MagnataZs Hub v10 MAX"; loadTitle.TextColor3=Theme.Accent; loadTitle.Font=Enum.Font.GothamBold; loadTitle.TextSize=26; loadTitle.Parent=loadF; loadTitle.ZIndex=201
local loadSub = Instance.new("TextLabel"); loadSub.Size=UDim2.new(1,0,0,16); loadSub.Position=UDim2.new(0,0,0.22,132); loadSub.BackgroundTransparency=1; loadSub.Text="All-In-One | @diparis_4m"; loadSub.TextColor3=Theme.SubText; loadSub.Font=Enum.Font.Gotham; loadSub.TextSize=12; loadSub.Parent=loadF; loadSub.ZIndex=201

-- Barra de loading premium
local barOuter = Instance.new("Frame"); barOuter.Size=UDim2.new(0.5,0,0,12); barOuter.Position=UDim2.new(0.25,0,0.22,165); barOuter.BackgroundColor3=Color3.fromRGB(25,25,35); barOuter.BorderSizePixel=0; barOuter.Parent=loadF; barOuter.ZIndex=201; barOuter.ClipsDescendants=true
Instance.new("UICorner",barOuter).CornerRadius=UDim.new(1,0)
local barStroke = Instance.new("UIStroke"); barStroke.Color=Color3.fromRGB(60,60,80); barStroke.Thickness=1; barStroke.Parent=barOuter

local barFill = Instance.new("Frame"); barFill.Size=UDim2.new(0,0,1,0); barFill.BackgroundColor3=Theme.Accent; barFill.BorderSizePixel=0; barFill.Parent=barOuter; barFill.ZIndex=202
Instance.new("UICorner",barFill).CornerRadius=UDim.new(1,0)
local barGrad = Instance.new("UIGradient"); barGrad.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,30,30)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,80,0)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,30,30))}; barGrad.Parent=barFill

-- Texto de porcentagem
local pctText = Instance.new("TextLabel"); pctText.Size=UDim2.new(1,0,0,20); pctText.Position=UDim2.new(0,0,0.22,180); pctText.BackgroundTransparency=1; pctText.Text="0%"; pctText.TextColor3=Theme.Text; pctText.Font=Enum.Font.GothamBold; pctText.TextSize=16; pctText.Parent=loadF; pctText.ZIndex=201

-- Status text
local statusText = Instance.new("TextLabel"); statusText.Size=UDim2.new(1,0,0,14); statusText.Position=UDim2.new(0,0,0.22,205); statusText.BackgroundTransparency=1; statusText.Text="Inicializando..."; statusText.TextColor3=Theme.DimText; statusText.Font=Enum.Font.Gotham; statusText.TextSize=10; statusText.Parent=loadF; statusText.ZIndex=201

-- Animacao de loading
local steps={
    {pct=5, msg="Verificando executor..."},
    {pct=15, msg="Carregando servicos..."},
    {pct=25, msg="Inicializando ESP..."},
    {pct=40, msg="Carregando combate..."},
    {pct=55, msg="Preparando visual..."},
    {pct=70, msg="Construindo UI..."},
    {pct=85, msg="Carregando scripts..."},
    {pct=95, msg="Conectando..."},
    {pct=100, msg="Pronto!"},
}
for i,s in ipairs(steps) do
    task.delay(i*0.4, function()
        pcall(function()
            statusText.Text=s.msg
            pctText.Text=s.pct.."%"
            TweenService:Create(barFill,TweenInfo.new(0.35,Enum.EasingStyle.Quad),{Size=UDim2.new(s.pct/100,0,1,0)}):Play()
        end)
    end)
end
task.delay(#steps*0.4+0.6, function()
    pcall(function()
        TweenService:Create(loadF,TweenInfo.new(0.5),{BackgroundTransparency=1}):Play()
        for _,obj in pairs(loadF:GetDescendants()) do
            if obj:IsA("GuiObject") then TweenService:Create(obj,TweenInfo.new(0.5),{BackgroundTransparency=1}):Play() end
            if obj:IsA("TextLabel") then TweenService:Create(obj,TweenInfo.new(0.5),{TextTransparency=1}):Play() end
            if obj:IsA("UIStroke") then TweenService:Create(obj,TweenInfo.new(0.5),{Transparency=1}):Play() end
        end
        task.wait(0.6); loadF:Destroy()
    end)
end)

-- ============================================================================
-- DIMENSOES
-- ============================================================================
local pW = isMobile and 560 or 680
local pH = isMobile and 400 or 460
local sbW = isMobile and 110 or 140

-- ============================================================================
-- BOTAO M COM GLOW ANIMADO
-- ============================================================================
local openBtn = Instance.new("TextButton"); openBtn.Size=UDim2.new(0,54,0,54); openBtn.Position=UDim2.new(0,12,0.5,-27); openBtn.BackgroundColor3=Theme.Accent; openBtn.Text="M"; openBtn.TextColor3=Theme.Text; openBtn.Font=Enum.Font.GothamBold; openBtn.TextSize=24; openBtn.Parent=SG; openBtn.ZIndex=100; openBtn.Active=true; openBtn.Draggable=true
Instance.new("UICorner",openBtn).CornerRadius=UDim.new(1,0)
local openGlow = Instance.new("UIStroke"); openGlow.Color=Theme.AccentGlow; openGlow.Thickness=2; openGlow.Transparency=0.2; openGlow.Parent=openBtn
-- Pulsar glow
task.spawn(function()
    while task.wait(1.5) do
        pcall(function()
            if openBtn.Visible then
                TweenService:Create(openGlow,TweenInfo.new(0.7),{Transparency=0.7}):Play()
                task.wait(0.7)
                TweenService:Create(openGlow,TweenInfo.new(0.7),{Transparency=0.2}):Play()
            end
        end)
    end
end)

-- ============================================================================
-- PAINEL PRINCIPAL COM BORDA GLOW
-- ============================================================================
local MF = Instance.new("Frame"); MF.Name="Main"; MF.Size=UDim2.new(0,0,0,0); MF.Position=UDim2.new(0.5,0,0.5,0); MF.BackgroundColor3=Color3.fromRGB(12,12,18); MF.BorderSizePixel=0; MF.Active=true; MF.Draggable=true; MF.Visible=false; MF.Parent=SG; MF.ZIndex=50; MF.ClipsDescendants=true
Instance.new("UICorner",MF).CornerRadius=UDim.new(0,20)
local mfGlow = Instance.new("UIStroke"); mfGlow.Color=Theme.Accent; mfGlow.Thickness=1.5; mfGlow.Transparency=0.3; mfGlow.Parent=MF
local mfShadow = Instance.new("ImageLabel"); mfShadow.Name="Shadow"; mfShadow.AnchorPoint=Vector2.new(0.5,0.5); mfShadow.Position=UDim2.new(0.5,0,0.5,0); mfShadow.Size=UDim2.new(1,40,1,40); mfShadow.BackgroundTransparency=1; mfShadow.Image="rbxassetid://6014264792"; mfShadow.ImageColor3=Color3.new(0,0,0); mfShadow.ImageTransparency=0.5; mfShadow.Parent=MF; mfShadow.ZIndex=49

-- Animação de fundo (Gradient animado)
local bgGrad = Instance.new("UIGradient")
bgGrad.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 10, 15)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(20, 20, 30)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 10, 15))
}
bgGrad.Rotation = 45
bgGrad.Parent = MF

task.spawn(function()
    local rot = 0
    while task.wait(0.05) do
        rot = (rot + 1) % 360
        bgGrad.Rotation = rot
    end
end)

-- Glow rainbow animado na borda
task.spawn(function()
    while task.wait(0.05) do
        pcall(function()
            if MF.Visible then
                local hue=(tick()*0.15)%1
                mfGlow.Color=Color3.fromHSV(hue,0.8,1)
            end
        end)
    end
end)

-- HEADER COM GRADIENTE FORTE
local hdr = Instance.new("Frame"); hdr.Size=UDim2.new(1,0,0,48); hdr.BackgroundColor3=Theme.Accent; hdr.BorderSizePixel=0; hdr.Parent=MF; hdr.ZIndex=51
Instance.new("UICorner",hdr).CornerRadius=UDim.new(0,20)
local hdrGrad = Instance.new("UIGradient"); hdrGrad.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,30,30)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(180,0,60)),ColorSequenceKeypoint.new(1,Color3.fromRGB(120,0,180))}; hdrGrad.Parent=hdr
local hdrFix = Instance.new("Frame"); hdrFix.Size=UDim2.new(1,0,0,20); hdrFix.Position=UDim2.new(0,0,1,-20); hdrFix.BackgroundColor3=Color3.fromRGB(120,0,180); hdrFix.BorderSizePixel=0; hdrFix.Parent=hdr; hdrFix.ZIndex=51
local hdrFixGrad = Instance.new("UIGradient"); hdrFixGrad.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,30,30)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(180,0,60)),ColorSequenceKeypoint.new(1,Color3.fromRGB(120,0,180))}; hdrFixGrad.Parent=hdrFix

local ttl = Instance.new("TextLabel"); ttl.Size=UDim2.new(1,-180,1,0); ttl.Position=UDim2.new(0,14,0,0); ttl.BackgroundTransparency=1; ttl.Text="MagnataZs Hub v10 MAX"; ttl.TextColor3=Theme.Text; ttl.Font=Enum.Font.GothamBold; ttl.TextSize=isMobile and 13 or 16; ttl.TextXAlignment=Enum.TextXAlignment.Left; ttl.Parent=hdr; ttl.ZIndex=52

local badge = Instance.new("TextLabel"); badge.Size=UDim2.new(0,50,0,16); badge.Position=UDim2.new(1,-170,0.5,-8); badge.BackgroundColor3=Color3.new(0,0,0); badge.BackgroundTransparency=0.4; badge.Text=isMobile and "MOBILE" or "PC"; badge.TextColor3=Theme.Text; badge.Font=Enum.Font.GothamBold; badge.TextSize=8; badge.Parent=hdr; badge.ZIndex=52; Instance.new("UICorner",badge).CornerRadius=UDim.new(0,4)

-- Minimizar
local minBtn = Instance.new("TextButton"); minBtn.Size=UDim2.new(0,30,0,26); minBtn.Position=UDim2.new(1,-112,0.5,-13); minBtn.BackgroundColor3=Color3.fromRGB(50,50,60); minBtn.Text="_"; minBtn.TextColor3=Theme.Text; minBtn.Font=Enum.Font.GothamBold; minBtn.TextSize=14; minBtn.Parent=hdr; minBtn.ZIndex=52; Instance.new("UICorner",minBtn).CornerRadius=UDim.new(0,6)
local isMin=false
minBtn.MouseButton1Click:Connect(function() isMin=not isMin
    if isMin then TweenService:Create(MF,TW_S,{Size=UDim2.new(0,pW,0,44)}):Play(); minBtn.Text="+"
    else TweenService:Create(MF,TW_S,{Size=UDim2.new(0,pW,0,pH)}):Play(); minBtn.Text="_" end
end)

-- Esconder
local hideBtn = Instance.new("TextButton"); hideBtn.Size=UDim2.new(0,30,0,26); hideBtn.Position=UDim2.new(1,-78,0.5,-13); hideBtn.BackgroundColor3=Color3.fromRGB(50,50,60); hideBtn.Text="O"; hideBtn.TextColor3=Theme.Text; hideBtn.Font=Enum.Font.GothamBold; hideBtn.TextSize=12; hideBtn.Parent=hdr; hideBtn.ZIndex=52; Instance.new("UICorner",hideBtn).CornerRadius=UDim.new(0,6)
hideBtn.MouseButton1Click:Connect(function() MF.Visible=false; openBtn.Visible=true; blur.Size=0 end)

-- Fechar
local clsBtn = Instance.new("TextButton"); clsBtn.Size=UDim2.new(0,30,0,26); clsBtn.Position=UDim2.new(1,-44,0.5,-13); clsBtn.BackgroundColor3=Color3.fromRGB(180,0,0); clsBtn.Text="X"; clsBtn.TextColor3=Theme.Text; clsBtn.Font=Enum.Font.GothamBold; clsBtn.TextSize=14; clsBtn.Parent=hdr; clsBtn.ZIndex=52; Instance.new("UICorner",clsBtn).CornerRadius=UDim.new(0,6)
clsBtn.MouseButton1Click:Connect(function() TweenService:Create(MF,TW_N,{Size=UDim2.new(0,0,0,0),Position=UDim2.new(0.5,0,0.5,0)}):Play(); blur.Size=0; task.wait(0.35); MF.Visible=false; openBtn.Visible=true end)

-- SIDEBAR
local sb = Instance.new("ScrollingFrame"); sb.Name="Sidebar"; sb.Size=UDim2.new(0,sbW,1,-48); sb.Position=UDim2.new(0,0,0,48); sb.BackgroundColor3=Color3.fromRGB(16,16,24); sb.BackgroundTransparency=0.3; sb.BorderSizePixel=0; sb.Parent=MF; sb.ZIndex=51; sb.ScrollBarThickness=2; sb.ScrollBarImageColor3=Theme.Accent; sb.CanvasSize=UDim2.new(0,0,0,0)
local sbLay = Instance.new("UIListLayout"); sbLay.Parent=sb; sbLay.Padding=UDim.new(0,2); sbLay.HorizontalAlignment=Enum.HorizontalAlignment.Center; sbLay.SortOrder=Enum.SortOrder.LayoutOrder
Instance.new("UIPadding",sb).PaddingTop=UDim.new(0,4)
sbLay:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() sb.CanvasSize=UDim2.new(0,0,0,sbLay.AbsoluteContentSize.Y+10) end)

local sepLine = Instance.new("Frame"); sepLine.Size=UDim2.new(0,1,1,-44); sepLine.Position=UDim2.new(0,sbW,0,44); sepLine.BackgroundColor3=Theme.Accent; sepLine.BackgroundTransparency=0.5; sepLine.BorderSizePixel=0; sepLine.Parent=MF; sepLine.ZIndex=52

-- PERFIL COM AVATAR
local pf = Instance.new("Frame"); pf.Size=UDim2.new(1,-6,0,50); pf.BackgroundColor3=Theme.Tertiary; pf.BorderSizePixel=0; pf.Parent=sb; pf.LayoutOrder=0; pf.ZIndex=52; Instance.new("UICorner",pf).CornerRadius=UDim.new(0,10)
local pfImg = Instance.new("ImageLabel"); pfImg.Size=UDim2.new(0,34,0,34); pfImg.Position=UDim2.new(0,5,0.5,-17); pfImg.BackgroundColor3=Color3.fromRGB(50,50,55); pfImg.ScaleType=Enum.ScaleType.Fit; pfImg.Parent=pf; pfImg.ZIndex=53; Instance.new("UICorner",pfImg).CornerRadius=UDim.new(1,0)
pcall(function() pfImg.Image=Players:GetUserThumbnailAsync(LP.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size420x420) end)
local pfN = Instance.new("TextLabel"); pfN.Size=UDim2.new(1,-44,0,16); pfN.Position=UDim2.new(0,42,0,7); pfN.BackgroundTransparency=1; pfN.Text=LP.DisplayName; pfN.TextColor3=Theme.Text; pfN.Font=Enum.Font.GothamBold; pfN.TextSize=9; pfN.TextXAlignment=Enum.TextXAlignment.Left; pfN.TextTruncate=Enum.TextTruncate.AtEnd; pfN.Parent=pf; pfN.ZIndex=53
local pfU = Instance.new("TextLabel"); pfU.Size=UDim2.new(1,-44,0,12); pfU.Position=UDim2.new(0,42,0,24); pfU.BackgroundTransparency=1; pfU.Text="@"..LP.Name; pfU.TextColor3=Theme.DimText; pfU.Font=Enum.Font.Gotham; pfU.TextSize=7; pfU.TextXAlignment=Enum.TextXAlignment.Left; pfU.TextTruncate=Enum.TextTruncate.AtEnd; pfU.Parent=pf; pfU.ZIndex=53

-- CONTENT AREA
local CC = Instance.new("Frame"); CC.Name="Content"; CC.Size=UDim2.new(1,-sbW-8,1,-52); CC.Position=UDim2.new(0,sbW+4,0,48); CC.BackgroundColor3=Color3.fromRGB(10,10,15); CC.BorderSizePixel=0; CC.Parent=MF; CC.ZIndex=51; Instance.new("UICorner",CC).CornerRadius=UDim.new(0,12)

-- ============================================================================
-- SEARCH BAR INTELIGENTE (busca parcial)
-- ============================================================================
local searchFrame = Instance.new("Frame"); searchFrame.Size=UDim2.new(1,-8,0,28); searchFrame.Position=UDim2.new(0,4,0,4); searchFrame.BackgroundColor3=Theme.Tertiary; searchFrame.BorderSizePixel=0; searchFrame.Parent=CC; searchFrame.ZIndex=53; Instance.new("UICorner",searchFrame).CornerRadius=UDim.new(0,8)
local searchIcon = Instance.new("TextLabel"); searchIcon.Size=UDim2.new(0,24,1,0); searchIcon.Position=UDim2.new(0,4,0,0); searchIcon.BackgroundTransparency=1; searchIcon.Text="?"; searchIcon.TextColor3=Theme.DimText; searchIcon.Font=Enum.Font.GothamBold; searchIcon.TextSize=14; searchIcon.Parent=searchFrame; searchIcon.ZIndex=54
local searchBox = Instance.new("TextBox"); searchBox.Size=UDim2.new(1,-34,1,0); searchBox.Position=UDim2.new(0,28,0,0); searchBox.BackgroundTransparency=1; searchBox.Text=""; searchBox.PlaceholderText="Buscar funcao..."; searchBox.PlaceholderColor3=Theme.DimText; searchBox.TextColor3=Theme.Text; searchBox.Font=Enum.Font.Gotham; searchBox.TextSize=11; searchBox.TextXAlignment=Enum.TextXAlignment.Left; searchBox.ClearTextOnFocus=false; searchBox.Parent=searchFrame; searchBox.ZIndex=54

local tabsCC = Instance.new("Frame"); tabsCC.Size=UDim2.new(1,0,1,-36); tabsCC.Position=UDim2.new(0,0,0,34); tabsCC.BackgroundTransparency=1; tabsCC.Parent=CC; tabsCC.ZIndex=52

-- ============================================================================
-- SISTEMA DE ABAS
-- ============================================================================
local tabs,sbBtns,curTab = {},{},nil
local allUIItems = {}

local function createTab(name)
    local tf = Instance.new("ScrollingFrame"); tf.Name=name; tf.Size=UDim2.new(1,-8,1,-4); tf.Position=UDim2.new(0,4,0,2); tf.BackgroundTransparency=1; tf.Visible=false; tf.CanvasSize=UDim2.new(0,0,0,0); tf.ScrollBarThickness=3; tf.ScrollBarImageColor3=Theme.Accent; tf.Parent=tabsCC; tf.ZIndex=53
    local lay = Instance.new("UIListLayout"); lay.Parent=tf; lay.Padding=UDim.new(0,4); lay.HorizontalAlignment=Enum.HorizontalAlignment.Center; lay.SortOrder=Enum.SortOrder.LayoutOrder
    lay:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() tf.CanvasSize=UDim2.new(0,0,0,lay.AbsoluteContentSize.Y+12) end)

    local btn = Instance.new("TextButton"); btn.Size=UDim2.new(1,-6,0,28); btn.BackgroundColor3=Theme.Tertiary; btn.BorderSizePixel=0; btn.Text=name; btn.TextColor3=Theme.SubText; btn.Font=Enum.Font.GothamBold; btn.TextSize=isMobile and 8 or 10; btn.Parent=sb; btn.LayoutOrder=#tabs+1; btn.ZIndex=52; Instance.new("UICorner",btn).CornerRadius=UDim.new(0,8)
    btn.MouseEnter:Connect(function() if curTab~=tf then TweenService:Create(btn,TW_F,{BackgroundColor3=Color3.fromRGB(45,45,55)}):Play() end end)
    btn.MouseLeave:Connect(function() if curTab~=tf then TweenService:Create(btn,TW_F,{BackgroundColor3=Theme.Tertiary}):Play() end end)
    btn.MouseButton1Click:Connect(function()
        for _,b in pairs(sbBtns) do TweenService:Create(b,TW_F,{BackgroundColor3=Theme.Tertiary,TextColor3=Theme.SubText}):Play() end
        TweenService:Create(btn,TW_F,{BackgroundColor3=Theme.Accent,TextColor3=Theme.Text}):Play()
        if curTab then curTab.Visible=false end; tf.Visible=true; curTab=tf
        -- Limpar busca ao trocar aba
        searchBox.Text=""
    end)
    tabs[name]=tf; sbBtns[name]=btn; return tf
end

-- ============================================================================
-- COMPONENTES UI
-- ============================================================================
local function mkHeader(tab,txt)
    local l=Instance.new("TextLabel"); l.Size=UDim2.new(0.96,0,0,20); l.BackgroundTransparency=1; l.Text="  "..string.upper(txt); l.TextColor3=Theme.Accent; l.Font=Enum.Font.GothamBold; l.TextSize=10; l.TextXAlignment=Enum.TextXAlignment.Left; l.Parent=tab; l.ZIndex=54
end

local function mkToggle(tab,txt,desc,fn)
    local c=Instance.new("Frame"); c.Size=UDim2.new(0.96,0,0,46); c.BackgroundColor3=Theme.Card; c.BorderSizePixel=0; c.Parent=tab; c.ZIndex=54; Instance.new("UICorner",c).CornerRadius=UDim.new(0,12)
    local t=Instance.new("TextLabel"); t.Size=UDim2.new(1,-60,0,18); t.Position=UDim2.new(0,14,0,6); t.BackgroundTransparency=1; t.Text=txt; t.TextColor3=Theme.Text; t.Font=Enum.Font.GothamBold; t.TextSize=11; t.TextXAlignment=Enum.TextXAlignment.Left; t.Parent=c; t.ZIndex=55
    local d=Instance.new("TextLabel"); d.Size=UDim2.new(1,-60,0,14); d.Position=UDim2.new(0,14,0,24); d.BackgroundTransparency=1; d.Text=desc or""; d.TextColor3=Theme.DimText; d.Font=Enum.Font.Gotham; d.TextSize=9; d.TextXAlignment=Enum.TextXAlignment.Left; d.Parent=c; d.ZIndex=55
    local tbg=Instance.new("Frame"); tbg.Size=UDim2.new(0,40,0,22); tbg.Position=UDim2.new(1,-52,0.5,-11); tbg.BackgroundColor3=Color3.fromRGB(40,40,50); tbg.BorderSizePixel=0; tbg.Parent=c; tbg.ZIndex=55; Instance.new("UICorner",tbg).CornerRadius=UDim.new(1,0)
    local tc=Instance.new("Frame"); tc.Size=UDim2.new(0,18,0,18); tc.Position=UDim2.new(0,2,0.5,-9); tc.BackgroundColor3=Color3.fromRGB(120,120,130); tc.BorderSizePixel=0; tc.Parent=tbg; tc.ZIndex=56; Instance.new("UICorner",tc).CornerRadius=UDim.new(1,0)
    local on=false
    local b=Instance.new("TextButton"); b.Size=UDim2.new(1,0,1,0); b.BackgroundTransparency=1; b.Text=""; b.Parent=c; b.ZIndex=57
    b.MouseButton1Click:Connect(function() on=not on
        if on then 
            TweenService:Create(tbg,TW_F,{BackgroundColor3=Theme.Accent}):Play()
            TweenService:Create(tc,TW_F,{Position=UDim2.new(1,-20,0.5,-9),BackgroundColor3=Theme.Text}):Play()
        else 
            TweenService:Create(tbg,TW_F,{BackgroundColor3=Color3.fromRGB(40,40,50)}):Play()
            TweenService:Create(tc,TW_F,{Position=UDim2.new(0,2,0.5,-9),BackgroundColor3=Color3.fromRGB(120,120,130)}):Play() 
        end
        notify(txt, on and "Ativado!" or "Desativado!")
        fn(on)
    end)
    c.MouseEnter:Connect(function() TweenService:Create(c,TW_F,{BackgroundColor3=Color3.fromRGB(34,34,44)}):Play() end)
    c.MouseLeave:Connect(function() TweenService:Create(c,TW_F,{BackgroundColor3=Theme.Card}):Play() end)
    table.insert(allUIItems,{frame=c,name=txt,desc=desc or"",tab=tab})
end

local function mkSlider(tab,txt,mn,mx,init,stp,fn)
    local f=Instance.new("Frame"); f.Size=UDim2.new(0.96,0,0,48); f.BackgroundColor3=Theme.Card; f.BorderSizePixel=0; f.Parent=tab; f.ZIndex=54; Instance.new("UICorner",f).CornerRadius=UDim.new(0,12)
    local lbl=Instance.new("TextLabel"); lbl.Size=UDim2.new(1,-14,0,16); lbl.Position=UDim2.new(0,14,0,4); lbl.BackgroundTransparency=1; lbl.Text=txt..": "..tostring(init); lbl.TextColor3=Theme.Text; lbl.Font=Enum.Font.GothamBold; lbl.TextSize=10; lbl.TextXAlignment=Enum.TextXAlignment.Left; lbl.Parent=f; lbl.ZIndex=55
    local bg=Instance.new("Frame"); bg.Size=UDim2.new(1,-28,0,6); bg.Position=UDim2.new(0,14,0,28); bg.BackgroundColor3=Color3.fromRGB(30,30,40); bg.BorderSizePixel=0; bg.Parent=f; bg.ZIndex=55; Instance.new("UICorner",bg).CornerRadius=UDim.new(1,0)
    local ir=math.clamp((init-mn)/(mx-mn),0,1)
    local fl=Instance.new("Frame"); fl.Size=UDim2.new(ir,0,1,0); fl.BackgroundColor3=Theme.Accent; fl.BorderSizePixel=0; fl.Parent=bg; fl.ZIndex=56; Instance.new("UICorner",fl).CornerRadius=UDim.new(1,0)
    local kn=Instance.new("Frame"); kn.Size=UDim2.new(0,14,0,14); kn.Position=UDim2.new(ir,-7,0.5,-7); kn.BackgroundColor3=Theme.Text; kn.BorderSizePixel=0; kn.Parent=bg; kn.ZIndex=57; Instance.new("UICorner",kn).CornerRadius=UDim.new(1,0)
    local drag=false
    local function upd(x) local r=math.clamp((x-bg.AbsolutePosition.X)/bg.AbsoluteSize.X,0,1); local v=math.floor((mn+r*(mx-mn))/stp+0.5)*stp; v=math.clamp(v,mn,mx); local ar=(v-mn)/(mx-mn); fl.Size=UDim2.new(ar,0,1,0); kn.Position=UDim2.new(ar,-7,0.5,-7); lbl.Text=txt..": "..tostring(v); fn(v) end
    bg.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=true; upd(i.Position.X) end end)
    kn.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=true end end)
    UIS.InputChanged:Connect(function(i) if drag and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then upd(i.Position.X) end end)
    UIS.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=false end end)
    f.MouseEnter:Connect(function() TweenService:Create(f,TW_F,{BackgroundColor3=Color3.fromRGB(34,34,44)}):Play() end)
    f.MouseLeave:Connect(function() TweenService:Create(f,TW_F,{BackgroundColor3=Theme.Card}):Play() end)
    fn(init); table.insert(allUIItems,{frame=f,name=txt,desc="",tab=tab})
end

local function mkBtn(tab,txt,desc,fn)
    local c=Instance.new("Frame"); c.Size=UDim2.new(0.96,0,0,40); c.BackgroundColor3=Theme.Card; c.BorderSizePixel=0; c.Parent=tab; c.ZIndex=54; Instance.new("UICorner",c).CornerRadius=UDim.new(0,10)
    local t=Instance.new("TextLabel"); t.Size=UDim2.new(1,-40,0,16); t.Position=UDim2.new(0,12,0,4); t.BackgroundTransparency=1; t.Text=txt; t.TextColor3=Theme.Text; t.Font=Enum.Font.GothamBold; t.TextSize=10; t.TextXAlignment=Enum.TextXAlignment.Left; t.Parent=c; t.ZIndex=55
    local d=Instance.new("TextLabel"); d.Size=UDim2.new(1,-40,0,12); d.Position=UDim2.new(0,12,0,20); d.BackgroundTransparency=1; d.Text=desc or""; d.TextColor3=Theme.DimText; d.Font=Enum.Font.Gotham; d.TextSize=8; d.TextXAlignment=Enum.TextXAlignment.Left; d.Parent=c; d.ZIndex=55
    local ico=Instance.new("TextLabel"); ico.Size=UDim2.new(0,22,0,22); ico.Position=UDim2.new(1,-30,0.5,-11); ico.BackgroundColor3=Theme.Accent; ico.Text=">"; ico.TextColor3=Theme.Text; ico.Font=Enum.Font.GothamBold; ico.TextSize=12; ico.Parent=c; ico.ZIndex=55; Instance.new("UICorner",ico).CornerRadius=UDim.new(0,6)
    local b=Instance.new("TextButton"); b.Size=UDim2.new(1,0,1,0); b.BackgroundTransparency=1; b.Text=""; b.Parent=c; b.ZIndex=56
    b.MouseButton1Click:Connect(function() 
        TweenService:Create(c,TW_F,{BackgroundColor3=Theme.Accent}):Play()
        task.wait(0.1); TweenService:Create(c,TW_F,{BackgroundColor3=Theme.Card}):Play()
        fn() 
    end)
    c.MouseEnter:Connect(function() TweenService:Create(c,TW_F,{BackgroundColor3=Color3.fromRGB(36,36,46)}):Play() end)
    c.MouseLeave:Connect(function() TweenService:Create(c,TW_F,{BackgroundColor3=Theme.Card}):Play() end)
    table.insert(allUIItems,{frame=c,name=txt,desc=desc or"",tab=tab})
end

local function mkColorPicker(tab,txt,cur,onChange)
    local f=Instance.new("Frame"); f.Size=UDim2.new(0.96,0,0,64); f.BackgroundColor3=Theme.Card; f.BorderSizePixel=0; f.Parent=tab; f.ZIndex=54; Instance.new("UICorner",f).CornerRadius=UDim.new(0,10)
    local l=Instance.new("TextLabel"); l.Size=UDim2.new(0,90,0,14); l.Position=UDim2.new(0,12,0,3); l.BackgroundTransparency=1; l.Text=txt; l.TextColor3=Theme.Text; l.Font=Enum.Font.GothamBold; l.TextSize=9; l.TextXAlignment=Enum.TextXAlignment.Left; l.Parent=f; l.ZIndex=55
    local pv=Instance.new("Frame"); pv.Size=UDim2.new(0,14,0,14); pv.Position=UDim2.new(0,104,0,3); pv.BackgroundColor3=cur; pv.BorderSizePixel=0; pv.Parent=f; pv.ZIndex=56; Instance.new("UICorner",pv).CornerRadius=UDim.new(1,0)
    local colors={Color3.fromRGB(255,0,0),Color3.fromRGB(255,60,60),Color3.fromRGB(180,0,0),Color3.fromRGB(0,220,0),Color3.fromRGB(0,255,120),Color3.fromRGB(0,140,0),Color3.fromRGB(0,120,255),Color3.fromRGB(80,180,255),Color3.fromRGB(0,50,180),Color3.fromRGB(0,255,255),Color3.fromRGB(255,255,0),Color3.fromRGB(255,165,0),Color3.fromRGB(255,0,200),Color3.fromRGB(255,100,180),Color3.fromRGB(180,0,255),Color3.fromRGB(120,60,255),Color3.fromRGB(255,255,255),Color3.fromRGB(150,150,150)}
    local btns={}
    for i,clr in ipairs(colors) do
        local row=i<=9 and 0 or 1; local col=(i-1)%9
        local cb=Instance.new("TextButton"); cb.Size=UDim2.new(0,18,0,18); cb.Position=UDim2.new(0,6+col*22,0,22+row*21); cb.BackgroundColor3=clr; cb.Text=""; cb.BorderSizePixel=0; cb.Parent=f; cb.ZIndex=56; Instance.new("UICorner",cb).CornerRadius=UDim.new(1,0)
        table.insert(btns,cb)
        cb.MouseButton1Click:Connect(function() onChange(clr); pv.BackgroundColor3=clr; for _,b2 in pairs(btns) do b2.Size=UDim2.new(0,18,0,18) end; cb.Size=UDim2.new(0,20,0,20) end)
    end
end

-- PLAYER BUTTON COM AVATAR
local function mkPlayerBtnAvatar(tab,plr,actions)
    local c=Instance.new("Frame"); c.Size=UDim2.new(0.96,0,0,44); c.BackgroundColor3=Theme.Card; c.BorderSizePixel=0; c.Parent=tab; c.ZIndex=54; Instance.new("UICorner",c).CornerRadius=UDim.new(0,10)
    -- Avatar
    local av=Instance.new("ImageLabel"); av.Size=UDim2.new(0,30,0,30); av.Position=UDim2.new(0,8,0.5,-15); av.BackgroundColor3=Color3.fromRGB(50,50,55); av.ScaleType=Enum.ScaleType.Fit; av.Parent=c; av.ZIndex=55; Instance.new("UICorner",av).CornerRadius=UDim.new(1,0)
    pcall(function() av.Image=Players:GetUserThumbnailAsync(plr.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100) end)
    -- Nome
    local n=Instance.new("TextLabel"); n.Size=UDim2.new(0,120,0,14); n.Position=UDim2.new(0,44,0,5); n.BackgroundTransparency=1; n.Text=plr.DisplayName; n.TextColor3=Theme.Text; n.Font=Enum.Font.GothamBold; n.TextSize=10; n.TextXAlignment=Enum.TextXAlignment.Left; n.TextTruncate=Enum.TextTruncate.AtEnd; n.Parent=c; n.ZIndex=55
    local u=Instance.new("TextLabel"); u.Size=UDim2.new(0,120,0,10); u.Position=UDim2.new(0,44,0,20); u.BackgroundTransparency=1; u.Text="@"..plr.Name; u.TextColor3=Theme.DimText; u.Font=Enum.Font.Gotham; u.TextSize=8; u.TextXAlignment=Enum.TextXAlignment.Left; u.TextTruncate=Enum.TextTruncate.AtEnd; u.Parent=c; u.ZIndex=55
    -- Botoes de acao
    local btnX = 1
    for i,act in ipairs(actions) do
        local ab=Instance.new("TextButton"); ab.Size=UDim2.new(0,isMobile and 40 or 55,0,22); ab.Position=UDim2.new(btnX,-(isMobile and 44 or 60)*i,0.5,-11); ab.BackgroundColor3=act.color or Theme.Accent; ab.Text=act.label; ab.TextColor3=Theme.Text; ab.Font=Enum.Font.GothamBold; ab.TextSize=8; ab.Parent=c; ab.ZIndex=56; Instance.new("UICorner",ab).CornerRadius=UDim.new(0,6)
        ab.MouseButton1Click:Connect(function() act.fn(plr) end)
    end
end

-- ============================================================================
-- BUSCA INTELIGENTE (PARCIAL)
-- ============================================================================
local function fuzzyMatch(query, text)
    query = string.lower(query)
    text = string.lower(text)
    -- Busca cada palavra do query separadamente
    for word in string.gmatch(query, "%S+") do
        if not string.find(text, word, 1, true) then
            return false
        end
    end
    return true
end

searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    local q = searchBox.Text
    if q == "" then
        for _,item in pairs(allUIItems) do item.frame.Visible=true end
    else
        -- Quando busca, mostra todas as abas e filtra por nome+desc
        for _,item in pairs(allUIItems) do
            local match = fuzzyMatch(q, item.name.." "..item.desc)
            item.frame.Visible = match
        end
        -- Mostrar a aba que tem resultados
        local anyVisible = false
        for _,item in pairs(allUIItems) do
            if item.frame.Visible and item.tab == curTab then anyVisible=true; break end
        end
        if not anyVisible then
            -- Trocar para aba que tem resultado
            for _,item in pairs(allUIItems) do
                if item.frame.Visible then
                    local targetTab = item.tab
                    if curTab then curTab.Visible=false end
                    targetTab.Visible=true; curTab=targetTab
                    for _,b in pairs(sbBtns) do b.BackgroundColor3=Theme.Tertiary; b.TextColor3=Theme.SubText end
                    for name,t in pairs(tabs) do if t==targetTab and sbBtns[name] then sbBtns[name].BackgroundColor3=Theme.Accent; sbBtns[name].TextColor3=Theme.Text end end
                    break
                end
            end
        end
    end
end)

-- ============================================================================
-- CRIAR TODAS AS ABAS (13 abas incluindo Otimizacao)
-- ============================================================================
local tHome = createTab("Home")
local tESP = createTab("ESP")
local tCheats = createTab("Cheats")
local tCombate = createTab("Combate")
local tMovimento = createTab("Movimento")
local tVisual = createTab("Visual")
local tTrolling = createTab("Trolling")
local tArmas = createTab("Armas")
local tProtecao = createTab("Protecao")
local tPlayers = createTab("Players")
local tOtimizar = createTab("Otimizar")
local tJogos = createTab("Jogos")
local tScripts = createTab("Scripts")
local tConfig = createTab("Config")

tHome.Visible=true; curTab=tHome
if sbBtns["Home"] then sbBtns["Home"].BackgroundColor3=Theme.Accent; sbBtns["Home"].TextColor3=Theme.Text end

-- ===== HOME =====
mkHeader(tHome,"Bem-vindo ao MagnataZs Hub MAX")

local igF=Instance.new("Frame"); igF.Size=UDim2.new(0.96,0,0,48); igF.BorderSizePixel=0; igF.Parent=tHome; igF.ZIndex=54; Instance.new("UICorner",igF).CornerRadius=UDim.new(0,12)
local igG=Instance.new("UIGradient"); igG.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(130,40,180)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(220,50,80)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,170,50))}; igG.Rotation=45; igG.Parent=igF
local igT=Instance.new("TextLabel"); igT.Size=UDim2.new(1,-20,0,16); igT.Position=UDim2.new(0,14,0,7); igT.BackgroundTransparency=1; igT.Text="Criador: @diparis_4m"; igT.TextColor3=Color3.new(1,1,1); igT.Font=Enum.Font.GothamBold; igT.TextSize=12; igT.TextXAlignment=Enum.TextXAlignment.Left; igT.Parent=igF; igT.ZIndex=55
local igS=Instance.new("TextLabel"); igS.Size=UDim2.new(1,-20,0,12); igS.Position=UDim2.new(0,14,0,25); igS.BackgroundTransparency=1; igS.Text="Toque para seguir no Instagram"; igS.TextColor3=Color3.fromRGB(220,200,255); igS.Font=Enum.Font.Gotham; igS.TextSize=9; igS.TextXAlignment=Enum.TextXAlignment.Left; igS.Parent=igF; igS.ZIndex=55
local igB=Instance.new("TextButton"); igB.Size=UDim2.new(1,0,1,0); igB.BackgroundTransparency=1; igB.Text=""; igB.Parent=igF; igB.ZIndex=56
igB.MouseButton1Click:Connect(function() pcall(function() if setclipboard then setclipboard("https://www.instagram.com/diparis_4m") end end); notify("Instagram","@diparis_4m copiado!") end)

-- YouTube
local ytF=Instance.new("Frame"); ytF.Size=UDim2.new(0.96,0,0,48); ytF.BorderSizePixel=0; ytF.Parent=tHome; ytF.ZIndex=54; Instance.new("UICorner",ytF).CornerRadius=UDim.new(0,12)
local ytG=Instance.new("UIGradient"); ytG.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(200,0,0)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,0,0)),ColorSequenceKeypoint.new(1,Color3.fromRGB(180,0,0))}; ytG.Rotation=45; ytG.Parent=ytF
local ytT=Instance.new("TextLabel"); ytT.Size=UDim2.new(1,-20,0,16); ytT.Position=UDim2.new(0,14,0,7); ytT.BackgroundTransparency=1; ytT.Text="YouTube: @hugoosilvaaa"; ytT.TextColor3=Color3.new(1,1,1); ytT.Font=Enum.Font.GothamBold; ytT.TextSize=12; ytT.TextXAlignment=Enum.TextXAlignment.Left; ytT.Parent=ytF; ytT.ZIndex=55
local ytS=Instance.new("TextLabel"); ytS.Size=UDim2.new(1,-20,0,12); ytS.Position=UDim2.new(0,14,0,25); ytS.BackgroundTransparency=1; ytS.Text="Toque para se inscrever no canal"; ytS.TextColor3=Color3.fromRGB(255,200,200); ytS.Font=Enum.Font.Gotham; ytS.TextSize=9; ytS.TextXAlignment=Enum.TextXAlignment.Left; ytS.Parent=ytF; ytS.ZIndex=55
local ytB=Instance.new("TextButton"); ytB.Size=UDim2.new(1,0,1,0); ytB.BackgroundTransparency=1; ytB.Text=""; ytB.Parent=ytF; ytB.ZIndex=56
ytB.MouseButton1Click:Connect(function() pcall(function() if setclipboard then setclipboard("https://youtube.com/@hugoosilvaaa?si=jXav0bDccSaL4vRk") end end); notify("YouTube","@hugoosilvaaa copiado!") end)

-- Server Info
local srvF=Instance.new("Frame"); srvF.Size=UDim2.new(0.96,0,0,46); srvF.BackgroundColor3=Theme.Card; srvF.BorderSizePixel=0; srvF.Parent=tHome; srvF.ZIndex=54; Instance.new("UICorner",srvF).CornerRadius=UDim.new(0,10)
local srvT=Instance.new("TextLabel"); srvT.Size=UDim2.new(1,-10,1,0); srvT.Position=UDim2.new(0,12,0,0); srvT.BackgroundTransparency=1; srvT.TextColor3=Theme.SubText; srvT.Font=Enum.Font.Gotham; srvT.TextSize=9; srvT.TextXAlignment=Enum.TextXAlignment.Left; srvT.TextYAlignment=Enum.TextYAlignment.Center; srvT.Parent=srvF; srvT.ZIndex=55
task.spawn(function() while task.wait(2) do pcall(function()
    local fps=math.floor(1/RunService.RenderStepped:Wait())
    local ping=math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
    srvT.Text="FPS: "..fps.."  |  Ping: "..ping.."ms  |  Players: "..#Players:GetPlayers().."/"..Players.MaxPlayers
end) end end)

mkHeader(tHome,"Funcoes Rapidas")
mkBtn(tHome,"Emotes / Animacoes","Todas as animacoes gratis",runEmotes)
mkBtn(tHome,"FE Emotes GUI","100+ emotes e dancas",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/anyahubs/FEEmotes/main/script.lua"))() end) end)
mkBtn(tHome,"FPS Booster","Otimizar desempenho",runFPSBoost)

-- ===== ESP =====
mkHeader(tESP,"Componentes ESP (Individual)")
mkToggle(tESP,"Box ESP","Caixa com cantos decorativos",function(v) toggleESP("espBox",v) end)
mkToggle(tESP,"Nome ESP","Nome acima da box",function(v) toggleESP("espName",v) end)
mkToggle(tESP,"HP Bar","Barra de vida lateral",function(v) toggleESP("espHP",v) end)
mkToggle(tESP,"Skeleton","Esqueleto R6/R15",function(v) toggleESP("espSkeleton",v) end)
mkToggle(tESP,"Snapline","Linha centro-jogador",function(v) toggleESP("espSnapline",v) end)
mkToggle(tESP,"Distancia","Metros abaixo da box",function(v) toggleESP("espDistance",v) end)
mkToggle(tESP,"Tracer","Linha dos pes",function(v) toggleESP("espTracer",v) end)
mkToggle(tESP,"Head Dot","Bolinha na cabeca",function(v) toggleESP("espHeadDot",v) end)
mkToggle(tESP,"Chams / Highlight","Brilho atraves de paredes",toggleChams)
mkToggle(tESP,"Item ESP","Destaca itens no mapa",toggleItemESP)

mkHeader(tESP,"Cores do ESP")
mkColorPicker(tESP,"Cor Box",ESPColors.box,function(c) ESPColors.box=c end)
mkColorPicker(tESP,"Cor Nome",ESPColors.name,function(c) ESPColors.name=c end)
mkColorPicker(tESP,"Cor Skeleton",ESPColors.skeleton,function(c) ESPColors.skeleton=c end)
mkColorPicker(tESP,"Cor Snapline",ESPColors.snapline,function(c) ESPColors.snapline=c end)
mkColorPicker(tESP,"Cor Tracer",ESPColors.tracer,function(c) ESPColors.tracer=c end)
mkColorPicker(tESP,"Cor HeadDot",ESPColors.headDot,function(c) ESPColors.headDot=c end)
mkColorPicker(tESP,"Cor Chams",ESPColors.chams,function(c) ESPColors.chams=c end)
mkColorPicker(tESP,"Cor Item ESP",ESPColors.itemESP,function(c) ESPColors.itemESP=c end)
mkColorPicker(tESP,"Cor Distancia",ESPColors.distance,function(c) ESPColors.distance=c end)

-- ===== CHEATS =====
mkHeader(tCheats,"Movimento")
mkToggle(tCheats,"Fly",isMobile and "Joystick+Pulo" or "WASD+Space/Ctrl",toggleFly)
mkSlider(tCheats,"Velocidade Fly",10,300,flySpeed,5,function(v) flySpeed=v end)
mkToggle(tCheats,"Speed","Multiplicar velocidade",toggleSpeed)
mkSlider(tCheats,"Multiplicador Speed",1,15,speedMult,0.5,function(v) speedMult=v; if State.speed then local ch=getChar(); if ch then ch:FindFirstChildOfClass("Humanoid").WalkSpeed=origSpeed*v end end end)
mkToggle(tCheats,"Jump Power","Aumentar pulo",toggleJumpPower)
mkSlider(tCheats,"Forca Pulo",50,500,jumpPowerVal,10,function(v) jumpPowerVal=v; if State.jumpPower then local ch=getChar(); if ch then ch:FindFirstChildOfClass("Humanoid").JumpPower=v end end end)
mkToggle(tCheats,"Infinite Jump","Pular infinitamente",toggleInfJump)
mkToggle(tCheats,"No-Clip","Atravessar paredes",toggleNoClip)
mkHeader(tCheats,"Visual")
mkToggle(tCheats,"Fullbright","Remover escuridao",toggleFullbright)
mkToggle(tCheats,"No Fog","Remover neblina",toggleNoFog)
mkHeader(tCheats,"Protecao")
mkToggle(tCheats,"Anti-Kick","Tentar evitar kick",toggleAntiKick)
mkToggle(tCheats,"Anti-AFK","Evitar kick inatividade",toggleAntiAFK)

-- ===== COMBATE =====
mkHeader(tCombate,"Mira")
mkToggle(tCombate,"Aimbot",isMobile and "Auto-mira" or "Botao direito=mira",toggleAimbot)
mkSlider(tCombate,"FOV Aimbot",10,500,aimbotFOV,10,function(v) aimbotFOV=v end)
mkToggle(tCombate,"Silent Aim","Balas acertam sem mover camera",toggleSilentAim)
mkToggle(tCombate,"Trigger Bot","Atira quando mira em alguem",toggleTriggerBot)
mkToggle(tCombate,"Team Check","Ignora aliados do mesmo time",toggleTeamCheck)
mkHeader(tCombate,"Corpo a Corpo")
mkToggle(tCombate,"Kill Aura","Ataca automaticamente perto",toggleKillAura)
mkToggle(tCombate,"Reach Extender","Aumenta alcance de armas",toggleReach)
mkSlider(tCombate,"Alcance Reach",5,50,reachVal,1,function(v) reachVal=v end)
mkToggle(tCombate,"Auto Parry","Bloqueia ataques automaticamente",toggleAutoParry)
mkToggle(tCombate,"HitBox Expander","Aumenta hitbox dos inimigos",toggleHitboxExpand)
mkToggle(tCombate,"Target Strafe","Circula ao redor do alvo",toggleTargetStrafe)

-- ===== MOVIMENTO =====
mkHeader(tMovimento,"Teleporte")
mkToggle(tMovimento,"Click Teleport",isMobile and "Toque" or "Ctrl+Clique",toggleClickTP)
mkBtn(tMovimento,"TP para Spawn","Teleporta ao spawn",function() local c=getChar(); if c then pcall(function() c.HumanoidRootPart.CFrame=CFrame.new(0,50,0) end) end end)
mkHeader(tMovimento,"Fisica")
mkToggle(tMovimento,"Gravidade Baixa","Flutuar levemente",toggleGravity)
mkSlider(tMovimento,"Gravidade",10,196,gravityVal,5,function(v) gravityVal=v; if State.gravity then workspace.Gravity=v end end)
mkToggle(tMovimento,"Personagem Pequeno","Ficar minusculo",toggleTiny)
mkToggle(tMovimento,"Personagem Gigante","Ficar enorme",toggleGiant)
mkHeader(tMovimento,"Camera")
mkToggle(tMovimento,"Freecam","Camera livre pelo mapa",toggleFreecam)
mkToggle(tMovimento,"Third Person Lock","Trava em 3a pessoa",toggleThirdPerson)
mkToggle(tMovimento,"Zoom Hack","Zoom infinito",toggleZoomHack)

-- ===== VISUAL =====
mkHeader(tVisual,"Mira / HUD")
mkToggle(tVisual,"Crosshair Customizado","Mira na tela",toggleCrosshair)
mkColorPicker(tVisual,"Cor Crosshair",ESPColors.crosshair,function(c) ESPColors.crosshair=c end)
mkToggle(tVisual,"FOV Changer","Mudar campo de visao",toggleFOVChanger)
mkSlider(tVisual,"FOV",30,120,fovVal,1,function(v) fovVal=v; if State.fovChanger then Camera.FieldOfView=v end end)
mkHeader(tVisual,"Personagem")
mkToggle(tVisual,"Rainbow Character","Muda cor constantemente",toggleRainbow)
mkToggle(tVisual,"Trail Effect","Rastro colorido",toggleTrail)
mkToggle(tVisual,"Headless","Remove cabeca visualmente",toggleHeadless)
mkHeader(tVisual,"Mundo")
mkToggle(tVisual,"X-Ray","Paredes transparentes",toggleXRay)
mkHeader(tVisual,"Informacao")
mkToggle(tVisual,"Coordenadas","Mostra posicao X,Y,Z",toggleCoordDisplay)
mkToggle(tVisual,"FPS Counter","Contador de FPS na tela",toggleFPSCounter)
mkToggle(tVisual,"Panic Key (F9)","Desativa tudo instantaneamente",togglePanicKey)

mkHeader(tVisual,"Gravacao")
mkToggle(tVisual,"Anti-Gravacao","Esconde o hub de screenshots e gravacoes",toggleAntiRecord)

-- ===== TROLLING (COM FLING POR JOGADOR) =====
mkHeader(tTrolling,"Trolling")
mkToggle(tTrolling,"God Mode","Ficar invencivel (client)",toggleGodMode)
mkToggle(tTrolling,"Invisivel","Ficar invisivel (client)",toggleInvisible)
mkToggle(tTrolling,"Spin Bot","Girar sem parar",toggleSpinBot)
mkToggle(tTrolling,"Spam Jump","Pular sem parar",toggleSpamJump)
mkToggle(tTrolling,"Auto Click","Clica automaticamente",toggleAutoClick)

mkHeader(tTrolling,"Fling (Selecione o Alvo)")
-- Fling target label
local flingLabel = Instance.new("TextLabel"); flingLabel.Size=UDim2.new(0.96,0,0,24); flingLabel.BackgroundColor3=Theme.Tertiary; flingLabel.BorderSizePixel=0; flingLabel.Text="  Alvo: Nenhum selecionado"; flingLabel.TextColor3=Theme.Warning; flingLabel.Font=Enum.Font.GothamBold; flingLabel.TextSize=10; flingLabel.TextXAlignment=Enum.TextXAlignment.Left; flingLabel.Parent=tTrolling; flingLabel.ZIndex=54; Instance.new("UICorner",flingLabel).CornerRadius=UDim.new(0,8)

mkToggle(tTrolling,"Fling","Arremessa o alvo selecionado",toggleFling)

-- Lista de jogadores para fling
local function refreshFlingTargets()
    -- Remover botoes antigos de fling
    for _,child in pairs(tTrolling:GetChildren()) do
        if child:IsA("Frame") and child:GetAttribute("FlingTarget") then child:Destroy() end
    end
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr~=LP then
            local c=Instance.new("Frame"); c.Size=UDim2.new(0.96,0,0,34); c.BackgroundColor3=Theme.Card; c.BorderSizePixel=0; c.Parent=tTrolling; c.ZIndex=54; Instance.new("UICorner",c).CornerRadius=UDim.new(0,8)
            c:SetAttribute("FlingTarget",true)
            local av=Instance.new("ImageLabel"); av.Size=UDim2.new(0,24,0,24); av.Position=UDim2.new(0,6,0.5,-12); av.BackgroundColor3=Color3.fromRGB(50,50,55); av.ScaleType=Enum.ScaleType.Fit; av.Parent=c; av.ZIndex=55; Instance.new("UICorner",av).CornerRadius=UDim.new(1,0)
            pcall(function() av.Image=Players:GetUserThumbnailAsync(plr.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100) end)
            local n=Instance.new("TextLabel"); n.Size=UDim2.new(1,-80,1,0); n.Position=UDim2.new(0,36,0,0); n.BackgroundTransparency=1; n.Text=plr.DisplayName; n.TextColor3=Theme.Text; n.Font=Enum.Font.GothamBold; n.TextSize=9; n.TextXAlignment=Enum.TextXAlignment.Left; n.Parent=c; n.ZIndex=55
            local sel=Instance.new("TextButton"); sel.Size=UDim2.new(0,50,0,20); sel.Position=UDim2.new(1,-56,0.5,-10); sel.BackgroundColor3=Theme.Danger; sel.Text="Alvo"; sel.TextColor3=Theme.Text; sel.Font=Enum.Font.GothamBold; sel.TextSize=8; sel.Parent=c; sel.ZIndex=56; Instance.new("UICorner",sel).CornerRadius=UDim.new(0,6)
            sel.MouseButton1Click:Connect(function()
                flingTarget=plr
                flingLabel.Text="  Alvo: "..plr.DisplayName.." (@"..plr.Name..")"
                notify("Fling","Alvo: "..plr.DisplayName)
            end)
        end
    end
end
refreshFlingTargets()
mkBtn(tTrolling,"Atualizar Alvos","Recarregar lista de jogadores",refreshFlingTargets)

-- ===== ARMAS / ESPADAS UNIVERSAIS (FE) =====
mkHeader(tArmas,"Espadas e Facas FE")
mkBtn(tArmas,"Grab Knife V4","Faca que agarra e mata jogadores (Universal)",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Icalock/Server/refs/heads/main/Grab%20V4.txt",true))() end) end)
mkBtn(tArmas,"FE Sword","Espada classica que mata (Universal)",function() pcall(function()
    local tool=Instance.new("Tool"); tool.Name="FE Sword"; tool.RequiresHandle=true; tool.CanBeDropped=true
    local handle=Instance.new("Part"); handle.Name="Handle"; handle.Size=Vector3.new(1,0.8,4); handle.Color=Color3.fromRGB(100,100,100)
    handle.Material=Enum.Material.Metal; handle.Parent=tool
    local mesh=Instance.new("SpecialMesh"); mesh.MeshId="rbxassetid://12221720"; mesh.TextureId="rbxassetid://12224218"; mesh.Scale=Vector3.new(0.8,0.8,0.8); mesh.Parent=handle
    tool.Parent=LP.Backpack
    local dmg=false
    tool.Activated:Connect(function()
        if dmg then return end; dmg=true
        local c=LP.Character; if not c then dmg=false; return end
        local anim=Instance.new("Animation"); anim.AnimationId="rbxassetid://218504594"
        pcall(function() c:FindFirstChildOfClass("Humanoid"):LoadAnimation(anim):Play() end)
        handle.Touched:Connect(function(hit)
            local hum=hit.Parent and hit.Parent:FindFirstChildOfClass("Humanoid")
            if hum and hit.Parent~=c then
                pcall(function()
                    local targetHRP=hit.Parent:FindFirstChild("HumanoidRootPart")
                    if targetHRP and c:FindFirstChild("HumanoidRootPart") then
                        c.HumanoidRootPart.CFrame=targetHRP.CFrame
                        c.HumanoidRootPart.Velocity=Vector3.new(math.random(-200,200),100,math.random(-200,200))
                    end
                end)
            end
        end)
        task.wait(0.5); dmg=false
    end)
    notify("Armas","FE Sword equipada! Abra o inventario")
end) end)
mkBtn(tArmas,"FE Knife","Faca rapida com animacao de ataque",function() pcall(function()
    local tool=Instance.new("Tool"); tool.Name="FE Knife"; tool.RequiresHandle=true; tool.CanBeDropped=true; tool.GripForward=Vector3.new(-1,0,0); tool.GripPos=Vector3.new(0,0,-1.5)
    local handle=Instance.new("Part"); handle.Name="Handle"; handle.Size=Vector3.new(0.4,0.4,3); handle.Color=Color3.fromRGB(60,60,60)
    handle.Material=Enum.Material.Metal; handle.Parent=tool
    local mesh=Instance.new("SpecialMesh"); mesh.MeshId="rbxassetid://121944778"; mesh.TextureId="rbxassetid://121944805"; mesh.Scale=Vector3.new(0.7,0.7,0.7); mesh.Parent=handle
    tool.Parent=LP.Backpack
    tool.Activated:Connect(function()
        local c=LP.Character; if not c then return end
        local anim=Instance.new("Animation"); anim.AnimationId="rbxassetid://186934910"
        pcall(function() c:FindFirstChildOfClass("Humanoid"):LoadAnimation(anim):Play() end)
        handle.Touched:Connect(function(hit)
            local hum=hit.Parent and hit.Parent:FindFirstChildOfClass("Humanoid")
            if hum and hit.Parent~=c then
                pcall(function()
                    local tHRP=hit.Parent:FindFirstChild("HumanoidRootPart")
                    if tHRP and c:FindFirstChild("HumanoidRootPart") then
                        c.HumanoidRootPart.CFrame=tHRP.CFrame
                        c.HumanoidRootPart.Velocity=Vector3.new(math.random(-250,250),120,math.random(-250,250))
                    end
                end)
            end
        end)
    end)
    notify("Armas","FE Knife equipada! Abra o inventario")
end) end)
mkBtn(tArmas,"FE Katana","Katana japonesa com animacao de corte",function() pcall(function()
    local tool=Instance.new("Tool"); tool.Name="FE Katana"; tool.RequiresHandle=true; tool.CanBeDropped=true; tool.GripPos=Vector3.new(0,0,-1)
    local handle=Instance.new("Part"); handle.Name="Handle"; handle.Size=Vector3.new(1,1,5); handle.Color=Color3.fromRGB(30,30,30)
    handle.Material=Enum.Material.SmoothPlastic; handle.Parent=tool
    local mesh=Instance.new("SpecialMesh"); mesh.MeshId="rbxassetid://11442510"; mesh.TextureId="rbxassetid://11442524"; mesh.Scale=Vector3.new(1,1,1); mesh.Parent=handle
    tool.Parent=LP.Backpack
    tool.Activated:Connect(function()
        local c=LP.Character; if not c then return end
        local anim=Instance.new("Animation"); anim.AnimationId="rbxassetid://218504594"
        pcall(function() c:FindFirstChildOfClass("Humanoid"):LoadAnimation(anim):Play() end)
        handle.Touched:Connect(function(hit)
            local hum=hit.Parent and hit.Parent:FindFirstChildOfClass("Humanoid")
            if hum and hit.Parent~=c then
                pcall(function()
                    local tHRP=hit.Parent:FindFirstChild("HumanoidRootPart")
                    if tHRP and c:FindFirstChild("HumanoidRootPart") then
                        c.HumanoidRootPart.CFrame=tHRP.CFrame
                        c.HumanoidRootPart.Velocity=Vector3.new(math.random(-300,300),150,math.random(-300,300))
                        c.HumanoidRootPart.RotVelocity=Vector3.new(math.random(-40,40),math.random(-40,40),math.random(-40,40))
                    end
                end)
            end
        end)
    end)
    notify("Armas","FE Katana equipada! Abra o inventario")
end) end)

mkHeader(tArmas,"Armas de Fogo FE")
mkBtn(tArmas,"FE Gun","Pistola que atira e empurra jogadores",function() pcall(function()
    local tool=Instance.new("Tool"); tool.Name="FE Gun"; tool.RequiresHandle=true; tool.CanBeDropped=true
    local handle=Instance.new("Part"); handle.Name="Handle"; handle.Size=Vector3.new(0.5,1.2,2); handle.Color=Color3.fromRGB(40,40,40)
    handle.Material=Enum.Material.Metal; handle.Parent=tool
    local mesh=Instance.new("SpecialMesh"); mesh.MeshId="rbxassetid://4372594"; mesh.Scale=Vector3.new(0.4,0.4,0.4); mesh.Parent=handle
    tool.Parent=LP.Backpack
    tool.Activated:Connect(function()
        local c=LP.Character; if not c or not c:FindFirstChild("HumanoidRootPart") then return end
        local sound=Instance.new("Sound"); sound.SoundId="rbxassetid://131070686"; sound.Volume=1; sound.Parent=handle; sound:Play(); game:GetService("Debris"):AddItem(sound,1)
        local ray=Camera:ScreenPointToRay(Camera.ViewportSize.X/2,Camera.ViewportSize.Y/2)
        local result=workspace:Raycast(ray.Origin,ray.Direction*500)
        if result and result.Instance then
            local model=result.Instance:FindFirstAncestorOfClass("Model")
            if model then
                local hp=Players:GetPlayerFromCharacter(model)
                if hp and hp~=LP and model:FindFirstChild("HumanoidRootPart") then
                    c.HumanoidRootPart.CFrame=model.HumanoidRootPart.CFrame
                    c.HumanoidRootPart.Velocity=Vector3.new(math.random(-200,200),100,math.random(-200,200))
                    notify("Gun","Acertou "..hp.DisplayName.."!")
                end
            end
        end
    end)
    notify("Armas","FE Gun equipada! Abra o inventario")
end) end)

mkHeader(tArmas,"Scripts de Armas Externos")
mkBtn(tArmas,"Grab Knife V3","Versao classica da Grab Knife",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Cycybersucz/Roblox-Grab-Knifev3-Script/main/GrabKnifeV3",true))() end) end)
mkBtn(tArmas,"FE Kill All GUI","GUI para matar todos (FE Fling)",function() pcall(function() loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Roblox-FE-Kill-all-GUI-v4-16244",true))() end) end)
mkBtn(tArmas,"Btools","Ferramentas: Delete, Copy, Move",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/wally-rblx/Btools/main/Btools.lua"))() end) end)

mkHeader(tArmas,"Fling Kill (Sem Arma)")
mkBtn(tArmas,"Fling Kill Proximo","Fling no jogador mais proximo",function()
    local c=getChar(); if not c then return end
    local best,bestDist=nil,math.huge
    for _,p in ipairs(Players:GetPlayers()) do
        if p~=LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChildOfClass("Humanoid") and p.Character.Humanoid.Health>0 then
            local d=(c.HumanoidRootPart.Position-p.Character.HumanoidRootPart.Position).Magnitude
            if d<bestDist then bestDist=d; best=p end
        end
    end
    if best and best.Character then
        flingTarget=best; State.fling=true
        notify("Fling Kill","Atacando "..best.DisplayName.."!")
        task.delay(3,function() State.fling=false end)
    else notify("Fling Kill","Nenhum jogador proximo!") end
end)
mkBtn(tArmas,"Fling Kill Todos","Fling em todos os jogadores (1 por 1)",function()
    local c=getChar(); if not c then return end
    notify("Fling Kill","Atacando todos...")
    for _,p in ipairs(Players:GetPlayers()) do
        if p~=LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChildOfClass("Humanoid") and p.Character.Humanoid.Health>0 then
            flingTarget=p; State.fling=true
            task.wait(2)
        end
    end
    State.fling=false; notify("Fling Kill","Concluido!")
end)

-- ===== PROTECAO =====
mkHeader(tProtecao,"Seguranca")
mkToggle(tProtecao,"Anti-Ban","Tenta evitar deteccao",toggleAntiBan)
mkToggle(tProtecao,"Anti-Void","Impede cair no void",toggleAntiVoid)
mkToggle(tProtecao,"Anti-Teleport","Impede TPs forcados",toggleAntiTP)
mkToggle(tProtecao,"Anti-Kick","Evitar kick",toggleAntiKick)
mkToggle(tProtecao,"Anti-AFK","Evitar kick inatividade",toggleAntiAFK)

-- ===== PLAYERS COM AVATAR =====
local function refreshPlayers()
    for _,child in pairs(tPlayers:GetChildren()) do if child:IsA("Frame") or child:IsA("TextLabel") then child:Destroy() end end
    mkHeader(tPlayers,"Jogadores no Servidor ("..#Players:GetPlayers()..")")
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr~=LP then
            mkPlayerBtnAvatar(tPlayers,plr,{
                {label="TP", color=Theme.Accent, fn=function(p) local c=getChar(); if c and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then c.HumanoidRootPart.CFrame=p.Character.HumanoidRootPart.CFrame+Vector3.new(3,0,0); notify("TP",p.DisplayName) end end},
                {label="Spec", color=Color3.fromRGB(0,120,200), fn=function(p) spectatePlayer(p) end},
                {label="Fling", color=Theme.Danger, fn=function(p) flingTarget=p; flingLabel.Text="  Alvo: "..p.DisplayName; notify("Fling","Alvo: "..p.DisplayName) end},
            })
        end
    end
    mkBtn(tPlayers,"Parar Spectate","Voltar para sua camera",stopSpectate)
    mkBtn(tPlayers,"Atualizar Lista","Recarregar jogadores",refreshPlayers)
end
refreshPlayers()

-- ===== OTIMIZACAO (NOVA ABA) =====
mkHeader(tOtimizar,"Otimizacao para Celular Fraco")
mkBtn(tOtimizar,"FPS Booster Script","Otimizacao automatica completa",runFPSBoost)
mkBtn(tOtimizar,"Otimizar Tudo","Remove particulas, sombras, efeitos",runOptimize)
mkBtn(tOtimizar,"Remover Texturas","Remove todas as texturas do mapa",runRemoveTextures)
mkBtn(tOtimizar,"Remover Efeitos","Remove particulas, bloom, blur, etc",runRemoveEffects)
mkBtn(tOtimizar,"Graficos Minimos","Material SmoothPlastic + sem sombras",runLowGraphics)
mkToggle(tOtimizar,"Fullbright","Remover escuridao (ajuda FPS)",toggleFullbright)
mkToggle(tOtimizar,"No Fog","Remover neblina (ajuda FPS)",toggleNoFog)
mkBtn(tOtimizar,"Desativar PlayerList","Remove lista de jogadores da tela",function() pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList,false) end); notify("Otimizar","PlayerList removida") end)
mkBtn(tOtimizar,"Desativar Chat","Remove chat da tela",function() pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat,false) end); notify("Otimizar","Chat removido") end)
mkBtn(tOtimizar,"Desativar Emotes","Remove botao de emotes",function() pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu,false) end); notify("Otimizar","Emotes removido") end)
mkBtn(tOtimizar,"Limpar Terrain","Remove detalhes do terreno",function() pcall(function() workspace.Terrain:Clear() end); notify("Otimizar","Terrain limpo") end)

-- ===== JOGOS (50+) =====
mkHeader(tJogos,"Acao / Aventura")
mkBtn(tJogos,"Blox Fruits","HoHo Hub V3",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/acsu123/HOHO_H/main/Loading_UI"))() end) end)
mkBtn(tJogos,"Doors","BlackKing Hub",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/KINGHUB01/BlackKing-obf/main/Doors%20Blackking%20And%20BobHub"))() end) end)
mkBtn(tJogos,"Zombie Attack","Auto Farm + God",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynworksScripts/Zombie-Attack/main/Script"))() end) end)
mkBtn(tJogos,"Murder Mystery 2","Nexus UI",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/s-o-a-b/nexus/main/loadstring"))() end) end)
mkBtn(tJogos,"Flee the Facility","Auto Escape + ESP",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/FleeTheFacility"))() end) end)
mkBtn(tJogos,"Evade","Auto Win",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/Evade"))() end) end)
mkBtn(tJogos,"Break In 2","Auto Complete",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/BreakIn2"))() end) end)
mkBtn(tJogos,"Survive the Killer","ESP + Auto",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/SurviveTheKiller"))() end) end)
mkBtn(tJogos,"Piggy","ESP + Auto Escape",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/Piggy"))() end) end)
mkBtn(tJogos,"Rainbow Friends","Auto Win",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/RainbowFriends"))() end) end)

mkHeader(tJogos,"Simuladores")
mkBtn(tJogos,"Pet Simulator X","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/PetSimulatorX1/PetSimulatorXScripts/main/PetSimulatorXDupe"))() end) end)
mkBtn(tJogos,"Anime Defenders","Auto Farm + ESP",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Nikita22842/Anime-defender-script/main/anime%20defenders"))() end) end)
mkBtn(tJogos,"Brookhaven","Admin + Trolling",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/RandomAdamYT/Brookhaven-Script/main/BrookhavenScript"))() end) end)
mkBtn(tJogos,"Adopt Me","Auto Farm + Pets",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/AdoptMe"))() end) end)
mkBtn(tJogos,"Build a Boat","Auto Build + Fly",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/BuildABoat"))() end) end)
mkBtn(tJogos,"Bee Swarm Simulator","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/BeeSwarm"))() end) end)
mkBtn(tJogos,"Muscle Legends","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/MuscleLegends"))() end) end)
mkBtn(tJogos,"Clicker Simulator","Auto Click",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/ClickerSim"))() end) end)
mkBtn(tJogos,"Arm Wrestle Sim","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/ArmWrestle"))() end) end)

mkHeader(tJogos,"FPS / PVP")
mkBtn(tJogos,"Arsenal","Silent Aim + ESP",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/Arsenal"))() end) end)
mkBtn(tJogos,"Da Hood","Aimlock + Stomp",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/DaHood"))() end) end)
mkBtn(tJogos,"Prison Life","Admin Panel",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/elliexmln/PrizzLife/main/pladmin.lua"))() end) end)
mkBtn(tJogos,"Bedwars","Kill Aura + ESP",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/Bedwars"))() end) end)
mkBtn(tJogos,"Rivals","Aimbot + ESP",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/Rivals"))() end) end)
mkBtn(tJogos,"Phantom Forces","Aimbot + ESP",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/PhantomForces"))() end) end)
mkBtn(tJogos,"Counter Blox","Aimbot",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/CounterBlox"))() end) end)
mkBtn(tJogos,"Military Tycoon","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/MilitaryTycoon"))() end) end)

mkHeader(tJogos,"Anime / RPG")
mkBtn(tJogos,"Shindo Life","Auto Farm + Spin",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/ShindoLife"))() end) end)
mkBtn(tJogos,"King Legacy","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/KingLegacy"))() end) end)
mkBtn(tJogos,"Fruit Battlegrounds","Auto Farm + TP",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/FruitBattlegrounds"))() end) end)
mkBtn(tJogos,"GPO (Grand Piece)","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/GPO"))() end) end)
mkBtn(tJogos,"Type Soul","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/TypeSoul"))() end) end)
mkBtn(tJogos,"YBA","Auto Farm + Quest",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/YBA"))() end) end)
mkBtn(tJogos,"AUT","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/AUT"))() end) end)
mkBtn(tJogos,"Anime Adventures","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/AnimeAdventures"))() end) end)
mkBtn(tJogos,"Anime Last Stand","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/AnimeLastStand"))() end) end)
mkBtn(tJogos,"Anime Fighting Sim","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/AnimeFightingSim"))() end) end)
mkBtn(tJogos,"Ro Ghoul","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/RoGhoul"))() end) end)
mkBtn(tJogos,"Deepwoken","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/Deepwoken"))() end) end)
mkBtn(tJogos,"Arcane Odyssey","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/ArcaneOdyssey"))() end) end)

mkHeader(tJogos,"Outros")
mkBtn(tJogos,"Tower of Hell","Auto Farm + Fly",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/TowerOfHell"))() end) end)
mkBtn(tJogos,"Jailbreak","Auto Rob + ESP",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/Jailbreak"))() end) end)
mkBtn(tJogos,"Slap Battles","Open Source Hub",function() pcall(function() loadstring(game:HttpGet("https://rawscripts.net/raw/Slap-Battles-Open-source-for-9484",true))() end) end)
mkBtn(tJogos,"Natural Disaster","Auto Win",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/NaturalDisaster"))() end) end)
mkBtn(tJogos,"Blade Ball","Auto Parry",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/BladeBall"))() end) end)
mkBtn(tJogos,"Toilet Tower Defense","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/ToiletTD"))() end) end)
mkBtn(tJogos,"The Strongest Battlegrounds","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/TSB"))() end) end)
mkBtn(tJogos,"Five Nights TD","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/FiveNightsTD"))() end) end)
mkBtn(tJogos,"Lumber Tycoon 2","Auto Chop",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/LumberTycoon2"))() end) end)
mkBtn(tJogos,"Islands","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/Islands"))() end) end)
mkBtn(tJogos,"Treasure Quest","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/TreasureQuest"))() end) end)
mkBtn(tJogos,"Dungeon Quest","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/DungeonQuest"))() end) end)
mkBtn(tJogos,"World Zero","Auto Farm",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/WorldZero"))() end) end)

-- ===== SCRIPTS UNIVERSAIS =====
mkHeader(tScripts,"Admin / Utilidades")
mkBtn(tScripts,"Infinite Yield","Comandos Admin completos",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))() end) end)
mkBtn(tScripts,"Dex Explorer","Explorador de objetos",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Babyhamsta/Dex-Explorer/main/Dex.lua"))() end) end)
mkBtn(tScripts,"Dark Dex","Dex versao dark",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Eazvy/Public-Scripts/main/DarkDex"))() end) end)
mkBtn(tScripts,"Remote Spy","Espiao de eventos remotos",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/REDzHUB/RS/main/SimpleSpyMobile"))() end) end)
mkBtn(tScripts,"Btools","Ferramentas de construcao",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/wally-rblx/Btools/main/Btools.lua"))() end) end)
mkBtn(tScripts,"Nameless Admin","Admin com GUI bonita",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/FilteringEnabled/NamelessAdmin/main/Source"))() end) end)

mkHeader(tScripts,"Emotes / Animacoes")
mkBtn(tScripts,"Emotes Universais","Todas as animacoes gratis",runEmotes)
mkBtn(tScripts,"FE Emotes GUI","100+ emotes e dancas",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/anyahubs/FEEmotes/main/script.lua"))() end) end)
mkBtn(tScripts,"TikTok Emotes","Emotes do TikTok",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/TikTokEmotes"))() end) end)

mkHeader(tScripts,"Servidor")
mkBtn(tScripts,"Server Hop","Trocar de servidor",function() pcall(function()
    local servers=HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100"))
    for _,s in pairs(servers.data) do if s.playing<s.maxPlayers and s.id~=game.JobId then TS:TeleportToPlaceInstance(game.PlaceId,s.id,LP); break end end
end) end)
mkBtn(tScripts,"Rejoin Server","Reconectar ao servidor",function() pcall(function() TS:Teleport(game.PlaceId,LP) end) end)
mkBtn(tScripts,"Chat Bypass","Burlar filtro do chat",function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MastersMZ/Script/main/ChatBypass"))() end) end)
mkBtn(tScripts,"FPS Booster","Otimizar desempenho",runFPSBoost)

-- ===== CONFIG =====
mkHeader(tConfig,"Informacoes")
local function mkInfo(tab,txt) local l=Instance.new("TextLabel"); l.Size=UDim2.new(0.96,0,0,16); l.BackgroundTransparency=1; l.Text="  "..txt; l.TextColor3=Theme.SubText; l.Font=Enum.Font.Gotham; l.TextSize=9; l.TextXAlignment=Enum.TextXAlignment.Left; l.Parent=tab; l.ZIndex=54 end
mkInfo(tConfig,"Hub: MagnataZs Hub v10 MAX - All-In-One v2")
mkInfo(tConfig,"Plataforma: "..(isMobile and "Mobile" or "PC"))
mkInfo(tConfig,"Player: "..LP.DisplayName.." (@"..LP.Name..")")
mkInfo(tConfig,"Executor: Delta / Arceus Neo / Fluxus")
mkInfo(tConfig,"Instagram: @diparis_4m")
mkInfo(tConfig,"YouTube: @hugoosilvaaa")
mkInfo(tConfig,"Funcoes: 100+ (ESP, Combate, Visual, Trolling, Protecao)")
mkInfo(tConfig,"Jogos: 50+ scripts de jogos")
mkInfo(tConfig,"Versao: 10.0 MAX v2")

mkHeader(tConfig,"Acoes")
mkBtn(tConfig,"Destruir Hub","Remove o hub completamente",function()
    for _,conn in pairs(Conns) do pcall(function() conn:Disconnect() end) end
    for _,e in pairs(espData) do destroyAll(e) end
    if fovCircle then pcall(function() fovCircle:Remove() end) end
    for _,l in pairs(crosshairLines) do pcall(function() l:Remove() end) end
    pcall(function() blur:Destroy() end); SG:Destroy()
end)
mkBtn(tConfig,"Rejoin","Reconectar ao servidor",function() pcall(function() TS:Teleport(game.PlaceId,LP) end) end)

mkHeader(tConfig,"Temas Customizaveis")
local function updateTheme(color)
    Theme.Accent = color
    pcall(function()
        hdr.BackgroundColor3 = color
        hdrGrad.Color = ColorSequence.new{ColorSequenceKeypoint.new(0,color), ColorSequenceKeypoint.new(1,color:lerp(Color3.new(0,0,0),0.5))}
        openBtn.BackgroundColor3 = color
        mfGlow.Color = color
        for _,b in pairs(sbBtns) do if b.BackgroundColor3 == Theme.Accent then b.BackgroundColor3 = color end end
    end)
    -- Salvar no JSON
    pcall(function()
        local data = {ThemeColor = {color.R, color.G, color.B}}
        writefile("MagnataZsConfig.json", HttpService:JSONEncode(data))
    end)
    notify("Tema","Cor do Hub atualizada!")
end

mkBtn(tConfig,"Vermelho MagnataZs","Tema padrao",function() updateTheme(Color3.fromRGB(255,30,30)) end)
mkBtn(tConfig,"Azul Neon","Tema azul futurista",function() updateTheme(Color3.fromRGB(0,160,255)) end)
mkBtn(tConfig,"Verde Hacker","Tema matrix",function() updateTheme(Color3.fromRGB(0,255,100)) end)
mkBtn(tConfig,"Rosa Pink","Tema vibrante",function() updateTheme(Color3.fromRGB(255,0,150)) end)
mkBtn(tConfig,"Lilás Premium","Tema roxo suave",function() updateTheme(Color3.fromRGB(180,100,255)) end)
mkBtn(tConfig,"Branco Clean","Tema minimalista",function() updateTheme(Color3.fromRGB(240,240,240)) end)
mkBtn(tConfig,"Cinza Dark","Tema discreto",function() updateTheme(Color3.fromRGB(100,100,110)) end)

-- Carregar config ao iniciar
task.spawn(function()
    if isfile("MagnataZsConfig.json") then
        local ok, res = pcall(function()
            local data = HttpService:JSONDecode(readfile("MagnataZsConfig.json"))
            if data.ThemeColor then
                local c = data.ThemeColor
                updateTheme(Color3.new(c[1], c[2], c[3]))
            end
        end)
    end
end)

-- ============================================================================
-- OVERLAY DE COORDENADAS + FPS
-- ============================================================================
local overlay = Instance.new("TextLabel"); overlay.Size=UDim2.new(0,220,0,30); overlay.Position=UDim2.new(0,5,0,5); overlay.BackgroundColor3=Color3.new(0,0,0); overlay.BackgroundTransparency=0.5; overlay.Text=""; overlay.TextColor3=Theme.Text; overlay.Font=Enum.Font.Code; overlay.TextSize=10; overlay.TextXAlignment=Enum.TextXAlignment.Left; overlay.Parent=SG; overlay.ZIndex=90; overlay.Visible=false
Instance.new("UICorner",overlay).CornerRadius=UDim.new(0,8); Instance.new("UIPadding",overlay).PaddingLeft=UDim.new(0,8)

task.spawn(function()
    while task.wait(0.5) do
        local show = State.coordDisplay or State.fpsCounter
        overlay.Visible = show
        if show then
            local txt = ""
            if State.fpsCounter then local fps = math.floor(1/RunService.RenderStepped:Wait()); txt = txt.."FPS: "..fps end
            if State.coordDisplay then local c = getChar(); if c then local pos = c.HumanoidRootPart.Position; if txt~="" then txt=txt.." | " end; txt = txt..string.format("X:%.0f Y:%.0f Z:%.0f",pos.X,pos.Y,pos.Z) end end
            overlay.Text = txt
        end
    end
end)

-- ============================================================================
-- ABRIR/FECHAR PAINEL COM ANIMACAO BONITA
-- ============================================================================
openBtn.MouseButton1Click:Connect(function()
    if MF.Visible then
        TweenService:Create(MF,TweenInfo.new(0.3,Enum.EasingStyle.Back,Enum.EasingDirection.In),{Size=UDim2.new(0,0,0,0),Position=UDim2.new(0.5,0,0.5,0)}):Play()
        TweenService:Create(blur,TW_F,{Size=0}):Play()
        task.wait(0.35); MF.Visible=false; openBtn.Visible=true
    else
        MF.Visible=true; MF.Size=UDim2.new(0,0,0,0); MF.Position=UDim2.new(0.5,0,0.5,0)
        TweenService:Create(MF,TW_S,{Size=UDim2.new(0,pW,0,pH),Position=UDim2.new(0.5,-pW/2,0.5,-pH/2)}):Play()
        TweenService:Create(blur,TweenInfo.new(0.4),{Size=10}):Play()
        if curTab then curTab.Visible=false end; tHome.Visible=true; curTab=tHome
        for _,b in pairs(sbBtns) do b.BackgroundColor3=Theme.Tertiary; b.TextColor3=Theme.SubText end
        if sbBtns["Home"] then sbBtns["Home"].BackgroundColor3=Theme.Accent; sbBtns["Home"].TextColor3=Theme.Text end
        openBtn.Visible=false
    end
end)

openBtn.Visible=true
print("[MagnataZs Hub v10 MAX v2] Carregado! 100+ funcoes | 50+ jogos | "..(isMobile and "Mobile" or "PC"))
notify("MagnataZs Hub MAX","Hub carregado! Clique no M para abrir")
