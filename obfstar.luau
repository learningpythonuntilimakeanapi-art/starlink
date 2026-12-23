local a='https://discord.gg/BCN2Fk44zU'local b='CalamityPremiumSource.luau'local
c={}local function captionFor(d)return c[d]or d end local d=game:GetService(
'UserInputService')local e=game:GetService('TweenService')local f=game:
GetService('Players').LocalPlayer:WaitForChild('PlayerGui')local g=f:
FindFirstChild('CalamityMenu')if g then g:Destroy()end local h,i,j=Color3.
fromRGB,UDim2.fromOffset,UDim2.new local k={Background=h(18,18,21),Secondary=h(
132,216,171),Font=Enum.Font.Code}local l,m=h(238,238,242),h(8,8,10)local 
function make(n,o,p)local q=Instance.new(n)for r,s in pairs(p)do q[r]=s end q.
Parent=o return q end local n=make('ScreenGui',f,{Name='CalamityMenu',
ResetOnSpawn=false,DisplayOrder=80,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
local function tween(o,p,q)e:Create(o,TweenInfo.new(q or 0.13,Enum.EasingStyle.
Quad),p):Play()end local o={}local function bind(p)table.insert(o,p)p()end local 
function refresh()for p,q in ipairs(o)do q()end end local function frame(p,q,r,s
)return make('Frame',p,{Size=q,Position=r or i(0,0),BorderSizePixel=0,
BackgroundColor3=s or m,BackgroundTransparency=s and 0 or 1})end local function 
label(p,q,r,s,t)local u=make(t and'TextButton'or'TextLabel',p,{Text=q,Size=r,
Position=s or i(0,0),TextColor3=l,TextSize=15,BackgroundTransparency=1,
BorderSizePixel=0,TextTruncate=Enum.TextTruncate.AtEnd,TextStrokeTransparency=
0.55})bind(function()u.Font=k.Font end)if t then u.AutoButtonColor=false local v
=make('UIScale',u,{Scale=1})u.MouseEnter:Connect(function()tween(v,{Scale=1.012}
)tween(u,{TextColor3=Color3.new(1,1,1)})end)u.MouseLeave:Connect(function()
tween(v,{Scale=1})refresh()end)u.Activated:Connect(function()local w=frame(u,j(1
,0,1,0),j(0.5,0,0.5,0))w.AnchorPoint=Vector2.new(0.5,0.5)local x=make('UIStroke'
,w,{Color=k.Secondary})tween(w,{Size=j(1.2,0,1.2,0)},0.23)tween(x,{Transparency=
1},0.23)game:GetService('Debris'):AddItem(w,0.25)end)end return u end local 
function bevel(p)p.BackgroundTransparency=0 p.BackgroundColor3=h(65,65,70)make(
'UIStroke',p,{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=m})make(
'UIGradient',p,{Rotation=90,Color=ColorSequence.new(Color3.new(1,1,1),h(163,163,
170))})end local function stack(p,q)make('UIListLayout',p,{Padding=UDim.new(0,q)
,SortOrder=Enum.SortOrder.LayoutOrder})p.AutomaticSize=Enum.AutomaticSize.Y end
local p=frame(n,i(566,574),j(0.5,0,0.5,0),m)p.AnchorPoint=Vector2.new(0.5,0.5)
local q=make('UIScale',p,{Scale=1})local function fit()local r=n.AbsoluteSize q.
Scale=math.clamp(math.min((r.X-12)/566,(r.Y-12)/574),0.1,1)p.Position=j(0.5,0,
0.5,0)end n:GetPropertyChangedSignal('AbsoluteSize'):Connect(fit)fit()local r=
label(p,'  Starlink Suite | Calamity',i(566,30))r.TextXAlignment=Enum.
TextXAlignment.Left r.TextSize=18 r.Active=true local s=frame(p,i(566,1),i(0,30)
,m)bind(function()p.BackgroundColor3=k.Background s.BackgroundColor3=k.Secondary
end)local t,u local function track(v,w)v.Active=true v.InputBegan:Connect(
function(x)if x.UserInputType==Enum.UserInputType.MouseButton1 or x.
UserInputType==Enum.UserInputType.Touch then t=x u=w(x.Position)u(x.Position)end
end)end track(r,function(v)local w=p.AbsolutePosition+p.AbsoluteSize/2 return
function(x)local y=w+Vector2.new(x.X-v.X,x.Y-v.Y)local z=p.AbsoluteSize/2 local
A=n.AbsoluteSize-z p.Position=i(math.clamp(y.X,z.X,A.X),math.clamp(y.Y,z.Y,A.Y))
end end)local v={d.InputChanged:Connect(function(v)if t and(v==t or(t.
UserInputType==Enum.UserInputType.MouseButton1 and v.UserInputType==Enum.
UserInputType.MouseMovement))then u(v.Position)end end),d.InputEnded:Connect(
function(v)if v==t then t=nil u=nil end end),d.InputBegan:Connect(function(v,w)
if not w and not d:GetFocusedTextBox()and v.KeyCode==Enum.KeyCode.RightShift
then p.Visible=not p.Visible end end)}n.Destroying:Connect(function()for w,x in
ipairs(v)do x:Disconnect()end end)local w,x={},nil local function selectTab(y)if
x==y then return end x=y for z,A in ipairs(w)do A.group.Visible=A==x end y.group
.GroupTransparency=1 tween(y.group,{GroupTransparency=0},0.5)refresh()end local 
function addTab(y,z)local A=4 for B,C in ipairs(w)do A+=C.width end local B=
label(p,captionFor(y),i(z,29),i(A,31),true)B.BackgroundColor3=l B.MouseEnter:
Connect(function()tween(B,{BackgroundTransparency=0.93})end)B.MouseLeave:
Connect(function()tween(B,{BackgroundTransparency=1})end)local C=frame(B,j(1,-6,
0,1),i(3,28),m)local D=make('CanvasGroup',p,{Size=i(558,507),Position=i(4,63),
BackgroundTransparency=1,Visible=false})local E=make('ScrollingFrame',D,{Size=i(
558,507),BackgroundColor3=m,BackgroundTransparency=0.48,BorderSizePixel=0,
CanvasSize=i(0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,
ScrollingDirection=Enum.ScrollingDirection.Y})local F={group=D,page=E,width=z,
button=B}table.insert(w,F)for G=1,2 do F[G]=frame(E,i(262,0),i(11+(G-1)*272,15))
stack(F[G],18)make('UIPadding',F[G],{PaddingBottom=UDim.new(0,14)})end bind(
function()C.Visible=x==F C.BackgroundColor3=k.Secondary B.TextColor3=x==F and k.
Secondary or l E.ScrollBarImageColor3=k.Secondary end)B.Activated:Connect(
function()selectTab(F)end)return F end local function section(y,z,A)local B=
frame(y[z],i(262,0),nil,m)B.AutomaticSize=Enum.AutomaticSize.Y make('UIStroke',B
,{Color=m})local C=frame(B,i(262,1),nil,m)local D=label(B,' '..A..' ',i(0,18),i(
12,-9))if A=='Auto Mission (Jujutsu Sorcerers Only)'then D.TextSize=11 end D.
AutomaticSize=Enum.AutomaticSize.X D.TextTruncate=Enum.TextTruncate.None D.
BackgroundTransparency=0 bind(function()B.BackgroundColor3=k.Background:Lerp(l,
0.065)D.BackgroundColor3=B.BackgroundColor3 C.BackgroundColor3=k.Secondary end)
local E=frame(B,i(242,0),i(10,16))stack(E,6)make('UIPadding',E,{PaddingBottom=
UDim.new(0,10)})return E end local function note(y,z)local A=label(y,z,i(242,19)
)A.TextXAlignment=Enum.TextXAlignment.Left A.TextWrapped=true A.TextTruncate=
Enum.TextTruncate.None A.AutomaticSize=Enum.AutomaticSize.Y return A end local 
function button(y,z,A)local B=label(y,captionFor(z),i(242,23),nil,true)bevel(B)
bind(function()B.BackgroundColor3=h(55,55,60):Lerp(k.Button or k.Secondary,0.17)
B.TextColor3=l end)B.Activated:Connect(function()A(B)end)return B end local y={}
local z={started=os.clock(),startup='Default'}local function inputBox(A,B)local
C=make('TextBox',A,{Size=i(242,26),Text='',PlaceholderText=B,ClearTextOnFocus=
false,TextSize=15,TextColor3=l,PlaceholderColor3=h(183,185,190)})bevel(C)bind(
function()C.Font=k.Font end)return C end local A=false local function toggle(B,C
,D,E)local F=label(B,'   '..captionFor(C),i(242,19),nil,true)F.TextXAlignment=
Enum.TextXAlignment.Left local G=frame(F,i(13,13),i(1,3))bevel(G)local H=frame(G
,i(9,9),i(2,2),m)bind(function()H.BackgroundColor3=k.Button or k.Secondary H.
Visible=D end)local function set(I)D=I H.Visible=I E(I)end y[C]={get=function()
return D end,set=set,valid=function(I)return type(I)=='boolean'end}F.Activated:
Connect(function()set(not D)end)return F end local function slider(B,C,D,E,F,G,H
,I,J)local K=frame(B,i(242,20))bevel(K)local L=frame(K,j((F-D)/(E-D),0,1,0),nil,
m)bevel(L)L.UIStroke.Enabled=false bind(function()L.BackgroundColor3=k.Slider or
k.Secondary end)local M=label(K,'',i(242,20))local function draw()M.Text=C..'  '
..(J and J(F)or F)..(H or'')end if not I then y[C]={get=function()return F end,
valid=function(N)return type(N)=='number'and N>=D and N<=E and N%1==0 end,set=
function(N)F=N draw()tween(L,{Size=j((N-D)/(E-D),0,1,0)},0.07)G(N)end}end draw()
if I then bind(function()F=I()draw()L.Size=j((F-D)/(E-D),0,1,0)end)end track(K,
function()return function(N)local O=math.clamp((N.X-K.AbsolutePosition.X)/K.
AbsoluteSize.X,0,1)local P=math.round(D+(E-D)*O)if F==P then return end F=P
tween(L,{Size=j((F-D)/(E-D),0,1,0)},0.07)draw()G(F)end end)return K end local 
function fold(B,C)local D=button(B,C,function()end)local E=frame(B,i(242,0))
stack(E,4)E.Visible=false local F=label(D,'+',i(20,22),i(220,0))D.Activated:
Connect(function()E.Visible=not E.Visible F.Text=E.Visible and'-'or'+'end)return
D,E,F end local function dropdown(B,C,D,E,F)local G,H,I=fold(B,C)G.Text=
captionFor(C)..'  '..E local function set(J)E=J G.Text=captionFor(C)..'  '..J H.
Visible=false I.Text='+'F(J)end y[C]={get=function()return E end,set=set,valid=
function(J)return table.find(D,J)~=nil end}for J,K in ipairs(D)do button(H,K,
function()set(K)end)end return G end local function colorPicker(B,C)local D,E=
fold(B,C)local F=frame(D,i(25,13),i(6,5),m)local function current()return k[C]or
k.Secondary end bind(function()F.BackgroundColor3=current()end)for G,H in
ipairs({'Red','Green','Blue'})do local I=current()slider(E,H,0,255,math.round(({
I.R,I.G,I.B})[G]*255),function(J)local K=current()local L={K.R,K.G,K.B}L[G]=J/
255 k[C]=Color3.new(table.unpack(L))refresh()end,nil,function()local J=current()
return math.round(({J.R,J.G,J.B})[G]*255)end)end if C=='Button'or C=='Slider'
then button(E,'Use secondary',function()k[C]=nil refresh()end)end end local B=
addTab('Home',59)local C=addTab('Combat',74)local D=addTab('Visuals',83)local E=
addTab('Teleports',99)local F=addTab('Farm',99)local G=addTab('Configuration',
144)local H=section(B,1,'Community')note(H,a~=''and a or'Discord invite pending'
)local function copyButton(I,J,K)button(I,J,function(L)local M=K if M==nil then
local N,O=pcall(readfile,b)M=N and O or''end local N=M~=''and type(setclipboard)
=='function'and pcall(setclipboard,M)L.Text=N and'Copied'or(M==''and
'Not configured'or'Clipboard unavailable')task.delay(1.5,function()if L.Parent
then L.Text=captionFor(J)end end)end)end if a~=''then copyButton(H,
'Copy Discord invite',a)end note(H,'Owner: yinq7')note(H,
'Join discord for support and paid access')local I=section(B,2,'Session')
dropdown(I,'Life mode',{'Infinite lives','Permadeath'},'Infinite lives',function
(J)if not A then z.applyLifeMode(J)end end)note(I,'Right Shift  /  Show or hide'
)local J=section(G,2,'Session')toggle(J,'Active features',false,function(K)z.
show=K end)copyButton(J,'Copy script')button(J,'Unload',function()n:Destroy()end
)local K=section(G,1,'Config editor')local L=section(G,2,'Colors')for M,N in
ipairs({'Background','Secondary','Button','Slider'})do colorPicker(L,N)end local
M=section(G,2,'Typography')dropdown(M,'Font',{'Code','Gotham','RobotoMono',
'SourceSans'},'Code',function(N)k.Font=Enum.Font[N]refresh()end)local N=game:
GetService('Players')local O=N.LocalPlayer local P={}local Q=game:GetService(
'HttpService')local R='CalamityConfigs'local function writeChecked(S,T)
writefile(S,T)assert(readfile(S)==T)end local function validName(S)return type(S
)=='string'and#S>=1 and#S<=20 and S:match('^[%w_%-][%w_ %-]*$')and S:sub(-1)~=
' 'end do local S=note(I,'')local T=note(I,'')local U=note(I,'')local function 
areaName()for V,W in ipairs({O,O.Character})do for X,Y in ipairs({'Area',
'Region'})do local Z=W:GetAttribute(Y)if type(Z)=='string'and Z:match('%S')and Z
~='None'then return Z end end end return'Unknown'end function z.update()local V=
math.floor(os.clock()-z.started)S.Text=string.format(
'Session  /  %02d:%02d:%02d',math.floor(V/3600),math.floor(V/60)%60,V%60)T.Text=
'Area  /  '..areaName()U.Text='Startup  /  '..z.startup end end local S,T={},{}
local U=section(E,1,'Tween')local V,W,X=false,3,nil local function cancelTrip()
local Y=X X=nil if Y then Y:Cancel()end end n.Destroying:Connect(cancelTrip)
table.insert(v,O.CharacterRemoving:Connect(cancelTrip))toggle(U,'Enable tween',V
,function(Y)V=Y if not Y then cancelTrip()end end)slider(U,'Duration',1,30,W,
function(Y)W=Y end,' s')local Y='Linear'dropdown(U,'Style',{'Linear','Sine',
'Quad','Cubic','Quart','Quint','Exponential','Circular','Back','Bounce',
'Elastic'},Y,function(Z)Y=Z end)local Z=section(C,1,'Movement')local _=Z local
aa={enabled=false,health=45,warning=false}do local ab=label(n,'',i(244,32),j(0.5
,-122,0.12,0))ab.Name='ReturnWarning'ab.BackgroundTransparency=0 ab.ZIndex=6 ab.
Visible=false local ac=make('UIStroke',ab,{ApplyStrokeMode=Enum.ApplyStrokeMode.
Border})bind(function()ab.BackgroundColor3=k.Background ac.Color=k.Secondary ab.
TextColor3=k.Secondary end)local ad=make('Sound',n,{SoundId=
'rbxasset://sounds/electronicpingshort.wav',Volume=0.18})function aa.warn(ae,af)
ab.Visible=aa.warning and ae~=nil and af>0 and af<=3 if not ab.Visible then if
ad.IsPlaying then ad:Stop()end return end ab.Text='Pause timer  '..math.ceil(af)
..' s'if not ae.warned then ae.warned=true ad:Play()end end end local ab,ac,ad=
false,25,10 local ae,af,ag=nil,nil,true function aa.release(ah)if not ah or not
ah.flags then return end for ai,aj in pairs(ah.flags)do if ai.Parent then ai.
CanCollide=aj end end ah.flags=nil end function aa.fly(ah,ai,aj)local ak=ah.part
if ah.interrupted then return aj end if not ah.origin then ah.origin,ah.height,
ah.last=ak.CFrame,0,ai ah.flags,ah.corrections={},0 end local al=math.clamp(ai-
ah.last,0,0.1)ah.last=ai local am=(ak.Position-(ah.origin.Position+Vector3.yAxis
*ah.height)).Magnitude ah.corrections=am>12 and ah.corrections+1 or 0 if not ak.
Parent or ak.Anchored or ah.corrections>=3 then ah.interrupted=true aa.release(
ah)return aj end for an,ao in pairs(ah.flags)do if not an:IsDescendantOf(ak.
Parent)then if an.Parent then an.CanCollide=ao end ah.flags[an]=nil end end for
an,ao in ipairs(ak.Parent:GetDescendants())do if ao:IsA('BasePart')then if ah.
flags[ao]==nil then ah.flags[ao]=ao.CanCollide end if ao.CanCollide then ao.
CanCollide=false end end end ah.height=math.clamp(ah.height+al*(aj and-60 or 40)
,0,200)ak.AssemblyLinearVelocity=Vector3.zero ak.AssemblyAngularVelocity=Vector3
.zero ak.CFrame=ah.origin+Vector3.yAxis*ah.height return aj and ah.height==0 end
local function finishRetreat()aa.release(ae)ae=nil aa.warn(nil,0)end button(_,
'Return now',function()if ae then ae.returnNow=true end end)local ah=note(_,
'Off')toggle(_,'Retreat on low health',false,function(ai)ab=ai if not ai then if
ae then ae.returnNow=true end ag=true end end)slider(_,'Health threshold',1,100,
ac,function(ai)ac=ai end,'%')slider(_,'Stay time',1,300,ad,function(ai)ad=ai end
,' s')toggle(_,'Recovery threshold',false,function(ai)aa.enabled=ai end)slider(_
,'Rearm health',1,100,45,function(ai)aa.health=ai end,'%')toggle(_,
'Return warning',false,function(ai)aa.warning=ai if not ai then aa.warn(nil,0)
end end)local function stepRetreat(ai,aj)if aa.knocking then return end local ak
=z.pvp if ak and ak.enabled and not ak.respectRetreat and not ae then return end
if ai and ai:GetAttribute('KnockedDown')==true and y['Auto play mission']and(y[
'Boss farm'].get()or y['Enable farm'].get()or y['Auto play mission'].get())then
return end local al=ab or(y['Boss farm']and y['Boss farm'].get())if not al and
not ae then ah.Text='Off'return end local am=ai and ai:FindFirstChild(
'HumanoidRootPart')local an=ai and ai:FindFirstChildOfClass('Humanoid')if af~=am
then finishRetreat()af=am ag=true end if not am or not an or an.Health<=0 or an.
MaxHealth<=0 then finishRetreat()ah.Text='Waiting for character'return end if ae
then local ao=an.Health*100/an.MaxHealth>math.min(ac,99.99)and(not aa.enabled or
an.Health*100/an.MaxHealth>=aa.health)local ap=ae.returnNow or aj>=ae.deadline
ao=ae.returnNow or ao if aa.fly(ae,aj,ap and ao)then finishRetreat()elseif ae.
interrupted then ah.Text='Rise interrupted - movement stopped'return elseif ap
then aa.warn(nil,0)ah.Text=ao and'Descending'or'Waiting for recovery'return end
end if al and not ae then local ao=an.Health*100/an.MaxHealth local ap=aa.
enabled and math.max(aa.health,ac)or ac if ao>math.min(ac,99.99)and ao>=ap then
ag=true elseif ag and ao<=ac and not am.Anchored then ag=false if z.
pauseForRecovery then z.pauseForRecovery()end ae={part=am,deadline=aj+ad+5}aa.
fly(ae,aj,false)end end if ae then aa.warn(ae,ae.deadline-aj)end ah.Text=ae and(
'Pause timer  '..math.ceil(ae.deadline-aj)..' s')or(ag and'Ready'or
'Waiting for recovery')end n.Destroying:Connect(finishRetreat)table.insert(v,O.
CharacterRemoving:Connect(finishRetreat))table.insert(v,game:GetService(
'RunService').Heartbeat:Connect(function()stepRetreat(O.Character,os.clock())end
))local ai=section(C,2,'Superdash  /  Q')note(ai,
'superdash may be before dash visuals depending on ping')local aj,ak,al=false,3,
50 local am toggle(ai,'Superdash',false,function(an)aj=an if not an then am=nil
end end)slider(ai,'Step distance',1,30,ak,function(an)ak=an end,' studs')slider(
ai,'Step interval',10,250,al,function(an)al=an end,' ms')local an=25 slider(ai,
'Dash time',1,200,an,function(ao)an=ao end,' s',nil,function(ao)return string.
format('%.2f',ao/100)end)local function advanceDash(ao)local ap=am if not ap
then return end if ao>=ap.stop or not ap.part.Parent or ap.part.Anchored or ap.
hum.Health<=0 or ae or X then am=nil return end while ap.nextAt<=ao and ap.
nextAt<ap.stop do ap.part.CFrame=ap.part.CFrame+ap.offset ap.nextAt+=ap.interval
end end local function beginDash(ao,ap,aq)if not aj or am or not ao or not ap or
ae or X or z.farmTarget then return end local ar=ap.MoveDirection*Vector3.new(1,
0,1)if ar.Magnitude<0.01 then ar=ao.AssemblyLinearVelocity*Vector3.new(1,0,1)if
ar.Magnitude<0.5 then return end end am={part=ao,hum=ap,offset=ar.Unit*ak,
interval=al/1000,nextAt=aq,stop=aq+an/100}advanceDash(aq)end table.insert(v,d.
InputBegan:Connect(function(ao)if ao.KeyCode~=Enum.KeyCode.Q or d:
GetFocusedTextBox()then return end local ap=O.Character if ap then beginDash(ap:
FindFirstChild('HumanoidRootPart'),ap:FindFirstChildOfClass('Humanoid'),os.
clock())end end))table.insert(v,game:GetService('RunService').Heartbeat:Connect(
function()if am then advanceDash(os.clock())end end))table.insert(v,O.
CharacterRemoving:Connect(function()am=nil end))do local ao=section(C,2,
'TP Walk')local ap,aq=false,32 toggle(ao,'TP Walk',false,function(ar)ap=ar end)
slider(ao,'Walkspeed',1,150,aq,function(ar)aq=ar end,' st/s')local ar=
RaycastParams.new()ar.FilterType=Enum.RaycastFilterType.Exclude ar.
RespectCanCollide=true local as,at,au local function allowed(av,aw)return ap and
not am and not X and not ae and not z.farmTarget and av and av:IsA('BasePart')
and not av.Anchored and aw and aw.Health>0 and not aw.Sit and not aw.
PlatformStand and not d:GetFocusedTextBox()end local av=game:GetService(
'RunService')table.insert(v,av.PreSimulation:Connect(function()at=nil if not ap
then return end local aw=O.Character local ax=aw and aw:FindFirstChild(
'HumanoidRootPart')local ay=aw and aw:FindFirstChildOfClass('Humanoid')if not
allowed(ax,ay)then return end local az=ay.MoveDirection*Vector3.new(1,0,1)if az.
Magnitude<0.01 then return end if as~=ax then as=ax ar.
FilterDescendantsInstances={aw}end au,at=az.Unit,ax.Position end))table.insert(v
,av.Heartbeat:Connect(function(aw)if not at then return end local ax=at at=nil
local ay=O.Character local az=ay and ay:FindFirstChildOfClass('Humanoid')if not
ay or as.Parent~=ay or not allowed(as,az)or az.MoveDirection:Dot(au)<=0 then
return end local aA=(as.Position-ax):Dot(au)local aB=aq*math.min(aw,0.1)if math.
abs(aA)>math.max(2,aB*2,az.WalkSpeed*aw*2)then return end local aC=aB-math.max(0
,aA)if math.abs(aC)<0.001 then return end local aD=au*aC ar.CollisionGroup=as.
CollisionGroup local aE=workspace:Blockcast(as.CFrame,as.Size,aD,ar)if aE then
aD=aD.Unit*math.max(0,aE.Distance-0.08)end as.CFrame=as.CFrame+aD end))end local 
function travel(ao,ap)if z.pvp then z.pvp.stop()end if y['Boss farm'].get()then
y['Boss farm'].set(false)end if y['Auto play mission'].get()then y[
'Auto play mission'].set(false)end local aq=y['Enable farm']if aq and aq.get()
then aq.set(false)end am=nil finishRetreat()cancelTrip()if not V then ao.CFrame=
ap return end local ar=e:Create(ao,TweenInfo.new(W,Enum.EasingStyle[Y],Enum.
EasingDirection.InOut),{CFrame=ap})X=ar ar.Completed:Once(function()if X==ar
then X=nil end end)ar:Play()end local function savedItems(ao,ap)local aq={}local 
function readAll()if not isfolder(R)then makefolder(R)end local ar={}for as,at
in ipairs(listfiles(R))do local au=at:gsub('\\','/'):match('([^/]+)$')au=au and
au:match('^'..ao..'_(.+)%.json$')if validName(au)then aq[au:lower()]=true table.
insert(ar,au)end end table.sort(ar,function(as,at)return as:lower()<at:lower()
end)local as=0 for at,au in ipairs(ar)do local av=pcall(function()ap(au,Q:
JSONDecode(readfile(R..'/'..ao..'_'..au..'.json')))end)if not av then as+=1 end
end return as end local function save(ar,as)if not validName(ar)then return
false,'Use 1-20 letters, digits, spaces, - or _.'end local at=R..'/'..ao..'_'..
ar..'.json'if aq[ar:lower()]or isfile(at)then return false,
'That name is already saved.'end writeChecked(at,Q:JSONEncode(as))aq[ar:lower()]
=true ap(ar,as)return true,'Saved '..ar end return readAll,save end local 
function saveButton(ao,ap,aq,ar,as,at)button(ao,ap,function()local au=aq.Text:
match('^%s*(.-)%s*$')local av,aw=at()if not av then ar.Text=aw return end local
ax,ay,az=pcall(as,au,av)ar.Text=ax and az or'Could not save. Check storage.'if
ax and ay then aq.Text=''end end)end do local ao=section(E,1,'Find destination')
ao.Parent.LayoutOrder=-1 local ap=inputBox(ao,'Search names or aliases')local aq
=note(ao,'')local ar=section(E,2,'Save custom location')local as=inputBox(ar,
'Location name')local at=note(ar,'Saves your position and facing.')local au,av={
},{}local function group(aw,ax)local ay=section(E,aw,ax)av[ay]=ax return ay end
local aw=group(1,'Villages')local ax=group(1,'Shops')local ay=group(2,'Custom')
local az=note(ay,'No saved locations yet.')local aA=group(2,'Landmarks')local aB
=group(1,'Bosses')local aC=group(1,'Raids')local aD={['Jujutsu High']=
'jjh academy campus',['Kuchiba Village']='town',['The Abandoned High School']=
'ahs school',['The Barrier Shrine']='barrier altar',['The old hospital']=
'clinic',['Weapons']='sword blacksmith armory',['Tailor']='clothing outfits',[
'Teahouse']='tea house cafe',['Bathhouse']='bath house onsen',[
'Cursed Warehouse Raid']='cwr warehouse',['Ton Room Raid']='trr'}local function 
filter()if not n.Parent or not ap.Parent then return end local aE=ap.Text:lower(
):match('^%s*(.-)%s*$')local aF,aG={},0 for aH,aI in ipairs(au)do local aJ=aI.
key:find(aE,1,true)~=nil aI.button.Visible=aJ if aJ then aF[aI.panel]=true aG+=1
end end for aH in pairs(av)do if aH.Parent then aH.Parent.Visible=aE==''or aF[aH
]==true end end aq.Text=aG==0 and'No matching destinations'or(aG..
' destinations')end local function destination(aE,aF,aG)if aE==aB and aB then S[
aF]=aG table.insert(T,aF)end local aH=button(aE,aF,function(aH)local aI=O.
Character local aJ=aI and aI:FindFirstChild('HumanoidRootPart')if aJ and aJ:IsA(
'BasePart')then travel(aJ,aG)else aH.Text='Character not ready'task.delay(1.5,
function()if aH.Parent then aH.Text=captionFor(aF)end end)end end)local aI=aE~=
ay and aD[aF]or''table.insert(au,{panel=aE,button=aH,key=(av[aE]..' '..aF..' '..
aI):lower()})end destination(aw,'Jujutsu High',CFrame.new(-1192.04456,63.4999962
,659.049683,0.0144624235,-6.17915532e-8,0.999895394,-9.92701246e-8,1,
6.32338555e-8,-0.999895394,-1.0017425500000001e-7,0.0144624235))destination(aw,
'Kuchiba Village',CFrame.new(-2938.93994,27.2370033,124.334785,0.0133950021,-
1.82386461e-8,0.999910295,-8.07023639e-8,1,1.93213889e-8,-0.999910295,-
8.09539387e-8,0.0133950021))destination(aA,'The Old Temple',CFrame.new(
170.757355,27.1999989,-322.918365,0.824204445,-9.29424289e-8,0.566292346,
2.9874620100000002e-8,1,1.20643762e-7,-0.566292346,-8.2517353e-8,0.824204445))
destination(aA,'The Abandoned Hamlet',CFrame.new(-685.950256,27.1999989,-
683.546509,-0.269875199,-1.67677561e-9,0.962895334,-1.34134783e-8,1,-
2.01806927e-9,-0.962895334,-1.34604026e-8,-0.269875199))destination(aA,
'The Valley',CFrame.new(-2144.87329,26.9999981,54.107193,0.119580187,-
5.85637245e-8,-0.992824554,3.5247030199999996e-8,1,-5.47416761e-8,0.992824554,-
2.8448099e-8,0.119580187))destination(aA,'The Cedor Deep',CFrame.new(-1500.36865
,27.0859795,-274.010101,-0.978823543,-5.28350741e-9,0.204705894,-
2.9641067399999996e-10,1,2.43929161e-8,-0.204705894,2.38156836e-8,-0.978823543))
destination(aA,'The Old Manor',CFrame.new(-1694.59106,24.1999989,-226.661636,-
0.875216305,1.0921516500000001e-7,0.483731776,1.07768393e-7,1,-
3.0790854299999997e-8,-0.483731776,2.5182339799999998e-8,-0.875216305))
destination(aA,'The Barrier Shrine',CFrame.new(-2107.72607,39.1999893,-
271.146088,0.449171007,-2.72193041e-8,-0.89344579,-6.772865649999999e-8,1,-
6.45154472e-8,0.89344579,8.94903565e-8,0.449171007))destination(aw,'Kogenuma',
CFrame.new(123.771065,3.19999981,1228.70813,0.996277273,-4.2725361e-9,-
0.086206913,1.5010811499999999e-9,1,-3.2213691300000002e-8,0.086206913,
3.19643654e-8,0.996277273))destination(aA,'The old hospital',CFrame.new(-
335.454651,39.8999977,293.804169,-0.0907390937,1.2157555e-8,0.995874703,-
7.65829782e-8,1,-1.91857712e-8,-0.995874703,-7.80079503e-8,-0.0907390937))
destination(ax,'Weapons',CFrame.new(-1434.9209,64.9244156,818.372681,-
0.988352537,-1.38550273e-8,-0.152181685,-1.5975910400000002e-8,1,1.2713782e-8,
0.152181685,1.49969388e-8,-0.988352537))destination(ax,'Tailor',CFrame.new(
249.545044,3.24500895,1195.69104,0.031042669,3.32774484e-8,-0.999518037,-
3.45271506e-10,1,3.3282770299999997e-8,0.999518037,-6.8808092599999995e-10,
0.031042669))destination(ax,'Teahouse',CFrame.new(36.1666222,3.64804411,
1250.46191,-0.999868631,-3.12676929e-9,0.0162103139,-2.8583964099999997e-9,1,
1.6578866300000001e-8,-0.0162103139,1.65303522e-8,-0.999868631))destination(ax,
'Bathhouse',CFrame.new(94.3549271,5.00599957,798.869507,0.0160594936,
1.06372461e-7,0.999871016,-2.61066391e-9,1,-1.0634425299999999e-7,-0.999871016,-
9.02492248e-10,0.0160594936))destination(aB,'Toji',CFrame.new(-607.865234,
3.46990085,-138.348831,-0.150966778,9.87517552e-8,-0.988538861,-4.45621957e-8,1,
1.06702096e-7,0.988538861,6.015993389999999e-8,-0.150966778))destination(aB,
'Maki',CFrame.new(-1556.07092,27.0499992,-204.477188,0.299075216,4.25159321e-8,
0.954229534,-4.09266891e-11,1,-4.45424213e-8,-0.954229534,1.32824809e-8,
0.299075216))destination(aC,'Cursed Warehouse Raid',CFrame.new(-1715.55444,
75.9420013,606.53241,-0.135316461,2.26333423e-8,0.990802407,-3.03201331e-9,1,-
2.32575363e-8,-0.990802407,-6.15125373e-9,-0.135316461))destination(aA,
'The Abandoned High School',CFrame.new(1039.83008,3.5250001,-68.1939545,
0.914564788,7.462443110000001e-8,-0.404439449,-6.860401669999999e-8,1,
2.93779827e-8,0.404439449,8.78102924e-10,0.914564788))destination(aA,
'The zenin estate',CFrame.new(948.691833,105.149994,-664.838074,0.0564825498,
6.70303137e-8,-0.998403609,1.65642522e-9,1,6.72311984e-8,0.998403609,-
5.45117063e-9,0.0564825498))destination(aB,'Hanami',CFrame.new(-2855.77588,
26.9999981,527.833862,-0.999996185,-5.86358659e-8,-0.00276407134,-5.88125033e-8,
1,6.38240962e-8,0.00276407134,6.39864126e-8,-0.999996185))destination(aB,'Naoya'
,CFrame.lookAt(Vector3.new(1134,117.3,-664),Vector3.new(1138,117.3,-664)))
destination(aC,'Ton Room Raid',CFrame.new(850.554565,99.1499786,-676.187378,
0.93530339,6.67299247e-8,0.353846848,-6.00460268e-8,1,-2.98679268e-8,-
0.353846848,6.68847466e-9,0.93530339))local aE,aF=savedItems('location',function
(aE,aF)assert(aF.version==1 and type(aF.frame)=='table'and#aF.frame==12)for aG,
aH in ipairs(aF.frame)do assert(type(aH)=='number'and math.abs(aH)<math.huge)end
local aG=CFrame.new(table.unpack(aF.frame))assert(aG.Y>workspace.
FallenPartsDestroyHeight)destination(ay,aE,aG)az.Visible=false filter()end)
saveButton(ar,'Save current location',as,at,aF,function()local aG=O.Character
local aH=aG and aG:FindFirstChild('HumanoidRootPart')if not aH or not aH:IsA(
'BasePart')then return nil,'Character not ready'end if ae or X or z.farmTarget
then return nil,'Stop movement before saving.'end if aH.Position.Y<=workspace.
FallenPartsDestroyHeight then return nil,'Below map bounds.'end ap.Text=''return
{version=1,frame={aH.CFrame:GetComponents()}}end)local aG,aH=pcall(aE)if not aG
then at.Text='Location storage unavailable.'elseif aH>0 then at.Text='Skipped '
..aH..' invalid saves.'end ap:GetPropertyChangedSignal('Text'):Connect(filter)
filter()end local ao,ap=true,80 local aq=section(D,1,'Visual targets')local ar={
Players=true,['Quest NPCs']=false,Entities=false}for as,at in ipairs({'Players',
'Quest NPCs','Entities'})do toggle(aq,at,ar[at],function(au)ar[at]=au end)end
local as=section(D,1,'Visibility')local at=5000 local au={}do local av,aw=fold(
aq,'Category ranges')for ax,ay in ipairs({'Players','Quest NPCs','Entities',
'Bosses'})do au[ay]=at slider(aw,ay..' range',0,at,at,function(az)au[ay]=az end,
nil,nil,function(az)return az==at and'All'or az..' st'end)end local ax=section(D
,2,'Farm target')toggle(ax,'Target badge',false,function(ay)z.badge=ay end)
toggle(ax,'Directional marker',false,function(ay)z.marker=ay end)end local 
function withinRange(av,aw)local ax=au[av]return ax==at or aw<=ax end local 
function feature(av,aw,ax)k[aw]=ax toggle(av,aw,false,function(ay)P[aw]=ay end)
colorPicker(av,aw)end feature(as,'Box',k.Secondary)feature(as,'3D box',h(116,191
,255))feature(as,'Highlight',h(181,144,255))feature(as,'Skeleton',l)feature(as,
'Tracers',h(255,198,108))local av=section(D,1,'Player details')feature(av,'Name'
,l)feature(av,'Distance',h(160,205,255))feature(av,'Health bar',h(119,225,150))
feature(av,'Health %',l)local aw=section(D,2,'R6 preview')local ax=section(D,2,
'Calamity')feature(ax,'Permadeath indicator',h(255,98,98))local ay=make(
'ViewportFrame',aw,{Size=i(242,288),BackgroundColor3=h(23,24,30),BorderSizePixel
=0,Ambient=h(153,160,178),LightColor=h(255,244,225),LightDirection=Vector3.new(-
1,-1,-1)})local az=make('Camera',ay,{CFrame=CFrame.new(0,0,10),FieldOfView=44})
ay.CurrentCamera=az local aA=make('Model',ay,{Name='R6'})local aB,aC,aD=h(255,
208,132),h(62,121,193),h(83,150,98)local aE={}local function block(aF,aG,aH,aI,
aJ,aK)local aL=make('Part',aA,{Name=aF,Anchored=true,Size=Vector3.new(aI,aJ,1),
CFrame=CFrame.new(aG,aH,0),Color=aK,Material=Enum.Material.SmoothPlastic,
TopSurface=Enum.SurfaceType.Smooth,BottomSurface=Enum.SurfaceType.Smooth})aE[aL]
=aK return aL end local aF=block('Torso',0,0.5,2,2,aC)local aG=block('Head',0,2,
2,1,aB)make('SpecialMesh',aG,{MeshType=Enum.MeshType.Head,Scale=Vector3.new(1.25
,1.25,1.25)})make('Decal',aG,{Face=Enum.NormalId.Front,Texture=
'rbxasset://textures/face.png'})for aH,aI in ipairs({'Left','Right'})do local aJ
=aH==1 and-1 or 1 block(aI..' Arm',aJ*1.5,0.5,1,2,aB)block(aI..' Leg',aJ*0.5,-
1.5,1,2,aD)end aA.WorldPivot=CFrame.identity slider(aw,'Sample health',0,100,ap,
function(aH)ap=aH end,'%')toggle(aw,'Auto rotate',ao,function(aH)ao=aH end)local
aH=frame(n,j(1,0,1,0))p.ZIndex=2 do local aI=frame(aH,i(22,22))aI.Name=
'FarmMarker'aI.AnchorPoint=Vector2.new(0.5,0.5)aI.ZIndex=5 aI.Visible=false
local aJ=frame(aI,i(13,13),i(11,11),m)aJ.AnchorPoint=Vector2.new(0.5,0.5)aJ.
Rotation=45 local aK=make('UIStroke',aJ,{Thickness=2})local aL=frame(aI,i(22,22)
)local aM={}for aN,aO in ipairs({-1,1})do local aP=frame(aL,i(16,4),i(11,11+aO*5
),l)aP.AnchorPoint=Vector2.new(0.5,0.5)aP.Rotation=-aO*40 make('UIStroke',aP,{
Color=m,Thickness=1})table.insert(aM,aP)end local aN=label(aI,'',i(98,18),i(-38,
24))aN.TextSize=14 aN.TextStrokeTransparency=0 bind(function()aK.Color=k.
Secondary for aO,aP in ipairs(aM)do aP.BackgroundColor3=k.Secondary end end)
function z.drawMarker(aO,aP)aI.Visible=false local aQ=z.farmTarget if not aO or
not aP or not aQ or not(z.badge or z.marker)then return end local aR=aQ:
FindFirstChild('HumanoidRootPart')if not aR or not aR:IsA('BasePart')then return
end local aS=(aR.Position-aP.Position).Magnitude if not withinRange(aQ:
GetAttribute('Boss')and'Bosses'or'Entities',aS)then return end local aT=n.
AbsoluteSize if aT.X<120 or aT.Y<100 then return end local aU,aV=aO:
WorldToScreenPoint(aR.Position)aJ.Visible=aV aL.Visible=not aV aN.Visible=not aV
if aV then if not z.badge then return end local aW=aO:WorldToScreenPoint(aR.
Position+Vector3.yAxis*3)local aX=aW.Z>0 and math.min(aW.Y,aU.Y)or aU.Y aI.
Position=i(math.clamp(aU.X,14,aT.X-14),math.clamp(aX-30,14,aT.Y-14))else if not
z.marker then return end local aW=aO.CFrame:PointToObjectSpace(aR.Position)local
aX=Vector2.new(aW.X,-aW.Y)if aX.Magnitude<0.001 then aX=Vector2.new(0,1)end
local aY=aT*0.5 local aZ=math.max(math.abs(aX.X)/(aY.X-53),math.abs(aX.Y)/(aY.Y-
36))local a_=aY+aX/aZ aI.Position=i(a_.X,a_.Y)aL.Rotation=math.deg(math.atan2(aX
.Y,aX.X))aN.Text=math.round(aS)..' st'end aI.Visible=true end end local function 
overlay(aI)local aJ=frame(aI,j(1,0,1,0))local aK=frame(aJ,i(0,0))local aL=make(
'UIStroke',aK,{Thickness=1})local aM=frame(aJ,i(5,0),nil,m)local aN=frame(aM,i(3
,0),nil,l)aN.AnchorPoint=Vector2.new(0,1)local aO={group=aJ,box=aK,border=aL,bar
=aM,meter=aN,lines={}}for aP,aQ in ipairs({'Name','Distance','Health %',
'Permadeath indicator'})do local aR=make('TextLabel',aJ,{BackgroundTransparency=
1,TextStrokeTransparency=0.4,TextTruncate=Enum.TextTruncate.AtEnd})aR.TextSize=
14 aR.ZIndex=3 aO[aQ]=aR end return aO end local function segment(aI,aJ,aK,aL)if
not aJ or not aK then return end aI.count+=1 local aM=aI.lines[aI.count]if not
aM then aM=frame(aI.group,i(0,1),nil,aL)aM.AnchorPoint=Vector2.new(0.5,0.5)aI.
lines[aI.count]=aM end local aN=aK-aJ local aO=(aJ+aK)*0.5 aM.Visible=true aM.
Position=i(aO.X,aO.Y)aM.Size=i(aN.Magnitude+1,1.4)aM.Rotation=math.deg(math.
atan2(aN.Y,aN.X))aM.BackgroundColor3=aL end local aI={{1,2},{2,4},{4,3},{3,1},{5
,6},{6,8},{8,7},{7,5},{1,5},{2,6},{3,7},{4,8}}local function skeleton(aJ,aK,aL)
local function point(aM,aN)local aO=aK:FindFirstChild(aM)if aO and aO:IsA(
'BasePart')then return aL(aO.CFrame*Vector3.new(0,aO.Size.Y*(aN or 0),0))end end
local function bone(aM,aN)segment(aJ,aM,aN,k.Skeleton)end local aM=aK:
FindFirstChild('Torso')local aN=point(aM and'Torso'or'UpperTorso',0.34)local aO=
point(aM and'Torso'or'LowerTorso',-0.4)bone(point('Head'),aN)bone(aN,aO)for aP,
aQ in ipairs({'Left','Right'})do for aR,aS in ipairs({'Arm','Leg'})do local aT=
aS=='Arm'and aN or aO if aM then local aU=aQ..' '..aS local aV=point(aU,0.36)
bone(aT,aV)bone(aV,point(aU,-0.45))else local aU=point(aQ..'Upper'..aS,0.4)local
aV=point(aQ..'Lower'..aS,0.45)bone(aT,aU)bone(aU,aV)bone(aV,point(aQ..(aS=='Arm'
and'Hand'or'Foot')))end end end end local function draw(aJ,aK,aL,aM,aN,aO,aP,aQ,
aR,aS)local aT={}local aU,aV,aW,aX=math.huge,math.huge,-math.huge,-math.huge for
aY=0,7 do local aZ=aN(aL*(aM*Vector3.new(aY%2-0.5,math.floor(aY/2)%2-0.5,math.
floor(aY/4)-0.5)))if not aZ then aJ.group.Visible=false return end aT[aY+1]=aZ
aU,aV,aW,aX=math.min(aU,aZ.X),math.min(aV,aZ.Y),math.max(aW,aZ.X),math.max(aX,aZ
.Y)end aJ.group.Visible=true aJ.count=0 local aY=(aU+aW)/2 if P['3D box']then
for aZ,a_ in ipairs(aI)do segment(aJ,aT[a_[1] ],aT[a_[2] ],k['3D box'])end end
if P.Skeleton then skeleton(aJ,aK,aN)end local aZ=math.round(9+7/(1+aQ/85))local
a_=math.max(2,math.round(aZ*0.32))local a0=aZ+4 local a1=aS~=nil and aS~=
'infinite'and P['Permadeath indicator']==true if P.Tracers then segment(aJ,
Vector2.new(aO.X/2,aO.Y),Vector2.new(aY,aX+(((aR and P['Health %'])or a1)and a0+
a_ or 0)),k.Tracers)end for a2=aJ.count+1,#aJ.lines do aJ.lines[a2].Visible=
false end aJ.box.Visible=P.Box==true aJ.box.Position=i(aU,aV)aJ.box.Size=i(aW-aU
,aX-aV)aJ.border.Color=k.Box aJ.bar.Visible=aR~=nil and P['Health bar']==true aJ
.bar.Position=i(aU-8,aV)aJ.bar.Size=i(5,aX-aV)aJ.meter.Position=j(0,1,1,-1)aJ.
meter.Size=i(3,math.max(0,aX-aV-2)*(aR or 0))aJ.meter.BackgroundColor3=k[
'Health bar']local function caption(a2,a3,a4)local a5=aJ[a2]a5.Visible=a3~=nil
and P[a2]==true and(a2~='Permadeath indicator'or a1)if not a5.Visible then
return 0 end if a5.Text~=a3 or a5.Font~=k.Font or a5.TextSize~=aZ then a5.Font=k
.Font a5.TextSize=aZ a5.Text=a3 local a6=game:GetService('TextService'):
GetTextSize(a3,aZ,k.Font,Vector2.new(2000,100))a5.Size=i(math.ceil(a6.X)+2,a0)
end a5.TextColor3=k[a2]a5.Position=i(aY-a5.Size.X.Offset/2,a4)return a5.Size.X.
Offset end local a2=aV-a0-a_/2 local a3=caption('Name',aP,a2)local a4=caption(
'Distance',math.round(aQ)..' st',a2)if a3>0 and a4>0 then local a5=aY-(a3+a_+a4)
/2 aJ.Name.Position=i(a5,a2)aJ.Distance.Position=i(a5+a3+a_,a2)end local a5=aX+
a_/2 local a6=caption('Health %',aR and math.round(aR*100)..'%',a5)local a7=
caption('Permadeath indicator','PERMADEATH',a5)if a6>0 and a7>0 then local a8=aY
-(a6+a_+a7)/2 aJ['Health %'].Position=i(a8,a5)aJ['Permadeath indicator'].
Position=i(a8+a6+a_,a5)end end local aJ=overlay(ay)local function projectDemo(aK
)local aL=144/math.tan(math.rad(22))/(10-aK.Z)return Vector2.new(121+aK.X*aL,144
-aK.Y*aL)end local aK={}local function remove(aL)local aM=aK[aL]if aM then aM.
group:Destroy()aM.glow:Destroy()aK[aL]=nil end end table.insert(v,N.
PlayerRemoving:Connect(remove))n.Destroying:Connect(function()for aL in pairs(aK
)do remove(aL)end end)local function resolve(aL,aM)local aN=aL.Character if not
aN or not aN:IsDescendantOf(workspace)then aN=(aM and aM:FindFirstChild(aL.Name)
)or workspace:FindFirstChild(aL.Name)end if not aN or aN==O.Character or not aN:
IsA('Model')then return end local aO=aN:FindFirstChild('HumanoidRootPart')or aN:
FindFirstChild('Torso')or aN:FindFirstChild('UpperTorso')if aO and aO:IsA(
'BasePart')then return aN,aO end end local function entityFolder()local aL=
workspace:FindFirstChild('World')return aL and aL:FindFirstChild('Entities')end
local function entityRoot(aL,aM)if not aL:IsA('Model')or aL==O.Character or N:
FindFirstChild(aL.Name)or N:GetPlayerFromCharacter(aL)then return end local aN=
aL:FindFirstChildOfClass('Humanoid')if aN and aN.Health<=0 then return end local
aO=aL:FindFirstChild('HumanoidRootPart')if aM then local aP=aL:GetAttribute(
'Faction')if not aN or aL:GetAttribute('TrainingDummy')or aL:GetAttribute(
'StoryPerson')or aP=='Dummy'or aP=='Civilian'then return end else aO=aO or aL.
PrimaryPart or aL:FindFirstChild('Torso')end if aO and aO:IsA('BasePart')then
return aO,aN end end local aL={'Boss','CurseUserName','KaisenName','NPCName',
'DisplayName','EntityName','EnemyName','MobName','Name','StoryPerson'}local 
function entityName(aM,aN)for aO,aP in ipairs(aL)do local aQ=aM:GetAttribute(aP)
if type(aQ)=='string'and aQ:match('%S')then return aQ end end if aN and aN.
DisplayName~=''and aN.DisplayName~=aM.Name then return aN.DisplayName end if aM.
Name:match('^%x+%-%x+%-%x+%-%x+%-%x+$')then return'Entity'end return aM.Name end
do local aM=game:GetService('GuiService')local aN=game:GetService('RunService')
local aO=7 local aP=aO local function underNpc(aQ)local aR=aQ.LookVector*Vector3
.new(1,0,1)if aR.Magnitude<0.001 then aR=Vector3.yAxis:Cross(aQ.RightVector)end
return CFrame.lookAlong(aQ.Position-Vector3.yAxis*aP,Vector3.yAxis,-aR.Unit)end
local aQ=0.12 local aR=0.35 local aS=1 local aT=0.5 local aU=0x5a local aV=0x52
local aW=1 local function inputBlocked(aX)if type(isrbxactive)~='function'or not
isrbxactive()then return'Focus Roblox'end if aM.MenuIsOpen or d:
GetFocusedTextBox()then return'Menu or typing'end if O.GameplayPaused then
return'Loading area'end if aX then if d:IsMouseButtonPressed(Enum.UserInputType.
MouseButton1)then return'Mouse held'end local aY,aZ=d:GetMouseLocation(),
workspace.CurrentCamera if not aZ or aY.X<0 or aY.Y<aM:GetGuiInset().Y or aY.X>=
aZ.ViewportSize.X or aY.Y>=aZ.ViewportSize.Y then return'Move cursor into game'
end for a_,a0 in ipairs(f:GetGuiObjectsAtPosition(aY.X,aY.Y))do if a0:IsA(
'GuiButton')or a0:IsA('TextBox')or a0:IsA('ScrollingFrame')or a0==p or a0:
IsDescendantOf(p)then return'Move cursor off UI'end end end end local function 
sendInput(aX,aY)local aZ=inputBlocked(aX)if aZ then return aZ end if aX then if
type(mouse1click)~='function'or not pcall(mouse1click)then return
'M1 unavailable'end elseif type(keytap)~='function'or not pcall(keytap,aY)then
return aY==0x45 and'E unavailable'or aY==aV and'R unavailable'or'Z unavailable'
end end local function isWeaponDrawn(aX)if not aX then return nil end local aY=
aX:FindFirstChild('Hilts')local aZ=aX:FindFirstChild('Torso')for a_,a0 in
ipairs(aX:GetChildren())do if a0.Name=='Weapon'and a0:IsA('Model')then local a1=
a0:FindFirstChild('Prop')if a1 and a1:IsA('Weld')and a1.Part0 then if aY and a1.
Part0.Parent==aY then return true end if aZ and a1.Part0==aZ then return false
end end end end return nil end local aX=section(F,1,'NPC farm')local aY=section(
F,2,'Farm settings')local aZ,a_,a0=fold(aX,'Select NPC')local a1=note(aX,
'No selection')local a2='All farms'local a3={}local a4={'Depth','When knocked',
'Return after death','Auto equip weapon','Auto M1','Auto Crit','Use skills'}
local a5=false local function copySettings(a6)local a7={skills=table.clone(a6.
skills or{}),follow=a6.follow==true}for a8,a9 in ipairs(a4)do a7[a9]=a6[a9]end
return a7 end dropdown(aY,'Scope',{'All farms','NPC farm','Boss farm',
'Mission farm'},a2,function(a6)a2=a6 if not A then z.paintFarm()end end)local a6
=note(aY,'Weapon unknown')local a7=note(aY,'Idle')local a8=false local a9=false
local ba=false local bb=section(F,1,'Auto Mission (Jujutsu Sorcerers Only)')
local bc={enabled=false,explore=true,visits={},nextRead=0,nextMove=0}local bd
function bc.normalize(be)return(be:gsub('<.->',''):gsub('\u{2019}',"'"):gsub(
'%s+',' '):match('^%s*(.-)%s*$')):lower()end function bc.parse(be)local bf,bg,bh
,bi for bj,bk in ipairs(be)do local bl=bc.normalize(bk)if bl=='the undercity'
then bf=true end if bl=='find the curse user'then bg=true end if bl==
"don't hurt the civilians"then bh=true end local bm=bl:match('^put down (.+)$')
if bm then if bi and bi~=bm then return end bi=bm end end if not bf or not bh
then return end if bi then return'hunt',bi end if bg then return'search'end end
function bc.lakeDestination()local be=workspace:FindFirstChild('Locations')local
bf=be and be:FindFirstChild('Tundra')local bg=bf and bf:FindFirstChild(
'MissionKit')local bh=bg and bg:FindFirstChild('Areas')local bi=bh and bh:
FindFirstChild('Lake')local bj=bg and bg:FindFirstChild('Zones')local bk=bj and
bj:FindFirstChild('TheFrozenLake')local bl=bi and bi.Position or Vector3.new(
6370,415,265)if bk and not bi then local bm=bk.CFrame:PointToObjectSpace(bl)if
math.abs(bm.X)>bk.Size.X/2 or math.abs(bm.Z)>bk.Size.Z/2 then bl=bk.Position end
end local bm=RaycastParams.new()bm.RespectCanCollide=true bm.
FilterDescendantsInstances={workspace:FindFirstChild('World'),bg,O.Character}
local bn=workspace:Raycast(bl+Vector3.yAxis*90,-Vector3.yAxis*300,bm)if bn and
bn.Normal.Y>0.6 then return bn.Position end return Vector3.new(6420,387.64,120)
end function bc.tundraSpots(be,bf,bg,bh)local bi=workspace:FindFirstChild(
'Locations')local bj=bi and bi:FindFirstChild('Tundra')local bk=bj and bj:
FindFirstChild('MissionKit')local bl=bk and bk:FindFirstChild('Areas')local bm=
bk and bk:FindFirstChild(bh and'BossSpots'or'Spots')local bn,bo,bp={},{},{}if(
not bl or not bm)and bg~=2 then return bn end local function clean(bq)return bc.
normalize(bq):gsub('[%.!]+$','')end for bq,br in ipairs(be:GetChildren())do
local bs=br:FindFirstChild('Text')if br:IsA('Frame')and br.Visible and bs and bs
:IsA('TextLabel')and bs.Visible then local bt=clean(bs.Text):match(
'^exorcise the curse out by (.+)$')if bt then bo[bt]=true end end end for bq,br
in ipairs(bf:GetChildren())do local bs=br:FindFirstChild('Under')if br.Name==
'Pin'and br:IsA('GuiObject')and br.Visible and bs and bs:IsA('TextLabel')then bp
[clean(bs.Text)]=true end end for bq,br in ipairs(bl and bm and bm:GetChildren()
or{})do local bs=bl:FindFirstChild(tostring(br:GetAttribute('Area')))if bs and
br:IsA('BasePart')and tonumber(br:GetAttribute('Zone'))==bg then local bt=bs:
GetAttribute('Name')or bs.Name local bu=clean(bt)if bh or bo[bu]or bp[bu]then bn
[br.Name]={pos=br.Position,label=bt,pinned=bp[bu]==true}end end end if not bh
and bg==2 and(bo['the frozen lake']or bp['the frozen lake'])then local bq=false
for br,bs in pairs(bn)do if clean(bs.label)=='the frozen lake'then bq=true end
end if not bq then bn.Spot10={pos=Vector3.new(6420,390.14,120),label=
'the frozen lake',pinned=bp['the frozen lake']}end end return bn end function bc
.visitCamp(be,bf)local bg=bc.points or{}local bh=bg[bc.spot]if bc.lastVisit and
bf-bc.lastVisit>1 then bc.arrived=nil end bc.lastVisit=bf if(not bc.travelOnly
or bc.phase=='objective')and bh and bc.arrived and bf-bc.arrived>=15 then bc.
checked[bc.spot]=bf bh=nil end if not bh then bc.spot,bc.arrived=nil,nil local
bi=math.huge for bj,bk in pairs(bg)do local bl=bc.checked[bj]local bm=bl and(
100000+bl)or((bk.pinned and 0 or 10000)+(bk.pos-be.Position).Magnitude)if bm<bi
then bi,bc.spot,bh=bm,bj,bk end end end if not bh then bd.Text=bc.phase==
'pursuit'and'Waiting for curse user marker'or'Waiting for objective or curse'
return end local bi=bh.pos+Vector3.yAxis*3 if(be.Position-bi).Magnitude>9 then
bc.arrived=nil if bf>=(bc.nextTravel or 0)then bc.nextTravel=bf+1.5 be.
AssemblyLinearVelocity=Vector3.zero be.CFrame=CFrame.new(bi)*be.CFrame.Rotation
end bd.Text='Traveling to '..bh.label return end bc.arrived=bc.arrived or bf if
bc.travelOnly then bd.Text=bh.label..' / waiting for next objective'return end
bd.Text=bh.label..' / waiting '..math.ceil(15-(bf-bc.arrived))..' s'end bc.
forestSpots={['the deep hollow']=Vector3.new(710,256.17,6900),[
'the foot of the cliff']=Vector3.new(-115,270.91,6455),['the sunken court']=
Vector3.new(35,269.61,6495),['the north gorge']=Vector3.new(120,268.89,6160),[
'the broken arcade']=Vector3.new(-590,444.68,6270),['the colonnade']=Vector3.
new(-510,442.47,6500),['the standing stones']=Vector3.new(-690,442.48,6670),[
"the terrace's edge"]=Vector3.new(-390,441.7,6710)}function bc.crownTarget(be,bf
)if not be or not be.Enabled then return end local bg=tostring(be:GetAttribute(
'Shown')or'')local bh=(','..bg):find(',boss:%d+:')~=nil if not bh or(not bf and
bg:find(',',1,true))then return end local bi=not bg:find(',',1,true)local bj for
bk,bl in ipairs(be:GetChildren())do if bl.Name~='Pin'or not bl:IsA('GuiObject')
or not bl.Visible then continue end local bm=bl:FindFirstChild('Under')local bn=
bl:FindFirstChild('Icon',true)local bo=bn and(bn:IsA('ImageLabel')or bn:IsA(
'ImageButton'))and bn.Image=='rbxassetid://93830898841247'if not(bo or(bi and
not bn))or not bm or not bm:IsA('TextLabel')then continue end local bp=bc.
normalize(bm.Text)if bp==''or bp:match('%.%.+$')or(bf and bp~=bf)then continue
end if bj and bj~=bp then return end bj=bp end return bj end function bc.
pursuitPoints(be,bf,bg)local bh=workspace:FindFirstChild('Locations')local bi=bg
=='cu_forest'or bg=='forest'bc.pursuitJob=bg local bj=bh and bh:FindFirstChild(
bi and'Forest'or bg=='cu_gymnasium'and'Gymnasium'or'Hospital')local bk=bj and bj
:FindFirstChild('MissionKit')local bl=bk and bk:FindFirstChild('Areas')local bm=
bg=='forest'and be:GetAttribute('Phase')=='boss'local bn=bk and bk:
FindFirstChild(bm and'BossSpots'or'Spots')bc.pursuitZones=bk and bk:
FindFirstChild('Zones')local bo,bp={},{}if not bl then return bo end for bq,br
in ipairs(be:GetChildren())do local bs=br:FindFirstChild('Under')if br.Name==
'Pin'and br:IsA('GuiObject')and br.Visible and bs and bs:IsA('TextLabel')then bp
[bc.normalize(bs.Text)]=true end end local bq=bf:FindFirstChild('Sub',true)local
br=bq and bq:IsA('TextLabel')and bc.normalize(bq.Text):gsub('%s','')or''if bg==
'forest'then local bs={}for bt,bu in ipairs(bf:GetChildren())do local bv=bu:
FindFirstChild('Text')if bu:IsA('Frame')and bu.Visible and bv and bv:IsA(
'TextLabel')and bv.Visible then local bw=bc.normalize(bv.Text):match(
'^exorcise the curse out by (.+)$')if bw then bs[bw]=true end end end if next(bs
)then local bt={}for bu in pairs(bs)do if bp[bu]then bt[bu]=true end end bp=
next(bt)and bt or bs end end local function wanted(bs)local bt=bs:gsub('%s','')
return bp[bs]or((not bi or not next(bp))and(br=='movementaround'..bt or br==
'lastseen:'..bt))end for bs,bt in ipairs(bl:GetChildren())do local bu=bt:
GetAttribute('Name')if bt:IsA('BasePart')and type(bu)=='string'then local bv=bc.
normalize(bu)if wanted(bv)then local bw=false for bx,by in ipairs(bn and bn:
GetChildren()or{})do if by:IsA('BasePart')and by:GetAttribute('Area')==(bt:
GetAttribute('Id')or bt.Name)then bo[by]={pos=by.Position,label=bu,pinned=bp[bv]
}bw=true end end if not bw and bi then local bx=RaycastParams.new()bx.
RespectCanCollide=true bx.FilterDescendantsInstances={bk,workspace:
FindFirstChild('World'),O.Character}local by=workspace:Raycast(bt.Position+
Vector3.yAxis*65,-Vector3.yAxis*220,bx)if by and by.Normal.Y>0.6 then bo[bt]={
pos=by.Position,label=bu,pinned=bp[bv]}end elseif not bw then bo[bt]={pos=bt.
Position-Vector3.yAxis*3,label=bu,pinned=bp[bv]}end end end end if bi and not
next(bo)then for bs,bt in pairs(bc.forestSpots)do if wanted(bs)then bo[bs]={pos=
bt,label=bs,pinned=true}end end if not next(bo)and(next(bp)or br~='')and os.
clock()>=(bc.nextForestStream or 0)then bc.nextForestStream=os.clock()+4 task.
spawn(function()pcall(function()O:RequestStreamAroundAsync(Vector3.new(-250,300,
6492),2)end)end)end end return bo end function bc.inPursuit(be)local bf=be:
GetAttribute('MissionTarget')local bg=O:GetAttribute('MissionWith')or O.UserId
if bf~=nil and tostring(bf)~=tostring(bg)and tostring(bf)~=tostring(O.UserId)
then return false end local bh=be:GetAttribute('Mission')local bi=bc.pursuitJob
and bc.pursuitJob:gsub('^cu_','')if bh and bh~=bc.pursuitJob and bh~=bi then
return false end if bi~='hospital'and be:GetAttribute('Faction')=='CurseUser'and
not bf and bh~=bc.pursuitJob then return false end if bf or bh then return true
end local bj=be:FindFirstChild('HumanoidRootPart')if not bj or not bj:IsA(
'BasePart')or not bc.pursuitZones then return false end for bk,bl in ipairs(bc.
pursuitZones:GetChildren())do if bl:IsA('BasePart')then local bm=bl.CFrame:
PointToObjectSpace(bj.Position)local bn=bl.Size*0.5 if math.abs(bm.X)<=bn.X and
math.abs(bm.Y)<=bn.Y+2 and math.abs(bm.Z)<=bn.Z then return true end end end
return false end function bc.crowdCandidate(be)if be:GetAttribute('Civilian')or
be:GetAttribute('CrowdFight')or be:GetAttribute('CivilianName')or be:
GetAttribute('StoryPerson')then return false end local bf=be:GetAttribute(
'Faction')local bg=be:GetAttribute('MissionCrowd')local bh=be:GetAttribute(
'CurseUserSeed')if not bh or(bg and bg~=O.UserId)then return false end if bf==
'CurseUser'then return bg==O.UserId or(be==bc.crowdTarget and bh==bc.crowdSeed)
end return not bf and bg==O.UserId and be:GetAttribute('Disguised')==true end
function bc.readCrowd(be)local bf=entityFolder()local bg,bh,bi,bj=nil,0,Vector3.
zero,0 for bk,bl in ipairs(bf and bf:GetChildren()or{})do if bl:GetAttribute(
'CrowdFight')==O.UserId then local bm=bl:FindFirstChild('HumanoidRootPart')if bm
then bi+=bm.Position bj+=1 end elseif bc.crowdCandidate(bl)and entityRoot(bl,
true)then bg,bh=bl,bh+1 end end bc.crowdTarget=bh==1 and bg or nil bc.crowdSeed=
bc.crowdTarget and bg:GetAttribute('CurseUserSeed')bc.points,bc.travelOnly={},
true if bh==0 then local bk if bj>=4 then bk=bi/bj else for bl,bm in ipairs(be:
GetChildren())do local bn=bm:FindFirstChild('Under')if bm.Name=='Pin'and bm.
Visible and bn and bc.normalize(bn.Text)=='the crowd'then local bo=bm:
FindFirstChild('Distance')local bp=bo and tonumber((bo.Text:gsub(',',''):match(
'%d+')))local bq=workspace.CurrentCamera local br=O.Character and O.Character:
FindFirstChild('HumanoidRootPart')if bq and bp and os.clock()>=(bc.
nextCrowdStream or 0)and tostring(be:GetAttribute('Shown')):find('search:%d+:on'
)then bc.nextCrowdStream=os.clock()+3 local bs=bm.AbsolutePosition local bt=bq:
ViewportPointToRay(bs.X,bs.Y)task.spawn(function()pcall(function()O:
RequestStreamAroundAsync(bt.Origin+bt.Direction*bp,2)end)end)end local bs=
Vector3.new(3862,5.74659,4019)if br and bp and math.abs((br.Position-bs).
Magnitude-bp)<12 then bk=bs end break end end end if bk then bc.points.Crowd={
pos=bk,label='the crowd',pinned=true}end end bc.summary=bh>1 and
'Undercity / ambiguous suspects'or'Undercity / locating curse user'return'crowd'
,nil,1 end function bc.objectivePoints(be,bf,bg,bh)local bi,bj,bk={},{},{}local
bl=workspace:FindFirstChild('Locations')if not bl then return bi end local 
function key(bm)return(bc.normalize(bm):gsub('[%.!]+$',''))end for bm,bn in
ipairs(be:GetChildren())do local bo=bn:FindFirstChild('Under')if bn.Name=='Pin'
and bn:IsA('GuiObject')and bn.Visible and bo and bo:IsA('TextLabel')then bj[key(
bo.Text)]=true end end for bm,bn in ipairs(bf:GetChildren())do local bo,bp=bn:
FindFirstChild('Text'),bn:FindFirstChild('Count')if bn:IsA('Frame')and bn.
Visible and bo and bo:IsA('TextLabel')and bo.Visible and bn.Name~='civilians'and
bn.Name~='aware'and bn.Name~='invader'then local bq=bp and bp:IsA('TextLabel')
and bp.Visible and bp.Text or''local br,bs=bq:match('(%d+)%s*/%s*(%d+)')if not
bs or tonumber(bs)==0 or tonumber(br)<tonumber(bs)then table.insert(bk,key(bo.
Text))end end end local bm=bg:gsub('^cu_',''):gsub('^crowd_',''):gsub('[^%w]',''
)local bn=({undercity='undergroundcity',boiler='boilerlevels'})[bm]or bm local
bo for bp,bq in ipairs(bl:GetChildren())do local br=bq:FindFirstChild(
'MissionKit')if br and(bq.Name:lower()==bn or key(br:GetAttribute('Region')or'')
==bh)then bo=br break end end if not bo then return bi end local bp=bo:
FindFirstChild(be:GetAttribute('Phase')=='boss'and'BossSpots'or'Spots')for bq,br
in ipairs({'Areas','Zones'})do local bs=bo:FindFirstChild(br)for bt,bu in
ipairs(bs and bs:GetChildren()or{})do if not bu:IsA('BasePart')then continue end
local bv=key(bu:GetAttribute('Name')or bu.Name)if#bv<3 then continue end local
bw=bj[bv]and be.Enabled for bx,by in ipairs(bk)do if by==bv or by:sub(-#bv-1)==
' '..bv then bw=true break end end if not bw then continue end local bx=false
for by,bz in ipairs(bp and bp:GetChildren()or{})do local bA=bu:GetAttribute(
'Zone')local bB=br=='Areas'and bz:GetAttribute('Area')==(bu:GetAttribute('Id')or
bu.Name)or br=='Zones'and bA~=nil and bz:GetAttribute('Zone')==bA if bB and bz:
IsA('BasePart')then bi[bz]={pos=bz.Position,label=bv,pinned=bj[bv]}bx=true end
end if not bx and bn=='forest'and bv=='the hollow'then bi.Hollow={pos=Vector3.
new(35,269.61,6495),label=bv,pinned=true}elseif not bx and br=='Areas'then local
by=RaycastParams.new()by.FilterDescendantsInstances={bo,workspace:
FindFirstChild('World'),O.Character}by.RespectCanCollide=true local bz=workspace
:Raycast(bu.Position+Vector3.yAxis*40,-Vector3.yAxis*160,by)if bz and bz.Normal.
Y>0.6 then bi[bu]={pos=bz.Position,label=bv,pinned=bj[bv]}end end end if next(bi
)then break end end return bi end function bc.sewerPoints(be)local bf=workspace:
FindFirstChild('Locations')local bg=bf and bf:FindFirstChild('Sewer')local bh=bg
and bg:FindFirstChild('MissionKit')local bi=bh and bh:FindFirstChild('Areas')
local bj=bh and bh:FindFirstChild('Spots')local bk={}if not bi then return bk
end for bl,bm in ipairs(be:GetChildren())do local bn=bm:FindFirstChild('Under')
if bm.Name~='Pin'or not bm.Visible or not bn or not bn:IsA('TextLabel')then
continue end local bo=bc.normalize(bn.Text)local bp=bo:gsub('%.+$','')for bq,br
in ipairs(bi:GetChildren())do local bs=bc.normalize(br:GetAttribute('Name')or br
.Name)if bs~=bo and not(#bp>=8 and bp~=bo and bs:sub(1,#bp)==bp)then continue
end local bt=false for bu,bv in ipairs(bj and bj:GetChildren()or{})do if bv:IsA(
'BasePart')and bv:GetAttribute('Area')==(br:GetAttribute('Id')or br.Name)then bk
[bv]={pos=bv.Position,label=bs,pinned=true}bt=true end end if not bt and br:IsA(
'BasePart')then local bu=RaycastParams.new()bu.FilterDescendantsInstances={bh,
workspace:FindFirstChild('World'),O.Character}bu.RespectCanCollide=true local bv
=workspace:Raycast(br.Position,-Vector3.yAxis*100,bu)if bv and bv.Normal.Y>0.6
then bk[br]={pos=bv.Position,label=bs,pinned=true}end end end end return bk end
function bc.itemPrompt()local be=workspace:FindFirstChild('World')local bf=be
and be:FindFirstChild('Missions')local bg=bf and bf:FindFirstChild(bc.itemJob..
'_'..O.UserId)if not bg then return end for bh,bi in ipairs(bg:GetChildren())do
local bj=bi:GetAttribute('MissionItem')and bi:FindFirstChild('Handle')local bk=
bj and bj:FindFirstChild('ItemPrompt')if bk and bj:IsA('BasePart')and bk:IsA(
'ProximityPrompt')and bk:GetAttribute('MissionPrompt')and bk:GetAttribute('For')
==O.UserId then return bk end end end function bc.releaseItem()local be=bc.
holdingItem bc.holdingItem=nil if be and be.Parent then pcall(function()be:
InputHoldEnd()end)end end function bc.stepItem(be,bf,bg)if not bg and bc.
itemExit then bc.releaseItem()local bh=workspace:FindFirstChild('Locations')
local bi=bc.itemJob=='item_sewer'local bj=bh and bh:FindFirstChild(bi and'Sewer'
or'Hospital')local bk=bj and bj:FindFirstChild('MissionKit')local bl=bk and bk:
FindFirstChild('Arrival')local bm=bl and bl.Position or(bi and Vector3.new(-3268
,4.94,3112)or Vector3.new(4323,28.5,-6552))if(be.Position-bm).Magnitude>4 and bf
>=(bc.nextItemMove or 0)then bc.nextItemMove=bf+1.5 be.AssemblyLinearVelocity=
Vector3.zero be.CFrame=CFrame.new(bm)end bd.Text=
'Returning item to the entrance'return end local bh=bg or bc.itemPrompt()if bc.
holdingItem and bc.holdingItem~=bh then bc.releaseItem()end if not bh then if bc
.points and next(bc.points)then bc.visitCamp(be,bf)else bd.Text=
'Waiting for item marker'end return end local bi=bh.Parent.Position if(bi-be.
Position).Magnitude>bh.MaxActivationDistance*0.85 then bc.releaseItem()if bf>=(
bc.nextItemMove or 0)then bc.nextItemMove=bf+1 be.AssemblyLinearVelocity=Vector3
.zero be.CFrame=CFrame.new(bi+Vector3.new(0,2.5,1.5))bc.itemRetry=bf+0.45 end bd
.Text='Approaching '..bh.ObjectText elseif not bh.Enabled then bc.releaseItem()
bd.Text='Waiting for '..bh.ObjectText elseif bc.holdingItem then if bf>=bc.
itemRelease then bc.releaseItem()bc.itemRetry=bf+1 bd.Text='Checking seal'end
elseif bf>=(bc.itemRetry or 0)then bc.itemRetry=bf+1 if pcall(function()bh:
InputHoldBegin()end)then bc.holdingItem=bh bc.itemRelease=bf+bh.HoldDuration+
0.15 bd.Text='Sealing '..bh.ObjectText end end end function bc.validObject(be,bf
)if not be or not bf or not be:IsDescendantOf(bf)or not be:IsA('ProximityPrompt'
)or not be.Enabled or be:GetAttribute('For')~=O.UserId or not be:GetAttribute(
'MissionPrompt')or be:GetAttribute('LootPrompt')or not be.Parent:IsA('BasePart')
then return false end local bg=be.Parent while bg and bg~=bf do if bg:
GetAttribute('MissionItem')then return true end bg=bg.Parent end return be.Name
=='ItemPrompt'or bc.normalize(be.ObjectText):find('cursed object',1,true)~=nil
end function bc.checkObjects(be,bf,bg)local bh=f:FindFirstChild('MissionMarkers'
)local bi=bh and bh:GetAttribute('Job')local bj=bh and bh:GetAttribute('Phase')
local bk=f:FindFirstChild('MissionCover')if not bc.summary or not bi or bi==''or
bg or O.GameplayPaused or(bk and bk.Enabled)or bj=='done'or bj=='return'or bj==
'failed'or bj=='complete'or bh:GetAttribute('Tracked')=='pin:item_exit'or(bf==
'item'and(bc.itemExit or bc.itemPrompt()))then if bc.objectWatch and bc.
objectWatch.prompt then bc.releaseItem()end bc.objectWatch=nil return end local
bl=bi..'/'..bc.summary..'/'..(bc.objectLines or'')local bm=bc.objectWatch if not
bm or bm.key~=bl then if bm and bm.prompt then bc.releaseItem()end bc.
objectWatch={key=bl,nextScan=be+15}return end if be<bm.nextScan then return end
bm.nextScan=be+2 local bn=workspace:FindFirstChild('World')local bo=bn and bn:
FindFirstChild('Missions')local bp=bo and bo:FindFirstChild(bi..'_'..O.UserId)if
bm.prompt and bc.validObject(bm.prompt,bp)and be<bm.deadline then return end if
bm.prompt then bc.releaseItem()bm.prompt,bm.nextScan=nil,be+15 return end if not
bp then return end for bq,br in ipairs(bp:GetDescendants())do if bc.validObject(
br,bp)then bm.folder,bm.prompt=bp,br bm.deadline=be+math.max(10,2*br.
HoldDuration+4)bc.nextItemMove,bc.itemRetry=nil,nil break end end end function
bc.read()bc.points,bc.travelOnly=nil,false local be,bf,bg=bc.readPrimary()local
bh=f:FindFirstChild('MissionMarkers')local bi=bh and bh:GetAttribute('Job')local
bj=bh and bh:GetAttribute('Phase')if not bc.summary or not bi or bi==''then
return be,bf,bg end if bj=='done'or bj=='complete'or bj=='return'or bj=='failed'
then return end if be=='item'then return be,bf,bg end if bj~='onward'and(be==
'crowd'or(bc.points and next(bc.points)))then return be,bf,bg end local bk=f:
FindFirstChild('Missions')local bl=bk and bk:FindFirstChild('Root')local bm=bl
and bl:FindFirstChild('Objectives')local bn=bm and bm:FindFirstChild('List')
local bo=bm and bm:FindFirstChild('TitleText')if not bn or not bo then return be
,bf,bg end local bp=bc.objectivePoints(bh,bn,bi,bc.normalize(bo.Text))if bi==
'hospital'and(bj=='hunt'or bj=='boss')then bc.points=bp return'objective',bi,
tonumber(bh:GetAttribute('Stage'))end if next(bp)then bc.points=bp bc.travelOnly
=bj=='onward'if not be or bc.travelOnly then return'objective',bi,tonumber(bh:
GetAttribute('Stage'))end end return be,bf,bg end function bc.readPrimary()bc.
summary=nil local be=O:FindFirstChildOfClass('PlayerGui')local bf=be and be:
FindFirstChild('Missions')local bg=bf and bf:FindFirstChild('Root')local bh=bg
and bg:FindFirstChild('Objectives')local bi=bh and bh:FindFirstChild('TitleText'
)local bj=bh and bh:FindFirstChild('List')if not bj or not bi or not bf.Enabled
or not bg.Visible or not bh.Visible or not bj.Visible or not bi.Visible then
return end local bk={bi.Text}local bl=''local bm,bn,bo=false,false,false for bp,
bq in ipairs(bj:GetChildren())do if bq:IsA('Frame')and bq.Visible then local br=
bq:FindFirstChild('Text')local bs=bq:FindFirstChild('Count')if br and br:IsA(
'TextLabel')and br.Visible then if bq.Name~='invader'then table.insert(bk,br.
Text)end if bc.normalize(br.Text):match('^go down to the frozen lake')then bo=
true end if bq.Name=='boss'and bc.normalize(br.Text)==
'exorcise the strongest curse'then bn=true end if bs and bs:IsA('TextLabel')and
bs.Visible then bl=' / '..br.Text..' '..bs.Text if bq.Name:match('^clear%d*$')
then local bt,bu=bs.Text:match('(%d+)%s*/%s*(%d+)')bm=bu~=nil and tonumber(bu)>0
and tonumber(bt)>=tonumber(bu)end end end end end bc.objectLines=table.concat(bk
,'\n')local bp=be:FindFirstChild('MissionMarkers')local bq=bp and bp:
GetAttribute('Phase')local br=bp and bp:GetAttribute('Stage')local bs=bp and bp:
GetAttribute('Job')local bt=bc.normalize(bi.Text)if bt==''then return end bc.
summary=bi.Text..(bq and(' / '..tostring(bq))or'')..(br and(' / Stage '..
tostring(br))or'')..bl if(bs=='item_hospital'and bt=='the underground hospital')
or(bs=='item_sewer'and bt=='the deep drain')then bc.itemJob=bs local bu=bj:
FindFirstChild('item_out')bc.itemExit=bp:GetAttribute('Tracked')==
'pin:item_exit'or(bu and bu.Visible)bc.points=bs=='item_sewer'and bc.
sewerPoints(bp)or bc.pursuitPoints(bp,bj,bs)return'item',bc.itemExit and'exit'or
'search',tonumber(br)or 1 end if bs=='crowd_undercity'and bt=='the undercity'
then if bq=='done'or bq=='complete'or bq=='failed'or bq=='return'then return end
return bc.readCrowd(bp)end bc.crowdTarget,bc.crowdSeed=nil,nil if(bs==
'cu_hospital'and bt=='the underground hospital')or(bs=='cu_forest'and bt==
'the sunken wood')or(bs=='cu_gymnasium'and bt=='the school gymnasium')then if bq
=='done'or bq=='complete'or bq=='return'or bq=='failed'or bm then return end
local bu,bv for bw,bx in ipairs(bk)do local by=bc.normalize(bx)if by==
'find the curse user'then bu=true elseif by~='find them before they find you'
then bv=by:match('^put down (.+)$')or by:match('^put (.+) down$')or by:match(
'^find (.+)$')or bv end end local bw=bc.crownTarget(bp,bv)bv=bv or bw if not bu
and not bv and bq~='hunt'then return end if bs=='cu_gymnasium'and bw and os.
clock()>=(bc.nextGymStream or 0)then bc.nextGymStream=os.clock()+5 local bx=
entityFolder()local by=false for bz,bA in ipairs(bx and bx:GetChildren()or{})do
if bA:GetAttribute('MissionTarget')==O.UserId and bc.normalize(bA:GetAttribute(
'CurseUserName')or'')==bw and bA:FindFirstChild('HumanoidRootPart')then by=true
break end end if not by then local bz=workspace:FindFirstChild('Locations')local
bA=bz and bz:FindFirstChild('Gymnasium')local bB=bA and bA:FindFirstChild(
'MissionKit')local bC=bB and bB:FindFirstChild('Arrival')if bC and bC:IsA(
'BasePart')then task.spawn(function()pcall(function()O:RequestStreamAroundAsync(
bC.Position,2)end)end)end end end bc.points=bc.pursuitPoints(bp,bj,bs)bc.
travelOnly=false return'pursuit',bv,tonumber(br)or 1 end if bs=='tundra'and bt==
'the frozen camp'then if bq=='complete'or bq=='return'or bq=='failed'then return
end local bu=false for bv,bw in ipairs(bp:GetChildren())do local bx=bw:
FindFirstChild('Under')if bw.Name=='Pin'and bw.Visible and bx and bc.normalize(
bx.Text)=='the frozen lake'then bu=true break end end local bv=bj:
FindFirstChild('clear2')bc.travelOnly=not bn and(bo or(bm and bu and tonumber(br
)==1))and not(bv and bv.Visible and tonumber(br)==2)if bc.travelOnly then bc.
points={Lake={pos=bc.lakeDestination(),label='the frozen lake',pinned=true}}bc.
summary='Go down to the frozen lake'return'tundra','lake transfer',2 end if
tonumber(br)==2 and not bm then for bw,bx in ipairs(bk)do if bc.normalize(bx):
match('^exorcise the curse out by the snowed%-in graves[%.!]*$')then local by=bc
.tundraSpots(bj,bp,2,false)bc.points={Spot9=by.Spot9 or{pos=Vector3.new(5700,
485.79248,360),label='the snowed-in graves',pinned=true}}return'tundra',nil,2
end end end if not tonumber(br)or(bm and not bn)then return end local bw=bn and
2 or tonumber(br)bc.points=bc.tundraSpots(bj,bp,bw,bn)return'tundra',nil,bw end
if bs=='forest'or bt=='the sunken wood'then if bs=='forest'and bt==
'the sunken wood'and tonumber(br)and(bn or not bm)and bq~='done'and bq~=
'complete'and bq~='return'and bq~='failed'then bc.travelOnly=false bc.points=bc.
pursuitPoints(bp,bj,bs)if bn then bc.summary=bi.Text..
' / Exorcise the strongest curse'return'forest',nil,2 end return'forest',nil,
tonumber(br)end return end return bc.parse(bk)end function bc.invader(be)local
bf=be:GetAttribute('InvaderFor')or be:GetAttribute('Invader')if not bf then
return nil end return tostring(bf)==tostring(O.UserId)and be:GetAttribute(
'Faction')=='CurseUser'and not be:GetAttribute('Civilian')and not be:
GetAttribute('StoryPerson')end function bc.allowed(be)if not be or not be.Parent
then return false end local bf=bc.invader(be)if bf~=nil then return bf end if bc
.phase=='crowd'then return be==bc.crowdTarget and bc.crowdCandidate(be)end local
bg=be:GetAttribute('Faction')if bg~='Curse'and bg~='CurseUser'then return false
end if bc.phase=='objective'then if bg~='Curse'or be:GetAttribute('Mission')~=bc
.target or be:GetAttribute('Civilian')or be:GetAttribute('StoryPerson')then
return false end local bh=be:GetAttribute('MissionTarget')or be:GetAttribute(
'For')if bh and bh~=O.UserId and bh~=O:GetAttribute('MissionWith')then return
false end local bi=tonumber(be:GetAttribute('MissionStage'))return not bi or bi
==bc.stage end if bc.phase=='item'then if bc.itemExit then return false end if
bg=='CurseUser'then return bc.itemJob=='item_sewer'and be:GetAttribute(
'MissionThief')==O.UserId and not be:GetAttribute('Civilian')and not be:
GetAttribute('StoryPerson')end if bg~='Curse'or be:GetAttribute('Mission')~=bc.
itemJob then return false end local bh=bc.itemPrompt()local bi=be:
FindFirstChild('HumanoidRootPart')if not bh or not bi then return false end
local bj=bi.Position-bh.Parent.Position return math.abs(bj.Y)<12 and bj.
Magnitude<=35 end if bc.phase=='pursuit'then return bc.inPursuit(be)end if bc.
phase=='tundra'then return not bc.travelOnly and bg=='Curse'and be:GetAttribute(
'Mission')=='tundra'and tonumber(be:GetAttribute('MissionStage'))==bc.stage end
if bc.phase=='forest'then return bc.stage~=nil and be:GetAttribute('Mission')==
'forest'and tonumber(be:GetAttribute('MissionStage'))==bc.stage end return bc.
phase=='hunt'and bc.target~=nil end function bc.matches(be,bf)local bg=bc.
invader(be)if bg~=nil then return bg end if bc.phase=='crowd'or bc.phase=='item'
or bc.phase=='objective'then return bc.allowed(be)end if bc.phase=='pursuit'then
if not bc.allowed(be)then return false end return be:GetAttribute('Faction')==
'Curse'or not bc.target or bc.normalize(be:GetAttribute('CurseUserName')or bf)==
bc.target end return bc.allowed(be)and(bc.phase=='forest'or bc.phase=='tundra'or
bc.target==bc.normalize(bf))end function bc.halt()bc.releaseItem()local be=bc.
walker if be and be.Parent then be:Move(Vector3.zero)end bc.walker=nil bc.
nextMove=0 end function bc.walk(be,bf,bg)if not bc.explore or bg<bc.nextMove
then return end if bc.last and(bc.last-bf.Position).Magnitude<1 then bc.heading=
-(bc.heading or bf.CFrame.LookVector)end bc.last=bf.Position bc.nextMove=bg+0.85
local bh=RaycastParams.new()bh.FilterType=Enum.RaycastFilterType.Exclude bh.
FilterDescendantsInstances={be.Parent}bh.RespectCanCollide=true local bi=bf.
Position local function cell(bj)return math.round(bj.X/12)..'/'..math.round(bj.Y
/10)..'/'..math.round(bj.Z/12)end bc.visits[cell(bi)]=bg local bj,bk for bl=0,11
do local bm=math.pi*bl/6 local bn=Vector3.new(math.cos(bm),0,math.sin(bm))local
bo=bi+bn*14 local bp=not workspace:Raycast(bi,bn*15,bh)for bq=1,4 do if not bp
then break end local br=workspace:Raycast(bi+bn*(bq*3.5),-Vector3.yAxis*7,bh)bp=
br and br.Normal.Y>0.65 end if bp then local bq=math.min(90,bg-(bc.visits[cell(
bo)]or-100))+bn:Dot(bc.heading or bf.CFrame.LookVector)*2 if not bk or bq>bk
then bj,bk=bn,bq end end end if bj then bc.heading,bc.walker=bj,be bc.visits[
cell(bi+bj*14)]=bg be:MoveTo(bi+bj*14)else bc.halt()bc.nextMove=bg+1 bd.Text=
'No clear route'end end function bc.civilianNear(be)local bf=entityFolder()for
bg,bh in ipairs(bf and bf:GetChildren()or{})do if bh:GetAttribute('Faction')==
'Civilian'or bh:GetAttribute('StoryPerson')then local bi=bh:FindFirstChild(
'HumanoidRootPart')if bi and bi:IsA('BasePart')and(bi.Position-be).Magnitude<30
and((bc.phase~='pursuit'and bc.target~='hospital')or math.abs(bi.Position.Y-be.Y
)<10)then return true end end end return false end local be={enabled=false,
respectRetreat=true,settings={Depth=aO,['Return after death']=true,[
'Auto equip weapon']=true,['Auto M1']=true,['Auto Crit']=true,['Use skills']=
true,skills={},follow=true}}z.pvp=be local bf=false local bg=''local bh local bi
,bj local bk=true local bl={}local bm=true local bn,bo,bp=fold(aY,
'Skills to use')local bq=note(aY,'No skills selected')bn.LayoutOrder,bo.
LayoutOrder,bq.LayoutOrder=1,2,3 local br=section(F,1,'Boss farm')note(br,
'keep roblox focused for max efficiency')local bs=note(br,'Idle')local bt,bu=
false,T[1]local bv,bw,bx,by,bz,bA,bB local function releaseChallenge()local bC=
bw bw=nil if bC and bC.Parent then pcall(function()bC:InputHoldEnd()end)end end
local bC={}local function rememberDeath(bD)if not(bt or bf or bc.enabled or be.
enabled)or bC.pending or not bC.last then return end local bE=bC.last if bD and
bD==bC.root and bD.Position.Y>workspace.FallenPartsDestroyHeight+2 then bE=bD.
Position end bC.pending=bE end local function arriveAtBoss(bD)local bE=bC.
pending if bE and not z.activeFarm()['Return after death']then bC={root=bD,last=
bD.Position}bs.Text='Waiting for '..bu return end bD.AssemblyLinearVelocity=
Vector3.zero bD.AssemblyAngularVelocity=Vector3.zero bD.CFrame=bE and CFrame.
new(bE)or S[bu]bC={root=bD,last=bD.Position}bs.Text=bE and
'Returned to death location'or('Traveling to '..bu)end local bD,bE local 
function resetChallenge()if bD then bD.listener:Disconnect()end bD,bE=nil,nil
releaseChallenge()bv,bz,bA,by=nil,nil,nil,0 bs.Text='Idle'end local bF={}local 
function rows(bG,bH)local bI,bJ={},{}return function(bK,bL,bM)bJ=bK for bN,bO in
ipairs(bK)do if not bI[bN]then bI[bN]=button(bG,'',function()if bJ[bN]then bH(bJ
[bN])end end)end bI[bN].Visible=true local bP=(bG==a_ and bF[bO])or bO local bQ=
bM and bM(bO)or(bL[bO]and'[x] 'or'[ ] ')bI[bN].Text=bQ..bP end for bN=#bK+1,#bI
do bI[bN].Visible=false end end end local function chooseTarget(bG)if not A then
be.stop()end if bc.enabled and not A then y['Auto play mission'].set(false)end
if bt and not A then y['Boss farm'].set(false)end bg=bG bh=nil bk=true a_.
Visible=false a0.Text='+'a1.Text=bF[bG]or(bG==''and'Any NPC'or bG)end y[
'Farm target']={get=function()return bg end,set=chooseTarget,valid=function(bG)
return type(bG)=='string'end}local bG=rows(a_,chooseTarget)local bH=button(aX,
'Farm nearest',function()chooseTarget('')if not bf then y['Enable farm'].set(
true)end end)bH.LayoutOrder=-1 local bI=rows(bo,function(bI)bl[bI]=not bl[bI]or
nil z.editFarm('skills',bl,false)end)local bJ,bK local bL={}local function 
releasePose()if bJ and bJ.Parent then bJ.AutoRotate=bK end bJ=nil for bM,bN in
pairs(bL)do if bM.Parent then bM.CanCollide=bN end end table.clear(bL)end local 
function alignRoot(bM,bN)bM.AssemblyLinearVelocity=Vector3.zero bM.
AssemblyAngularVelocity=Vector3.zero bM.CFrame=underNpc(bN.CFrame)end local 
function holdPose(bM,bN,bO,bP)if bJ~=bN then releasePose()bJ=bN bK=bN.AutoRotate
end bN.AutoRotate=false for bQ,bR in ipairs(bM:GetDescendants())do if bR:IsA(
'BasePart')then if bL[bR]==nil then bL[bR]=bR.CanCollide end bR.CanCollide=false
end end for bQ,bR in pairs(bL)do if not bQ:IsDescendantOf(bM)then if bQ.Parent
then bQ.CanCollide=bR end bL[bQ]=nil end end alignRoot(bO,bP)end local bM,bN=0,
nil local bO=0 local function stopM1()bM,bN=0,nil end function z.critActive()
return bm end local function stepAttacks(bP)local bQ=bc.phase~='crowd'and z.
critActive()if not a9 and not bQ then return end if bP>=bM then bM=bP+aQ if bQ
and bP>=bO then bN=inputBlocked(true)if not bN then bO=bP+aW bN=sendInput(false,
aV)end elseif a9 then bN=sendInput(true)else bN=nil end end return bN end local
bP=0 local bQ=nil local function startSkills()if bQ then return end bQ=task.
spawn(function()while ba and(bf or bt or bc.enabled or be.enabled)do if be.
enabled then local bR,bS,bT=be.resolve()if not bT or bT~=bh or ae then break end
end if bc.enabled and not bc.allowed(bh)then break end local bS=O.Character
local bT=O:FindFirstChildOfClass('Backpack')local bU={}for bV in pairs(z.
activeFarm().skills)do table.insert(bU,bV)end table.sort(bU)if#bU>0 and bS then
bP=(bP%#bU)+1 local bV=bU[bP]local bW=bS:FindFirstChild(bV)or(bT and bT:
FindFirstChild(bV))if bW and bW:IsA('Tool')then bW.Parent=bS bW:Activate()end
end task.wait(aR)end bQ=nil end)end local function stopSkills()if bQ then task.
cancel(bQ)bQ=nil end end z.damageWatch={}local function pauseFarm()table.clear(z
.damageWatch)z.farmTarget=nil if bJ then releasePose()end stopM1()stopSkills()
end z.pauseForRecovery=pauseFarm local bS local function releaseKnock()aa.
release(bS)aa.knocking=false bS=nil end local function stopFarm(bT)releaseKnock(
)pauseFarm()if bi and bT and not ae and not X and not am and bi.Parent and bi.
Parent==O.Character and not bi.Anchored then local bU=bi.Parent:
FindFirstChildOfClass('Humanoid')if bU and bU.Health>0 then bi.
AssemblyLinearVelocity=Vector3.zero bi.AssemblyAngularVelocity=Vector3.zero bi.
CFrame=bj end end bi,bj=nil,nil end local function collectTools()local bT,bU={},
{}local function scan(bV)if not bV then return end for bW,bX in ipairs(bV:
GetChildren())do if bX:IsA('Tool')and not bU[bX.Name]then bU[bX.Name]=true table
.insert(bT,bX.Name)end end end scan(O:FindFirstChildOfClass('Backpack'))scan(O.
Character)table.sort(bT)return bT end function z.activeFarm()if be.enabled then
return be.settings end return a3[bc.enabled and'Mission farm'or bt and
'Boss farm'or'NPC farm']end local function syncFarm()local bT=z.activeFarm()aP=
bT.Depth a8=bT['Auto equip weapon']a9=bT['Auto M1']bm=bT['Auto Crit']ba=bT[
'Use skills']if not ba then bP=0 stopSkills()end if not a9 and not bm then
stopM1()end bN=nil end function z.paintFarm()a5=true local bT=a3[a2]for bU,bV in
ipairs(a4)do y[bV].set(bT[bV])end bl=bT.skills a5=false bk=true syncFarm()end
function z.editFarm(bT,bU,bV)if a5 or A then return end for bW,bX in pairs(a3)do
if a2=='All farms'or a2==bW then if bT=='skills'then bX.skills=table.clone(bU)bX
.follow=bV else bX[bT]=bU end end end bl=a3[a2].skills syncFarm()end function z.
saveFarms()local bT={}for bU,bV in pairs(a3)do bT[bU]=copySettings(bV)end return
bT end function z.knockChoice(bT)if bT=='Die'then return'Reset'end if bT==nil or
bT=='Auto'or bT=='Safezone'then return'Go to safezone'end return bT end function
z.readFarms(bT,bU)local bV={}for bW,bX in ipairs({'All farms','NPC farm',
'Boss farm','Mission farm'})do local bY=bT and(bT[bX]or bT['All farms'])or bU bY
['When knocked']=z.knockChoice(bY['When knocked'])if bY['Return after death']==
nil then bY['Return after death']=true end for bZ,b_ in ipairs(a4)do assert(y[b_
].valid(bY[b_]))end for bZ,b_ in pairs(bY.skills or{})do assert(type(bZ)==
'string'and b_==true)end bV[bX]=copySettings(bY)if not bT and bX=='Boss farm'
then bV[bX].follow=true end end return bV end function z.applyLifeMode(bT)local
bU=bT=='Permadeath'y['Retreat on low health'].set(bU)y['Health threshold'].set(
25)y['Stay time'].set(bU and 60 or 10)y['Recovery threshold'].set(false)y[
'Rearm health'].set(45)y['Return warning'].set(bU)if bU then for bV,bW in pairs(
a3)do bW['When knocked']='Go to safezone'end z.paintFarm()end end function z.
loadFarms(bT)a3=bT if y['Life mode'].get()=='Permadeath'then for bU,bV in pairs(
a3)do bV['When knocked']='Go to safezone'end end z.paintFarm()end local bT=
button(aY,'Select All Skills',function(bT)local bU=collectTools()if#bU==0 then
bT.Text='No skills loaded'task.delay(1.5,function()if bT.Parent then bT.Text=
'Select All Skills'end end)return end local bV=true for bW,bX in ipairs(bU)do if
not bl[bX]then bV=false break end end if bV then table.clear(bl)bT.Text=
'Select All Skills'else for bW,bX in ipairs(bU)do bl[bX]=true end bT.Text=
'Deselect All Skills'end z.editFarm('skills',bl,not bV)bI(bU,bl)local bW={}for
bX,bY in ipairs(bU)do if bl[bY]then table.insert(bW,bY)end end bq.Text=#bW>0 and
table.concat(bW,', ')or'No skills selected'end)bT.LayoutOrder=4 toggle(aX,
'Enable farm',false,function(bU)if bU then be.stop()end if bU and bc.enabled
then y['Auto play mission'].set(false)end if bU and bt then y['Boss farm'].set(
false)end if bf~=bU then bC={}end bf=bU syncFarm()bk=true bh=nil if not bU then
stopFarm(true)a7.Text='Idle'end end)slider(aY,'Depth',1,15,aO,function(bU)z.
editFarm('Depth',bU)end,' studs')local bU={Depth=aO,['Return after death']=true,
['Auto equip weapon']=true,['Auto M1']=true,['Auto Crit']=true,['Use skills']=
false}bU['When knocked']='Go to safezone'dropdown(aY,'When knocked',{
'Go to safezone','Reset'},'Go to safezone',function(bV)if not A and not a5 and
bV=='Reset'and y['Life mode'].get()=='Permadeath'then y['When knocked'].set(
'Go to safezone')return end z.editFarm('When knocked',bV)end)note(aY,
[[Boss farm uses the Health threshold in Movement. Reset requires infinite lives.]]
)for bV=3,#a4 do local bW=a4[bV]toggle(aY,bW,bU[bW],function(bX)z.editFarm(bW,bX
)end)end local bV=z.readFarms(nil,bU)bV['Boss farm']['Use skills']=true z.
loadFarms(bV)dropdown(br,'Boss',T,bu,function(bW)if bW~=bu and bt then bC={}
stopFarm(true)resetChallenge()bh=nil end bu=bW end)toggle(br,'Boss farm',false,
function(bW)if bW then be.stop()end if bW and bc.enabled then y[
'Auto play mission'].set(false)end if bW and bf then y['Enable farm'].set(false)
end if bt then stopFarm(true)end bB=nil if bt~=bW then bC={}end bt=bW bP=0
syncFarm()resetChallenge()bh=nil bk=true end)function bc.clear()bc.halt()bc.
objectWatch=nil table.clear(bc.visits)bc.phase,bc.target,bc.heading,bc.last=nil,
nil,nil,nil bc.travelOnly=nil bc.pursuitZones=nil bc.crowdTarget,bc.crowdSeed=
nil,nil bc.stage=nil bc.points,bc.checked,bc.spot,bc.arrived=nil,{},nil,nil bc.
guardTarget=nil bc.nextRead=0 end do local bW={enabled=false,nextCheck=0}local
bX local function visible(bY)if not bY then return false end while bY and bY~=f
do if bY:IsA('GuiObject')and not bY.Visible then return false end if bY:IsA(
'ScreenGui')and not bY.Enabled then return false end bY=bY.Parent end return bY
==f end local function contains(bY,bZ)if not bY then return false end for b_,b0
in ipairs(bY:GetDescendants())do if b0:IsA('TextLabel')and visible(b0)and bc.
normalize(b0.Text):find(bZ,1,true)then return true end end return false end
local function press(bY,bZ,b_)if not visible(bY)or not bY:IsA('GuiButton')or not
bY.Active or not bY.Interactable then return'Waiting for phone'end if bW.
previous~=bY then bW.previous,bW.tries=bY,0 end if bW.tries>=3 then return
'Phone stalled / toggle queue to retry'end bW.nextCheck=b_+1.5 bW.tries+=1 if
type(firesignal)~='function'or not pcall(firesignal,bY.Activated,nil,1)then
return'Phone input unavailable'end return bZ end local function board(bY)local
bZ=O.Character local b_=bZ and bZ:FindFirstChild('HumanoidRootPart')local b0=bZ
and bZ:FindFirstChildOfClass('Humanoid')if not b_ or not b0 or b0.Health<=0 or
b_.Anchored or b0.SeatPart then return'Waiting for transport'end local b1,b2 for
b3,b4 in ipairs({f,workspace})do for b5,b6 in ipairs(b4:GetDescendants())do if
b6:IsA('BillboardGui')and b6.Enabled then local b7=b6.Adornee or b6.Parent local
b8 if b7:IsA('Attachment')then b8=b7.WorldPosition elseif b7:IsA('BasePart')then
b8=b7.Position elseif b7:IsA('Model')then b8=b7:GetPivot().Position end if b8
and(b8-b_.Position).Magnitude<=300 then for b9,ca in ipairs(b6:GetDescendants())
do if ca:IsA('TextLabel')and ca.Visible then local cb=bc.normalize(ca.Text):
gsub('%s','')if cb:find('leavesin',1,true)or cb:find('leavingin',1,true)or cb:
find('ijichi',1,true)then local cc=(b8-b_.Position).Magnitude if not b2 or cc<b2
then b1,b2=b8,cc end end end end end end end end bW.nextCheck=bY+1.5 if not b1
then return nil end if b2>4 then b0:MoveTo(b1)end return'Boarding / '..math.
floor(b2)..' st'end local function advanceDialogue(bY)if bY<(bW.nextTap or 0)
then return false end bW.nextTap=bY+0.12 local bZ=f:FindFirstChild(
'MissionCover')local b_=f:FindFirstChild('Loading')local b0=f:FindFirstChild(
'Missions')local b1=b0 and b0:FindFirstChild('Root')local b2=b1 and b1:
FindFirstChild('Talk')if(bZ and bZ.Enabled)or(b_ and b_.Enabled)or O.
GameplayPaused or(b1 and visible(b1:FindFirstChild('Objectives')))then bW.
dialogueUntil,bW.sawDialogue=nil,false return false end local b3=f:
FindFirstChild('Phone')local b4=b3 and b3:FindFirstChild('Screen',true)local b5=
b4 and b4:FindFirstChild('Call')local b6=visible(b5)local b7=b6 and contains(b5,
'ijichi')local b8=b7 and visible(b5:FindFirstChild('HangupHit'))and not visible(
b5:FindFirstChild('AnswerHit'))local b9=b2 and b2:FindFirstChild('WordE',true)
local ca=visible(b9)and bc.normalize(b9.Text)=='next'and contains(b2,'ijichi')
and(not b6 or b7)if not b8 and not ca then if bW.sawDialogue then bW.sawDialogue
,bW.dialogueUntil,bW.nextCheck=false,nil,bY bW.transport=bY+12 end return false
end bW.sawDialogue=true bW.nextCheck=bY+0.2 if not d:IsKeyDown(Enum.KeyCode.E)
then local cb=sendInput(false,0x45)bX.Text=cb or'Skipping Ijichi dialogue'end
return true end local function tickQueue(bY)local bZ=f:FindFirstChild(
'MissionCover')local b_=f:FindFirstChild('MissionMarkers')local b0=f:
FindFirstChild('Missions')local b1=b0 and b0:FindFirstChild('Objectives',true)
local b2=b_ and b_:GetAttribute('Job')local b3=b2 and b2~=''and b_:GetAttribute(
'Phase')~='done'local b4=f:FindFirstChild('Loading')if(bZ and bZ.Enabled)or(b4
and b4.Enabled)or O.GameplayPaused or b3 or visible(b1)then bW={enabled=true,
nextCheck=bY+0.5}return'Mission / loading'end local b5=O.Character local b6=b5
and b5:FindFirstChild('HumanoidRootPart')local b7=b5 and b5:
FindFirstChildOfClass('Humanoid')if not b6 or not b7 or b7.Health<=0 or b6.
Anchored or b7.SeatPart then bW.readySince,bW.readyRoot=nil,nil return
'Waiting for world'end if bW.readyRoot~=b6 then bW.readyRoot,bW.readySince=b6,bY
bW.transport,bW.previous,bW.waiting=nil,nil,nil end if bY-bW.readySince<3 then
return'Waiting for world'end if bf or bt or be.enabled or ae or X then return
'Queue paused'end local b8=f:FindFirstChild('Phone')local b9=b8 and b8:
FindFirstChild('Root')local ca=b9 and b9:FindFirstChild('Device')local cb=ca and
ca:FindFirstChild('Screen')if not cb then return'Waiting for phone'end local cc=
cb:FindFirstChild('Call')local cd=cb:FindFirstChild('App')local ce=cb:
FindFirstChild('Home')if visible(cc)then if bW.transport and not visible(cc:
FindFirstChild('AnswerHit'))then return'Call accepted'end if not contains(cc,
'ijichi')then return'Other call / paused'end local cf=press(cc:FindFirstChild(
'AnswerHit'),'Answering Ijichi',bY)if cf=='Answering Ijichi'then bW.transport=bY
+12 bW.dialogueUntil,bW.nextTap,bW.sawDialogue=bY+45,bY,false end return cf end
local cf=cd and cd:FindFirstChild('ClockInHit')local cg=visible(cf)and contains(
cf,'clock in')if cg or(visible(cd)and(contains(cd,'clock out')or contains(cd,
'waiting for a job')))then bW.transport,bW.dialogueUntil=nil,nil elseif bW.
transport or(bY>=(bW.nextPickupScan or 0)and visible(cd)and contains(cd,
'on a job'))then bW.nextPickupScan=bY+3 local ch=board(bY)if ch then return ch
end if bW.transport and(bY<bW.transport or(bW.sawDialogue and bW.dialogueUntil))
then return"Waiting for Ijichi's car"end bW.transport,bW.dialogueUntil,bW.
previous=nil,nil,nil bW.nextCheck=bY+0.5 end if not cg and visible(cd)and(
contains(cd,'waiting for a job')or contains(cd,'clock out'))then bW.waiting,bW.
previous=bY+5,nil return'Queued / waiting for call'end if not visible(cb)then if
bW.waiting and bY<bW.waiting then return'Queued / waiting for call'end local ch=
b9:FindFirstChild('PhoneButton')return press(ch and ch:FindFirstChild('Hit'),
'Opening phone',bY)end if visible(ce)then if not contains(ce,'jujutsu tech')then
return'Jujutsu Tech unavailable'end return press(ce:FindFirstChild('AppHit'),
'Opening Jujutsu Tech',bY)end if visible(cd)then if cg and contains(cd,
'jujutsu tech')then return press(cf,'Clocking in',bY)end return
'Checking assignment'end local ch=cb:FindFirstChild('Messages')if visible(ch)
then return press(ch:FindFirstChild('BackHit'),'Opening phone home',bY)end
return'Open the phone home screen'end toggle(bb,'Auto queue mission',false,
function(bY)bW={enabled=bY,nextCheck=0}if bX then bX.Text=bY and'Checking phone'
or'Queue off'end end)bX=note(bb,'Queue off')table.insert(v,aN.Heartbeat:Connect(
function()local bY=os.clock()if not bW.enabled then return end if
advanceDialogue(bY)or bY<bW.nextCheck then return end bW.nextCheck=bY+0.5 local
bZ,b_=pcall(tickQueue,bY)bX.Text=bZ and b_ or'Phone changed / retrying'end))end
bd=note(bb,'Play off')toggle(bb,'Auto play mission',false,function(bW)if bW then
be.stop()end if bc.enabled==bW then return end if bW then if bf then y[
'Enable farm'].set(false)end if bt then y['Boss farm'].set(false)end else
stopFarm(true)end bc.clear()bc.enabled=bW bd.Text=bW and'Waiting for mission'or
'Off'bh,bk,bC=nil,true,{}syncFarm()end)toggle(bb,'Auto explore',true,function(bW
)bc.explore=bW if not bW then bc.halt()end end)local function canFollow(bW)
return bW and bW.Position.Y-aP>workspace.FallenPartsDestroyHeight+2 end local 
function refreshFarm(bW,bX)local bY=z.activeFarm()local bZ if bY.follow or bX
then bZ=collectTools()if be.enabled then table.clear(bY.skills)for b_,b0 in
ipairs(bZ)do bY.skills[b0]=true end end for b_,b0 in pairs(a3)do if b0.follow
then for b1,b2 in ipairs(bZ)do b0.skills[b2]=true end end end end if bc.enabled
and bc.phase and bW and not(bh and bc.invader(bh))then local b_=entityFolder()
for b0,b1 in ipairs(b_ and b_:GetChildren()or{})do if bc.invader(b1)then local
b2=entityRoot(b1,true)if canFollow(b2)and not bc.civilianNear(b2.Position)then
bh=b1 break end end end end if not bX and(bh or not bW)then return end local b_,
b0={},{}local b1=0 local b2,b3=nil,math.huge local b4=entityFolder()if b4 then
for b5,b6 in ipairs(b4:GetChildren())do local b7,b8=entityRoot(b6,true)if
canFollow(b7)then local b9=entityName(b6,b8)if bX then if not b0[b9]then table.
insert(b_,b9)end b0[b9]=(b0[b9]or 0)+1 b1+=1 end local ca=bc.enabled and bc.
matches(b6,b9)or bf and(bg==''or b9==bg)if ca and bW and not bh then local cb=(
b7.Position-bW).Magnitude if bc.enabled and bc.invader(b6)then if bc.
civilianNear(b7.Position)then cb=math.huge end elseif bc.enabled and(bc.phase==
'pursuit'or bc.phase=='objective')then if b6:GetAttribute('Faction')==
'CurseUser'then cb+=10000 end if bc.civilianNear(b7.Position)then cb=math.huge
end end if cb<b3 then b2,b3=b6,cb end end end end end if b2 then bh=b2 end if
not bX then return end table.sort(b_,function(b5,b6)return b5:lower()<b6:lower()
end)table.clear(bF)for b5,b6 in ipairs(b_)do bF[b6]=b6..' ('..b0[b6]..')'end
table.insert(b_,1,'')bF['']='Any NPC ('..b1..')'bG(b_,{[bg]=true})aZ.Text=
'Select NPC'a1.Text=bF[bg]or(bg..' (0)')local b5=bZ bI(b5,bl)local b6={}for b7,
b8 in ipairs(b5)do if bl[b8]then table.insert(b6,b8)end end bT.Text=#b5>0 and#b6
==#b5 and'Deselect All Skills'or'Select All Skills'bn.Text=#b5>0 and
'Skills to use'or'No skills loaded'bq.Text=#b6>0 and table.concat(b6,', ')or
'No skills selected'local b7=isWeaponDrawn(O.Character)a6.Text=b7==nil and
'Weapon unknown'or(b7 and'Weapon equipped'or'Weapon unequipped')end local bW=0
local bX=-math.huge do local bY=section(C,1,'PvP')local bZ,b_,b0=fold(bY,
'Select player')be.status=note(bY,'Select a player')function be.stop()if be.
enabled then be.switch.set(false)end end function be.visible(b1)local b2=aK[b1]
if not ar.Players or not n.Enabled or not aH.Visible or not b2 or not b2.
onScreen then return end if not b2.glow.Enabled and not(b2.group.Visible and(b2.
count>0 or b2.box.Visible or b2.bar.Visible or b2.Name.Visible or b2.Distance.
Visible or b2['Health %'].Visible or b2['Permadeath indicator'].Visible))then
return end local b3=b2.glow.Adornee if b3 and b3:IsDescendantOf(workspace)and b3
~=O.Character then return b3 end end function be.resolve()local b1=be.player
local b2=b1 and be.visible(b1)if not b1 or b1==O or b1.Parent~=N or not b2 or b2
==O.Character or not b2:IsDescendantOf(workspace)then return end local b3=b2:
FindFirstChildOfClass('Humanoid')local b4=b2:FindFirstChild('HumanoidRootPart')
if b3 and b3.Health>0 and b4 and b4:IsA('BasePart')and b4.Position.Y-aP>
workspace.FallenPartsDestroyHeight+2 then return b4,b1.Name,b2 end end local b1
local b2=rows(b_,function(b2)local b3=N:FindFirstChild(b2)if not b3 or not b3:
IsA('Player')or b3==O or not be.visible(b3)then return end if be.player~=b3 then
be.stop()be.player=b3 be.status.Text='Ready'end bZ.Text='@'..b3.Name b_.Visible,
b0.Text=false,'+'b1()end)local b3 b1=function(b4)local b5={}for b6,b7 in ipairs(
N:GetPlayers())do if b7~=O and b7~=b4 and be.visible(b7)then table.insert(b5,b7.
Name)end end table.sort(b5)local b6=table.concat(b5,'|')..':'..(be.player and be
.player.Name or'')if b3==b6 then return end b3=b6 local b7={}if be.player then
b7[be.player.Name]=true bZ.Text=be.visible(be.player)and('@'..be.player.Name)or
'Target not visible'end b2(b5,b7)if not be.player then bZ.Text=#b5==0 and
'No visible players'or'Select player'end end be.refresh=b1 toggle(bY,
'Enable PvP',false,function(b4)if b4 and(not be.player or be.player.Parent~=N or
not be.visible(be.player))then be.switch.set(false)be.status.Text=
'Select a player first'return end if b4==be.enabled then return end if b4 then
if bf then y['Enable farm'].set(false)end if bt then y['Boss farm'].set(false)
end if bc.enabled then y['Auto play mission'].set(false)end cancelTrip()am=nil
else stopFarm(true)end be.enabled=b4 bh,bC,bk=nil,{},true bX=-math.huge bP=0
syncFarm()be.status.Text=b4 and'Waiting for player'or'Off'end)toggle(bY,
'Overwrite retreat on low health',true,function(b4)be.respectRetreat=b4 end)
note(bY,'On pauses PvP during low-health retreat.')be.switch=y['Enable PvP']y[
'Enable PvP']=nil table.insert(v,N.PlayerAdded:Connect(function()b1()end))table.
insert(v,N.PlayerRemoving:Connect(function(b4)if be.player==b4 then be.stop()be.
player=nil be.status.Text='Player left'end b1(b4)end))b1()end local bY local 
function ensureWeapon(bZ,b_)if not a8 then return end local b0=isWeaponDrawn(bZ)
if b0==true then bY=nil return end if b0==nil then return end if b_-bX>=aS then
local b1=sendInput(false,aU)if b1 then return b1 end bX=b_ bY='Drawing weapon'
end return bY or'Waiting for weapon'end local bZ,b_=0,0 local function 
deathScreenOpen()local b0=O:FindFirstChildOfClass('PlayerGui')local b1=b0 and b0
:FindFirstChild('DeathScreen')if not b1 or not b1.Enabled then b_,bZ=0,0 return
false end if y['Life mode'].get()~='Infinite lives'or O:GetAttribute('LifeMode')
~='infinite'then return true end if os.clock()<bZ then return true end bZ=os.
clock()+0.4 for b2,b3 in ipairs(b1:GetDescendants())do if b3:IsA('GuiButton')and
b3.Name=='Continue'and b3.Active and b3.Interactable and b3.AbsoluteSize.X>0 and
b3.AbsoluteSize.Y>0 then local b4=b3 while b4 and b4~=b1 do if b4.Name==
'Templates'or(b4:IsA('GuiObject')and not b4.Visible)then break end b4=b4.Parent
end local b5=b3:FindFirstChild('Word',true)local b6=b5 and b5:IsA('TextLabel')
and b5.Text or(b3:IsA('TextButton')and b3.Text)if b4==b1 and b6=='Continue'then
bZ=os.clock()+1.5 b_+=1 if type(firesignal)=='function'then if b_%2==1 then
pcall(firesignal,b3.Activated,nil,1)else pcall(firesignal,b3.MouseButton1Click)
end end break end end end return true end local function targetRoot()if be.
enabled then local b0,b1,b2=be.resolve()if bh==b2 then return b0,b1 end return
end local b0=entityFolder()if not bh or not b0 or bh.Parent~=b0 then return end
local b1,b2=entityRoot(bh,true)if not canFollow(b1)then return end local b3=
entityName(bh,b2)if bc.enabled then if bc.matches(bh,b3)then return b1,b3 end
return end if bt or bg==''or b3==bg then return b1,b3 end end local function 
activeBossBar(b0)local b1=O:FindFirstChildOfClass('PlayerGui')local b2=b1 and b1
:FindFirstChild('BossBar')if not b2 or not b2.Enabled then return false end
local b3=b2:FindFirstChild('BossName',true)if not b3 or not b3:IsA('TextLabel')
then return false end local b4=b3 while b4 and b4~=b2 do if b4:IsA('GuiObject')
and not b4.Visible then return false end b4=b4.Parent end local b5=b3.Text:gsub(
'<.->',''):lower():match('^%s*(%w+)')local b6=b0:GetAttribute('Boss')return b5==
bu:lower()and(b0:GetAttribute('BossId')==b5 or(type(b6)=='string'and b6:lower():
match('^%w+')==b5))end local function sealPosition(b0,b1)if not b0.Enabled or
not b0:IsDescendantOf(workspace)then return end local b2=b0.ObjectText:lower()if
b0.ActionText:lower()~='break the seal'or not b2:find('remnant',1,true)or not b2
:find(bu:lower(),1,true)then return end local b3=b0.Parent local b4 if b3:IsA(
'Attachment')then b4=b3.WorldPosition elseif b3:IsA('BasePart')then b4=b3.
Position elseif b3:IsA('Model')then b4=b3:GetPivot().Position end if b4 and(b4-
b1).Magnitude<=35 then return b4 end end local function beginLoot(b0,b1)local b2
=bE pauseFarm()resetChallenge()bh,bB,bv=nil,nil,b0 local b3={}local function 
track(b4)if b4:IsA('ProximityPrompt')then b3[b4]=true end end bD={center=b2,
drops=b3,deadline=b1+6,nextTry=b1,attempts=0}bD.listener=workspace.
DescendantAdded:Connect(track)for b4,b5 in ipairs(workspace:GetDescendants())do
track(b5)end b0.AssemblyLinearVelocity=Vector3.zero b0.AssemblyAngularVelocity=
Vector3.zero b0.CFrame=CFrame.new(b2+Vector3.yAxis*2)bs.Text=
'Waiting for remnants'a7.Text=bs.Text end local function stepLoot(b0,b1)if b1>=
bD.deadline or(bD.tried and not sealPosition(bD.tried,bD.center))or(bD.attempts
>=3 and not bw and b1>=bD.nextTry)then resetChallenge()a7.Text='Returning to '..
bu return end if bw then if b1>=bx then releaseChallenge()bD.nextTry=b1+0.8 end
return end if b1<bD.nextTry then return end bD.nextTry=b1+0.2 local b2,b3,b4 for
b5 in pairs(bD.drops)do local b6=sealPosition(b5,bD.center)if b6 and(not b4 or(
b6-bD.center).Magnitude<b4)then b2,b3,b4=b5,b6,(b6-bD.center).Magnitude end end
if not b2 then return end local b5=b2.MaxActivationDistance if(b0.Position-b3).
Magnitude>b5*0.85 then b0.AssemblyLinearVelocity=Vector3.zero b0.CFrame=CFrame.
new(b3+Vector3.new(0,0.6,0.6)*math.min(3,b5*0.75))return end bD.attempts+=1 if
pcall(function()b2:InputHoldBegin()end)then bw,bD.tried=b2,b2 bx=b1+b2.
HoldDuration+0.15 bD.deadline=math.max(bD.deadline,bx+1)bs.Text=
'Breaking the seal'a7.Text=bs.Text end end local function bossStep(b0)local b1=
os.clock()if bv~=b0 then resetChallenge()bv=b0 if bi~=b0 then bi,bj=b0,b0.CFrame
end arriveAtBoss(b0)by=b1+0.4 return false end local b2=entityFolder()if not bh
and b1>=by then by=b1+0.5 for b3,b4 in ipairs(b2 and b2:GetChildren()or{})do
local b5=b4:GetAttribute('BossId')or b4:GetAttribute('ChallengeBoss')local b6=b4
:GetAttribute('Boss')if(b5==bu:lower()or(type(b6)=='string'and b6:lower():match(
'^%w+')==bu:lower()))and entityRoot(b4,true)then bh=b4 by=b1 break end end end
local b3=bh local b4=b3 and b2 and b3.Parent==b2 and entityRoot(b3,true)if not
canFollow(b4)then if bE then beginLoot(b0,b1)return false end if b3 then
pauseFarm()resetChallenge()bh=nil b0.CFrame=S[bu]bv=b0 by=b1+1 end bs.Text=
'Waiting for '..bu return false end local b5=b4:FindFirstChild('ChallengePrompt'
)local b6=b5 and b5:FindFirstChild('Challenge')local b7=b6 and b6:IsA(
'ProximityPrompt')and b6.Enabled local b8=b3:GetAttribute('BossHeld')local b9=
activeBossBar(b3)if not b9 and bA==b3 and b8==true and b7 then if bE then
beginLoot(b0,b1)return false end bA,bz,bB=nil,nil,nil end if b9 or bA==b3 or b8
==false or(b8==nil and not b7 and(bz==b3 or bB==b3))then bE=b4.Position bA,bB=b3
,b3 releaseChallenge()bs.Text='Fighting '..bu return true end if bJ then
pauseFarm()b0.CFrame=S[bu]end if not b7 then releaseChallenge()bs.Text=
'Waiting for Challenge'a7.Text='Waiting for '..bu return false end local ca=b5:
IsA('Attachment')and b5.WorldPosition or b4.Position if bw and(bw~=b6 or(b0.
Position-ca).Magnitude>b6.MaxActivationDistance)then releaseChallenge()by=b1+0.5
end if bw then if b1>=bx then bz=b3 releaseChallenge()by=b1+2 bs.Text=
'Waiting for hostility'end elseif b1>=by then if(b0.Position-ca).Magnitude>b6.
MaxActivationDistance*0.8 then local cb=b4.CFrame.LookVector*Vector3.new(1,0,1)
if cb.Magnitude<0.01 then cb=Vector3.zAxis end local cc=b4.Position+cb.Unit*math
.min(4,b6.MaxActivationDistance*0.5)b0.AssemblyLinearVelocity=Vector3.zero b0.
CFrame=CFrame.lookAt(cc,b4.Position)by=b1+0.25 bs.Text='Approaching '..bu else
by=b1+2 if pcall(function()b6:InputHoldBegin()end)then bz=b3 bw=b6 bx=b1+b6.
HoldDuration+0.1 bs.Text='Holding Challenge'end end end return false end local 
function shouldDrop(b0,b1)return y['Life mode'].get()=='Infinite lives'and b1==
'infinite'and b0=='Reset'end function z.recoverStall(b0,b1,b2)local b3=z.
damageWatch local b4=bh and bh:FindFirstChildOfClass('Humanoid')if not b4 or b4.
Health<=0 or not(a9 or bm or ba)or inputBlocked(true)then table.clear(b3)return
end if b3.hum~=b4 or b3.root~=b1 or b4.Health<b3.hp then b3.hum,b3.root,b3.due=
b4,b1,b0+5 b3.report=nil end if b3.last and b0-b3.last>1 then b3.due=b0+5 end b3
.last,b3.hp=b0,b4.Health if b0<b3.due then return end b3.reportUntil=b0+1.5 if
targetRoot()~=b2 then bk=true return'Rechecking target'end local b5=underNpc(b2.
CFrame)local b6=(b1.Position-b5.Position).Magnitude>1 or b1.CFrame.LookVector:
Dot(b5.LookVector)<0.95 b3.due=b0+5 bk=true bP=0 if b6 then return
'No damage / correcting position'end local b7=isWeaponDrawn(b1.Parent)if b7==
false then return'No damage / weapon sheathed'end if b7==nil then return
'No damage / weapon unknown'end return'No damage / weapon drawn'end local 
function stepKnock(b0)local b1=b0 and b0:FindFirstChild('HumanoidRootPart')local
b2=b0 and b0:FindFirstChildOfClass('Humanoid')if bS and(bS.part~=b1 or not b2 or
b2.Health<=0 or b0:GetAttribute('KnockedDown')~=true)then if not bS.drop and bS.
part==b1 and b1.Parent and b2 and b2.Health>0 then local b3=b2.MaxHealth>0 and
b2.Health*100/b2.MaxHealth>math.min(ac,99.99)and(not aa.enabled or b2.Health*100
/b2.MaxHealth>=aa.health)if not aa.fly(bS,os.clock(),b3)then a7.Text=bS.
interrupted and'Rise interrupted'or(b3 and'Descending'or'Waiting for recovery')
if bt then bs.Text=a7.Text end return true end end if bS.drop and bS.part==b1
and b2 and b2.Health>0 and b1.Parent then b1.CFrame=bS.origin b1.
AssemblyLinearVelocity=Vector3.zero bC.pending=nil end releaseKnock()bk=true end
if not b0 or b0:GetAttribute('KnockedDown')~=true or not b2 or b2.Health<=0 then
return false end if not bS and bc.enabled and not bc.phase then return false end
if not bS then if ae and ae.part==b1 then bS,ae=ae,nil aa.warn(nil,0)end bc.
halt()pauseFarm()releaseChallenge()bh=nil if not bS and(not b1 or not b1:IsA(
'BasePart')or b1.Anchored or X)then return true end local b3=shouldDrop(z.
activeFarm()['When knocked'],O:GetAttribute('LifeMode'))b3=b3 and not bS bX=-
math.huge if b3 then b1.AssemblyLinearVelocity=Vector3.zero b1.
AssemblyAngularVelocity=Vector3.zero bS={part=b1,origin=b1.CFrame,drop=true}
rememberDeath(b1)resetChallenge()bi,bj=nil,nil b1.CFrame=bS.origin-Vector3.yAxis
*1000 else bS=bS or{part=b1}end end aa.knocking=true if not bS.drop then aa.fly(
bS,os.clock(),false)end a7.Text=bS.drop and'Knocked - waiting for respawn'or(bS.
interrupted and'Rise interrupted'or'Knocked - rising / holding')if bt then bs.
Text=a7.Text end return true end local b0=false table.insert(v,aN.PreSimulation:
Connect(function(b1)if(bf or bt or bc.enabled)and stepKnock(O.Character)then
return end if ae and(bf or bt or bc.enabled or be.enabled)then bc.halt()
releaseChallenge()if be.enabled then be.status.Text='Paused for retreat'end a7.
Text=ae.interrupted and'Rise interrupted'or'Low health - recovering'return end
local b2=x==F and p.Visible if b2 and not b0 then bk=true end b0=b2 if bc.
enabled then local b3=os.clock()if b3>=bc.nextRead then bc.nextRead=b3+0.4 local
b4,b5,b6=bc.read()bc.checkObjects(b3,b4,bh~=nil or ae~=nil)if not b4 and bc.
objectWatch and bc.objectWatch.prompt then b4,b5='objective',f.MissionMarkers:
GetAttribute('Job')end if not b4 then bc.nextRead=b3+1 end if b4=='pursuit'and
bc.phase==b4 and b6==bc.stage then if bc.target~=b5 then bc.target=b5 bk=true
end elseif b4~=bc.phase or b5~=bc.target or b6~=bc.stage then bc.halt()stopFarm(
b4~=nil or bJ~=nil)bh,bk=nil,true if not b4 then bc.clear()bC={}end bc.checked,
bc.spot,bc.arrived,bc.nextTravel={},nil,nil,nil bc.phase,bc.target,bc.stage=b4,
b5,b6 end end if not bc.phase then bd.Text=bc.summary or'Waiting for mission'a7.
Text=bc.summary and'Paused / unsupported objective'or'Waiting for objective'
return end end if not bf and not bt and not bc.enabled and not be.enabled then
if bi then stopFarm(true)end bh=nil bW+=b1 if b2 and(bk or bW>=aT)then
refreshFarm(nil,true)a7.Text='Idle'bW=0 end bk=not b2 return end local b3=O.
Character local b4=b3 and b3:FindFirstChild('HumanoidRootPart')local b5=b3 and
b3:FindFirstChildOfClass('Humanoid')if bC.root then if b4~=bC.root or not b5 or
b5.Health<=0 then rememberDeath(b4)elseif not bC.pending and not ae and not X
and b4.Position.Y>workspace.FallenPartsDestroyHeight+2 then bC.last=b4.Position
end end if(bt or z.activeFarm()['Return after death'])and deathScreenOpen()then
rememberDeath(b4)if bi then stopFarm(false)end resetChallenge()bh=nil bk=true bX
=-math.huge local b6=y['Life mode'].get()=='Infinite lives'and O:GetAttribute(
'LifeMode')=='infinite'and'Waiting for Continue'or'Death screen - manual review'
if bt then bs.Text=b6 else a7.Text=b6 end return end if(bt or bc.enabled)and O.
GameplayPaused then if bc.enabled then bc.halt()pauseFarm()return end pauseFarm(
)releaseChallenge()bs.Text='Loading area'return end local b6=b4 and b4:IsA(
'BasePart')and b5 and b5.Health>0 and not b4.Anchored and not ae and not X and
not am if bi and bi~=b4 then stopFarm(false)bh=nil bk=true end if(bf or bc.
enabled or be.enabled)and b6 then if bC.pending then if z.activeFarm()[
'Return after death']then b4.AssemblyLinearVelocity=Vector3.zero b4.
AssemblyAngularVelocity=Vector3.zero b4.CFrame=CFrame.new(bC.pending)a7.Text=
'Returned to death location'end bh=nil bk=true bC={root=b4,last=b4.Position}
return elseif not bC.root then bC={root=b4,last=b4.Position}end end if be.
enabled then local b7,b8,b9=be.resolve()if not b6 or b3:GetAttribute(
'KnockedDown')or O.GameplayPaused then pauseFarm()bh=nil be.status.Text=
'Waiting for character'return end if b9~=bh then pauseFarm()bh,bk=b9,true end be
.status.Text=b9 and('Fighting @'..be.player.Name)or'Paused / target not visible'
end local b8,b9=targetRoot()if not bt and bh and not b8 then bh=nil bk=true end
bW+=b1 local ca=bc.enabled and not b8 and b6 and bc.points and next(bc.points)
and os.clock()>=(bc.nextTravel or 0)and os.clock()>=(bc.nextTravelScan or 0)if
ca then bc.nextTravelScan=os.clock()+0.15 end if bk or bW>=aT or ca then bW,bk=0
,false refreshFarm(b6 and b4.Position,b2)b8,b9=targetRoot()end if not b6 then if
bc.enabled then bc.halt()end if bt then resetChallenge()bs.Text=
'Waiting for character'end if bi then if(bf or bt or bc.enabled or be.enabled)
and b5 and b5.Health>0 and not X then pauseFarm()else stopFarm(false)end end bh=
nil a7.Text=bf and'Farm paused'or'Idle'return end local cb=os.clock()local cc if
bc.enabled then if not b8 then if bi then stopFarm(true)end local cd=bc.
objectWatch if cd and cd.prompt and bc.validObject(cd.prompt,cd.folder)then if
bc.walker then bc.halt()end bc.stepItem(b4,cb,cd.prompt)a7.Text=bd.Text return
end if bc.phase=='item'then bc.stepItem(b4,cb)a7.Text=bd.Text return end if bc.
phase=='crowd'then bc.halt()local ce=bc.points and bc.points.Crowd if ce and(b4.
Position-ce.pos).Magnitude>26 then bc.visitCamp(b4,cb)else bd.Text=bc.summary
end a7.Text=bd.Text return end if bc.phase=='tundra'or bc.phase=='pursuit'or bc.
phase=='objective'or(bc.points and next(bc.points))then bc.halt()a7.Text=bc.
summary bc.visitCamp(b4,cb)return end bd.Text=bc.phase=='forest'and bc.summary
or bc.target and('Searching for '..bc.target)or'Find the curse user'a7.Text=bc.
explore and'Exploring'or'Waiting for target'bc.walk(b5,b4,cb)return end bc.halt(
)if bc.spot then bc.checked[bc.spot]=cb bc.spot,bc.arrived=nil,nil end if bc.
guardTarget~=bh or cb>=(bc.guardDue or 0)then bc.guardTarget,bc.guardDue=bh,cb+
0.15 bc.blocked=(bc.phase~='crowd'or bc.invader(bh)==true)and bc.civilianNear(b8
.Position)end if bc.blocked then if bi then stopFarm(true)end if bc.phase==
'pursuit'or bc.phase=='objective'or bc.invader(bh)then bh,bk=nil,true end bd.
Text='Paused near civilian'a7.Text=bd.Text return end bd.Text=bc.invader(bh)and(
'Ambush / '..b9)or(bc.phase=='forest'or bc.phase=='tundra')and bc.summary or(
'Hunting '..(bc.phase=='pursuit'and bh:GetAttribute('Faction')or b9))end if bt
and bD then if bv~=b4 then resetChallenge()else stepLoot(b4,cb)return end end if
bt or b8 then cc=ensureWeapon(b3,cb)end if bt then if not bossStep(b4)then
return end b8,b9=targetRoot()end if not b8 then if bi then stopFarm(true)end a7.
Text=be.enabled and'Waiting for player'or'Waiting for NPC'return end if not bi
then bi,bj=b4,b4.CFrame end if not cc and not be.enabled then cc=z.recoverStall(
cb,b4,b8)end holdPose(b3,b5,b4,b8)z.farmTarget=bh if cc then stopM1()stopSkills(
)else cc=stepAttacks(cb)if ba and bc.phase~='crowd'then startSkills()else
stopSkills()end end if cc and cc:find('^No damage')then z.damageWatch.report=cc
end a7.Text=cc or(cb<(z.damageWatch.reportUntil or 0)and z.damageWatch.report)or
('Farming '..(bc.enabled and bc.phase=='forest'and bh:GetAttribute('Faction')or
b9))end))table.insert(v,aN.PostSimulation:Connect(function()if not bJ or not(bf
or bt or bc.enabled or be.enabled)or not bh or ae or am or X then return end
local b1=O.Character if not b1 or bJ.Parent~=b1 or bJ.Health<=0 then return end
local b2=b1:FindFirstChild('HumanoidRootPart')if not b2 or b2~=bi or b2.Anchored
then return end local b3=targetRoot()if not b3 then return end for b4 in pairs(
bL)do if b4.CanCollide and b4:IsDescendantOf(b1)then b4.CanCollide=false end end
alignRoot(b2,b3)end))n.Destroying:Connect(function()bc.clear()bc.enabled=false
be.enabled=false bf,bt=false,false resetChallenge()stopFarm(true)end)table.
insert(v,O.CharacterRemoving:Connect(function(b1)if bc.enabled then bc.halt()bc.
nextRead=0 end releaseKnock()if bC.root and bC.root.Parent==b1 then
rememberDeath(bC.root)end resetChallenge()bX=-math.huge stopFarm(false)bh=nil bk
=true end))refreshFarm(nil,true)end local function update(aM,aN,aO,aP,aQ,aR)
local aS=aP and aP:FindFirstChildOfClass('Humanoid')local aT=aQ and(aQ.Position-
aO).Magnitude local aU=aK[aM]if not aT or not withinRange(aR,aT)or(aS and aS.
Health<=0)then if aU then remove(aM)end return end local aV,aW=aN:
WorldToScreenPoint(aQ.Position)if not aW and not P.Highlight then if aU then aU.
onScreen=false aU.group.Visible=false aU.glow.Enabled=false end return end if
not aU then aU=overlay(aH)aU.glow=make('Highlight',workspace,{FillTransparency=
0.55,OutlineTransparency=0.1,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop})aK[
aM]=aU end aU.onScreen=aW aU.glow.Adornee=aP aU.glow.Enabled=P.Highlight==true
aU.glow.FillColor=k.Highlight aU.glow.OutlineColor=k.Highlight if not aW then aU
.group.Visible=false return end local function project(aX)local aY=aN:
WorldToScreenPoint(aX)if aY.Z>0 then return Vector2.new(aY.X,aY.Y)end end local
aX=5.3 if aS and aS.RigType==Enum.HumanoidRigType.R15 then aX=math.max(4,2*aS.
HipHeight+aQ.Size.Y)end local aY=aS and math.clamp(aS.Health/math.max(1,aS.
MaxHealth),0,1)local aZ=aM==aP and entityName(aP,aS)or aM.Name draw(aU,aP,aQ.
CFrame*CFrame.new(0,-0.4,0),Vector3.new(aQ.Size.X*2.1,aX,aQ.Size.Z*1.5),project,
n.AbsoluteSize,aZ,aT,aY,aM:GetAttribute('LifeMode'))end local aM=math.pi+0.26
table.insert(v,game:GetService('RunService').RenderStepped:Connect(function(aN)
if x==D and p.Visible then if ao then aM=(aM+math.rad(20)*aN)%(2*math.pi)end aA:
PivotTo(CFrame.Angles(0,aM,0))for aO,aP in pairs(aE)do aO.Color=P.Highlight and
aP:Lerp(k.Highlight,0.6)or aP end draw(aJ,aA,aA:GetPivot(),Vector3.new(4.2,5.35,
1.55),projectDemo,Vector2.new(242,288),'Player',42,ap/100,'preview')end local aO
=workspace.CurrentCamera local aP=O.Character and O.Character:FindFirstChild(
'HumanoidRootPart')z.drawMarker(aO,aP)local aQ=false for aR,aS in pairs(P)do if
aS then aQ=true break end end if not aQ or not aO then for aR in pairs(aK)do
remove(aR)end z.pvp.refresh()return end local aR=entityFolder()local aS=aP and
aP.Position or aO.CFrame.Position local aT,aU={},{}for aV,aW in ipairs(N:
GetPlayers())do if aW.Character then aU[aW.Character]=true end if aW~=O then
local aX,aY=resolve(aW,aR)if aX then aU[aX]=true end if ar.Players and aY then
aT[aW]=true update(aW,aO,aS,aX,aY,'Players')end end end local function scan(aV,
aW)if not aV then return end for aX,aY in ipairs(aV:GetChildren())do local aZ=
not aU[aY]and entityRoot(aY,false)if aZ then aT[aY]=true local a_=aW=='Entities'
and aY:GetAttribute('Boss')and'Bosses'or aW update(aY,aO,aS,aY,aZ,a_)end end end
if ar['Quest NPCs']then scan(workspace:FindFirstChild('StoryPeople'),
'Quest NPCs')end if ar.Entities then scan(aR,'Entities')end for aV in pairs(aK)
do if not aT[aV]then remove(aV)end end z.pvp.refresh()end))local aN=R..
'/autoload.txt'local aO,aP local aQ=table.clone(k)local aR=inputBox(K,
'New config name')local aS,aT,aU=fold(K,'Saved configs')local aV={}local 
function path(aW)assert(validName(aW))return R..'/profile_'..aW..'.json'end
local function paletteSnapshot()local aW={}for aX,aY in pairs(k)do if typeof(aY)
=='Color3'then aW[aX]=aY:ToHex()end end return{version=1,colors=aW}end local 
function snapshot()local aW=paletteSnapshot()aW.farms=z.saveFarms()aW.values={}
for aX,aY in pairs(y)do aW.values[aX]=aY.get()end return aW end local function 
readColors(aW)assert(aW.version==1 and type(aW.colors)=='table')local aX=table.
clone(aQ)aX.Font=k.Font for aY,aZ in pairs(aW.colors)do if typeof(aQ[aY])==
'Color3'or aY=='Slider'or aY=='Button'then assert(type(aZ)=='string'and#aZ==6
and aZ:match('^%x+$'))aX[aY]=Color3.fromHex(aZ)end end return aX end do local aW
=section(G,2,'Theme presets')aW.Parent.LayoutOrder=-1 local aX=inputBox(aW,
'Palette name')local aY=note(aW,'Only colors are saved.')local aZ,a_,a0=fold(aW,
'Apply palette')local function choice(a1,a2)button(a_,a1,function()local a3=k.
Font k=table.clone(a2)k.Font=a3 refresh()a_.Visible=false a0.Text='+'aY.Text=
'Applied '..a1 end)end choice('Default colors',aQ)local a1,a2=savedItems(
'palette',function(a1,a2)assert(a2.colors and a2.colors.Background and a2.colors
.Secondary)choice(a1,readColors(a2))end)saveButton(aW,'Save palette',aX,aY,a2,
function()if aX.Text:lower():match('^%s*default colors%s*$')then return nil,
'Choose another name.'end return paletteSnapshot()end)local a3,a4=pcall(a1)if
not a3 then aY.Text='Palette storage unavailable.'elseif a4>0 then aY.Text=
'Skipped '..a4..' invalid palettes.'end end local function applyProfile(aW)
assert(type(aW.values)=='table')local aX=readColors(aW)local aY={['Enable farm']
=false,['Auto equip weapon']=false,['Auto M1']=false,['Use skills']=false,[
'Visual range']=at,['Retreat on low health']=false,['Health threshold']=25,[
'Stay time']=10,Superdash=false,['Step distance']=3,['Step interval']=50,[
'Dash time']=25,Players=true,['Quest NPCs']=false,Entities=false}if aW.values[
'Farm target']==nil then aW.values['Enable farm']=false end for aZ in pairs(au)
do aY[aZ..' range']=aW.values['Visual range']or at end aY['TP Walk']=false aY.
Walkspeed=32 aY['Active features']=false aY['Target badge']=false aY[
'Directional marker']=false aY['Recovery threshold']=false aY['Rearm health']=45
aY['Return warning']=false aY.Style='Linear'aY['Farm target']=''aY[
'Auto play mission']=aW.values['Auto Mission']==true aY['Auto queue mission']=
false aY['Auto explore']=true aY['Boss farm']=false aY.Boss=T[1]aY['Depth']=7 aW
.values['When knocked']=z.knockChoice(aW.values['When knocked'])if aW.values[
'Retreat on low health']==nil then aW.values['Retreat on low health']=aW.values[
'Pause on low health']or aW.values['Retreat to safezone']end aY['Life mode']=
'Infinite lives'aY['When knocked']='Go to safezone'aY['Auto Crit']=true aY[
'Return after death']=true aY['Overwrite retreat on low health']=true aY.Scope=
'All farms'for aZ,a_ in pairs(aY)do if aW.values[aZ]==nil then aW.values[aZ]=a_
end end for aZ,a_ in pairs(y)do assert(a_.valid(aW.values[aZ]))end local aZ=z.
readFarms(aW.farms,aW.values)k=aX A=true local a_,a0=pcall(function()for a_,a0
in pairs(y)do a0.set(aW.values[a_])end z.loadFarms(aZ)end)A=false if not a_ then
error(a0)end refresh()end local function choose(aW)aO=aW aS.Text=aW or
captionFor('Saved configs')aT.Visible=false aU.Text='+'end local function 
populate()local aW={}for aX,aY in ipairs(listfiles(R))do local aZ=aY:gsub('\\',
'/'):match('([^/]+)$')aZ=aZ and aZ:match('^profile_(.+)%.json$')if validName(aZ)
then table.insert(aW,aZ)end end table.sort(aW,function(aX,aY)return aX:lower()<
aY:lower()end)for aX,aY in ipairs(aW)do if not aV[aX]then aV[aX]=button(aT,aY,
function(aZ)choose(aZ.Text)end)end aV[aX].Text=aY aV[aX].Visible=true end for aX
=#aW+1,#aV do aV[aX].Visible=false end return aW end local aW,aX local function 
run(aY)local aZ,a_=pcall(aY)aW.Text=aZ and a_ or
'Config error. Check file and storage.'end local function saveNew()local aY=aR.
Text:match('^%s*(.-)%s*$')if not validName(aY)then return
'Use 1-20 letters, numbers, spaces, - or _.'end for aZ,a_ in ipairs(populate())
do if a_:lower()==aY:lower()then return'Already saved. Use Overwrite.'end end if
isfile(path(aY))then return'Already saved. Use Overwrite.'end writeChecked(path(
aY),Q:JSONEncode(snapshot()))populate()choose(aY)aR.Text=''return'Saved '..aY
end local function loadSelected()if not aO then return'Select a saved config.'
end applyProfile(Q:JSONDecode(readfile(path(aO))))return'Loaded '..aO end local 
function overwrite()if not aO or not isfile(path(aO))then return
'Select a saved config.'end local aY=path(aO)local aZ=readfile(aY)local a_=Q:
JSONEncode(snapshot())writeChecked(aY..'.bak',aZ)if not pcall(writeChecked,aY,a_
)then writeChecked(aY,aZ)return'Write failed. Original restored.'end return
'Updated '..aO end local function setAuto(aY)if aY and not isfile(path(aY))then
return'Config missing.'end writeChecked(aN,aY or'-')aP=aY aX.Text=
'Autoload  /  '..(aY or'Off')return aY and'Autoload enabled'or
'Autoload disabled'end button(K,'Save new',function()run(saveNew)end)button(K,
'Load selected',function()run(loadSelected)end)button(K,'Overwrite selected',
function()run(overwrite)end)button(K,'Set as autoload',function()if aO then run(
function()return setAuto(aO)end)else aW.Text='Select a saved config.'end end)
button(K,'Disable autoload',function()run(function()return setAuto(nil)end)end)
aX=note(K,'Autoload  /  Off')aW=note(K,'')aS.Activated:Connect(function()if aT.
Visible then run(function()return#populate()==0 and'No saved configs yet.'or
'Select a config, then Load.'end)end end)local function initializeConfigs()if
not isfolder(R)then makefolder(R)end local aY=populate()local aZ=isfile(aN)and
readfile(aN)or'-'if aZ~='-'then if not table.find(aY,aZ)then return
'Autoload config missing.'end aP=aZ aX.Text='Autoload  /  '..aZ choose(aZ)local
a_=loadSelected()z.startup=aZ return a_ end return#aY==0 and
'Enter a name to save.'or'Select a config, then Load.'end do local aY=frame(n,i(
208,30),j(1,-14,0.5,0),m)aY.Name='ActiveFeatures'aY.AnchorPoint=Vector2.new(1,
0.5)aY.Visible=false aY.ZIndex=2 local aZ=make('UIStroke',aY,{Color=m})local a_=
frame(aY,j(1,0,0,1),nil,m)local a0=label(aY,'',i(208,28),i(0,1),true)a0.
TextXAlignment=Enum.TextXAlignment.Left a0.TextSize=15 local a1=label(a0,'-',i(
24,28),i(180,0))local a2=make('ScrollingFrame',aY,{Size=i(204,0),Position=i(2,29
),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,
ScrollingDirection=Enum.ScrollingDirection.Y})local a3=label(a2,'',i(185,20),i(8
,2))a3.TextXAlignment=Enum.TextXAlignment.Left a3.TextYAlignment=Enum.
TextYAlignment.Top a3.TextSize=14 a3.TextTruncate=Enum.TextTruncate.None a3.
LineHeight=1.22 local a4=false bind(function()aY.BackgroundColor3=k.Background:
Lerp(l,0.065)aZ.Color=k.Background a_.BackgroundColor3=k.Secondary a1.TextColor3
=k.Secondary a2.ScrollBarImageColor3=k.Secondary a0.TextColor3=k.Secondary end)
local function updatePanel()aY.Visible=z.show==true if not aY.Visible then
return end local a5={}local function add(a6,a7)if y[a6].get()then table.insert(
a5,a7 or captionFor(a6))end end add('Retreat on low health','Health pause')add(
'Superdash')add('TP Walk')if X then table.insert(a5,'Travel tween')end if z.pvp.
enabled then table.insert(a5,'PvP')end add('Boss farm')add('Auto queue mission')
add('Auto play mission')if y['Enable farm'].get()or y['Boss farm'].get()or y[
'Auto play mission'].get()then if y['Enable farm'].get()then table.insert(a5,z.
farmTarget and'NPC farm'or'NPC farm (waiting)')end if z.farmTarget then local a6
=z.activeFarm()for a7,a8 in ipairs({'Auto equip weapon','Auto M1','Auto Crit',
'Use skills'})do if a6[a8]then table.insert(a5,a8=='Auto equip weapon'and
'Auto equip'or a8)end end add('Target badge')add('Directional marker')end end if
ar.Players or ar.Entities or ar['Quest NPCs']then local a6={}for a7,a8 in pairs(
P)do if a8 then table.insert(a6,captionFor(a7))end end table.sort(a6)for a7,a8
in ipairs(a6)do table.insert(a5,a8)end end a0.Text='  Active features  '..#a5 a1
.Text=a4 and'+'or'-'a2.Visible=not a4 a3.Text=#a5>0 and table.concat(a5,'\n')or
'None enabled'local a6=math.max(1,#a5)*19+6 local a7=math.min(a6,math.max(40,n.
AbsoluteSize.Y-80),350)a3.Size=i(185,a6)a2.CanvasSize=i(0,a6)a2.Size=i(204,a7)aY
.Size=i(208,a4 and 30 or 30+a7)aY.ZIndex=p.Visible and 1 or 3 end local function 
togglePanel()a4=not a4 updatePanel()end a0.Activated:Connect(togglePanel)local
a5,a6=-1,0 table.insert(v,game:GetService('RunService').Heartbeat:Connect(
function(a7)a6+=a7 if a6<0.2 then return end a6=0 updatePanel()local a8=math.
floor(os.clock()-z.started)if a5~=a8 then a5=a8 z.update()end end))end run(
initializeConfigs)z.update()selectTab(B)print(
'Starlink Suite | Calamity UI ready')