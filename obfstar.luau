local discord = "https://discord.gg/BCN2Fk44zU"
local SOURCE_FILE = "CalamityPremiumSource.luau"
-- Override display names here, e.g. ["Visuals"] = "View". Profile keys stay unchanged.
local BUTTON_NAMES = {}
local function captionFor(name)
    return BUTTON_NAMES[name] or name
end
local input = game:GetService("UserInputService")
local tweens = game:GetService("TweenService")
local gui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local old = gui:FindFirstChild("CalamityMenu")
if old then old:Destroy() end
local rgb, dim, xy = Color3.fromRGB, UDim2.fromOffset, UDim2.new
local theme = {Background=rgb(18,18,21), Secondary=rgb(132,216,171), Font=Enum.Font.Code}
local white, dark = rgb(238,238,242), rgb(8,8,10)
local function make(class,parent,props)
    local obj = Instance.new(class)
    for k,v in pairs(props) do obj[k]=v end
    obj.Parent=parent
    return obj
end
local root=make("ScreenGui",gui,{Name="CalamityMenu",ResetOnSpawn=false,DisplayOrder=80,
    ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
local function tween(o,props,time)
    tweens:Create(o,TweenInfo.new(time or .13,Enum.EasingStyle.Quad),props):Play()
end
local paints={}
local function bind(fn)
    table.insert(paints,fn)
    fn()
end
local function refresh()
    for _,fn in ipairs(paints) do fn() end
end
local function frame(p,size,pos,color)
    return make("Frame",p,{Size=size,Position=pos or dim(0,0),BorderSizePixel=0,
        BackgroundColor3=color or dark,BackgroundTransparency=color and 0 or 1})
end
local function label(p,str,size,pos,button)
    local o=make(button and "TextButton" or "TextLabel",p,{Text=str,Size=size,Position=pos or dim(0,0),
        TextColor3=white,TextSize=15,BackgroundTransparency=1,BorderSizePixel=0,
        TextTruncate=Enum.TextTruncate.AtEnd,TextStrokeTransparency=.55})
    bind(function() o.Font=theme.Font end)
    if button then
        o.AutoButtonColor=false
        local scale=make("UIScale",o,{Scale=1})
        o.MouseEnter:Connect(function() tween(scale,{Scale=1.012}) tween(o,{TextColor3=Color3.new(1,1,1)}) end)
        o.MouseLeave:Connect(function() tween(scale,{Scale=1}) refresh() end)
        o.Activated:Connect(function()
            local ring=frame(o,xy(1,0,1,0),xy(.5,0,.5,0))
            ring.AnchorPoint=Vector2.new(.5,.5)
            local stroke=make("UIStroke",ring,{Color=theme.Secondary})
            tween(ring,{Size=xy(1.2,0,1.2,0)},.23)
            tween(stroke,{Transparency=1},.23)
            game:GetService("Debris"):AddItem(ring,.25)
        end)
    end
    return o
end
local function bevel(o)
    o.BackgroundTransparency=0
    o.BackgroundColor3=rgb(65,65,70)
    make("UIStroke",o,{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=dark})
    make("UIGradient",o,{Rotation=90,Color=ColorSequence.new(Color3.new(1,1,1),rgb(163,163,170))})
end
local function stack(p,gap)
    make("UIListLayout",p,{Padding=UDim.new(0,gap),SortOrder=Enum.SortOrder.LayoutOrder})
    p.AutomaticSize=Enum.AutomaticSize.Y
end
local window=frame(root,dim(566,574),xy(.5,0,.5,0),dark)
window.AnchorPoint=Vector2.new(.5,.5)
local scale=make("UIScale",window,{Scale=1})
local function fit()
    local s=root.AbsoluteSize
    scale.Scale=math.clamp(math.min((s.X-12)/566,(s.Y-12)/574),0.1,1)
    window.Position=xy(.5,0,.5,0)
end
root:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
fit()
local title=label(window,"  Starlink Suite | Calamity",dim(536,30))
title.TextXAlignment=Enum.TextXAlignment.Left
title.TextSize=18
title.Active=true
do
    local minimize = label(window, "×", dim(30, 30), dim(536, 0), true)
    minimize.Name = "Minimize"
    minimize.TextSize = 18
    minimize.Activated:Connect(function()
        window.Visible = false
    end)
end
local line=frame(window,dim(566,1),dim(0,30),dark)
bind(function() window.BackgroundColor3=theme.Background line.BackgroundColor3=theme.Secondary end)
local drag, move
local function track(obj,fn)
    obj.Active=true
    obj.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
            drag=i
            move=fn(i.Position)
            move(i.Position)
        end
    end)
end
track(title,function(start)
    local origin=window.AbsolutePosition+window.AbsoluteSize/2
    return function(pt)
        local center=origin+Vector2.new(pt.X-start.X,pt.Y-start.Y)
        local margin=window.AbsoluteSize/2
        local limit=root.AbsoluteSize-margin
        window.Position=dim(math.clamp(center.X,margin.X,limit.X),math.clamp(center.Y,margin.Y,limit.Y))
    end
end)
local connections={
    input.InputChanged:Connect(function(i)
        if drag and (i==drag or (drag.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement)) then move(i.Position) end
    end),
    input.InputEnded:Connect(function(i) if i==drag then drag=nil move=nil end end),
    input.InputBegan:Connect(function(i,handled)
        if not handled and not input:GetFocusedTextBox() and i.KeyCode==Enum.KeyCode.RightShift then window.Visible=not window.Visible end
    end)
}
root.Destroying:Connect(function() for _,c in ipairs(connections) do c:Disconnect() end end)
local tabs,active={},nil
local function selectTab(tab)
    if active==tab then return end
    active=tab
    for _,t in ipairs(tabs) do t.group.Visible=t==active end
    tab.group.GroupTransparency=1
    tween(tab.group,{GroupTransparency=0},.5)
    refresh()
end
local function addTab(name,width)
    local x=4
    for _,t in ipairs(tabs) do x+=t.width end
    local b=label(window,captionFor(name),dim(width,29),dim(x,31),true)
    b.BackgroundColor3=white
    b.MouseEnter:Connect(function() tween(b,{BackgroundTransparency=.93}) end)
    b.MouseLeave:Connect(function() tween(b,{BackgroundTransparency=1}) end)
    local bar=frame(b,xy(1,-6,0,1),dim(3,28),dark)
    local group=make("CanvasGroup",window,{Size=dim(558,507),Position=dim(4,63),BackgroundTransparency=1,Visible=false})
    local page=make("ScrollingFrame",group,{Size=dim(558,507),BackgroundColor3=dark,
        BackgroundTransparency=.48,BorderSizePixel=0,CanvasSize=dim(0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,
        ScrollBarThickness=3,ScrollingDirection=Enum.ScrollingDirection.Y})
    local tab={group=group,page=page,width=width,button=b}
    table.insert(tabs,tab)
    for i=1,2 do
        tab[i]=frame(page,dim(262,0),dim(11+(i-1)*272,15))
        stack(tab[i],18)
        make("UIPadding",tab[i],{PaddingBottom=UDim.new(0,14)})
    end
    bind(function()
        bar.Visible=active==tab
        bar.BackgroundColor3=theme.Secondary
        b.TextColor3=active==tab and theme.Secondary or white
        page.ScrollBarImageColor3=theme.Secondary
    end)
    b.Activated:Connect(function() selectTab(tab) end)
    return tab
end
local function section(tab,column,name)
    local panel=frame(tab[column],dim(262,0),nil,dark)
    panel.AutomaticSize=Enum.AutomaticSize.Y
    make("UIStroke",panel,{Color=dark})
    local stripe=frame(panel,dim(262,1),nil,dark)
    local caption=label(panel," "..name.." ",dim(0,18),dim(12,-9))
    if name == "Auto Mission (Jujutsu Sorcerers Only)" then caption.TextSize = 11 end
    caption.AutomaticSize=Enum.AutomaticSize.X
    caption.TextTruncate=Enum.TextTruncate.None
    caption.BackgroundTransparency=0
    bind(function()
        panel.BackgroundColor3=theme.Background:Lerp(white,.065)
        caption.BackgroundColor3=panel.BackgroundColor3
        stripe.BackgroundColor3=theme.Secondary
    end)
    local body=frame(panel,dim(242,0),dim(10,16))
    stack(body,6)
    make("UIPadding",body,{PaddingBottom=UDim.new(0,10)})
    return body
end
local function note(p,str)
    local o=label(p,str,dim(242,19))
    o.TextXAlignment=Enum.TextXAlignment.Left
    o.TextWrapped=true
    o.TextTruncate=Enum.TextTruncate.None
    o.AutomaticSize=Enum.AutomaticSize.Y
    return o
end
local function button(p,name,callback)
    local b=label(p,captionFor(name),dim(242,23),nil,true)
    bevel(b)
    bind(function()
        b.BackgroundColor3=rgb(55,55,60):Lerp(theme.Button or theme.Secondary,.17)
        b.TextColor3=white
    end)
    b.Activated:Connect(function() callback(b) end)
    return b
end
local controls={}
local sessionInfo = {started = os.clock(), startup = "Default"}
local function inputBox(panel, hint)
    local box = make("TextBox", panel, {
        Size = dim(242, 26), Text = "", PlaceholderText = hint, ClearTextOnFocus = false,
        TextSize = 15, TextColor3 = white, PlaceholderColor3 = rgb(183,185,190),
    })
    bevel(box)
    bind(function() box.Font = theme.Font end)
    return box
end
local applyingProfile = false
local function toggle(p,name,value,callback)
    local b=label(p,"   "..captionFor(name),dim(242,19),nil,true)
    b.TextXAlignment=Enum.TextXAlignment.Left
    local box=frame(b,dim(13,13),dim(1,3))
    bevel(box)
    local mark=frame(box,dim(9,9),dim(2,2),dark)
    bind(function() mark.BackgroundColor3=theme.Button or theme.Secondary mark.Visible=value end)
    local function set(v)
        value=v
        mark.Visible=v
        callback(v)
    end
    controls[name]={get=function() return value end,set=set,valid=function(v) return type(v)=="boolean" end}
    b.Activated:Connect(function() set(not value) end)
    return b
end
local function slider(p,name,low,high,value,callback,unit,readValue,formatValue)
    local trackBar=frame(p,dim(242,20))
    bevel(trackBar)
    local fill=frame(trackBar,xy((value-low)/(high-low),0,1,0),nil,dark)
    bevel(fill)
    fill.UIStroke.Enabled=false
    bind(function() fill.BackgroundColor3=theme.Slider or theme.Secondary end)
    local function sliderCaption(v)
        local shown = formatValue and formatValue(v) or v
        return name .. "  " .. tostring(shown) .. (unit or "")
    end
    local text = label(trackBar, sliderCaption(value), dim(242,20))
    text.ZIndex = fill.ZIndex + 1
    if not readValue then
        controls[name]={get=function() return value end,
            valid=function(v) return type(v)=="number" and v>=low and v<=high and v%1==0 end,
            set=function(v)
                value=v
                text.Text = sliderCaption(value)
                tween(fill,{Size=xy((v-low)/(high-low),0,1,0)},.07)
                callback(v)
            end}
    end
    if readValue then bind(function()
        value=readValue()
        text.Text = sliderCaption(value)
        fill.Size=xy((value-low)/(high-low),0,1,0)
    end) end
    track(trackBar,function()
        return function(pt)
            local ratio=math.clamp((pt.X-trackBar.AbsolutePosition.X)/trackBar.AbsoluteSize.X,0,1)
            local nextValue=math.round(low+(high-low)*ratio)
            if value==nextValue then return end
            value=nextValue
            tween(fill,{Size=xy((value-low)/(high-low),0,1,0)},.07)
            text.Text = sliderCaption(value)
            callback(value)
        end
    end)
    return trackBar
end
local function fold(p,name)
    local b=button(p,name,function() end)
    local body=frame(p,dim(242,0))
    stack(body,4)
    body.Visible=false
    local arrow=label(b,"+",dim(20,22),dim(220,0))
    b.Activated:Connect(function() body.Visible=not body.Visible arrow.Text=body.Visible and "-" or "+" end)
    return b,body,arrow
end
local function dropdown(p,name,choices,value,callback)
    local b,body,arrow=fold(p,name)
    b.Text=captionFor(name).."  "..value
    local function set(v)
        value=v
        b.Text=captionFor(name).."  "..v
        body.Visible=false
        arrow.Text="+"
        callback(v)
    end
    controls[name]={get=function() return value end,set=set,valid=function(v) return table.find(choices,v)~=nil end}
    for _,choice in ipairs(choices) do
        button(body,choice,function() set(choice) end)
    end
    return b
end
local function colorPicker(p,key)
    local b,body=fold(p,key)
    local swatch=frame(b,dim(25,13),dim(6,5),dark)
    local function current() return theme[key] or theme.Secondary end
    bind(function() swatch.BackgroundColor3=current() end)
    for index,channel in ipairs({"Red","Green","Blue"}) do
        local c=current()
        slider(body,channel,0,255,math.round(({c.R,c.G,c.B})[index]*255),function(v)
            local oldColor=current()
            local channels={oldColor.R,oldColor.G,oldColor.B}
            channels[index]=v/255
            theme[key]=Color3.new(table.unpack(channels))
            refresh()
        end,nil,function()
            local col=current()
            return math.round(({col.R,col.G,col.B})[index]*255)
        end)
    end
    if key=="Button" or key=="Slider" then
        button(body,"Use secondary",function() theme[key]=nil refresh() end)
    end
end

-- Add controls here. Each callback receives the selected value.
local home=addTab("Home",59)
local combat=addTab("Combat",74)
local visuals=addTab("Visuals",83)
local teleports=addTab("Teleports",99)
local farms=addTab("Farm",99)
local config=addTab("Configuration",144)
local community=section(home,1,"Community")
note(community,discord~="" and discord or "Discord invite pending")
local function copyButton(p,name,configuredText)
    button(p,name,function(b)
        -- Potassium clipboard and workspace access.
        local value = configuredText
        if value == nil then
            local found, source = pcall(readfile, SOURCE_FILE)
            value = found and source or ""
        end
        local ok=value~="" and type(setclipboard)=="function" and pcall(setclipboard,value)
        b.Text=ok and "Copied" or (value=="" and "Not configured" or "Clipboard unavailable")
        task.delay(1.5,function() if b.Parent then b.Text=captionFor(name) end end)
    end)
end
if discord ~= "" then
    copyButton(community,"Copy Discord invite",discord)
end
note(community,"Owner: yinq7")
note(community,"Join discord for support and paid access")
local session=section(home,2,"Session")
dropdown(session, "Life mode", {"Infinite lives", "Permadeath"}, "Infinite lives", function(mode)
    if not applyingProfile then sessionInfo.applyLifeMode(mode) end
end)
note(session,"Right Shift  /  Show or hide")
local actions = section(config,2,"Session")
toggle(actions, "Active features", false, function(v) sessionInfo.show = v end)
copyButton(actions,"Copy script")
button(actions,"Unload",function() root:Destroy() end)
local editor=section(config,1,"Config editor")
local palette=section(config,2,"Colors")
for _,key in ipairs({"Background","Secondary","Button","Slider"}) do colorPicker(palette,key) end
local typeface=section(config,2,"Typography")
dropdown(typeface,"Font",{"Code","Gotham","RobotoMono","SourceSans"},"Code",function(v)
    theme.Font=Enum.Font[v]
    refresh()
end)
local players=game:GetService("Players")
local localPlayer=players.LocalPlayer
local enabled={}
local http = game:GetService("HttpService")
local folder = "CalamityConfigs"
-- Potassium file operations are confined to the local configuration directory.
local function writeChecked(file, text)
    writefile(file, text)
    assert(readfile(file) == text)
end
local function validName(name)
    return type(name) == "string" and #name >= 1 and #name <= 20
        and name:match("^[%w_%-][%w_ %-]*$") and name:sub(-1) ~= " "
end

do
    local elapsed = note(session, "")
    local location = note(session, "")
    local startup = note(session, "")
    local function areaName()
        for _, object in ipairs({localPlayer, localPlayer.Character}) do
            for _, key in ipairs({"Area", "Region"}) do
                local value = object:GetAttribute(key)
                if type(value) == "string" and value:match("%S") and value ~= "None" then
                    return value
                end
            end
        end
        return "Unknown"
    end
    function sessionInfo.update()
        local seconds = math.floor(os.clock() - sessionInfo.started)
        elapsed.Text = string.format("Session  /  %02d:%02d:%02d", math.floor(seconds/3600), math.floor(seconds/60)%60, seconds%60)
        location.Text = "Area  /  " .. areaName()
        startup.Text = "Startup  /  " .. sessionInfo.startup
    end
end

local bossLocations, bossNames = {}, {}
local travelSettings=section(teleports,1,"Tween")
local useTween,duration,currentTrip=true,3,nil
local function cancelTrip()
    local trip=currentTrip
    currentTrip=nil
    if trip then trip:Cancel() end
end
root.Destroying:Connect(cancelTrip)
table.insert(connections,localPlayer.CharacterRemoving:Connect(cancelTrip))
toggle(travelSettings,"Enable tween",useTween,function(on)
    useTween=on
    if not on then cancelTrip() end
end)
slider(travelSettings,"Duration",1,30,duration,function(seconds)
    duration=seconds
end," s")
local tweenStyle = "Linear"
dropdown(travelSettings, "Style", {"Linear","Sine","Quad","Cubic","Quart","Quint","Exponential","Circular","Back","Bounce","Elastic"}, tweenStyle, function(v)
    tweenStyle = v
end)
local movementPanel = section(combat, 1, "Movement")
local retreatPanel = movementPanel
local recovery = {enabled = false, health = 45, warning = false}
do
    local alert = label(root, "", dim(244, 32), xy(.5, -122, .12, 0))
    alert.Name = "ReturnWarning"
    alert.BackgroundTransparency = 0
    alert.ZIndex = 6
    alert.Visible = false
    local border = make("UIStroke", alert, {ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
    bind(function()
        alert.BackgroundColor3 = theme.Background
        border.Color = theme.Secondary
        alert.TextColor3 = theme.Secondary
    end)
    local cue = make("Sound", root, {SoundId = "rbxasset://sounds/electronicpingshort.wav", Volume = 0.18})
    function recovery.warn(state, remaining)
        alert.Visible = recovery.warning and state ~= nil and remaining > 0 and remaining <= 3
        if not alert.Visible then
            if cue.IsPlaying then cue:Stop() end
            return
        end
        alert.Text = "Pause timer  " .. math.ceil(remaining) .. " s"
        if not state.warned then
            state.warned = true
            cue:Play()
        end
    end
end
local retreatEnabled,threshold,holdTime=false,25,10
local retreat,tracked,armed=nil,nil,true
function recovery.release(state)
    if not state or not state.flags then return end
    for item, original in pairs(state.flags) do
        if item.Parent then item.CanCollide = original end
    end
    state.flags = nil
end
function recovery.fly(state, now, returning)
    local part = state.part
    if state.interrupted then return returning end
    if not state.origin then
        state.origin, state.height, state.last = part.CFrame, 0, now
        state.flags, state.corrections = {}, 0
    end
    local dt = math.clamp(now - state.last, 0, 0.1)
    state.last = now
    local deviation = (part.Position - (state.origin.Position + Vector3.yAxis * state.height)).Magnitude
    state.corrections = deviation > 12 and state.corrections + 1 or 0
    if not part.Parent or part.Anchored or state.corrections >= 3 then
        state.interrupted = true
        recovery.release(state)
        return returning
    end
    for item, original in pairs(state.flags) do
        if not item:IsDescendantOf(part.Parent) then
            if item.Parent then item.CanCollide = original end
            state.flags[item] = nil
        end
    end
    for _, item in ipairs(part.Parent:GetDescendants()) do
        if item:IsA("BasePart") then
            if state.flags[item] == nil then state.flags[item] = item.CanCollide end
            if item.CanCollide then item.CanCollide = false end
        end
    end
    state.height = math.clamp(state.height + dt * (returning and -60 or 40), 0, 200)
    part.AssemblyLinearVelocity = Vector3.zero
    part.AssemblyAngularVelocity = Vector3.zero
    part.CFrame = state.origin + Vector3.yAxis * state.height
    return returning and state.height == 0
end
local function finishRetreat()
    recovery.release(retreat)
    retreat=nil
    recovery.warn(nil, 0)
end
button(retreatPanel, "Return now", function()
    if retreat then retreat.returnNow = true end
end)
local retreatStatus = note(retreatPanel, "Off")
toggle(retreatPanel,"Retreat on low health",false,function(on)
    retreatEnabled=on
    if not on then
        if retreat then retreat.returnNow = true end
        armed = true
    end
end)
slider(retreatPanel,"Health threshold",1,100,threshold,function(v) threshold=v end,"%")
slider(retreatPanel,"Stay time",1,300,holdTime,function(v) holdTime=v end," s")
toggle(retreatPanel, "Recovery threshold", false, function(v) recovery.enabled = v end)
slider(retreatPanel, "Rearm health", 1, 100, 45, function(v) recovery.health = v end, "%")
toggle(retreatPanel, "Return warning", false, function(v)
    recovery.warning = v
    if not v then recovery.warn(nil, 0) end
end)
local function stepRetreat(character,now)
    if recovery.knocking then return end
    local duel = sessionInfo.pvp
    if duel and duel.enabled and not duel.respectRetreat and not retreat then return end
    if character and character:GetAttribute("KnockedDown") == true and controls["Auto play mission"]
        and (controls["Boss farm"].get() or controls["Enable farm"].get() or controls["Auto play mission"].get()) then
        return
    end
    local enabledHere = retreatEnabled
    if not enabledHere and not retreat then retreatStatus.Text="Off" return end
    local part=character and character:FindFirstChild("HumanoidRootPart")
    local hum=character and character:FindFirstChildOfClass("Humanoid")
    if tracked~=part then
        finishRetreat()
        tracked=part
        armed=true
    end
    if not part or not hum or hum.Health<=0 or hum.MaxHealth<=0 then
        finishRetreat()
        retreatStatus.Text="Waiting for character"
        return
    end
    if retreat then
        local recovered = hum.Health * 100 / hum.MaxHealth > math.min(threshold, 99.99)
            and (not recovery.enabled or hum.Health * 100 / hum.MaxHealth >= recovery.health)
        local due = retreat.returnNow or now >= retreat.deadline
        recovered = retreat.returnNow or recovered
        if recovery.fly(retreat, now, due and recovered) then
            finishRetreat()
        elseif retreat.interrupted then
            retreatStatus.Text = "Rise interrupted - movement stopped"
            return
        elseif due then
            recovery.warn(nil, 0)
            retreatStatus.Text = recovered and "Descending" or "Waiting for recovery"
            return
        end
    end
    if enabledHere and not retreat then
        local health = hum.Health * 100 / hum.MaxHealth
        local rearmAt = recovery.enabled and math.max(recovery.health, threshold) or threshold
        if health > math.min(threshold, 99.99) and health >= rearmAt then
            armed = true
        elseif armed and health <= threshold and not part.Anchored then
            armed = false
            if sessionInfo.pauseForRecovery then sessionInfo.pauseForRecovery() end
            retreat = {part = part, deadline = now + holdTime + 5}
            recovery.fly(retreat, now, false)
        end
    end
    if retreat then recovery.warn(retreat, retreat.deadline - now) end
    retreatStatus.Text=retreat and ("Pause timer  "..math.ceil(retreat.deadline-now).." s")
        or (armed and "Ready" or "Waiting for recovery")
end
root.Destroying:Connect(finishRetreat)
table.insert(connections,localPlayer.CharacterRemoving:Connect(finishRetreat))
table.insert(connections,game:GetService("RunService").Heartbeat:Connect(function()
    stepRetreat(localPlayer.Character,os.clock())
end))
local movement = section(combat, 2, "Superdash  /  Q")
note(movement, "superdash may be before dash visuals depending on ping")
local dashEnabled,stepDistance,stepMs=false,3,50
local dash
toggle(movement,"Superdash",false,function(on)
    dashEnabled=on
    if not on then dash=nil end
end)
slider(movement,"Step distance",1,30,stepDistance,function(v) stepDistance=v end," studs")
slider(movement,"Step interval",10,250,stepMs,function(v) stepMs=v end," ms")
local dashTime=25
slider(movement,"Dash time",1,200,dashTime,function(v) dashTime=v end," s",nil,
    function(v) return string.format("%.2f",v/100) end)
local function advanceDash(now)
    local d=dash
    if not d then return end
    if now>=d.stop or not d.part.Parent or d.part.Anchored or d.hum.Health<=0 or retreat or currentTrip then
        dash=nil
        return
    end
    while d.nextAt<=now and d.nextAt<d.stop do
        d.part.CFrame=d.part.CFrame+d.offset
        d.nextAt+=d.interval
    end
end
local function beginDash(part,hum,now)
    if not dashEnabled or dash or not part or not hum or retreat or currentTrip or sessionInfo.farmTarget then return end
    local direction=hum.MoveDirection*Vector3.new(1,0,1)
    if direction.Magnitude<.01 then
        direction=part.AssemblyLinearVelocity*Vector3.new(1,0,1)
        if direction.Magnitude<.5 then return end
    end
    dash={part=part,hum=hum,offset=direction.Unit*stepDistance,
        interval=stepMs/1000,nextAt=now,stop=now+dashTime/100}
    advanceDash(now)
end
table.insert(connections,input.InputBegan:Connect(function(key)
    if key.KeyCode~=Enum.KeyCode.Q or input:GetFocusedTextBox() then return end
    local char=localPlayer.Character
    if char then beginDash(char:FindFirstChild("HumanoidRootPart"),char:FindFirstChildOfClass("Humanoid"),os.clock()) end
end))
table.insert(connections,game:GetService("RunService").Heartbeat:Connect(function()
    if dash then advanceDash(os.clock()) end
end))
table.insert(connections,localPlayer.CharacterRemoving:Connect(function() dash=nil end))
do
    local walkPanel = section(combat, 2, "No Stun")
    local walking = false
    local WALK_SPEED = 45
    toggle(walkPanel, "No Slow / Stun", false, function(on) walking = on end)
    local flashPanel = section(combat, 2, "Blackflash")
    local flashEnabled = false
    toggle(flashPanel, "Time BF", false, function(on)
        flashEnabled = on
    end)
    local function onFlash(obj)
        if not flashEnabled or obj.Name ~= "HelperFlash" then return end
        local character = localPlayer.Character
        if not character then return end
        if not obj:IsDescendantOf(character) then
            local world = workspace:FindFirstChild("World")
            local entities = world and world:FindFirstChild("Entities")
            local entity = entities and entities:FindFirstChild(localPlayer.Name)
            if not entity or not obj:IsDescendantOf(entity) then return end
        end
        if not input:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then return end
        local pos = input:GetMouseLocation()
        pcall(function()
            game:GetService("VirtualInputManager"):SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 0)
        end)
    end
    table.insert(connections, workspace.DescendantAdded:Connect(onFlash))
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.RespectCanCollide = true
    local previous, before, direction
    local function allowed(part, hum)
        return walking and not sessionInfo.flying and not dash and not currentTrip and not retreat and not sessionInfo.farmTarget
            and part and part:IsA("BasePart") and not part.Anchored and hum and hum.Health > 0
            and not hum.Sit and not hum.PlatformStand and not input:GetFocusedTextBox()
    end
    local run = game:GetService("RunService")
    table.insert(connections, run.PreSimulation:Connect(function()
        before = nil
        if not walking then return end
        local char = localPlayer.Character
        local part = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not allowed(part, hum) then return end
        local flat = hum.MoveDirection * Vector3.new(1, 0, 1)
        if flat.Magnitude < 0.01 then return end
        if previous ~= part then
            previous = part
            params.FilterDescendantsInstances = {char}
        end
        direction, before = flat.Unit, part.Position
    end))
    table.insert(connections, run.Heartbeat:Connect(function(dt)
        if not before then return end
        local start = before
        before = nil
        local char = localPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not char or previous.Parent ~= char or not allowed(previous, hum)
            or hum.MoveDirection:Dot(direction) <= 0 then return end
        -- Account for the distance the humanoid already walked during physics.
        local moved = (previous.Position - start):Dot(direction)
        local step = WALK_SPEED * math.min(dt, 0.1)
        if math.abs(moved) > math.max(2, step * 2, hum.WalkSpeed * dt * 2) then return end
        local correction = step - math.max(0, moved)
        if math.abs(correction) < 0.001 then return end
        local offset = direction * correction
        params.CollisionGroup = previous.CollisionGroup
        local hit = workspace:Blockcast(previous.CFrame, previous.Size, offset, params)
        if hit then offset = offset.Unit * math.max(0, hit.Distance - 0.08) end
        previous.CFrame = previous.CFrame + offset
    end))
end

do
    local panel = section(combat, 1, "CFrame Fly")
    local speed, enabledFly = 60, false
    local guiService = game:GetService("GuiService")
    local trackedRoot, position
    local flightHumanoid, previousAutoRotate
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.RespectCanCollide = true
    local function release()
        if flightHumanoid and flightHumanoid.Parent then
            flightHumanoid.AutoRotate = previousAutoRotate
            if trackedRoot and trackedRoot.Parent and not trackedRoot.Anchored
                and flightHumanoid.Health > 0 and not flightHumanoid.Sit and not flightHumanoid.PlatformStand then
                local right = trackedRoot.CFrame.RightVector
                local yaw = math.atan2(-right.Z, right.X)
                trackedRoot.CFrame = CFrame.Angles(0, yaw, 0) + trackedRoot.Position
            end
        end
        flightHumanoid, previousAutoRotate = nil, nil
        trackedRoot, position, sessionInfo.flying = nil, nil, false
    end
    root.Destroying:Connect(release)
    sessionInfo.releaseFlight = release
    toggle(panel, "CFrame Fly", false, function(on)
        enabledFly = on
        if not on then release() end
    end)
    slider(panel, "Flight speed", 5, 200, speed, function(v) speed = v end, " st/s")
    note(panel, "WASD to fly, Space to rise, Left Ctrl to descend. Pauses during farms and retreat.")
    local function axis(positive, negative)
        return (input:IsKeyDown(positive) and 1 or 0) - (input:IsKeyDown(negative) and 1 or 0)
    end
    local function busy()
        return dash or currentTrip or retreat or recovery.knocking or sessionInfo.farmTarget
            or (sessionInfo.pvp and sessionInfo.pvp.enabled)
            or (controls["Enable farm"] and controls["Enable farm"].get())
            or (controls["Boss farm"] and controls["Boss farm"].get())
            or (controls["Auto play mission"] and controls["Auto play mission"].get())
    end
    table.insert(connections, localPlayer.CharacterRemoving:Connect(release))
    table.insert(connections, game:GetService("RunService").Heartbeat:Connect(function(dt)
        if not enabledFly then return end
        local char, camera = localPlayer.Character, workspace.CurrentCamera
        if busy() or not camera or not char or char:GetAttribute("KnockedDown")
            or localPlayer.GameplayPaused then return release() end
        local part = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not part or part.Anchored or not hum or hum.Health <= 0 or hum.Sit or hum.PlatformStand then
            return release()
        end
        if trackedRoot ~= part or flightHumanoid ~= hum then
            release()
            flightHumanoid, previousAutoRotate = hum, hum.AutoRotate
            hum.AutoRotate = false
            trackedRoot, position = part, part.Position
            params.FilterDescendantsInstances = {char}
        elseif (part.Position - position).Magnitude > 10 then
            position = part.Position
        end
        sessionInfo.flying = true
        local facing = camera.CFrame.Rotation
        local direction = Vector3.zero
        if not input:GetFocusedTextBox() and not guiService.MenuIsOpen then
            local k = Enum.KeyCode
            direction = camera.CFrame.LookVector * axis(k.W,k.S)
                + camera.CFrame.RightVector * axis(k.D,k.A)
                + Vector3.yAxis * axis(k.Space,k.LeftControl)
        end
        if direction.Magnitude > 0.001 then
            local offset = direction.Unit * speed * math.min(dt, 0.1)
            params.CollisionGroup = part.CollisionGroup
            local hit = workspace:Blockcast(facing + position, part.Size, offset, params)
            if hit then offset = offset.Unit * math.max(0, hit.Distance - 0.08) end
            position += offset
        end
        part.AssemblyLinearVelocity = Vector3.zero
        part.AssemblyAngularVelocity = Vector3.zero
        part.CFrame = facing + position
    end))
end

local function travel(part,target)
    sessionInfo.releaseFlight()
    -- An explicit destination takes priority over background targeting.
    if sessionInfo.pvp then sessionInfo.pvp.stop() end
    if controls["Boss farm"].get() then controls["Boss farm"].set(false) end
    if controls["Auto play mission"].get() then controls["Auto play mission"].set(false) end
    local farm = controls["Enable farm"]
    if farm and farm.get() then farm.set(false) end
    dash=nil
    finishRetreat()
    cancelTrip()
    if not useTween then
        part.CFrame=target
        return
    end
    local trip=tweens:Create(part,TweenInfo.new(duration, Enum.EasingStyle[tweenStyle], Enum.EasingDirection.InOut),{CFrame=target})
    currentTrip=trip
    trip.Completed:Once(function()
        if currentTrip==trip then currentTrip=nil end
    end)
    trip:Play()
end
-- Save locations and themes independently of the active gameplay profile.
local function savedItems(prefix, onItem)
    local paths = {}
    local function readAll()
        if not isfolder(folder) then makefolder(folder) end
        local found = {}
        for _, file in ipairs(listfiles(folder)) do
            local name = file:gsub("\\", "/"):match("([^/]+)$")
            name = name and name:match("^" .. prefix .. "_(.+)%.json$")
            if validName(name) then
                paths[name:lower()] = true
                table.insert(found, name)
            end
        end
        table.sort(found, function(a, b) return a:lower() < b:lower() end)
        local skipped = 0
        for _, name in ipairs(found) do
            local ok = pcall(function()
                onItem(name, http:JSONDecode(readfile(folder .. "/" .. prefix .. "_" .. name .. ".json")))
            end)
            if not ok then skipped += 1 end
        end
        return skipped
    end
    local function save(name, data)
        if not validName(name) then return false, "Use 1-20 letters, digits, spaces, - or _." end
        local file = folder .. "/" .. prefix .. "_" .. name .. ".json"
        if paths[name:lower()] or isfile(file) then return false, "That name is already saved." end
        writeChecked(file, http:JSONEncode(data))
        paths[name:lower()] = true
        onItem(name, data)
        return true, "Saved " .. name
    end
    return readAll, save
end

local function saveButton(panel, title, box, status, save, capture)
    button(panel, title, function()
        local name = box.Text:match("^%s*(.-)%s*$")
        local data, reason = capture()
        if not data then status.Text = reason return end
        local ok, saved, msg = pcall(save, name, data)
        status.Text = ok and msg or "Could not save. Check storage."
        if ok and saved then box.Text = "" end
    end)
end

do
    local searchPanel = section(teleports, 1, "Find destination")
    searchPanel.Parent.LayoutOrder = -1
    local search = inputBox(searchPanel, "Search names or aliases")
    local results = note(searchPanel, "")
    local add = section(teleports, 2, "Save custom location")
    local field = inputBox(add, "Location name")
    local status = note(add, "Saves your position and facing.")
    local entries, groups = {}, {}
    local function group(column, name)
        local panel = section(teleports, column, name)
        groups[panel] = name
        return panel
    end
    local villages = group(1, "Villages")
    local shops = group(1, "Shops")
    local custom = group(2, "Custom")
    local empty = note(custom, "No saved locations yet.")
    local landmarks = group(2, "Landmarks")
    local bosses = group(1, "Bosses")
    local raids = group(1, "Raids")
    local aliases = {
        ["Jujutsu High"] = "jjh academy campus",
        ["Kuchiba Village"] = "town",
        ["The Abandoned High School"] = "ahs school",
        ["The Barrier Shrine"] = "barrier altar",
        ["The old hospital"] = "clinic",
        ["Weapons"] = "sword blacksmith armory",
        ["Tailor"] = "clothing outfits",
        ["Teahouse"] = "tea house cafe",
        ["Bathhouse"] = "bath house onsen",
        ["Cursed Warehouse Raid"] = "cwr warehouse",
        ["Ton Room Raid"] = "trr",
    }
    local function filter()
        if not root.Parent or not search.Parent then return end
        local query = search.Text:lower():match("^%s*(.-)%s*$")
        local matched, total = {}, 0
        for _, entry in ipairs(entries) do
            local show = entry.key:find(query, 1, true) ~= nil
            entry.button.Visible = show
            if show then
                matched[entry.panel] = true
                total += 1
            end
        end
        for panel in pairs(groups) do
            if panel.Parent then panel.Parent.Visible = query == "" or matched[panel] == true end
        end
        results.Text = total == 0 and "No matching destinations" or (total .. " destinations")
    end
    local function destination(panel, name, target)
        if panel == bosses and bosses then
            bossLocations[name] = target
            table.insert(bossNames, name)
        end
        local control = button(panel, name, function(b)
            local char = localPlayer.Character
            local part = char and char:FindFirstChild("HumanoidRootPart")
            if part and part:IsA("BasePart") then
                travel(part, target)
            else
                b.Text = "Character not ready"
                task.delay(1.5, function() if b.Parent then b.Text = captionFor(name) end end)
            end
        end)
        local alias = panel ~= custom and aliases[name] or ""
        table.insert(entries, {panel = panel, button = control,
            key = (groups[panel] .. " " .. name .. " " .. alias):lower()})
    end
    destination(villages,"Jujutsu High",CFrame.new(-1192.04456, 63.4999962, 659.049683, 0.0144624235, -6.17915532e-08, 0.999895394, -9.92701246e-08, 1, 6.32338555e-08, -0.999895394, -1.00174255e-07, 0.0144624235))
    destination(villages,"Kuchiba Village",CFrame.new(-2938.93994, 27.2370033, 124.334785, 0.0133950021, -1.82386461e-08, 0.999910295, -8.07023639e-08, 1, 1.93213889e-08, -0.999910295, -8.09539387e-08, 0.0133950021))
    destination(landmarks,"The Old Temple",CFrame.new(170.757355, 27.1999989, -322.918365, 0.824204445, -9.29424289e-08, 0.566292346, 2.98746201e-08, 1, 1.20643762e-07, -0.566292346, -8.2517353e-08, 0.824204445))
    destination(landmarks,"The Abandoned Hamlet",CFrame.new(-685.950256, 27.1999989, -683.546509, -0.269875199, -1.67677561e-09, 0.962895334, -1.34134783e-08, 1, -2.01806927e-09, -0.962895334, -1.34604026e-08, -0.269875199))
    destination(landmarks,"The Valley",CFrame.new(-2144.87329, 26.9999981, 54.107193, 0.119580187, -5.85637245e-08, -0.992824554, 3.52470302e-08, 1, -5.47416761e-08, 0.992824554, -2.8448099e-08, 0.119580187))
    destination(landmarks,"The Cedor Deep",CFrame.new(-1500.36865, 27.0859795, -274.010101, -0.978823543, -5.28350741e-09, 0.204705894, -2.96410674e-10, 1, 2.43929161e-08, -0.204705894, 2.38156836e-08, -0.978823543))
    destination(landmarks,"The Old Manor",CFrame.new(-1694.59106, 24.1999989, -226.661636, -0.875216305, 1.09215165e-07, 0.483731776, 1.07768393e-07, 1, -3.07908543e-08, -0.483731776, 2.51823398e-08, -0.875216305))
    destination(landmarks,"The Barrier Shrine",CFrame.new(-2107.72607, 39.1999893, -271.146088, 0.449171007, -2.72193041e-08, -0.89344579, -6.77286565e-08, 1, -6.45154472e-08, 0.89344579, 8.94903565e-08, 0.449171007))
    destination(villages,"Kogenuma",CFrame.new(123.771065, 3.19999981, 1228.70813, 0.996277273, -4.2725361e-09, -0.086206913, 1.50108115e-09, 1, -3.22136913e-08, 0.086206913, 3.19643654e-08, 0.996277273))
    destination(landmarks,"The old hospital",CFrame.new(-335.454651, 39.8999977, 293.804169, -0.0907390937, 1.2157555e-08, 0.995874703, -7.65829782e-08, 1, -1.91857712e-08, -0.995874703, -7.80079503e-08, -0.0907390937))
    destination(shops,"Weapons",CFrame.new(-1434.9209, 64.9244156, 818.372681, -0.988352537, -1.38550273e-08, -0.152181685, -1.59759104e-08, 1, 1.2713782e-08, 0.152181685, 1.49969388e-08, -0.988352537))
    destination(shops,"Tailor",CFrame.new(249.545044, 3.24500895, 1195.69104, 0.031042669, 3.32774484e-08, -0.999518037, -3.45271506e-10, 1, 3.32827703e-08, 0.999518037, -6.88080926e-10, 0.031042669))
    destination(shops,"Teahouse",CFrame.new(36.1666222, 3.64804411, 1250.46191, -0.999868631, -3.12676929e-09, 0.0162103139, -2.85839641e-09, 1, 1.65788663e-08, -0.0162103139, 1.65303522e-08, -0.999868631))
    destination(shops,"Bathhouse",CFrame.new(94.3549271, 5.00599957, 798.869507, 0.0160594936, 1.06372461e-07, 0.999871016, -2.61066391e-09, 1, -1.06344253e-07, -0.999871016, -9.02492248e-10, 0.0160594936))
    destination(bosses,"Toji",CFrame.new(-607.865234, 3.46990085, -138.348831, -0.150966778, 9.87517552e-08, -0.988538861, -4.45621957e-08, 1, 1.06702096e-07, 0.988538861, 6.01599339e-08, -0.150966778))
    destination(bosses,"Maki",CFrame.new(-1556.07092, 27.0499992, -204.477188, 0.299075216, 4.25159321e-08, 0.954229534, -4.09266891e-11, 1, -4.45424213e-08, -0.954229534, 1.32824809e-08, 0.299075216))
    destination(raids,"Cursed Warehouse Raid",CFrame.new(-1715.55444, 75.9420013, 606.53241, -0.135316461, 2.26333423e-08, 0.990802407, -3.03201331e-09, 1, -2.32575363e-08, -0.990802407, -6.15125373e-09, -0.135316461))
    destination(landmarks,"The Abandoned High School",CFrame.new(1039.83008, 3.5250001, -68.1939545, 0.914564788, 7.46244311e-08, -0.404439449, -6.86040167e-08, 1, 2.93779827e-08, 0.404439449, 8.78102924e-10, 0.914564788))
    destination(landmarks,"The zenin estate",CFrame.new(948.691833, 105.149994, -664.838074, 0.0564825498, 6.70303137e-08, -0.998403609, 1.65642522e-09, 1, 6.72311984e-08, 0.998403609, -5.45117063e-09, 0.0564825498))
    destination(bosses,"Hanami",CFrame.new(-2855.77588, 26.9999981, 527.833862, -0.999996185, -5.86358659e-08, -0.00276407134, -5.88125033e-08, 1, 6.38240962e-08, 0.00276407134, 6.39864126e-08, -0.999996185))
    destination(bosses,"Naoya",CFrame.lookAt(Vector3.new(1134, 117.3, -664), Vector3.new(1138, 117.3, -664)))
    destination(raids,"Ton Room Raid",CFrame.new(850.554565, 99.1499786, -676.187378, 0.93530339, 6.67299247e-08, 0.353846848, -6.00460268e-08, 1, -2.98679268e-08, -0.353846848, 6.68847466e-09, 0.93530339))
    local readAll, save = savedItems("location", function(name, data)
        assert(data.version == 1 and type(data.frame) == "table" and #data.frame == 12)
        for _, n in ipairs(data.frame) do assert(type(n) == "number" and math.abs(n) < math.huge) end
        local target = CFrame.new(table.unpack(data.frame))
        assert(target.Y > workspace.FallenPartsDestroyHeight)
        destination(custom, name, target)
        empty.Visible = false
        filter()
    end)
    saveButton(add, "Save current location", field, status, save, function()
        local char = localPlayer.Character
        local part = char and char:FindFirstChild("HumanoidRootPart")
        if not part or not part:IsA("BasePart") then return nil, "Character not ready" end
        if retreat or currentTrip or sessionInfo.farmTarget then return nil, "Stop movement before saving." end
        if part.Position.Y <= workspace.FallenPartsDestroyHeight then return nil, "Below map bounds." end
        search.Text = ""
        return {version = 1, frame = {part.CFrame:GetComponents()}}
    end)
    local ok, skipped = pcall(readAll)
    if not ok then status.Text = "Location storage unavailable."
    elseif skipped > 0 then status.Text = "Skipped " .. skipped .. " invalid saves." end
    search:GetPropertyChangedSignal("Text"):Connect(filter)
    filter()
end
local rotate, sample = true, 80
local targetBox=section(visuals,1,"Visual targets")
local targets={Players=true,["Quest NPCs"]=false,Entities=false}
for _,kind in ipairs({"Players","Quest NPCs","Entities"}) do
    toggle(targetBox,kind,targets[kind],function(v) targets[kind]=v end)
end
local settings=section(visuals,1,"Visibility")
local MAX_RANGE = 5000
local ranges = {}
do
    local _, body = fold(targetBox, "Category ranges")
    for _, name in ipairs({"Players", "Quest NPCs", "Entities", "Bosses"}) do
        ranges[name] = MAX_RANGE
        slider(body, name .. " range", 0, MAX_RANGE, MAX_RANGE, function(v)
            ranges[name] = v
        end, nil, nil, function(v)
            return v == MAX_RANGE and "All" or v .. " st"
        end)
    end
    local tracking = section(visuals, 2, "Farm target")
    toggle(tracking, "Target badge", false, function(v) sessionInfo.badge = v end)
    toggle(tracking, "Directional marker", false, function(v) sessionInfo.marker = v end)
end
local function withinRange(kind, distance)
    local limit = ranges[kind]
    return limit == MAX_RANGE or distance <= limit
end
local function feature(p,key,color)
    theme[key]=color
    toggle(p,key,false,function(v) enabled[key]=v end)
    colorPicker(p,key)
end
feature(settings,"Box",theme.Secondary)
feature(settings,"3D box",rgb(116,191,255))
feature(settings,"Highlight",rgb(181,144,255))
feature(settings,"Skeleton",white)
feature(settings,"Tracers",rgb(255,198,108))
local info=section(visuals,1,"Player details")
feature(info,"Name",white)
feature(info,"Distance",rgb(160,205,255))
feature(info,"Health bar",rgb(119,225,150))
feature(info,"Health %",white)
local preview=section(visuals,2,"R6 preview")
local calamity=section(visuals,2,"Calamity")
feature(calamity,"Permadeath indicator",rgb(255,98,98))
local viewport=make("ViewportFrame",preview,{Size=dim(242,288),BackgroundColor3=rgb(23,24,30),
    BorderSizePixel=0,Ambient=rgb(153,160,178),LightColor=rgb(255,244,225),LightDirection=Vector3.new(-1,-1,-1)})
local camera=make("Camera",viewport,{CFrame=CFrame.new(0,0,10),FieldOfView=44})
viewport.CurrentCamera=camera
local model=make("Model",viewport,{Name="R6"})
local skin,shirt,pants=rgb(255,208,132),rgb(62,121,193),rgb(83,150,98)
local originals={}
local function block(name,x,y,width,height,color)
    local part=make("Part",model,{Name=name,Anchored=true,Size=Vector3.new(width,height,1),
        CFrame=CFrame.new(x,y,0),Color=color,Material=Enum.Material.SmoothPlastic,
        TopSurface=Enum.SurfaceType.Smooth,BottomSurface=Enum.SurfaceType.Smooth})
    originals[part]=color
    return part
end
local torso=block("Torso",0,.5,2,2,shirt)
local head=block("Head",0,2,2,1,skin)
make("SpecialMesh",head,{MeshType=Enum.MeshType.Head,Scale=Vector3.new(1.25,1.25,1.25)})
make("Decal",head,{Face=Enum.NormalId.Front,Texture="rbxasset://textures/face.png"})
for i,side in ipairs({"Left","Right"}) do
    local sign=i==1 and -1 or 1
    block(side.." Arm",sign*1.5,.5,1,2,skin)
    block(side.." Leg",sign*.5,-1.5,1,2,pants)
end
model.WorldPivot=CFrame.identity
slider(preview,"Sample health",0,100,sample,function(v) sample=v end,"%")
toggle(preview,"Auto rotate",rotate,function(v) rotate=v end)
local layer=frame(root,xy(1,0,1,0))
window.ZIndex=2
do
    -- A hollow diamond and a two-stroke arrow stay readable independently of the other overlays.
    local marker = frame(layer, dim(22, 22))
    marker.Name = "FarmMarker"
    marker.AnchorPoint = Vector2.new(.5, .5)
    marker.ZIndex = 5
    marker.Visible = false
    local diamond = frame(marker, dim(13, 13), dim(11, 11), dark)
    diamond.AnchorPoint = Vector2.new(.5, .5)
    diamond.Rotation = 45
    local outline = make("UIStroke", diamond, {Thickness = 2})
    local arrow = frame(marker, dim(22, 22))
    local arms = {}
    for _, sign in ipairs({-1, 1}) do
        local arm = frame(arrow, dim(16, 4), dim(11, 11 + sign * 5), white)
        arm.AnchorPoint = Vector2.new(.5, .5)
        arm.Rotation = -sign * 40
        make("UIStroke", arm, {Color = dark, Thickness = 1})
        table.insert(arms, arm)
    end
    local distanceText = label(marker, "", dim(98, 18), dim(-38, 24))
    distanceText.TextSize = 14
    distanceText.TextStrokeTransparency = 0
    bind(function()
        outline.Color = theme.Secondary
        for _, arm in ipairs(arms) do arm.BackgroundColor3 = theme.Secondary end
    end)
    function sessionInfo.drawMarker(cam, origin)
        marker.Visible = false
        local target = sessionInfo.farmTarget
        if not cam or not origin or not target or not (sessionInfo.badge or sessionInfo.marker) then return end
        local part = target:FindFirstChild("HumanoidRootPart")
        if not part or not part:IsA("BasePart") then return end
        local distance = (part.Position - origin.Position).Magnitude
        if not withinRange(target:GetAttribute("Boss") and "Bosses" or "Entities", distance) then return end
        local size = root.AbsoluteSize
        if size.X < 120 or size.Y < 100 then return end
        local point, visible = cam:WorldToScreenPoint(part.Position)
        diamond.Visible = visible
        arrow.Visible = not visible
        distanceText.Visible = not visible
        if visible then
            if not sessionInfo.badge then return end
            local top = cam:WorldToScreenPoint(part.Position + Vector3.yAxis * 3)
            local y = top.Z > 0 and math.min(top.Y, point.Y) or point.Y
            marker.Position = dim(math.clamp(point.X, 14, size.X - 14), math.clamp(y - 30, 14, size.Y - 14))
        else
            if not sessionInfo.marker then return end
            -- Camera-space axes keep left and right correct even behind the camera.
            local p = cam.CFrame:PointToObjectSpace(part.Position)
            local dir = Vector2.new(p.X, -p.Y)
            if dir.Magnitude < 0.001 then dir = Vector2.new(0, 1) end
            local half = size * 0.5
            local factor = math.max(math.abs(dir.X)/(half.X - 53), math.abs(dir.Y)/(half.Y - 36))
            local center = half + dir / factor
            marker.Position = dim(center.X, center.Y)
            arrow.Rotation = math.deg(math.atan2(dir.Y, dir.X))
            distanceText.Text = math.round(distance) .. " st"
        end
        marker.Visible = true
    end
end
local function overlay(parent)
    local group=frame(parent,xy(1,0,1,0))
    local box=frame(group,dim(0,0))
    local border=make("UIStroke",box,{Thickness=1})
    local bar=frame(group,dim(5,0),nil,dark)
    local meter=frame(bar,dim(3,0),nil,white)
    meter.AnchorPoint=Vector2.new(0,1)
    local data={group=group,box=box,border=border,bar=bar,meter=meter,lines={}}
    for _,key in ipairs({"Name","Distance","Health %","Permadeath indicator"}) do
        local l=make("TextLabel",group,{BackgroundTransparency=1,TextStrokeTransparency=.4,TextTruncate=Enum.TextTruncate.AtEnd})
        l.TextSize=14
        l.ZIndex=3
        data[key]=l
    end
    return data
end
local function segment(o,a,b,color)
    if not a or not b then return end
    o.count+=1
    local l=o.lines[o.count]
    if not l then
        l=frame(o.group,dim(0,1),nil,color)
        l.AnchorPoint=Vector2.new(.5,.5)
        o.lines[o.count]=l
    end
    local delta=b-a
    local middle=(a+b)*.5
    l.Visible=true
    l.Position=dim(middle.X,middle.Y)
    l.Size=dim(delta.Magnitude+1,1.4)
    l.Rotation=math.deg(math.atan2(delta.Y,delta.X))
    l.BackgroundColor3=color
end
local edges={{1,2},{2,4},{4,3},{3,1},{5,6},{6,8},{8,7},{7,5},{1,5},{2,6},{3,7},{4,8}}
local function skeleton(o,char,project)
    local function point(name,y)
        local part=char:FindFirstChild(name)
        if part and part:IsA("BasePart") then return project(part.CFrame*Vector3.new(0,part.Size.Y*(y or 0),0)) end
    end
    local function bone(a,b) segment(o,a,b,theme.Skeleton) end
    local classic=char:FindFirstChild("Torso")
    local neck=point(classic and "Torso" or "UpperTorso",.34)
    local hip=point(classic and "Torso" or "LowerTorso",-.4)
    bone(point("Head"),neck)
    bone(neck,hip)
    for _,side in ipairs({"Left","Right"}) do
        for _,limb in ipairs({"Arm","Leg"}) do
            local joint=limb=="Arm" and neck or hip
            if classic then
                local name=side.." "..limb
                local top=point(name,.36)
                bone(joint,top)
                bone(top,point(name,-.45))
            else
                local a=point(side.."Upper"..limb,.4)
                local b=point(side.."Lower"..limb,.45)
                bone(joint,a)
                bone(a,b)
                bone(b,point(side..(limb=="Arm" and "Hand" or "Foot")))
            end
        end
    end
end
local function draw(o,char,cf,size,project,screen,name,distance,hp,lifeMode)
    local corners={}
    local x,y,r,b=math.huge,math.huge,-math.huge,-math.huge
    for i=0,7 do
        local p=project(cf*(size*Vector3.new(i%2-.5,math.floor(i/2)%2-.5,math.floor(i/4)-.5)))
        if not p then o.group.Visible=false return end
        corners[i+1]=p
        x,y,r,b=math.min(x,p.X),math.min(y,p.Y),math.max(r,p.X),math.max(b,p.Y)
    end
    o.group.Visible=true
    o.count=0
    local mid=(x+r)/2
    if enabled["3D box"] then
        for _,e in ipairs(edges) do segment(o,corners[e[1]],corners[e[2]],theme["3D box"]) end
    end
    if enabled.Skeleton then skeleton(o,char,project) end
    local fontSize=math.round(9+7/(1+distance/85))
    local gap=math.max(2,math.round(fontSize*.32))
    local height=fontSize+4
    local perma=lifeMode~=nil and lifeMode~="infinite" and enabled["Permadeath indicator"]==true
    if enabled.Tracers then segment(o,Vector2.new(screen.X/2,screen.Y),Vector2.new(mid,b+(((hp and enabled["Health %"]) or perma) and height+gap or 0)),theme.Tracers) end
    for i=o.count+1,#o.lines do o.lines[i].Visible=false end
    o.box.Visible=enabled.Box==true
    o.box.Position=dim(x,y)
    o.box.Size=dim(r-x,b-y)
    o.border.Color=theme.Box
    o.bar.Visible=hp~=nil and enabled["Health bar"]==true
    o.bar.Position=dim(x-8,y)
    o.bar.Size=dim(5,b-y)
    o.meter.Position=xy(0,1,1,-1)
    o.meter.Size=dim(3,math.max(0,b-y-2)*(hp or 0))
    o.meter.BackgroundColor3=theme["Health bar"]
    local function caption(key,value,top)
        local l=o[key]
        l.Visible=value~=nil and enabled[key]==true and (key~="Permadeath indicator" or perma)
        if not l.Visible then return 0 end
        if l.Text~=value or l.Font~=theme.Font or l.TextSize~=fontSize then
            l.Font=theme.Font
            l.TextSize=fontSize
            l.Text=value
            local bounds=game:GetService("TextService"):GetTextSize(value,fontSize,theme.Font,Vector2.new(2000,100))
            l.Size=dim(math.ceil(bounds.X)+2,height)
        end
        l.TextColor3=theme[key]
        l.Position=dim(mid-l.Size.X.Offset/2,top)
        return l.Size.X.Offset
    end
    local top=y-height-gap/2
    local nw=caption("Name",name,top)
    local dw=caption("Distance",math.round(distance).." st",top)
    if nw>0 and dw>0 then
        local start=mid-(nw+gap+dw)/2
        o.Name.Position=dim(start,top)
        o.Distance.Position=dim(start+nw+gap,top)
    end
    local bottom=b+gap/2
    local hw=caption("Health %",hp and math.round(hp*100).."%",bottom)
    local pw=caption("Permadeath indicator","PERMADEATH",bottom)
    if hw>0 and pw>0 then
        local start=mid-(hw+gap+pw)/2
        o["Health %"].Position=dim(start,bottom)
        o["Permadeath indicator"].Position=dim(start+hw+gap,bottom)
    end
end
local demo=overlay(viewport)
local function projectDemo(p)
    local k=144/math.tan(math.rad(22))/(10-p.Z)
    return Vector2.new(121+p.X*k,144-p.Y*k)
end
local live={}
local function remove(player)
    local o=live[player]
    if o then
        o.group:Destroy()
        o.glow:Destroy()
        live[player]=nil
    end
end
table.insert(connections,players.PlayerRemoving:Connect(remove))
root.Destroying:Connect(function()
    for player in pairs(live) do remove(player) end
end)
local function resolve(player,entities)
    local char=player.Character
    if not char or not char:IsDescendantOf(workspace) then
        char=(entities and entities:FindFirstChild(player.Name)) or workspace:FindFirstChild(player.Name)
    end
    if not char or char==localPlayer.Character or not char:IsA("Model") then return end
    local part=char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
    if part and part:IsA("BasePart") then return char,part end
end
local function entityFolder()
    local world = workspace:FindFirstChild("World")
    return world and world:FindFirstChild("Entities")
end

-- The displayer can draw partial rigs. Farming requires a live, usable root.
local function entityRoot(model, forFarm)
    if not model:IsA("Model") or model == localPlayer.Character
        or players:FindFirstChild(model.Name) or players:GetPlayerFromCharacter(model) then
        return
    end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if hum and hum.Health <= 0 then return end
    local part = model:FindFirstChild("HumanoidRootPart")
    if forFarm then
        -- A wounded enemy can flee and still be a valid target.
        local faction = model:GetAttribute("Faction")
        if not hum or model:GetAttribute("TrainingDummy") or model:GetAttribute("StoryPerson")
            or faction == "Dummy" or faction == "Civilian" then
            return
        end
    else
        part = part or model.PrimaryPart or model:FindFirstChild("Torso")
    end
    if part and part:IsA("BasePart") then return part, hum end
end

local NAME_ATTRIBUTES = {"Boss","CurseUserName","KaisenName","NPCName","DisplayName","EntityName","EnemyName","MobName","Name","StoryPerson"}
local function entityName(char,hum)
    for _,key in ipairs(NAME_ATTRIBUTES) do
        local value=char:GetAttribute(key)
        if type(value)=="string" and value:match("%S") then return value end
    end
    if hum and hum.DisplayName~="" and hum.DisplayName~=char.Name then return hum.DisplayName end
    if char.Name:match("^%x+%-%x+%-%x+%-%x+%-%x+$") then
        return "Entity"
    end
    return char.Name
end

-- =====================================================================
-- NPC FARM
-- =====================================================================
do
    local guiService = game:GetService("GuiService")
    local runService = game:GetService("RunService")

    -- CONFIG
    local DEFAULT_DEPTH = 7
    local depth = DEFAULT_DEPTH
    local function underNpc(npcFrame)
        -- Match heading, but keep the offset and the direction of the face vertical even on slopes.
        local forward = npcFrame.LookVector * Vector3.new(1, 0, 1)
        if forward.Magnitude < 0.001 then
            forward = Vector3.yAxis:Cross(npcFrame.RightVector)
        end
        return CFrame.lookAlong(npcFrame.Position - Vector3.yAxis * depth, Vector3.yAxis, -forward.Unit)
    end
    local M1_INTERVAL      = 0.12
    local SKILL_INTERVAL   = 0.35
    local EQUIP_COOLDOWN   = 1.0
    local REFRESH_INTERVAL = 0.5

    -- Potassium input only. Calamity's installed controls handle the session protocol.
    local DRAW_KEY = 0x5A -- Z
    local CRIT_KEY = 0x52 -- R
    local CRIT_INTERVAL = 1.0
    local function inputBlocked(click)
        if type(isrbxactive) ~= "function" or not isrbxactive() then return "Focus Roblox" end
        if guiService.MenuIsOpen or input:GetFocusedTextBox() then return "Menu or typing" end
        if localPlayer.GameplayPaused then return "Loading area" end
        if click then
            if input:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then return "Mouse held" end
            local pos, cam = input:GetMouseLocation(), workspace.CurrentCamera
            if not cam or pos.X < 0 or pos.Y < guiService:GetGuiInset().Y
                or pos.X >= cam.ViewportSize.X or pos.Y >= cam.ViewportSize.Y then
                return "Move cursor into game"
            end
            for _, obj in ipairs(gui:GetGuiObjectsAtPosition(pos.X, pos.Y)) do
                if obj:IsA("GuiButton") or obj:IsA("TextBox") or obj:IsA("ScrollingFrame")
                    or obj == window or obj:IsDescendantOf(window) then
                    return "Move cursor off UI"
                end
            end
        end
    end

    local function sendInput(click, key)
        local blocked = inputBlocked(click)
        if blocked then return blocked end
        if click then
            if type(mouse1click) ~= "function" or not pcall(mouse1click) then return "M1 unavailable" end
        elseif type(keytap) ~= "function" or not pcall(keytap, key) then
            return key == 0x42 and "B unavailable" or key == 0x45 and "E unavailable" or key == CRIT_KEY and "R unavailable" or "Z unavailable"
        end
    end

    -- WEAPON STATE
    local function isWeaponDrawn(character)
        if not character then return nil end
        local weaponType = character:GetAttribute("Weapon")
        if weaponType == "Fist" or weaponType == "Fists" then
            return character:GetAttribute("HasWeapon") == true
        end
        local hilts = character:FindFirstChild("Hilts")
        local torso = character:FindFirstChild("Torso")
        for _, weapon in ipairs(character:GetChildren()) do
            if weapon.Name == "Weapon" and weapon:IsA("Model") then
                local prop = weapon:FindFirstChild("Prop")
                if prop and prop:IsA("Weld") and prop.Part0 then
                    if hilts and prop.Part0.Parent == hilts then return true end
                    if torso and prop.Part0 == torso then return false end
                end
            end
        end
        return nil
    end

    -- UI
    local farmPanel     = section(farms, 1, "NPC farm")
    local farmSettings = section(farms, 2, "Farm settings")
    local npcButton, npcBody, npcArrow = fold(farmPanel, "Select NPC")
    local npcSummary    = note(farmPanel, "No selection")
    local scope = "All farms"
    local banks = {}
    local keys = {"Depth", "When knocked", "Return after death", "Auto equip weapon", "Auto M1", "Auto Crit", "Use skills"}
    local painting = false
    local function copySettings(source)
        local result = {skills = table.clone(source.skills or {}), follow = source.follow == true}
        for _, key in ipairs(keys) do result[key] = source[key] end
        return result
    end
    dropdown(farmSettings, "Scope", {"All farms", "NPC farm", "Boss farm", "Mission farm"}, scope, function(v)
        scope = v
        if not applyingProfile then sessionInfo.paintFarm() end
    end)
    local weaponLabel   = note(farmSettings, "Weapon unknown")
    local statusLabel   = note(farmSettings, "Idle")

    local autoEquip    = false
    local autoM1       = false
    local useSkills    = false
    local missionPanel = section(farms, 1, "Auto Mission (Jujutsu Sorcerers Only)")
    local mission = {enabled = false, explore = true, visits = {}, nextRead = 0, nextMove = 0}
    local missionLabel
    function mission.normalize(value)
        return (value:gsub("<.->", ""):gsub("’", "'"):gsub("%s+", " "):match("^%s*(.-)%s*$")):lower()
    end
    function mission.parse(lines)
        local title, find, protect, target
        for _, raw in ipairs(lines) do
            local line = mission.normalize(raw)
            if line == "the undercity" then title = true end
            if line == "find the curse user" then find = true end
            if line == "don't hurt the civilians" then protect = true end
            local name = line:match("^put down (.+)$")
            if name then
                if target and target ~= name then return end
                target = name
            end
        end
        if not title or not protect then return end
        if target then return "hunt", target end
        if find then return "search" end
    end
    -- Match the HUD's area captions to world-space spawn parts, independent of ESP range.
    function mission.lakeDestination()
        local locations = workspace:FindFirstChild("Locations")
        local map = locations and locations:FindFirstChild("Tundra")
        local kit = map and map:FindFirstChild("MissionKit")
        local areas = kit and kit:FindFirstChild("Areas")
        local lake = areas and areas:FindFirstChild("Lake")
        local zones = kit and kit:FindFirstChild("Zones")
        local zone = zones and zones:FindFirstChild("TheFrozenLake")
        local center = lake and lake.Position or Vector3.new(6370, 415, 265)
        if zone and not lake then
            local rel = zone.CFrame:PointToObjectSpace(center)
            if math.abs(rel.X) > zone.Size.X/2 or math.abs(rel.Z) > zone.Size.Z/2 then center = zone.Position end
        end
        -- The zone pivot can be high above terrain. Land on the lake floor.
        local params = RaycastParams.new()
        params.RespectCanCollide = true
        params.FilterDescendantsInstances = {workspace:FindFirstChild("World"), kit, localPlayer.Character}
        local hit = workspace:Raycast(center + Vector3.yAxis * 90, -Vector3.yAxis * 300, params)
        if hit and hit.Normal.Y > 0.6 then return hit.Position end
        -- Measured location of the lake spawn when the map has not streamed in yet.
        return Vector3.new(6420, 387.64, 120)
    end

    function mission.tundraSpots(list, markers, stage, strongest)
        local locations = workspace:FindFirstChild("Locations")
        local map = locations and locations:FindFirstChild("Tundra")
        local kit = map and map:FindFirstChild("MissionKit")
        local areas = kit and kit:FindFirstChild("Areas")
        local spots = kit and kit:FindFirstChild(strongest and "BossSpots" or "Spots")
        local points, wanted, pins = {}, {}, {}
        if (not areas or not spots) and stage ~= 2 then return points end
        local function clean(text)
            return mission.normalize(text):gsub("[%.!]+$", "")
        end
        for _, row in ipairs(list:GetChildren()) do
            local label = row:FindFirstChild("Text")
            if row:IsA("Frame") and row.Visible and label and label:IsA("TextLabel") and label.Visible then
                local caption = clean(label.Text):match("^exorcise the curse out by (.+)$")
                if caption then wanted[caption] = true end
            end
        end
        for _, pin in ipairs(markers:GetChildren()) do
            local under = pin:FindFirstChild("Under")
            if pin.Name == "Pin" and pin:IsA("GuiObject") and pin.Visible and under and under:IsA("TextLabel") then
                pins[clean(under.Text)] = true
            end
        end
        for _, spot in ipairs(areas and spots and spots:GetChildren() or {}) do
            local area = areas:FindFirstChild(tostring(spot:GetAttribute("Area")))
            if area and spot:IsA("BasePart") and tonumber(spot:GetAttribute("Zone")) == stage then
                local label = area:GetAttribute("Name") or area.Name
                local key = clean(label)
                if strongest or wanted[key] or pins[key] then
                    points[spot.Name] = {pos = spot.Position, label = label, pinned = pins[key] == true}
                end
            end
        end
        if not strongest and stage == 2 and (wanted["the frozen lake"] or pins["the frozen lake"]) then
            local found = false
            for _, point in pairs(points) do
                if clean(point.label) == "the frozen lake" then found = true end
            end
            if not found then
                points.Spot10 = {pos = Vector3.new(6420, 390.14, 120), label = "the frozen lake", pinned = pins["the frozen lake"]}
            end
        end
        return points
    end

    function mission.visitCamp(part, now)
        local points = mission.points or {}
        local point = points[mission.spot]
        if mission.lastVisit and now - mission.lastVisit > 1 then mission.arrived = nil end
        mission.lastVisit = now
        if (not mission.travelOnly or mission.phase == "objective") and point and mission.arrived and now - mission.arrived >= 15 then
            mission.checked[mission.spot] = now
            point = nil
        end
        if not point then
            mission.spot, mission.arrived = nil, nil
            local best = math.huge
            for key, candidate in pairs(points) do
                local previous = mission.checked[key]
                local rank = previous and (100000 + previous) or
                    ((candidate.pinned and 0 or 10000) + (candidate.pos - part.Position).Magnitude)
                if rank < best then best, mission.spot, point = rank, key, candidate end
            end
        end
        if not point then
            missionLabel.Text = mission.phase == "pursuit" and "Waiting for curse user marker" or "Waiting for objective or curse"
            return
        end
        local goal = point.pos + Vector3.yAxis * 3
        if (part.Position - goal).Magnitude > 9 then
            mission.arrived = nil
            if now >= (mission.nextTravel or 0) then
                mission.nextTravel = now + 1.5
                part.AssemblyLinearVelocity = Vector3.zero
                part.CFrame = CFrame.new(goal) * part.CFrame.Rotation
            end
            missionLabel.Text = "Traveling to " .. point.label
            return
        end
        mission.arrived = mission.arrived or now
        if mission.travelOnly then
            missionLabel.Text = point.label .. " / waiting for next objective"
            return
        end
        missionLabel.Text = point.label .. " / waiting " .. math.ceil(15 - (now - mission.arrived)) .. " s"
    end

    mission.forestSpots = {
        ["the dry ravine"] = Vector3.new(660, 235.22, 6560),
        ["the deep hollow"] = Vector3.new(710, 256.17, 6900),
        ["the foot of the cliff"] = Vector3.new(-115, 270.91, 6455),
        ["the sunken court"] = Vector3.new(35, 269.61, 6495),
        ["the north gorge"] = Vector3.new(120, 268.89, 6160),
        ["the broken arcade"] = Vector3.new(-590, 444.68, 6270),
        ["the colonnade"] = Vector3.new(-510, 442.47, 6500),
        ["the standing stones"] = Vector3.new(-690, 442.48, 6670),
        ["the terrace's edge"] = Vector3.new(-390, 441.70, 6710),
    }
    -- Crown pins carry the current target name even when there is no tracked pin ID.
    function mission.crownTarget(markers, expected)
        if not markers or not markers.Enabled then return end
        local shown = tostring(markers:GetAttribute("Shown") or "")
        local bossShown = ("," .. shown):find(",boss:%d+:") ~= nil
        -- Last-seen room pins reuse the crown artwork. Only a boss entry identifies an NPC.
        if not bossShown or (not expected and shown:find(",", 1, true)) then return end
        local singleBoss = not shown:find(",", 1, true)
        local found
        for _, pin in ipairs(markers:GetChildren()) do
            if pin.Name ~= "Pin" or not pin:IsA("GuiObject") or not pin.Visible then continue end
            local under = pin:FindFirstChild("Under")
            local icon = pin:FindFirstChild("Icon", true)
            local crown = icon and (icon:IsA("ImageLabel") or icon:IsA("ImageButton"))
                and icon.Image == "rbxassetid://93830898841247"
            if not (crown or (singleBoss and not icon)) or not under or not under:IsA("TextLabel") then continue end
            local label = mission.normalize(under.Text)
            if label == "" or label:match("%.%.+$") or (expected and label ~= expected) then continue end
            if found and found ~= label then return end
            found = label
        end
        return found
    end

    function mission.pursuitPoints(markers, list, job)
        local locations = workspace:FindFirstChild("Locations")
        local forest = job == "esc_forest" or job == "cu_forest" or job == "forest"
        mission.pursuitJob = job
        local map = locations and locations:FindFirstChild(forest and "Forest" or job == "cu_gymnasium" and "Gymnasium" or "Hospital")
        local kit = map and map:FindFirstChild("MissionKit")
        local areas = kit and kit:FindFirstChild("Areas")
        local boss = job == "forest" and markers:GetAttribute("Phase") == "boss"
        local spots = kit and kit:FindFirstChild(boss and "BossSpots" or "Spots")
        mission.pursuitZones = kit and kit:FindFirstChild("Zones")
        local points, labels = {}, {}
        if not areas then return points end
        for _, pin in ipairs(markers:GetChildren()) do
            local under = pin:FindFirstChild("Under")
            if pin.Name == "Pin" and pin:IsA("GuiObject") and pin.Visible and under and under:IsA("TextLabel") then
                labels[mission.normalize(under.Text)] = true
            end
        end
        local clue = list:FindFirstChild("Sub", true)
        local hint = clue and clue:IsA("TextLabel") and mission.normalize(clue.Text):gsub("%s", "") or ""
        if job == "forest" then
            local objectives = {}
            for _, row in ipairs(list:GetChildren()) do
                local caption = row:FindFirstChild("Text")
                if row:IsA("Frame") and row.Visible and caption and caption:IsA("TextLabel") and caption.Visible then
                    local key = mission.normalize(caption.Text):match("^exorcise the curse out by (.+)$")
                    if key then objectives[key] = true end
                end
            end
            if next(objectives) then
                local pinned = {}
                for key in pairs(objectives) do
                    if labels[key] then pinned[key] = true end
                end
                labels = next(pinned) and pinned or objectives
            end
        end
        local function wanted(key)
            local compact = key:gsub("%s", "")
            return labels[key] or ((not forest or not next(labels)) and
                (hint == "movementaround" .. compact or hint == "lastseen:" .. compact))
        end
        for _, area in ipairs(areas:GetChildren()) do
            local label = area:GetAttribute("Name")
            if area:IsA("BasePart") and type(label) == "string" then
                local key = mission.normalize(label)
                if wanted(key) then
                    local found = false
                    for _, spot in ipairs(spots and spots:GetChildren() or {}) do
                        if spot:IsA("BasePart") and spot:GetAttribute("Area") == (area:GetAttribute("Id") or area.Name) then
                            -- Hospital rooms reuse the same part name for multiple spawn locations.
                            points[spot] = {pos = spot.Position, label = label, pinned = labels[key]}
                            found = true
                        end
                    end
                    if not found and forest then
                        local params = RaycastParams.new()
                        params.RespectCanCollide = true
                        params.FilterDescendantsInstances = {kit, workspace:FindFirstChild("World"), localPlayer.Character}
                        local hit = workspace:Raycast(area.Position + Vector3.yAxis * 65, -Vector3.yAxis * 220, params)
                        if hit and hit.Normal.Y > 0.6 then
                            points[area] = {pos = hit.Position, label = label, pinned = labels[key]}
                        end
                    elseif not found then
                        points[area] = {pos = area.Position - Vector3.yAxis * 3, label = label, pinned = labels[key]}
                    end
                end
            end
        end
        -- Forest areas and spawn parts can both be outside the streaming radius.
        if forest and not next(points) then
            for key, pos in pairs(mission.forestSpots) do
                if wanted(key) then points[key] = {pos = pos, label = key, pinned = true} end
            end
            if not next(points) and (next(labels) or hint ~= "") and os.clock() >= (mission.nextForestStream or 0) then
                mission.nextForestStream = os.clock() + 4
                task.spawn(function()
                    pcall(function() localPlayer:RequestStreamAroundAsync(Vector3.new(-250, 300, 6492), 2) end)
                end)
            end
        end
        return points
    end

    function mission.inPursuit(model)
        local owner = model:GetAttribute("MissionTarget")
        local party = localPlayer:GetAttribute("MissionWith") or localPlayer.UserId
        if owner ~= nil and tostring(owner) ~= tostring(party) and tostring(owner) ~= tostring(localPlayer.UserId) then return false end
        local job = model:GetAttribute("Mission")
        local mapJob = mission.pursuitJob and mission.pursuitJob:gsub("^cu_", "")
        if job and job ~= mission.pursuitJob and job ~= mapJob then return false end
        if mapJob ~= "hospital" and model:GetAttribute("Faction") == "CurseUser"
            and not owner and job ~= mission.pursuitJob then return false end
        if owner or job then return true end
        local part = model:FindFirstChild("HumanoidRootPart")
        if not part or not part:IsA("BasePart") or not mission.pursuitZones then return false end
        for _, zone in ipairs(mission.pursuitZones:GetChildren()) do
            if zone:IsA("BasePart") then
                local offset = zone.CFrame:PointToObjectSpace(part.Position)
                local half = zone.Size * 0.5
                if math.abs(offset.X) <= half.X and math.abs(offset.Y) <= half.Y + 2
                    and math.abs(offset.Z) <= half.Z then return true end
            end
        end
        return false
    end

    function mission.crowdCandidate(model)
        if model:GetAttribute("Civilian") or model:GetAttribute("CrowdFight")
            or model:GetAttribute("CivilianName") or model:GetAttribute("StoryPerson") then return false end
        local faction = model:GetAttribute("Faction")
        local owner = model:GetAttribute("MissionCrowd")
        local seed = model:GetAttribute("CurseUserSeed")
        if not seed or (owner and owner ~= localPlayer.UserId) then return false end
        if faction == "CurseUser" then
            return owner == localPlayer.UserId or (model == mission.crowdTarget and seed == mission.crowdSeed)
        end
        return not faction and owner == localPlayer.UserId and model:GetAttribute("Disguised") == true
    end

    function mission.readCrowd(markers)
        local apartment = markers:GetAttribute("Job") == "crowd_apartment"
        local folder = entityFolder()
        local candidate, count, center, residents = nil, 0, Vector3.zero, 0
        for _, model in ipairs(folder and folder:GetChildren() or {}) do
            if model:GetAttribute("CrowdFight") == localPlayer.UserId then
                local part = model:FindFirstChild("HumanoidRootPart")
                if part then center += part.Position residents += 1 end
            elseif mission.crowdCandidate(model) and entityRoot(model, true) then
                candidate, count = model, count + 1
            end
        end
        mission.crowdTarget = count == 1 and candidate or nil
        mission.crowdSeed = mission.crowdTarget and candidate:GetAttribute("CurseUserSeed")
        mission.points, mission.travelOnly = {}, true
        if count == 0 then
            local destination
            if residents >= 4 then
                destination = center / residents
            else
                for _, pin in ipairs(markers:GetChildren()) do
                    local under = pin:FindFirstChild("Under")
                    if pin.Name == "Pin" and pin.Visible and under and mission.normalize(under.Text) == "the crowd" then
                        local distance = pin:FindFirstChild("Distance")
                        local studs = distance and tonumber((distance.Text:gsub(",", ""):match("%d+")))
                        local camera = workspace.CurrentCamera
                        local rootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
                        -- Stream the marker first so the owner-tagged crowd gives the actual destination.
                        if camera and studs and os.clock() >= (mission.nextCrowdStream or 0)
                            and tostring(markers:GetAttribute("Shown")):find("search:%d+:on") then
                            mission.nextCrowdStream = os.clock() + 3
                            local pixel = pin.AbsolutePosition
                            local ray = camera:ViewportPointToRay(pixel.X, pixel.Y)
                            task.spawn(function()
                                pcall(function() localPlayer:RequestStreamAroundAsync(ray.Origin + ray.Direction * studs, 2) end)
                            end)
                        end
                        local hall = Vector3.new(3862, 5.74659, 4019)
                        if apartment then
                            -- Observed crowd floor, independent of the route distance on the HUD.
                            destination = Vector3.new(1580, 51, -5972)
                        elseif rootPart and studs and math.abs((rootPart.Position - hall).Magnitude - studs) < 12 then
                            destination = hall
                        end
                        break
                    end
                end
            end
            if destination then mission.points.Crowd = {pos = destination, label = "the crowd", pinned = true} end
        end
        local area = apartment and "Apartment Complex" or "Undercity"
        mission.summary = area .. (count > 1 and " / ambiguous suspects"
            or count == 1 and " / curse user identified" or " / locating curse user")
        return "crowd", nil, 1
    end

    -- Resolve map-backed destinations even when a completed counter is still displayed.
    function mission.objectivePoints(markers, list, job, title, resolvedKit)
        local points, pins, tasks = {}, {}, {}
        local locations = workspace:FindFirstChild("Locations")
        if not locations then return points end
        local function key(text)
            return (mission.normalize(text):gsub("[%.!]+$", ""))
        end
        for _, pin in ipairs(markers:GetChildren()) do
            local under = pin:FindFirstChild("Under")
            if pin.Name == "Pin" and pin:IsA("GuiObject") and pin.Visible and under and under:IsA("TextLabel") then
                pins[key(under.Text)] = true
            end
        end
        for _, row in ipairs(list:GetChildren()) do
            local label, count = row:FindFirstChild("Text"), row:FindFirstChild("Count")
            if row:IsA("Frame") and row.Visible and label and label:IsA("TextLabel") and label.Visible
                and row.Name ~= "civilians" and row.Name ~= "aware" and row.Name ~= "invader" then
                local progress = count and count:IsA("TextLabel") and count.Visible and count.Text or ""
                local done, total = progress:match("(%d+)%s*/%s*(%d+)")
                if not total or tonumber(total) == 0 or tonumber(done) < tonumber(total) then
                    table.insert(tasks, key(label.Text))
                end
            end
        end
        local id = job:gsub("^cu_", ""):gsub("^crowd_", ""):gsub("[^%w]", "")
        local mapName = ({undercity = "undergroundcity", boiler = "boilerlevels"})[id] or id
        local kit = resolvedKit
        for _, map in ipairs(locations:GetChildren()) do
            if kit then break end
            local candidate = map:FindFirstChild("MissionKit")
            if candidate and (map.Name:lower() == mapName or key(candidate:GetAttribute("Region") or "") == title) then
                kit = candidate
                break
            end
        end
        if not kit then return points end
        local onward = markers:GetAttribute("Phase") == "onward"
        local nextZone = (tonumber(markers:GetAttribute("Stage")) or -2) + 1
        local slots = kit:FindFirstChild(markers:GetAttribute("Phase") == "boss" and "BossSpots" or "Spots")
        for _, group in ipairs({"Areas", "Zones"}) do
            local folder = kit:FindFirstChild(group)
            for _, area in ipairs(folder and folder:GetChildren() or {}) do
                if not area:IsA("BasePart") then continue end
                local label = key(area:GetAttribute("Name") or area.Name)
                if #label < 3 then continue end
                local matched = pins[label] and markers.Enabled
                if onward and group == "Zones" and tonumber(area:GetAttribute("Zone")) == nextZone then
                    matched = true
                end
                for _, caption in ipairs(tasks) do
                    if caption == label or caption:sub(-#label - 1) == " " .. label then
                        matched = true
                        break
                    end
                end
                if not matched then continue end
                local found = false
                for _, slot in ipairs(slots and slots:GetChildren() or {}) do
                    local zone = area:GetAttribute("Zone")
                    local belongs = group == "Areas" and slot:GetAttribute("Area") == (area:GetAttribute("Id") or area.Name)
                        or group == "Zones" and zone ~= nil and slot:GetAttribute("Zone") == zone
                    if belongs and slot:IsA("BasePart") then
                        points[slot] = {pos = slot.Position, label = label, pinned = pins[label]}
                        found = true
                    end
                end
                if not found and (group == "Areas" or onward) and os.clock() >= (mission.areaStreamAt or 0) then
                    mission.areaStreamAt = os.clock() + 2
                    local center = area.Position
                    task.spawn(function()
                        pcall(function() localPlayer:RequestStreamAroundAsync(center, 2) end)
                    end)
                end
                if not found and mapName == "forest" and label == "the hollow" then
                    points.Hollow = {pos = Vector3.new(35, 269.61, 6495), label = label, pinned = true}
                elseif not found and (group == "Areas" or onward) then
                    local params = RaycastParams.new()
                    params.FilterDescendantsInstances = {kit, workspace:FindFirstChild("World"), localPlayer.Character}
                    params.RespectCanCollide = true
                    local hit = workspace:Raycast(area.Position + Vector3.yAxis * 40, -Vector3.yAxis * 160, params)
                    if hit and hit.Normal.Y > 0.6 then
                        points[area] = {pos = hit.Position, label = label, pinned = pins[label]}
                    end
                end
            end
            if next(points) then break end
        end
        return points
    end

    function mission.sewerPoints(markers)
        local locations = workspace:FindFirstChild("Locations")
        local sewer = locations and locations:FindFirstChild("Sewer")
        local kit = sewer and sewer:FindFirstChild("MissionKit")
        local areas = kit and kit:FindFirstChild("Areas")
        local spots = kit and kit:FindFirstChild("Spots")
        local points = {}
        if not areas then return points end
        for _, pin in ipairs(markers:GetChildren()) do
            local under = pin:FindFirstChild("Under")
            if pin.Name ~= "Pin" or not pin.Visible or not under or not under:IsA("TextLabel") then continue end
            local caption = mission.normalize(under.Text)
            local prefix = caption:gsub("%.+$", "")
            for _, area in ipairs(areas:GetChildren()) do
                local label = mission.normalize(area:GetAttribute("Name") or area.Name)
                if label ~= caption and not (#prefix >= 8 and prefix ~= caption and label:sub(1, #prefix) == prefix) then continue end
                local found = false
                for _, spot in ipairs(spots and spots:GetChildren() or {}) do
                    if spot:IsA("BasePart") and spot:GetAttribute("Area") == (area:GetAttribute("Id") or area.Name) then
                        points[spot] = {pos = spot.Position, label = label, pinned = true}
                        found = true
                    end
                end
                if not found and area:IsA("BasePart") then
                    local params = RaycastParams.new()
                    params.FilterDescendantsInstances = {kit, workspace:FindFirstChild("World"), localPlayer.Character}
                    params.RespectCanCollide = true
                    local hit = workspace:Raycast(area.Position, -Vector3.yAxis * 100, params)
                    if hit and hit.Normal.Y > 0.6 then points[area] = {pos = hit.Position, label = label, pinned = true} end
                end
            end
        end
        return points
    end

    function mission.isEscort(job)
        return type(job) == "string" and job:match("^esc_.+") ~= nil
    end

    -- Arrival parts stream out during long rescues. Keep positions by map, not instance.
    mission.arrivals = {}
    function mission.recordArrival(part)
        if part.Name ~= "Arrival" or not part:IsA("BasePart") then return end
        local kit = part.Parent
        local map = kit and kit.Parent
        if kit and kit.Name == "MissionKit" and map and map.Parent == workspace:FindFirstChild("Locations") then
            mission.arrivals[map.Name] = part.Position
        end
    end
    do
        local locations = workspace:FindFirstChild("Locations")
        if locations then
            table.insert(connections, locations.DescendantAdded:Connect(mission.recordArrival))
            for _, map in ipairs(locations:GetChildren()) do
                local kit = map:FindFirstChild("MissionKit")
                local arrival = kit and kit:FindFirstChild("Arrival")
                if arrival then mission.recordArrival(arrival) end
            end
        end
    end

    function mission.resolveMap(job, title)
        local locations = workspace:FindFirstChild("Locations")
        if not locations then return end
        local id = job:gsub("^%w+_", ""):lower():gsub("[^%w]", "")
        id = ({undercity = "undergroundcity", boiler = "boilerlevels"})[id] or id
        local fallback
        for _, map in ipairs(locations:GetChildren()) do
            local kit = map:FindFirstChild("MissionKit")
            if kit then
                if title ~= "" and mission.normalize(kit:GetAttribute("Region") or "") == title then return kit end
                if map.Name:lower():gsub("[^%w]", "") == id then fallback = kit end
            end
        end
        return fallback
    end

    function mission.readRoute(markers, list, job, title, returning)
        local kit = mission.resolveMap(job, title)
        if mission.routeJob ~= job then
            mission.routeJob, mission.entrance = job, nil
            mission.routeStream = 0
        end
        local arrival = kit and kit:FindFirstChild("Arrival")
        if arrival then mission.recordArrival(arrival) end
        if kit then mission.entrance = mission.arrivals[kit.Parent.Name] or mission.entrance end
        mission.points = {}
        if returning and mission.entrance then return end
        if not returning and kit then
            mission.points = mission.objectivePoints(markers, list, job, title, kit)
            if not next(mission.points) and job == "esc_forest" then
                mission.points = mission.pursuitPoints(markers, list, job)
            end
        end
        if next(mission.points) or os.clock() < (mission.routeStream or 0) then return end
        local camera = workspace.CurrentCamera
        if not camera then return end
        for _, pin in ipairs(markers:GetChildren()) do
            if pin.Name ~= "Pin" or not pin.Visible then continue end
            local under = pin:FindFirstChild("Under")
            if returning and (not under or mission.normalize(under.Text) ~= "the entrance") then continue end
            local distance = pin:FindFirstChild("Distance")
            local studs = distance and tonumber((distance.Text:gsub(",", ""):match("%d+")))
            if not studs or studs < 50 then continue end
            local pixel = pin.AbsolutePosition
            local ray = camera:ViewportPointToRay(pixel.X, pixel.Y)
            local pos = ray.Origin + ray.Direction * studs
            mission.routeStream = os.clock() + 3
            task.spawn(function()
                pcall(function() localPlayer:RequestStreamAroundAsync(pos, 2) end)
            end)
        end
    end

    function mission.escortAlly()
        local folder = entityFolder()
        for _, model in ipairs(folder and folder:GetChildren() or {}) do
            if model:GetAttribute("MissionEscort") == localPlayer.UserId
                and model:GetAttribute("Faction") == "Ally" then
                return model, model:FindFirstChild("HumanoidRootPart")
            end
        end
    end

    function mission.escortStep(part, now)
        local ally, anchor = mission.escortAlly()
        if not anchor then
            if mission.points and next(mission.points) then mission.visitCamp(part, now)
            else missionLabel.Text = "Searching for injured ally" end
            return
        end
        for _, prompt in ipairs(ally:GetDescendants()) do
            if prompt:IsA("ProximityPrompt") and prompt.Enabled
                and (prompt.Name == "EscortUp" or prompt.Name:match("^Escort") or prompt.ActionText == "Help up") then
                mission.stepItem(part, now, prompt)
                return
            end
        end
        mission.releaseItem()
        if not mission.escortOut or ally:GetAttribute("KnockedDown") then
            missionLabel.Text = "Waiting for ally prompt"
            if (part.Position - anchor.Position).Magnitude > 6 and now >= (mission.nextItemMove or 0) then
                mission.nextItemMove = now + 1
                part.CFrame = CFrame.new(anchor.Position + Vector3.new(1, 2, 0))
            end
            return
        end
        local goal = mission.entrance
        if not goal then missionLabel.Text = "Waiting for map entrance" return end
        if (part.Position - goal).Magnitude > 5 and now >= (mission.nextItemMove or 0) then
            mission.nextItemMove = now + 1
            part.AssemblyLinearVelocity = Vector3.zero
            part.CFrame = CFrame.new(goal)
        end
        missionLabel.Text = "Waiting at the entrance"
    end

    function mission.itemPrompt()
        local world = workspace:FindFirstChild("World")
        local missions = world and world:FindFirstChild("Missions")
        local folder = missions and missions:FindFirstChild(mission.itemJob .. "_" .. localPlayer.UserId)
        if not folder then return end
        if mission.itemJob == "body_sewer" then
            local entities = entityFolder()
            local lift
            for _, model in ipairs(entities and entities:GetChildren() or {}) do
                if model:GetAttribute("MissionBody") == localPlayer.UserId then
                    local prompt = model:FindFirstChild("BodyLift", true)
                    if prompt and prompt:IsA("ProximityPrompt") and prompt.Enabled then lift = prompt end
                end
            end
            if mission.bodyDoor then
                local doors = folder:FindFirstChild("Doors")
                local door = doors and doors:FindFirstChild(mission.bodyReturn and "GalleryDoor" or "HallDoor")
                local prompt = door and door:FindFirstChild("Door", true)
                if prompt and prompt:IsA("ProximityPrompt") and prompt.Enabled then return prompt end
            end
            if mission.bodyReturn then return end
            return lift
        end
        if mission.itemDoor and mission.itemJob:match("^item_") then
            local doors = folder:FindFirstChild("Doors")
            local part = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
            local best, distance = nil, math.huge
            for _, prompt in ipairs(doors and doors:GetDescendants() or {}) do
                if part and prompt:IsA("ProximityPrompt") and prompt.Enabled and prompt.Name == "Door"
                    and prompt:GetAttribute("For") == localPlayer.UserId and prompt:GetAttribute("MissionPrompt") then
                    local parent = prompt.Parent
                    local pos = parent:IsA("Attachment") and parent.WorldPosition or parent:IsA("BasePart") and parent.Position
                    if pos and (pos - part.Position).Magnitude < distance then
                        best, distance = prompt, (pos - part.Position).Magnitude
                    end
                end
            end
            if best then return best end
        end
        for _, item in ipairs(folder:GetChildren()) do
            local handle = item:GetAttribute("MissionItem") and item:FindFirstChild("Handle")
            local prompt = handle and handle:FindFirstChild("ItemPrompt", true)
            if prompt and prompt:IsA("ProximityPrompt") and (prompt.Parent:IsA("BasePart") or prompt.Parent:IsA("Attachment"))
                and prompt:GetAttribute("MissionPrompt") and prompt:GetAttribute("For") == localPlayer.UserId then
                return prompt
            end
        end
    end

    function mission.releaseItem()
        local prompt = mission.holdingItem
        mission.holdingItem = nil
        if prompt and prompt.Parent then pcall(function() prompt:InputHoldEnd() end) end
    end

    function mission.stepItem(part, now, fallback)
        if mission.itemJob == "body_sewer" and mission.bodyReturn and not mission.bodyDoor then
            mission.releaseItem()
            local world = workspace:FindFirstChild("World")
            local missions = world and world:FindFirstChild("Missions")
            local folder = missions and missions:FindFirstChild("body_sewer_" .. localPlayer.UserId)
            local van = folder and folder:FindFirstChild("AuxiliaryVan")
            local stretcher = van and van:FindFirstChild("Stretcher", true)
            if stretcher and stretcher:IsA("BasePart") then
                local pos = stretcher.Position
                local dir = (pos - van:GetPivot().Position) * Vector3.new(1, 0, 1)
                local goal = pos + (dir.Magnitude > 0.01 and dir.Unit or Vector3.xAxis) * 4 + Vector3.yAxis
                if (part.Position - goal).Magnitude > 2 and now >= (mission.nextItemMove or 0) then
                    mission.nextItemMove = now + 1
                    part.AssemblyLinearVelocity = Vector3.zero
                    part.CFrame = CFrame.lookAt(goal, pos)
                end
                missionLabel.Text = "Delivering to the van"
            else
                mission.visitCamp(part, now)
            end
            return
        end
        if not fallback and mission.itemExit then
            local door = mission.itemDoor and mission.itemPrompt()
            if door and door.Name == "Door" then return mission.stepItem(part, now, door) end
            mission.releaseItem()
            local goal = mission.entrance
            if not goal then missionLabel.Text = "Waiting for map entrance" return end
            if (part.Position - goal).Magnitude > 4 and now >= (mission.nextItemMove or 0) then
                mission.nextItemMove = now + 1.5
                part.AssemblyLinearVelocity = Vector3.zero
                part.CFrame = CFrame.new(goal)
            end
            missionLabel.Text = "Returning item to the entrance"
            return
        end
        local prompt = fallback or mission.itemPrompt()
        if mission.holdingItem and mission.holdingItem ~= prompt then mission.releaseItem() end
        if not prompt then
            if mission.points and next(mission.points) then mission.visitCamp(part, now)
            else missionLabel.Text = "Waiting for item marker" end
            return
        end
        local pos = prompt.Parent:IsA("Attachment") and prompt.Parent.WorldPosition or prompt.Parent.Position
        if (pos - part.Position).Magnitude > prompt.MaxActivationDistance * 0.85 then
            mission.releaseItem()
            if now >= (mission.nextItemMove or 0) then
                mission.nextItemMove = now + 1
                part.AssemblyLinearVelocity = Vector3.zero
                part.CFrame = CFrame.new(pos + Vector3.new(0, 2.5, 1.5))
                mission.itemRetry = now + 0.45
            end
            missionLabel.Text = "Approaching " .. prompt.ObjectText
        elseif not prompt.Enabled then
            mission.releaseItem()
            missionLabel.Text = "Waiting for " .. prompt.ObjectText
        elseif mission.holdingItem then
            if now >= mission.itemRelease then
                mission.releaseItem()
                mission.itemRetry = now + 1
                missionLabel.Text = (mission.itemJob == "body_sewer" or mission.isEscort(mission.itemJob)) and "Checking objective" or "Checking seal"
            end
        elseif now >= (mission.itemRetry or 0) then
            mission.itemRetry = now + 1
            if pcall(function() prompt:InputHoldBegin() end) then
                mission.holdingItem = prompt
                mission.itemRelease = now + prompt.HoldDuration + 0.15
                missionLabel.Text = prompt.ActionText .. " " .. prompt.ObjectText
            end
        end
    end

    -- Search only the local player's active mission. Loot and door prompts share this folder.
    function mission.validObject(prompt, folder)
        if not prompt or not folder or not prompt:IsDescendantOf(folder)
            or not prompt:IsA("ProximityPrompt") or not prompt.Enabled
            or prompt:GetAttribute("For") ~= localPlayer.UserId or not prompt:GetAttribute("MissionPrompt")
            or prompt:GetAttribute("LootPrompt") or not prompt.Parent:IsA("BasePart") then return false end
        local item = prompt.Parent
        while item and item ~= folder do
            if item:GetAttribute("MissionItem") then return true end
            item = item.Parent
        end
        return prompt.Name == "ItemPrompt" or mission.normalize(prompt.ObjectText):find("cursed object", 1, true) ~= nil
    end

    function mission.checkObjects(now, mode, busy)
        local markers = gui:FindFirstChild("MissionMarkers")
        local job = markers and markers:GetAttribute("Job")
        local phase = markers and markers:GetAttribute("Phase")
        local cover = gui:FindFirstChild("MissionCover")
        if not mission.summary or not job or job == "" or busy or localPlayer.GameplayPaused
            or (cover and cover.Enabled) or phase == "done" or phase == "return" or phase == "failed"
            or phase == "complete" or markers:GetAttribute("Tracked") == "pin:item_exit"
            or (mode == "item" and (mission.itemExit or mission.itemPrompt())) then
            if mission.objectWatch and mission.objectWatch.prompt then mission.releaseItem() end
            mission.objectWatch = nil
            return
        end
        local key = job .. "/" .. mission.summary .. "/" .. (mission.objectLines or "")
        local watch = mission.objectWatch
        if not watch or watch.key ~= key then
            if watch and watch.prompt then mission.releaseItem() end
            mission.objectWatch = {key = key, nextScan = now + 15}
            return
        end
        if now < watch.nextScan then return end
        watch.nextScan = now + 2
        local world = workspace:FindFirstChild("World")
        local missions = world and world:FindFirstChild("Missions")
        local folder = missions and missions:FindFirstChild(job .. "_" .. localPlayer.UserId)
        if watch.prompt and mission.validObject(watch.prompt, folder) and now < watch.deadline then return end
        if watch.prompt then
            mission.releaseItem()
            watch.prompt, watch.nextScan = nil, now + 15
            return
        end
        if not folder then return end
        for _, prompt in ipairs(folder:GetDescendants()) do
            if mission.validObject(prompt, folder) then
                watch.folder, watch.prompt = folder, prompt
                watch.deadline = now + math.max(10, 2 * prompt.HoldDuration + 4)
                mission.nextItemMove, mission.itemRetry = nil, nil
                break
            end
        end
    end

    function mission.isExorcism(list)
        for _, row in ipairs(list:GetChildren()) do
            if not row:IsA("Frame") or not row.Visible then continue end
            local label = row:FindFirstChild("Text")
            if not label or not label:IsA("TextLabel") or not label.Visible then continue end
            local line = mission.normalize(label.Text)
            if row.Name:match("^onward%d*$") or (row.Name:match("^curse%d*$") and line:match("^exorcise "))
                or (row.Name:match("^clear%d*$") and line:match("^clear "))
                or (row.Name == "boss" and line:find("strongest curse", 1, true)) then
                return true
            end
        end
        return false
    end

    function mission.read()
        mission.points, mission.travelOnly = nil, false
        local mode, target, stage = mission.readPrimary()
        local markers = gui:FindFirstChild("MissionMarkers")
        local job = markers and markers:GetAttribute("Job")
        local phase = markers and markers:GetAttribute("Phase")
        if not mission.summary or not job or job == "" then return mode, target, stage end
        if phase == "done" or phase == "complete" or phase == "return" or phase == "failed" then return end
        if mode == "item" then return mode, target, stage end
        if phase ~= "onward" and (mode == "crowd" or (mission.points and next(mission.points))) then
            return mode, target, stage
        end
        local screen = gui:FindFirstChild("Missions")
        local rootPanel = screen and screen:FindFirstChild("Root")
        local panel = rootPanel and rootPanel:FindFirstChild("Objectives")
        local list = panel and panel:FindFirstChild("List")
        local title = panel and panel:FindFirstChild("TitleText")
        if not list or not title then return mode, target, stage end
        local mapTitle = mission.normalize(title.Text)
        if (not mode or mode == "forest" or mode == "tundra") and mission.isExorcism(list) then
            mission.readRoute(markers, list, job, mapTitle, false)
            mission.travelOnly = phase == "onward"
            return "objective", job, tonumber(markers:GetAttribute("Stage"))
        end
        local points = mission.objectivePoints(markers, list, job, mapTitle)
        if job == "hospital" and (phase == "hunt" or phase == "boss") then
            mission.points = points
            return "objective", job, tonumber(markers:GetAttribute("Stage"))
        end
        if next(points) then
            mission.points = points
            mission.travelOnly = phase == "onward"
            if not mode or mission.travelOnly then
                return "objective", job, tonumber(markers:GetAttribute("Stage"))
            end
        end
        return mode, target, stage
    end

    function mission.readPrimary()
        mission.summary = nil
        local pg = localPlayer:FindFirstChildOfClass("PlayerGui")
        local screen = pg and pg:FindFirstChild("Missions")
        local panel = screen and screen:FindFirstChild("Root")
        local objectives = panel and panel:FindFirstChild("Objectives")
        local title = objectives and objectives:FindFirstChild("TitleText")
        local list = objectives and objectives:FindFirstChild("List")
        if not list or not title or not screen.Enabled or not panel.Visible
            or not objectives.Visible or not list.Visible or not title.Visible then return end
        local lines = {title.Text}
        local progress = ""
        local cleared, strongest, goLake = false, false, false
        for _, row in ipairs(list:GetChildren()) do
            if row:IsA("Frame") and row.Visible then
                local label = row:FindFirstChild("Text")
                local count = row:FindFirstChild("Count")
                if label and label:IsA("TextLabel") and label.Visible then
                    if row.Name ~= "invader" then table.insert(lines, label.Text) end
                    if mission.normalize(label.Text):match("^go down to the frozen lake") then goLake = true end
                    if row.Name == "boss" and mission.normalize(label.Text) == "exorcise the strongest curse" then strongest = true end
                    if count and count:IsA("TextLabel") and count.Visible then
                        progress = " / " .. label.Text .. " " .. count.Text
                        if row.Name:match("^clear%d*$") then
                            local done, total = count.Text:match("(%d+)%s*/%s*(%d+)")
                            cleared = total ~= nil and tonumber(total) > 0 and tonumber(done) >= tonumber(total)
                        end
                    end
                end
            end
        end
        mission.objectLines = table.concat(lines, "\n")
        local markers = pg:FindFirstChild("MissionMarkers")
        local phase = markers and markers:GetAttribute("Phase")
        local stage = markers and markers:GetAttribute("Stage")
        local job = markers and markers:GetAttribute("Job")
        local name = mission.normalize(title.Text)
        if name == "" then return end
        mission.summary = title.Text .. (phase and (" / " .. tostring(phase)) or "")
            .. (stage and (" / Stage " .. tostring(stage)) or "") .. progress
        if mission.isEscort(job) then
            mission.itemJob, mission.itemExit = job, false
            local out = list:FindFirstChild("esc_out")
            local down = list:FindFirstChild("esc_down")
            mission.escortOut = out and out.Visible and not (down and down.Visible)
            mission.readRoute(markers, list, job, name, mission.escortOut)
            return "item", job, 1
        end
        if job == "body_sewer" then
            mission.itemJob, mission.itemExit = job, false
            local tracked = markers:GetAttribute("Tracked") or ""
            mission.bodyDoor = tostring(markers:GetAttribute("Route")):find(":door:", 1, true) ~= nil
            -- The van stays pinned after a drop. Only the carry row confirms possession.
            local carry = list:FindFirstChild("body_carry")
            local lift = list:FindFirstChild("body_lift")
            mission.bodyReturn = carry ~= nil and carry.Visible and not (lift and lift.Visible)
            mission.points = mission.sewerPoints(markers)
            if mission.bodyReturn and not mission.bodyDoor then
                mission.points.Entrance = {pos = Vector3.new(-3268, 4.94, 3112), label = "the entrance", pinned = true}
            end
            return "item", mission.bodyReturn and "deliver" or tracked, tonumber(stage) or 1
        end
        if type(job) == "string" and job:match("^item_.+") then
            mission.itemJob = job
            local out = list:FindFirstChild("item_out")
            mission.itemExit = markers:GetAttribute("Tracked") == "pin:item_exit" or (out and out.Visible)
            mission.itemDoor = tostring(markers:GetAttribute("Route")):find(":door:", 1, true) ~= nil
            mission.readRoute(markers, list, job, name, mission.itemExit)
            if not mission.itemExit and not next(mission.points) then
                if job == "item_sewer" then mission.points = mission.sewerPoints(markers)
                elseif job == "item_hospital" then mission.points = mission.pursuitPoints(markers, list, job) end
            end
            return "item", mission.itemExit and "exit" or "search", tonumber(stage) or 1
        end
        if (job == "crowd_undercity" and name == "the undercity")
            or (job == "crowd_apartment" and name == "the apartment complex") then
            if phase == "done" or phase == "complete" or phase == "failed" or phase == "return" then return end
            return mission.readCrowd(markers)
        end
        mission.crowdTarget, mission.crowdSeed = nil, nil
        if (job == "cu_hospital" and name == "the underground hospital")
            or (job == "cu_forest" and name == "the sunken wood")
            or (job == "cu_gymnasium" and name == "the school gymnasium") then
            if phase == "done" or phase == "complete" or phase == "return" or phase == "failed" or cleared then return end
            local searching, target
            for _, raw in ipairs(lines) do
                local line = mission.normalize(raw)
                -- A fleeing curse user switches from "Put down NAME" to "Find NAME".
                if line == "find the curse user" then
                    searching = true
                elseif line ~= "find them before they find you" then
                    target = line:match("^put down (.+)$") or line:match("^put (.+) down$") or line:match("^find (.+)$") or target
                end
            end
            local crown = mission.crownTarget(markers, target)
            target = target or crown
            if not searching and not target and phase ~= "hunt" then return end
            if job == "cu_gymnasium" and crown and os.clock() >= (mission.nextGymStream or 0) then
                mission.nextGymStream = os.clock() + 5
                local folder = entityFolder()
                local loaded = false
                for _, model in ipairs(folder and folder:GetChildren() or {}) do
                    if model:GetAttribute("MissionTarget") == localPlayer.UserId
                        and mission.normalize(model:GetAttribute("CurseUserName") or "") == crown
                        and model:FindFirstChild("HumanoidRootPart") then loaded = true break end
                end
                if not loaded then
                    local locations = workspace:FindFirstChild("Locations")
                    local gym = locations and locations:FindFirstChild("Gymnasium")
                    local kit = gym and gym:FindFirstChild("MissionKit")
                    local arrival = kit and kit:FindFirstChild("Arrival")
                    if arrival and arrival:IsA("BasePart") then
                        task.spawn(function()
                            pcall(function() localPlayer:RequestStreamAroundAsync(arrival.Position, 2) end)
                        end)
                    end
                end
            end
            mission.points = mission.pursuitPoints(markers, list, job)
            mission.travelOnly = false
            return "pursuit", target, tonumber(stage) or 1
        end
        if job == "tundra" and name == "the frozen camp" then
            if phase == "complete" or phase == "return" or phase == "failed" then return end
            -- A completed camp counter can coexist with the next travel instruction.
            local lakePin = false
            for _, pin in ipairs(markers:GetChildren()) do
                local under = pin:FindFirstChild("Under")
                if pin.Name == "Pin" and pin.Visible and under and mission.normalize(under.Text) == "the frozen lake" then
                    lakePin = true
                    break
                end
            end
            local lakeCounter = list:FindFirstChild("clear2")
            mission.travelOnly = not strongest and (goLake or (cleared and lakePin and tonumber(stage) == 1))
                and not (lakeCounter and lakeCounter.Visible and tonumber(stage) == 2)
            if mission.travelOnly then
                mission.points = {Lake = {pos = mission.lakeDestination(), label = "the frozen lake", pinned = true}}
                mission.summary = "Go down to the frozen lake"
                return "tundra", "lake transfer", 2
            end
            -- The strongest curse can appear before the graves search is complete.
            if tonumber(stage) == 2 and not cleared then
                for _, line in ipairs(lines) do
                    if mission.normalize(line):match("^exorcise the curse out by the snowed%-in graves[%.!]*$") then
                        local points = mission.tundraSpots(list, markers, 2, false)
                        -- Barrow streams out at the lake. Use the measured Spot9 until it loads.
                        mission.points = {Spot9 = points.Spot9 or {
                            pos = Vector3.new(5700, 485.79248, 360),
                            label = "the snowed-in graves",
                            pinned = true,
                        }}
                        return "tundra", nil, 2
                    end
                end
            end
            if not tonumber(stage) or (cleared and not strongest) then return end
            local zone = strongest and 2 or tonumber(stage)
            mission.points = mission.tundraSpots(list, markers, zone, strongest)
            return "tundra", nil, zone
        end
        if job == "forest" or name == "the sunken wood" then
            if job == "forest" and name == "the sunken wood" and tonumber(stage)
                and (strongest or not cleared) and phase ~= "done" and phase ~= "complete" and phase ~= "return" and phase ~= "failed" then
                mission.travelOnly = false
                mission.points = mission.pursuitPoints(markers, list, job)
                if strongest then
                    mission.summary = title.Text .. " / Exorcise the strongest curse"
                    return "forest", nil, 2
                end
                return "forest", nil, tonumber(stage)
            end
            return
        end
        return mission.parse(lines)
    end
    -- Ambushers do not carry the normal Mission or MissionStage attributes.
    -- Return nil for ordinary entities and false for another player's ambusher.
    function mission.invader(model)
        local owner = model:GetAttribute("InvaderFor") or model:GetAttribute("Invader")
        if not owner then return nil end
        return tostring(owner) == tostring(localPlayer.UserId)
            and model:GetAttribute("Faction") == "CurseUser"
            and not model:GetAttribute("Civilian") and not model:GetAttribute("StoryPerson")
    end
    function mission.allowed(model)
        if mission.phase == "item" and mission.isEscort(mission.itemJob) then return false end
        if mission.phase == "item" and mission.itemJob == "body_sewer" and mission.bodyReturn then return false end
        if not model or not model.Parent then return false end
        local invader = mission.invader(model)
        if invader ~= nil then return invader end
        if mission.phase == "crowd" then
            return model == mission.crowdTarget and mission.crowdCandidate(model)
        end
        local faction = model:GetAttribute("Faction")
        if faction ~= "Curse" and faction ~= "CurseUser" then return false end
        if mission.phase == "objective" then
            if mission.travelOnly then return false end
            if faction ~= "Curse" or model:GetAttribute("Mission") ~= mission.target
                or model:GetAttribute("Civilian") or model:GetAttribute("StoryPerson") then return false end
            local owner = model:GetAttribute("MissionTarget") or model:GetAttribute("For")
            if owner and owner ~= localPlayer.UserId and owner ~= localPlayer:GetAttribute("MissionWith") then return false end
            local stage = tonumber(model:GetAttribute("MissionStage"))
            return not stage or stage == mission.stage
        end
        if mission.phase == "item" then
            if mission.itemExit then return false end
            if faction == "CurseUser" then
                return mission.itemJob:match("^item_") and model:GetAttribute("MissionThief") == localPlayer.UserId
                    and not model:GetAttribute("Civilian") and not model:GetAttribute("StoryPerson")
            end
            if faction ~= "Curse" or model:GetAttribute("Mission") ~= mission.itemJob then return false end
            local owner = model:GetAttribute("MissionTarget") or model:GetAttribute("For")
            if owner and owner ~= localPlayer.UserId and owner ~= localPlayer:GetAttribute("MissionWith") then return false end
            return not model:GetAttribute("Civilian") and not model:GetAttribute("StoryPerson")
        end
        if mission.phase == "pursuit" then
            return mission.inPursuit(model)
        end
        if mission.phase == "tundra" then
            return not mission.travelOnly and faction == "Curse" and model:GetAttribute("Mission") == "tundra"
                and tonumber(model:GetAttribute("MissionStage")) == mission.stage
        end
        if mission.phase == "forest" then
            return mission.stage ~= nil and model:GetAttribute("Mission") == "forest"
                and tonumber(model:GetAttribute("MissionStage")) == mission.stage
        end
        return mission.phase == "hunt" and mission.target ~= nil
    end
    function mission.matches(model, name)
        if mission.phase == "item" and mission.isEscort(mission.itemJob) then return false end
        if mission.phase == "item" and mission.itemJob == "body_sewer" and mission.bodyReturn then return false end
        local invader = mission.invader(model)
        if invader ~= nil then return invader end
        if mission.phase == "crowd" or mission.phase == "item" or mission.phase == "objective" then return mission.allowed(model) end
        if mission.phase == "pursuit" then
            if not mission.allowed(model) then return false end
            return model:GetAttribute("Faction") == "Curse" or not mission.target
                or mission.normalize(model:GetAttribute("CurseUserName") or name) == mission.target
        end
        return mission.allowed(model) and (mission.phase == "forest" or mission.phase == "tundra" or mission.target == mission.normalize(name))
    end
    function mission.halt()
        mission.releaseItem()
        local walker = mission.walker
        if walker and walker.Parent then walker:Move(Vector3.zero) end
        mission.walker = nil
        mission.nextMove = 0
    end
    function mission.walk(hum, part, now)
        if not mission.explore or now < mission.nextMove then return end
        if mission.last and (mission.last - part.Position).Magnitude < 1 then mission.heading = -(mission.heading or part.CFrame.LookVector) end
        mission.last = part.Position
        mission.nextMove = now + 0.85
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = {hum.Parent}
        params.RespectCanCollide = true
        local start = part.Position
        local function cell(pos)
            return math.round(pos.X/12) .. "/" .. math.round(pos.Y/10) .. "/" .. math.round(pos.Z/12)
        end
        mission.visits[cell(start)] = now
        local best, score
        for i = 0, 11 do
            local angle = math.pi * i / 6
            local dir = Vector3.new(math.cos(angle), 0, math.sin(angle))
            local point = start + dir * 14
            local clear = not workspace:Raycast(start, dir * 15, params)
            for step = 1, 4 do
                if not clear then break end
                local floor = workspace:Raycast(start + dir * (step * 3.5), -Vector3.yAxis * 7, params)
                clear = floor and floor.Normal.Y > 0.65
            end
            if clear then
                local rank = math.min(90, now - (mission.visits[cell(point)] or -100)) + dir:Dot(mission.heading or part.CFrame.LookVector) * 2
                if not score or rank > score then best, score = dir, rank end
            end
        end
        if best then
            mission.heading, mission.walker = best, hum
            mission.visits[cell(start + best * 14)] = now
            hum:MoveTo(start + best * 14)
        else
            mission.halt()
            mission.nextMove = now + 1
            missionLabel.Text = "No clear route"
        end
    end
    function mission.civilianNear(position)
        local folder = entityFolder()
        for _, model in ipairs(folder and folder:GetChildren() or {}) do
            if model:GetAttribute("Faction") == "Civilian" or model:GetAttribute("StoryPerson") then
                local part = model:FindFirstChild("HumanoidRootPart")
                if part and part:IsA("BasePart") and (part.Position - position).Magnitude < 30
                    and ((mission.phase ~= "pursuit" and mission.target ~= "hospital") or math.abs(part.Position.Y - position.Y) < 10) then return true end
            end
        end
        return false
    end
    local pvp = {enabled = false, respectRetreat = true, settings = {
        Depth = DEFAULT_DEPTH, ["Return after death"] = true, ["Auto equip weapon"] = true,
        ["Auto M1"] = true, ["Auto Crit"] = true, ["Use skills"] = true, skills = {}, follow = true,
    }}
    sessionInfo.pvp = pvp
    local farmEnabled  = false
    -- An empty name selects the nearest eligible NPC of any type.
    local selectedName = ""
    local currentTarget
    local originPart, originFrame
    local scanDue = true
    local selectedSkills = {}

    local autoCrit = true
    local skillButton, skillBody, skillArrow = fold(farmSettings, "Skills to use")
    local skillSummary = note(farmSettings, "No skills selected")
    skillButton.LayoutOrder, skillBody.LayoutOrder, skillSummary.LayoutOrder = 1, 2, 3

    local bossPanel = section(farms, 1, "Boss farm")
    note(bossPanel, "keep roblox focused for max efficiency")
    local bossStatus = note(bossPanel, "Idle")
    local bossMode, bossName = false, bossNames[1]
    local bossRoot, heldPrompt, releaseAt, retryAt, challenged, fighting, previousOpponent
    local function releaseChallenge()
        local prompt = heldPrompt
        heldPrompt = nil
        if prompt and prompt.Parent then pcall(function() prompt:InputHoldEnd() end) end
    end
    -- Keep the return point across challenge cleanup and character replacement.
    local returnPoint = {}
    local function rememberDeath(part)
        if not (bossMode or farmEnabled or mission.enabled or pvp.enabled) or returnPoint.pending or not returnPoint.last then return end
        local position = returnPoint.last
        if part and part == returnPoint.root and part.Position.Y > workspace.FallenPartsDestroyHeight + 2 then
            position = part.Position
        end
        returnPoint.pending = position
    end
    local function arriveAtBoss(part)
        local position = returnPoint.pending
        if position and not sessionInfo.activeFarm()["Return after death"] then
            returnPoint = {root = part, last = part.Position}
            bossStatus.Text = "Waiting for " .. bossName
            return
        end
        part.AssemblyLinearVelocity = Vector3.zero
        part.AssemblyAngularVelocity = Vector3.zero
        part.CFrame = position and CFrame.new(position) or bossLocations[bossName]
        returnPoint = {root = part, last = part.Position}
        bossStatus.Text = position and "Returned to death location" or ("Traveling to " .. bossName)
    end
    local loot, lastFightPosition
    local function resetChallenge()
        if loot then loot.listener:Disconnect() end
        loot, lastFightPosition = nil, nil
        releaseChallenge()
        bossRoot, challenged, fighting, retryAt = nil, nil, nil, 0
        bossStatus.Text = "Idle"
    end
    local displayNames = {}

    local function rows(body, callback)
        local controls, names = {}, {}
        return function(items, checked, prefix)
            names = items
            for i, name in ipairs(items) do
                if not controls[i] then
                    controls[i] = button(body, "", function()
                        if names[i] then callback(names[i]) end
                    end)
                end
                controls[i].Visible = true
                local label = (body == npcBody and displayNames[name]) or name
                local mark  = prefix and prefix(name) or (checked[name] and "[x] " or "[ ] ")
                controls[i].Text = mark .. label
            end
            for i = #items + 1, #controls do controls[i].Visible = false end
        end
    end

    local function chooseTarget(name)
        if not applyingProfile then pvp.stop() end
        if mission.enabled and not applyingProfile then controls["Auto play mission"].set(false) end
        if bossMode and not applyingProfile then controls["Boss farm"].set(false) end
        selectedName = name
        currentTarget = nil
        scanDue = true
        npcBody.Visible = false
        npcArrow.Text = "+"
        npcSummary.Text = displayNames[name] or (name == "" and "Any NPC" or name)
    end
    controls["Farm target"] = {
        get = function() return selectedName end,
        set = chooseTarget,
        valid = function(value) return type(value) == "string" end,
    }
    local showNpcs = rows(npcBody, chooseTarget)
    local nearestButton = button(farmPanel, "Farm nearest", function()
        chooseTarget("")
        if not farmEnabled then controls["Enable farm"].set(true) end
    end)
    nearestButton.LayoutOrder = -1

    local showSkills = rows(skillBody, function(name)
        selectedSkills[name] = not selectedSkills[name] or nil
        sessionInfo.editFarm("skills", selectedSkills, false)
    end)

    -- Record each part's original collision flag, including parts equipped mid-farm.
    local heldHumanoid, oldAutoRotate
    local collisions = {}
    local function releasePose()
        if heldHumanoid and heldHumanoid.Parent then
            heldHumanoid.AutoRotate = oldAutoRotate
        end
        heldHumanoid = nil
        for part, original in pairs(collisions) do
            if part.Parent then part.CanCollide = original end
        end
        table.clear(collisions)
    end

    local function alignRoot(playerRoot, npcRoot)
        playerRoot.AssemblyLinearVelocity = Vector3.zero
        playerRoot.AssemblyAngularVelocity = Vector3.zero
        playerRoot.CFrame = underNpc(npcRoot.CFrame)
    end

    local function holdPose(character, humanoid, playerRoot, npcRoot)
        if heldHumanoid ~= humanoid then
            releasePose()
            heldHumanoid = humanoid
            oldAutoRotate = humanoid.AutoRotate
        end
        humanoid.AutoRotate = false
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                if collisions[part] == nil then collisions[part] = part.CanCollide end
                part.CanCollide = false
            end
        end
        for part, original in pairs(collisions) do
            if not part:IsDescendantOf(character) then
                if part.Parent then part.CanCollide = original end
                collisions[part] = nil
            end
        end
        alignRoot(playerRoot, npcRoot)
    end

    -- Run only from the validated target step, with no queued input after stopping.
    local nextClick, clickStatus = 0, nil
    local nextCrit = 0
    local function stopM1()
        nextClick, clickStatus = 0, nil
    end
    function sessionInfo.critActive()
        return autoCrit
    end
    local function stepAttacks(now)
        local useCrit = mission.phase ~= "crowd" and sessionInfo.critActive()
        if not autoM1 and not useCrit then return end
        if now >= nextClick then
            nextClick = now + M1_INTERVAL
            -- Give R its own attack slot so it never competes with a click in the same frame.
            if useCrit and now >= nextCrit then
                clickStatus = inputBlocked(true)
                if not clickStatus then
                    nextCrit = now + CRIT_INTERVAL
                    clickStatus = sendInput(false, CRIT_KEY)
                end
            elseif autoM1 then
                clickStatus = sendInput(true)
            else
                clickStatus = nil
            end
        end
        return clickStatus
    end

    local skillCursor = 0
    local skillConn = nil
    local function startSkills()
        if skillConn then return end
        skillConn = task.spawn(function()
            while useSkills and (farmEnabled or bossMode or mission.enabled or pvp.enabled) do
                if pvp.enabled then
                    local _, _, model = pvp.resolve()
                    if not model or model ~= currentTarget or retreat then break end
                end
                if mission.enabled and not mission.allowed(currentTarget) then break end
                local character = localPlayer.Character
                local backpack = localPlayer:FindFirstChildOfClass("Backpack")
                local names = {}
                for name in pairs(sessionInfo.activeFarm().skills) do table.insert(names, name) end
                table.sort(names)
                if #names > 0 and character then
                    skillCursor = (skillCursor % #names) + 1
                    local name = names[skillCursor]
                    local tool = character:FindFirstChild(name) or (backpack and backpack:FindFirstChild(name))
                    if tool and tool:IsA("Tool") then
                        tool.Parent = character
                        tool:Activate()
                    end
                end
                task.wait(SKILL_INTERVAL)
            end
            skillConn = nil
        end)
    end
    local function stopSkills()
        if skillConn then
            task.cancel(skillConn)
            skillConn = nil
        end
    end

    sessionInfo.damageWatch = {}
    local function pauseFarm()
        table.clear(sessionInfo.damageWatch)
        sessionInfo.farmTarget = nil
        if heldHumanoid then releasePose() end
        stopM1()
        stopSkills()
    end

    function mission.gripReady(model)
        local pg = localPlayer:FindFirstChildOfClass("PlayerGui")
        local gui = pg and pg:FindFirstChild("GripPromptGui")
        local root = gui and gui:FindFirstChild("Root")
        local name = model:GetAttribute("CurseUserName") or model:GetAttribute("DisplayName")
        if not name or name == "" or not root or not gui.Enabled or not root.Visible then return false end
        for _, prompt in ipairs(root:GetChildren()) do
            if prompt.Name == "Prompt" and prompt.Visible then
                local body = prompt:FindFirstChild("Body")
                local action = body and body:FindFirstChild("Action", true)
                local object = body and body:FindFirstChild("Object", true)
                local letter = body and body:FindFirstChild("Letter", true)
                if action and action.Text == "Grip" and object and object.Text == name
                    and letter and letter.Text == "B" then return true end
            end
        end
        return false
    end

    function mission.finishTarget(model, part, npc, now)
        if not model:GetAttribute("KnockedDown") or model:GetAttribute("Faction") ~= "CurseUser"
            or players:GetPlayerFromCharacter(model) or model:GetAttribute("Civilian") then return false end
        pauseFarm()
        if mission.gripping ~= model or now >= (mission.gripRetry or 0) then
            mission.gripping = model
            mission.gripRetry = now + 2
            mission.gripAt = now + 0.35
            local pos = npc.Position
            local stand = pos + Vector3.new(0, 2.5, 2)
            part.AssemblyLinearVelocity = Vector3.zero
            part.AssemblyAngularVelocity = Vector3.zero
            part.CFrame = CFrame.lookAt(stand, stand - Vector3.zAxis)
        end
        statusLabel.Text = "Waiting for Grip"
        if now >= mission.gripAt and (part.Position - npc.Position).Magnitude <= 6 and mission.gripReady(model) then
            local blocked = sendInput(false, 0x42)
            statusLabel.Text = blocked or "Gripping curse user"
            if not blocked then
                mission.gripAt = math.huge
                mission.gripRetry = now + 6
            end
        elseif mission.gripAt == math.huge then
            statusLabel.Text = "Gripping curse user"
        end
        return true
    end

    sessionInfo.pauseForRecovery = pauseFarm
    local knock
    local function releaseKnock()
        recovery.release(knock)
        recovery.knocking = false
        knock = nil
    end
    local function stopFarm(goBack)
        releaseKnock()
        pauseFarm()
        if originPart and goBack and not retreat and not currentTrip and not dash
            and originPart.Parent and originPart.Parent == localPlayer.Character and not originPart.Anchored then
            local hum = originPart.Parent:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                originPart.AssemblyLinearVelocity = Vector3.zero
                originPart.AssemblyAngularVelocity = Vector3.zero
                originPart.CFrame = originFrame
            end
        end
        originPart, originFrame = nil, nil
    end

    -- NPC and skill selection
    local function collectTools()
        local names, seen = {}, {}
        local function scan(container)
            if not container then return end
            for _, tool in ipairs(container:GetChildren()) do
                if tool:IsA("Tool") and not seen[tool.Name] then
                    seen[tool.Name] = true
                    table.insert(names, tool.Name)
                end
            end
        end
        scan(localPlayer:FindFirstChildOfClass("Backpack"))
        scan(localPlayer.Character)
        table.sort(names)
        return names
    end

    function sessionInfo.activeFarm()
        if pvp.enabled then return pvp.settings end
        return banks[mission.enabled and "Mission farm" or bossMode and "Boss farm" or "NPC farm"]
    end
    local function syncFarm()
        local active = sessionInfo.activeFarm()
        depth = active.Depth
        autoEquip = active["Auto equip weapon"]
        autoM1 = active["Auto M1"]
        autoCrit = active["Auto Crit"]
        useSkills = active["Use skills"]
        if not useSkills then skillCursor = 0 stopSkills() end
        if not autoM1 and not autoCrit then stopM1() end
        clickStatus = nil
    end
    function sessionInfo.paintFarm()
        painting = true
        local view = banks[scope]
        for _, key in ipairs(keys) do controls[key].set(view[key]) end
        selectedSkills = view.skills
        painting = false
        scanDue = true
        syncFarm()
    end
    function sessionInfo.editFarm(key, value, follow)
        if painting or applyingProfile then return end
        for name, bank in pairs(banks) do
            if scope == "All farms" or scope == name then
                if key == "skills" then
                    bank.skills = table.clone(value)
                    bank.follow = follow
                else
                    bank[key] = value
                end
            end
        end
        selectedSkills = banks[scope].skills
        syncFarm()
    end
    function sessionInfo.saveFarms()
        local saved = {}
        for name, bank in pairs(banks) do saved[name] = copySettings(bank) end
        return saved
    end
    function sessionInfo.knockChoice(value)
        if value == "Die" or value == "Death" then return "Reset" end
        if value == nil or value == "Auto" or value == "Safezone" then return "Go to safezone" end
        return value
    end
    function sessionInfo.readFarms(saved, values)
        local result = {}
        for _, name in ipairs({"All farms", "NPC farm", "Boss farm", "Mission farm"}) do
            local source = saved and (saved[name] or saved["All farms"]) or values
            source["When knocked"] = sessionInfo.knockChoice(source["When knocked"])
            if source["Return after death"] == nil then source["Return after death"] = true end
            for _, key in ipairs(keys) do assert(controls[key].valid(source[key])) end
            for key, value in pairs(source.skills or {}) do assert(type(key) == "string" and value == true) end
            result[name] = copySettings(source)
            if not saved and name == "Boss farm" then result[name].follow = true end
        end
        return result
    end
    local function confirmedInfiniteLives()
        local lifeMode = localPlayer:GetAttribute("LifeMode")
        local mode = type(lifeMode) == "string" and lifeMode:lower():gsub("[%s_%-]", "")
        return controls["Life mode"].get() == "Infinite lives"
            and (mode == "infinite" or mode == "infinitelives")
    end
    function sessionInfo.applyLifeMode(mode)
        local perma = mode == "Permadeath"
        controls["Retreat on low health"].set(perma)
        controls["Health threshold"].set(25)
        controls["Stay time"].set(perma and 60 or 10)
        controls["Recovery threshold"].set(false)
        controls["Rearm health"].set(45)
        controls["Return warning"].set(perma)
        if perma then
            for _, bank in pairs(banks) do bank["When knocked"] = "Go to safezone" end
            sessionInfo.paintFarm()
        end
    end
    function sessionInfo.loadFarms(settings)
        banks = settings
        if controls["Life mode"].get() == "Permadeath" then
            for _, bank in pairs(banks) do bank["When knocked"] = "Go to safezone" end
        end
        sessionInfo.paintFarm()
    end

    local allSkillsButton = button(farmSettings, "Select All Skills", function(b)
        local skills = collectTools()
        if #skills == 0 then
            b.Text = "No skills loaded"
            task.delay(1.5, function() if b.Parent then b.Text = "Select All Skills" end end)
            return
        end
        local allOn = true
        for _, name in ipairs(skills) do
            if not selectedSkills[name] then allOn = false break end
        end
        if allOn then
            table.clear(selectedSkills)
            b.Text = "Select All Skills"
        else
            for _, name in ipairs(skills) do selectedSkills[name] = true end
            b.Text = "Deselect All Skills"
        end
        sessionInfo.editFarm("skills", selectedSkills, not allOn)
        showSkills(skills, selectedSkills)
        local picks = {}
        for _, name in ipairs(skills) do
            if selectedSkills[name] then table.insert(picks, name) end
        end
        skillSummary.Text = #picks > 0 and table.concat(picks, ", ") or "No skills selected"
    end)

    allSkillsButton.LayoutOrder = 4

    toggle(farmPanel, "Enable farm", false, function(v)
        if v then pvp.stop() end
        if v and mission.enabled then controls["Auto play mission"].set(false) end
        if v and bossMode then controls["Boss farm"].set(false) end
        if farmEnabled ~= v then returnPoint = {} end
        farmEnabled = v
        syncFarm()
        scanDue = true
        currentTarget = nil
        if not v then
            stopFarm(true)
            statusLabel.Text = "Idle"
        end
    end)
    slider(farmSettings, "Depth", 1, 15, DEFAULT_DEPTH, function(v) sessionInfo.editFarm("Depth", v) end, " studs")
    local defaults = {Depth = DEFAULT_DEPTH, ["Return after death"] = true, ["Auto equip weapon"] = true, ["Auto M1"] = true,
        ["Auto Crit"] = true, ["Use skills"] = false}
    defaults["When knocked"] = "Go to safezone"
    dropdown(farmSettings, "When knocked", {"Go to safezone", "Reset"}, "Go to safezone", function(value)
        if not applyingProfile and not painting and value == "Reset" and controls["Life mode"].get() == "Permadeath" then
            controls["When knocked"].set("Go to safezone")
            return
        end
        sessionInfo.editFarm("When knocked", value)
    end)
    note(farmSettings, "Boss farm uses the Health threshold in Movement. Reset requires infinite lives.")
    for i = 3, #keys do
        local key = keys[i]
        toggle(farmSettings, key, defaults[key], function(v) sessionInfo.editFarm(key, v) end)
    end
    local initial = sessionInfo.readFarms(nil, defaults)
    initial["Boss farm"]["Use skills"] = true
    sessionInfo.loadFarms(initial)


    dropdown(bossPanel, "Boss", bossNames, bossName, function(name)
        if name ~= bossName and bossMode then
            returnPoint = {}
            stopFarm(true)
            resetChallenge()
            currentTarget = nil
        end
        bossName = name
    end)
    toggle(bossPanel, "Boss farm", false, function(on)
        if on then pvp.stop() end
        if on and mission.enabled then controls["Auto play mission"].set(false) end
        if on and farmEnabled then controls["Enable farm"].set(false) end
        if bossMode then stopFarm(true) end
        previousOpponent = nil
        if bossMode ~= on then returnPoint = {} end
        bossMode = on
        skillCursor = 0
        syncFarm()
        resetChallenge()
        currentTarget = nil
        scanDue = true
    end)

    function mission.clear()

        mission.halt()
        mission.objectWatch = nil
        table.clear(mission.visits)
        mission.phase, mission.target, mission.heading, mission.last = nil, nil, nil, nil
        mission.travelOnly = nil
        mission.pursuitZones = nil
        mission.crowdTarget, mission.crowdSeed = nil, nil
        mission.stage = nil
        mission.points, mission.checked, mission.spot, mission.arrived = nil, {}, nil, nil
        mission.guardTarget = nil
        mission.nextRead = 0
    end
    -- Queueing is independent of the objective reader and never clocks out.
    do
        local queue = {enabled = false, nextCheck = 0}
        local queueLabel
        local function visible(item)
            if not item then return false end
            while item and item ~= gui do
                if item:IsA("GuiObject") and not item.Visible then return false end
                if item:IsA("ScreenGui") and not item.Enabled then return false end
                item = item.Parent
            end
            return item == gui
        end
        local function contains(container, phrase)
            if not container then return false end
            for _, label in ipairs(container:GetDescendants()) do
                if label:IsA("TextLabel") and visible(label)
                    and mission.normalize(label.Text):find(phrase, 1, true) then return true end
            end
            return false
        end
        local function press(button, message, now)
            if not visible(button) or not button:IsA("GuiButton") or not button.Active
                or not button.Interactable then return "Waiting for phone" end
            if queue.previous ~= button then queue.previous, queue.tries = button, 0 end
            if queue.tries >= 3 then return "Phone stalled / toggle queue to retry" end
            queue.nextCheck = now + 1.5
            queue.tries += 1
            -- Potassium only. Dispatch the verified phone control's Activated signal.
            if type(firesignal) ~= "function" or not pcall(firesignal, button.Activated, nil, 1) then
                return "Phone input unavailable"
            end
            return message
        end
        local function board(now)
            local char = localPlayer.Character
            local part = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not part or not hum or hum.Health <= 0 or part.Anchored or hum.SeatPart then return "Waiting for transport" end
            local best, distance
            -- Look for the timed pickup displayed above Ijichi's car.
            for _, parent in ipairs({gui, workspace}) do
                for _, item in ipairs(parent:GetDescendants()) do
                    if item:IsA("BillboardGui") and item.Enabled then
                        local anchor = item.Adornee or item.Parent
                        local pos
                        if anchor:IsA("Attachment") then pos = anchor.WorldPosition
                        elseif anchor:IsA("BasePart") then pos = anchor.Position
                        elseif anchor:IsA("Model") then pos = anchor:GetPivot().Position end
                        if pos and (pos - part.Position).Magnitude <= 300 then
                            for _, label in ipairs(item:GetDescendants()) do
                                if label:IsA("TextLabel") and label.Visible then
                                    local text = mission.normalize(label.Text):gsub("%s", "")
                                    if text:find("leavesin", 1, true) or text:find("leavingin", 1, true)
                                        or text:find("ijichi", 1, true) then
                                        local d = (pos - part.Position).Magnitude
                                        if not distance or d < distance then best, distance = pos, d end
                                    end
                                end
                            end
                        end
                    end
                end
            end
            queue.nextCheck = now + 1.5
            if not best then return nil end
            if distance > 4 then hum:MoveTo(best) end
            return "Boarding / " .. math.floor(distance) .. " st"
        end
        -- The phone overlay can show E Next without Missions.Root.Talk being visible.
        local function advanceDialogue(now)
            if now < (queue.nextTap or 0) then return false end
            queue.nextTap = now + 0.12
            local cover = gui:FindFirstChild("MissionCover")
            local loading = gui:FindFirstChild("Loading")
            local missions = gui:FindFirstChild("Missions")
            local holder = missions and missions:FindFirstChild("Root")
            local talk = holder and holder:FindFirstChild("Talk")
            if (cover and cover.Enabled) or (loading and loading.Enabled) or localPlayer.GameplayPaused
                or (holder and visible(holder:FindFirstChild("Objectives"))) then
                queue.dialogueUntil, queue.sawDialogue = nil, false
                return false
            end
            local phone = gui:FindFirstChild("Phone")
            local screen = phone and phone:FindFirstChild("Screen", true)
            local call = screen and screen:FindFirstChild("Call")
            local inCall = visible(call)
            local ijichi = inCall and contains(call, "ijichi")
            local connected = ijichi and visible(call:FindFirstChild("HangupHit"))
                and not visible(call:FindFirstChild("AnswerHit"))
            local nextKey = talk and talk:FindFirstChild("WordE", true)
            local nextLine = visible(nextKey) and mission.normalize(nextKey.Text) == "next"
                and contains(talk, "ijichi") and (not inCall or ijichi)
            if not connected and not nextLine then
                if queue.sawDialogue then
                    queue.sawDialogue, queue.dialogueUntil, queue.nextCheck = false, nil, now
                    queue.transport = now + 12
                end
                return false
            end
            queue.sawDialogue = true
            queue.nextCheck = now + 0.2
            if not input:IsKeyDown(Enum.KeyCode.E) then
                local reason = sendInput(false, 0x45)
                queueLabel.Text = reason or "Skipping Ijichi dialogue"
            end
            return true
        end
        local function tickQueue(now)
            local cover = gui:FindFirstChild("MissionCover")
            local markers = gui:FindFirstChild("MissionMarkers")
            local missions = gui:FindFirstChild("Missions")
            local objectives = missions and missions:FindFirstChild("Objectives", true)
            -- Failed escorts can leave both Job and Phase populated in the overworld.
            local job = markers and markers:GetAttribute("Job")
            local phase = markers and markers:GetAttribute("Phase")
            local world = workspace:FindFirstChild("World")
            local folders = world and world:FindFirstChild("Missions")
            local party = localPlayer:GetAttribute("MissionWith")
            local activeJob = job and job ~= "" and phase ~= "done" and phase ~= "failed"
                and phase ~= "complete" and phase ~= "return" and folders
                and (folders:FindFirstChild(job .. "_" .. localPlayer.UserId)
                    or (party and folders:FindFirstChild(job .. "_" .. tostring(party))))
            local loading = gui:FindFirstChild("Loading")
            local transitioning = (cover and cover.Enabled) or (loading and loading.Enabled) or localPlayer.GameplayPaused
            if transitioning or activeJob or visible(objectives) then
                queue = {enabled = true, nextCheck = now + 0.5}
                return transitioning and "Loading world" or "Mission active"
            end
            local char = localPlayer.Character
            local part = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not part or not hum or hum.Health <= 0 or part.Anchored or hum.SeatPart then
                queue.readySince, queue.readyRoot = nil, nil
                return "Waiting for world"
            end
            if queue.readyRoot ~= part then
                queue.readyRoot, queue.readySince = part, now
                queue.transport, queue.previous, queue.waiting = nil, nil, nil
            end
            if now - queue.readySince < 3 then return "Waiting for world" end
            if farmEnabled or bossMode or pvp.enabled or retreat or currentTrip then return "Queue paused" end
            local phone = gui:FindFirstChild("Phone")
            local holder = phone and phone:FindFirstChild("Root")
            local device = holder and holder:FindFirstChild("Device")
            local screen = device and device:FindFirstChild("Screen")
            if not screen then return "Waiting for phone" end
            local call = screen:FindFirstChild("Call")
            local app = screen:FindFirstChild("App")
            local home = screen:FindFirstChild("Home")
            if visible(call) then
                if queue.transport and not visible(call:FindFirstChild("AnswerHit")) then return "Call accepted" end
                if not contains(call, "ijichi") then return "Other call / paused" end
                local result = press(call:FindFirstChild("AnswerHit"), "Answering Ijichi", now)
                if result == "Answering Ijichi" then
                    queue.transport = now + 12
                    queue.dialogueUntil, queue.nextTap, queue.sawDialogue = now + 45, now, false
                end
                return result
            end
            -- The phone can still say "On a job" after returning. Never arm a pickup from text alone.
            local clockIn = app and app:FindFirstChild("ClockInHit")
            local canQueue = visible(clockIn) and contains(clockIn, "clock in")
            if canQueue or (visible(app) and (contains(app, "clock out") or contains(app, "waiting for a job"))) then
                queue.transport, queue.dialogueUntil = nil, nil
            elseif queue.transport or (now >= (queue.nextPickupScan or 0) and visible(app) and contains(app, "on a job")) then
                queue.nextPickupScan = now + 3
                local boarding = board(now)
                if boarding then return boarding end
                if queue.transport and (now < queue.transport or (queue.sawDialogue and queue.dialogueUntil)) then
                    return "Waiting for Ijichi's car"
                end
                queue.transport, queue.dialogueUntil, queue.previous = nil, nil, nil
                queue.nextCheck = now + 0.5
            end
            if not canQueue and visible(app) and (contains(app, "waiting for a job") or contains(app, "clock out")) then
                queue.waiting, queue.previous = now + 5, nil
                return "Queued / waiting for call"
            end
            if not visible(screen) then
                if queue.waiting and now < queue.waiting then return "Queued / waiting for call" end
                local phoneButton = holder:FindFirstChild("PhoneButton")
                return press(phoneButton and phoneButton:FindFirstChild("Hit"), "Opening phone", now)
            end
            if visible(home) then
                if not contains(home, "jujutsu tech") then return "Jujutsu Tech unavailable" end
                return press(home:FindFirstChild("AppHit"), "Opening Jujutsu Tech", now)
            end
            if visible(app) then
                if canQueue and contains(app, "jujutsu tech") then
                    return press(clockIn, "Clocking in", now)
                end
                return "Checking assignment"
            end
            local messages = screen:FindFirstChild("Messages")
            if visible(messages) then return press(messages:FindFirstChild("BackHit"), "Opening phone home", now) end
            return "Open the phone home screen"
        end
        toggle(missionPanel, "Auto queue mission", false, function(on)
            queue = {enabled = on, nextCheck = 0}
            if queueLabel then queueLabel.Text = on and "Checking phone" or "Queue off" end
        end)
        queueLabel = note(missionPanel, "Queue off")
        table.insert(connections, runService.Heartbeat:Connect(function()
            local now = os.clock()
            if not queue.enabled then return end
            if advanceDialogue(now) or now < queue.nextCheck then return end
            queue.nextCheck = now + 0.5
            local ok, message = pcall(tickQueue, now)
            queueLabel.Text = ok and message or "Phone changed / retrying"
        end))
    end
    missionLabel = note(missionPanel, "Play off")
    toggle(missionPanel, "Auto play mission", false, function(on)
        if on then pvp.stop() end
        if mission.enabled == on then return end
        if on then
            if farmEnabled then controls["Enable farm"].set(false) end
            if bossMode then controls["Boss farm"].set(false) end
        else
            stopFarm(true)
        end
        mission.clear()
        mission.enabled = on
        missionLabel.Text = on and "Waiting for mission" or "Off"
        currentTarget, scanDue, returnPoint = nil, true, {}
        syncFarm()
    end)
    toggle(missionPanel, "Auto explore", true, function(on)
        mission.explore = on
        if not on then mission.halt() end
    end)

    local function canFollow(part)
        return part and part.Position.Y - depth > workspace.FallenPartsDestroyHeight + 2
    end

    local function refreshFarm(position, drawMenu)
        local active = sessionInfo.activeFarm()
        local available
        if active.follow or drawMenu then
            available = collectTools()
            if pvp.enabled then
                table.clear(active.skills)
                for _, name in ipairs(available) do active.skills[name] = true end
            end
            for _, bank in pairs(banks) do
                if bank.follow then
                    for _, name in ipairs(available) do bank.skills[name] = true end
                end
            end
        end
        -- Check for an owned ambusher even during combat and with the menu hidden.
        if mission.enabled and mission.phase and position and not (currentTarget and mission.invader(currentTarget)) then
            local entities = entityFolder()
            for _, candidate in ipairs(entities and entities:GetChildren() or {}) do
                if mission.invader(candidate) then
                    local part = entityRoot(candidate, true)
                    if canFollow(part) and not mission.civilianNear(part.Position) then
                        currentTarget = candidate
                        break
                    end
                end
            end
        end
        -- A hidden menu can keep a valid target without redrawing or rescanning every rig.
        if not drawMenu and (currentTarget or not position) then return end
        local names, counts = {}, {}
        local total = 0
        local best, bestDistance = nil, math.huge
        local folder = entityFolder()
        if folder then
            for _, model in ipairs(folder:GetChildren()) do
                local part, hum = entityRoot(model, true)
                if canFollow(part) then
                    local name = entityName(model, hum)
                    if drawMenu then
                        if not counts[name] then table.insert(names, name) end
                        counts[name] = (counts[name] or 0) + 1
                        total += 1
                    end
                    local matches = mission.enabled and mission.matches(model, name)
                        or farmEnabled and (selectedName == "" or name == selectedName)
                    if matches and position and not currentTarget then
                        local distance = (part.Position - position).Magnitude
                        if mission.enabled and mission.invader(model) then
                            if mission.civilianNear(part.Position) then distance = math.huge end
                        elseif mission.enabled and (mission.phase == "pursuit" or mission.phase == "objective") then
                            if model:GetAttribute("Faction") == "CurseUser" then distance += 10000 end
                            if mission.civilianNear(part.Position) then distance = math.huge end
                        end
                        if distance < bestDistance then
                            best, bestDistance = model, distance
                        end
                    end
                end
            end
        end
        if best then currentTarget = best end
        if not drawMenu then return end
        table.sort(names, function(a, b) return a:lower() < b:lower() end)
        table.clear(displayNames)
        for _, name in ipairs(names) do
            displayNames[name] = name .. " (" .. counts[name] .. ")"
        end
        table.insert(names, 1, "")
        displayNames[""] = "Any NPC (" .. total .. ")"
        showNpcs(names, {[selectedName] = true})
        npcButton.Text = "Select NPC"
        npcSummary.Text = displayNames[selectedName] or (selectedName .. " (0)")

        local skills = available
        showSkills(skills, selectedSkills)
        local picks = {}
        for _, name in ipairs(skills) do
            if selectedSkills[name] then table.insert(picks, name) end
        end
        allSkillsButton.Text = #skills > 0 and #picks == #skills and "Deselect All Skills" or "Select All Skills"
        skillButton.Text = #skills > 0 and "Skills to use" or "No skills loaded"
        skillSummary.Text = #picks > 0 and table.concat(picks, ", ") or "No skills selected"

        local state = isWeaponDrawn(localPlayer.Character)
        weaponLabel.Text = state == nil and "Weapon unknown"
            or (state and "Weapon equipped" or "Weapon unequipped")
    end

    -- MAIN LOOP
    local refreshAccum = 0
    local lastEquipAttempt = -math.huge
    -- PvP is session-only. Never load a target or start an attack from a profile.
    do
        local panel = section(combat, 1, "PvP")
        local picker, body, arrow = fold(panel, "Select player")
        pvp.status = note(panel, "Select a player")
        function pvp.stop()
            if pvp.enabled then pvp.switch.set(false) end
        end
        function pvp.visible(player)
            local o = live[player]
            if not targets.Players or not root.Enabled or not layer.Visible or not o or not o.onScreen then return end
            if not o.glow.Enabled and not (o.group.Visible and (o.count > 0 or o.box.Visible or o.bar.Visible
                or o.Name.Visible or o.Distance.Visible or o["Health %"].Visible or o["Permadeath indicator"].Visible)) then return end
            local model = o.glow.Adornee
            if model and model:IsDescendantOf(workspace) and model ~= localPlayer.Character then return model end
        end
        function pvp.resolve()
            local player = pvp.player
            local model = player and pvp.visible(player)
            if not player or player == localPlayer or player.Parent ~= players or not model
                or model == localPlayer.Character or not model:IsDescendantOf(workspace) then return end
            local hum = model:FindFirstChildOfClass("Humanoid")
            local part = model:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and part and part:IsA("BasePart")
                and part.Position.Y - depth > workspace.FallenPartsDestroyHeight + 2 then
                return part, player.Name, model
            end
        end
        local refresh
        local list = rows(body, function(name)
            local player = players:FindFirstChild(name)
            if not player or not player:IsA("Player") or player == localPlayer or not pvp.visible(player) then return end
            if pvp.player ~= player then
                pvp.stop()
                pvp.player = player
                pvp.status.Text = "Ready"
            end
            picker.Text = "@" .. player.Name
            body.Visible, arrow.Text = false, "+"
            refresh()
        end)
        local lastRoster
        refresh = function(leaving)
            local names = {}
            for _, player in ipairs(players:GetPlayers()) do
                if player ~= localPlayer and player ~= leaving and pvp.visible(player) then table.insert(names, player.Name) end
            end
            table.sort(names)
            local key = table.concat(names, "|") .. ":" .. (pvp.player and pvp.player.Name or "")
            if lastRoster == key then return end
            lastRoster = key
            local checked = {}
            if pvp.player then
                checked[pvp.player.Name] = true
                picker.Text = pvp.visible(pvp.player) and ("@" .. pvp.player.Name) or "Target not visible"
            end
            list(names, checked)
            if not pvp.player then picker.Text = #names == 0 and "No visible players" or "Select player" end
        end
        pvp.refresh = refresh
        toggle(panel, "Enable PvP", false, function(on)
            if on and (not pvp.player or pvp.player.Parent ~= players or not pvp.visible(pvp.player)) then
                pvp.switch.set(false)
                pvp.status.Text = "Select a player first"
                return
            end
            if on == pvp.enabled then return end
            if on then
                if farmEnabled then controls["Enable farm"].set(false) end
                if bossMode then controls["Boss farm"].set(false) end
                if mission.enabled then controls["Auto play mission"].set(false) end
                cancelTrip()
                dash = nil
            else
                stopFarm(true)
            end
            pvp.enabled = on
            currentTarget, returnPoint, scanDue = nil, {}, true
            lastEquipAttempt = -math.huge
            skillCursor = 0
            syncFarm()
            pvp.status.Text = on and "Waiting for player" or "Off"
        end)
        toggle(panel, "Overwrite retreat on low health", true, function(on)
            pvp.respectRetreat = on
        end)
        note(panel, "On pauses PvP during low-health retreat.")
        pvp.switch = controls["Enable PvP"]
        controls["Enable PvP"] = nil
        table.insert(connections, players.PlayerAdded:Connect(function() refresh() end))
        table.insert(connections, players.PlayerRemoving:Connect(function(player)
            if pvp.player == player then
                pvp.stop()
                pvp.player = nil
                pvp.status.Text = "Player left"
            end
            refresh(player)
        end))
        refresh()
    end


    local equipStatus
    local function ensureWeapon(character, now)
        if not autoEquip then return end
        local state = isWeaponDrawn(character)
        if state == true then
            equipStatus = nil
            return
        end
        -- Never toggle a missing/partially replicated weapon. Unarmed M1 remains usable.
        if state == nil then return end
        if now - lastEquipAttempt >= EQUIP_COOLDOWN then
            local reason = sendInput(false, DRAW_KEY)
            if reason then return reason end
            lastEquipAttempt = now
            equipStatus = "Drawing weapon"
        end
        return equipStatus or "Waiting for weapon"
    end

    local nextContinue, clickAttempt = 0, 0
    local function deathScreenOpen()
        local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
        local screen = playerGui and playerGui:FindFirstChild("DeathScreen")
        if not screen or not screen.Enabled then
            clickAttempt, nextContinue = 0, 0
            return false
        end
        if not confirmedInfiniteLives() then return true end
        if os.clock() < nextContinue then return true end
        nextContinue = os.clock() + 0.4
        for _, button in ipairs(screen:GetDescendants()) do
            if button:IsA("GuiButton") and button.Name == "Continue" and button.Active
                and button.Interactable and button.AbsoluteSize.X > 0 and button.AbsoluteSize.Y > 0 then
                local parent = button
                while parent and parent ~= screen do
                    if parent.Name == "Templates" or (parent:IsA("GuiObject") and not parent.Visible) then break end
                    parent = parent.Parent
                end
                local word = button:FindFirstChild("Word", true)
                local caption = word and word:IsA("TextLabel") and word.Text or (button:IsA("TextButton") and button.Text)
                if parent == screen and caption == "Continue" then
                    -- Potassium only. Never trigger the hidden template or unrelated dialogs.
                    nextContinue = os.clock() + 1.5
                    clickAttempt += 1
                    if type(firesignal) == "function" then
                        if clickAttempt % 2 == 1 then
                            pcall(firesignal, button.Activated, nil, 1)
                        else
                            pcall(firesignal, button.MouseButton1Click)
                        end
                    end
                    break
                end
            end
        end
        return true
    end

    local function targetRoot()
        if pvp.enabled then
            local part, name, model = pvp.resolve()
            if currentTarget == model then return part, name end
            return
        end
        local folder = entityFolder()
        if not currentTarget or not folder or currentTarget.Parent ~= folder then return end
        local part, hum = entityRoot(currentTarget, true)
        if not canFollow(part) then return end
        local name = entityName(currentTarget, hum)
        if mission.enabled then
            if mission.matches(currentTarget, name) then return part, name end
            return
        end
        if bossMode or selectedName == "" or name == selectedName then return part, name end
    end

    -- BossName keeps its last text after death, so the bar must actually be showing.
    local function activeBossBar(npc)
        local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
        local bar = playerGui and playerGui:FindFirstChild("BossBar")
        if not bar or not bar.Enabled then return false end
        local label = bar:FindFirstChild("BossName", true)
        if not label or not label:IsA("TextLabel") then return false end
        local node = label
        while node and node ~= bar do
            if node:IsA("GuiObject") and not node.Visible then return false end
            node = node.Parent
        end
        local name = label.Text:gsub("<.->", ""):lower():match("^%s*(%w+)")
        local title = npc:GetAttribute("Boss")
        return name == bossName:lower() and (npc:GetAttribute("BossId") == name
            or (type(title) == "string" and title:lower():match("^%w+") == name))
    end

    local function sealPosition(prompt, center)
        if not prompt.Enabled or not prompt:IsDescendantOf(workspace) then return end
        local title = prompt.ObjectText:lower()
        if prompt.ActionText:lower() ~= "break the seal" or not title:find("remnant", 1, true)
            or not title:find(bossName:lower(), 1, true) then return end
        local parent = prompt.Parent
        local pos
        if parent:IsA("Attachment") then pos = parent.WorldPosition
        elseif parent:IsA("BasePart") then pos = parent.Position
        elseif parent:IsA("Model") then pos = parent:GetPivot().Position end
        if pos and (pos - center).Magnitude <= 35 then return pos end
    end

    local function beginLoot(part, now)
        local center = lastFightPosition
        pauseFarm()
        resetChallenge()
        currentTarget, previousOpponent, bossRoot = nil, nil, part
        local drops = {}
        local function track(item)
            if item:IsA("ProximityPrompt") then drops[item] = true end
        end
        loot = {center = center, drops = drops, deadline = now + 6, nextTry = now, attempts = 0}
        loot.listener = workspace.DescendantAdded:Connect(track)
        for _, item in ipairs(workspace:GetDescendants()) do track(item) end
        part.AssemblyLinearVelocity = Vector3.zero
        part.AssemblyAngularVelocity = Vector3.zero
        part.CFrame = CFrame.new(center + Vector3.yAxis * 2)
        bossStatus.Text = "Waiting for remnants"
        statusLabel.Text = bossStatus.Text
    end

    local function stepLoot(part, now)
        if now >= loot.deadline or (loot.tried and not sealPosition(loot.tried, loot.center))
            or (loot.attempts >= 3 and not heldPrompt and now >= loot.nextTry) then
            resetChallenge()
            statusLabel.Text = "Returning to " .. bossName
            return
        end
        if heldPrompt then
            if now >= releaseAt then
                releaseChallenge()
                loot.nextTry = now + 0.8
            end
            return
        end
        if now < loot.nextTry then return end
        loot.nextTry = now + 0.2
        local best, position, distance
        for prompt in pairs(loot.drops) do
            local pos = sealPosition(prompt, loot.center)
            if pos and (not distance or (pos - loot.center).Magnitude < distance) then
                best, position, distance = prompt, pos, (pos - loot.center).Magnitude
            end
        end
        if not best then return end
        local range = best.MaxActivationDistance
        if (part.Position - position).Magnitude > range * 0.85 then
            part.AssemblyLinearVelocity = Vector3.zero
            part.CFrame = CFrame.new(position + Vector3.new(0, 0.6, 0.6) * math.min(3, range * 0.75))
            return
        end
        loot.attempts += 1
        if pcall(function() best:InputHoldBegin() end) then
            heldPrompt, loot.tried = best, best
            releaseAt = now + best.HoldDuration + 0.15
            loot.deadline = math.max(loot.deadline, releaseAt + 1)
            bossStatus.Text = "Breaking the seal"
            statusLabel.Text = bossStatus.Text
        end
    end

    local function bossStep(part)
        local now = os.clock()
        if bossRoot ~= part then
            resetChallenge()
            bossRoot = part
            if originPart ~= part then originPart, originFrame = part, part.CFrame end
            arriveAtBoss(part)
            retryAt = now + 0.4
            return false
        end
        local folder = entityFolder()
        if not currentTarget and now >= retryAt then
            retryAt = now + 0.5
            for _, candidate in ipairs(folder and folder:GetChildren() or {}) do
                local id = candidate:GetAttribute("BossId") or candidate:GetAttribute("ChallengeBoss")
                local title = candidate:GetAttribute("Boss")
                if (id == bossName:lower() or (type(title) == "string" and title:lower():match("^%w+") == bossName:lower()))
                    and entityRoot(candidate, true) then
                    currentTarget = candidate
                    retryAt = now
                    break
                end
            end
        end
        local npc = currentTarget
        local target = npc and folder and npc.Parent == folder and entityRoot(npc, true)
        if not canFollow(target) then
            if lastFightPosition then beginLoot(part, now) return false end
            if npc then
                pauseFarm()
                resetChallenge()
                currentTarget = nil
                part.CFrame = bossLocations[bossName]
                bossRoot = part
                retryAt = now + 1
            end
            bossStatus.Text = "Waiting for " .. bossName
            return false
        end
        local attachment = target:FindFirstChild("ChallengePrompt")
        local prompt = attachment and attachment:FindFirstChild("Challenge")
        local available = prompt and prompt:IsA("ProximityPrompt") and prompt.Enabled
        local held = npc:GetAttribute("BossHeld")
        -- Once the challenge succeeds, a lingering prompt must not interrupt combat.
        local activeFight = activeBossBar(npc)
        if not activeFight and fighting == npc and held == true and available then
            if lastFightPosition then beginLoot(part, now) return false end
            fighting, challenged, previousOpponent = nil, nil, nil
        end
        if activeFight or fighting == npc or held == false or (held == nil and not available and (challenged == npc or previousOpponent == npc)) then
            lastFightPosition = target.Position
            fighting, previousOpponent = npc, npc
            releaseChallenge()
            bossStatus.Text = "Fighting " .. bossName
            return true
        end
        if heldHumanoid then
            pauseFarm()
            part.CFrame = bossLocations[bossName]
        end
        if not available then
            releaseChallenge()
            bossStatus.Text = "Waiting for Challenge"
            statusLabel.Text = "Waiting for " .. bossName
            return false
        end
        local position = attachment:IsA("Attachment") and attachment.WorldPosition or target.Position
        if heldPrompt and (heldPrompt ~= prompt or (part.Position - position).Magnitude > prompt.MaxActivationDistance) then
            releaseChallenge()
            retryAt = now + 0.5
        end
        if heldPrompt then
            if now >= releaseAt then
                challenged = npc
                releaseChallenge()
                retryAt = now + 2
                bossStatus.Text = "Waiting for hostility"
            end
        elseif now >= retryAt then
            if (part.Position - position).Magnitude > prompt.MaxActivationDistance * 0.8 then
                local offset = target.CFrame.LookVector * Vector3.new(1,0,1)
                if offset.Magnitude < 0.01 then offset = Vector3.zAxis end
                local spot = target.Position + offset.Unit * math.min(4, prompt.MaxActivationDistance * 0.5)
                part.AssemblyLinearVelocity = Vector3.zero
                part.CFrame = CFrame.lookAt(spot, target.Position)
                retryAt = now + 0.25
                bossStatus.Text = "Approaching " .. bossName
            else
                retryAt = now + 2
                if pcall(function() prompt:InputHoldBegin() end) then
                    challenged = npc
                    heldPrompt = prompt
                    releaseAt = now + prompt.HoldDuration + 0.1
                    bossStatus.Text = "Holding Challenge"
                end
            end
        end
        return false
    end

    -- Only count sustained, unblocked combat against the same living rig.
    function sessionInfo.recoverStall(now, playerRoot, npcRoot)
        local watch = sessionInfo.damageWatch
        local hum = currentTarget and currentTarget:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 or not (autoM1 or autoCrit or useSkills) or inputBlocked(true) then
            table.clear(watch)
            return
        end
        if watch.hum ~= hum or watch.root ~= playerRoot or hum.Health < watch.hp then
            watch.hum, watch.root, watch.due = hum, playerRoot, now + 5
            watch.report = nil
        end
        if watch.last and now - watch.last > 1 then watch.due = now + 5 end
        watch.last, watch.hp = now, hum.Health
        if now < watch.due then return end
        watch.reportUntil = now + 1.5
        if targetRoot() ~= npcRoot then
            scanDue = true
            return "Rechecking target"
        end
        local expected = underNpc(npcRoot.CFrame)
        local offPose = (playerRoot.Position - expected.Position).Magnitude > 1
            or playerRoot.CFrame.LookVector:Dot(expected.LookVector) < 0.95
        watch.due = now + 5
        scanDue = true
        skillCursor = 0
        if offPose then return "No damage / correcting position" end
        local drawn = isWeaponDrawn(playerRoot.Parent)
        if drawn == false then return "No damage / weapon sheathed" end
        if drawn == nil then return "No damage / weapon unknown" end
        return "No damage / weapon drawn"
    end

    local function stepKnock(character)
        local part = character and character:FindFirstChild("HumanoidRootPart")
        local hum = character and character:FindFirstChildOfClass("Humanoid")
        if knock and (knock.part ~= part or not hum or hum.Health <= 0
            or character:GetAttribute("KnockedDown") ~= true) then
            if not knock.drop and knock.part == part and part.Parent and hum and hum.Health > 0 then
                local healthy = hum.MaxHealth > 0 and hum.Health * 100 / hum.MaxHealth > math.min(threshold, 99.99)
                    and (not recovery.enabled or hum.Health * 100 / hum.MaxHealth >= recovery.health)
                if not recovery.fly(knock, os.clock(), healthy) then
                    statusLabel.Text = knock.interrupted and "Rise interrupted" or (healthy and "Descending" or "Waiting for recovery")
                    if bossMode then bossStatus.Text = statusLabel.Text end
                    return true
                end
            end
            if knock.drop and knock.part == part and hum and hum.Health > 0 and part.Parent then
                -- The server revived the character before a respawn.
                part.CFrame = knock.origin
                part.AssemblyLinearVelocity = Vector3.zero
                returnPoint.pending = nil
            end
            releaseKnock()
            scanDue = true
        end
        if not character or character:GetAttribute("KnockedDown") ~= true
            or not hum or hum.Health <= 0 then return false end
        if not knock and mission.enabled and not mission.phase then return false end
        if not knock then
            local drop = sessionInfo.activeFarm()["When knocked"] == "Reset" and confirmedInfiniteLives()
            local priorOrigin
            if drop and retreat then
                if retreat.part == part then priorOrigin = retreat.origin end
                finishRetreat()
            elseif retreat and retreat.part == part then
                knock, retreat = retreat, nil
                recovery.warn(nil, 0)
            end
            mission.halt()
            pauseFarm()
            releaseChallenge()
            currentTarget = nil
            if not knock and (not part or not part:IsA("BasePart") or part.Anchored or currentTrip) then return true end
            lastEquipAttempt = -math.huge
            if drop then
                part.AssemblyLinearVelocity = Vector3.zero
                part.AssemblyAngularVelocity = Vector3.zero
                knock = {part = part, origin = priorOrigin or part.CFrame, drop = true}
                rememberDeath(part)
                if priorOrigin then returnPoint.pending = priorOrigin.Position end
                resetChallenge()
                originPart, originFrame = nil, nil
                part.CFrame = knock.origin - Vector3.yAxis * 1000
            else
                knock = knock or {part = part}
            end
        end
        recovery.knocking = true
        if not knock.drop then recovery.fly(knock, os.clock(), false) end
        statusLabel.Text = knock.drop and "Knocked - waiting for respawn" or (knock.interrupted and "Rise interrupted" or "Knocked - rising / holding")
        if bossMode then bossStatus.Text = statusLabel.Text end
        return true
    end
    local wasVisible = false
    table.insert(connections, runService.PreSimulation:Connect(function(dt)
        if (farmEnabled or bossMode or mission.enabled) and stepKnock(localPlayer.Character) then return end
        if retreat and (farmEnabled or bossMode or mission.enabled or pvp.enabled) then
            mission.halt()
            releaseChallenge()
            if pvp.enabled then pvp.status.Text = "Paused for retreat" end
            statusLabel.Text = retreat.interrupted and "Rise interrupted" or "Low health - recovering"
            return
        end
        local visible = active == farms and window.Visible
        if visible and not wasVisible then scanDue = true end
        wasVisible = visible
        if mission.enabled then
            local now = os.clock()
            if now >= mission.nextRead then
                mission.nextRead = now + 0.4
                local phase, name, stage = mission.read()
                mission.checkObjects(now, phase, currentTarget ~= nil or retreat ~= nil)
                if not phase and mission.objectWatch and mission.objectWatch.prompt then
                    phase, name = "objective", gui.MissionMarkers:GetAttribute("Job")
                end
                if not phase then mission.nextRead = now + 1 end
                if phase == "pursuit" and mission.phase == phase and stage == mission.stage then
                    if mission.target ~= name then
                        mission.target = name
                        scanDue = true
                    end
                elseif phase ~= mission.phase or name ~= mission.target or stage ~= mission.stage then
                    mission.halt()
                    stopFarm(phase ~= nil or heldHumanoid ~= nil)
                    currentTarget, scanDue = nil, true
                    if not phase then mission.clear() returnPoint = {} end
                    mission.checked, mission.spot, mission.arrived, mission.nextTravel = {}, nil, nil, nil
                    mission.phase, mission.target, mission.stage = phase, name, stage
                end
            end
            if not mission.phase then
                missionLabel.Text = mission.summary or "Waiting for mission"
                statusLabel.Text = mission.summary and "Paused / unsupported objective" or "Waiting for objective"
                return
            end
        end
        if not farmEnabled and not bossMode and not mission.enabled and not pvp.enabled then
            if originPart then stopFarm(true) end
            currentTarget = nil
            refreshAccum += dt
            if visible and (scanDue or refreshAccum >= REFRESH_INTERVAL) then
                refreshFarm(nil, true)
                statusLabel.Text = "Idle"
                refreshAccum = 0
            end
            scanDue = not visible
            return
        end

        local character = localPlayer.Character
        local playerRoot = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if returnPoint.root then
            if playerRoot ~= returnPoint.root or not humanoid or humanoid.Health <= 0 then
                rememberDeath(playerRoot)
            elseif not returnPoint.pending and not retreat and not currentTrip
                and playerRoot.Position.Y > workspace.FallenPartsDestroyHeight + 2 then
                returnPoint.last = playerRoot.Position
            end
        end
        if (bossMode or sessionInfo.activeFarm()["Return after death"]) and deathScreenOpen() then
            rememberDeath(playerRoot)
            if originPart then stopFarm(false) end
            resetChallenge()
            currentTarget = nil
            scanDue = true
            lastEquipAttempt = -math.huge
            local message = confirmedInfiniteLives() and "Waiting for Continue" or "Death screen - manual review"
            if bossMode then bossStatus.Text = message else statusLabel.Text = message end
            return
        end
        if (bossMode or mission.enabled) and localPlayer.GameplayPaused then
            if mission.enabled then mission.halt() pauseFarm() return end
            pauseFarm()
            releaseChallenge()
            bossStatus.Text = "Loading area"
            return
        end
        local ready = playerRoot and playerRoot:IsA("BasePart") and humanoid
            and humanoid.Health > 0 and not playerRoot.Anchored and not retreat and not currentTrip and not dash

        if originPart and originPart ~= playerRoot then
            stopFarm(false)
            currentTarget = nil
            scanDue = true
        end
        if (farmEnabled or mission.enabled or pvp.enabled) and ready then
            if returnPoint.pending then
                if sessionInfo.activeFarm()["Return after death"] then
                    playerRoot.AssemblyLinearVelocity = Vector3.zero
                    playerRoot.AssemblyAngularVelocity = Vector3.zero
                    playerRoot.CFrame = CFrame.new(returnPoint.pending)
                    statusLabel.Text = "Returned to death location"
                end
                currentTarget = nil
                scanDue = true
                returnPoint = {root = playerRoot, last = playerRoot.Position}
                return
            elseif not returnPoint.root then
                returnPoint = {root = playerRoot, last = playerRoot.Position}
            end
        end
        if pvp.enabled then
            local _, _, model = pvp.resolve()
            if not ready or character:GetAttribute("KnockedDown") or localPlayer.GameplayPaused then
                pauseFarm()
                currentTarget = nil
                pvp.status.Text = "Waiting for character"
                return
            end
            if model ~= currentTarget then
                pauseFarm()
                currentTarget, scanDue = model, true
            end
            pvp.status.Text = model and ("Fighting @" .. pvp.player.Name) or "Paused / target not visible"
        end
        local npcRoot, targetName = targetRoot()
        if not bossMode and currentTarget and not npcRoot then
            currentTarget = nil
            scanDue = true
        end
        refreshAccum += dt
        -- Recheck streamed enemies immediately before each objective trip, even between regular scans.
        local travelScan = mission.enabled and not npcRoot and ready and mission.points and next(mission.points)
            and os.clock() >= (mission.nextTravel or 0) and os.clock() >= (mission.nextTravelScan or 0)
        if travelScan then mission.nextTravelScan = os.clock() + 0.15 end
        if scanDue or refreshAccum >= REFRESH_INTERVAL or travelScan then
            refreshAccum, scanDue = 0, false
            refreshFarm(ready and playerRoot.Position, visible)
            npcRoot, targetName = targetRoot()
        end

        if not ready then
            if mission.enabled then mission.halt() end
            if bossMode then resetChallenge() bossStatus.Text = "Waiting for character" end
            if originPart then
                if (farmEnabled or bossMode or mission.enabled or pvp.enabled) and humanoid and humanoid.Health > 0 and not currentTrip then
                    pauseFarm()
                else
                    stopFarm(false)
                end
            end
            currentTarget = nil
            statusLabel.Text = farmEnabled and "Farm paused" or "Idle"
            return
        end

        -- Both modes use the same equip check, pose, attack and skill loops.
        local now = os.clock()
        local pending
        if mission.enabled then
            if mission.phase == "item" and mission.isEscort(mission.itemJob) then
                if originPart then stopFarm(false) end
                currentTarget = nil
                mission.escortStep(playerRoot, now)
                statusLabel.Text = missionLabel.Text
                return
            end
            if not npcRoot then
                if originPart then stopFarm(true) end
                local watch = mission.objectWatch
                if watch and watch.prompt and mission.validObject(watch.prompt, watch.folder) then
                    if mission.walker then mission.halt() end
                    mission.stepItem(playerRoot, now, watch.prompt)
                    statusLabel.Text = missionLabel.Text
                    return
                end
                if mission.phase == "item" then
                    mission.stepItem(playerRoot, now)
                    statusLabel.Text = missionLabel.Text
                    return
                end
                if mission.phase == "crowd" then
                    mission.halt()
                    local crowd = mission.points and mission.points.Crowd
                    if crowd and (playerRoot.Position - crowd.pos).Magnitude > 26 then
                        mission.visitCamp(playerRoot, now)
                    else
                        missionLabel.Text = mission.summary
                    end
                    statusLabel.Text = missionLabel.Text
                    return
                end
                if mission.phase == "tundra" or mission.phase == "pursuit" or mission.phase == "objective"
                    or (mission.points and next(mission.points)) then
                    mission.halt()
                    statusLabel.Text = mission.summary
                    mission.visitCamp(playerRoot, now)
                    return
                end
                missionLabel.Text = mission.phase == "forest" and mission.summary or mission.target and ("Searching for " .. mission.target) or "Find the curse user"
                statusLabel.Text = mission.explore and "Exploring" or "Waiting for target"
                mission.walk(humanoid, playerRoot, now)
                return
            end
            mission.halt()

            if mission.phase == "item" and mission.holdingItem then
                mission.releaseItem()
            end
            if mission.spot then
                mission.checked[mission.spot] = now
                mission.spot, mission.arrived = nil, nil
            end
            if mission.finishTarget(currentTarget, playerRoot, npcRoot, now) then return end
            mission.gripping = nil
            if mission.guardTarget ~= currentTarget or now >= (mission.guardDue or 0) then
                mission.guardTarget, mission.guardDue = currentTarget, now + 0.15
                mission.blocked = (mission.phase ~= "crowd" or mission.invader(currentTarget) == true) and mission.civilianNear(npcRoot.Position)
            end
            if mission.blocked then
                if originPart then stopFarm(true) end
                if mission.phase == "pursuit" or mission.phase == "objective" or mission.invader(currentTarget) then currentTarget, scanDue = nil, true end
                missionLabel.Text = "Paused near civilian"
                statusLabel.Text = missionLabel.Text
                return
            end
            missionLabel.Text = mission.invader(currentTarget) and ("Ambush / " .. targetName) or (mission.phase == "forest" or mission.phase == "tundra") and mission.summary or ("Hunting " .. (mission.phase == "pursuit" and currentTarget:GetAttribute("Faction") or targetName))
        end
        if bossMode and loot then
            if bossRoot ~= playerRoot then resetChallenge() else stepLoot(playerRoot, now) return end
        end
        if bossMode or npcRoot then pending = ensureWeapon(character, now) end
        if bossMode then
            if not bossStep(playerRoot) then return end
            npcRoot, targetName = targetRoot()
        end
        if not npcRoot then
            -- Never wait underground while the next wave loads.
            if originPart then stopFarm(true) end
            statusLabel.Text = pvp.enabled and "Waiting for player" or "Waiting for NPC"
            return
        end
        if not originPart then
            originPart, originFrame = playerRoot, playerRoot.CFrame
        end
        if not pending and not pvp.enabled then
            pending = sessionInfo.recoverStall(now, playerRoot, npcRoot)
        end
        holdPose(character, humanoid, playerRoot, npcRoot)
        sessionInfo.farmTarget = currentTarget

        if pending then
            stopM1()
            stopSkills()
        else
            pending = stepAttacks(now)
            if useSkills and mission.phase ~= "crowd" then startSkills() else stopSkills() end
        end
        if pending and pending:find("^No damage") then sessionInfo.damageWatch.report = pending end
        statusLabel.Text = pending or (now < (sessionInfo.damageWatch.reportUntil or 0) and sessionInfo.damageWatch.report) or ("Farming " .. (mission.enabled and mission.phase == "forest" and currentTarget:GetAttribute("Faction") or targetName))
    end))

    -- Physics can move the target or re-enable body collisions after PreSimulation.
    -- Only correct the same live pair. Never move a replacement character or interrupt retreat.
    table.insert(connections, runService.PostSimulation:Connect(function()
        if not heldHumanoid or not (farmEnabled or bossMode or mission.enabled or pvp.enabled) or not currentTarget or retreat or dash or currentTrip then return end
        local character = localPlayer.Character
        if not character or heldHumanoid.Parent ~= character or heldHumanoid.Health <= 0 then return end
        local playerRoot = character:FindFirstChild("HumanoidRootPart")
        if not playerRoot or playerRoot ~= originPart or playerRoot.Anchored then return end
        local npcRoot = targetRoot()
        if not npcRoot then return end
        for part in pairs(collisions) do
            if part.CanCollide and part:IsDescendantOf(character) then part.CanCollide = false end
        end
        alignRoot(playerRoot, npcRoot)
    end))

    root.Destroying:Connect(function()
        mission.clear()
        mission.enabled = false
        pvp.enabled = false
        farmEnabled, bossMode = false, false
        resetChallenge()
        stopFarm(true)
    end)
    table.insert(connections, localPlayer.CharacterRemoving:Connect(function(character)
        if mission.enabled then mission.halt() mission.nextRead = 0 end
        releaseKnock()
        if returnPoint.root and returnPoint.root.Parent == character then rememberDeath(returnPoint.root) end
        resetChallenge()
        lastEquipAttempt = -math.huge
        stopFarm(false)
        currentTarget = nil
        scanDue = true
    end))

    refreshFarm(nil, true)
end

local function update(player,cam,origin,char,part,kind)
    local humanoid=char and char:FindFirstChildOfClass("Humanoid")
    local distance=part and (part.Position-origin).Magnitude
    local o=live[player]
    if not distance or not withinRange(kind, distance) or (humanoid and humanoid.Health<=0) then
        if o then remove(player) end
        return
    end
    local _,visible=cam:WorldToScreenPoint(part.Position)
    if not visible and not enabled.Highlight then
        if o then o.onScreen=false o.group.Visible=false o.glow.Enabled=false end
        return
    end
    if not o then
        o=overlay(layer)
        o.glow=make("Highlight",workspace,{FillTransparency=.55,OutlineTransparency=.1,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop})
        live[player]=o
    end
    o.onScreen = visible
    o.glow.Adornee=char
    o.glow.Enabled=enabled.Highlight==true
    o.glow.FillColor=theme.Highlight
    o.glow.OutlineColor=theme.Highlight
    if not visible then o.group.Visible=false return end
    local function project(point)
        local p=cam:WorldToScreenPoint(point)
        if p.Z>0 then return Vector2.new(p.X,p.Y) end
    end
    local height=5.3
    if humanoid and humanoid.RigType==Enum.HumanoidRigType.R15 then
        height=math.max(4,2*humanoid.HipHeight+part.Size.Y)
    end
    local hp=humanoid and math.clamp(humanoid.Health/math.max(1,humanoid.MaxHealth),0,1)
    local name=player==char and entityName(char,humanoid) or player.Name
    draw(o,char,part.CFrame*CFrame.new(0,-.4,0),Vector3.new(part.Size.X*2.1,height,part.Size.Z*1.5),
        project,root.AbsoluteSize,name,distance,hp,player:GetAttribute("LifeMode"))
end
local previewAngle=math.pi+.26
table.insert(connections,game:GetService("RunService").RenderStepped:Connect(function(dt)
    if active==visuals and window.Visible then
        if rotate then previewAngle=(previewAngle+math.rad(20)*dt)%(2*math.pi) end
        model:PivotTo(CFrame.Angles(0,previewAngle,0))
        for part,color in pairs(originals) do
            part.Color=enabled.Highlight and color:Lerp(theme.Highlight,.6) or color
        end
        draw(demo,model,model:GetPivot(),Vector3.new(4.2,5.35,1.55),projectDemo,Vector2.new(242,288),"Player",42,sample/100,"preview")
    end
    local cam=workspace.CurrentCamera
    local origin=localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
    sessionInfo.drawMarker(cam, origin)
    local any=false
    for _,on in pairs(enabled) do if on then any=true break end end
    if not any or not cam then
        for player in pairs(live) do remove(player) end
        sessionInfo.pvp.refresh()
        return
    end
    local entities = entityFolder()
    local pos=origin and origin.Position or cam.CFrame.Position
    local seen,owned={},{}
    for _,player in ipairs(players:GetPlayers()) do
        if player.Character then owned[player.Character]=true end
        if player~=localPlayer then
            local char,part=resolve(player,entities)
            if char then owned[char]=true end
            if targets.Players and part then
                seen[player]=true
                update(player,cam,pos,char,part,"Players")
            end
        end
    end
    local function scan(folder, category)
        if not folder then return end
        for _,char in ipairs(folder:GetChildren()) do
            local part = not owned[char] and entityRoot(char, false)
            if part then
                seen[char] = true
                local kind = category == "Entities" and char:GetAttribute("Boss") and "Bosses" or category
                update(char, cam, pos, char, part, kind)
            end
        end
    end
    if targets["Quest NPCs"] then scan(workspace:FindFirstChild("StoryPeople"), "Quest NPCs") end
    if targets.Entities then scan(entities, "Entities") end
    for key in pairs(live) do if not seen[key] then remove(key) end end
    sessionInfo.pvp.refresh()
end))
local autoPath=folder.."/autoload.txt"
local selected,automatic
local defaults=table.clone(theme)
local nameBox = inputBox(editor, "New config name")
local picker,options,arrow=fold(editor,"Saved configs")
local rows={}
local function path(name)
    assert(validName(name))
    return folder.."/profile_"..name..".json"
end
local function paletteSnapshot()
    local colors = {}
    for key, col in pairs(theme) do
        if typeof(col) == "Color3" then colors[key] = col:ToHex() end
    end
    return {version = 1, colors = colors}
end
local function snapshot()
    local data = paletteSnapshot()
    data.farms = sessionInfo.saveFarms()
    data.values = {}
    for key, control in pairs(controls) do data.values[key] = control.get() end
    return data
end
local function readColors(data)
    assert(data.version == 1 and type(data.colors) == "table")
    local colors = table.clone(defaults)
    colors.Font = theme.Font
    for k,v in pairs(data.colors) do
        if typeof(defaults[k])=="Color3" or k=="Slider" or k=="Button" then
            assert(type(v)=="string" and #v==6 and v:match("^%x+$"))
            colors[k]=Color3.fromHex(v)
        end
    end
    return colors
end

do
    local presets = section(config, 2, "Theme presets")
    presets.Parent.LayoutOrder = -1
    local nameInput = inputBox(presets, "Palette name")
    local status = note(presets, "Only colors are saved.")
    local _, choices, arrow = fold(presets, "Apply palette")
    local function choice(name, colors)
        button(choices, name, function()
            local font = theme.Font
            theme = table.clone(colors)
            theme.Font = font
            refresh()
            choices.Visible = false
            arrow.Text = "+"
            status.Text = "Applied " .. name
        end)
    end
    choice("Default colors", defaults)
    local readAll, save = savedItems("palette", function(name, data)
        assert(data.colors and data.colors.Background and data.colors.Secondary)
        choice(name, readColors(data))
    end)
    saveButton(presets, "Save palette", nameInput, status, save, function()
        if nameInput.Text:lower():match("^%s*default colors%s*$") then return nil, "Choose another name." end
        return paletteSnapshot()
    end)
    local ok, skipped = pcall(readAll)
    if not ok then status.Text = "Palette storage unavailable."
    elseif skipped > 0 then status.Text = "Skipped " .. skipped .. " invalid palettes." end
end

local function applyProfile(data)
    assert(type(data.values) == "table")
    local colors = readColors(data)
    local legacyDefaults={["Enable farm"]=false,["Auto equip weapon"]=false,["Auto M1"]=false,["Use skills"]=false,["Visual range"]=MAX_RANGE,["Retreat on low health"]=false,["Health threshold"]=25,["Stay time"]=10,
        Superdash=false,["Step distance"]=3,["Step interval"]=50,["Dash time"]=25,
        Players=true,["Quest NPCs"]=false,Entities=false}
    -- A profile made before target selection was saved must never start an untargeted farm.
    if data.values["Farm target"] == nil then data.values["Enable farm"] = false end
    for category in pairs(ranges) do
        legacyDefaults[category .. " range"] = data.values["Visual range"] or MAX_RANGE
    end
    legacyDefaults["No Slow / Stun"] = data.values["TP Walk"] == true
    legacyDefaults["Time BF"] = false
    legacyDefaults["CFrame Fly"] = false
    legacyDefaults["Flight speed"] = 60
    legacyDefaults["Active features"] = false
    legacyDefaults["Target badge"] = false
    legacyDefaults["Directional marker"] = false
    legacyDefaults["Recovery threshold"] = false
    legacyDefaults["Rearm health"] = 45
    legacyDefaults["Return warning"] = false
    legacyDefaults.Style = "Linear"
    legacyDefaults["Farm target"] = ""
    legacyDefaults["Auto play mission"] = data.values["Auto Mission"] == true
    legacyDefaults["Auto queue mission"] = false
    legacyDefaults["Auto explore"] = true
    legacyDefaults["Boss farm"] = false
    legacyDefaults.Boss = bossNames[1]
    legacyDefaults["Depth"] = 7
    data.values["When knocked"] = sessionInfo.knockChoice(data.values["When knocked"])
    if data.values["Retreat on low health"] == nil then
        data.values["Retreat on low health"] = data.values["Pause on low health"] or data.values["Retreat to safezone"]
    end
    legacyDefaults["Life mode"] = "Infinite lives"
    legacyDefaults["When knocked"] = "Go to safezone"
    legacyDefaults["Auto Crit"] = true
    legacyDefaults["Return after death"] = true
    legacyDefaults["Overwrite retreat on low health"] = true
    legacyDefaults.Scope = "All farms"
    for k,v in pairs(legacyDefaults) do
        if data.values[k]==nil then data.values[k]=v end
    end
    for k,c in pairs(controls) do assert(c.valid(data.values[k])) end
    local settings = sessionInfo.readFarms(data.farms, data.values)
    theme=colors
    applyingProfile = true
    local applied, err = pcall(function()
        for k,c in pairs(controls) do c.set(data.values[k]) end
        sessionInfo.loadFarms(settings)
    end)
    applyingProfile = false
    if not applied then error(err) end
    refresh()
end
local function choose(name)
    selected=name
    picker.Text=name or captionFor("Saved configs")
    options.Visible=false
    arrow.Text="+"
end
local function populate()
    local names={}
    for _,file in ipairs(listfiles(folder)) do
        local name=file:gsub("\\","/"):match("([^/]+)$")
        name=name and name:match("^profile_(.+)%.json$")
        if validName(name) then table.insert(names,name) end
    end
    table.sort(names,function(a,b) return a:lower()<b:lower() end)
    for i,name in ipairs(names) do
        if not rows[i] then
            rows[i]=button(options,name,function(b) choose(b.Text) end)
        end
        rows[i].Text=name
        rows[i].Visible=true
    end
    for i=#names+1,#rows do rows[i].Visible=false end
    return names
end
local statusLabel,autoLabel
local function run(fn)
    local ok,msg=pcall(fn)
    statusLabel.Text=ok and msg or "Config error. Check file and storage."
end
local function saveNew()
    local name=nameBox.Text:match("^%s*(.-)%s*$")
    if not validName(name) then return "Use 1-20 letters, numbers, spaces, - or _." end
    for _,other in ipairs(populate()) do
        if other:lower()==name:lower() then return "Already saved. Use Overwrite." end
    end
    if isfile(path(name)) then return "Already saved. Use Overwrite." end
    writeChecked(path(name),http:JSONEncode(snapshot()))
    populate()
    choose(name)
    nameBox.Text=""
    return "Saved "..name
end
local function loadSelected()
    if not selected then return "Select a saved config." end
    applyProfile(http:JSONDecode(readfile(path(selected))))
    return "Loaded "..selected
end
local function overwrite()
    if not selected or not isfile(path(selected)) then return "Select a saved config." end
    local file=path(selected)
    local old=readfile(file)
    local encoded=http:JSONEncode(snapshot())
    writeChecked(file..".bak",old)
    if not pcall(writeChecked,file,encoded) then
        writeChecked(file,old)
        return "Write failed. Original restored."
    end
    return "Updated "..selected
end
local function setAuto(name)
    if name and not isfile(path(name)) then return "Config missing." end
    writeChecked(autoPath,name or "-")
    automatic=name
    autoLabel.Text="Autoload  /  "..(name or "Off")
    return name and "Autoload enabled" or "Autoload disabled"
end
button(editor,"Save new",function() run(saveNew) end)
button(editor,"Load selected",function() run(loadSelected) end)
button(editor,"Overwrite selected",function() run(overwrite) end)
button(editor,"Set as autoload",function()
    if selected then run(function() return setAuto(selected) end)
    else statusLabel.Text="Select a saved config." end
end)
button(editor,"Disable autoload",function() run(function() return setAuto(nil) end) end)
autoLabel=note(editor,"Autoload  /  Off")
statusLabel=note(editor,"")
picker.Activated:Connect(function()
    if options.Visible then
        run(function() return #populate()==0 and "No saved configs yet." or "Select a config, then Load." end)
    end
end)
local function initializeConfigs()
    if not isfolder(folder) then makefolder(folder) end
    local names=populate()
    local name=isfile(autoPath) and readfile(autoPath) or "-"
    if name~="-" then
        if not table.find(names,name) then return "Autoload config missing." end
        automatic=name
        autoLabel.Text="Autoload  /  "..name
        choose(name)
        local message = loadSelected()
        sessionInfo.startup = name
        return message
    end
    return #names==0 and "Enter a name to save." or "Select a config, then Load."
end
do
    local panel = frame(root, dim(208, 30), xy(1, -14, .5, 0), dark)
    panel.Name = "ActiveFeatures"
    panel.AnchorPoint = Vector2.new(1, .5)
    panel.Visible = false
    panel.ZIndex = 2
    local edge = make("UIStroke", panel, {Color = dark})
    local accent = frame(panel, xy(1, 0, 0, 1), nil, dark)
    local header = label(panel, "", dim(208, 28), dim(0, 1), true)
    header.TextXAlignment = Enum.TextXAlignment.Left
    header.TextSize = 15
    local minimize = label(header, "-", dim(24, 28), dim(180, 0))
    local list = make("ScrollingFrame", panel, {
        Size = dim(204, 0), Position = dim(2, 29), BackgroundTransparency = 1,
        BorderSizePixel = 0, ScrollBarThickness = 3, ScrollingDirection = Enum.ScrollingDirection.Y,
    })
    local text = label(list, "", dim(185, 20), dim(8, 2))
    text.TextXAlignment = Enum.TextXAlignment.Left
    text.TextYAlignment = Enum.TextYAlignment.Top
    text.TextSize = 14
    text.TextTruncate = Enum.TextTruncate.None
    text.LineHeight = 1.22
    local collapsed = false
    bind(function()
        panel.BackgroundColor3 = theme.Background:Lerp(white, .065)
        edge.Color = theme.Background
        accent.BackgroundColor3 = theme.Secondary
        minimize.TextColor3 = theme.Secondary
        list.ScrollBarImageColor3 = theme.Secondary
        header.TextColor3 = theme.Secondary
    end)
    local function updatePanel()
        panel.Visible = sessionInfo.show == true
        if not panel.Visible then return end
        local names = {}
        local function add(key, title)
            if controls[key].get() then table.insert(names, title or captionFor(key)) end
        end
        add("Retreat on low health", "Health pause")
        add("Superdash")
        add("No Slow / Stun")
        add("Time BF")
        if sessionInfo.flying then add("CFrame Fly") end
        if currentTrip then table.insert(names, "Travel tween") end
        if sessionInfo.pvp.enabled then table.insert(names, "PvP") end
        add("Boss farm")
        add("Auto queue mission")
        add("Auto play mission")
        if controls["Enable farm"].get() or controls["Boss farm"].get() or controls["Auto play mission"].get() then
            if controls["Enable farm"].get() then
                table.insert(names, sessionInfo.farmTarget and "NPC farm" or "NPC farm (waiting)")
            end
            if sessionInfo.farmTarget then
                local active = sessionInfo.activeFarm()
                for _, key in ipairs({"Auto equip weapon", "Auto M1", "Auto Crit", "Use skills"}) do
                    if active[key] then table.insert(names, key == "Auto equip weapon" and "Auto equip" or key) end
                end
                add("Target badge")
                add("Directional marker")
            end
        end
        if targets.Players or targets.Entities or targets["Quest NPCs"] then
            local features = {}
            for name, on in pairs(enabled) do
                if on then table.insert(features, captionFor(name)) end
            end
            table.sort(features)
            for _, name in ipairs(features) do table.insert(names, name) end
        end
        header.Text = "  Active features  " .. #names
        minimize.Text = collapsed and "+" or "-"
        list.Visible = not collapsed
        text.Text = #names > 0 and table.concat(names, "\n") or "None enabled"
        local height = math.max(1, #names) * 19 + 6
        local shown = math.min(height, math.max(40, root.AbsoluteSize.Y - 80), 350)
        text.Size = dim(185, height)
        list.CanvasSize = dim(0, height)
        list.Size = dim(204, shown)
        panel.Size = dim(208, collapsed and 30 or 30 + shown)
        panel.ZIndex = window.Visible and 1 or 3
    end
    local function togglePanel()
        collapsed = not collapsed
        updatePanel()
    end
    header.Activated:Connect(togglePanel)
    local currentSecond, clock = -1, 0
    table.insert(connections, game:GetService("RunService").Heartbeat:Connect(function(dt)
        clock += dt
        if clock < 0.2 then return end
        clock = 0
        updatePanel()
        local now = math.floor(os.clock() - sessionInfo.started)
        if currentSecond ~= now then
            currentSecond = now
            sessionInfo.update()
        end
    end))
end
run(initializeConfigs)
sessionInfo.update()
selectTab(home)
print("Starlink Suite | Calamity UI ready")
