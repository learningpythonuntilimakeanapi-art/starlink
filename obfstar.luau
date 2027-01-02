if not game:IsLoaded()then game.Loaded:Wait()end do local a=game:GetService(
'Players')while not a.LocalPlayer do a:GetPropertyChangedSignal('LocalPlayer'):
Wait()end if not a.LocalPlayer:WaitForChild('PlayerGui',30)then error(
'PlayerGui unavailable')end end local a='https://discord.gg/kq59mnENns'local b={
}local function c(d)return b[d]or d end local d=game:GetService(
'UserInputService')local e=game:GetService('TweenService')local f=game:
GetService('Players').LocalPlayer:WaitForChild('PlayerGui')local g=f:
FindFirstChild('CalamityMenu')if g then g:Destroy()end local h,i,j=Color3.
fromRGB,UDim2.fromOffset,UDim2.new local k={Background=h(18,18,21),Secondary=h(
132,216,171),Font=Enum.Font.Code}local l,m=h(238,238,242),h(8,8,10)local 
function n(o,p,q)local r=Instance.new(o)for s,t in pairs(q)do r[s]=t end r.
Parent=p return r end local o=n('ScreenGui',f,{Name='CalamityMenu',ResetOnSpawn=
false,DisplayOrder=80,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})local function 
p(q,r,s)e:Create(q,TweenInfo.new(s or 0.13,Enum.EasingStyle.Quad),r):Play()end
local q={}local function r(s)table.insert(q,s)s()end local function s()for t,u
in ipairs(q)do u()end end local function t(u,v,w,x)return n('Frame',u,{Size=v,
Position=w or i(0,0),BorderSizePixel=0,BackgroundColor3=x or m,
BackgroundTransparency=x and 0 or 1})end local function u(v,w,x,y,z)local A=n(z
and'TextButton'or'TextLabel',v,{Text=w,Size=x,Position=y or i(0,0),TextColor3=l,
TextSize=15,BackgroundTransparency=1,BorderSizePixel=0,TextTruncate=Enum.
TextTruncate.AtEnd,TextStrokeTransparency=0.55})r(function()A.Font=k.Font end)if
z then A.AutoButtonColor=false local B=n('UIScale',A,{Scale=1})A.MouseEnter:
Connect(function()p(B,{Scale=1.012})p(A,{TextColor3=Color3.new(1,1,1)})end)A.
MouseLeave:Connect(function()p(B,{Scale=1})s()end)A.Activated:Connect(function()
local C=t(A,j(1,0,1,0),j(0.5,0,0.5,0))C.AnchorPoint=Vector2.new(0.5,0.5)local D=
n('UIStroke',C,{Color=k.Secondary})p(C,{Size=j(1.2,0,1.2,0)},0.23)p(D,{
Transparency=1},0.23)game:GetService('Debris'):AddItem(C,0.25)end)end return A
end local function v(w)w.BackgroundTransparency=0 w.BackgroundColor3=h(65,65,70)
n('UIStroke',w,{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=m})n(
'UIGradient',w,{Rotation=90,Color=ColorSequence.new(Color3.new(1,1,1),h(163,163,
170))})end local function w(x,y)n('UIListLayout',x,{Padding=UDim.new(0,y),
SortOrder=Enum.SortOrder.LayoutOrder})x.AutomaticSize=Enum.AutomaticSize.Y end
local x=t(o,i(566,574),j(0.5,0,0.5,0),m)x.AnchorPoint=Vector2.new(0.5,0.5)local
y=n('UIScale',x,{Scale=1})local function z()local A=o.AbsoluteSize y.Scale=math.
clamp(math.min((A.X-12)/566,(A.Y-12)/574),0.1,1)x.Position=j(0.5,0,0.5,0)end o:
GetPropertyChangedSignal('AbsoluteSize'):Connect(z)z()local A=u(x,
'  Starlink Suite | Calamity',i(536,30))A.TextXAlignment=Enum.TextXAlignment.
Left A.TextSize=18 A.Active=true do local B=u(x,'\u{d7}',i(30,30),i(536,0),true)
B.Name='Minimize'B.TextSize=18 B.Activated:Connect(function()x.Visible=false end
)end local B=t(x,i(566,1),i(0,30),m)r(function()x.BackgroundColor3=k.Background
B.BackgroundColor3=k.Secondary end)local C,D local function E(F,G)F.Active=true
F.InputBegan:Connect(function(H)if H.UserInputType==Enum.UserInputType.
MouseButton1 or H.UserInputType==Enum.UserInputType.Touch then C=H D=G(H.
Position)D(H.Position)end end)end E(A,function(F)local G=x.AbsolutePosition+x.
AbsoluteSize/2 return function(H)local I=G+Vector2.new(H.X-F.X,H.Y-F.Y)local J=x
.AbsoluteSize/2 local K=o.AbsoluteSize-J x.Position=i(math.clamp(I.X,J.X,K.X),
math.clamp(I.Y,J.Y,K.Y))end end)local F={d.InputChanged:Connect(function(F)if C
and(F==C or(C.UserInputType==Enum.UserInputType.MouseButton1 and F.UserInputType
==Enum.UserInputType.MouseMovement))then D(F.Position)end end),d.InputEnded:
Connect(function(F)if F==C then C=nil D=nil end end),d.InputBegan:Connect(
function(F,G)if not G and not d:GetFocusedTextBox()and F.KeyCode==Enum.KeyCode.
RightShift then x.Visible=not x.Visible end end)}o.Destroying:Connect(function()
for G,H in ipairs(F)do H:Disconnect()end end)local G,H={},nil local function I(J
)if H==J then return end H=J for K,L in ipairs(G)do L.group.Visible=L==H end J.
group.GroupTransparency=1 p(J.group,{GroupTransparency=0},0.5)s()end local 
function J(K,L)local M=4 for N,O in ipairs(G)do M+=O.width end local N=u(x,c(K),
i(L,29),i(M,31),true)N.BackgroundColor3=l N.MouseEnter:Connect(function()p(N,{
BackgroundTransparency=0.93})end)N.MouseLeave:Connect(function()p(N,{
BackgroundTransparency=1})end)local O=t(N,j(1,-6,0,1),i(3,28),m)local P=n(
'CanvasGroup',x,{Size=i(558,507),Position=i(4,63),BackgroundTransparency=1,
Visible=false})local Q=n('ScrollingFrame',P,{Size=i(558,507),BackgroundColor3=m,
BackgroundTransparency=0.48,BorderSizePixel=0,CanvasSize=i(0,0),
AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollingDirection
=Enum.ScrollingDirection.Y})local R={group=P,page=Q,width=L,button=N}table.
insert(G,R)for S=1,2 do R[S]=t(Q,i(262,0),i(11+(S-1)*272,15))w(R[S],18)n(
'UIPadding',R[S],{PaddingBottom=UDim.new(0,14)})end r(function()O.Visible=H==R O
.BackgroundColor3=k.Secondary N.TextColor3=H==R and k.Secondary or l Q.
ScrollBarImageColor3=k.Secondary end)N.Activated:Connect(function()I(R)end)
return R end local function K(L,M,N)local O=t(L[M],i(262,0),nil,m)O.
AutomaticSize=Enum.AutomaticSize.Y n('UIStroke',O,{Color=m})local P=t(O,i(262,1)
,nil,m)local Q=u(O,' '..N..' ',i(0,18),i(12,-9))if N==
'Auto Mission (Jujutsu Sorcerers Only)'then Q.TextSize=11 end Q.AutomaticSize=
Enum.AutomaticSize.X Q.TextTruncate=Enum.TextTruncate.None Q.
BackgroundTransparency=0 r(function()O.BackgroundColor3=k.Background:Lerp(l,
0.065)Q.BackgroundColor3=O.BackgroundColor3 P.BackgroundColor3=k.Secondary end)
local R=t(O,i(242,0),i(10,16))w(R,6)n('UIPadding',R,{PaddingBottom=UDim.new(0,10
)})return R end local function L(M,N)local O=u(M,N,i(242,19))O.TextXAlignment=
Enum.TextXAlignment.Left O.TextWrapped=true O.TextTruncate=Enum.TextTruncate.
None O.AutomaticSize=Enum.AutomaticSize.Y return O end local function M(N,O,P)
local Q=u(N,c(O),i(242,23),nil,true)v(Q)r(function()Q.BackgroundColor3=h(55,55,
60):Lerp(k.Button or k.Secondary,0.17)Q.TextColor3=l end)Q.Activated:Connect(
function()P(Q)end)return Q end local N={}local O={started=os.clock(),startup=
'Default'}local function P(Q,R)local S=n('TextBox',Q,{Size=i(242,26),Text='',
PlaceholderText=R,ClearTextOnFocus=false,TextSize=15,TextColor3=l,
PlaceholderColor3=h(183,185,190)})v(S)r(function()S.Font=k.Font end)return S end
local Q=false local function R(S,T,U,V)local W=u(S,'   '..c(T),i(242,19),nil,
true)W.TextXAlignment=Enum.TextXAlignment.Left local X=t(W,i(13,13),i(1,3))v(X)
local Y=t(X,i(9,9),i(2,2),m)r(function()Y.BackgroundColor3=k.Button or k.
Secondary Y.Visible=U end)local function Z(_)U=_ Y.Visible=_ V(_)end N[T]={get=
function()return U end,set=Z,valid=function(_)return type(_)=='boolean'end}W.
Activated:Connect(function()Z(not U)end)return W end local function S(T,U,V,W,X,
Y,Z,_,aa)local ab=t(T,i(242,20))v(ab)local ac=t(ab,j((X-V)/(W-V),0,1,0),nil,m)v(
ac)ac.UIStroke.Enabled=false r(function()ac.BackgroundColor3=k.Slider or k.
Secondary end)local function ad(ae)local af=aa and aa(ae)or ae return U..'  '..
tostring(af)..(Z or'')end local ae=u(ab,ad(X),i(242,20))ae.ZIndex=ac.ZIndex+1 if
not _ then N[U]={get=function()return X end,valid=function(af)return type(af)==
'number'and af>=V and af<=W and af%1==0 end,set=function(af)X=af ae.Text=ad(X)p(
ac,{Size=j((af-V)/(W-V),0,1,0)},0.07)Y(af)end}end if _ then r(function()X=_()ae.
Text=ad(X)ac.Size=j((X-V)/(W-V),0,1,0)end)end E(ab,function()return function(af)
local ag=math.clamp((af.X-ab.AbsolutePosition.X)/ab.AbsoluteSize.X,0,1)local ah=
math.round(V+(W-V)*ag)if X==ah then return end X=ah p(ac,{Size=j((X-V)/(W-V),0,1
,0)},0.07)ae.Text=ad(X)Y(X)end end)return ab end local function aa(ab,ac)local
ad=M(ab,ac,function()end)local ae=t(ab,i(242,0))w(ae,4)ae.Visible=false local af
=u(ad,'+',i(20,22),i(220,0))ad.Activated:Connect(function()ae.Visible=not ae.
Visible af.Text=ae.Visible and'-'or'+'end)return ad,ae,af end local function ab(
ac,ad,ae,af,ag)local ah,T,U=aa(ac,ad)ah.Text=c(ad)..'  '..af local function V(W)
af=W ah.Text=c(ad)..'  '..W T.Visible=false U.Text='+'ag(W)end N[ad]={get=
function()return af end,set=V,valid=function(W)return table.find(ae,W)~=nil end}
for W,X in ipairs(ae)do M(T,X,function()V(X)end)end return ah end local function 
ac(ad,ae)local af,ag=aa(ad,ae)local ah=t(af,i(25,13),i(6,5),m)local function T()
return k[ae]or k.Secondary end r(function()ah.BackgroundColor3=T()end)for U,V in
ipairs({'Red','Green','Blue'})do local W=T()S(ag,V,0,255,math.round(({W.R,W.G,W.
B})[U]*255),function(X)local Y=T()local Z={Y.R,Y.G,Y.B}Z[U]=X/255 k[ae]=Color3.
new(table.unpack(Z))s()end,nil,function()local X=T()return math.round(({X.R,X.G,
X.B})[U]*255)end)end if ae=='Button'or ae=='Slider'then M(ag,'Use secondary',
function()k[ae]=nil s()end)end end local ad=J('Home',59)local ae=J('Combat',74)
local af=J('Visuals',83)local ag=J('Teleports',99)local ah=J('Farm',99)local T=
J('Configuration',144)local U=K(ad,1,'Community')L(U,a~=''and a or
'Discord invite pending')local function V(W,X,Y)M(W,X,function(Z)local _=Y local
ai=_~=''and type(setclipboard)=='function'and pcall(setclipboard,_)Z.Text=ai and
'Copied'or(_==''and'Not configured'or'Clipboard unavailable')task.delay(1.5,
function()if Z.Parent then Z.Text=c(X)end end)end)end if a~=''then V(U,
'Copy Discord invite',a)end L(U,'Owner: yinq7')L(U,
'Join discord for support and paid access')local ai=K(ad,2,'Session')ab(ai,
'Life mode',{'Infinite lives','Permadeath'},'Infinite lives',function(W)if not Q
then O.applyLifeMode(W)end end)L(ai,'Right Shift  /  Show or hide')local W=K(T,2
,'Session')R(W,'Active features',false,function(X)O.show=X end)V(W,'Copy script'
,
[[loadstring(game:HttpGet("https://raw.githubusercontent.com/learningpythonuntilimakeanapi-art/starlink/refs/heads/main/obfstar.luau"))()]]
)M(W,'Unload',function()o:Destroy()end)local X=K(T,1,'Config editor')local Y=K(T
,2,'Colors')for Z,_ in ipairs({'Background','Secondary','Button','Slider'})do
ac(Y,_)end local Z=K(T,2,'Typography')ab(Z,'Font',{'Code','Gotham','RobotoMono',
'SourceSans'},'Code',function(_)k.Font=Enum.Font[_]s()end)local _=game:
GetService('Players')local aj=_.LocalPlayer local ak={}local al=game:GetService(
'HttpService')local am='CalamityConfigs'local function an(ao,ap)writefile(ao,ap)
assert(readfile(ao)==ap)end local function ao(ap)return type(ap)=='string'and#ap
>=1 and#ap<=20 and ap:match('^[%w_%-][%w_ %-]*$')and ap:sub(-1)~=' 'end do local
ap=L(ai,'')local aq=L(ai,'')local ar=L(ai,'')local function as()for at,au in
ipairs({aj,aj.Character})do for av,aw in ipairs({'Area','Region'})do local ax=au
:GetAttribute(aw)if type(ax)=='string'and ax:match('%S')and ax~='None'then
return ax end end end return'Unknown'end function O.update()local at=math.floor(
os.clock()-O.started)ap.Text=string.format('Session  /  %02d:%02d:%02d',math.
floor(at/3600),math.floor(at/60)%60,at%60)aq.Text='Area  /  '..as()ar.Text=
'Startup  /  '..O.startup end end local ap,aq={},{}local ar=K(ag,1,'Tween')local
as,at,au=true,3,nil local function av()local aw=au au=nil if aw then aw:Cancel()
end end o.Destroying:Connect(av)table.insert(F,aj.CharacterRemoving:Connect(av))
R(ar,'Enable tween',as,function(aw)as=aw if not aw then av()end end)S(ar,
'Duration',1,30,at,function(aw)at=aw end,' s')local aw='Linear'ab(ar,'Style',{
'Linear','Sine','Quad','Cubic','Quart','Quint','Exponential','Circular','Back',
'Bounce','Elastic'},aw,function(ax)aw=ax end)local ax=K(ae,1,'Movement')local ay
=ax local az={enabled=false,health=45,warning=false}do local aA=u(o,'',i(244,32)
,j(0.5,-122,0.12,0))aA.Name='ReturnWarning'aA.BackgroundTransparency=0 aA.ZIndex
=6 aA.Visible=false local aB=n('UIStroke',aA,{ApplyStrokeMode=Enum.
ApplyStrokeMode.Border})r(function()aA.BackgroundColor3=k.Background aB.Color=k.
Secondary aA.TextColor3=k.Secondary end)local aC=n('Sound',o,{SoundId=
'rbxasset://sounds/electronicpingshort.wav',Volume=0.18})function az.warn(aD,aE)
aA.Visible=az.warning and aD~=nil and aE>0 and aE<=3 if not aA.Visible then if
aC.IsPlaying then aC:Stop()end return end aA.Text='Pause timer  '..math.ceil(aE)
..' s'if not aD.warned then aD.warned=true aC:Play()end end end local aA,aB,aC=
false,25,10 local aD,aE,aF=nil,nil,true function az.release(aG)if not aG or not
aG.flags then return end for aH,aI in pairs(aG.flags)do if aH.Parent then aH.
CanCollide=aI end end aG.flags=nil end function az.fly(aG,aH,aI)local aJ=aG.part
if aG.interrupted then return aI end if not aG.origin then aG.origin,aG.height,
aG.last=aJ.CFrame,0,aH aG.flags,aG.corrections={},0 end local aK=math.clamp(aH-
aG.last,0,0.1)aG.last=aH local aL=(aJ.Position-(aG.origin.Position+Vector3.yAxis
*aG.height)).Magnitude aG.corrections=aL>12 and aG.corrections+1 or 0 if not aJ.
Parent or aJ.Anchored or aG.corrections>=3 then aG.interrupted=true az.release(
aG)return aI end for aM,aN in pairs(aG.flags)do if not aM:IsDescendantOf(aJ.
Parent)then if aM.Parent then aM.CanCollide=aN end aG.flags[aM]=nil end end for
aM,aN in ipairs(aJ.Parent:GetDescendants())do if aN:IsA('BasePart')then if aG.
flags[aN]==nil then aG.flags[aN]=aN.CanCollide end if aN.CanCollide then aN.
CanCollide=false end end end aG.height=math.clamp(aG.height+aK*(aI and-60 or 40)
,0,200)aJ.AssemblyLinearVelocity=Vector3.zero aJ.AssemblyAngularVelocity=Vector3
.zero aJ.CFrame=aG.origin+Vector3.yAxis*aG.height return aI and aG.height==0 end
local function aG()az.release(aD)aD=nil az.warn(nil,0)end M(ay,'Return now',
function()if aD then aD.returnNow=true end end)local aH=L(ay,'Off')R(ay,
'Retreat on low health',false,function(aI)aA=aI if not aI then if aD then aD.
returnNow=true end aF=true end end)S(ay,'Health threshold',1,100,aB,function(aI)
aB=aI end,'%')S(ay,'Stay time',1,300,aC,function(aI)aC=aI end,' s')R(ay,
'Recovery threshold',false,function(aI)az.enabled=aI end)S(ay,'Rearm health',1,
100,45,function(aI)az.health=aI end,'%')R(ay,'Return warning',false,function(aI)
az.warning=aI if not aI then az.warn(nil,0)end end)local function aI(aJ,aK)if az
.knocking then return end local aL=O.pvp if aL and aL.enabled and not aL.
respectRetreat and not aD then return end if aJ and aJ:GetAttribute(
'KnockedDown')==true and N['Auto play mission']and(N['Boss farm'].get()or N[
'Enable farm'].get()or N['Auto play mission'].get())then return end local aM=aA
if not aM and not aD then aH.Text='Off'return end local aN=aJ and aJ:
FindFirstChild('HumanoidRootPart')local aO=aJ and aJ:FindFirstChildOfClass(
'Humanoid')if aE~=aN then aG()aE=aN aF=true end if not aN or not aO or aO.Health
<=0 or aO.MaxHealth<=0 then aG()aH.Text='Waiting for character'return end if aD
then local aP=aO.Health*100/aO.MaxHealth>math.min(aB,99.99)and(not az.enabled or
aO.Health*100/aO.MaxHealth>=az.health)local aQ=aD.returnNow or aK>=aD.deadline
aP=aD.returnNow or aP if az.fly(aD,aK,aQ and aP)then aG()elseif aD.interrupted
then aH.Text='Rise interrupted - movement stopped'return elseif aQ then az.warn(
nil,0)aH.Text=aP and'Descending'or'Waiting for recovery'return end end if aM and
not aD then local aP=aO.Health*100/aO.MaxHealth local aQ=az.enabled and math.
max(az.health,aB)or aB if aP>math.min(aB,99.99)and aP>=aQ then aF=true elseif aF
and aP<=aB and not aN.Anchored then aF=false if O.pauseForRecovery then O.
pauseForRecovery()end aD={part=aN,deadline=aK+aC+5}az.fly(aD,aK,false)end end if
aD then az.warn(aD,aD.deadline-aK)end aH.Text=aD and('Pause timer  '..math.ceil(
aD.deadline-aK)..' s')or(aF and'Ready'or'Waiting for recovery')end o.Destroying:
Connect(aG)table.insert(F,aj.CharacterRemoving:Connect(aG))table.insert(F,game:
GetService('RunService').Heartbeat:Connect(function()aI(aj.Character,os.clock())
end))local aJ=K(ae,2,'Superdash  /  Q')L(aJ,
'superdash may be before dash visuals depending on ping')local aK,aL,aM=false,3,
50 local aN R(aJ,'Superdash',false,function(aO)aK=aO if not aO then aN=nil end
end)S(aJ,'Step distance',1,30,aL,function(aO)aL=aO end,' studs')S(aJ,
'Step interval',10,250,aM,function(aO)aM=aO end,' ms')local aO=25 S(aJ,
'Dash time',1,200,aO,function(aP)aO=aP end,' s',nil,function(aP)return string.
format('%.2f',aP/100)end)local function aP(aQ)local aR=aN if not aR then return
end if aQ>=aR.stop or not aR.part.Parent or aR.part.Anchored or aR.hum.Health<=0
or aD or au then aN=nil return end while aR.nextAt<=aQ and aR.nextAt<aR.stop do
aR.part.CFrame=aR.part.CFrame+aR.offset aR.nextAt+=aR.interval end end local 
function aQ(aR,aS,aT)if not aK or aN or not aR or not aS or aD or au or O.
farmTarget then return end local aU=aS.MoveDirection*Vector3.new(1,0,1)if aU.
Magnitude<0.01 then aU=aR.AssemblyLinearVelocity*Vector3.new(1,0,1)if aU.
Magnitude<0.5 then return end end aN={part=aR,hum=aS,offset=aU.Unit*aL,interval=
aM/1000,nextAt=aT,stop=aT+aO/100}aP(aT)end table.insert(F,d.InputBegan:Connect(
function(aR)if aR.KeyCode~=Enum.KeyCode.Q or d:GetFocusedTextBox()then return
end local aS=aj.Character if aS then aQ(aS:FindFirstChild('HumanoidRootPart'),aS
:FindFirstChildOfClass('Humanoid'),os.clock())end end))table.insert(F,game:
GetService('RunService').Heartbeat:Connect(function()if aN then aP(os.clock())
end end))table.insert(F,aj.CharacterRemoving:Connect(function()aN=nil end))do
local aR=K(ae,2,'No Stun')local aS=false local aT=45 R(aR,'No Slow / Stun',false
,function(aU)aS=aU end)local aU=K(ae,2,'Blackflash')local aV=false R(aU,
'Time BF',false,function(aW)aV=aW end)local function aW(aX)if not aV or aX.Name
~='HelperFlash'then return end local aY=aj.Character if not aY then return end
if not aX:IsDescendantOf(aY)then local aZ=workspace:FindFirstChild('World')local
a_=aZ and aZ:FindFirstChild('Entities')local a0=a_ and a_:FindFirstChild(aj.Name
)if not a0 or not aX:IsDescendantOf(a0)then return end end if not d:
IsMouseButtonPressed(Enum.UserInputType.MouseButton1)then return end local aZ=d:
GetMouseLocation()pcall(function()game:GetService('VirtualInputManager'):
SendMouseButtonEvent(aZ.X,aZ.Y,0,false,game,0)end)end table.insert(F,workspace.
DescendantAdded:Connect(aW))local aX=RaycastParams.new()aX.FilterType=Enum.
RaycastFilterType.Exclude aX.RespectCanCollide=true local aY,aZ,a_ local 
function a0(a1,a2)return aS and not O.flying and not aN and not au and not aD
and not O.farmTarget and a1 and a1:IsA('BasePart')and not a1.Anchored and a2 and
a2.Health>0 and not a2.Sit and not a2.PlatformStand and not d:GetFocusedTextBox(
)end local a1=game:GetService('RunService')table.insert(F,a1.PreSimulation:
Connect(function()aZ=nil if not aS then return end local a2=aj.Character local
a3=a2 and a2:FindFirstChild('HumanoidRootPart')local a4=a2 and a2:
FindFirstChildOfClass('Humanoid')if not a0(a3,a4)then return end local a5=a4.
MoveDirection*Vector3.new(1,0,1)if a5.Magnitude<0.01 then return end if aY~=a3
then aY=a3 aX.FilterDescendantsInstances={a2}end a_,aZ=a5.Unit,a3.Position end))
table.insert(F,a1.Heartbeat:Connect(function(a2)if not aZ then return end local
a3=aZ aZ=nil local a4=aj.Character local a5=a4 and a4:FindFirstChildOfClass(
'Humanoid')if not a4 or aY.Parent~=a4 or not a0(aY,a5)or a5.MoveDirection:Dot(a_
)<=0 then return end local a6=(aY.Position-a3):Dot(a_)local a7=aT*math.min(a2,
0.1)if math.abs(a6)>math.max(2,a7*2,a5.WalkSpeed*a2*2)then return end local a8=
a7-math.max(0,a6)if math.abs(a8)<0.001 then return end local a9=a_*a8 aX.
CollisionGroup=aY.CollisionGroup local ba=workspace:Blockcast(aY.CFrame,aY.Size,
a9,aX)if ba then a9=a9.Unit*math.max(0,ba.Distance-0.08)end aY.CFrame=aY.CFrame+
a9 end))end do local aR=K(ae,1,'CFrame Fly')local aS,aT=60,false local aU=game:
GetService('GuiService')local aV,aW local aX,aY local aZ=RaycastParams.new()aZ.
FilterType=Enum.RaycastFilterType.Exclude aZ.RespectCanCollide=true local 
function a_()if aX and aX.Parent then aX.AutoRotate=aY if aV and aV.Parent and
not aV.Anchored and aX.Health>0 and not aX.Sit and not aX.PlatformStand then
local a0=aV.CFrame.RightVector local a1=math.atan2(-a0.Z,a0.X)aV.CFrame=CFrame.
Angles(0,a1,0)+aV.Position end end aX,aY=nil,nil aV,aW,O.flying=nil,nil,false
end o.Destroying:Connect(a_)O.releaseFlight=a_ R(aR,'CFrame Fly',false,function(
a0)aT=a0 if not a0 then a_()end end)S(aR,'Flight speed',5,200,aS,function(a0)aS=
a0 end,' st/s')L(aR,
[[WASD to fly, Space to rise, Left Ctrl to descend. Pauses during farms and retreat.]]
)local function a0(a1,a2)return(d:IsKeyDown(a1)and 1 or 0)-(d:IsKeyDown(a2)and 1
or 0)end local function a1()return aN or au or aD or az.knocking or O.farmTarget
or(O.pvp and O.pvp.enabled)or(N['Enable farm']and N['Enable farm'].get())or(N[
'Boss farm']and N['Boss farm'].get())or(N['Auto play mission']and N[
'Auto play mission'].get())end table.insert(F,aj.CharacterRemoving:Connect(a_))
table.insert(F,game:GetService('RunService').Heartbeat:Connect(function(a2)if
not aT then return end local a3,a4=aj.Character,workspace.CurrentCamera if a1()
or not a4 or not a3 or a3:GetAttribute('KnockedDown')or aj.GameplayPaused then
return a_()end local a5=a3:FindFirstChild('HumanoidRootPart')local a6=a3:
FindFirstChildOfClass('Humanoid')if not a5 or a5.Anchored or not a6 or a6.Health
<=0 or a6.Sit or a6.PlatformStand then return a_()end if aV~=a5 or aX~=a6 then
a_()aX,aY=a6,a6.AutoRotate a6.AutoRotate=false aV,aW=a5,a5.Position aZ.
FilterDescendantsInstances={a3}elseif(a5.Position-aW).Magnitude>10 then aW=a5.
Position end O.flying=true local a7=a4.CFrame.Rotation local a8=Vector3.zero if
not d:GetFocusedTextBox()and not aU.MenuIsOpen then local a9=Enum.KeyCode a8=a4.
CFrame.LookVector*a0(a9.W,a9.S)+a4.CFrame.RightVector*a0(a9.D,a9.A)+Vector3.
yAxis*a0(a9.Space,a9.LeftControl)end if a8.Magnitude>0.001 then local a9=a8.Unit
*aS*math.min(a2,0.1)aZ.CollisionGroup=a5.CollisionGroup local ba=workspace:
Blockcast(a7+aW,a5.Size,a9,aZ)if ba then a9=a9.Unit*math.max(0,ba.Distance-0.08)
end aW+=a9 end a5.AssemblyLinearVelocity=Vector3.zero a5.AssemblyAngularVelocity
=Vector3.zero a5.CFrame=a7+aW end))end local function aR(aS,aT)O.releaseFlight()
if O.pvp then O.pvp.stop()end if N['Boss farm'].get()then N['Boss farm'].set(
false)end if N['Auto play mission'].get()then N['Auto play mission'].set(false)
end local aU=N['Enable farm']if aU and aU.get()then aU.set(false)end aN=nil aG()
av()if not as then aS.CFrame=aT return end local aV=e:Create(aS,TweenInfo.new(at
,Enum.EasingStyle[aw],Enum.EasingDirection.InOut),{CFrame=aT})au=aV aV.Completed
:Once(function()if au==aV then au=nil end end)aV:Play()end local function aS(aT,
aU)local aV={}local function aW()if not isfolder(am)then makefolder(am)end local
aX={}for aY,aZ in ipairs(listfiles(am))do local a_=aZ:gsub('\\','/'):match(
'([^/]+)$')a_=a_ and a_:match('^'..aT..'_(.+)%.json$')if ao(a_)then aV[a_:lower(
)]=true table.insert(aX,a_)end end table.sort(aX,function(aY,aZ)return aY:lower(
)<aZ:lower()end)local aY=0 for aZ,a_ in ipairs(aX)do local a0=pcall(function()
aU(a_,al:JSONDecode(readfile(am..'/'..aT..'_'..a_..'.json')))end)if not a0 then
aY+=1 end end return aY end local function aX(aY,aZ)if not ao(aY)then return
false,'Use 1-20 letters, digits, spaces, - or _.'end local a_=am..'/'..aT..'_'..
aY..'.json'if aV[aY:lower()]or isfile(a_)then return false,
'That name is already saved.'end an(a_,al:JSONEncode(aZ))aV[aY:lower()]=true aU(
aY,aZ)return true,'Saved '..aY end return aW,aX end local function aT(aU,aV,aW,
aX,aY,aZ)M(aU,aV,function()local a_=aW.Text:match('^%s*(.-)%s*$')local a0,a1=aZ(
)if not a0 then aX.Text=a1 return end local a2,a3,a4=pcall(aY,a_,a0)aX.Text=a2
and a4 or'Could not save. Check storage.'if a2 and a3 then aW.Text=''end end)end
do local aU=K(ag,1,'Find destination')aU.Parent.LayoutOrder=-1 local aV=P(aU,
'Search names or aliases')local aW=L(aU,'')local aX=K(ag,2,
'Save custom location')local aY=P(aX,'Location name')local aZ=L(aX,
'Saves your position and facing.')local a_,a0={},{}local function a1(a2,a3)local
a4=K(ag,a2,a3)a0[a4]=a3 return a4 end local a2=a1(1,'Villages')local a3=a1(1,
'Shops')local a4=a1(2,'Custom')local a5=L(a4,'No saved locations yet.')local a6=
a1(2,'Landmarks')local a7=a1(1,'Bosses')local a8=a1(1,'Raids')local a9={[
'Jujutsu High']='jjh academy campus',['Kuchiba Village']='town',[
'The Abandoned High School']='ahs school',['The Barrier Shrine']='barrier altar'
,['The old hospital']='clinic',['Weapons']='sword blacksmith armory',['Tailor']=
'clothing outfits',['Teahouse']='tea house cafe',['Bathhouse']=
'bath house onsen',['Cursed Warehouse Raid']='cwr warehouse',['Ton Room Raid']=
'trr'}local function ba()if not o.Parent or not aV.Parent then return end local
bb=aV.Text:lower():match('^%s*(.-)%s*$')local bc,bd={},0 for be,bf in ipairs(a_)
do local bg=bf.key:find(bb,1,true)~=nil bf.button.Visible=bg if bg then bc[bf.
panel]=true bd+=1 end end for be in pairs(a0)do if be.Parent then be.Parent.
Visible=bb==''or bc[be]==true end end aW.Text=bd==0 and
'No matching destinations'or(bd..' destinations')end local function bb(bc,bd,be)
if bc==a7 and a7 then ap[bd]=be table.insert(aq,bd)end local bf=M(bc,bd,function
(bf)local bg=aj.Character local bh=bg and bg:FindFirstChild('HumanoidRootPart')
if bh and bh:IsA('BasePart')then aR(bh,be)else bf.Text='Character not ready'task
.delay(1.5,function()if bf.Parent then bf.Text=c(bd)end end)end end)local bg=bc
~=a4 and a9[bd]or''table.insert(a_,{panel=bc,button=bf,key=(a0[bc]..' '..bd..' '
..bg):lower()})end bb(a2,'Jujutsu High',CFrame.new(-1192.04456,63.4999962,
659.049683,0.0144624235,-6.17915532e-8,0.999895394,-9.92701246e-8,1,
6.32338555e-8,-0.999895394,-1.0017425500000001e-7,0.0144624235))bb(a2,
'Kuchiba Village',CFrame.new(-2938.93994,27.2370033,124.334785,0.0133950021,-
1.82386461e-8,0.999910295,-8.07023639e-8,1,1.93213889e-8,-0.999910295,-
8.09539387e-8,0.0133950021))bb(a6,'The Old Temple',CFrame.new(170.757355,
27.1999989,-322.918365,0.824204445,-9.29424289e-8,0.566292346,
2.9874620100000002e-8,1,1.20643762e-7,-0.566292346,-8.2517353e-8,0.824204445))
bb(a6,'The Abandoned Hamlet',CFrame.new(-685.950256,27.1999989,-683.546509,-
0.269875199,-1.67677561e-9,0.962895334,-1.34134783e-8,1,-2.01806927e-9,-
0.962895334,-1.34604026e-8,-0.269875199))bb(a6,'The Valley',CFrame.new(-
2144.87329,26.9999981,54.107193,0.119580187,-5.85637245e-8,-0.992824554,
3.5247030199999996e-8,1,-5.47416761e-8,0.992824554,-2.8448099e-8,0.119580187))
bb(a6,'The Cedor Deep',CFrame.new(-1500.36865,27.0859795,-274.010101,-
0.978823543,-5.28350741e-9,0.204705894,-2.9641067399999996e-10,1,2.43929161e-8,-
0.204705894,2.38156836e-8,-0.978823543))bb(a6,'The Old Manor',CFrame.new(-
1694.59106,24.1999989,-226.661636,-0.875216305,1.0921516500000001e-7,0.483731776
,1.07768393e-7,1,-3.0790854299999997e-8,-0.483731776,2.5182339799999998e-8,-
0.875216305))bb(a6,'The Barrier Shrine',CFrame.new(-2107.72607,39.1999893,-
271.146088,0.449171007,-2.72193041e-8,-0.89344579,-6.772865649999999e-8,1,-
6.45154472e-8,0.89344579,8.94903565e-8,0.449171007))bb(a2,'Kogenuma',CFrame.new(
123.771065,3.19999981,1228.70813,0.996277273,-4.2725361e-9,-0.086206913,
1.5010811499999999e-9,1,-3.2213691300000002e-8,0.086206913,3.19643654e-8,
0.996277273))bb(a6,'The old hospital',CFrame.new(-335.454651,39.8999977,
293.804169,-0.0907390937,1.2157555e-8,0.995874703,-7.65829782e-8,1,-
1.91857712e-8,-0.995874703,-7.80079503e-8,-0.0907390937))bb(a3,'Weapons',CFrame.
new(-1434.9209,64.9244156,818.372681,-0.988352537,-1.38550273e-8,-0.152181685,-
1.5975910400000002e-8,1,1.2713782e-8,0.152181685,1.49969388e-8,-0.988352537))bb(
a3,'Tailor',CFrame.new(249.545044,3.24500895,1195.69104,0.031042669,
3.32774484e-8,-0.999518037,-3.45271506e-10,1,3.3282770299999997e-8,0.999518037,-
6.8808092599999995e-10,0.031042669))bb(a3,'Teahouse',CFrame.new(36.1666222,
3.64804411,1250.46191,-0.999868631,-3.12676929e-9,0.0162103139,-
2.8583964099999997e-9,1,1.6578866300000001e-8,-0.0162103139,1.65303522e-8,-
0.999868631))bb(a3,'Bathhouse',CFrame.new(94.3549271,5.00599957,798.869507,
0.0160594936,1.06372461e-7,0.999871016,-2.61066391e-9,1,-1.0634425299999999e-7,-
0.999871016,-9.02492248e-10,0.0160594936))bb(a7,'Toji',CFrame.new(-607.865234,
3.46990085,-138.348831,-0.150966778,9.87517552e-8,-0.988538861,-4.45621957e-8,1,
1.06702096e-7,0.988538861,6.015993389999999e-8,-0.150966778))bb(a7,'Maki',CFrame
.new(-1556.07092,27.0499992,-204.477188,0.299075216,4.25159321e-8,0.954229534,-
4.09266891e-11,1,-4.45424213e-8,-0.954229534,1.32824809e-8,0.299075216))bb(a8,
'Cursed Warehouse Raid',CFrame.new(-1715.55444,75.9420013,606.53241,-0.135316461
,2.26333423e-8,0.990802407,-3.03201331e-9,1,-2.32575363e-8,-0.990802407,-
6.15125373e-9,-0.135316461))bb(a6,'The Abandoned High School',CFrame.new(
1039.83008,3.5250001,-68.1939545,0.914564788,7.462443110000001e-8,-0.404439449,-
6.860401669999999e-8,1,2.93779827e-8,0.404439449,8.78102924e-10,0.914564788))bb(
a6,'The zenin estate',CFrame.new(948.691833,105.149994,-664.838074,0.0564825498,
6.70303137e-8,-0.998403609,1.65642522e-9,1,6.72311984e-8,0.998403609,-
5.45117063e-9,0.0564825498))bb(a7,'Hanami',CFrame.new(-2855.77588,26.9999981,
527.833862,-0.999996185,-5.86358659e-8,-0.00276407134,-5.88125033e-8,1,
6.38240962e-8,0.00276407134,6.39864126e-8,-0.999996185))bb(a7,'Naoya',CFrame.
lookAt(Vector3.new(1134,117.3,-664),Vector3.new(1138,117.3,-664)))bb(a8,
'Ton Room Raid',CFrame.new(850.554565,99.1499786,-676.187378,0.93530339,
6.67299247e-8,0.353846848,-6.00460268e-8,1,-2.98679268e-8,-0.353846848,
6.68847466e-9,0.93530339))local bc,bd=aS('location',function(bc,bd)assert(bd.
version==1 and type(bd.frame)=='table'and#bd.frame==12)for be,bf in ipairs(bd.
frame)do assert(type(bf)=='number'and math.abs(bf)<math.huge)end local be=CFrame
.new(table.unpack(bd.frame))assert(be.Y>workspace.FallenPartsDestroyHeight)bb(a4
,bc,be)a5.Visible=false ba()end)aT(aX,'Save current location',aY,aZ,bd,function(
)local be=aj.Character local bf=be and be:FindFirstChild('HumanoidRootPart')if
not bf or not bf:IsA('BasePart')then return nil,'Character not ready'end if aD
or au or O.farmTarget then return nil,'Stop movement before saving.'end if bf.
Position.Y<=workspace.FallenPartsDestroyHeight then return nil,
'Below map bounds.'end aV.Text=''return{version=1,frame={bf.CFrame:
GetComponents()}}end)local be,bf=pcall(bc)if not be then aZ.Text=
'Location storage unavailable.'elseif bf>0 then aZ.Text='Skipped '..bf..
' invalid saves.'end aV:GetPropertyChangedSignal('Text'):Connect(ba)ba()end
local aU,aV=true,80 local aW=K(af,1,'Visual targets')local aX={Players=true,[
'Quest NPCs']=false,Entities=false}for aY,aZ in ipairs({'Players','Quest NPCs',
'Entities'})do R(aW,aZ,aX[aZ],function(a_)aX[aZ]=a_ end)end local aY=K(af,1,
'Visibility')local aZ=5000 local a_={}do local a0,a1=aa(aW,'Category ranges')for
a2,a3 in ipairs({'Players','Quest NPCs','Entities','Bosses'})do a_[a3]=aZ S(a1,
a3..' range',0,aZ,aZ,function(a4)a_[a3]=a4 end,nil,nil,function(a4)return a4==aZ
and'All'or a4..' st'end)end local a2=K(af,2,'Farm target')R(a2,'Target badge',
false,function(a3)O.badge=a3 end)R(a2,'Directional marker',false,function(a3)O.
marker=a3 end)end local function a0(a1,a2)local a3=a_[a1]return a3==aZ or a2<=a3
end local function a1(a2,a3,a4)k[a3]=a4 R(a2,a3,false,function(a5)ak[a3]=a5 end)
ac(a2,a3)end a1(aY,'Box',k.Secondary)a1(aY,'3D box',h(116,191,255))a1(aY,
'Highlight',h(181,144,255))a1(aY,'Skeleton',l)a1(aY,'Tracers',h(255,198,108))
local a2=K(af,1,'Player details')a1(a2,'Name',l)a1(a2,'Distance',h(160,205,255))
a1(a2,'Health bar',h(119,225,150))a1(a2,'Health %',l)local a3=K(af,2,
'R6 preview')local a4=K(af,2,'Calamity')a1(a4,'Permadeath indicator',h(255,98,98
))local a5=n('ViewportFrame',a3,{Size=i(242,288),BackgroundColor3=h(23,24,30),
BorderSizePixel=0,Ambient=h(153,160,178),LightColor=h(255,244,225),
LightDirection=Vector3.new(-1,-1,-1)})local a6=n('Camera',a5,{CFrame=CFrame.new(
0,0,10),FieldOfView=44})a5.CurrentCamera=a6 local a7=n('Model',a5,{Name='R6'})
local a8,a9,ba=h(255,208,132),h(62,121,193),h(83,150,98)local bb={}local 
function bc(bd,be,bf,bg,bh,bi)local bj=n('Part',a7,{Name=bd,Anchored=true,Size=
Vector3.new(bg,bh,1),CFrame=CFrame.new(be,bf,0),Color=bi,Material=Enum.Material.
SmoothPlastic,TopSurface=Enum.SurfaceType.Smooth,BottomSurface=Enum.SurfaceType.
Smooth})bb[bj]=bi return bj end local bd=bc('Torso',0,0.5,2,2,a9)local be=bc(
'Head',0,2,2,1,a8)n('SpecialMesh',be,{MeshType=Enum.MeshType.Head,Scale=Vector3.
new(1.25,1.25,1.25)})n('Decal',be,{Face=Enum.NormalId.Front,Texture=
'rbxasset://textures/face.png'})for bf,bg in ipairs({'Left','Right'})do local bh
=bf==1 and-1 or 1 bc(bg..' Arm',bh*1.5,0.5,1,2,a8)bc(bg..' Leg',bh*0.5,-1.5,1,2,
ba)end a7.WorldPivot=CFrame.identity S(a3,'Sample health',0,100,aV,function(bf)
aV=bf end,'%')R(a3,'Auto rotate',aU,function(bf)aU=bf end)local bf=t(o,j(1,0,1,0
))x.ZIndex=2 do local bg=t(bf,i(22,22))bg.Name='FarmMarker'bg.AnchorPoint=
Vector2.new(0.5,0.5)bg.ZIndex=5 bg.Visible=false local bh=t(bg,i(13,13),i(11,11)
,m)bh.AnchorPoint=Vector2.new(0.5,0.5)bh.Rotation=45 local bi=n('UIStroke',bh,{
Thickness=2})local bj=t(bg,i(22,22))local bk={}for bl,bm in ipairs({-1,1})do
local bn=t(bj,i(16,4),i(11,11+bm*5),l)bn.AnchorPoint=Vector2.new(0.5,0.5)bn.
Rotation=-bm*40 n('UIStroke',bn,{Color=m,Thickness=1})table.insert(bk,bn)end
local bl=u(bg,'',i(98,18),i(-38,24))bl.TextSize=14 bl.TextStrokeTransparency=0
r(function()bi.Color=k.Secondary for bm,bn in ipairs(bk)do bn.BackgroundColor3=k
.Secondary end end)function O.drawMarker(bm,bn)bg.Visible=false local bo=O.
farmTarget if not bm or not bn or not bo or not(O.badge or O.marker)then return
end local bp=bo:FindFirstChild('HumanoidRootPart')if not bp or not bp:IsA(
'BasePart')then return end local bq=(bp.Position-bn.Position).Magnitude if not
a0(bo:GetAttribute('Boss')and'Bosses'or'Entities',bq)then return end local br=o.
AbsoluteSize if br.X<120 or br.Y<100 then return end local bs,bt=bm:
WorldToScreenPoint(bp.Position)bh.Visible=bt bj.Visible=not bt bl.Visible=not bt
if bt then if not O.badge then return end local bu=bm:WorldToScreenPoint(bp.
Position+Vector3.yAxis*3)local bv=bu.Z>0 and math.min(bu.Y,bs.Y)or bs.Y bg.
Position=i(math.clamp(bs.X,14,br.X-14),math.clamp(bv-30,14,br.Y-14))else if not
O.marker then return end local bu=bm.CFrame:PointToObjectSpace(bp.Position)local
bv=Vector2.new(bu.X,-bu.Y)if bv.Magnitude<0.001 then bv=Vector2.new(0,1)end
local bw=br*0.5 local bx=math.max(math.abs(bv.X)/(bw.X-53),math.abs(bv.Y)/(bw.Y-
36))local by=bw+bv/bx bg.Position=i(by.X,by.Y)bj.Rotation=math.deg(math.atan2(bv
.Y,bv.X))bl.Text=math.round(bq)..' st'end bg.Visible=true end end local function 
bg(bh)local bi=t(bh,j(1,0,1,0))local bj=t(bi,i(0,0))local bk=n('UIStroke',bj,{
Thickness=1})local bl=t(bi,i(5,0),nil,m)local bm=t(bl,i(3,0),nil,l)bm.
AnchorPoint=Vector2.new(0,1)local bn={group=bi,box=bj,border=bk,bar=bl,meter=bm,
lines={}}for bo,bp in ipairs({'Name','Distance','Health %',
'Permadeath indicator'})do local bq=n('TextLabel',bi,{BackgroundTransparency=1,
TextStrokeTransparency=0.4,TextTruncate=Enum.TextTruncate.AtEnd})bq.TextSize=14
bq.ZIndex=3 bn[bp]=bq end return bn end local function bh(bi,bj,bk,bl)if not bj
or not bk then return end bi.count+=1 local bm=bi.lines[bi.count]if not bm then
bm=t(bi.group,i(0,1),nil,bl)bm.AnchorPoint=Vector2.new(0.5,0.5)bi.lines[bi.count
]=bm end local bn=bk-bj local bo=(bj+bk)*0.5 bm.Visible=true bm.Position=i(bo.X,
bo.Y)bm.Size=i(bn.Magnitude+1,1.4)bm.Rotation=math.deg(math.atan2(bn.Y,bn.X))bm.
BackgroundColor3=bl end local bi={{1,2},{2,4},{4,3},{3,1},{5,6},{6,8},{8,7},{7,5
},{1,5},{2,6},{3,7},{4,8}}local function bj(bk,bl,bm)local function bn(bo,bp)
local bq=bl:FindFirstChild(bo)if bq and bq:IsA('BasePart')then return bm(bq.
CFrame*Vector3.new(0,bq.Size.Y*(bp or 0),0))end end local function bo(bp,bq)bh(
bk,bp,bq,k.Skeleton)end local bp=bl:FindFirstChild('Torso')local bq=bn(bp and
'Torso'or'UpperTorso',0.34)local br=bn(bp and'Torso'or'LowerTorso',-0.4)bo(bn(
'Head'),bq)bo(bq,br)for bs,bt in ipairs({'Left','Right'})do for bu,bv in ipairs(
{'Arm','Leg'})do local bw=bv=='Arm'and bq or br if bp then local bx=bt..' '..bv
local by=bn(bx,0.36)bo(bw,by)bo(by,bn(bx,-0.45))else local bx=bn(bt..'Upper'..bv
,0.4)local by=bn(bt..'Lower'..bv,0.45)bo(bw,bx)bo(bx,by)bo(by,bn(bt..(bv=='Arm'
and'Hand'or'Foot')))end end end end local function bk(bl,bm,bn,bo,bp,bq,br,bs,bt
,bu)local bv={}local bw,bx,by,bz=math.huge,math.huge,-math.huge,-math.huge for
bA=0,7 do local bB=bp(bn*(bo*Vector3.new(bA%2-0.5,math.floor(bA/2)%2-0.5,math.
floor(bA/4)-0.5)))if not bB then bl.group.Visible=false return end bv[bA+1]=bB
bw,bx,by,bz=math.min(bw,bB.X),math.min(bx,bB.Y),math.max(by,bB.X),math.max(bz,bB
.Y)end bl.group.Visible=true bl.count=0 local bA=(bw+by)/2 if ak['3D box']then
for bB,bC in ipairs(bi)do bh(bl,bv[bC[1] ],bv[bC[2] ],k['3D box'])end end if ak.
Skeleton then bj(bl,bm,bp)end local bB=math.round(9+7/(1+bs/85))local bC=math.
max(2,math.round(bB*0.32))local bD=bB+4 local bE=bu~=nil and bu~='infinite'and
ak['Permadeath indicator']==true if ak.Tracers then bh(bl,Vector2.new(bq.X/2,bq.
Y),Vector2.new(bA,bz+(((bt and ak['Health %'])or bE)and bD+bC or 0)),k.Tracers)
end for bF=bl.count+1,#bl.lines do bl.lines[bF].Visible=false end bl.box.Visible
=ak.Box==true bl.box.Position=i(bw,bx)bl.box.Size=i(by-bw,bz-bx)bl.border.Color=
k.Box bl.bar.Visible=bt~=nil and ak['Health bar']==true bl.bar.Position=i(bw-8,
bx)bl.bar.Size=i(5,bz-bx)bl.meter.Position=j(0,1,1,-1)bl.meter.Size=i(3,math.
max(0,bz-bx-2)*(bt or 0))bl.meter.BackgroundColor3=k['Health bar']local function 
bF(bG,bH,bI)local bJ=bl[bG]bJ.Visible=bH~=nil and ak[bG]==true and(bG~=
'Permadeath indicator'or bE)if not bJ.Visible then return 0 end if bJ.Text~=bH
or bJ.Font~=k.Font or bJ.TextSize~=bB then bJ.Font=k.Font bJ.TextSize=bB bJ.Text
=bH local bK=game:GetService('TextService'):GetTextSize(bH,bB,k.Font,Vector2.
new(2000,100))bJ.Size=i(math.ceil(bK.X)+2,bD)end bJ.TextColor3=k[bG]bJ.Position=
i(bA-bJ.Size.X.Offset/2,bI)return bJ.Size.X.Offset end local bG=bx-bD-bC/2 local
bH=bF('Name',br,bG)local bI=bF('Distance',math.round(bs)..' st',bG)if bH>0 and
bI>0 then local bJ=bA-(bH+bC+bI)/2 bl.Name.Position=i(bJ,bG)bl.Distance.Position
=i(bJ+bH+bC,bG)end local bJ=bz+bC/2 local bK=bF('Health %',bt and math.round(bt*
100)..'%',bJ)local bL=bF('Permadeath indicator','PERMADEATH',bJ)if bK>0 and bL>0
then local bM=bA-(bK+bC+bL)/2 bl['Health %'].Position=i(bM,bJ)bl[
'Permadeath indicator'].Position=i(bM+bK+bC,bJ)end end local bl=bg(a5)local 
function bm(bn)local bo=144/math.tan(math.rad(22))/(10-bn.Z)return Vector2.new(
121+bn.X*bo,144-bn.Y*bo)end local bn={}local function bo(bp)local bq=bn[bp]if bq
then bq.group:Destroy()bq.glow:Destroy()bn[bp]=nil end end table.insert(F,_.
PlayerRemoving:Connect(bo))o.Destroying:Connect(function()for bp in pairs(bn)do
bo(bp)end end)local function bp(bq,br)local bs=bq.Character if not bs or not bs:
IsDescendantOf(workspace)then bs=(br and br:FindFirstChild(bq.Name))or workspace
:FindFirstChild(bq.Name)end if not bs or bs==aj.Character or not bs:IsA('Model')
then return end local bt=bs:FindFirstChild('HumanoidRootPart')or bs:
FindFirstChild('Torso')or bs:FindFirstChild('UpperTorso')if bt and bt:IsA(
'BasePart')then return bs,bt end end local function bq()local br=workspace:
FindFirstChild('World')return br and br:FindFirstChild('Entities')end local 
function br(bs,bt)if not bs:IsA('Model')or bs==aj.Character or _:FindFirstChild(
bs.Name)or _:GetPlayerFromCharacter(bs)then return end local bu=bs:
FindFirstChildOfClass('Humanoid')if bu and bu.Health<=0 then return end local bv
=bs:FindFirstChild('HumanoidRootPart')if bt then local bw=bs:GetAttribute(
'Faction')if not bu or bs:GetAttribute('TrainingDummy')or bs:GetAttribute(
'StoryPerson')or bw=='Dummy'or bw=='Civilian'then return end else bv=bv or bs.
PrimaryPart or bs:FindFirstChild('Torso')end if bv and bv:IsA('BasePart')then
return bv,bu end end local bs={'Boss','CurseUserName','KaisenName','NPCName',
'DisplayName','EntityName','EnemyName','MobName','Name','StoryPerson'}local 
function bt(bu,bv)for bw,bx in ipairs(bs)do local by=bu:GetAttribute(bx)if type(
by)=='string'and by:match('%S')then return by end end if bv and bv.DisplayName~=
''and bv.DisplayName~=bu.Name then return bv.DisplayName end if bu.Name:match(
'^%x+%-%x+%-%x+%-%x+%-%x+$')then return'Entity'end return bu.Name end do local
bu=game:GetService('GuiService')local bv=game:GetService('RunService')local bw=7
local bx=bw local function by(bz)local bA=bz.LookVector*Vector3.new(1,0,1)if bA.
Magnitude<0.001 then bA=Vector3.yAxis:Cross(bz.RightVector)end return CFrame.
lookAlong(bz.Position-Vector3.yAxis*bx,Vector3.yAxis,-bA.Unit)end local bz=0.12
local bA=0.35 local bB=1 local bC=0.5 local bD=0x5a local bE=0x52 local bF=1
local function bG(bH)if type(isrbxactive)~='function'or not isrbxactive()then
return'Focus Roblox'end if bu.MenuIsOpen or d:GetFocusedTextBox()then return
'Menu or typing'end if aj.GameplayPaused then return'Loading area'end if bH then
if d:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)then return
'Mouse held'end local bI,bJ=d:GetMouseLocation(),workspace.CurrentCamera if not
bJ or bI.X<0 or bI.Y<bu:GetGuiInset().Y or bI.X>=bJ.ViewportSize.X or bI.Y>=bJ.
ViewportSize.Y then return'Move cursor into game'end for bK,bL in ipairs(f:
GetGuiObjectsAtPosition(bI.X,bI.Y))do if bL:IsA('GuiButton')or bL:IsA('TextBox')
or bL:IsA('ScrollingFrame')or bL==x or bL:IsDescendantOf(x)then return
'Move cursor off UI'end end end end local function bH(bI,bJ)local bK=bG(bI)if bK
then return bK end if bI then if type(mouse1click)~='function'or not pcall(
mouse1click)then return'M1 unavailable'end elseif type(keytap)~='function'or not
pcall(keytap,bJ)then return bJ==0x42 and'B unavailable'or bJ==0x45 and
'E unavailable'or bJ==bE and'R unavailable'or'Z unavailable'end end local 
function bI(bJ)if not bJ then return nil end local bK=bJ:GetAttribute('Weapon')
if bK=='Fist'or bK=='Fists'then return bJ:GetAttribute('HasWeapon')==true end
local bL=bJ:FindFirstChild('Hilts')local bM=bJ:FindFirstChild('Torso')for bN,bO
in ipairs(bJ:GetChildren())do if bO.Name=='Weapon'and bO:IsA('Model')then local
bP=bO:FindFirstChild('Prop')if bP and bP:IsA('Weld')and bP.Part0 then if bL and
bP.Part0.Parent==bL then return true end if bM and bP.Part0==bM then return
false end end end end return nil end local bJ=K(ah,1,'NPC farm')local bK=K(ah,2,
'Farm settings')local bL,bM,bN=aa(bJ,'Select NPC')local bO=L(bJ,'No selection')
local bP='All farms'local bQ={}local bR={'Depth','When knocked',
'Return after death','Auto equip weapon','Auto M1','Auto Crit','Use skills'}
local bS=false local function bT(bU)local bV={skills=table.clone(bU.skills or{})
,follow=bU.follow==true}for bW,bX in ipairs(bR)do bV[bX]=bU[bX]end return bV end
ab(bK,'Scope',{'All farms','NPC farm','Boss farm','Mission farm'},bP,function(bU
)bP=bU if not Q then O.paintFarm()end end)local bU=L(bK,'Weapon unknown')local
bV=L(bK,'Idle')local bW=false local bX=false local bY=false local bZ=K(ah,1,
'Auto Mission (Jujutsu Sorcerers Only)')local b_={enabled=false,explore=true,
visits={},nextRead=0,nextMove=0}local b0 function b_.normalize(b1)return(b1:
gsub('<.->',''):gsub('\u{2019}',"'"):gsub('%s+',' '):match('^%s*(.-)%s*$')):
lower()end function b_.parse(b1)local b2,b3,b4,b5 for b6,b7 in ipairs(b1)do
local b8=b_.normalize(b7)if b8=='the undercity'then b2=true end if b8==
'find the curse user'then b3=true end if b8=="don't hurt the civilians"then b4=
true end local b9=b8:match('^put down (.+)$')if b9 then if b5 and b5~=b9 then
return end b5=b9 end end if not b2 or not b4 then return end if b5 then return
'hunt',b5 end if b3 then return'search'end end function b_.lakeDestination()
local b1=workspace:FindFirstChild('Locations')local b2=b1 and b1:FindFirstChild(
'Tundra')local b3=b2 and b2:FindFirstChild('MissionKit')local b4=b3 and b3:
FindFirstChild('Areas')local b5=b4 and b4:FindFirstChild('Lake')local b6=b3 and
b3:FindFirstChild('Zones')local b7=b6 and b6:FindFirstChild('TheFrozenLake')
local b8=b5 and b5.Position or Vector3.new(6370,415,265)if b7 and not b5 then
local b9=b7.CFrame:PointToObjectSpace(b8)if math.abs(b9.X)>b7.Size.X/2 or math.
abs(b9.Z)>b7.Size.Z/2 then b8=b7.Position end end local b9=RaycastParams.new()b9
.RespectCanCollide=true b9.FilterDescendantsInstances={workspace:FindFirstChild(
'World'),b3,aj.Character}local ca=workspace:Raycast(b8+Vector3.yAxis*90,-Vector3
.yAxis*300,b9)if ca and ca.Normal.Y>0.6 then return ca.Position end return
Vector3.new(6420,387.64,120)end function b_.tundraSpots(b1,b2,b3,b4)local b5=
workspace:FindFirstChild('Locations')local b6=b5 and b5:FindFirstChild('Tundra')
local b7=b6 and b6:FindFirstChild('MissionKit')local b8=b7 and b7:
FindFirstChild('Areas')local b9=b7 and b7:FindFirstChild(b4 and'BossSpots'or
'Spots')local ca,cb,cc={},{},{}if(not b8 or not b9)and b3~=2 then return ca end
local function cd(ce)return b_.normalize(ce):gsub('[%.!]+$','')end for ce,cf in
ipairs(b1:GetChildren())do local cg=cf:FindFirstChild('Text')if cf:IsA('Frame')
and cf.Visible and cg and cg:IsA('TextLabel')and cg.Visible then local ch=cd(cg.
Text):match('^exorcise the curse out by (.+)$')if ch then cb[ch]=true end end
end for ce,cf in ipairs(b2:GetChildren())do local cg=cf:FindFirstChild('Under')
if cf.Name=='Pin'and cf:IsA('GuiObject')and cf.Visible and cg and cg:IsA(
'TextLabel')then cc[cd(cg.Text)]=true end end for ce,cf in ipairs(b8 and b9 and
b9:GetChildren()or{})do local cg=b8:FindFirstChild(tostring(cf:GetAttribute(
'Area')))if cg and cf:IsA('BasePart')and tonumber(cf:GetAttribute('Zone'))==b3
then local ch=cg:GetAttribute('Name')or cg.Name local ci=cd(ch)if b4 or cb[ci]or
cc[ci]then ca[cf.Name]={pos=cf.Position,label=ch,pinned=cc[ci]==true}end end end
if not b4 and b3==2 and(cb['the frozen lake']or cc['the frozen lake'])then local
ce=false for cf,cg in pairs(ca)do if cd(cg.label)=='the frozen lake'then ce=true
end end if not ce then ca.Spot10={pos=Vector3.new(6420,390.14,120),label=
'the frozen lake',pinned=cc['the frozen lake']}end end return ca end function b_
.visitCamp(b1,b2)local b3=b_.points or{}local b4=b3[b_.spot]if b_.lastVisit and
b2-b_.lastVisit>1 then b_.arrived=nil end b_.lastVisit=b2 if(not b_.travelOnly
or b_.phase=='objective')and b4 and b_.arrived and b2-b_.arrived>=15 then b_.
checked[b_.spot]=b2 b4=nil end if not b4 then b_.spot,b_.arrived=nil,nil local
b5=math.huge for b6,b7 in pairs(b3)do local b8=b_.checked[b6]local b9=b8 and(
100000+b8)or((b7.pinned and 0 or 10000)+(b7.pos-b1.Position).Magnitude)if b9<b5
then b5,b_.spot,b4=b9,b6,b7 end end end if not b4 then b0.Text=b_.phase==
'pursuit'and'Waiting for curse user marker'or'Waiting for objective or curse'
return end local b5=b4.pos+Vector3.yAxis*3 if(b1.Position-b5).Magnitude>9 then
b_.arrived=nil if b2>=(b_.nextTravel or 0)then b_.nextTravel=b2+1.5 b1.
AssemblyLinearVelocity=Vector3.zero b1.CFrame=CFrame.new(b5)*b1.CFrame.Rotation
end b0.Text='Traveling to '..b4.label return end b_.arrived=b_.arrived or b2 if
b_.travelOnly then b0.Text=b4.label..' / waiting for next objective'return end
b0.Text=b4.label..' / waiting '..math.ceil(15-(b2-b_.arrived))..' s'end b_.
forestSpots={['the dry ravine']=Vector3.new(660,235.22,6560),['the deep hollow']
=Vector3.new(710,256.17,6900),['the foot of the cliff']=Vector3.new(-115,270.91,
6455),['the sunken court']=Vector3.new(35,269.61,6495),['the north gorge']=
Vector3.new(120,268.89,6160),['the broken arcade']=Vector3.new(-590,444.68,6270)
,['the colonnade']=Vector3.new(-510,442.47,6500),['the standing stones']=Vector3
.new(-690,442.48,6670),["the terrace's edge"]=Vector3.new(-390,441.7,6710)}
function b_.crownTarget(b1,b2)if not b1 or not b1.Enabled then return end local
b3=tostring(b1:GetAttribute('Shown')or'')local b4=(','..b3):find(',boss:%d+:')~=
nil if not b4 or(not b2 and b3:find(',',1,true))then return end local b5=not b3:
find(',',1,true)local b6 for b7,b8 in ipairs(b1:GetChildren())do if b8.Name~=
'Pin'or not b8:IsA('GuiObject')or not b8.Visible then continue end local b9=b8:
FindFirstChild('Under')local ca=b8:FindFirstChild('Icon',true)local cb=ca and(ca
:IsA('ImageLabel')or ca:IsA('ImageButton'))and ca.Image==
'rbxassetid://93830898841247'if not(cb or(b5 and not ca))or not b9 or not b9:
IsA('TextLabel')then continue end local cc=b_.normalize(b9.Text)if cc==''or cc:
match('%.%.+$')or(b2 and cc~=b2)then continue end if b6 and b6~=cc then return
end b6=cc end return b6 end function b_.pursuitPoints(b1,b2,b3)local b4=
workspace:FindFirstChild('Locations')local b5=b3=='esc_forest'or b3=='cu_forest'
or b3=='forest'b_.pursuitJob=b3 local b6=b4 and b4:FindFirstChild(b5 and'Forest'
or b3=='cu_gymnasium'and'Gymnasium'or'Hospital')local b7=b6 and b6:
FindFirstChild('MissionKit')local b8=b7 and b7:FindFirstChild('Areas')local b9=
b3=='forest'and b1:GetAttribute('Phase')=='boss'local ca=b7 and b7:
FindFirstChild(b9 and'BossSpots'or'Spots')b_.pursuitZones=b7 and b7:
FindFirstChild('Zones')local cb,cc={},{}if not b8 then return cb end for cd,ce
in ipairs(b1:GetChildren())do local cf=ce:FindFirstChild('Under')if ce.Name==
'Pin'and ce:IsA('GuiObject')and ce.Visible and cf and cf:IsA('TextLabel')then cc
[b_.normalize(cf.Text)]=true end end local cd=b2:FindFirstChild('Sub',true)local
ce=cd and cd:IsA('TextLabel')and b_.normalize(cd.Text):gsub('%s','')or''if b3==
'forest'then local cf={}for cg,ch in ipairs(b2:GetChildren())do local ci=ch:
FindFirstChild('Text')if ch:IsA('Frame')and ch.Visible and ci and ci:IsA(
'TextLabel')and ci.Visible then local cj=b_.normalize(ci.Text):match(
'^exorcise the curse out by (.+)$')if cj then cf[cj]=true end end end if next(cf
)then local cg={}for ch in pairs(cf)do if cc[ch]then cg[ch]=true end end cc=
next(cg)and cg or cf end end local function cf(cg)local ch=cg:gsub('%s','')
return cc[cg]or((not b5 or not next(cc))and(ce=='movementaround'..ch or ce==
'lastseen:'..ch))end for cg,ch in ipairs(b8:GetChildren())do local ci=ch:
GetAttribute('Name')if ch:IsA('BasePart')and type(ci)=='string'then local cj=b_.
normalize(ci)if cf(cj)then local ck=false for cl,cm in ipairs(ca and ca:
GetChildren()or{})do if cm:IsA('BasePart')and cm:GetAttribute('Area')==(ch:
GetAttribute('Id')or ch.Name)then cb[cm]={pos=cm.Position,label=ci,pinned=cc[cj]
}ck=true end end if not ck and b5 then local cl=RaycastParams.new()cl.
RespectCanCollide=true cl.FilterDescendantsInstances={b7,workspace:
FindFirstChild('World'),aj.Character}local cm=workspace:Raycast(ch.Position+
Vector3.yAxis*65,-Vector3.yAxis*220,cl)if cm and cm.Normal.Y>0.6 then cb[ch]={
pos=cm.Position,label=ci,pinned=cc[cj]}end elseif not ck then cb[ch]={pos=ch.
Position-Vector3.yAxis*3,label=ci,pinned=cc[cj]}end end end end if b5 and not
next(cb)then for cg,ch in pairs(b_.forestSpots)do if cf(cg)then cb[cg]={pos=ch,
label=cg,pinned=true}end end if not next(cb)and(next(cc)or ce~='')and os.clock()
>=(b_.nextForestStream or 0)then b_.nextForestStream=os.clock()+4 task.spawn(
function()pcall(function()aj:RequestStreamAroundAsync(Vector3.new(-250,300,6492)
,2)end)end)end end return cb end function b_.inPursuit(b1)local b2=b1:
GetAttribute('MissionTarget')local b3=aj:GetAttribute('MissionWith')or aj.UserId
if b2~=nil and tostring(b2)~=tostring(b3)and tostring(b2)~=tostring(aj.UserId)
then return false end local b4=b1:GetAttribute('Mission')local b5=b_.pursuitJob
and b_.pursuitJob:gsub('^cu_','')if b4 and b4~=b_.pursuitJob and b4~=b5 then
return false end if b5~='hospital'and b1:GetAttribute('Faction')=='CurseUser'and
not b2 and b4~=b_.pursuitJob then return false end if b2 or b4 then return true
end local b6=b1:FindFirstChild('HumanoidRootPart')if not b6 or not b6:IsA(
'BasePart')or not b_.pursuitZones then return false end for b7,b8 in ipairs(b_.
pursuitZones:GetChildren())do if b8:IsA('BasePart')then local b9=b8.CFrame:
PointToObjectSpace(b6.Position)local ca=b8.Size*0.5 if math.abs(b9.X)<=ca.X and
math.abs(b9.Y)<=ca.Y+2 and math.abs(b9.Z)<=ca.Z then return true end end end
return false end function b_.crowdCandidate(b1)if b1:GetAttribute('Civilian')or
b1:GetAttribute('CrowdFight')or b1:GetAttribute('CivilianName')or b1:
GetAttribute('StoryPerson')then return false end local b2=b1:GetAttribute(
'Faction')local b3=b1:GetAttribute('MissionCrowd')local b4=b1:GetAttribute(
'CurseUserSeed')if not b4 or(b3 and b3~=aj.UserId)then return false end if b2==
'CurseUser'then return b3==aj.UserId or(b1==b_.crowdTarget and b4==b_.crowdSeed)
end return not b2 and b3==aj.UserId and b1:GetAttribute('Disguised')==true end
function b_.readCrowd(b1)local b2=b1:GetAttribute('Job')=='crowd_apartment'local
b3=bq()local b4,b5,b6,b7=nil,0,Vector3.zero,0 for b8,b9 in ipairs(b3 and b3:
GetChildren()or{})do if b9:GetAttribute('CrowdFight')==aj.UserId then local ca=
b9:FindFirstChild('HumanoidRootPart')if ca then b6+=ca.Position b7+=1 end elseif
b_.crowdCandidate(b9)and br(b9,true)then b4,b5=b9,b5+1 end end b_.crowdTarget=b5
==1 and b4 or nil b_.crowdSeed=b_.crowdTarget and b4:GetAttribute(
'CurseUserSeed')b_.points,b_.travelOnly={},true if b5==0 then local b8 if b7>=4
then b8=b6/b7 else for b9,ca in ipairs(b1:GetChildren())do local cb=ca:
FindFirstChild('Under')if ca.Name=='Pin'and ca.Visible and cb and b_.normalize(
cb.Text)=='the crowd'then local cc=ca:FindFirstChild('Distance')local cd=cc and
tonumber((cc.Text:gsub(',',''):match('%d+')))local ce=workspace.CurrentCamera
local cf=aj.Character and aj.Character:FindFirstChild('HumanoidRootPart')if ce
and cd and os.clock()>=(b_.nextCrowdStream or 0)and tostring(b1:GetAttribute(
'Shown')):find('search:%d+:on')then b_.nextCrowdStream=os.clock()+3 local cg=ca.
AbsolutePosition local ch=ce:ViewportPointToRay(cg.X,cg.Y)task.spawn(function()
pcall(function()aj:RequestStreamAroundAsync(ch.Origin+ch.Direction*cd,2)end)end)
end local cg=Vector3.new(3862,5.74659,4019)if b2 then b8=Vector3.new(1580,51,-
5972)elseif cf and cd and math.abs((cf.Position-cg).Magnitude-cd)<12 then b8=cg
end break end end end if b8 then b_.points.Crowd={pos=b8,label='the crowd',
pinned=true}end end local b8=b2 and'Apartment Complex'or'Undercity'b_.summary=b8
..(b5>1 and' / ambiguous suspects'or b5==1 and' / curse user identified'or
' / locating curse user')return'crowd',nil,1 end function b_.objectivePoints(b1,
b2,b3,b4,b5)local b6,b7,b8={},{},{}local b9=workspace:FindFirstChild('Locations'
)if not b9 then return b6 end local function ca(cb)return(b_.normalize(cb):gsub(
'[%.!]+$',''))end for cb,cc in ipairs(b1:GetChildren())do local cd=cc:
FindFirstChild('Under')if cc.Name=='Pin'and cc:IsA('GuiObject')and cc.Visible
and cd and cd:IsA('TextLabel')then b7[ca(cd.Text)]=true end end for cb,cc in
ipairs(b2:GetChildren())do local cd,ce=cc:FindFirstChild('Text'),cc:
FindFirstChild('Count')if cc:IsA('Frame')and cc.Visible and cd and cd:IsA(
'TextLabel')and cd.Visible and cc.Name~='civilians'and cc.Name~='aware'and cc.
Name~='invader'then local cf=ce and ce:IsA('TextLabel')and ce.Visible and ce.
Text or''local cg,ch=cf:match('(%d+)%s*/%s*(%d+)')if not ch or tonumber(ch)==0
or tonumber(cg)<tonumber(ch)then table.insert(b8,ca(cd.Text))end end end local
cb=b3:gsub('^cu_',''):gsub('^crowd_',''):gsub('[^%w]','')local cc=({undercity=
'undergroundcity',boiler='boilerlevels'})[cb]or cb local cd=b5 for ce,cf in
ipairs(b9:GetChildren())do if cd then break end local cg=cf:FindFirstChild(
'MissionKit')if cg and(cf.Name:lower()==cc or ca(cg:GetAttribute('Region')or'')
==b4)then cd=cg break end end if not cd then return b6 end local ce=b1:
GetAttribute('Phase')=='onward'local cf=(tonumber(b1:GetAttribute('Stage'))or-2)
+1 local cg=cd:FindFirstChild(b1:GetAttribute('Phase')=='boss'and'BossSpots'or
'Spots')for ch,ci in ipairs({'Areas','Zones'})do local cj=cd:FindFirstChild(ci)
for ck,cl in ipairs(cj and cj:GetChildren()or{})do if not cl:IsA('BasePart')then
continue end local cm=ca(cl:GetAttribute('Name')or cl.Name)if#cm<3 then continue
end local cn=b7[cm]and b1.Enabled if ce and ci=='Zones'and tonumber(cl:
GetAttribute('Zone'))==cf then cn=true end for co,cp in ipairs(b8)do if cp==cm
or cp:sub(-#cm-1)==' '..cm then cn=true break end end if not cn then continue
end local co=false for cp,cq in ipairs(cg and cg:GetChildren()or{})do local cr=
cl:GetAttribute('Zone')local cs=ci=='Areas'and cq:GetAttribute('Area')==(cl:
GetAttribute('Id')or cl.Name)or ci=='Zones'and cr~=nil and cq:GetAttribute(
'Zone')==cr if cs and cq:IsA('BasePart')then b6[cq]={pos=cq.Position,label=cm,
pinned=b7[cm]}co=true end end if not co and(ci=='Areas'or ce)and os.clock()>=(b_
.areaStreamAt or 0)then b_.areaStreamAt=os.clock()+2 local cp=cl.Position task.
spawn(function()pcall(function()aj:RequestStreamAroundAsync(cp,2)end)end)end if
not co and cc=='forest'and cm=='the hollow'then b6.Hollow={pos=Vector3.new(35,
269.61,6495),label=cm,pinned=true}elseif not co and(ci=='Areas'or ce)then local
cp=RaycastParams.new()cp.FilterDescendantsInstances={cd,workspace:
FindFirstChild('World'),aj.Character}cp.RespectCanCollide=true local cq=
workspace:Raycast(cl.Position+Vector3.yAxis*40,-Vector3.yAxis*160,cp)if cq and
cq.Normal.Y>0.6 then b6[cl]={pos=cq.Position,label=cm,pinned=b7[cm]}end end end
if next(b6)then break end end return b6 end function b_.sewerPoints(b1)local b2=
workspace:FindFirstChild('Locations')local b3=b2 and b2:FindFirstChild('Sewer')
local b4=b3 and b3:FindFirstChild('MissionKit')local b5=b4 and b4:
FindFirstChild('Areas')local b6=b4 and b4:FindFirstChild('Spots')local b7={}if
not b5 then return b7 end for b8,b9 in ipairs(b1:GetChildren())do local ca=b9:
FindFirstChild('Under')if b9.Name~='Pin'or not b9.Visible or not ca or not ca:
IsA('TextLabel')then continue end local cb=b_.normalize(ca.Text)local cc=cb:
gsub('%.+$','')for cd,ce in ipairs(b5:GetChildren())do local cf=b_.normalize(ce:
GetAttribute('Name')or ce.Name)if cf~=cb and not(#cc>=8 and cc~=cb and cf:sub(1,
#cc)==cc)then continue end local cg=false for ch,ci in ipairs(b6 and b6:
GetChildren()or{})do if ci:IsA('BasePart')and ci:GetAttribute('Area')==(ce:
GetAttribute('Id')or ce.Name)then b7[ci]={pos=ci.Position,label=cf,pinned=true}
cg=true end end if not cg and ce:IsA('BasePart')then local ch=RaycastParams.new(
)ch.FilterDescendantsInstances={b4,workspace:FindFirstChild('World'),aj.
Character}ch.RespectCanCollide=true local ci=workspace:Raycast(ce.Position,-
Vector3.yAxis*100,ch)if ci and ci.Normal.Y>0.6 then b7[ce]={pos=ci.Position,
label=cf,pinned=true}end end end end return b7 end function b_.isEscort(b1)
return type(b1)=='string'and b1:match('^esc_.+')~=nil end b_.arrivals={}function
b_.recordArrival(b1)if b1.Name~='Arrival'or not b1:IsA('BasePart')then return
end local b2=b1.Parent local b3=b2 and b2.Parent if b2 and b2.Name=='MissionKit'
and b3 and b3.Parent==workspace:FindFirstChild('Locations')then b_.arrivals[b3.
Name]=b1.Position end end do local b1=workspace:FindFirstChild('Locations')if b1
then table.insert(F,b1.DescendantAdded:Connect(b_.recordArrival))for b2,b3 in
ipairs(b1:GetChildren())do local b4=b3:FindFirstChild('MissionKit')local b5=b4
and b4:FindFirstChild('Arrival')if b5 then b_.recordArrival(b5)end end end end
function b_.resolveMap(b1,b2)local b3=workspace:FindFirstChild('Locations')if
not b3 then return end local b4=b1:gsub('^%w+_',''):lower():gsub('[^%w]','')b4=(
{undercity='undergroundcity',boiler='boilerlevels'})[b4]or b4 local b5 for b6,b7
in ipairs(b3:GetChildren())do local b8=b7:FindFirstChild('MissionKit')if b8 then
if b2~=''and b_.normalize(b8:GetAttribute('Region')or'')==b2 then return b8 end
if b7.Name:lower():gsub('[^%w]','')==b4 then b5=b8 end end end return b5 end
function b_.readRoute(b1,b2,b3,b4,b5)local b6=b_.resolveMap(b3,b4)if b_.routeJob
~=b3 then b_.routeJob,b_.entrance=b3,nil b_.routeStream=0 end local b7=b6 and b6
:FindFirstChild('Arrival')if b7 then b_.recordArrival(b7)end if b6 then b_.
entrance=b_.arrivals[b6.Parent.Name]or b_.entrance end b_.points={}if b5 and b_.
entrance then return end if not b5 and b6 then b_.points=b_.objectivePoints(b1,
b2,b3,b4,b6)if not next(b_.points)and b3=='esc_forest'then b_.points=b_.
pursuitPoints(b1,b2,b3)end end if next(b_.points)or os.clock()<(b_.routeStream
or 0)then return end local b8=workspace.CurrentCamera if not b8 then return end
for b9,ca in ipairs(b1:GetChildren())do if ca.Name~='Pin'or not ca.Visible then
continue end local cb=ca:FindFirstChild('Under')if b5 and(not cb or b_.
normalize(cb.Text)~='the entrance')then continue end local cc=ca:FindFirstChild(
'Distance')local cd=cc and tonumber((cc.Text:gsub(',',''):match('%d+')))if not
cd or cd<50 then continue end local ce=ca.AbsolutePosition local cf=b8:
ViewportPointToRay(ce.X,ce.Y)local cg=cf.Origin+cf.Direction*cd b_.routeStream=
os.clock()+3 task.spawn(function()pcall(function()aj:RequestStreamAroundAsync(cg
,2)end)end)end end function b_.escortAlly()local b1=bq()for b2,b3 in ipairs(b1
and b1:GetChildren()or{})do if b3:GetAttribute('MissionEscort')==aj.UserId and
b3:GetAttribute('Faction')=='Ally'then return b3,b3:FindFirstChild(
'HumanoidRootPart')end end end function b_.escortStep(b1,b2)local b3,b4=b_.
escortAlly()if not b4 then if b_.points and next(b_.points)then b_.visitCamp(b1,
b2)else b0.Text='Searching for injured ally'end return end for b5,b6 in ipairs(
b3:GetDescendants())do if b6:IsA('ProximityPrompt')and b6.Enabled and(b6.Name==
'EscortUp'or b6.Name:match('^Escort')or b6.ActionText=='Help up')then b_.
stepItem(b1,b2,b6)return end end b_.releaseItem()if not b_.escortOut or b3:
GetAttribute('KnockedDown')then b0.Text='Waiting for ally prompt'if(b1.Position-
b4.Position).Magnitude>6 and b2>=(b_.nextItemMove or 0)then b_.nextItemMove=b2+1
b1.CFrame=CFrame.new(b4.Position+Vector3.new(1,2,0))end return end local b5=b_.
entrance if not b5 then b0.Text='Waiting for map entrance'return end if(b1.
Position-b5).Magnitude>5 and b2>=(b_.nextItemMove or 0)then b_.nextItemMove=b2+1
b1.AssemblyLinearVelocity=Vector3.zero b1.CFrame=CFrame.new(b5)end b0.Text=
'Waiting at the entrance'end function b_.itemPrompt()local b1=workspace:
FindFirstChild('World')local b2=b1 and b1:FindFirstChild('Missions')local b3=b2
and b2:FindFirstChild(b_.itemJob..'_'..aj.UserId)if not b3 then return end if b_
.itemJob=='body_sewer'then local b4=bq()local b5 for b6,b7 in ipairs(b4 and b4:
GetChildren()or{})do if b7:GetAttribute('MissionBody')==aj.UserId then local b8=
b7:FindFirstChild('BodyLift',true)if b8 and b8:IsA('ProximityPrompt')and b8.
Enabled then b5=b8 end end end if b_.bodyDoor then local b6=b3:FindFirstChild(
'Doors')local b7=b6 and b6:FindFirstChild(b_.bodyReturn and'GalleryDoor'or
'HallDoor')local b8=b7 and b7:FindFirstChild('Door',true)if b8 and b8:IsA(
'ProximityPrompt')and b8.Enabled then return b8 end end if b_.bodyReturn then
return end return b5 end if b_.itemDoor and b_.itemJob:match('^item_')then local
b4=b3:FindFirstChild('Doors')local b5=aj.Character and aj.Character:
FindFirstChild('HumanoidRootPart')local b6,b7=nil,math.huge for b8,b9 in ipairs(
b4 and b4:GetDescendants()or{})do if b5 and b9:IsA('ProximityPrompt')and b9.
Enabled and b9.Name=='Door'and b9:GetAttribute('For')==aj.UserId and b9:
GetAttribute('MissionPrompt')then local ca=b9.Parent local cb=ca:IsA(
'Attachment')and ca.WorldPosition or ca:IsA('BasePart')and ca.Position if cb and
(cb-b5.Position).Magnitude<b7 then b6,b7=b9,(cb-b5.Position).Magnitude end end
end if b6 then return b6 end end for b4,b5 in ipairs(b3:GetChildren())do local
b6=b5:GetAttribute('MissionItem')and b5:FindFirstChild('Handle')local b7=b6 and
b6:FindFirstChild('ItemPrompt',true)if b7 and b7:IsA('ProximityPrompt')and(b7.
Parent:IsA('BasePart')or b7.Parent:IsA('Attachment'))and b7:GetAttribute(
'MissionPrompt')and b7:GetAttribute('For')==aj.UserId then return b7 end end end
function b_.releaseItem()local b1=b_.holdingItem b_.holdingItem=nil if b1 and b1
.Parent then pcall(function()b1:InputHoldEnd()end)end end function b_.stepItem(
b1,b2,b3)if b_.itemJob=='body_sewer'and b_.bodyReturn and not b_.bodyDoor then
b_.releaseItem()local b4=workspace:FindFirstChild('World')local b5=b4 and b4:
FindFirstChild('Missions')local b6=b5 and b5:FindFirstChild('body_sewer_'..aj.
UserId)local b7=b6 and b6:FindFirstChild('AuxiliaryVan')local b8=b7 and b7:
FindFirstChild('Stretcher',true)if b8 and b8:IsA('BasePart')then local b9=b8.
Position local ca=(b9-b7:GetPivot().Position)*Vector3.new(1,0,1)local cb=b9+(ca.
Magnitude>0.01 and ca.Unit or Vector3.xAxis)*4+Vector3.yAxis if(b1.Position-cb).
Magnitude>2 and b2>=(b_.nextItemMove or 0)then b_.nextItemMove=b2+1 b1.
AssemblyLinearVelocity=Vector3.zero b1.CFrame=CFrame.lookAt(cb,b9)end b0.Text=
'Delivering to the van'else b_.visitCamp(b1,b2)end return end if not b3 and b_.
itemExit then local b4=b_.itemDoor and b_.itemPrompt()if b4 and b4.Name=='Door'
then return b_.stepItem(b1,b2,b4)end b_.releaseItem()local b5=b_.entrance if not
b5 then b0.Text='Waiting for map entrance'return end if(b1.Position-b5).
Magnitude>4 and b2>=(b_.nextItemMove or 0)then b_.nextItemMove=b2+1.5 b1.
AssemblyLinearVelocity=Vector3.zero b1.CFrame=CFrame.new(b5)end b0.Text=
'Returning item to the entrance'return end local b4=b3 or b_.itemPrompt()if b_.
holdingItem and b_.holdingItem~=b4 then b_.releaseItem()end if not b4 then if b_
.points and next(b_.points)then b_.visitCamp(b1,b2)else b0.Text=
'Waiting for item marker'end return end local b5=b4.Parent:IsA('Attachment')and
b4.Parent.WorldPosition or b4.Parent.Position if(b5-b1.Position).Magnitude>b4.
MaxActivationDistance*0.85 then b_.releaseItem()if b2>=(b_.nextItemMove or 0)
then b_.nextItemMove=b2+1 b1.AssemblyLinearVelocity=Vector3.zero b1.CFrame=
CFrame.new(b5+Vector3.new(0,2.5,1.5))b_.itemRetry=b2+0.45 end b0.Text=
'Approaching '..b4.ObjectText elseif not b4.Enabled then b_.releaseItem()b0.Text
='Waiting for '..b4.ObjectText elseif b_.holdingItem then if b2>=b_.itemRelease
then b_.releaseItem()b_.itemRetry=b2+1 b0.Text=(b_.itemJob=='body_sewer'or b_.
isEscort(b_.itemJob))and'Checking objective'or'Checking seal'end elseif b2>=(b_.
itemRetry or 0)then b_.itemRetry=b2+1 if pcall(function()b4:InputHoldBegin()end)
then b_.holdingItem=b4 b_.itemRelease=b2+b4.HoldDuration+0.15 b0.Text=b4.
ActionText..' '..b4.ObjectText end end end function b_.validObject(b1,b2)if not
b1 or not b2 or not b1:IsDescendantOf(b2)or not b1:IsA('ProximityPrompt')or not
b1.Enabled or b1:GetAttribute('For')~=aj.UserId or not b1:GetAttribute(
'MissionPrompt')or b1:GetAttribute('LootPrompt')or not b1.Parent:IsA('BasePart')
then return false end local b3=b1.Parent while b3 and b3~=b2 do if b3:
GetAttribute('MissionItem')then return true end b3=b3.Parent end return b1.Name
=='ItemPrompt'or b_.normalize(b1.ObjectText):find('cursed object',1,true)~=nil
end function b_.checkObjects(b1,b2,b3)local b4=f:FindFirstChild('MissionMarkers'
)local b5=b4 and b4:GetAttribute('Job')local b6=b4 and b4:GetAttribute('Phase')
local b7=f:FindFirstChild('MissionCover')if not b_.summary or not b5 or b5==''or
b3 or aj.GameplayPaused or(b7 and b7.Enabled)or b6=='done'or b6=='return'or b6==
'failed'or b6=='complete'or b4:GetAttribute('Tracked')=='pin:item_exit'or(b2==
'item'and(b_.itemExit or b_.itemPrompt()))then if b_.objectWatch and b_.
objectWatch.prompt then b_.releaseItem()end b_.objectWatch=nil return end local
b8=b5..'/'..b_.summary..'/'..(b_.objectLines or'')local b9=b_.objectWatch if not
b9 or b9.key~=b8 then if b9 and b9.prompt then b_.releaseItem()end b_.
objectWatch={key=b8,nextScan=b1+15}return end if b1<b9.nextScan then return end
b9.nextScan=b1+2 local ca=workspace:FindFirstChild('World')local cb=ca and ca:
FindFirstChild('Missions')local cc=cb and cb:FindFirstChild(b5..'_'..aj.UserId)
if b9.prompt and b_.validObject(b9.prompt,cc)and b1<b9.deadline then return end
if b9.prompt then b_.releaseItem()b9.prompt,b9.nextScan=nil,b1+15 return end if
not cc then return end for cd,ce in ipairs(cc:GetDescendants())do if b_.
validObject(ce,cc)then b9.folder,b9.prompt=cc,ce b9.deadline=b1+math.max(10,2*ce
.HoldDuration+4)b_.nextItemMove,b_.itemRetry=nil,nil break end end end function
b_.isExorcism(b1)for b2,b3 in ipairs(b1:GetChildren())do if not b3:IsA('Frame')
or not b3.Visible then continue end local b4=b3:FindFirstChild('Text')if not b4
or not b4:IsA('TextLabel')or not b4.Visible then continue end local b5=b_.
normalize(b4.Text)if b3.Name:match('^onward%d*$')or(b3.Name:match('^curse%d*$')
and b5:match('^exorcise '))or(b3.Name:match('^clear%d*$')and b5:match('^clear ')
)or(b3.Name=='boss'and b5:find('strongest curse',1,true))then return true end
end return false end function b_.read()b_.points,b_.travelOnly=nil,false local
b1,b2,b3=b_.readPrimary()local b4=f:FindFirstChild('MissionMarkers')local b5=b4
and b4:GetAttribute('Job')local b6=b4 and b4:GetAttribute('Phase')if not b_.
summary or not b5 or b5==''then return b1,b2,b3 end if b6=='done'or b6==
'complete'or b6=='return'or b6=='failed'then return end if b1=='item'then return
b1,b2,b3 end if b6~='onward'and(b1=='crowd'or(b_.points and next(b_.points)))
then return b1,b2,b3 end local b7=f:FindFirstChild('Missions')local b8=b7 and b7
:FindFirstChild('Root')local b9=b8 and b8:FindFirstChild('Objectives')local ca=
b9 and b9:FindFirstChild('List')local cb=b9 and b9:FindFirstChild('TitleText')if
not ca or not cb then return b1,b2,b3 end local cc=b_.normalize(cb.Text)if(not
b1 or b1=='forest'or b1=='tundra')and b_.isExorcism(ca)then b_.readRoute(b4,ca,
b5,cc,false)b_.travelOnly=b6=='onward'return'objective',b5,tonumber(b4:
GetAttribute('Stage'))end local cd=b_.objectivePoints(b4,ca,b5,cc)if b5==
'hospital'and(b6=='hunt'or b6=='boss')then b_.points=cd return'objective',b5,
tonumber(b4:GetAttribute('Stage'))end if next(cd)then b_.points=cd b_.travelOnly
=b6=='onward'if not b1 or b_.travelOnly then return'objective',b5,tonumber(b4:
GetAttribute('Stage'))end end return b1,b2,b3 end function b_.readPrimary()b_.
summary=nil local b1=aj:FindFirstChildOfClass('PlayerGui')local b2=b1 and b1:
FindFirstChild('Missions')local b3=b2 and b2:FindFirstChild('Root')local b4=b3
and b3:FindFirstChild('Objectives')local b5=b4 and b4:FindFirstChild('TitleText'
)local b6=b4 and b4:FindFirstChild('List')if not b6 or not b5 or not b2.Enabled
or not b3.Visible or not b4.Visible or not b6.Visible or not b5.Visible then
return end local b7={b5.Text}local b8=''local b9,ca,cb=false,false,false for cc,
cd in ipairs(b6:GetChildren())do if cd:IsA('Frame')and cd.Visible then local ce=
cd:FindFirstChild('Text')local cf=cd:FindFirstChild('Count')if ce and ce:IsA(
'TextLabel')and ce.Visible then if cd.Name~='invader'then table.insert(b7,ce.
Text)end if b_.normalize(ce.Text):match('^go down to the frozen lake')then cb=
true end if cd.Name=='boss'and b_.normalize(ce.Text)==
'exorcise the strongest curse'then ca=true end if cf and cf:IsA('TextLabel')and
cf.Visible then b8=' / '..ce.Text..' '..cf.Text if cd.Name:match('^clear%d*$')
then local cg,ch=cf.Text:match('(%d+)%s*/%s*(%d+)')b9=ch~=nil and tonumber(ch)>0
and tonumber(cg)>=tonumber(ch)end end end end end b_.objectLines=table.concat(b7
,'\n')local cc=b1:FindFirstChild('MissionMarkers')local cd=cc and cc:
GetAttribute('Phase')local ce=cc and cc:GetAttribute('Stage')local cf=cc and cc:
GetAttribute('Job')local cg=b_.normalize(b5.Text)if cg==''then return end b_.
summary=b5.Text..(cd and(' / '..tostring(cd))or'')..(ce and(' / Stage '..
tostring(ce))or'')..b8 if b_.isEscort(cf)then b_.itemJob,b_.itemExit=cf,false
local ch=b6:FindFirstChild('esc_out')local ci=b6:FindFirstChild('esc_down')b_.
escortOut=ch and ch.Visible and not(ci and ci.Visible)b_.readRoute(cc,b6,cf,cg,
b_.escortOut)return'item',cf,1 end if cf=='body_sewer'then b_.itemJob,b_.
itemExit=cf,false local ch=cc:GetAttribute('Tracked')or''b_.bodyDoor=tostring(cc
:GetAttribute('Route')):find(':door:',1,true)~=nil local ci=b6:FindFirstChild(
'body_carry')local cj=b6:FindFirstChild('body_lift')b_.bodyReturn=ci~=nil and ci
.Visible and not(cj and cj.Visible)b_.points=b_.sewerPoints(cc)if b_.bodyReturn
and not b_.bodyDoor then b_.points.Entrance={pos=Vector3.new(-3268,4.94,3112),
label='the entrance',pinned=true}end return'item',b_.bodyReturn and'deliver'or
ch,tonumber(ce)or 1 end if type(cf)=='string'and cf:match('^item_.+')then b_.
itemJob=cf local ch=b6:FindFirstChild('item_out')b_.itemExit=cc:GetAttribute(
'Tracked')=='pin:item_exit'or(ch and ch.Visible)b_.itemDoor=tostring(cc:
GetAttribute('Route')):find(':door:',1,true)~=nil b_.readRoute(cc,b6,cf,cg,b_.
itemExit)if not b_.itemExit and not next(b_.points)then if cf=='item_sewer'then
b_.points=b_.sewerPoints(cc)elseif cf=='item_hospital'then b_.points=b_.
pursuitPoints(cc,b6,cf)end end return'item',b_.itemExit and'exit'or'search',
tonumber(ce)or 1 end if(cf=='crowd_undercity'and cg=='the undercity')or(cf==
'crowd_apartment'and cg=='the apartment complex')then if cd=='done'or cd==
'complete'or cd=='failed'or cd=='return'then return end return b_.readCrowd(cc)
end b_.crowdTarget,b_.crowdSeed=nil,nil if(cf=='cu_hospital'and cg==
'the underground hospital')or(cf=='cu_forest'and cg=='the sunken wood')or(cf==
'cu_gymnasium'and cg=='the school gymnasium')then if cd=='done'or cd=='complete'
or cd=='return'or cd=='failed'or b9 then return end local ch,ci for cj,ck in
ipairs(b7)do local cl=b_.normalize(ck)if cl=='find the curse user'then ch=true
elseif cl~='find them before they find you'then ci=cl:match('^put down (.+)$')or
cl:match('^put (.+) down$')or cl:match('^find (.+)$')or ci end end local cj=b_.
crownTarget(cc,ci)ci=ci or cj if not ch and not ci and cd~='hunt'then return end
if cf=='cu_gymnasium'and cj and os.clock()>=(b_.nextGymStream or 0)then b_.
nextGymStream=os.clock()+5 local ck=bq()local cl=false for cm,cn in ipairs(ck
and ck:GetChildren()or{})do if cn:GetAttribute('MissionTarget')==aj.UserId and
b_.normalize(cn:GetAttribute('CurseUserName')or'')==cj and cn:FindFirstChild(
'HumanoidRootPart')then cl=true break end end if not cl then local cm=workspace:
FindFirstChild('Locations')local cn=cm and cm:FindFirstChild('Gymnasium')local
co=cn and cn:FindFirstChild('MissionKit')local cp=co and co:FindFirstChild(
'Arrival')if cp and cp:IsA('BasePart')then task.spawn(function()pcall(function()
aj:RequestStreamAroundAsync(cp.Position,2)end)end)end end end b_.points=b_.
pursuitPoints(cc,b6,cf)b_.travelOnly=false return'pursuit',ci,tonumber(ce)or 1
end if cf=='tundra'and cg=='the frozen camp'then if cd=='complete'or cd==
'return'or cd=='failed'then return end local ch=false for ci,cj in ipairs(cc:
GetChildren())do local ck=cj:FindFirstChild('Under')if cj.Name=='Pin'and cj.
Visible and ck and b_.normalize(ck.Text)=='the frozen lake'then ch=true break
end end local ci=b6:FindFirstChild('clear2')b_.travelOnly=not ca and(cb or(b9
and ch and tonumber(ce)==1))and not(ci and ci.Visible and tonumber(ce)==2)if b_.
travelOnly then b_.points={Lake={pos=b_.lakeDestination(),label=
'the frozen lake',pinned=true}}b_.summary='Go down to the frozen lake'return
'tundra','lake transfer',2 end if tonumber(ce)==2 and not b9 then for cj,ck in
ipairs(b7)do if b_.normalize(ck):match(
'^exorcise the curse out by the snowed%-in graves[%.!]*$')then local cl=b_.
tundraSpots(b6,cc,2,false)b_.points={Spot9=cl.Spot9 or{pos=Vector3.new(5700,
485.79248,360),label='the snowed-in graves',pinned=true}}return'tundra',nil,2
end end end if not tonumber(ce)or(b9 and not ca)then return end local cj=ca and
2 or tonumber(ce)b_.points=b_.tundraSpots(b6,cc,cj,ca)return'tundra',nil,cj end
if cf=='forest'or cg=='the sunken wood'then if cf=='forest'and cg==
'the sunken wood'and tonumber(ce)and(ca or not b9)and cd~='done'and cd~=
'complete'and cd~='return'and cd~='failed'then b_.travelOnly=false b_.points=b_.
pursuitPoints(cc,b6,cf)if ca then b_.summary=b5.Text..
' / Exorcise the strongest curse'return'forest',nil,2 end return'forest',nil,
tonumber(ce)end return end return b_.parse(b7)end function b_.invader(b1)local
b2=b1:GetAttribute('InvaderFor')or b1:GetAttribute('Invader')if not b2 then
return nil end return tostring(b2)==tostring(aj.UserId)and b1:GetAttribute(
'Faction')=='CurseUser'and not b1:GetAttribute('Civilian')and not b1:
GetAttribute('StoryPerson')end function b_.allowed(b1)if b_.phase=='item'and b_.
isEscort(b_.itemJob)then return false end if b_.phase=='item'and b_.itemJob==
'body_sewer'and b_.bodyReturn then return false end if not b1 or not b1.Parent
then return false end local b2=b_.invader(b1)if b2~=nil then return b2 end if b_
.phase=='crowd'then return b1==b_.crowdTarget and b_.crowdCandidate(b1)end local
b3=b1:GetAttribute('Faction')if b3~='Curse'and b3~='CurseUser'then return false
end if b_.phase=='objective'then if b_.travelOnly then return false end if b3~=
'Curse'or b1:GetAttribute('Mission')~=b_.target or b1:GetAttribute('Civilian')or
b1:GetAttribute('StoryPerson')then return false end local b4=b1:GetAttribute(
'MissionTarget')or b1:GetAttribute('For')if b4 and b4~=aj.UserId and b4~=aj:
GetAttribute('MissionWith')then return false end local b5=tonumber(b1:
GetAttribute('MissionStage'))return not b5 or b5==b_.stage end if b_.phase==
'item'then if b_.itemExit then return false end if b3=='CurseUser'then return b_
.itemJob:match('^item_')and b1:GetAttribute('MissionThief')==aj.UserId and not
b1:GetAttribute('Civilian')and not b1:GetAttribute('StoryPerson')end if b3~=
'Curse'or b1:GetAttribute('Mission')~=b_.itemJob then return false end local b4=
b1:GetAttribute('MissionTarget')or b1:GetAttribute('For')if b4 and b4~=aj.UserId
and b4~=aj:GetAttribute('MissionWith')then return false end return not b1:
GetAttribute('Civilian')and not b1:GetAttribute('StoryPerson')end if b_.phase==
'pursuit'then return b_.inPursuit(b1)end if b_.phase=='tundra'then return not b_
.travelOnly and b3=='Curse'and b1:GetAttribute('Mission')=='tundra'and tonumber(
b1:GetAttribute('MissionStage'))==b_.stage end if b_.phase=='forest'then return
b_.stage~=nil and b1:GetAttribute('Mission')=='forest'and tonumber(b1:
GetAttribute('MissionStage'))==b_.stage end return b_.phase=='hunt'and b_.target
~=nil end function b_.matches(b1,b2)if b_.phase=='item'and b_.isEscort(b_.
itemJob)then return false end if b_.phase=='item'and b_.itemJob=='body_sewer'and
b_.bodyReturn then return false end local b3=b_.invader(b1)if b3~=nil then
return b3 end if b_.phase=='crowd'or b_.phase=='item'or b_.phase=='objective'
then return b_.allowed(b1)end if b_.phase=='pursuit'then if not b_.allowed(b1)
then return false end return b1:GetAttribute('Faction')=='Curse'or not b_.target
or b_.normalize(b1:GetAttribute('CurseUserName')or b2)==b_.target end return b_.
allowed(b1)and(b_.phase=='forest'or b_.phase=='tundra'or b_.target==b_.
normalize(b2))end function b_.halt()b_.releaseItem()local b1=b_.walker if b1 and
b1.Parent then b1:Move(Vector3.zero)end b_.walker=nil b_.nextMove=0 end function
b_.walk(b1,b2,b3)if not b_.explore or b3<b_.nextMove then return end if b_.last
and(b_.last-b2.Position).Magnitude<1 then b_.heading=-(b_.heading or b2.CFrame.
LookVector)end b_.last=b2.Position b_.nextMove=b3+0.85 local b4=RaycastParams.
new()b4.FilterType=Enum.RaycastFilterType.Exclude b4.FilterDescendantsInstances=
{b1.Parent}b4.RespectCanCollide=true local b5=b2.Position local function b6(b7)
return math.round(b7.X/12)..'/'..math.round(b7.Y/10)..'/'..math.round(b7.Z/12)
end b_.visits[b6(b5)]=b3 local b7,b8 for b9=0,11 do local ca=math.pi*b9/6 local
cb=Vector3.new(math.cos(ca),0,math.sin(ca))local cc=b5+cb*14 local cd=not
workspace:Raycast(b5,cb*15,b4)for ce=1,4 do if not cd then break end local cf=
workspace:Raycast(b5+cb*(ce*3.5),-Vector3.yAxis*7,b4)cd=cf and cf.Normal.Y>0.65
end if cd then local ce=math.min(90,b3-(b_.visits[b6(cc)]or-100))+cb:Dot(b_.
heading or b2.CFrame.LookVector)*2 if not b8 or ce>b8 then b7,b8=cb,ce end end
end if b7 then b_.heading,b_.walker=b7,b1 b_.visits[b6(b5+b7*14)]=b3 b1:MoveTo(
b5+b7*14)else b_.halt()b_.nextMove=b3+1 b0.Text='No clear route'end end function
b_.civilianNear(b1)local b2=bq()for b3,b4 in ipairs(b2 and b2:GetChildren()or{})
do if b4:GetAttribute('Faction')=='Civilian'or b4:GetAttribute('StoryPerson')
then local b5=b4:FindFirstChild('HumanoidRootPart')if b5 and b5:IsA('BasePart')
and(b5.Position-b1).Magnitude<30 and((b_.phase~='pursuit'and b_.target~=
'hospital')or math.abs(b5.Position.Y-b1.Y)<10)then return true end end end
return false end local b1={enabled=false,respectRetreat=true,settings={Depth=bw,
['Return after death']=true,['Auto equip weapon']=true,['Auto M1']=true,[
'Auto Crit']=true,['Use skills']=true,skills={},follow=true}}O.pvp=b1 local b2=
false local b3=''local b4 local b5,b6 local b7=true local b8={}local b9=true
local ca,cb,cc=aa(bK,'Skills to use')local cd=L(bK,'No skills selected')ca.
LayoutOrder,cb.LayoutOrder,cd.LayoutOrder=1,2,3 local ce=K(ah,1,'Boss farm')L(ce
,'keep roblox focused for max efficiency')local cf=L(ce,'Idle')local cg,ch=false
,aq[1]local ci,cj,ck,cl,cm,cn,co local function cp()local cq=cj cj=nil if cq and
cq.Parent then pcall(function()cq:InputHoldEnd()end)end end local cq={}local 
function cr(cs)if not(cg or b2 or b_.enabled or b1.enabled)or cq.pending or not
cq.last then return end local ct=cq.last if cs and cs==cq.root and cs.Position.Y
>workspace.FallenPartsDestroyHeight+2 then ct=cs.Position end cq.pending=ct end
local function cs(ct)local cu=cq.pending if cu and not O.activeFarm()[
'Return after death']then cq={root=ct,last=ct.Position}cf.Text='Waiting for '..
ch return end ct.AssemblyLinearVelocity=Vector3.zero ct.AssemblyAngularVelocity=
Vector3.zero ct.CFrame=cu and CFrame.new(cu)or ap[ch]cq={root=ct,last=ct.
Position}cf.Text=cu and'Returned to death location'or('Traveling to '..ch)end
local ct,cu local function cv()if ct then ct.listener:Disconnect()end ct,cu=nil,
nil cp()ci,cm,cn,cl=nil,nil,nil,0 cf.Text='Idle'end local cw={}local function cx
(cy,cz)local cA,cB={},{}return function(cC,cD,cE)cB=cC for cF,cG in ipairs(cC)do
if not cA[cF]then cA[cF]=M(cy,'',function()if cB[cF]then cz(cB[cF])end end)end
cA[cF].Visible=true local cH=(cy==bM and cw[cG])or cG local cI=cE and cE(cG)or(
cD[cG]and'[x] 'or'[ ] ')cA[cF].Text=cI..cH end for cF=#cC+1,#cA do cA[cF].
Visible=false end end end local function cy(cz)if not Q then b1.stop()end if b_.
enabled and not Q then N['Auto play mission'].set(false)end if cg and not Q then
N['Boss farm'].set(false)end b3=cz b4=nil b7=true bM.Visible=false bN.Text='+'bO
.Text=cw[cz]or(cz==''and'Any NPC'or cz)end N['Farm target']={get=function()
return b3 end,set=cy,valid=function(cz)return type(cz)=='string'end}local cz=cx(
bM,cy)local cA=M(bJ,'Farm nearest',function()cy('')if not b2 then N[
'Enable farm'].set(true)end end)cA.LayoutOrder=-1 local cB=cx(cb,function(cB)b8[
cB]=not b8[cB]or nil O.editFarm('skills',b8,false)end)local cC,cD local cE={}
local function cF()if cC and cC.Parent then cC.AutoRotate=cD end cC=nil for cG,
cH in pairs(cE)do if cG.Parent then cG.CanCollide=cH end end table.clear(cE)end
local function cG(cH,cI)cH.AssemblyLinearVelocity=Vector3.zero cH.
AssemblyAngularVelocity=Vector3.zero cH.CFrame=by(cI.CFrame)end local function 
cH(cI,cJ,cK,cL)if cC~=cJ then cF()cC=cJ cD=cJ.AutoRotate end cJ.AutoRotate=false
for cM,cN in ipairs(cI:GetDescendants())do if cN:IsA('BasePart')then if cE[cN]==
nil then cE[cN]=cN.CanCollide end cN.CanCollide=false end end for cM,cN in
pairs(cE)do if not cM:IsDescendantOf(cI)then if cM.Parent then cM.CanCollide=cN
end cE[cM]=nil end end cG(cK,cL)end local cI,cJ=0,nil local cK=0 local function 
cL()cI,cJ=0,nil end function O.critActive()return b9 end local function cM(cN)
local cO=b_.phase~='crowd'and O.critActive()if not bX and not cO then return end
if cN>=cI then cI=cN+bz if cO and cN>=cK then cJ=bG(true)if not cJ then cK=cN+bF
cJ=bH(false,bE)end elseif bX then cJ=bH(true)else cJ=nil end end return cJ end
local cN=0 local cO=nil local function cP()if cO then return end cO=task.spawn(
function()while bY and(b2 or cg or b_.enabled or b1.enabled)do if b1.enabled
then local cQ,cR,cS=b1.resolve()if not cS or cS~=b4 or aD then break end end if
b_.enabled and not b_.allowed(b4)then break end local cR=aj.Character local cS=
aj:FindFirstChildOfClass('Backpack')local cT={}for cU in pairs(O.activeFarm().
skills)do table.insert(cT,cU)end table.sort(cT)if#cT>0 and cR then cN=(cN%#cT)+1
local cU=cT[cN]local cV=cR:FindFirstChild(cU)or(cS and cS:FindFirstChild(cU))if
cV and cV:IsA('Tool')then cV.Parent=cR cV:Activate()end end task.wait(bA)end cO=
nil end)end local function cR()if cO then task.cancel(cO)cO=nil end end O.
damageWatch={}local function cS()table.clear(O.damageWatch)O.farmTarget=nil if
cC then cF()end cL()cR()end function b_.gripReady(cT)local cU=aj:
FindFirstChildOfClass('PlayerGui')local cV=cU and cU:FindFirstChild(
'GripPromptGui')local cW=cV and cV:FindFirstChild('Root')local cX=cT:
GetAttribute('CurseUserName')or cT:GetAttribute('DisplayName')if not cX or cX==
''or not cW or not cV.Enabled or not cW.Visible then return false end for cY,cZ
in ipairs(cW:GetChildren())do if cZ.Name=='Prompt'and cZ.Visible then local c_=
cZ:FindFirstChild('Body')local c0=c_ and c_:FindFirstChild('Action',true)local
c1=c_ and c_:FindFirstChild('Object',true)local c2=c_ and c_:FindFirstChild(
'Letter',true)if c0 and c0.Text=='Grip'and c1 and c1.Text==cX and c2 and c2.Text
=='B'then return true end end end return false end function b_.finishTarget(cT,
cU,cV,cW)if not cT:GetAttribute('KnockedDown')or cT:GetAttribute('Faction')~=
'CurseUser'or _:GetPlayerFromCharacter(cT)or cT:GetAttribute('Civilian')then
return false end cS()if b_.gripping~=cT or cW>=(b_.gripRetry or 0)then b_.
gripping=cT b_.gripRetry=cW+2 b_.gripAt=cW+0.35 local cX=cV.Position local cY=cX
+Vector3.new(0,2.5,2)cU.AssemblyLinearVelocity=Vector3.zero cU.
AssemblyAngularVelocity=Vector3.zero cU.CFrame=CFrame.lookAt(cY,cY-Vector3.zAxis
)end bV.Text='Waiting for Grip'if cW>=b_.gripAt and(cU.Position-cV.Position).
Magnitude<=6 and b_.gripReady(cT)then local cX=bH(false,0x42)bV.Text=cX or
'Gripping curse user'if not cX then b_.gripAt=math.huge b_.gripRetry=cW+6 end
elseif b_.gripAt==math.huge then bV.Text='Gripping curse user'end return true
end O.pauseForRecovery=cS local cT local function cU()az.release(cT)az.knocking=
false cT=nil end local function cV(cW)cU()cS()if b5 and cW and not aD and not au
and not aN and b5.Parent and b5.Parent==aj.Character and not b5.Anchored then
local cX=b5.Parent:FindFirstChildOfClass('Humanoid')if cX and cX.Health>0 then
b5.AssemblyLinearVelocity=Vector3.zero b5.AssemblyAngularVelocity=Vector3.zero
b5.CFrame=b6 end end b5,b6=nil,nil end local function cW()local cX,cY={},{}local 
function cZ(c_)if not c_ then return end for c0,c1 in ipairs(c_:GetChildren())do
if c1:IsA('Tool')and not cY[c1.Name]then cY[c1.Name]=true table.insert(cX,c1.
Name)end end end cZ(aj:FindFirstChildOfClass('Backpack'))cZ(aj.Character)table.
sort(cX)return cX end function O.activeFarm()if b1.enabled then return b1.
settings end return bQ[b_.enabled and'Mission farm'or cg and'Boss farm'or
'NPC farm']end local function cX()local cY=O.activeFarm()bx=cY.Depth bW=cY[
'Auto equip weapon']bX=cY['Auto M1']b9=cY['Auto Crit']bY=cY['Use skills']if not
bY then cN=0 cR()end if not bX and not b9 then cL()end cJ=nil end function O.
paintFarm()bS=true local cY=bQ[bP]for cZ,c_ in ipairs(bR)do N[c_].set(cY[c_])end
b8=cY.skills bS=false b7=true cX()end function O.editFarm(cY,cZ,c_)if bS or Q
then return end for c0,c1 in pairs(bQ)do if bP=='All farms'or bP==c0 then if cY
=='skills'then c1.skills=table.clone(cZ)c1.follow=c_ else c1[cY]=cZ end end end
b8=bQ[bP].skills cX()end function O.saveFarms()local cY={}for cZ,c_ in pairs(bQ)
do cY[cZ]=bT(c_)end return cY end function O.knockChoice(cY)if cY=='Die'or cY==
'Death'then return'Reset'end if cY==nil or cY=='Auto'or cY=='Safezone'then
return'Go to safezone'end return cY end function O.readFarms(cY,cZ)local c_={}
for c0,c1 in ipairs({'All farms','NPC farm','Boss farm','Mission farm'})do local
c2=cY and(cY[c1]or cY['All farms'])or cZ c2['When knocked']=O.knockChoice(c2[
'When knocked'])if c2['Return after death']==nil then c2['Return after death']=
true end for c3,c4 in ipairs(bR)do assert(N[c4].valid(c2[c4]))end for c3,c4 in
pairs(c2.skills or{})do assert(type(c3)=='string'and c4==true)end c_[c1]=bT(c2)
if not cY and c1=='Boss farm'then c_[c1].follow=true end end return c_ end local 
function cY()local cZ=aj:GetAttribute('LifeMode')local c_=type(cZ)=='string'and
cZ:lower():gsub('[%s_%-]','')return N['Life mode'].get()=='Infinite lives'and(c_
=='infinite'or c_=='infinitelives')end function O.applyLifeMode(cZ)local c_=cZ==
'Permadeath'N['Retreat on low health'].set(c_)N['Health threshold'].set(25)N[
'Stay time'].set(c_ and 60 or 10)N['Recovery threshold'].set(false)N[
'Rearm health'].set(45)N['Return warning'].set(c_)if c_ then for c0,c1 in pairs(
bQ)do c1['When knocked']='Go to safezone'end O.paintFarm()end end function O.
loadFarms(cZ)bQ=cZ if N['Life mode'].get()=='Permadeath'then for c_,c0 in pairs(
bQ)do c0['When knocked']='Go to safezone'end end O.paintFarm()end local cZ=M(bK,
'Select All Skills',function(cZ)local c_=cW()if#c_==0 then cZ.Text=
'No skills loaded'task.delay(1.5,function()if cZ.Parent then cZ.Text=
'Select All Skills'end end)return end local c0=true for c1,c2 in ipairs(c_)do if
not b8[c2]then c0=false break end end if c0 then table.clear(b8)cZ.Text=
'Select All Skills'else for c1,c2 in ipairs(c_)do b8[c2]=true end cZ.Text=
'Deselect All Skills'end O.editFarm('skills',b8,not c0)cB(c_,b8)local c1={}for
c2,c3 in ipairs(c_)do if b8[c3]then table.insert(c1,c3)end end cd.Text=#c1>0 and
table.concat(c1,', ')or'No skills selected'end)cZ.LayoutOrder=4 R(bJ,
'Enable farm',false,function(c_)if c_ then b1.stop()end if c_ and b_.enabled
then N['Auto play mission'].set(false)end if c_ and cg then N['Boss farm'].set(
false)end if b2~=c_ then cq={}end b2=c_ cX()b7=true b4=nil if not c_ then cV(
true)bV.Text='Idle'end end)S(bK,'Depth',1,15,bw,function(c_)O.editFarm('Depth',
c_)end,' studs')local c_={Depth=bw,['Return after death']=true,[
'Auto equip weapon']=true,['Auto M1']=true,['Auto Crit']=true,['Use skills']=
false}c_['When knocked']='Go to safezone'ab(bK,'When knocked',{'Go to safezone',
'Reset'},'Go to safezone',function(c0)if not Q and not bS and c0=='Reset'and N[
'Life mode'].get()=='Permadeath'then N['When knocked'].set('Go to safezone')
return end O.editFarm('When knocked',c0)end)L(bK,
[[Boss farm uses the Health threshold in Movement. Reset requires infinite lives.]]
)for c0=3,#bR do local c1=bR[c0]R(bK,c1,c_[c1],function(c2)O.editFarm(c1,c2)end)
end local c0=O.readFarms(nil,c_)c0['Boss farm']['Use skills']=true O.loadFarms(
c0)ab(ce,'Boss',aq,ch,function(c1)if c1~=ch and cg then cq={}cV(true)cv()b4=nil
end ch=c1 end)R(ce,'Boss farm',false,function(c1)if c1 then b1.stop()end if c1
and b_.enabled then N['Auto play mission'].set(false)end if c1 and b2 then N[
'Enable farm'].set(false)end if cg then cV(true)end co=nil if cg~=c1 then cq={}
end cg=c1 cN=0 cX()cv()b4=nil b7=true end)function b_.clear()b_.halt()b_.
objectWatch=nil table.clear(b_.visits)b_.phase,b_.target,b_.heading,b_.last=nil,
nil,nil,nil b_.travelOnly=nil b_.pursuitZones=nil b_.crowdTarget,b_.crowdSeed=
nil,nil b_.stage=nil b_.points,b_.checked,b_.spot,b_.arrived=nil,{},nil,nil b_.
guardTarget=nil b_.nextRead=0 end do local c1={enabled=false,nextCheck=0}local
c2 local function c3(c4)if not c4 then return false end while c4 and c4~=f do if
c4:IsA('GuiObject')and not c4.Visible then return false end if c4:IsA(
'ScreenGui')and not c4.Enabled then return false end c4=c4.Parent end return c4
==f end local function c4(c5,c6)if not c5 then return false end for c7,c8 in
ipairs(c5:GetDescendants())do if c8:IsA('TextLabel')and c3(c8)and b_.normalize(
c8.Text):find(c6,1,true)then return true end end return false end local function 
c5(c6,c7,c8)if not c3(c6)or not c6:IsA('GuiButton')or not c6.Active or not c6.
Interactable then return'Waiting for phone'end if c1.previous~=c6 then c1.
previous,c1.tries=c6,0 end if c1.tries>=3 then return
'Phone stalled / toggle queue to retry'end c1.nextCheck=c8+1.5 c1.tries+=1 if
type(firesignal)~='function'or not pcall(firesignal,c6.Activated,nil,1)then
return'Phone input unavailable'end return c7 end local function c6(c7)local c8=
aj.Character local c9=c8 and c8:FindFirstChild('HumanoidRootPart')local da=c8
and c8:FindFirstChildOfClass('Humanoid')if not c9 or not da or da.Health<=0 or
c9.Anchored or da.SeatPart then return'Waiting for transport'end local db,dc for
dd,de in ipairs({f,workspace})do for df,dg in ipairs(de:GetDescendants())do if
dg:IsA('BillboardGui')and dg.Enabled then local dh=dg.Adornee or dg.Parent local
di if dh:IsA('Attachment')then di=dh.WorldPosition elseif dh:IsA('BasePart')then
di=dh.Position elseif dh:IsA('Model')then di=dh:GetPivot().Position end if di
and(di-c9.Position).Magnitude<=300 then for dj,dk in ipairs(dg:GetDescendants())
do if dk:IsA('TextLabel')and dk.Visible then local dl=b_.normalize(dk.Text):
gsub('%s','')if dl:find('leavesin',1,true)or dl:find('leavingin',1,true)or dl:
find('ijichi',1,true)then local dm=(di-c9.Position).Magnitude if not dc or dm<dc
then db,dc=di,dm end end end end end end end end c1.nextCheck=c7+1.5 if not db
then return nil end if dc>4 then da:MoveTo(db)end return'Boarding / '..math.
floor(dc)..' st'end local function c7(c8)if c8<(c1.nextTap or 0)then return
false end c1.nextTap=c8+0.12 local c9=f:FindFirstChild('MissionCover')local da=f
:FindFirstChild('Loading')local db=f:FindFirstChild('Missions')local dc=db and
db:FindFirstChild('Root')local dd=dc and dc:FindFirstChild('Talk')if(c9 and c9.
Enabled)or(da and da.Enabled)or aj.GameplayPaused or(dc and c3(dc:
FindFirstChild('Objectives')))then c1.dialogueUntil,c1.sawDialogue=nil,false
return false end local de=f:FindFirstChild('Phone')local df=de and de:
FindFirstChild('Screen',true)local dg=df and df:FindFirstChild('Call')local dh=
c3(dg)local di=dh and c4(dg,'ijichi')local dj=di and c3(dg:FindFirstChild(
'HangupHit'))and not c3(dg:FindFirstChild('AnswerHit'))local dk=dd and dd:
FindFirstChild('WordE',true)local dl=c3(dk)and b_.normalize(dk.Text)=='next'and
c4(dd,'ijichi')and(not dh or di)if not dj and not dl then if c1.sawDialogue then
c1.sawDialogue,c1.dialogueUntil,c1.nextCheck=false,nil,c8 c1.transport=c8+12 end
return false end c1.sawDialogue=true c1.nextCheck=c8+0.2 if not d:IsKeyDown(Enum
.KeyCode.E)then local dm=bH(false,0x45)c2.Text=dm or'Skipping Ijichi dialogue'
end return true end local function c8(c9)local da=f:FindFirstChild(
'MissionCover')local db=f:FindFirstChild('MissionMarkers')local dc=f:
FindFirstChild('Missions')local dd=dc and dc:FindFirstChild('Objectives',true)
local de=db and db:GetAttribute('Job')local df=db and db:GetAttribute('Phase')
local dg=workspace:FindFirstChild('World')local dh=dg and dg:FindFirstChild(
'Missions')local di=aj:GetAttribute('MissionWith')local dj=de and de~=''and df~=
'done'and df~='failed'and df~='complete'and df~='return'and dh and(dh:
FindFirstChild(de..'_'..aj.UserId)or(di and dh:FindFirstChild(de..'_'..tostring(
di))))local dk=f:FindFirstChild('Loading')local dl=(da and da.Enabled)or(dk and
dk.Enabled)or aj.GameplayPaused if dl or dj or c3(dd)then c1={enabled=true,
nextCheck=c9+0.5}return dl and'Loading world'or'Mission active'end local dm=aj.
Character local dn=dm and dm:FindFirstChild('HumanoidRootPart')local dp=dm and
dm:FindFirstChildOfClass('Humanoid')if not dn or not dp or dp.Health<=0 or dn.
Anchored or dp.SeatPart then c1.readySince,c1.readyRoot=nil,nil return
'Waiting for world'end if c1.readyRoot~=dn then c1.readyRoot,c1.readySince=dn,c9
c1.transport,c1.previous,c1.waiting=nil,nil,nil end if c9-c1.readySince<3 then
return'Waiting for world'end if b2 or cg or b1.enabled or aD or au then return
'Queue paused'end local dq=f:FindFirstChild('Phone')local dr=dq and dq:
FindFirstChild('Root')local ds=dr and dr:FindFirstChild('Device')local dt=ds and
ds:FindFirstChild('Screen')if not dt then return'Waiting for phone'end local du=
dt:FindFirstChild('Call')local dv=dt:FindFirstChild('App')local dw=dt:
FindFirstChild('Home')if c3(du)then if c1.transport and not c3(du:
FindFirstChild('AnswerHit'))then return'Call accepted'end if not c4(du,'ijichi')
then return'Other call / paused'end local dx=c5(du:FindFirstChild('AnswerHit'),
'Answering Ijichi',c9)if dx=='Answering Ijichi'then c1.transport=c9+12 c1.
dialogueUntil,c1.nextTap,c1.sawDialogue=c9+45,c9,false end return dx end local
dx=dv and dv:FindFirstChild('ClockInHit')local dy=c3(dx)and c4(dx,'clock in')if
dy or(c3(dv)and(c4(dv,'clock out')or c4(dv,'waiting for a job')))then c1.
transport,c1.dialogueUntil=nil,nil elseif c1.transport or(c9>=(c1.nextPickupScan
or 0)and c3(dv)and c4(dv,'on a job'))then c1.nextPickupScan=c9+3 local dz=c6(c9)
if dz then return dz end if c1.transport and(c9<c1.transport or(c1.sawDialogue
and c1.dialogueUntil))then return"Waiting for Ijichi's car"end c1.transport,c1.
dialogueUntil,c1.previous=nil,nil,nil c1.nextCheck=c9+0.5 end if not dy and c3(
dv)and(c4(dv,'waiting for a job')or c4(dv,'clock out'))then c1.waiting,c1.
previous=c9+5,nil return'Queued / waiting for call'end if not c3(dt)then if c1.
waiting and c9<c1.waiting then return'Queued / waiting for call'end local dz=dr:
FindFirstChild('PhoneButton')return c5(dz and dz:FindFirstChild('Hit'),
'Opening phone',c9)end if c3(dw)then if not c4(dw,'jujutsu tech')then return
'Jujutsu Tech unavailable'end return c5(dw:FindFirstChild('AppHit'),
'Opening Jujutsu Tech',c9)end if c3(dv)then if dy and c4(dv,'jujutsu tech')then
return c5(dx,'Clocking in',c9)end return'Checking assignment'end local dz=dt:
FindFirstChild('Messages')if c3(dz)then return c5(dz:FindFirstChild('BackHit'),
'Opening phone home',c9)end return'Open the phone home screen'end R(bZ,
'Auto queue mission',false,function(c9)c1={enabled=c9,nextCheck=0}if c2 then c2.
Text=c9 and'Checking phone'or'Queue off'end end)c2=L(bZ,'Queue off')table.
insert(F,bv.Heartbeat:Connect(function()local c9=os.clock()if not c1.enabled
then return end if c7(c9)or c9<c1.nextCheck then return end c1.nextCheck=c9+0.5
local da,db=pcall(c8,c9)c2.Text=da and db or'Phone changed / retrying'end))end
b0=L(bZ,'Play off')R(bZ,'Auto play mission',false,function(c1)if c1 then b1.
stop()end if b_.enabled==c1 then return end if c1 then if b2 then N[
'Enable farm'].set(false)end if cg then N['Boss farm'].set(false)end else cV(
true)end b_.clear()b_.enabled=c1 b0.Text=c1 and'Waiting for mission'or'Off'b4,b7
,cq=nil,true,{}cX()end)R(bZ,'Auto explore',true,function(c1)b_.explore=c1 if not
c1 then b_.halt()end end)local function c1(c2)return c2 and c2.Position.Y-bx>
workspace.FallenPartsDestroyHeight+2 end local function c2(c3,c4)local c5=O.
activeFarm()local c6 if c5.follow or c4 then c6=cW()if b1.enabled then table.
clear(c5.skills)for c7,c8 in ipairs(c6)do c5.skills[c8]=true end end for c7,c8
in pairs(bQ)do if c8.follow then for c9,da in ipairs(c6)do c8.skills[da]=true
end end end end if b_.enabled and b_.phase and c3 and not(b4 and b_.invader(b4))
then local c7=bq()for c8,c9 in ipairs(c7 and c7:GetChildren()or{})do if b_.
invader(c9)then local da=br(c9,true)if c1(da)and not b_.civilianNear(da.Position
)then b4=c9 break end end end end if not c4 and(b4 or not c3)then return end
local c7,c8={},{}local c9=0 local da,db=nil,math.huge local dc=bq()if dc then
for dd,de in ipairs(dc:GetChildren())do local df,dg=br(de,true)if c1(df)then
local dh=bt(de,dg)if c4 then if not c8[dh]then table.insert(c7,dh)end c8[dh]=(c8
[dh]or 0)+1 c9+=1 end local di=b_.enabled and b_.matches(de,dh)or b2 and(b3==''
or dh==b3)if di and c3 and not b4 then local dj=(df.Position-c3).Magnitude if b_
.enabled and b_.invader(de)then if b_.civilianNear(df.Position)then dj=math.huge
end elseif b_.enabled and(b_.phase=='pursuit'or b_.phase=='objective')then if de
:GetAttribute('Faction')=='CurseUser'then dj+=10000 end if b_.civilianNear(df.
Position)then dj=math.huge end end if dj<db then da,db=de,dj end end end end end
if da then b4=da end if not c4 then return end table.sort(c7,function(dd,de)
return dd:lower()<de:lower()end)table.clear(cw)for dd,de in ipairs(c7)do cw[de]=
de..' ('..c8[de]..')'end table.insert(c7,1,'')cw['']='Any NPC ('..c9..')'cz(c7,{
[b3]=true})bL.Text='Select NPC'bO.Text=cw[b3]or(b3..' (0)')local dd=c6 cB(dd,b8)
local de={}for df,dg in ipairs(dd)do if b8[dg]then table.insert(de,dg)end end cZ
.Text=#dd>0 and#de==#dd and'Deselect All Skills'or'Select All Skills'ca.Text=#dd
>0 and'Skills to use'or'No skills loaded'cd.Text=#de>0 and table.concat(de,', ')
or'No skills selected'local df=bI(aj.Character)bU.Text=df==nil and
'Weapon unknown'or(df and'Weapon equipped'or'Weapon unequipped')end local c3=0
local c4=-math.huge do local c5=K(ae,1,'PvP')local c6,c7,c8=aa(c5,
'Select player')b1.status=L(c5,'Select a player')function b1.stop()if b1.enabled
then b1.switch.set(false)end end function b1.visible(c9)local da=bn[c9]if not aX
.Players or not o.Enabled or not bf.Visible or not da or not da.onScreen then
return end if not da.glow.Enabled and not(da.group.Visible and(da.count>0 or da.
box.Visible or da.bar.Visible or da.Name.Visible or da.Distance.Visible or da[
'Health %'].Visible or da['Permadeath indicator'].Visible))then return end local
db=da.glow.Adornee if db and db:IsDescendantOf(workspace)and db~=aj.Character
then return db end end function b1.resolve()local c9=b1.player local da=c9 and
b1.visible(c9)if not c9 or c9==aj or c9.Parent~=_ or not da or da==aj.Character
or not da:IsDescendantOf(workspace)then return end local db=da:
FindFirstChildOfClass('Humanoid')local dc=da:FindFirstChild('HumanoidRootPart')
if db and db.Health>0 and dc and dc:IsA('BasePart')and dc.Position.Y-bx>
workspace.FallenPartsDestroyHeight+2 then return dc,c9.Name,da end end local c9
local da=cx(c7,function(da)local db=_:FindFirstChild(da)if not db or not db:IsA(
'Player')or db==aj or not b1.visible(db)then return end if b1.player~=db then b1
.stop()b1.player=db b1.status.Text='Ready'end c6.Text='@'..db.Name c7.Visible,c8
.Text=false,'+'c9()end)local db c9=function(dc)local dd={}for de,df in ipairs(_:
GetPlayers())do if df~=aj and df~=dc and b1.visible(df)then table.insert(dd,df.
Name)end end table.sort(dd)local de=table.concat(dd,'|')..':'..(b1.player and b1
.player.Name or'')if db==de then return end db=de local df={}if b1.player then
df[b1.player.Name]=true c6.Text=b1.visible(b1.player)and('@'..b1.player.Name)or
'Target not visible'end da(dd,df)if not b1.player then c6.Text=#dd==0 and
'No visible players'or'Select player'end end b1.refresh=c9 R(c5,'Enable PvP',
false,function(dc)if dc and(not b1.player or b1.player.Parent~=_ or not b1.
visible(b1.player))then b1.switch.set(false)b1.status.Text=
'Select a player first'return end if dc==b1.enabled then return end if dc then
if b2 then N['Enable farm'].set(false)end if cg then N['Boss farm'].set(false)
end if b_.enabled then N['Auto play mission'].set(false)end av()aN=nil else cV(
true)end b1.enabled=dc b4,cq,b7=nil,{},true c4=-math.huge cN=0 cX()b1.status.
Text=dc and'Waiting for player'or'Off'end)R(c5,'Overwrite retreat on low health'
,true,function(dc)b1.respectRetreat=dc end)L(c5,
'On pauses PvP during low-health retreat.')b1.switch=N['Enable PvP']N[
'Enable PvP']=nil table.insert(F,_.PlayerAdded:Connect(function()c9()end))table.
insert(F,_.PlayerRemoving:Connect(function(dc)if b1.player==dc then b1.stop()b1.
player=nil b1.status.Text='Player left'end c9(dc)end))c9()end local c5 local 
function c6(c7,c8)if not bW then return end local c9=bI(c7)if c9==true then c5=
nil return end if c9==nil then return end if c8-c4>=bB then local da=bH(false,bD
)if da then return da end c4=c8 c5='Drawing weapon'end return c5 or
'Waiting for weapon'end local c7,c8=0,0 local function c9()local da=aj:
FindFirstChildOfClass('PlayerGui')local db=da and da:FindFirstChild(
'DeathScreen')if not db or not db.Enabled then c8,c7=0,0 return false end if not
cY()then return true end if os.clock()<c7 then return true end c7=os.clock()+0.4
for dc,dd in ipairs(db:GetDescendants())do if dd:IsA('GuiButton')and dd.Name==
'Continue'and dd.Active and dd.Interactable and dd.AbsoluteSize.X>0 and dd.
AbsoluteSize.Y>0 then local de=dd while de and de~=db do if de.Name=='Templates'
or(de:IsA('GuiObject')and not de.Visible)then break end de=de.Parent end local
df=dd:FindFirstChild('Word',true)local dg=df and df:IsA('TextLabel')and df.Text
or(dd:IsA('TextButton')and dd.Text)if de==db and dg=='Continue'then c7=os.clock(
)+1.5 c8+=1 if type(firesignal)=='function'then if c8%2==1 then pcall(firesignal
,dd.Activated,nil,1)else pcall(firesignal,dd.MouseButton1Click)end end break end
end end return true end local function da()if b1.enabled then local db,dc,dd=b1.
resolve()if b4==dd then return db,dc end return end local db=bq()if not b4 or
not db or b4.Parent~=db then return end local dc,dd=br(b4,true)if not c1(dc)then
return end local de=bt(b4,dd)if b_.enabled then if b_.matches(b4,de)then return
dc,de end return end if cg or b3==''or de==b3 then return dc,de end end local 
function db(dc)local dd=aj:FindFirstChildOfClass('PlayerGui')local de=dd and dd:
FindFirstChild('BossBar')if not de or not de.Enabled then return false end local
df=de:FindFirstChild('BossName',true)if not df or not df:IsA('TextLabel')then
return false end local dg=df while dg and dg~=de do if dg:IsA('GuiObject')and
not dg.Visible then return false end dg=dg.Parent end local dh=df.Text:gsub(
'<.->',''):lower():match('^%s*(%w+)')local di=dc:GetAttribute('Boss')return dh==
ch:lower()and(dc:GetAttribute('BossId')==dh or(type(di)=='string'and di:lower():
match('^%w+')==dh))end local function dc(dd,de)if not dd.Enabled or not dd:
IsDescendantOf(workspace)then return end local df=dd.ObjectText:lower()if dd.
ActionText:lower()~='break the seal'or not df:find('remnant',1,true)or not df:
find(ch:lower(),1,true)then return end local dg=dd.Parent local dh if dg:IsA(
'Attachment')then dh=dg.WorldPosition elseif dg:IsA('BasePart')then dh=dg.
Position elseif dg:IsA('Model')then dh=dg:GetPivot().Position end if dh and(dh-
de).Magnitude<=35 then return dh end end local function dd(de,df)local dg=cu cS(
)cv()b4,co,ci=nil,nil,de local dh={}local function di(dj)if dj:IsA(
'ProximityPrompt')then dh[dj]=true end end ct={center=dg,drops=dh,deadline=df+6,
nextTry=df,attempts=0}ct.listener=workspace.DescendantAdded:Connect(di)for dj,dk
in ipairs(workspace:GetDescendants())do di(dk)end de.AssemblyLinearVelocity=
Vector3.zero de.AssemblyAngularVelocity=Vector3.zero de.CFrame=CFrame.new(dg+
Vector3.yAxis*2)cf.Text='Waiting for remnants'bV.Text=cf.Text end local function 
de(df,dg)if dg>=ct.deadline or(ct.tried and not dc(ct.tried,ct.center))or(ct.
attempts>=3 and not cj and dg>=ct.nextTry)then cv()bV.Text='Returning to '..ch
return end if cj then if dg>=ck then cp()ct.nextTry=dg+0.8 end return end if dg<
ct.nextTry then return end ct.nextTry=dg+0.2 local dh,di,dj for dk in pairs(ct.
drops)do local dl=dc(dk,ct.center)if dl and(not dj or(dl-ct.center).Magnitude<dj
)then dh,di,dj=dk,dl,(dl-ct.center).Magnitude end end if not dh then return end
local dk=dh.MaxActivationDistance if(df.Position-di).Magnitude>dk*0.85 then df.
AssemblyLinearVelocity=Vector3.zero df.CFrame=CFrame.new(di+Vector3.new(0,0.6,
0.6)*math.min(3,dk*0.75))return end ct.attempts+=1 if pcall(function()dh:
InputHoldBegin()end)then cj,ct.tried=dh,dh ck=dg+dh.HoldDuration+0.15 ct.
deadline=math.max(ct.deadline,ck+1)cf.Text='Breaking the seal'bV.Text=cf.Text
end end local function df(dg)local dh=os.clock()if ci~=dg then cv()ci=dg if b5~=
dg then b5,b6=dg,dg.CFrame end cs(dg)cl=dh+0.4 return false end local di=bq()if
not b4 and dh>=cl then cl=dh+0.5 for dj,dk in ipairs(di and di:GetChildren()or{}
)do local dl=dk:GetAttribute('BossId')or dk:GetAttribute('ChallengeBoss')local
dm=dk:GetAttribute('Boss')if(dl==ch:lower()or(type(dm)=='string'and dm:lower():
match('^%w+')==ch:lower()))and br(dk,true)then b4=dk cl=dh break end end end
local dj=b4 local dk=dj and di and dj.Parent==di and br(dj,true)if not c1(dk)
then if cu then dd(dg,dh)return false end if dj then cS()cv()b4=nil dg.CFrame=ap
[ch]ci=dg cl=dh+1 end cf.Text='Waiting for '..ch return false end local dl=dk:
FindFirstChild('ChallengePrompt')local dm=dl and dl:FindFirstChild('Challenge')
local dn=dm and dm:IsA('ProximityPrompt')and dm.Enabled local dp=dj:
GetAttribute('BossHeld')local dq=db(dj)if not dq and cn==dj and dp==true and dn
then if cu then dd(dg,dh)return false end cn,cm,co=nil,nil,nil end if dq or cn==
dj or dp==false or(dp==nil and not dn and(cm==dj or co==dj))then cu=dk.Position
cn,co=dj,dj cp()cf.Text='Fighting '..ch return true end if cC then cS()dg.CFrame
=ap[ch]end if not dn then cp()cf.Text='Waiting for Challenge'bV.Text=
'Waiting for '..ch return false end local dr=dl:IsA('Attachment')and dl.
WorldPosition or dk.Position if cj and(cj~=dm or(dg.Position-dr).Magnitude>dm.
MaxActivationDistance)then cp()cl=dh+0.5 end if cj then if dh>=ck then cm=dj cp(
)cl=dh+2 cf.Text='Waiting for hostility'end elseif dh>=cl then if(dg.Position-dr
).Magnitude>dm.MaxActivationDistance*0.8 then local ds=dk.CFrame.LookVector*
Vector3.new(1,0,1)if ds.Magnitude<0.01 then ds=Vector3.zAxis end local dt=dk.
Position+ds.Unit*math.min(4,dm.MaxActivationDistance*0.5)dg.
AssemblyLinearVelocity=Vector3.zero dg.CFrame=CFrame.lookAt(dt,dk.Position)cl=dh
+0.25 cf.Text='Approaching '..ch else cl=dh+2 if pcall(function()dm:
InputHoldBegin()end)then cm=dj cj=dm ck=dh+dm.HoldDuration+0.1 cf.Text=
'Holding Challenge'end end end return false end function O.recoverStall(dg,dh,di
)local dj=O.damageWatch local dk=b4 and b4:FindFirstChildOfClass('Humanoid')if
not dk or dk.Health<=0 or not(bX or b9 or bY)or bG(true)then table.clear(dj)
return end if dj.hum~=dk or dj.root~=dh or dk.Health<dj.hp then dj.hum,dj.root,
dj.due=dk,dh,dg+5 dj.report=nil end if dj.last and dg-dj.last>1 then dj.due=dg+5
end dj.last,dj.hp=dg,dk.Health if dg<dj.due then return end dj.reportUntil=dg+
1.5 if da()~=di then b7=true return'Rechecking target'end local dl=by(di.CFrame)
local dm=(dh.Position-dl.Position).Magnitude>1 or dh.CFrame.LookVector:Dot(dl.
LookVector)<0.95 dj.due=dg+5 b7=true cN=0 if dm then return
'No damage / correcting position'end local dn=bI(dh.Parent)if dn==false then
return'No damage / weapon sheathed'end if dn==nil then return
'No damage / weapon unknown'end return'No damage / weapon drawn'end local 
function dg(dh)local di=dh and dh:FindFirstChild('HumanoidRootPart')local dj=dh
and dh:FindFirstChildOfClass('Humanoid')if cT and(cT.part~=di or not dj or dj.
Health<=0 or dh:GetAttribute('KnockedDown')~=true)then if not cT.drop and cT.
part==di and di.Parent and dj and dj.Health>0 then local dk=dj.MaxHealth>0 and
dj.Health*100/dj.MaxHealth>math.min(aB,99.99)and(not az.enabled or dj.Health*100
/dj.MaxHealth>=az.health)if not az.fly(cT,os.clock(),dk)then bV.Text=cT.
interrupted and'Rise interrupted'or(dk and'Descending'or'Waiting for recovery')
if cg then cf.Text=bV.Text end return true end end if cT.drop and cT.part==di
and dj and dj.Health>0 and di.Parent then di.CFrame=cT.origin di.
AssemblyLinearVelocity=Vector3.zero cq.pending=nil end cU()b7=true end if not dh
or dh:GetAttribute('KnockedDown')~=true or not dj or dj.Health<=0 then return
false end if not cT and b_.enabled and not b_.phase then return false end if not
cT then local dk=O.activeFarm()['When knocked']=='Reset'and cY()local dl if dk
and aD then if aD.part==di then dl=aD.origin end aG()elseif aD and aD.part==di
then cT,aD=aD,nil az.warn(nil,0)end b_.halt()cS()cp()b4=nil if not cT and(not di
or not di:IsA('BasePart')or di.Anchored or au)then return true end c4=-math.huge
if dk then di.AssemblyLinearVelocity=Vector3.zero di.AssemblyAngularVelocity=
Vector3.zero cT={part=di,origin=dl or di.CFrame,drop=true}cr(di)if dl then cq.
pending=dl.Position end cv()b5,b6=nil,nil di.CFrame=cT.origin-Vector3.yAxis*1000
else cT=cT or{part=di}end end az.knocking=true if not cT.drop then az.fly(cT,os.
clock(),false)end bV.Text=cT.drop and'Knocked - waiting for respawn'or(cT.
interrupted and'Rise interrupted'or'Knocked - rising / holding')if cg then cf.
Text=bV.Text end return true end local dh=false table.insert(F,bv.PreSimulation:
Connect(function(di)if(b2 or cg or b_.enabled)and dg(aj.Character)then return
end if aD and(b2 or cg or b_.enabled or b1.enabled)then b_.halt()cp()if b1.
enabled then b1.status.Text='Paused for retreat'end bV.Text=aD.interrupted and
'Rise interrupted'or'Low health - recovering'return end local dj=H==ah and x.
Visible if dj and not dh then b7=true end dh=dj if b_.enabled then local dk=os.
clock()if dk>=b_.nextRead then b_.nextRead=dk+0.4 local dl,dm,dn=b_.read()b_.
checkObjects(dk,dl,b4~=nil or aD~=nil)if not dl and b_.objectWatch and b_.
objectWatch.prompt then dl,dm='objective',f.MissionMarkers:GetAttribute('Job')
end if not dl then b_.nextRead=dk+1 end if dl=='pursuit'and b_.phase==dl and dn
==b_.stage then if b_.target~=dm then b_.target=dm b7=true end elseif dl~=b_.
phase or dm~=b_.target or dn~=b_.stage then b_.halt()cV(dl~=nil or cC~=nil)b4,b7
=nil,true if not dl then b_.clear()cq={}end b_.checked,b_.spot,b_.arrived,b_.
nextTravel={},nil,nil,nil b_.phase,b_.target,b_.stage=dl,dm,dn end end if not b_
.phase then b0.Text=b_.summary or'Waiting for mission'bV.Text=b_.summary and
'Paused / unsupported objective'or'Waiting for objective'return end end if not
b2 and not cg and not b_.enabled and not b1.enabled then if b5 then cV(true)end
b4=nil c3+=di if dj and(b7 or c3>=bC)then c2(nil,true)bV.Text='Idle'c3=0 end b7=
not dj return end local dk=aj.Character local dl=dk and dk:FindFirstChild(
'HumanoidRootPart')local dm=dk and dk:FindFirstChildOfClass('Humanoid')if cq.
root then if dl~=cq.root or not dm or dm.Health<=0 then cr(dl)elseif not cq.
pending and not aD and not au and dl.Position.Y>workspace.
FallenPartsDestroyHeight+2 then cq.last=dl.Position end end if(cg or O.
activeFarm()['Return after death'])and c9()then cr(dl)if b5 then cV(false)end
cv()b4=nil b7=true c4=-math.huge local dn=cY()and'Waiting for Continue'or
'Death screen - manual review'if cg then cf.Text=dn else bV.Text=dn end return
end if(cg or b_.enabled)and aj.GameplayPaused then if b_.enabled then b_.halt()
cS()return end cS()cp()cf.Text='Loading area'return end local dn=dl and dl:IsA(
'BasePart')and dm and dm.Health>0 and not dl.Anchored and not aD and not au and
not aN if b5 and b5~=dl then cV(false)b4=nil b7=true end if(b2 or b_.enabled or
b1.enabled)and dn then if cq.pending then if O.activeFarm()['Return after death'
]then dl.AssemblyLinearVelocity=Vector3.zero dl.AssemblyAngularVelocity=Vector3.
zero dl.CFrame=CFrame.new(cq.pending)bV.Text='Returned to death location'end b4=
nil b7=true cq={root=dl,last=dl.Position}return elseif not cq.root then cq={root
=dl,last=dl.Position}end end if b1.enabled then local dp,dq,dr=b1.resolve()if
not dn or dk:GetAttribute('KnockedDown')or aj.GameplayPaused then cS()b4=nil b1.
status.Text='Waiting for character'return end if dr~=b4 then cS()b4,b7=dr,true
end b1.status.Text=dr and('Fighting @'..b1.player.Name)or
'Paused / target not visible'end local dq,dr=da()if not cg and b4 and not dq
then b4=nil b7=true end c3+=di local ds=b_.enabled and not dq and dn and b_.
points and next(b_.points)and os.clock()>=(b_.nextTravel or 0)and os.clock()>=(
b_.nextTravelScan or 0)if ds then b_.nextTravelScan=os.clock()+0.15 end if b7 or
c3>=bC or ds then c3,b7=0,false c2(dn and dl.Position,dj)dq,dr=da()end if not dn
then if b_.enabled then b_.halt()end if cg then cv()cf.Text=
'Waiting for character'end if b5 then if(b2 or cg or b_.enabled or b1.enabled)
and dm and dm.Health>0 and not au then cS()else cV(false)end end b4=nil bV.Text=
b2 and'Farm paused'or'Idle'return end local dt=os.clock()local du if b_.enabled
then if b_.phase=='item'and b_.isEscort(b_.itemJob)then if b5 then cV(false)end
b4=nil b_.escortStep(dl,dt)bV.Text=b0.Text return end if not dq then if b5 then
cV(true)end local dv=b_.objectWatch if dv and dv.prompt and b_.validObject(dv.
prompt,dv.folder)then if b_.walker then b_.halt()end b_.stepItem(dl,dt,dv.prompt
)bV.Text=b0.Text return end if b_.phase=='item'then b_.stepItem(dl,dt)bV.Text=b0
.Text return end if b_.phase=='crowd'then b_.halt()local dw=b_.points and b_.
points.Crowd if dw and(dl.Position-dw.pos).Magnitude>26 then b_.visitCamp(dl,dt)
else b0.Text=b_.summary end bV.Text=b0.Text return end if b_.phase=='tundra'or
b_.phase=='pursuit'or b_.phase=='objective'or(b_.points and next(b_.points))then
b_.halt()bV.Text=b_.summary b_.visitCamp(dl,dt)return end b0.Text=b_.phase==
'forest'and b_.summary or b_.target and('Searching for '..b_.target)or
'Find the curse user'bV.Text=b_.explore and'Exploring'or'Waiting for target'b_.
walk(dm,dl,dt)return end b_.halt()if b_.phase=='item'and b_.holdingItem then b_.
releaseItem()end if b_.spot then b_.checked[b_.spot]=dt b_.spot,b_.arrived=nil,
nil end if b_.finishTarget(b4,dl,dq,dt)then return end b_.gripping=nil if b_.
guardTarget~=b4 or dt>=(b_.guardDue or 0)then b_.guardTarget,b_.guardDue=b4,dt+
0.15 b_.blocked=(b_.phase~='crowd'or b_.invader(b4)==true)and b_.civilianNear(dq
.Position)end if b_.blocked then if b5 then cV(true)end if b_.phase=='pursuit'or
b_.phase=='objective'or b_.invader(b4)then b4,b7=nil,true end b0.Text=
'Paused near civilian'bV.Text=b0.Text return end b0.Text=b_.invader(b4)and(
'Ambush / '..dr)or(b_.phase=='forest'or b_.phase=='tundra')and b_.summary or(
'Hunting '..(b_.phase=='pursuit'and b4:GetAttribute('Faction')or dr))end if cg
and ct then if ci~=dl then cv()else de(dl,dt)return end end if cg or dq then du=
c6(dk,dt)end if cg then if not df(dl)then return end dq,dr=da()end if not dq
then if b5 then cV(true)end bV.Text=b1.enabled and'Waiting for player'or
'Waiting for NPC'return end if not b5 then b5,b6=dl,dl.CFrame end if not du and
not b1.enabled then du=O.recoverStall(dt,dl,dq)end cH(dk,dm,dl,dq)O.farmTarget=
b4 if du then cL()cR()else du=cM(dt)if bY and b_.phase~='crowd'then cP()else cR(
)end end if du and du:find('^No damage')then O.damageWatch.report=du end bV.Text
=du or(dt<(O.damageWatch.reportUntil or 0)and O.damageWatch.report)or('Farming '
..(b_.enabled and b_.phase=='forest'and b4:GetAttribute('Faction')or dr))end))
table.insert(F,bv.PostSimulation:Connect(function()if not cC or not(b2 or cg or
b_.enabled or b1.enabled)or not b4 or aD or aN or au then return end local di=aj
.Character if not di or cC.Parent~=di or cC.Health<=0 then return end local dj=
di:FindFirstChild('HumanoidRootPart')if not dj or dj~=b5 or dj.Anchored then
return end local dk=da()if not dk then return end for dl in pairs(cE)do if dl.
CanCollide and dl:IsDescendantOf(di)then dl.CanCollide=false end end cG(dj,dk)
end))o.Destroying:Connect(function()b_.clear()b_.enabled=false b1.enabled=false
b2,cg=false,false cv()cV(true)end)table.insert(F,aj.CharacterRemoving:Connect(
function(di)if b_.enabled then b_.halt()b_.nextRead=0 end cU()if cq.root and cq.
root.Parent==di then cr(cq.root)end cv()c4=-math.huge cV(false)b4=nil b7=true
end))c2(nil,true)end local function bu(bv,bw,bx,by,bz,bA)local bB=by and by:
FindFirstChildOfClass('Humanoid')local bC=bz and(bz.Position-bx).Magnitude local
bD=bn[bv]if not bC or not a0(bA,bC)or(bB and bB.Health<=0)then if bD then bo(bv)
end return end local bE,bF=bw:WorldToScreenPoint(bz.Position)if not bF and not
ak.Highlight then if bD then bD.onScreen=false bD.group.Visible=false bD.glow.
Enabled=false end return end if not bD then bD=bg(bf)bD.glow=n('Highlight',
workspace,{FillTransparency=0.55,OutlineTransparency=0.1,DepthMode=Enum.
HighlightDepthMode.AlwaysOnTop})bn[bv]=bD end bD.onScreen=bF bD.glow.Adornee=by
bD.glow.Enabled=ak.Highlight==true bD.glow.FillColor=k.Highlight bD.glow.
OutlineColor=k.Highlight if not bF then bD.group.Visible=false return end local 
function bG(bH)local bI=bw:WorldToScreenPoint(bH)if bI.Z>0 then return Vector2.
new(bI.X,bI.Y)end end local bH=5.3 if bB and bB.RigType==Enum.HumanoidRigType.
R15 then bH=math.max(4,2*bB.HipHeight+bz.Size.Y)end local bI=bB and math.clamp(
bB.Health/math.max(1,bB.MaxHealth),0,1)local bJ=bv==by and bt(by,bB)or bv.Name
bk(bD,by,bz.CFrame*CFrame.new(0,-0.4,0),Vector3.new(bz.Size.X*2.1,bH,bz.Size.Z*
1.5),bG,o.AbsoluteSize,bJ,bC,bI,bv:GetAttribute('LifeMode'))end local bv=math.pi
+0.26 table.insert(F,game:GetService('RunService').RenderStepped:Connect(
function(bw)if H==af and x.Visible then if aU then bv=(bv+math.rad(20)*bw)%(2*
math.pi)end a7:PivotTo(CFrame.Angles(0,bv,0))for bx,by in pairs(bb)do bx.Color=
ak.Highlight and by:Lerp(k.Highlight,0.6)or by end bk(bl,a7,a7:GetPivot(),
Vector3.new(4.2,5.35,1.55),bm,Vector2.new(242,288),'Player',42,aV/100,'preview')
end local bx=workspace.CurrentCamera local by=aj.Character and aj.Character:
FindFirstChild('HumanoidRootPart')O.drawMarker(bx,by)local bz=false for bA,bB in
pairs(ak)do if bB then bz=true break end end if not bz or not bx then for bA in
pairs(bn)do bo(bA)end O.pvp.refresh()return end local bA=bq()local bB=by and by.
Position or bx.CFrame.Position local bC,bD={},{}for bE,bF in ipairs(_:
GetPlayers())do if bF.Character then bD[bF.Character]=true end if bF~=aj then
local bG,bH=bp(bF,bA)if bG then bD[bG]=true end if aX.Players and bH then bC[bF]
=true bu(bF,bx,bB,bG,bH,'Players')end end end local function bE(bF,bG)if not bF
then return end for bH,bI in ipairs(bF:GetChildren())do local bJ=not bD[bI]and
br(bI,false)if bJ then bC[bI]=true local bK=bG=='Entities'and bI:GetAttribute(
'Boss')and'Bosses'or bG bu(bI,bx,bB,bI,bJ,bK)end end end if aX['Quest NPCs']then
bE(workspace:FindFirstChild('StoryPeople'),'Quest NPCs')end if aX.Entities then
bE(bA,'Entities')end for bF in pairs(bn)do if not bC[bF]then bo(bF)end end O.pvp
.refresh()end))local bw=am..'/autoload.txt'local bx,by local bz=table.clone(k)
local bA=P(X,'New config name')local bB,bC,bD=aa(X,'Saved configs')local bE={}
local function bF(bG)assert(ao(bG))return am..'/profile_'..bG..'.json'end local 
function bG()local bH={}for bI,bJ in pairs(k)do if typeof(bJ)=='Color3'then bH[
bI]=bJ:ToHex()end end return{version=1,colors=bH}end local function bH()local bI
=bG()bI.farms=O.saveFarms()bI.values={}for bJ,bK in pairs(N)do bI.values[bJ]=bK.
get()end return bI end local function bI(bJ)assert(bJ.version==1 and type(bJ.
colors)=='table')local bK=table.clone(bz)bK.Font=k.Font for bL,bM in pairs(bJ.
colors)do if typeof(bz[bL])=='Color3'or bL=='Slider'or bL=='Button'then assert(
type(bM)=='string'and#bM==6 and bM:match('^%x+$'))bK[bL]=Color3.fromHex(bM)end
end return bK end do local bJ=K(T,2,'Theme presets')bJ.Parent.LayoutOrder=-1
local bK=P(bJ,'Palette name')local bL=L(bJ,'Only colors are saved.')local bM,bN,
bO=aa(bJ,'Apply palette')local function bP(bQ,bR)M(bN,bQ,function()local bS=k.
Font k=table.clone(bR)k.Font=bS s()bN.Visible=false bO.Text='+'bL.Text=
'Applied '..bQ end)end bP('Default colors',bz)local bQ,bR=aS('palette',function(
bQ,bR)assert(bR.colors and bR.colors.Background and bR.colors.Secondary)bP(bQ,
bI(bR))end)aT(bJ,'Save palette',bK,bL,bR,function()if bK.Text:lower():match(
'^%s*default colors%s*$')then return nil,'Choose another name.'end return bG()
end)local bS,bT=pcall(bQ)if not bS then bL.Text='Palette storage unavailable.'
elseif bT>0 then bL.Text='Skipped '..bT..' invalid palettes.'end end local 
function bJ(bK)assert(type(bK.values)=='table')local bL=bI(bK)local bM={[
'Enable farm']=false,['Auto equip weapon']=false,['Auto M1']=false,['Use skills'
]=false,['Visual range']=aZ,['Retreat on low health']=false,['Health threshold']
=25,['Stay time']=10,Superdash=false,['Step distance']=3,['Step interval']=50,[
'Dash time']=25,Players=true,['Quest NPCs']=false,Entities=false}if bK.values[
'Farm target']==nil then bK.values['Enable farm']=false end for bN in pairs(a_)
do bM[bN..' range']=bK.values['Visual range']or aZ end bM['No Slow / Stun']=bK.
values['TP Walk']==true bM['Time BF']=false bM['CFrame Fly']=false bM[
'Flight speed']=60 bM['Active features']=false bM['Target badge']=false bM[
'Directional marker']=false bM['Recovery threshold']=false bM['Rearm health']=45
bM['Return warning']=false bM.Style='Linear'bM['Farm target']=''bM[
'Auto play mission']=bK.values['Auto Mission']==true bM['Auto queue mission']=
false bM['Auto explore']=true bM['Boss farm']=false bM.Boss=aq[1]bM['Depth']=7
bK.values['When knocked']=O.knockChoice(bK.values['When knocked'])if bK.values[
'Retreat on low health']==nil then bK.values['Retreat on low health']=bK.values[
'Pause on low health']or bK.values['Retreat to safezone']end bM['Life mode']=
'Infinite lives'bM['When knocked']='Go to safezone'bM['Auto Crit']=true bM[
'Return after death']=true bM['Overwrite retreat on low health']=true bM.Scope=
'All farms'for bN,bO in pairs(bM)do if bK.values[bN]==nil then bK.values[bN]=bO
end end for bN,bO in pairs(N)do assert(bO.valid(bK.values[bN]))end local bN=O.
readFarms(bK.farms,bK.values)k=bL Q=true local bO,bP=pcall(function()for bO,bP
in pairs(N)do bP.set(bK.values[bO])end O.loadFarms(bN)end)Q=false if not bO then
error(bP)end s()end local function bK(bL)bx=bL bB.Text=bL or c('Saved configs')
bC.Visible=false bD.Text='+'end local function bL()local bM={}for bN,bO in
ipairs(listfiles(am))do local bP=bO:gsub('\\','/'):match('([^/]+)$')bP=bP and bP
:match('^profile_(.+)%.json$')if ao(bP)then table.insert(bM,bP)end end table.
sort(bM,function(bN,bO)return bN:lower()<bO:lower()end)for bN,bO in ipairs(bM)do
if not bE[bN]then bE[bN]=M(bC,bO,function(bP)bK(bP.Text)end)end bE[bN].Text=bO
bE[bN].Visible=true end for bN=#bM+1,#bE do bE[bN].Visible=false end return bM
end local bM,bN local function bO(bP)local bQ,bR=pcall(bP)bM.Text=bQ and bR or
'Config error. Check file and storage.'end local function bP()local bQ=bA.Text:
match('^%s*(.-)%s*$')if not ao(bQ)then return
'Use 1-20 letters, numbers, spaces, - or _.'end for bR,bS in ipairs(bL())do if
bS:lower()==bQ:lower()then return'Already saved. Use Overwrite.'end end if
isfile(bF(bQ))then return'Already saved. Use Overwrite.'end an(bF(bQ),al:
JSONEncode(bH()))bL()bK(bQ)bA.Text=''return'Saved '..bQ end local function bQ()
if not bx then return'Select a saved config.'end bJ(al:JSONDecode(readfile(bF(bx
))))return'Loaded '..bx end local function bR()if not bx or not isfile(bF(bx))
then return'Select a saved config.'end local bS=bF(bx)local bT=readfile(bS)local
bU=al:JSONEncode(bH())an(bS..'.bak',bT)if not pcall(an,bS,bU)then an(bS,bT)
return'Write failed. Original restored.'end return'Updated '..bx end local 
function bS(bT)if bT and not isfile(bF(bT))then return'Config missing.'end an(bw
,bT or'-')by=bT bN.Text='Autoload  /  '..(bT or'Off')return bT and
'Autoload enabled'or'Autoload disabled'end M(X,'Save new',function()bO(bP)end)M(
X,'Load selected',function()bO(bQ)end)M(X,'Overwrite selected',function()bO(bR)
end)M(X,'Set as autoload',function()if bx then bO(function()return bS(bx)end)
else bM.Text='Select a saved config.'end end)M(X,'Disable autoload',function()
bO(function()return bS(nil)end)end)bN=L(X,'Autoload  /  Off')bM=L(X,'')bB.
Activated:Connect(function()if bC.Visible then bO(function()return#bL()==0 and
'No saved configs yet.'or'Select a config, then Load.'end)end end)local function 
bT()if not isfolder(am)then makefolder(am)end local bU=bL()local bV=isfile(bw)
and readfile(bw)or'-'if bV~='-'then if not table.find(bU,bV)then return
'Autoload config missing.'end by=bV bN.Text='Autoload  /  '..bV bK(bV)local bW=
bQ()O.startup=bV return bW end return#bU==0 and'Enter a name to save.'or
'Select a config, then Load.'end do local bU=t(o,i(208,30),j(1,-14,0.5,0),m)bU.
Name='ActiveFeatures'bU.AnchorPoint=Vector2.new(1,0.5)bU.Visible=false bU.ZIndex
=2 local bV=n('UIStroke',bU,{Color=m})local bW=t(bU,j(1,0,0,1),nil,m)local bX=u(
bU,'',i(208,28),i(0,1),true)bX.TextXAlignment=Enum.TextXAlignment.Left bX.
TextSize=15 local bY=u(bX,'-',i(24,28),i(180,0))local bZ=n('ScrollingFrame',bU,{
Size=i(204,0),Position=i(2,29),BackgroundTransparency=1,BorderSizePixel=0,
ScrollBarThickness=3,ScrollingDirection=Enum.ScrollingDirection.Y})local b_=u(bZ
,'',i(185,20),i(8,2))b_.TextXAlignment=Enum.TextXAlignment.Left b_.
TextYAlignment=Enum.TextYAlignment.Top b_.TextSize=14 b_.TextTruncate=Enum.
TextTruncate.None b_.LineHeight=1.22 local b0=false r(function()bU.
BackgroundColor3=k.Background:Lerp(l,0.065)bV.Color=k.Background bW.
BackgroundColor3=k.Secondary bY.TextColor3=k.Secondary bZ.ScrollBarImageColor3=k
.Secondary bX.TextColor3=k.Secondary end)local function b1()bU.Visible=O.show==
true if not bU.Visible then return end local b2={}local function b3(b4,b5)if N[
b4].get()then table.insert(b2,b5 or c(b4))end end b3('Retreat on low health',
'Health pause')b3('Superdash')b3('No Slow / Stun')b3('Time BF')if O.flying then
b3('CFrame Fly')end if au then table.insert(b2,'Travel tween')end if O.pvp.
enabled then table.insert(b2,'PvP')end b3('Boss farm')b3('Auto queue mission')
b3('Auto play mission')if N['Enable farm'].get()or N['Boss farm'].get()or N[
'Auto play mission'].get()then if N['Enable farm'].get()then table.insert(b2,O.
farmTarget and'NPC farm'or'NPC farm (waiting)')end if O.farmTarget then local b4
=O.activeFarm()for b5,b6 in ipairs({'Auto equip weapon','Auto M1','Auto Crit',
'Use skills'})do if b4[b6]then table.insert(b2,b6=='Auto equip weapon'and
'Auto equip'or b6)end end b3('Target badge')b3('Directional marker')end end if
aX.Players or aX.Entities or aX['Quest NPCs']then local b4={}for b5,b6 in pairs(
ak)do if b6 then table.insert(b4,c(b5))end end table.sort(b4)for b5,b6 in
ipairs(b4)do table.insert(b2,b6)end end bX.Text='  Active features  '..#b2 bY.
Text=b0 and'+'or'-'bZ.Visible=not b0 b_.Text=#b2>0 and table.concat(b2,'\n')or
'None enabled'local b4=math.max(1,#b2)*19+6 local b5=math.min(b4,math.max(40,o.
AbsoluteSize.Y-80),350)b_.Size=i(185,b4)bZ.CanvasSize=i(0,b4)bZ.Size=i(204,b5)bU
.Size=i(208,b0 and 30 or 30+b5)bU.ZIndex=x.Visible and 1 or 3 end local function 
b2()b0=not b0 b1()end bX.Activated:Connect(b2)local b3,b4=-1,0 table.insert(F,
game:GetService('RunService').Heartbeat:Connect(function(b5)b4+=b5 if b4<0.2
then return end b4=0 b1()local b6=math.floor(os.clock()-O.started)if b3~=b6 then
b3=b6 O.update()end end))end bO(bT)O.update()I(ad)print(
'Starlink Suite | Calamity UI ready')
