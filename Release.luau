--!nocheck
--!nolint

--[[
              _,     _   _     ,_
          .-'` /     \'-'/     \ `'-.
         /    |      |   |      |    \
        ;      \_  _/     \_  _/      ;
       |         ``         ``         |
       |                               |
        ;    .-.   .-.   .-.   .-.    ;
         \  (   '.'   \ /   '.'   )  /
          '-.;         V         ;.-'
              `                 `

    @author      wis-hh
    @repository  https://github.com/wis-hh/citadelle
    @build       "Release"
    @version     "v1.4.1"
    @generated   "December 25, 2026 at 09:10 AM CST"


     Bundled with darklua. This file is generated, do not
     edit it by hand. Change the sources and rebuild.
--]]

_P = {
    genDate = "December 25, 2026 at 09:10 AM CST",
    cfg = "Release",
    vers = "v1.4.1"
}

local a a={cache={},load=function(b)if not a.cache[b]then a.cache[b]={c=a[b]()}
end return a.cache[b].c end}do function a.a()local b=game:GetService'Players'
local c=game:GetService'CoreGui'local d=game:GetService'TweenService'local e={
Dim=Color3.new(0,0,0),Card=Color3.fromRGB(28,29,31),Outline=Color3.fromRGB(52,54
,58),Text=Color3.fromRGB(236,237,240),Inactive=Color3.fromRGB(150,152,158),
Element=Color3.fromRGB(35,36,39),Hovered=Color3.fromRGB(58,60,64),Danger=Color3.
fromRGB(214,92,84),Accent=Color3.fromRGB(104,150,222)}local f=
'rbxassetid://12187365364'local g=TweenInfo.new(0.15,Enum.EasingStyle.Quad,Enum.
EasingDirection.Out)local h={}function h.WaitForCharacter()local i=b.LocalPlayer
while true do local j=i.Character local k=j and j:FindFirstChild
'HumanoidRootPart'if k and j:IsDescendantOf(workspace)then return j end if j
then j:WaitForChild('HumanoidRootPart',5)task.wait(0.1)else i.CharacterAdded:
Wait()end end end local i=function(i,j,k)local l=Instance.new(i)for m,n in j do
l[m]=n end l.Parent=k return l end local j=function(j,k)i('UICorner',{
CornerRadius=UDim.new(0,k)},j)end local k=function(k,l)i('UIStroke',{Color=l,
ApplyStrokeMode=Enum.ApplyStrokeMode.Border},k)end local l=function(l)return
Font.new(f,l)end function h.Ask(m)local n=c if typeof(gethui)=='function'then
pcall(function()n=gethui()end)end local o=i('ScreenGui',{Name='CitadelleWarning'
,IgnoreGuiInset=true,ResetOnSpawn=false,DisplayOrder=10000,ZIndexBehavior=Enum.
ZIndexBehavior.Sibling},n)local p=i('TextButton',{Text='',AutoButtonColor=false,
Modal=true,BackgroundColor3=e.Dim,BackgroundTransparency=1,Size=UDim2.fromScale(
1,1)},o)local q=i('CanvasGroup',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2
.new(0.5,0,0.5,12),Size=UDim2.fromOffset(380,0),AutomaticSize=Enum.AutomaticSize
.Y,BackgroundColor3=e.Card,GroupTransparency=1},o)j(q,6)k(q,e.Outline)i(
'UIPadding',{PaddingTop=UDim.new(0,18),PaddingBottom=UDim.new(0,16),PaddingLeft=
UDim.new(0,18),PaddingRight=UDim.new(0,18)},q)i('UIListLayout',{Padding=UDim.
new(0,10),SortOrder=Enum.SortOrder.LayoutOrder},q)i('TextLabel',{LayoutOrder=1,
Text=m.Title or'Warning',FontFace=l(Enum.FontWeight.Bold),TextSize=17,TextColor3
=m.Accent or e.Danger,TextXAlignment=Enum.TextXAlignment.Left,
BackgroundTransparency=1,Size=UDim2.new(1,0,0,20)},q)i('TextLabel',{LayoutOrder=
2,Text=m.Text or'',FontFace=l(Enum.FontWeight.Medium),TextSize=14,TextColor3=e.
Text,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=
Enum.TextYAlignment.Top,BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y},q)if m.Code then local r=i('TextBox',{
LayoutOrder=3,Text=m.Code,Font=Enum.Font.RobotoMono,TextSize=12,TextColor3=e.
Text,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=
Enum.TextYAlignment.Top,TextEditable=false,ClearTextOnFocus=false,MultiLine=true
,BackgroundColor3=e.Element,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y},q)j(r,4)k(r,e.Outline)i('UIPadding',{PaddingTop=UDim.new(0,7),
PaddingBottom=UDim.new(0,7),PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)
},r)end local r=false if m.Remember then local s=i('TextButton',{LayoutOrder=4,
Text='',AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.new(1,0,0,18)}
,q)local t=i('Frame',{Position=UDim2.fromOffset(1,2),Size=UDim2.fromOffset(14,14
),BackgroundColor3=e.Element},s)j(t,3)k(t,e.Outline)local u=i('Frame',{Position=
UDim2.fromOffset(3,3),Size=UDim2.fromOffset(8,8),BackgroundColor3=m.Accent or e.
Danger,BackgroundTransparency=1},t)j(u,2)i('TextLabel',{Text=
'Remember my answer',FontFace=l(Enum.FontWeight.Medium),TextSize=13,TextColor3=e
.Inactive,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1,
Position=UDim2.fromOffset(23,0),Size=UDim2.new(1,-23,1,0)},s)s.MouseButton1Click
:Connect(function()r=not r d:Create(u,g,{BackgroundTransparency=if r then 0 else
1}):Play()end)end local s=i('Frame',{LayoutOrder=5,BackgroundTransparency=1,Size
=UDim2.new(1,0,0,32)},q)i('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,Padding=UDim.new(0
,8),SortOrder=Enum.SortOrder.LayoutOrder},s)local t=function(t,u,v,w)local x=i(
'TextButton',{LayoutOrder=u,Text=t,FontFace=l(Enum.FontWeight.SemiBold),TextSize
=14,TextColor3=e.Text,AutoButtonColor=false,BackgroundColor3=v,Size=UDim2.
fromOffset(110,32)},s)j(x,4)k(x,w)return x end local u=t(m.Cancel or'Cancel',1,e
.Element,e.Outline)local v=t(m.Confirm or'Continue',2,m.Accent or e.Danger,m.
Accent or e.Danger)for w,x in{u,v}do local y=x.BackgroundColor3 x.MouseEnter:
Connect(function()d:Create(x,g,{BackgroundColor3=y:Lerp(e.Hovered,0.35)}):Play()
end)x.MouseLeave:Connect(function()d:Create(x,g,{BackgroundColor3=y}):Play()end)
end d:Create(p,g,{BackgroundTransparency=0.45}):Play()d:Create(q,TweenInfo.new(
0.2,Enum.EasingStyle.Quad),{GroupTransparency=0,Position=UDim2.fromScale(0.5,0.5
)}):Play()local w local x=m.Delay or 0 local y=v.Text task.spawn(function()for z
=x,1,-1 do if w~=nil then return end v.Text=`{y} ({z})`v.BackgroundTransparency=
0.5 task.wait(1)end v.Text=y v.BackgroundTransparency=0 x=0 end)local z=Instance
.new'BindableEvent'v.MouseButton1Click:Connect(function()if x>0 or w~=nil then
return end w=true z:Fire()end)u.MouseButton1Click:Connect(function()if w~=nil
then return end w=false z:Fire()end)if w==nil then z.Event:Wait()end z:Destroy()
d:Create(p,g,{BackgroundTransparency=1}):Play()local A=d:Create(q,g,{
GroupTransparency=1})A:Play()A.Completed:Wait()o:Destroy()return w,r end return
h end function a.b()local b=game:GetService'HttpService'local c=
'wis-hh/Citadelle'local d={['Beta.luau']=true,['Release.luau']=true}local e={}
function e.Parse(f)local g,h,i,j=string.match(tostring(f),
'^v?(%d+)%.(%d+)%.(%d+)(.*)$')if not g then return nil end local k=math.huge if
j~=''then k=tonumber(string.match(j,'(%d+)%s*$'))or 0 end return{tonumber(g),
tonumber(h),tonumber(i),k}end function e.Compare(f,g)for h=1,4 do if f[h]~=g[h]
then return f[h]>g[h]and 1 or-1 end end return 0 end local f=function(f)local g,
h=pcall(function()return game:HttpGet(f)end)if g and type(h)=='string'and h~=''
then return h end local i=if typeof(request)=='function'then request elseif
typeof(http_request)=='function'then http_request else nil if i then local j,k=
pcall(i,{Url=f,Method='GET'})if j and type(k)=='table'and k.StatusCode==200 and
type(k.Body)=='string'then return k.Body end end return nil end function e.Check
()local g=_P and _P.vers local h={Status='Skipped',Current=g}local i=e.Parse(g)
if not i or _P.cfg=='Debug'or g=='v0.0.0'then return h end h.Status='Failed'
local j=f(`https://api.github.com/repos/{c}/releases?per_page=30`)local k,l=
pcall(function()return b:JSONDecode(j or'')end)if not k or type(l)~='table'then
return h end local m,n for o,p in l do local q=type(p)=='table'and not p.draft
and e.Parse(p.tag_name)if q and type(p.assets)=='table'then for r,s in p.assets
do if d[s.name]and(not n or e.Compare(q,n)>0)then m={Tag=p.tag_name,Beta=p.
prerelease==true,Url=s.browser_download_url}n=q end end end end if not m then
return h end h.Latest=m h.Loadstring=`loadstring(game:HttpGet("{m.Url}"))()`h.
Status=e.Compare(n,i)>0 and'Available'or'UpToDate'return h end function e.
Summary(g)if not g then return'Could not check for updates.'elseif g.Status==
'Available'then return`Update available: {g.Latest.Tag}{g.Latest.Beta and
' (beta)'or''}, you are on {g.Current}.`elseif g.Status=='UpToDate'then return`{
g.Current} is the latest version.`elseif g.Status=='Failed'then return
'Could not check for updates.'end return nil end return e end function a.c()
local b=game:GetService'Players'local c=game:GetService'UserInputService'local d
=game:GetService'RunService'local e=game:GetService'HttpService'local f=
'rbxassetid://12187365364'local g,h=Vector2.new,UDim2.new local i=UDim2.
fromOffset local j=Color3.fromRGB local k,l=math.floor,math.round local m=99
local n={Pad=10,Gap=6,SectionGap=10,Radius=3,SmallRadius=2,CardRadius=4,
PillRadius=5,PopupRadius=5,FloatRadius=6,WindowRadius=6,WindowW=586,WindowH=466,
MinWindowW=520,MinWindowH=380,SidebarW=141,ContentX=142,ColumnW=207,TabW=121,
TabH=28,TabPitch=32,CategoryToTab=25,TabToCategory=25,FirstCategory=56,SearchH=
28,Row=16,HeaderH=24,HeaderDescH=40,DividerH=9,SliderH=33,DropdownH=47,InputH=26
,ButtonH=28,ListRowH=24,ToggleW=28,ToggleH=16,ToggleKnob=10,Knob=11,PickerKnob=8
,TrackH=9,TrackY=24,TrackInset=5,ChipH=16,ValueChipH=17,Swatch=14,ChipGap=2}
local o={Blossom={Background=j(42,44,52),Tab=j(48,50,58),Outline=j(65,68,80),
Inline=j(56,58,68),Text=j(232,234,245),InactiveText=j(126,130,148),Accent=j(113,
159,226),Element=j(54,57,68),Gradient=j(172,187,209),Shadow=j(0,0,0),
HoveredElement=j(72,77,90)},Afterglow={Background=j(34,28,25),Tab=j(30,23,20),
Outline=j(60,46,38),Inline=j(42,33,29),Text=j(240,232,226),InactiveText=j(140,
122,110),Accent=j(255,145,60),Element=j(49,34,27),Gradient=j(172,167,163),Shadow
=j(0,0,0),HoveredElement=j(70,51,42)},Frostbite={Background=j(22,30,38),Tab=j(16
,25,32),Outline=j(42,58,72),Inline=j(27,38,47),Text=j(228,240,248),InactiveText=
j(114,136,152),Accent=j(86,219,255),Element=j(28,39,52),Gradient=j(164,172,178),
Shadow=j(0,0,0),HoveredElement=j(44,60,74)},Volt={Background=j(24,24,20),Tab=j(
18,18,14),Outline=j(54,54,40),Inline=j(32,32,26),Text=j(242,242,226),
InactiveText=j(134,134,112),Accent=j(255,250,76),Element=j(32,32,26),Gradient=j(
170,170,158),Shadow=j(0,0,0),HoveredElement=j(58,58,44)},Obsidian={Background=j(
16,16,18),Tab=j(12,11,14),Outline=j(44,42,52),Inline=j(24,24,29),Text=j(234,232,
244),InactiveText=j(118,114,134),Accent=j(159,109,255),Element=j(24,23,31),
Gradient=j(166,164,175),Shadow=j(0,0,0),HoveredElement=j(236,240,248)},[
'Sakura Drift']={Background=j(38,28,34),Tab=j(32,23,29),Outline=j(70,50,62),
Inline=j(48,35,43),Text=j(248,234,242),InactiveText=j(150,122,138),Accent=j(255,
155,205),Element=j(44,46,48),Gradient=j(176,166,172),Shadow=j(0,0,0),
HoveredElement=j(77,53,67)},['Neon Mirage']={Background=j(22,16,34),Tab=j(17,12,
28),Outline=j(54,40,82),Inline=j(32,23,48),Text=j(238,232,252),InactiveText=j(
128,114,160),Accent=j(255,86,255),Element=j(30,21,46),Gradient=j(144,163,182),
Shadow=j(0,0,0),HoveredElement=j(56,39,84)},['Copper Dust']={Background=j(39,30,
25),Tab=j(34,25,20),Outline=j(72,54,42),Inline=j(49,36,28),Text=j(244,232,220),
InactiveText=j(148,124,104),Accent=j(243,152,86),Element=j(51,34,22),Gradient=j(
173,164,155),Shadow=j(0,0,0),HoveredElement=j(77,56,42)},Abyss={Background=j(12,
20,28),Tab=j(8,15,22),Outline=j(30,48,62),Inline=j(18,30,40),Text=j(222,236,246)
,InactiveText=j(100,128,148),Accent=j(52,176,238),Element=j(16,28,38),Gradient=
j(158,169,176),Shadow=j(0,0,0),HoveredElement=j(32,51,67)},Porcelain={Background
=j(250,248,244),Tab=j(236,234,230),Outline=j(214,212,208),Inline=j(255,255,255),
Text=j(44,46,54),InactiveText=j(140,142,150),Accent=j(133,176,255),Element=j(255
,255,255),Gradient=j(214,218,226),Shadow=j(120,120,120),HoveredElement=j(255,255
,255)},Graphite={Background=j(32,30,30),Tab=j(40,40,40),Outline=j(58,60,62),
Inline=j(42,45,46),Text=j(236,236,250),InactiveText=j(128,128,134),Accent=j(105,
159,237),Element=j(44,46,46),Gradient=j(190,190,190),Shadow=j(0,0,0),
HoveredElement=j(67,70,72)},Evergreen={Background=j(22,32,27),Tab=j(17,26,21),
Outline=j(44,64,53),Inline=j(29,42,35),Text=j(228,242,234),InactiveText=j(112,
138,124),Accent=j(92,214,142),Element=j(28,41,34),Gradient=j(162,174,167),Shadow
=j(0,0,0),HoveredElement=j(46,68,56)},Crimson={Background=j(30,20,22),Tab=j(24,
15,17),Outline=j(64,40,44),Inline=j(40,27,30),Text=j(246,232,234),InactiveText=
j(146,116,122),Accent=j(240,74,92),Element=j(40,26,29),Gradient=j(174,162,164),
Shadow=j(0,0,0),HoveredElement=j(70,44,49)},['Lavender Haze']={Background=j(36,
33,48),Tab=j(30,27,41),Outline=j(64,58,84),Inline=j(45,41,60),Text=j(240,236,252
),InactiveText=j(138,130,164),Accent=j(180,152,255),Element=j(44,40,59),Gradient
=j(170,166,182),Shadow=j(0,0,0),HoveredElement=j(68,61,90)},Lagoon={Background=
j(18,32,34),Tab=j(13,26,28),Outline=j(36,64,66),Inline=j(24,42,44),Text=j(224,
244,242),InactiveText=j(104,140,140),Accent=j(46,214,190),Element=j(23,41,43),
Gradient=j(160,174,172),Shadow=j(0,0,0),HoveredElement=j(38,68,70)},Twilight={
Background=j(24,26,44),Tab=j(19,20,36),Outline=j(48,52,86),Inline=j(32,34,58),
Text=j(232,234,252),InactiveText=j(120,124,166),Accent=j(122,140,255),Element=j(
31,33,56),Gradient=j(164,166,184),Shadow=j(0,0,0),HoveredElement=j(50,54,92)},
Honey={Background=j(28,24,18),Tab=j(22,19,13),Outline=j(60,51,36),Inline=j(37,32
,24),Text=j(246,240,226),InactiveText=j(146,134,110),Accent=j(240,182,64),
Element=j(36,31,23),Gradient=j(176,170,158),Shadow=j(0,0,0),HoveredElement=j(64,
54,38)},Matcha={Background=j(32,34,26),Tab=j(26,28,20),Outline=j(60,64,46),
Inline=j(41,44,33),Text=j(238,242,226),InactiveText=j(134,140,112),Accent=j(172,
212,98),Element=j(40,43,32),Gradient=j(170,174,160),Shadow=j(0,0,0),
HoveredElement=j(64,68,49)},Slate={Background=j(28,29,31),Tab=j(22,23,25),
Outline=j(52,54,58),Inline=j(36,37,40),Text=j(236,237,240),InactiveText=j(128,
130,136),Accent=j(132,142,160),Element=j(35,36,39),Gradient=j(180,180,184),
Shadow=j(0,0,0),HoveredElement=j(58,60,64)},Glacier={Background=j(240,244,248),
Tab=j(226,232,239),Outline=j(204,212,222),Inline=j(250,252,255),Text=j(34,42,54)
,InactiveText=j(128,138,152),Accent=j(62,138,232),Element=j(250,252,255),
Gradient=j(208,216,228),Shadow=j(110,120,135),HoveredElement=j(255,255,255)},
Sandstone={Background=j(246,240,230),Tab=j(234,226,213),Outline=j(214,203,186),
Inline=j(252,248,241),Text=j(58,46,36),InactiveText=j(148,132,116),Accent=j(212,
120,62),Element=j(252,248,241),Gradient=j(222,212,198),Shadow=j(130,115,100),
HoveredElement=j(255,252,246)}}local p={'Blossom','Afterglow','Frostbite','Volt'
,'Obsidian','Sakura Drift','Neon Mirage','Copper Dust','Abyss','Porcelain',
'Graphite','Evergreen','Crimson','Lavender Haze','Lagoon','Twilight','Honey',
'Matcha','Slate','Glacier','Sandstone'}local q={{'Background','Background'},{
'Tab','Tab'},{'Outline','Outline'},{'Inline','Inline'},{'Text','Text'},{
'Inactive Text','InactiveText'},{'Accent','Accent'},{'Element','Element'},{
'Gradient','Gradient'},{'Shadow','Shadow'},{'Hovered Element','HoveredElement'}}
local r={'Normal','Lower Case','Upper Case','Bold Case'}local s={Inter=f,[
'Builder Sans']='rbxasset://fonts/families/BuilderSans.json',Roboto=
'rbxasset://fonts/families/Roboto.json',Montserrat=
'rbxasset://fonts/families/Montserrat.json',['Source Sans Pro']=
'rbxasset://fonts/families/SourceSansPro.json',Ubuntu=
'rbxasset://fonts/families/Ubuntu.json',Nunito=
'rbxasset://fonts/families/Nunito.json',Arimo=
'rbxasset://fonts/families/Arimo.json'}local t={'Inter','Builder Sans','Roboto',
'Montserrat','Source Sans Pro','Ubuntu','Nunito','Arimo'}local u={'Regular',
'Medium','SemiBold','Bold'}local v=table.clone(o.Blossom)local w='Normal'local x
=f local y=Enum.FontWeight.SemiBold local z={Fast={W=42,Z=1},Knob={W=44,Z=0.86},
Follow={W=34,Z=1},Smooth={W=26,Z=1},Soft={W=19,Z=1},Settle={W=24,Z=0.8}}local A,
B,C={},{},{}local D={number=0.0015,Color3=0.003,UDim2=0.4,Vector2=0.4}local E=
function(E)local F=typeof(E)if F=='number'then return{E}end if F=='Color3'then
return{E.R,E.G,E.B}end if F=='UDim2'then return{E.X.Scale,E.X.Offset,E.Y.Scale,E
.Y.Offset}end if F=='Vector2'then return{E.X,E.Y}end error('cannot animate '..F)
end local F=function(F,G)if F=='number'then return G[1]end if F=='Color3'then
return Color3.new(math.clamp(G[1],0,1),math.clamp(G[2],0,1),math.clamp(G[3],0,1)
)end if F=='UDim2'then return h(G[1],l(G[2]),G[3],l(G[4]))end return g(l(G[1]),
l(G[2]))end local G=function(G)G.Dead=true local H=B[G.Target]if H and H[G.Prop]
==G then H[G.Prop]=nil if next(H)==nil then B[G.Target]=nil end end end local H=
function(H,I,J,K,L)local M=B[H]local N=M and M[I]if not N then local O=H[I]if O
==J and not L then return end if not M then M={}B[H]=M end local P=E(O)local Q={
}for R=1,#P do Q[R]=0 end N={Target=H,Prop=I,Kind=typeof(J),X=P,V=Q}M[I]=N table
.insert(A,N)end N.G,N.Goal=E(J),J N.P=z[K or'Smooth']N.Done=L and L.Done or nil
N.Step=L and L.Step or nil end local I=function(I,J,K)local L=B[I]local M=L and
L[J]if M then G(M)end I[J]=K end local J=function(J,K,L,M,N)if M then H(J,K,L,N)
else I(J,K,L)end end local K=function(K,L)local M=K.C if M and K.Dt==L then
return M end if not M then M={}K.C=M end K.Dt=L local N,O=K.W,K.Z if O>=1 then
local P=math.exp(-N*L)M[1],M[2],M[3],M[4]=P*(1+N*L),P*L,-P*N*N*L,P*(1-N*L)else
local P=N*math.sqrt(1-O*O)local Q,R,S=math.exp(-O*N*L),math.cos(P*L),math.sin(P*
L)M[1],M[2],M[3],M[4]=Q*(R+O*N*S/P),Q*S/P,-Q*N*N*S/P,Q*(R-O*N*S/P)end return M
end local L=function(L)L=math.min(L,5E-2)local M=1 while M<=#A do local N=A[M]if
N.Dead then A[M]=A[#A]A[#A]=nil else local O=K(N.P,L)local P,Q,R=N.X,N.V,N.G
local S,T=D[N.Kind],true local U=S*N.P.W for V=1,#P do local W=P[V]-R[V]local X=
O[3]*W+O[4]*Q[V]local Y=O[1]*W+O[2]*Q[V]P[V],Q[V]=R[V]+Y,X local Z=(N.Kind==
'UDim2'and V%2==1)and 0.0005 or S if math.abs(Y)>Z or math.abs(X)>U then T=false
end end if T then N.Target[N.Prop]=N.Goal if N.Step then N.Step(N.Goal)end local
V=N.Done G(N)A[M]=A[#A]A[#A]=nil if V then task.spawn(V)end else local V=F(N.
Kind,P)if V~=N.Last then N.Last=V N.Target[N.Prop]=V if N.Step then N.Step(V)end
end M+=1 end end end end local M local N local O,P=0,0 local Q={Idle={0,0,0},
Held={0,0,0},Drag={0,0,0}}local R=0 local S=true local T=false local U={}local V
=function()if M then return end M=d.RenderStepped:Connect(function(V)local W=os.
clock()L(V)table.clear(U)for X in C do table.insert(U,X)end for X,Y in U do if C
[Y]then Y(V)end end N()local X=os.clock()-W O+=X P+=1 if T then local Y=Q.Idle
if R>0 then Y=Q.Drag elseif select(2,pcall(c.IsMouseButtonPressed,c,Enum.
UserInputType.MouseButton1))==true then Y=Q.Held end Y[1]+=V Y[2]+=X Y[3]+=1 end
end)end local W,X,Y,Z,_,aa={},{},{},{},{},{}local ab=function(ab)if type(ab)==
'function'then return ab()end return v[ab]end local ac=function(ac)local ad=W[ac
]if ad then for ae,af in ad do if type(af)=='string'then local ag=X[af]if ag
then ag[ac]=nil end end end end local ae=B[ac]if ae then for af,ag in ae do ag.
Dead=true end end W[ac],Y[ac],Z[ac],B[ac],_[ac],aa[ac]=nil,nil,nil,nil,nil,nil
end local ad=function(ad)if aa[ad]then return end aa[ad]=true ad.Destroying:
Once(function()ac(ad)end)end local ae=function(ae,af,ag)local ah=W[ae]if not ah
then ah={}W[ae]=ah ad(ae)end ah[af]=ag if type(ag)=='string'then local ai=X[ag]
if not ai then ai={}X[ag]=ai end ai[ae]=af else Y[ae]=true end ae[af]=ab(ag)end
local af=function(af,ag)local ah=W[af]if not ah then return end local ai=B[af]
for aj,ak in ah do local al=ab(ak)if not(ai and ai[aj])and af[aj]==al then
continue end if ag==false or typeof(al)=='ColorSequence'then I(af,aj,al)else H(
af,aj,al,ag or'Fast')end end end local ag=function(ag)if w=='Lower Case'then
return string.lower(ag)end if w=='Upper Case'or w=='Bold Case'then return string
.upper(ag)end return ag end local ah=function(ah)if w=='Bold Case'then ah=Enum.
FontWeight.Bold end return Font.new(x,ah or y,Enum.FontStyle.Normal)end local ai
=function(ai,aj,ak)ak=ak or'Text'local al=Z[ai]if not al then al={}Z[ai]=al end
if al[ak]==aj then return end al[ak]=aj ai[ak]=ag(aj)end local aj=function()for
aj,ak in Z do for al,am in ak do if al=='Text'or al=='PlaceholderText'then aj[al
]=ag(am)end end aj.FontFace=ah(ak.Weight)end end local ak={TextLabel=true,
TextButton=true,TextBox=true}local al=function(al,am,an)local ao=Instance.new(al
)if ao:IsA'GuiObject'then ao.BorderSizePixel=0 ao.BackgroundTransparency=1 end
if al=='ScrollingFrame'then ao.ScrollBarThickness=0 ao.
ScrollBarImageTransparency=1 end if al=='TextButton'then ao.AutoButtonColor=
false ao.Text=''end if ak[al]then if al~='TextButton'then Z[ao]={}ad(ao)end ao.
FontFace=ah(nil)ao.TextSize=13 ao.TextXAlignment=Enum.TextXAlignment.Left ao.
TextYAlignment=Enum.TextYAlignment.Top end local ap,aq,ar,as if am then for at,
au in am do if at=='Bg'then ap=au elseif at=='Fg'then aq=au elseif at=='Radius'
then ar=au elseif at=='Border'then as=au elseif at=='Weight'then Z[ao].Weight=au
ao.FontFace=ah(au)elseif(at=='Text'and al~='TextBox'or at=='PlaceholderText')and
ak[al]then ai(ao,au,at)else ao[at]=au end end end if ap then if not(am and am.
BackgroundTransparency)then ao.BackgroundTransparency=0 end ae(ao,
'BackgroundColor3',ap)end if aq then ae(ao,'TextColor3',aq)end if ar then local
at=Instance.new'UICorner'at.CornerRadius=ar>=m and UDim.new(0.5,0)or UDim.new(0,
ar)at.Parent=ao end if as then local at=Instance.new'UIStroke'at.ApplyStrokeMode
=Enum.ApplyStrokeMode.Border at.Thickness=1 ae(at,'Color',as)at.Parent=ao end if
an then ao.Parent=an end return ao end local am=function(am,an)local ao=l(an*0.7
)return math.ceil((am-ao)/2-l(an*0.16))end local an=function(an,ao)local ap,aq=
ao.TextSize or 12,ao.RowH or n.Row local ar=ao.X or 0 return al('TextLabel',{Fg=
ao.Fg or'Text',Text=ao.Text or'',TextSize=ap,Weight=ao.Weight,TextTruncate=ao.
Truncate,TextTransparency=ao.TextTransparency,ZIndex=ao.ZIndex,Position=i(ar,(ao
.Y or 0)+am(aq,ap)),Size=ao.W and i(ao.W,aq)or h(1,-ar-(ao.Right or 0),0,aq)},an
)end local ao=function(ao,ap,aq)aq.Truncate=Enum.TextTruncate.AtEnd local ar=an(
ao,aq)local as,at=ar.Position.Y.Offset,aq.RowH or n.Row local au=function()ar.
Size=i(ap-12,at)ar.Position=i(k((ap-math.min(math.ceil(ar.TextBounds.X),ap-12))/
2),as)end ar:GetPropertyChangedSignal'TextBounds':Connect(au)au()return ar,
function(av)ap=av au()end end local ap local aq=function(aq)return ap==aq or aq:
IsFocused()end local ar=function(ar)local as={}for at,au in utf8.codes(ar)do
table.insert(as,utf8.char(au))end return as end local as=120 local at=function(
at,au)local av,aw=au.TextSize or 13,au.RowH local ax=am(aw,av)local ay=al(
'Frame',{Name='Field',Position=au.Position,Size=au.Size,ClipsDescendants=true},
at)local az=al('Frame',{Size=h(1,0,1,0)},ay)local aA=al('Frame',{Bg='Accent',
BackgroundTransparency=1,Position=i(0,ax-2),Size=i(0,av+4),Radius=n.SmallRadius}
,az)local aB=an(az,{Fg='InactiveText',Text=au.Placeholder or'',TextSize=av,RowH=
aw})local aC=al('Frame',{Name='Caret',Bg='Text',BackgroundTransparency=1,
Position=i(0,ax-1),Size=i(1,av+3),ZIndex=2},az)local aD=al('TextBox',{Fg='Text',
Text=au.Default or'',TextSize=av,TextTransparency=1,ClearTextOnFocus=false,
TextYAlignment=Enum.TextYAlignment.Center,Size=h(1,0,1,0),ZIndex=3},ay)local aE=
{Box=aD,Clip=ay,Placeholder=aB,Glyphs={},Labels={}}local aF,aG=aE.Glyphs,aE.
Labels local aH,aI,aJ=0,false,0 local aK local aL,aM,aN={},{},{}local aO={}local
aP=false local aQ=function()aP=false table.clear(aM)table.clear(aO)aK(false)end
local aR=function(aR)local aS=aL[aR]if not aS then aS=al('TextLabel',{TextSize=
av,TextTransparency=1,Position=i(0,aw+40),Size=i(10,aw)},ay)aS.Text=aR aL[aR]=aS
aN[aS]=aS.TextBounds.X aS:GetPropertyChangedSignal'TextBounds':Connect(function(
)local aT=aS.TextBounds.X if aT==aN[aS]then return end aN[aS]=aT if not aP then
aP=true task.defer(aQ)end end)end return aN[aS]end local aS=function(aS)local aT
=aM[aS]if aT then return aT end if string.find(aS,'^%s$')then aT=aR('x'..aS..'x'
)-aR'xx'else aT=aR(aS)end aT=math.max(aT,0)aM[aS]=aT return aT end local aT=
function(aT)if aT<=0 then return 0 end local aU=aO[aT]if aU then return aU end
local aV=0 for aW=1,aT do aV+=aS(aF[aW])if not aO[aW]then aO[aW]=l(aV)end end
return aO[aT]end local aU=function()local aU,aV=aD.CursorPosition,aD.Text if aU<
1 then return#aF end return math.clamp(utf8.len(aV,1,math.min(aU-1,#aV))or#aF,0,
#aF)end local aV=function()if#aD.Text>as then I(aC,'BackgroundTransparency',1)
return end local aV,aW,aX=aT(aU()),aT(#aF),ay.AbsoluteSize.X if aX>0 then if aW
<=aX-2 then aH=0 elseif aV-aH>aX-2 then aH=aV-aX+2 elseif aV<aH then aH=aV end
end H(az,'Position',i(-aH,0),'Smooth')H(aC,'Position',i(aV,ax-1),'Follow')aJ=0
if aI then I(aC,'BackgroundTransparency',0)end local aY,aZ=aD.SelectionStart,aD.
CursorPosition if aI and aY~=-1 and aZ~=-1 and aY~=aZ then local a_=aD.Text
local a0=utf8.len(a_,1,math.min(math.min(aY,aZ)-1,#a_))or 0 local a1=utf8.len(a_
,1,math.min(math.max(aY,aZ)-1,#a_))or 0 local a2,a3=aT(a0),aT(a1)aA.Position,aA.
Size=i(a2,ax-2),i(a3-a2,av+4)H(aA,'BackgroundTransparency',0.7,'Fast')else H(aA,
'BackgroundTransparency',1,'Fast')end end local aW=false local aX=function(aX)if
aW==aX then return end aW=aX aD.TextTransparency=aX and 0 or 1 if aX then for aY
,aZ in aG do aZ:Destroy()end table.clear(aG)table.clear(aF)table.clear(aO)I(aB,
'TextTransparency',1)I(aC,'BackgroundTransparency',1)I(aA,
'BackgroundTransparency',1)end end function aK(aY)aX(#aD.Text>as)if aW then
return end local aZ=ar(aD.Text)local a_=0 while a_<#aF and a_<#aZ and aF[a_+1]==
aZ[a_+1]do a_+=1 end local a0=0 while a0<#aF-a_ and a0<#aZ-a_ and aF[#aF-a0]==aZ
[#aZ-a0]do a0+=1 end for a1 in aO do if a1>a_ then aO[a1]=nil end end for a1=#aF
-a0,a_+1,-1 do local a2=table.remove(aG,a1)table.remove(aF,a1)if aY then H(a2,
'Position',i(a2.Position.X.Offset,ax-3),'Fast')H(a2,'TextTransparency',1,'Fast',
{Done=function()a2:Destroy()end})else a2:Destroy()end end local a1={}for a2=a_+1
,#aZ-a0 do local a3=al('TextLabel',{Fg='Text',TextSize=av,TextTransparency=aY
and 1 or 0,Size=i(av,aw)},az)a3.Text=aZ[a2]table.insert(aG,a2,a3)table.insert(aF
,a2,aZ[a2])a1[a3]=true end local a2=0 for a3,a4 in aG do local a5=aT(a3)a4.Size=
i(math.max(a5-a2,1),aw)if a1[a4]and aY then a4.Position=i(a2,ax+5)H(a4,
'Position',i(a2,ax),'Settle')H(a4,'TextTransparency',0,'Fast')else J(a4,
'Position',i(a2,ax),aY and not a1[a4],'Smooth')end a2=a5 end if#aF==0 then J(aB,
'TextTransparency',0,aY,'Fast')else I(aB,'TextTransparency',1)end aV()end
function aE.TypePlaceholder(aY)local aZ={}aE.TypeToken=aZ local a_=ar(aY or au.
Placeholder or'')ai(aB,'')local a0,a1=0,0 local function a2(a3)if aE.TypeToken~=
aZ then C[a2]=nil return end a0+=a3 local a4=math.min(#a_,math.floor(a0/0.018)+1
)if a4~=a1 then a1=a4 ai(aB,table.concat(a_,'',1,a4))end if a1>=#a_ then C[a2]=
nil end end C[a2]=true end function aE.Relayout()aK(false)end aD:
GetPropertyChangedSignal'Text':Connect(function()aK(true)end)aD:
GetPropertyChangedSignal'CursorPosition':Connect(aV)aD:GetPropertyChangedSignal
'SelectionStart':Connect(aV)local aY=function(aY)aJ+=aY local aZ=(aW or aJ%1.06
>=0.6)and 1 or 0 if aC.BackgroundTransparency~=aZ then aC.BackgroundTransparency
=aZ end end aD.Focused:Connect(function()aI=true C[aY]=true aV()end)aD.FocusLost
:Connect(function()if aq(aD)then return end aI=false C[aY]=nil H(aC,
'BackgroundTransparency',1,'Fast')aV()end)aK(false)return aE end local au=
function(au)local av=Instance.new'UIGradient'av.Rotation=90 ae(av,'Color',
function()return ColorSequence.new(Color3.new(1,1,1),v.Gradient)end)av.Parent=au
return av end local av={Large={Blur=10,Spread=0,Transparency=0.3},PickerKnob={
Blur=6,Spread=6,Transparency=0.5}}local aw=setmetatable({},{__mode='k'})local ax
=pcall(function()Instance.new'UIShadow':Destroy()end)local ay=function(ay,az)if
not ax then return nil end local aA=av[az]local aB=Instance.new'UIShadow'aB.
BlurRadius=UDim.new(0,aA.Blur)aB.Spread=i(aA.Spread,aA.Spread)aB.Transparency=aA
.Transparency ae(aB,'Color','Shadow')aB.Parent=ay aw[aB]=ay return aB end local
az=function(az,...)if az then task.spawn(az,...)end end local aA=function(aA)if
aA.Swatch then return aA.Value,aA.Alpha end if aA.Chip~=nil then return aA.Key,
aA.Mode end return aA.Value end local aB=function(aB)if not aB.Connected then
return end aB.Connected=false local aC=aB.List local aD=aC and table.find(aC,aB)
if aD then table.remove(aC,aD)end end local aC=function(aC,aD,aE)local aF={Fn=aD
,Connected=true,List=aC,FireNow=aE==true,Disconnect=aB}table.insert(aC,aF)return
aF end local aD=function(aD)aD.Listeners={}function aD:OnChanged(aE,aF)local aG=
aC(aD.Listeners,aE,aF)if aF then az(aE,aA(aD))end return aG end end local aE=
function(aE,...)az(aE.Callback,...)if not aE.Listeners then return end for aF,aG
in table.clone(aE.Listeners)do az(aG.Fn,...)end end local aF=function(aF,aG,aH)
local aI=aF.PendingFlags and aF.PendingFlags[aG]if not aI then return end aF.
PendingFlags[aG]=nil for aJ,aK in aI do if aK.Connected then aK.List=aH.
Listeners table.insert(aH.Listeners,aK)if aK.FireNow then az(aK.Fn,aA(aH))end
end end end local aG=function(aG)return math.clamp(aG,0,1)end local aH=function(
aH)return aH.UserInputType==Enum.UserInputType.MouseButton1 or aH.UserInputType
==Enum.UserInputType.Touch end local aI local aJ=function()local aJ=c:
GetMouseLocation()if aI then return aJ+aI.AbsolutePosition end return aJ end
local aK=function(aK)return aI and aK-aI.AbsolutePosition or aK end local aL=
function(aL,aM,aN)aN=aN or 0 local aO,aP=aL.AbsolutePosition,aL.AbsoluteSize
return aM.X>=aO.X-aN and aM.X<=aO.X+aP.X+aN and aM.Y>=aO.Y-aN and aM.Y<=aO.Y+aP.
Y+aN end local aM=function(aM,aN,aO)R+=1 local aP local aQ=function(aQ)local aR=
aJ()if not aP or aR~=aP then aP=aR if aM then aM(aR)end end if aO then aO(aR,aQ)
end end C[aQ]=true local aR aR=c.InputEnded:Connect(function(aS)if aH(aS)then aR
:Disconnect()C[aQ]=nil R=math.max(0,R-1)local aT=aJ()if aM and aT~=aP then aM(aT
)end if aN then aN(aT)end end end)end local aN local aO={}local aP=function(aP)
local aQ=aP while aQ and aQ:IsA'GuiObject'do if not aQ.Visible then return false
end aQ=aQ.Parent end return true end local aQ=function(aQ,aR)local aS=aN if not
aS then return false end local aT=aS.OpenDropdown if aT then if aQ:
IsDescendantOf(aT.Panel)then return false end if aL(aT.Panel,aR)then return true
end end local aU=aS.ActivePopup if aU and aL(aU.Frame,aR)then if not aQ:
IsDescendantOf(aU.Frame)then return true end else local aV=aS.ShownPanel if aV
and aL(aV.Frame,aR)and not aQ:IsDescendantOf(aV.Frame)then return true end end
if aS.Search and aS.Search.Open and not aQ:IsDescendantOf(aS.Search.Overlay)then
return true end return false end local aR=function(aR,aS,aT)local aU=false local
aV=function()if not aU then return end aU=false aO[aR]=nil aT()end aR.MouseEnter
:Connect(function()if aU or aQ(aR,aJ())then return end aU=true aO[aR]=aV aS()end
)aR.MouseLeave:Connect(aV)aR.Destroying:Once(function()aO[aR]=nil end)end
function N()if next(aO)==nil then return end local aS=aJ()for aT,aU in aO do if
not aL(aT,aS)or not aP(aT)or aQ(aT,aS)then aU()end end end local aS={}aS.__index
=aS local aT=function(aT)return setmetatable({Root=aT,Alpha=1,Entries=nil},aS)
end local aU=function(aU)local aV={}local aW=function(aW,aX)if _[aW]or(B[aW]and
B[aW][aX])then return end local aY=aW[aX]if aY<1 then table.insert(aV,{aW,aX,aY}
)end end local function aX(aY)if aY:IsA'GuiObject'then if aY~=aU and not aY.
Visible then return end aW(aY,'BackgroundTransparency')if ak[aY.ClassName]then
aW(aY,'TextTransparency')end if aY:IsA'ImageLabel'or aY:IsA'ViewportFrame'then
aW(aY,'ImageTransparency')end elseif aY:IsA'UIStroke'or aY.ClassName=='UIShadow'
then aW(aY,'Transparency')end for aZ,a_ in aY:GetChildren()do aX(a_)end end aX(
aU)return aV end function aS:_apply(aV)local aW=self.Entries if not aW then
return end for aX,aY in aW do aY[1][aY[2] ]=1-(1-aY[3])*aV end end function aS:
_Jump(aV,aW)local aX=B[self]if aX and aX.Alpha then G(aX.Alpha)end if self.
Entries then self:_apply(1)self.Entries=nil end self.Alpha=aV and 1 or 0 self.
Root.Visible=aV if aW then task.defer(aW)end end function aS:Show(aV,aW)if S
then return self:_Jump(true,aV)end if not self.Entries then self.Entries=aU(self
.Root)self.Alpha=0 self:_apply(0)end self.Root.Visible=true H(self,'Alpha',1,aW
or'Smooth',{Step=function(aX)self:_apply(aX)end,Done=function()self.Entries=nil
if aV then aV()end end})end function aS:Hide(aV,aW)if S then return self:_Jump(
false,aV)end if not self.Entries then self.Entries=aU(self.Root)self.Alpha=1 end
H(self,'Alpha',0,aW or'Fast',{Step=function(aX)self:_apply(aX)end,Done=function(
)self.Root.Visible=false self:_apply(1)self.Entries=nil if aV then aV()end end})
end local aV=function(aV,aW,aX)local aY=al('CanvasGroup',{Name='FadeGroup',
BackgroundTransparency=1,GroupTransparency=1,Visible=false,Position=i(-aX,-aX),
Size=h(1,aX*2,1,aX*2)},aV)local aZ={Group=aY,Content=aW,Host=aV}local a_,a0=aW.
Position,aW.Size local a1=function(a1)local a2=c:GetFocusedTextBox()if not(a2
and a2:IsDescendantOf(aW))then aW.Parent=a1 return end local a3,a4=a2.
CursorPosition,a2.SelectionStart ap=a2 aW.Parent=a1 if not a2:IsFocused()then a2
:CaptureFocus()a2.CursorPosition,a2.SelectionStart=a3,a4 end ap=nil end local a2
=function()if aW.Parent~=aY then aW.Position=i(aX,aX)aW.Size=h(1,-aX*2,1,-aX*2)
a1(aY)end aY.Visible=true end local a3=false local a4=function()if a3 then
return end if aW.Parent~=aV then a1(aV)end aW.Position,aW.Size=a_,a0 aY.Visible=
false end local a5=function(a5,a6)local a7=B[aY]if a7 and a7.GroupTransparency
then G(a7.GroupTransparency)end a3=false a4()aY.GroupTransparency=1 aV.Visible=
a5 if a6 then task.defer(a6)end end function aZ:Show(a6,a7)if S then return a5(
true,a6)end aV.Visible=true a2()a3=true H(aY,'GroupTransparency',0,a7 or'Smooth'
,{Done=function()a3=false a4()if a6 then a6()end end})end function aZ:Hide(a6,a7
)if S then return a5(false,a6)end a2()a3=true H(aY,'GroupTransparency',1,a7 or
'Fast',{Done=function()a3=false aV.Visible=false a4()if a6 then a6()end end})end
return aZ end local aW={target={{'f',0.5,0.5,15,15,m},{'h',3,3,10,10,m},{'f',4.8
,4.8,6.4,6.4,m}},bullet={{'f',1,4,3,8,1},{'f',5,4,6,8,1},{'f',8.2,5.2,5.6,5.6,1,
45}},smile={{'f',1,1,14,14,m},{'h',4.4,5,2.6,2.6,m},{'h',9,5,2.6,2.6,m},{'h',4.6
,9.8,6.8,2,m}},globe={{'f',1,1,14,14,m},{'h',3,3.2,4.4,3,m,-20},{'h',8.2,8,4.6,
3.8,m,20},{'h',9.8,2.8,2.6,2,m},{'h',3.4,9.6,2.6,2.6,m}},bomb={{'f',1,4,11,11,m}
,{'f',9.2,2.8,4,3,0.5,45},{'f',12.8,0.8,2.4,2.4,m}},file={{'f',3,1,10,14,1.5},{
'h',10.6,-0.8,4.2,4.2,0,45},{'h',5.5,7.5,5,1.1,0},{'h',5.5,10.3,5,1.1,0}},gear={
{'f',6.5,0.8,3,14.4,0.6,0},{'f',6.5,0.8,3,14.4,0.6,45},{'f',6.5,0.8,3,14.4,0.6,
90},{'f',6.5,0.8,3,14.4,0.6,135},{'f',2.6,2.6,10.8,10.8,m},{'h',5.6,5.6,4.8,4.8,
m}},robot={{'f',7.2,2,1.6,3.5,0},{'f',6.4,0.5,3.2,3.2,m},{'f',2.2,5,11.6,9.4,2},
{'f',0.2,8,1.4,4,0.5},{'f',14.4,8,1.4,4,0.5},{'h',4.6,7.6,2.5,2.5,m},{'h',8.9,
7.6,2.5,2.5,m},{'h',5.4,11.4,5.2,1.1,0}},wrench={{'f',5.6,4.2,3.8,12.6,1.4,45},{
'f',8.8,0.8,6.6,6.6,m},{'h',11.4,-1.2,3.2,5.8,0,45}},cube={{'f',4,1.1,8,13.8,0,0
},{'f',4,1.1,8,13.8,0,60},{'f',4,1.1,8,13.8,0,120},{'h',7.5,8,1,6.6,0,0},{'h',
4.6,2.6,1,6.8,0,120},{'h',10.4,2.6,1,6.8,0,60}},search={{'r',2,2,9,9,m,0,1.7},{
'f',9.6,11.2,5.6,2,m,45}},user={{'f',5,1,6,6,m},{'f',2.5,8.5,11,6.5,3}},key={{
'f',1,8.5,7,7,m},{'f',6.2,5,9,2.2,0.6,-45},{'f',11.2,4.6,3.4,2,0.4,45},{'h',3.1,
10.6,2.8,2.8,m}},grip={{'f',5.5,11.3,11,1.5,m,-45},{'f',10.2,12.7,5.6,1.5,m,-45}
},check={{'f',2,8.4,6.2,2,m,45},{'f',5.2,6.8,10,2,m,-45}},chevron={{'f',1.7,7.2,
7.6,2,m,45},{'f',6.7,7.2,7.6,2,m,-45}},info={{'f',0.5,0.5,15,15,m},{'h',7,6.8,2,
5.6,m},{'h',7,3.6,2,2,m}},layout={{'f',0.5,1,15,4.5,1},{'f',0.5,6.5,7,8.5,1},{
'f',8.5,6.5,7,8.5,1}},reset={{'r',2.6,2.6,10.8,10.8,m,0,1.8},{'h',9.5,0.5,6,5.5,
0},{'f',9.2,1.2,4.6,4.6,0.5,45}},logo=(function()local aW={{'f',0.6,0.6,14.8,
14.8,m}}for aX=0,2 do for aY=0,3 do local aZ=aX*120+aY*42 local a_,a0=math.rad(
aZ),6.3-aY*1.45 local a1,a2=8+math.cos(a_)*a0,8+math.sin(a_)*a0 table.insert(aW,
{'h',a1-2,a2-0.6,4,1.2,m,aZ+118})end end table.insert(aW,{'h',7,7,2,2,m})return
aW end)()}local aX=function(aX,aY,aZ,a_,a0,a1)a1=a1 or{}local a2=al('Frame',{
Name='Icon',Size=i(aZ,aZ),Position=a1.Position,AnchorPoint=a1.AnchorPoint,ZIndex
=a1.ZIndex},aX)local a3={Root=a2,Parts={}}if type(aY)=='string'and string.match(
aY,'^rbx%a+://')then local a4=al('ImageLabel',{Size=h(1,0,1,0),Image=aY,
ScaleType=Enum.ScaleType.Fit},a2)ae(a4,'ImageColor3',a_)table.insert(a3.Parts,a4
)else local a4=aZ/16 for a5,a6 in aW[aY]or aW.cube do local a7,a8,a9,ba,bb,bc,bd
,be=table.unpack(a6,1,8)local bf=al('Frame',{Position=UDim2.fromScale(a8/16,a9/
16),Size=UDim2.fromScale(ba/16,bb/16),Rotation=bd or 0,Radius=bc and bc>0 and(bc
>=m and m or math.max(1,l(bc*a4)))or nil},a2)if a7=='r'then local bg=al(
'UIStroke',{Thickness=(be or 1.5)*a4},bf)ae(bg,'Color',a_)table.insert(a3.Parts,
bg)else bf.BackgroundTransparency=0 ae(bf,'BackgroundColor3',a7=='h'and a0 or a_
)table.insert(a3.Parts,bf)end end end function a3.Update(a4)for a5,a6 in a3.
Parts do af(a6,a4)end end return a3 end local aY=Color3.new(1,1,1)local aZ=
function(aZ)if type(aZ)=='number'or(type(aZ)=='string'and string.match(aZ,
'^%d+$'))then return'rbxassetid://'..aZ end return aZ or'logo'end local a_=
function(a_,a0,a1,a2)local a3=aZ(a_.Logo)local a4=string.match(a3,'^rbx%a+://')
~=nil if not a4 and not aW[a3]then if a_.WarnedLogo~=a3 then a_.WarnedLogo=a3
warn(('Blossom: unknown logo "%s", using "logo".'):format(tostring(a3)))end a3=
'logo'end local a5=(a4 and not a_.TintLogo)and function()return aY end or
'Accent'return aX(a0,a3,a1,a5,'Background',{Position=a2})end local a0=function(
a0,a1,a2,a3,a4)local a5={Hover=false,Press=false}local a6=a4 or a0 ae(a0,
'BackgroundColor3',function()if a5.Press and a3 then return v[a3]end if a5.Hover
then return v[a2 or'HoveredElement']end return v[a1]end)aR(a6,function()a5.Hover
=true af(a0)end,function()a5.Hover,a5.Press=false,false af(a0)end)if a6:IsA
'GuiButton'then a6.MouseButton1Down:Connect(function()a5.Press=true af(a0)end)a6
.MouseButton1Up:Connect(function()a5.Press=false af(a0)end)end return a5 end
local a1,a2,a3,a4={},{},{},{}a1.__index,a2.__index,a3.__index,a4.__index=a1,a2,
a3,a4 local a5=function(a5,a6)if a6 and a6>0 then return string.format('%.'..a6
..'f',a5)end return tostring(k(a5+0.5))end local a6={LeftShift='LS',RightShift=
'RS',LeftControl='LC',RightControl='RC',LeftAlt='LA',RightAlt='RA',MouseButton1=
'M1',MouseButton2='M2',MouseButton3='M3',Return='Ent',Backspace='Bk',One='1',Two
='2',Three='3',Four='4',Five='5',Six='6',Seven='7',Eight='8',Nine='9',Zero='0'}
local a7=function(a7)if a7==nil then return'-'end return a6[a7.Name]or a7.Name
end local a8=function(a8,a9,ba,bb)local bc=(bb or n.ChipH)-2 local bd=al('Frame'
,{Bg='Element',Radius=n.Radius,Border='Outline',Size=i(16,bc),AnchorPoint=ba and
g(1,0)or nil},a8)au(bd)local be=an(bd,{Fg='InactiveText',Text=a9,TextSize=11,X=4
,RowH=bc})return bd,be end local a9=function(a9,ba,bb,bc)local bd=a9.Size.Y.
Offset local be=function(be)local bf=math.max((bb or 2)-2,be+8)a9.Size=i(bf,bd)
ba.Position=i(k((bf-be)/2),ba.Position.Y.Offset)if bc then bc(bf+2)end return bf
end local bf=function()be(math.ceil(ba.TextBounds.X))end ba:
GetPropertyChangedSignal'TextBounds':Connect(bf)bf()return be,bf end local ba=
function(ba,bb,bc,bd,be,bf)local bg=ba.Size.Y.Offset local bh=al('TextButton',{
Size=h(1,0,1,0),ZIndex=2},ba)a0(ba,'Element',nil,nil,bh)local bi=false local bj=
ba:FindFirstChildOfClass'UIStroke'ae(bj,'Color',function()return bi and v.Accent
or v.Outline end)local bk=al('TextBox',{Fg='Text',TextSize=11,Visible=false,
ZIndex=3,ClearTextOnFocus=false,Position=i(4,am(bg,11)),Size=h(1,-8,0,bg)},ba)bk
:GetPropertyChangedSignal'Text':Connect(function()if bi then be(math.ceil(bk.
TextBounds.X))end end)bh.MouseButton1Click:Connect(function()bi=true af(bj)bk.
Text=bc()bb.Visible,bk.Visible=false,true bk:CaptureFocus()bk.CursorPosition=#bk
.Text+1 bk.SelectionStart=1 end)bk.FocusLost:Connect(function()if not bi or aq(
bk)then return end bi=false af(bj)local bl=tonumber(string.match(bk.Text,
'%-?%d*%.?%d+')or'')bk.Visible,bb.Visible=false,true if bl then bd(bl)end bf()
end)end function a4:Layout(bb)local bc=0 for bd,be in self.Sections do be.Y=bc
if not be.Dragging and not be.Dropping and be.PlacedY~=bc then be.PlacedY=not bb
and bc or nil J(be.Root,'Position',i(0,bc),bb,'Settle')end bc+=be.TotalH+n.
SectionGap end self.ContentH=math.max(0,bc-n.SectionGap)self.Scroll.CanvasSize=
i(0,self.ContentH)self:ClampScroll()end function a4:ClampScroll()self.Target=
math.clamp(self.Target,0,math.max(0,self.ContentH-(self.Tab.Window.Height-n.Pad*
2)))end function a4:ScrollTo(bb)self.Target=bb self:ClampScroll()H(self.Scroll,
'CanvasPosition',g(0,self.Target),'Soft')end function a3:Layout(bb)local bc,bd=n
.Pad,false for be,bf in self.Items do if bf.Visible then bf.Y,bd=bc,true if bf.
PlacedY~=bc then bf.PlacedY=not bb and bc or nil J(bf.Frame,'Position',i(0,bc),
bb)end bc+=bf.Height+n.Gap end end if bd then bc-=n.Gap end self.CardH=bc+n.Pad
if self.Collapsed or(not bd and#self.Items>0)then self.TotalH=self.HeaderH-8
local be=self.Card self.PlacedCard=nil if bb then H(be,'Size',h(1,-2,0,0),
'Smooth',{Done=function()if self.TotalH==self.HeaderH-8 then be.Visible=false
end end})else I(be,'Size',h(1,-2,0,0))be.Visible=false end else self.TotalH=self
.HeaderH+self.CardH self.Card.Visible=true if self.PlacedCard~=self.CardH then
self.PlacedCard=not bb and self.CardH or nil J(self.Card,'Size',h(1,-2,0,self.
CardH-2),bb)end end if not self.Dragging and self.PlacedH~=self.TotalH then self
.PlacedH=not bb and self.TotalH or nil J(self.Root,'Size',h(1,0,0,self.TotalH),
bb)end if self.Column then self.Column:Layout(bb)end end local bb=function(bb,bc
)local bd=math.rad(bc)local be,bf=math.cos(bd),math.sin(bd)for bg,bh in bb.Parts
do local bi=aW.chevron[bg]local bj,bk=bi[4],bi[5]local bl,bm=bi[2]+bj/2-8,bi[3]+
bk/2-8 local bn,bo=8+bl*be-bm*bf,8+bl*bf+bm*be bh.Position=UDim2.fromScale((bn-
bj/2)/16,(bo-bk/2)/16)bh.Rotation=bi[7]+bc end end function a3:SetCollapsed(bc,
bd)bc=bc==true if bc==(self.Collapsed==true)then return end self.Collapsed=bc if
self.CollapseFlag then self.CollapseFlag.Value=bc end if bc then self.Window:
CloseFloating()end local be=self.Chevron if be then self.ChevronAngle=self.
ChevronAngle or 0 local bf=bc and-90 or 0 if bd==false then I(self,
'ChevronAngle',bf)bb(be,bf)else H(self,'ChevronAngle',bf,'Smooth',{Step=function
(bg)bb(be,bg)end})end end self:Layout(bd~=false)end function a3:_item(bc,bd,be,
bf)local bg=al('Frame',{Size=h(1,0,0,bc)},self.Body)local bh={Frame=bg,Height=bc
,Kind=bd,Name=be,Section=self,Slots={},Visible=true,Y=0}table.insert(self.Items,
bh)if be and bf~=false then table.insert(self.Window.Index,bh)end self:Layout(
false)return bh end local bc=function(bc)local bd=0 for be,bf in bc.Slots do if
bf.Hidden then continue end bd+=bf.Gap bf.Frame.Position=h(1,-bd-1,0,k((n.Row-bf
.Height)/2)+1)bd+=bf.Width end if bc.Label then bc.Label.Size=h(1,-(bd+n.Gap+(bc
.Warned and 17 or 0)),0,n.Row)end end local bd=function(bd,be,bf,bg,bh)local bi=
{Frame=be,Width=bf,Height=bg,Gap=#bd.Slots==0 and 0 or bh}be.AnchorPoint=g(1,0)
table.insert(bd.Slots,bi)bc(bd)return bi end local be=function(be,bf,bg)local bh
=be.Window local bi={Owner=bf,Key=bg.Key,Mode=bg.Mode or'Toggle',Listening=false
,OnPress=bg.OnPress,OnRelease=bg.OnRelease,Name=bg.Name}aD(bi)local bj,bk,bl
local bm={Width=18,Height=n.ChipH,Gap=#bf.Slots==0 and 0 or n.Gap,Hidden=true}
table.insert(bf.Slots,bm)bi.Chip=false local bn=function()bj,bk=a8(bf.Frame,a7(
bi.Key),true)bm.Frame,bm.Hidden=bj,false local bn=al('TextButton',{Size=h(1,0,1,
0),ZIndex=2},bj)bl=select(2,a9(bj,bk,18,function(bo)bm.Width=bo bc(bf)end))a0(bj
,'Element',nil,nil,bn)ae(bk,'TextColor3',function()if bi.Listening then return v
.Accent end return v.InactiveText end)bn.MouseButton1Click:Connect(function()bh:
_Listen(bi)end)bn.MouseButton2Click:Connect(function()bh:OpenKeybindMenu(bj,bi)
end)bi.Chip,bi.Label=bj,bk end local bo=function()local bo=bg.Auto==true and bi.
Key==nil and not bi.Listening if not bj then if not bo then bn()end elseif bm.
Hidden~=bo then bm.Hidden=bo bj.Visible=not bo if not bo then bl()end bc(bf)end
end function bi.Refresh()bo()if bj then ai(bk,bi.Listening and'...'or a7(bi.Key)
)af(bk)end if bi.OnKeyChanged then bi.OnKeyChanged()end end function bi:Set(bp,
bq)bi.Key=bp bi.Refresh()if not bq then aE(bi,bi.Key,bi.Mode)end end bo()table.
insert(bh.Binds,bi)return bi end local bf=function(bf,bg,bh)local bi=bf.Window
local bj={Value=bh.Default or Color3.new(1,1,1),Alpha=bh.Alpha or 0,Animation=
'None',Callback=bh.Callback,Flag=bh.Flag}aD(bj)local bk=al('TextButton',{Size=i(
n.Swatch-2,n.Swatch-2),Radius=n.Radius,BackgroundTransparency=0,BackgroundColor3
=bj.Value,Border='Outline'},bg.Frame)bd(bg,bk,n.Swatch,n.Swatch,n.Gap)bj.Swatch=
bk function bj:Set(bl,bm,bn)bj.Value=bl if bm~=nil then bj.Alpha=bm end bk.
BackgroundColor3=bl if bi.Picker.Target==bj and bi.ActivePopup==bi.Picker and
not bi.Picker.Dragging then bi.Picker.Sync()end if not bn then aE(bj,bl,bj.Alpha
)end end bk.MouseButton1Click:Connect(function()bi:OpenPicker(bk,bj)end)table.
insert(bi.Colors,bj)return bj end local bg=function(bg,bh,bi,bj,bk)local bl,bm
if bi.Color then bm=bf(bg,bh,{Default=bi.Color,Alpha=bi.ColorAlpha,Callback=bi.
ColorCallback})end if(bk and not bi.NoBind)or(not bk and bi.Keybind~=nil)then bl
=be(bg,bh,{Key=bi.Keybind or nil,Mode=bi.KeybindMode,Name=bi.KeybindName or bj,
Auto=bk})end return bl,bm end local bh=function(bh,bi,bj,bk)local bl=bh.Window
bl.FlagOwners[bk]=bi if not bi.Listeners then aD(bi)end if bj.NoSave then return
nil end local bm=bh.FlagPrefix or(bh.Tab.Name..'/'..bh.Name)local bn=bj.Flag or(
bm..'/'..tostring(bj.Name or bk.Kind))local bo,bp=bn,1 while bl.Flags[bo]do bp+=
1 bo=bn..'#'..bp end bl.Flags[bo]=bi bi.Flag=bo aF(bl,bo,bi)return bo end local
bi,bj=11,3 local bk=function(bk)local bl=al('TextLabel',{TextSize=bk.TextSize,
TextWrapped=true,TextTransparency=1,Text='',Position=bk.Position,Size=h(1,0,0,
2000)},bk.Parent)bl.FontFace=bk.FontFace _[bl]=true local bm=Z[bk]ai(bl,bm and
bm.Text or bk.Text)if bm and bm.Weight then Z[bl].Weight=bm.Weight end return bl
end local bl=function(bl,bm,bn)ai(bl,bn)ai(bm,bn)end local bm=function(bm,bn,bo,
bp)if bp==nil or bp==''then return end local bq=bn.Height local br=al(
'TextLabel',{Fg='InactiveText',TextSize=bi,TextWrapped=true,Text=bp,Position=i(0
,bq+bj),Size=h(1,0,0,bi+2)},bn.Frame)local bs=bk(br)local bt=function()local bt=
math.max(math.ceil(bs.TextBounds.Y),bi+2)br.Size=h(1,0,0,bt)local bu=bq+bj+bt if
bu~=bn.Height then bn.Height=bu bn.Frame.Size=h(1,0,0,bu)bm:Layout(false)end end
bs:GetPropertyChangedSignal'TextBounds':Connect(bt)table.insert(bm.Window.
ResizeJobs,bt)bt()bo.Description=br function bo:SetDescription(bu)bl(br,bs,bu)
bt()end end local bn=220 local bo=function(bo,bp,bq,br,bs)if bp.Panel then
return bp.Panel end if bo.IsPanel then error(
[[Blossom: settings panels can't hold settings panels of their own]],3)end local
bt=bo.Window local bu=false local bv local bw=type(bs)=='table'and bs.Width or
bn local bx=function()return k(math.min(bt.ColumnW,bw))end local by=al(
'TextButton',{Name='Settings',Size=i(14,14),ZIndex=2},bq.Frame)local bz=aX(by,
'gear',14,function()if bv and bt.ShownPanel==bv then return v.Accent end return
bu and v.Text or v.InactiveText end,'Inline',{ZIndex=2})bd(bq,by,14,14,n.Gap-2)
local bA=al('Frame',{Name='ElementSettings',Size=i(bx(),10),Visible=false,Active
=true},bt.Panels)local bB=al('Frame',{Size=h(1,0,1,0)},bA)local bC=al(
'TextButton',{Bg='Background',Position=i(1,1),Size=h(1,-2,0,0),Radius=n.
PopupRadius,Border='Outline'},bB)ay(bC,'Large')local bD=al('Frame',{Position=i(n
.Pad-1,-1),Size=h(1,-(n.Pad-1)*2,1,2)},bC)local bE=al('Frame',{Name='Spare',
Visible=false},bA)bv=setmetatable({Window=bt,Tab=bo.Tab,Name=bo.Name,Root=bE,
Card=bC,Body=bD,Items={},HeaderH=0,TotalH=0,CardH=0,Y=0,Dragging=false,Dropping=
false,IsPanel=true,Owner=bp,OwnerItem=bq,OwnerSection=bo,Frame=bA,Cog=by,Slide=0
,FlagPrefix=bp.Flag or(bo.Tab.Name..'/'..bo.Name..'/'..tostring(br))},a3)bv.
Column={Layout=function()bA.Size=i(bx(),bv.TotalH)end}bv.Fader=aV(bA,bB,16)
function bv:_item(...)local bF=a3._item(self,...)bF.Group=br bF.CellWidth=bx()-n
.Pad*2 return bF end function bv.Follow()local bF,bG=by.AbsolutePosition,by.
AbsoluteSize local bH,bI=bt.Screen.AbsoluteSize,bA.AbsoluteSize local bJ=aK(g(bF
.X-8,bF.Y+bG.Y+n.Pad))local bK=bJ.Y if bK+bI.Y>bH.Y-8 then local bL=aK(g(bF.X,bF
.Y-n.Pad)).Y-bI.Y if bL>=8 then bK=bL end end local bL=math.clamp(k(bJ.X),8,math
.max(8,bH.X-bI.X-8))bK=math.clamp(k(bK),8,math.max(8,bH.Y-bI.Y-8))local bM=i(bL,
bK+l(bv.Slide))if bA.Position~=bM then bA.Position=bM end end function bv.InView
()if not aP(by)then return false end local bF=bo.Column local bG=bF and bF.
Scroll if not bG then return true end local bH,bI=by.AbsolutePosition.Y,bG.
AbsolutePosition.Y return bH+by.AbsoluteSize.Y>bI and bH<bI+bG.AbsoluteSize.Y
end function bv.Paint()bz.Update'Fast'end aR(by,function()bu=true bv.Paint()end,
function()bu=false bv.Paint()end)by.MouseButton1Click:Connect(function()if bt.
ShownPanel==bv then bt:CloseSettings()else bt:OpenSettings(bv)end end)table.
insert(bt.ResizeJobs,function()bA.Size=i(bx(),bv.TotalH)for bF,bG in bv.Items do
bG.CellWidth=bx()-n.Pad*2 end end)bv:Layout(false)bp.Panel=bv bo.Tab.Panels=bo.
Tab.Panels or{}table.insert(bo.Tab.Panels,bv)return bv end function a3:Toggle(bp
)local bq,br,bs=self.Window,bp.Name,self local bt=self:_item(n.Row,'Toggle',br)
local bu={Value=bp.Default==true,Item=bt,Callback=bp.Callback}local bv=al(
'TextButton',{Position=i(0,-3),Size=h(1,0,1,6)},bt.Frame)local bw=false local bx
=an(bt.Frame,{Text=br,Truncate=Enum.TextTruncate.AtEnd,Fg=function()if bu.Value
then return v.Text end return bw and v.InactiveText:Lerp(v.Text,0.45)or v.
InactiveText end})bt.Label=bx local by=al('Frame',{Bg=function()if not bu.Value
then return v.Element end return bp.Warning and Color3.fromRGB(236,170,72)or v.
Accent end,Size=i(n.ToggleW-2,n.ToggleH-2),Radius=m,Border='Outline'},bt.Frame)
au(by)local bz=al('Frame',{Bg=function()return bu.Value and v.Text or v.
InactiveText end,Size=i(n.ToggleKnob,n.ToggleKnob),Radius=m},by)bd(bt,by,n.
ToggleW,n.ToggleH,0)local bA=function(bA)local bB=bu.Value and n.ToggleW-2-n.
ToggleKnob-2 or 2 J(bz,'Position',i(bB,2),bA,'Knob')local bC=bA and'Fast'or
false af(by,bC)af(bz,bC)af(bx,bC)end local bB=function()if bu.Keybind then bq:
SetHotkeyActive(bu.Keybind,bu.Value)end end function bu:Set(bC,bD)bC=bC==true if
bC==bu.Value then return end bu.Value=bC bA(true)bB()if bC and bp.Warning and
not bq.WarningShown then bq.WarningShown=true bq:Notify{Text=
'Amber features can be detected or rubberband you.',Icon='info',Color=Color3.
fromRGB(236,170,72)}end if not bD then aE(bu,bC)end end aR(bv,function()bw=true
af(bx)end,function()bw=false af(bx)end)bv.MouseButton1Click:Connect(function()bu
:Set(not bu.Value)end)local bC=bp.KeybindName or(br=='Enabled'and self.Name)or
br bp.KeybindName=bC bu.Keybind,bu.Color=bg(self,bt,bp,bC,true)if bu.Keybind
then bu.Keybind.OnPress=function()if bu.Keybind.Mode=='Hold'then bu:Set(true)
else bu:Set(not bu.Value)end end bu.Keybind.OnRelease=function()if bu.Keybind.
Mode=='Hold'then bu:Set(false)end end bu.Keybind.OnKeyChanged=bB end bA(false)
bB()bm(self,bt,bu,bp.Description)local bD=bh(self,bu,bp,bt)if bD and bu.Keybind
then bq.Flags[bD..'/Key']=bu.Keybind aF(bq,bD..'/Key',bu.Keybind)end if bD and
bu.Color then bq.Flags[bD..'/Color']=bu.Color aF(bq,bD..'/Color',bu.Color)end
function bu:Settings(bE)return bo(bs,bu,bt,br,bE)end if type(bp.Settings)==
'function'then bp.Settings(bu:Settings())end return bu end function a3:Label(bp)
local bq=bp.Name or bp.Text local br=self:_item(n.Row,'Label',bq,false)local bs=
an(br.Frame,{Text=bq,Truncate=Enum.TextTruncate.AtEnd})br.Label=bs local bt={
Item=br,Instance=bs}function bt:Set(bu)ai(bs,bu)end bt.Keybind,bt.Color=bg(self,
br,bp,bq)bm(self,br,bt,bp.Description)local bu=self function bt:Settings(bv)
return bo(bu,bt,br,bq,bv)end if type(bp.Settings)=='function'then bp.Settings(bt
:Settings())end return bt end function a3:Divider(bp)if type(bp)=='string'then
bp={Text=bp}end local bq=bp and(bp.Text or bp.Name)if bq==''then bq=nil end
local br=bq and n.Row or n.DividerH local bs=self:_item(br,'Divider',nil,false)
local bt=k((br-n.DividerH)/2)local bu=al('Frame',{Bg='Element',Position=i(1,bt+1
),Size=h(1,-2,0,n.DividerH-2),Radius=m,Border='Outline'},bs.Frame)local bv={Item
=bs,Bar=bu}if bq then local bw=an(bs.Frame,{Text=bq,Fg='InactiveText',Weight=
Enum.FontWeight.SemiBold})bv.Instance=bw local bx=function()local bx=math.ceil(
bw.TextBounds.X)+n.Gap+2 bw.Size=i(bx,n.Row)bu.Position=i(bx+1,bt+1)bu.Size=h(1,
-bx-2,0,n.DividerH-2)end bw:GetPropertyChangedSignal'TextBounds':Connect(bx)bx()
function bv:Set(by)ai(bw,by)bx()end end return bv end function a3:Keybind(bp)
local bq=self:_item(n.Row,'Keybind',bp.Name)bq.Label=an(bq.Frame,{Text=bp.Name,
Truncate=Enum.TextTruncate.AtEnd})local br=be(self,bq,{Key=bp.Default,Mode=bp.
Mode,Name=bp.Name,OnPress=bp.Callback})br.Item=bq bm(self,bq,br,bp.Description)
bh(self,br,bp,bq)return br end function a3:Colorpicker(bp)local bq=self:_item(n.
Row,'Colorpicker',bp.Name,bp.Indexed)bq.Label=an(bq.Frame,{Text=bp.Name,Truncate
=Enum.TextTruncate.AtEnd})local br=bf(self,bq,bp)br.Item=bq bm(self,bq,br,bp.
Description)bh(self,br,bp,bq)return br end local bp=function(bp,bq)if bq and bq.
CellWidth then return bq.CellWidth-2 end local br=bq and bq.Section and bq.
Section.Tab local bs=br and br.Wide and bp.ColumnW*2+n.Pad or bp.ColumnW return
bs-n.Pad*2-2 end local bq=function(bq)local br=al('Frame',{Bg='Element',Position
=i(1,n.TrackY+1),Size=h(1,-2,0,n.TrackH-2),Radius=m,Border='Outline'},bq)au(br)
local bs=al('Frame',{Name='Fill',Bg='Accent',Radius=m,Size=h(0,0,1,0)},br)au(bs)
local bt=al('TextButton',{Position=i(-4,n.Row),Size=h(1,8,0,n.Row+1),ZIndex=4},
bq)return br,bs,bt end local br=function(br)return al('Frame',{Name='Knob',Bg=
'Text',Size=i(n.Knob,n.Knob),Radius=m,ZIndex=3},br)end local bs=function(bs,bt)
return l(n.TrackInset+bs*(bt-n.TrackInset*2))end local bt=function(bt,bu,bv)J(bt
,'Position',i(bu-k(n.Knob/2),k((n.TrackH-2-n.Knob)/2)),bv,'Follow')end local bu=
function(bu,bv)local bw=n.TrackInset return aG((bv.X-bu.AbsolutePosition.X-bw)/(
bu.AbsoluteSize.X-bw*2))end function a3:Slider(bv)local bw=self:_item(n.SliderH,
'Slider',bv.Name)local bx=an(bw.Frame,{Text=bv.Name,Truncate=Enum.TextTruncate.
AtEnd})bw.Caption=bx local by,bz=bv.Min or 0,bv.Max or 100 local bA,bB=bv.
Decimals or 0,bv.Suffix or''local bC={Value=by,Item=bw,Callback=bv.Callback}
function bC.Display()return a5(bC.Value,bA)..bB end local bD,bE=a8(bw.Frame,'',
true,n.ValueChipH)bD.Position=h(1,-1,0,0)local bF,bG=a9(bD,bE,24,function(bF)bx.
Size=h(1,-(bF+n.Gap),0,n.Row)end)local bH,bI,bJ=bq(bw.Frame)local bK=br(bH)local
bL=function(bL)local bM=bz==by and 0 or(bC.Value-by)/(bz-by)local bN=bs(bM,bp(
self.Window,bw))bt(bK,bN,bL)J(bI,'Size',h(0,bN,1,0),bL,'Follow')end function bC:
Set(bM,bN,bO)local bP=10^-bA bM=math.clamp(k(bM/bP+0.5)*bP,by,bz)local bQ=bM~=bC
.Value bC.Value=bM ai(bE,a5(bM,bA)..bB)bL(bO~=false)if bQ and not bN then aE(bC,
bM)end end ba(bD,bE,function()return a5(bC.Value,bA)end,function(bM)bC:Set(bM)
end,bF,bG)local bM=function(bM)bC:Set(by+(bz-by)*bu(bH,bM))end bJ.InputBegan:
Connect(function(bN)if not aH(bN)then return end bM(aJ())aM(bM)end)table.insert(
self.Window.ResizeJobs,function()bL(false)end)bC:Set(bv.Default or by,true,false
)bm(self,bw,bC,bv.Description)bh(self,bC,bv,bw)return bC end function a3:
RangeSlider(bv)local bw=self:_item(n.SliderH,'Range Slider',bv.Name)local bx=an(
bw.Frame,{Text=bv.Name,Truncate=Enum.TextTruncate.AtEnd})bw.Caption=bx local by,
bz=bv.Min or 0,bv.Max or 100 local bA,bB=bv.Decimals or 0,bv.Suffix or''local bC
=bv.Default or{by,bz}local bD={Value={bC[1],bC[2]},Item=bw,Callback=bv.Callback}
function bD.Display()return a5(bD.Value[1],bA)..' - '..a5(bD.Value[2],bA)..bB
end local bE,bF=a8(bw.Frame,'',true,n.ValueChipH)local bG,bH=a8(bw.Frame,'',true
,n.ValueChipH)bE.Position=h(1,-1,0,0)local bI,bJ=24,24 local bK=function()bG.
Position=h(1,-(bI+n.ChipGap+1),0,0)bx.Size=h(1,-(bI+bJ+n.ChipGap+n.Gap),0,n.Row)
end local bL,bM=a9(bE,bF,24,function(bL)bI=bL bK()end)local bN,bO=a9(bG,bH,24,
function(bN)bJ=bN bK()end)local bP,bQ,bR=bq(bw.Frame)local bS,bT=br(bP),br(bP)
local bU=function(bU)if bz==by then return 0 end return(bU-by)/(bz-by)end local
bV=function(bV)local bW=bp(self.Window,bw)local bX,bY=bs(bU(bD.Value[1]),bW),bs(
bU(bD.Value[2]),bW)bt(bS,bX,bV)bt(bT,bY,bV)J(bQ,'Position',h(0,bX,0,0),bV,
'Follow')J(bQ,'Size',h(0,bY-bX,1,0),bV,'Follow')end local bW=function(bW)local
bX=10^-bA return math.clamp(k(bW/bX+0.5)*bX,by,bz)end function bD:Set(bX,bY,bZ)
local b_,b0=bW(bX[1]),bW(bX[2])bD.Value={math.min(b_,b0),math.max(b_,b0)}ai(bH,
a5(bD.Value[1],bA)..bB)ai(bF,a5(bD.Value[2],bA)..bB)bV(bZ~=false)if not bY then
aE(bD,bD.Value)end end ba(bG,bH,function()return a5(bD.Value[1],bA)end,function(
bX)bD:Set{math.min(bW(bX),bD.Value[2]),bD.Value[2]}end,bN,bO)ba(bE,bF,function()
return a5(bD.Value[2],bA)end,function(bX)bD:Set{bD.Value[1],math.max(bW(bX),bD.
Value[1])}end,bL,bM)local bX=1 local bY=function(bY)return bW(by+(bz-by)*bu(bP,
bY))end local bZ=function(bZ)local b_,b0=bY(bZ),{bD.Value[1],bD.Value[2]}if bX==
1 then b0[1]=math.min(b_,b0[2])else b0[2]=math.max(b_,b0[1])end if b0[1]==bD.
Value[1]and b0[2]==bD.Value[2]then return end bD:Set(b0)end bR.InputBegan:
Connect(function(b_)if not aH(b_)then return end local b0=aJ()local b1=bY(b0)bX=
math.abs(b1-bD.Value[1])<=math.abs(b1-bD.Value[2])and 1 or 2 bZ(b0)aM(bZ)end)
table.insert(self.Window.ResizeJobs,function()bV(false)end)bD:Set(bD.Value,true,
false)bm(self,bw,bD,bv.Description)bh(self,bD,bv,bw)return bD end local bv,bw,bx
,by=0.4,0.12,0.03,1.6 local bz=function(bz)local bA=string.format('%.6f',bz)bA=
string.gsub(bA,'0+$','')local bB=string.find(bA,'.',1,true)return bB and#bA-bB
or 0 end function a3:Number(bA)local bB=self.Window local bC=self:_item(n.Row,
'Number',bA.Name)bC.Label=an(bC.Frame,{Text=bA.Name,Truncate=Enum.TextTruncate.
AtEnd})local bD,bE=bA.Min or-math.huge,bA.Max or math.huge local bF=bA.Step or 1
local bG,bH=bA.Decimals or bz(bF),bA.Suffix or''local bI={Value=0,Item=bC,
Callback=bA.Callback}function bI.Display()return a5(bI.Value,bG)..bH end local
bJ=n.ChipH-2 local bK=al('Frame',{Size=i(60,bJ)},bC.Frame)local bL=bd(bC,bK,60,n
.ChipH,n.Gap)local bM,bN=a8(bK,'-')local bO,bP=a8(bK,'')local bQ,bR=a8(bK,'+')
local bS=function(bS)local bT=bJ+2+n.ChipGap local bU=bT+bS+n.ChipGap bM.
Position=i(0,0)bO.Position=i(bT,0)bQ.Position=i(bU,0)bK.Size=i(bU+bJ,bJ)bL.Width
=bU+bJ+2 bc(bC)end local bT=function(bT,bU)bT.Size=i(bJ,bJ)local bV=function()bU
.Position=i(k((bJ-math.ceil(bU.TextBounds.X))/2),bU.Position.Y.Offset)end bU:
GetPropertyChangedSignal'TextBounds':Connect(bV)bV()local bW=al('TextButton',{
Size=h(1,0,1,0),ZIndex=2},bT)a0(bT,'Element',nil,nil,bW)return bW end local bU,
bV=bT(bM,bN),bT(bQ,bR)local bW,bX=a9(bO,bP,32,bS)function bI:Set(bY,bZ)bY=
tonumber(bY)if not bY or bY~=bY then return end local b_=10^bG bY=math.clamp(k(
bY*b_+0.5)/b_,bD,bE)local b0=bY~=bI.Value bI.Value=bY ai(bP,bI.Display())if b0
and not bZ then aE(bI,bY)end end local bY=function(bY)bI:Set(bI.Value+bY*bF)end
ba(bO,bP,function()return a5(bI.Value,bG)end,function(bZ)bI:Set(bZ)end,bW,bX)
local bZ=function(bZ)bY(bZ)local b_,b0=0,bv aM(nil,nil,function(b1,b2)b_+=b2
while b_>=b0 do bY(bZ)b0+=bw+(bx-bw)*aG((b_-bv)/by)end end)end bU.InputBegan:
Connect(function(b_)if aH(b_)then bZ(-1)end end)bV.InputBegan:Connect(function(
b_)if aH(b_)then bZ(1)end end)bB:_onWheel(bC,function(b_,b0)if not bC.Visible or
self.Collapsed==true or self.Tab~=bB.CurrentTab or not aL(bK,b_,1)then return
false end bY(b0>0 and 1 or-1)return true end)bI:Set(bA.Default or 0,true)bm(self
,bC,bI,bA.Description)bh(self,bI,bA,bC)return bI end local bA=function(bA)if bA
==nil then return{}end if type(bA)~='table'then return{bA}end local bB={}for bC,
bD in bA do if type(bC)=='number'then table.insert(bB,bD)elseif bD==true then
table.insert(bB,bC)end end return bB end local bB=function(bB,bC,bD)local bE={
Options=bD.Options or{},Multi=bD.Multi==true,Open=false,Value=nil,Callback=bD.
Callback}if bE.Multi then bE.Value={}for bF,bG in bA(bD.Default)do bE.Value[bG]=
true end else bE.Value=bA(bD.Default)[1]end local bF=al('TextButton',{Position=
i(1,(bD.Y or 0)+1),Size=h(1,-2,0,n.InputH-2),Radius=n.Radius,
BackgroundTransparency=0},bC)a0(bF,'Element')au(bF)local bG=al('UIStroke',{
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=1},bF)ae(bG,'Color',
function()return bE.Open and v.Accent or v.Outline end)local bH=an(bF,{Fg=
'InactiveText',TextSize=13,X=7,RowH=n.InputH-2,Right=28,Truncate=Enum.
TextTruncate.AtEnd})aX(bF,'layout',14,'InactiveText','Element',{AnchorPoint=g(1,
0),Position=h(1,-5,0,5)})local bI=al('TextButton',{Bg='Background',
BackgroundTransparency=1,Radius=n.Radius,Visible=false,Size=i(10,0)},bB.
Dropdowns)local bJ=al('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
Thickness=1,Transparency=1},bI)ae(bJ,'Color','Outline')local bK=al(
'ScrollingFrame',{Size=h(1,0,1,0),ScrollBarThickness=0,CanvasSize=i(0,0)},bI)
local bL,bM,bN={},0,false local bO=false local bP=an(bI,{Fg='InactiveText',Text=
bD.Empty or'No options',TextSize=13,X=9,RowH=n.ListRowH,Right=8,TextTransparency
=1})bE.Reveal=0 local bQ=function(bQ)if bE.Multi then return bE.Value[bQ]==true
end return bE.Value==bQ end local bR=function()if not bE.Multi then return bE.
Value and tostring(bE.Value)or'None'end local bR={}for bS,bT in bE.Options do if
bE.Value[bT]then table.insert(bR,tostring(bT))end end return#bR>0 and table.
concat(bR,', ')or'None'end local bS=function(bS)local bT=bE.Reveal bS.Button.
BackgroundTransparency=1-math.max(bS.Sel,bS.Hov)*bT bS.Bar.
BackgroundTransparency=1-bS.Sel*bT bS.Text.TextTransparency=1-bT end local bT=
function()local bT=bE.Reveal bI.BackgroundTransparency=1-bT bJ.Transparency=1-bT
bP.TextTransparency=1-bT for bU,bV in bL do bS(bV)end end local bU=function(bU)
local bV=bU and'Fast'or false for bW,bX in bL do local bY=bQ(bX.Option)if bU
then H(bX,'Sel',bY and 1 or 0,'Fast',{Step=function()bS(bX)end})else I(bX,'Sel',
bY and 1 or 0)bS(bX)end J(bX.Text,'Position',i(bY and 17 or 8,bX.TextY),bU,
'Smooth')af(bX.Text,bV)af(bX.Button,bV)end ai(bH,bR())end local bV=function()for
bV,bW in bL do bW.Button:Destroy()end bL={}local bV=#bE.Options bK.CanvasSize=i(
0,bV*n.ListRowH)bP.Visible=bV==0 bO=not bI.Visible if bO then ai(bH,bR())return
end for bW,bX in bE.Options do local bY={Option=bX,Sel=0,Hov=0,Hovering=false}bY
.Button=al('TextButton',{Bg=function()return bY.Hovering and v.Inline or v.Tab
end,BackgroundTransparency=1,Position=i(0,(bW-1)*n.ListRowH),Size=h(1,0,0,n.
ListRowH),Radius=(bW==1 or bW==bV)and n.Radius or nil},bK)bY.Bar=al('Frame',{Bg=
'Accent',BackgroundTransparency=1,Position=i(7,6),Size=i(2,12)},bY.Button)bY.
Text=an(bY.Button,{Text=tostring(bX),X=8,TextSize=13,RowH=n.ListRowH,Right=18,
Truncate=Enum.TextTruncate.AtEnd,TextTransparency=1,Fg=function()return bQ(bX)
and v.Text or v.InactiveText end})bY.TextY=bY.Text.Position.Y.Offset local bZ=
function()bS(bY)end aR(bY.Button,function()bY.Hovering=true af(bY.Button)H(bY,
'Hov',1,'Fast',{Step=bZ})end,function()bY.Hovering=false af(bY.Button)H(bY,'Hov'
,0,'Fast',{Step=bZ})end)bY.Button.MouseButton1Click:Connect(function()if bE.
Multi then bE.Value[bX]=not bE.Value[bX]or nil bU(true)aE(bE,bE.Value)else bE:
Set(bX)bE:Toggle(false)end end)table.insert(bL,bY)end bU(false)end local bW=
function()bM=math.clamp(#bE.Options,1,bD.MaxRows or 10)*n.ListRowH end local bX=
function()local bX,bY=bF.AbsolutePosition,bF.AbsoluteSize local bZ=bB.Screen.
AbsolutePosition.Y+bB.Screen.AbsoluteSize.Y bN=bX.Y+bY.Y+6+bM>bZ-8 and bX.Y-6-bM
>bB.Screen.AbsolutePosition.Y+8 local b_=aK(g(bX.X,bN and bX.Y-6 or bX.Y+bY.Y+6)
)bI.AnchorPoint=bN and g(0,1)or g(0,0)bI.Position=i(b_.X,b_.Y)end bE.Follow=bX
bE.Display=bR function bE:Toggle(bY)if bY==nil then bY=not bE.Open end if bY==bE
.Open then return end bE.Open=bY af(bG)local bZ=bF.AbsoluteSize.X if bY then if
bB.OpenDropdown and bB.OpenDropdown~=bE then bB.OpenDropdown:Toggle(false)end bB
.OpenDropdown=bE bW()bX()bI.Visible=true if bO then bV()end bI.Size=i(bZ,bM)H(bE
,'Reveal',1,'Fast',{Step=bT})local b_=not bE.Multi and table.find(bE.Options,bE.
Value)local b0=math.max(0,#bE.Options*n.ListRowH-bM)bK.CanvasPosition=g(0,b_ and
math.clamp(k((b_-1)*n.ListRowH-(bM-n.ListRowH)/2),0,b0)or 0)for b1,b2 in bL do
local b3=(b1-1)*n.ListRowH b2.Button.Position=i(0,b3+6)task.delay(math.min(b1,10
)*0.012,function()if b2.Button.Parent then J(b2.Button,'Position',i(0,b3),bE.
Open,'Smooth')end end)end else if bB.OpenDropdown==bE then bB.OpenDropdown=nil
end H(bE,'Reveal',0,'Fast',{Step=bT,Done=function()bI.Visible=false end})end end
function bE:Set(bY,bZ)if bE.Multi then bE.Value={}for b_,b0 in bA(bY)do bE.Value
[b0]=true end else bE.Value=bA(bY)[1]end bU(true)if not bZ then aE(bE,bE.Value)
end end function bE:SetOptions(bY)bE.Options=bY bV()if bE.Open then bW()bI.Size=
i(bF.AbsoluteSize.X,bM)end end bE.Input,bE.Panel=bF,bI bF.Destroying:Once(
function()ac(bE)bI:Destroy()end)bF.MouseButton1Click:Connect(function()if bB.
DropdownClosedBy==bF and os.clock()-bB.DropdownClosedAt<0.25 then return end bE:
Toggle()end)bV()return bE end function a3:Dropdown(bC)local bD=self:_item(n.
DropdownH,'Dropdown',bC.Name)an(bD.Frame,{Text=bC.Name,Truncate=Enum.
TextTruncate.AtEnd})bC.Y=n.DropdownH-n.InputH local bE=bB(self.Window,bD.Frame,
bC)bE.Item=bD bm(self,bD,bE,bC.Description)bh(self,bE,bC,bD)return bE end
function a3:Chips(bC)local bD,bE,bF=self.Window,self,bC.Name local bG=self:
_item(n.Row,'Chips',bF)local bH=bC.Multi~=false local bI=bC.Stretch~=false local
bJ={Item=bG,Multi=bH,Options=bC.Options or{},Callback=bC.Callback,Pills={}}local
bK,bL,bM=7,22,4 local bN=bF and bK+16+5 or bK local bO=al('Frame',{Bg='Inline',
Position=i(1,1),Size=h(1,-2,1,-2),Radius=n.Radius,Border='Outline'},bG.Frame)if
bF then an(bO,{Text=bF,X=bK,Y=bK-1,RowH=16,Right=bK,Truncate=Enum.TextTruncate.
AtEnd})end if bH then bJ.Value={}for bP,bQ in bA(bC.Default)do bJ.Value[bQ]=true
end else bJ.Value=bA(bC.Default)[1]end function bJ:IsSelected(bP)if bH then
return bJ.Value[bP]==true end return bJ.Value==bP end function bJ.Display()local
bP={}for bQ,bR in bJ.Options do if bJ:IsSelected(bR)then table.insert(bP,
tostring(bR))end end return#bP>0 and table.concat(bP,', ')or'None'end local bP=
function(bP,bQ)af(bP.Button,bQ)af(bP.Stroke,bQ)af(bP.Text,bQ)end local bQ=
function(bQ)for bR,bS in bJ.Pills do bP(bS,bQ and'Fast'or false)end end local bR
local bS=false local bT=function()if bS then return end bS=true task.defer(
function()bS=false if bO.Parent then bR(false)end end)end function bR(bU)local
bV=bp(bD,bG)-bK*2 local bW,bX,bY={},0 for bZ,b_ in bJ.Pills do local b0=math.
ceil(b_.Text.TextBounds.X)+14 b_.Natural=b0 local b1=math.min(b0,bV)if not bY or
(bX>0 and bX+bM+b1>bV)then bY,bX={},0 table.insert(bW,bY)end bX+=(bX>0 and bM or
0)+b1 table.insert(bY,b_)end local bZ=bN for b_,b0 in bW do local b1,b2={},0 for
b3,b4 in b0 do b1[b3]=math.min(b4.Natural,bV)b2+=b1[b3]end local b3=bI and math.
max(0,bV-b2-bM*(#b0-1))or 0 local b4,b5=k(b3/#b0),b3%#b0 local b6=0 for b7,b8 in
b0 do local b9=b1[b7]+b4+((b7>#b0-b5)and 1 or 0)b8.Y=bZ b8.Button.
ClipsDescendants=b8.Natural>bV b8.Button.Size=i(b9-2,bL-2)local ca=b8.Natural-14
local cb=b8.Natural>bV and 6 or k((b9-2-ca)/2)b8.Text.Position=i(cb,b8.Text.
Position.Y.Offset)J(b8.Button,'Position',i(bK+b6+1,bZ+1),bU,'Smooth')b6+=b9+bM
end if b_<#bW then bZ+=bL+bM end end local b_=#bJ.Pills>0 and bZ+bL or bN-(bF
and 5 or 0)local b0=b_+bK+2 if b0~=bG.Height then bG.Height=b0 bG.Frame.Size=h(1
,0,0,b0)bE:Layout(bU)end end local bU=function(bU)local bV={Option=bU,Hover=
false,Y=0}bV.Button=al('TextButton',{Bg=function()local bW=bJ:IsSelected(bU)and
v.Element:Lerp(v.Accent,0.14)or v.Element return bV.Hover and bW:Lerp(v.
HoveredElement,0.5)or bW end,Border=function()if bJ:IsSelected(bU)then return v.
Accent end return bV.Hover and v.Outline:Lerp(v.InactiveText,0.35)or v.Outline
end,BackgroundTransparency=0,Radius=n.Radius,Size=i(20,bL-2),Position=i(bK+1,bN+
1)},bO)bV.Stroke=bV.Button:FindFirstChildOfClass'UIStroke'au(bV.Button)bV.Text=
an(bV.Button,{Text=tostring(bU),TextSize=12,X=6,W=1000,RowH=bL-2,Fg=function()if
bJ:IsSelected(bU)then return v.Text end return bV.Hover and v.InactiveText:Lerp(
v.Text,0.45)or v.InactiveText end})bV.Text:GetPropertyChangedSignal'TextBounds':
Connect(bT)aR(bV.Button,function()bV.Hover=true bP(bV,'Fast')end,function()bV.
Hover=false bP(bV,'Fast')end)bV.Button.MouseButton1Click:Connect(function()if bH
then bJ.Value[bU]=not bJ.Value[bU]or nil elseif bJ.Value==bU then return else bJ
.Value=bU end bQ(true)aE(bJ,bJ.Value)end)bV.Entry=setmetatable({Name=tostring(bU
),Kind='Option',Group=bF,Section=bE,Frame=bV.Button,Option=bU},{__index=function
(bW,bX)if bX=='Y'then return bG.Y+1+bV.Y end if bX=='Visible'then return bG.
Visible end return nil end})table.insert(bD.Index,bV.Entry)bD.FlagOwners[bV.
Entry]=bJ return bV end local bV=function()for bV,bW in bJ.Pills do local bX=
table.find(bD.Index,bW.Entry)if bX then table.remove(bD.Index,bX)end bD.
FlagOwners[bW.Entry]=nil bW.Button:Destroy()end bJ.Pills={}for bV,bW in bJ.
Options do table.insert(bJ.Pills,bU(bW))end bQ(false)end function bJ:Set(bW,bX)
if bH then bJ.Value={}for bY,bZ in bA(bW)do bJ.Value[bZ]=true end else bJ.Value=
bA(bW)[1]end bQ(true)if not bX then aE(bJ,bJ.Value)end end function bJ:
SetOptions(bW)bJ.Options=bW or{}bV()bR(true)end bV()bR(false)table.insert(bD.
ResizeJobs,function()bR(false)end)bh(self,bJ,bC,bG)return bJ end function a3:
Button(bC)local bD=self:_item(n.ButtonH,'Button',bC.Name)local bE=self.Window
local bF=al('TextButton',{Position=i(1,1),Size=h(1,-2,0,n.ButtonH-2),Radius=n.
Radius,Border='Outline',BackgroundTransparency=0},bD.Frame)a0(bF,'Element',
'HoveredElement','Inline')au(bF)local bG={Item=bD,Instance=bF,Callback=bC.
Callback,Armed=false}local bH,bI=ao(bF,bp(bE,bD),{Text=bC.Name,TextSize=13,RowH=
n.ButtonH-2,Fg=function()return bG.Armed and v.Accent or v.Text end})local bJ=bC
.Confirm==true and'Confirm?'or bC.Confirm local bK=bC.ConfirmTime or 3 local bL=
bF:FindFirstChildOfClass'UIStroke'ae(bL,'Color',function()return bG.Armed and v.
Accent or v.Outline end)local bM,bN local bO=bp(bE,bD)local bP=function()if not
bM then return end local bP=bO-12 bM.Size=i(bP,n.ButtonH-2)bN.Size=bM.Size local
bQ=math.min(math.ceil(bN.TextBounds.X),bP)bM.Position=i(k((bO-bQ)/2),bM.Position
.Y.Offset)end local bQ=function(bQ)if not bM then bM=an(bF,{Text='',TextSize=13,
RowH=n.ButtonH-2,Fg='Accent'})bN=an(bF,{Text='',TextSize=13,RowH=n.ButtonH-2,
TextTransparency=1})_[bN]=true bN:GetPropertyChangedSignal'TextBounds':Connect(
bP)end ai(bM,bQ)ai(bN,(string.gsub(bQ,'%d','0')))bP()end table.insert(bE.
ResizeJobs,function()bO=bp(bE,bD)bI(bO)bP()end)local bR local function bS(bT)if
bG.Armed==bT then return end bG.Armed=bT if bR then C[bR]=nil bR=nil end bH.
Visible=not bT if bM then bM.Visible=bT end af(bL,'Fast')af(bH,'Fast')if not bT
then return end local bU,bV=bK local bW=function()local bW=('%s (%.1fs)'):
format(bJ,math.ceil(math.max(bU,0)*10-1e-6)/10)if bW~=bV then bV=bW bQ(bV)end
end bW()bR=function(bX)bU-=bX if bU<=0 then bS(false)else bW()end end C[bR]=true
V()end bG.Disarm=function()bS(false)end bF.Destroying:Once(function()if bR then
C[bR]=nil bR=nil end end)bF.MouseButton1Click:Connect(function()if bJ and not bG
.Armed then bS(true)return end bS(false)az(bG.Callback)end)return bG end
function a3:Textbox(bC)local bD=self:_item(n.InputH,'Textbox',bC.Name or bC.
Placeholder)local bE=al('Frame',{Bg='Element',Position=i(1,1),Size=h(1,-2,0,n.
InputH-2),Radius=n.Radius,Border='Outline'},bD.Frame)au(bE)local bF=at(bE,{
Position=i(7,0),Size=h(1,-14,1,0),RowH=n.InputH-2,TextSize=13,Placeholder=bC.
Placeholder or bC.Name or'',Default=bC.Default})local bG=bF.Box local bH={Item=
bD,Instance=bG,Field=bF,Value=bG.Text,Callback=bC.Callback}function bH:Set(bI,bJ
)bG.Text=bI bH.Value=bI if not bJ then aE(bH,bI)end end local bI=bE:
FindFirstChildOfClass'UIStroke'local bJ=false ae(bI,'Color',function()return bJ
and v.Accent or v.Outline end)bG.Focused:Connect(function()bJ=true af(bI)end)bG.
FocusLost:Connect(function()if aq(bG)then return end bJ=false af(bI)bH:Set(bG.
Text)end)bh(self,bH,bC,bD)return bH end function a3:Listbox(bC)local bD=bC.
Height or 177 local bE=self:_item(bD,'Listbox',bC.Name,false)local bF=al(
'ScrollingFrame',{Bg='Inline',Position=i(1,1),Size=h(1,-2,0,bD-2),Radius=n.
Radius,Border='Outline',ScrollBarThickness=0,CanvasSize=i(0,0)},bE.Frame)local
bG={Options={},Value=nil,Item=bE,Callback=bC.Callback}aD(bG)local bH={}local bI=
an(bF,{Fg='InactiveText',Text=bC.Empty or'Nothing here yet',TextSize=13,X=10,Y=2
,RowH=n.ListRowH,Right=8})local bJ=function(bJ)local bK=bJ and'Fast'or false for
bL,bM in bH do local bN=bG.Value==bM.Option af(bM.Text,bK)J(bM.Text,'Position',
i(bN and 17 or 8,bM.TextY),bJ,'Smooth')J(bM.Bar,'BackgroundTransparency',bN and
0 or 1,bJ,'Fast')end end function bG:Set(bK,bL)bG.Value=bK bJ(true)if not bL
then aE(bG,bK)end end function bG:SetOptions(bK)for bL,bM in bH do bM.Button:
Destroy()end bH,bG.Options={},bK for bL,bM in bK do local bN={Option=bM}bN.
Button=al('TextButton',{Bg='HoveredElement',BackgroundTransparency=1,Position=i(
2,2+(bL-1)*n.ListRowH),Size=h(1,-4,0,n.ListRowH),Radius=n.SmallRadius},bF)_[bN.
Button]=true bN.Bar=al('Frame',{Bg='Accent',BackgroundTransparency=1,Position=i(
6,6),Size=i(2,12)},bN.Button)bN.Text=an(bN.Button,{Text=bM,X=8,TextSize=13,RowH=
n.ListRowH,Right=18,Truncate=Enum.TextTruncate.AtEnd,Fg=function()return bG.
Value==bM and v.Text or v.InactiveText end})bN.TextY=bN.Text.Position.Y.Offset
aR(bN.Button,function()H(bN.Button,'BackgroundTransparency',0,'Fast')end,
function()H(bN.Button,'BackgroundTransparency',1,'Fast')end)bN.Button.
MouseButton1Click:Connect(function()bG:Set(bM)end)table.insert(bH,bN)end bF.
CanvasSize=i(0,4+#bK*n.ListRowH)bI.Visible=#bK==0 bJ(false)end bG:SetOptions(bC.
Options or{})return bG end function a3:Gallery(bC)local bD=self.Window local bE,
bF,bG=bC.Columns or 4,bC.CellHeight or 84,n.Gap local bH=bC.Height or(3*bF+2*bG)
local bI=bF+bG local bJ=(math.ceil(bH/bI)+1)*bE local bK=self:_item(bH,'Gallery'
,bC.Name,false)local bL={Item=bK,Items={},Value=nil,Callback=bC.Callback}aD(bL)
local bM=al('ScrollingFrame',{Size=h(1,0,1,0),CanvasSize=i(0,0),ClipsDescendants
=true,ScrollingDirection=Enum.ScrollingDirection.Y},bK.Frame)bM.
ScrollBarThickness,bM.ScrollBarImageTransparency=3,0 ae(bM,
'ScrollBarImageColor3','Accent')local bN=al('Frame',{Position=i(1,1),Size=h(1,-8
,0,0)},bM)local bO=an(bK.Frame,{Fg='InactiveText',Text=bC.Empty or
'Nothing here yet',TextSize=13,X=10,Y=8,Right=8})local bP={}local bQ=function()
for bQ,bR in bP do af(bR.Button)af(bR.Stroke)af(bR.Name)end end for bR=1,bJ do
local bS={Entry=nil,Hover=false}local bT=function()return bS.Entry~=nil and bS.
Entry.Key==bL.Value end bS.Button=al('TextButton',{Bg=function()return bS.Hover
and v.HoveredElement or v.Element end,Size=h(1/bE,-math.ceil(bG*(bE-1)/bE),0,bF)
,Radius=n.CardRadius,Visible=false},bN)bS.Stroke=al('UIStroke',{ApplyStrokeMode=
Enum.ApplyStrokeMode.Border,Thickness=1},bS.Button)ae(bS.Stroke,'Color',function
()return bT()and v.Accent or v.Outline end)bS.View=al('ViewportFrame',{Position=
i(4,9),Size=h(1,-8,1,-31)},bS.Button)bS.Name=an(bS.Button,{X=8,Y=bF-23,TextSize=
11,RowH=16,Right=6,Truncate=Enum.TextTruncate.AtEnd,Fg=function()return bT()and
v.Text or v.InactiveText end})bS.Tag=an(bS.Button,{Fg='Accent',X=6,Y=3,TextSize=
9,RowH=10,W=50,Weight=Enum.FontWeight.Bold,ZIndex=2})bS.Note=an(bS.Button,{Fg=
'InactiveText',X=6,Y=3,TextSize=9,RowH=10,Right=6,ZIndex=2})bS.Note.
TextXAlignment=Enum.TextXAlignment.Right bS.Bar=al('Frame',{
BackgroundTransparency=0,Position=h(0,8,1,-4),Size=h(1,-16,0,2),Radius=m},bS.
Button)aR(bS.Button,function()bS.Hover=true af(bS.Button)end,function()bS.Hover=
false af(bS.Button)end)bS.Button.MouseButton1Click:Connect(function()if bS.Entry
then bL:Set(bS.Entry.Key)end end)bP[bR]=bS end local bR=function(bR,bS)bR.Entry=
bS bR.Button.Visible=bS~=nil for bT,bU in bR.View:GetChildren()do bU:Destroy()
end if not bS then return end ai(bR.Name,bS.Name or'')ai(bR.Tag,bS.Tag or'')ai(
bR.Note,bS.Note or'')bR.Bar.Visible=bS.Color~=nil if bS.Color then bR.Bar.
BackgroundColor3=bS.Color end if bS.Draw then local bT,bU=pcall(bS.Draw,bR.View)
if not bT then warn('gallery:',bU)end end af(bR.Stroke,false)af(bR.Name,false)
end local bS=function()local bS=math.max(0,math.floor(bM.CanvasPosition.Y/bI))*
bE for bT=bS+1,bS+bJ do local bU=bP[(bT-1)%bJ+1]local bV=bL.Items[bT]if bU.Entry
~=bV then bR(bU,bV)end if bV then local bW,bX=(bT-1)%bE,math.floor((bT-1)/bE)bU.
Button.Position=h(bW/bE,math.ceil(bW*bG/bE),0,bX*bI)end end end bM:
GetPropertyChangedSignal'CanvasPosition':Connect(bS)bD:_onWheel(bK,function(bT)
if not bK.Visible or self.Collapsed==true or self.Tab~=bD.CurrentTab then return
false end if not aL(bM,bT)or not aL(self.Column.Scroll,bT)then return false end
return bM.CanvasSize.Y.Offset>bH end)function bL:SetItems(bT)bL.Items=bT for bU,
bV in bP do bR(bV,nil)end local bU=math.ceil(#bT/bE)local bV=math.max(0,bU*bI-bG
+2)bN.Size=h(1,-8,0,bV)bM.CanvasSize=i(0,bV)bM.CanvasPosition=g(0,0)bO.Visible=#
bT==0 bS()end function bL:SetSelected(bT)bL.Value=bT bQ()end function bL:Set(bT,
bU)bL:SetSelected(bT)if not bU then aE(bL,bT)end end bL:SetItems{}return bL end
function a3:Paragraph(bC)if type(bC)=='string'then bC={Text=bC}end local bD,bE=
self,bC.Title local bF=self:_item(n.Row,'Paragraph',bE,false)local bG=bE and n.
Row+3 or 0 if bE then an(bF.Frame,{Text=bE,Truncate=Enum.TextTruncate.AtEnd})end
local bH=al('TextLabel',{Fg=bC.Color and function()return bC.Color end or
'InactiveText',TextSize=12,TextWrapped=true,Text=bC.Text or'',Position=i(0,bG),
Size=h(1,0,0,14)},bF.Frame)local bI=bk(bH)local bJ={Item=bF,Instance=bH}local bK
=function()local bK=math.ceil(bI.TextBounds.Y)local bL=math.max(bG+bK,n.Row)bH.
Size=h(1,0,0,math.max(bK,14))if bL~=bF.Height then bF.Height=bL bF.Frame.Size=h(
1,0,0,bL)bD:Layout(false)end end bI:GetPropertyChangedSignal'TextBounds':
Connect(bK)table.insert(self.Window.ResizeJobs,bK)bK()function bJ:Set(bL)bl(bH,
bI,bL)bK()end return bJ end function a3:Segmented(bC)local bD,bE=self.Window,bC.
Name local bF=bE and n.DropdownH or n.InputH local bG=self:_item(bF,'Segmented',
bE)if bE then bG.Label=an(bG.Frame,{Text=bE,Truncate=Enum.TextTruncate.AtEnd})
end local bH=bF-n.InputH local bI=n.InputH-2 local bJ=al('Frame',{Bg='Element',
Position=i(1,bH+1),Size=h(1,-2,0,bI),Radius=n.Radius,Border='Outline'},bG.Frame)
au(bJ)local bK=al('Frame',{Bg=function()return v.Element:Lerp(v.Accent,0.22)end,
Border='Accent',Radius=n.SmallRadius,Position=i(3,3),Size=i(10,bI-6),Visible=
false},bJ)local bL={Item=bG,Options=bC.Options or{},Value=bA(bC.Default)[1],
Callback=bC.Callback,Segments={}}local bM=function()local bM,bN=bp(bD,bG),math.
max(#bL.Options,1)local bO,bP={},{}for bQ=1,bN do local bR=bL.Segments[bQ]bO[bQ]
=(bR and math.ceil(bR.Meter.TextBounds.X)or 0)+16 end local bQ,bR=bM,bN local bS
=true while bS and bR>0 do bS=false local bT=bQ/bR for bU=1,bN do if not bP[bU]
and bO[bU]<=bT then bP[bU],bQ,bR,bS=bO[bU],bQ-bO[bU],bR-1,true end end end local
bT={}for bU=1,bN do bT[bU]=bP[bU]or bQ/math.max(bR,1)end if bR==0 then local bU=
0 for bV=1,bN do bU=math.max(bU,bO[bV])end for bV=1,bN do bT[bV]=bU*bN<=bM and
bM/bN or bO[bV]+bQ/bN end end return bT end local bN=function(bN,bO)local bP=0
for bQ=1,bO-1 do bP+=bN[bQ]end return k(bP),k(bP+bN[bO])end local bO=function(bO
)local bP=bM()for bQ,bR in bL.Segments do local bS,bT=bN(bP,bQ)bR.Button.
Position=i(bS,0)bR.Button.Size=i(bT-bS,bI)bR.SetWidth(bT-bS)af(bR.Text,bO and
'Fast'or false)end local bQ=table.find(bL.Options,bL.Value)if bQ then local bR,
bS=bN(bP,bQ)local bT=not bK.Visible bK.Visible=true J(bK,'Position',i(bR+3,3),bO
and not bT,'Smooth')J(bK,'Size',i(bS-bR-6,bI-6),bO and not bT,'Smooth')else bK.
Visible=false end end for bP,bQ in bL.Options do local bR={Option=bQ,Hover=false
}bR.Button=al('TextButton',{Size=i(10,bI),ZIndex=2},bJ)bR.Text,bR.SetWidth=ao(bR
.Button,10,{Text=tostring(bQ),TextSize=12,RowH=bI,ZIndex=2,Fg=function()if bL.
Value==bQ then return v.Text end return bR.Hover and v.InactiveText:Lerp(v.Text,
0.45)or v.InactiveText end})bR.Meter=an(bJ,{Text=tostring(bQ),TextSize=12,W=1000
,RowH=bI,TextTransparency=1})bR.Meter:GetPropertyChangedSignal'TextBounds':
Connect(function()bO(false)end)aR(bR.Button,function()bR.Hover=true af(bR.Text)
end,function()bR.Hover=false af(bR.Text)end)bR.Button.MouseButton1Click:Connect(
function()if bL.Value==bQ then return end bL:Set(bQ)end)bL.Segments[bP]=bR end
function bL:Set(bP,bQ)bL.Value=bA(bP)[1]bO(true)if not bQ then aE(bL,bL.Value)
end end function bL.Display()return bL.Value~=nil and tostring(bL.Value)or'None'
end bO(false)table.insert(bD.ResizeJobs,function()bO(false)end)bm(self,bG,bL,bC.
Description)bh(self,bL,bC,bG)return bL end function a3:PlayerDropdown(bC)local
bD=self.Window local bE=b.LocalPlayer local bF=function(bF)local bG={}for bH,bI
in b:GetPlayers()do if bI~=bF and not(bC.ExcludeSelf and bI==bE)then table.
insert(bG,bI.Name)end end table.sort(bG,function(bH,bI)return string.lower(bH)<
string.lower(bI)end)return bG end local bG=table.clone(bC)bG.Options=bF()bG.
Empty=bC.Empty or'No players'bG.DependsOn,bG.Tooltip=nil,nil local bH=self:
Dropdown(bG)local bI=function(bI)local bJ=bF(bI)bH:SetOptions(bJ)if bH.Multi
then local bK,bL={},false for bM in bH.Value do if table.find(bJ,bM)then table.
insert(bK,bM)else bL=true end end if bL then bH:Set(bK)end elseif bH.Value~=nil
and bI and bH.Value==bI.Name then bH:Set(nil)end end table.insert(bD.Connections
,b.PlayerAdded:Connect(function()bI()end))table.insert(bD.Connections,b.
PlayerRemoving:Connect(function(bJ)bI(bJ)end))local bJ=function(bJ)for bK,bL in
b:GetPlayers()do if bL.Name==bJ then return bL end end return nil end function
bH:GetPlayer()if bH.Multi then local bK={}for bL in bH.Value do local bM=bJ(bL)
if bM then table.insert(bK,bM)end end return bK end return bH.Value and bJ(bH.
Value)or nil end return bH end local bC={Whitelist={Text='Whitelisted',Color=
Color3.fromRGB(96,200,120)},Target={Text='Target',Color=Color3.fromRGB(230,88,88
)}}local bD,bE=30,20 function a3:PlayerList(bF)local bG,bH=self.Window,b.
LocalPlayer local bI=bF.Actions or{'Whitelist','Target','Spectate'}local bJ={}
for bK,bL in bF.Momentary or{'Spectate'}do bJ[bL]=true end local bK=bF.Search~=
false local bL,bM=bD,4 local bN=bF.Height or 6*bL+4 local bO=bK and n.InputH+bM
or 0 local bP=bO+bN+bM local bQ=bN local bR=self:_item(bO+bN+(#bI>0 and bM+n.
ButtonH or 0),'PlayerList',bF.Name,false)local bS={Item=bR,Selected=nil,Tags={},
Value={},Callback=bF.Callback}local bT,bU,bV={},{},{}local bW=''local bX=8+bE+8
local bY=function(bY)local bZ=bC[bY]or{}local b_=bF.TagColors return bZ.Text or
bY,b_ and b_[bY]or bZ.Color end if bK then local bZ=al('Frame',{Bg='Element',
Position=i(1,1),Size=h(1,-2,0,n.InputH-2),Radius=n.Radius,Border='Outline'},bR.
Frame)au(bZ)local b_=at(bZ,{Position=i(7,0),Size=h(1,-14,1,0),RowH=n.InputH-2,
TextSize=13,Placeholder=bF.Placeholder or'Search players'})local b0,b1=bZ:
FindFirstChildOfClass'UIStroke',false ae(b0,'Color',function()return b1 and v.
Accent or v.Outline end)b_.Box.Focused:Connect(function()b1=true af(b0)end)b_.
Box.FocusLost:Connect(function()if aq(b_.Box)then return end b1=false af(b0)end)
bS.SearchBox=b_.Box b_.Box:GetPropertyChangedSignal'Text':Connect(function()bW=
string.lower(b_.Box.Text)bS:_arrange()end)end local bZ=al('ScrollingFrame',{Bg=
'Inline',Position=i(1,bO+1),Size=h(1,-2,0,bN-2),Radius=n.Radius,Border='Outline'
,ScrollBarThickness=0,CanvasSize=i(0,0)},bR.Frame)local b_=an(bZ,{Fg=
'InactiveText',Text=bF.Empty or'No players',TextSize=13,X=10,Y=2,RowH=n.ListRowH
,Right=8})bG:_onWheel(bR,function(b0)if not bR.Visible or self.Collapsed==true
or self.Tab~=bG.CurrentTab or not aL(bZ,b0)then return false end return bZ.
AbsoluteCanvasSize.Y>bZ.AbsoluteWindowSize.Y+1 end)local b0=function(b0)return
bS.Tags[b0.UserId]end local b1=function(b1)local b2=bS.Selected local b3=b2 and
b0(b2)return b3~=nil and b3[b1]==true end local b2=function()for b2,b3 in bV do
af(b3.Text,'Fast')af(b3.Stroke,'Fast')end end local b3=function(b3,b4)for b5,b6
in{16,14}do local b7=bM*(#b3-1)for b8,b9 in b3 do b7+=b9.Natural+b6 end if b7<=
b4 then local b8=b4-b7 local b9,ca=k(b8/#b3),b8%#b3 local cb={}for cc,cd in b3
do cb[cc]=cd.Natural+b6+b9+((cc>#b3-ca)and 1 or 0)end return cb end end return
nil end local b4=function()local b4,b5=bp(bG,bR),#bV if b5==0 then return end
for b6,b7 in bV do b7.Natural=math.ceil(b7.Meter.TextBounds.X)end local b6,b7,b8
={},{},0 for b9,ca in bV do local cb=ca.Natural+14 if#b7>0 and b8+bM+cb>b4 then
table.insert(b6,b7)b7,b8={},0 end b8+=(#b7>0 and bM or 0)+cb table.insert(b7,ca)
end table.insert(b6,b7)local b9=(#b6-1)*(n.ButtonH+bM)bQ=bN-b9 bZ.Size=h(1,-2,0,
bQ-2)for ca,cb in b6 do local cc=b3(cb,b4)local cd=bP-b9+(ca-1)*(n.ButtonH+bM)
local ce=0 for cf,cg in cb do local ch=cc and cc[cf]or(k(cf*(b4+bM)/#cb)-bM-k((
cf-1)*(b4+bM)/#cb))cg.Button.Position=i(1+ce,cd+1)cg.Button.Size=i(ch-2,n.
ButtonH-2)cg.SetWidth(ch-2)ce+=ch+bM end end end local b5=function(b5)local b6=
b0(b5)if not b6 then return nil end local b7={}for b8,b9 in bI do if b6[b9]then
table.insert(b7,b9)end end for b8 in b6 do if not table.find(b7,b8)then table.
insert(b7,b8)end end if#b7==0 then return nil end local b8,b9=bY(b7[1])return#b7
>1 and b8..' +'..(#b7-1)or b8,b9 or v.Accent,b7[1]end local b6=function(b6)local
b7=bp(bG,bR)-4 b6.Button.Size=i(b7,bL)local b8=b6.TagText and math.ceil(b6.
TagMeter.TextBounds.X)or 0 local b9=b8>0 and b8+16 or 8 b6.Tag.Position=i(b7-8-
b8,b6.TagY)b6.Tag.Size=i(b8,bL)local ca=math.min(math.ceil(b6.NameMeter.
TextBounds.X),math.max(b7-bX-b9,0))b6.Name.Size=i(ca,bL)local cb=bX+ca+6 b6.
Handle.Position=i(cb,b6.HandleY)b6.Handle.Size=i(math.max(b7-b9-cb,0),bL)b6.
Handle.Visible=b7-b9-cb>=40 end local b7=function(b7,b8)local b9=bS.Selected==b7
.Player af(b7.Button,b8 and'Fast'or false)J(b7.Button,'BackgroundTransparency',(
b9 or b7.Hover)and 0 or 1,b8,'Fast')J(b7.Bar,'BackgroundTransparency',b9 and 0
or 1,b8,'Fast')end local b8=function(b8)local b9,ca=b5(b8.Player)b8.TagText,b8.
TagColor=b9,ca ai(b8.Tag,b9 or'')ai(b8.TagMeter,b9 or'')af(b8.Tag)b6(b8)end
local b9=function(b9)if bW==''then return true end return string.find(string.
lower(b9.DisplayName),bW,1,true)~=nil or string.find(string.lower(b9.Name),bW,1,
true)~=nil end function bS:_arrange()local ca,cb=2,0 for cc,cd in bU do local ce
=b9(cd.Player)cd.Button.Visible=ce if ce then cd.Button.Position=i(2,ca)ca+=bL
cb+=1 end b6(cd)end bZ.CanvasSize=i(0,ca+2)b_.Visible=cb==0 ai(b_,#bU>0 and
'No matches'or(bF.Empty or'No players'))end local ca=function(ca)local cb={
Player=ca,Hover=false}cb.Button=al('TextButton',{Bg=function()return bS.Selected
==ca and v.HoveredElement:Lerp(v.Accent,0.18)or v.HoveredElement end,
BackgroundTransparency=1,Size=i(10,bL),Radius=n.SmallRadius},bZ)_[cb.Button]=
true cb.Bar=al('Frame',{Bg='Accent',BackgroundTransparency=1,Position=i(2,k((bL-
14)/2)),Size=i(2,14)},cb.Button)cb.Avatar=al('ImageLabel',{Bg='Element',Position
=i(8,k((bL-bE)/2)),Size=i(bE,bE),Radius=m,Image=(
'rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48'):format(ca.UserId)},cb.Button)
cb.Name=an(cb.Button,{Text=ca.DisplayName,X=bX,TextSize=13,RowH=bL,Truncate=Enum
.TextTruncate.AtEnd})cb.Handle=an(cb.Button,{Text='@'..ca.Name,X=bX,TextSize=12,
RowH=bL,Fg='InactiveText',Truncate=Enum.TextTruncate.AtEnd})cb.Tag=an(cb.Button,
{Text='',X=0,TextSize=12,RowH=bL,W=10,Fg=function()return cb.TagColor or v.
InactiveText end})cb.NameMeter=an(cb.Button,{Text=ca.DisplayName,TextSize=13,W=
1000,RowH=bL,TextTransparency=1})cb.TagMeter=an(cb.Button,{Text='',TextSize=12,W
=1000,RowH=bL,TextTransparency=1})_[cb.NameMeter],_[cb.TagMeter]=true,true cb.
HandleY,cb.TagY=cb.Handle.Position.Y.Offset,cb.Tag.Position.Y.Offset cb.
NameMeter:GetPropertyChangedSignal'TextBounds':Connect(function()b6(cb)end)cb.
TagMeter:GetPropertyChangedSignal'TextBounds':Connect(function()b6(cb)end)aR(cb.
Button,function()cb.Hover=true b7(cb,true)end,function()cb.Hover=false b7(cb,
true)end)cb.Button.MouseButton1Click:Connect(function()bS:Select(bS.Selected~=ca
and ca or nil)end)b8(cb)b7(cb,false)return cb end local cb=function(cb,cc)local
cd={}for ce,cf in b:GetPlayers()do if cf~=cb and not(bF.ExcludeLocal~=false and
cf==bH)and(bF.Filter==nil or bF.Filter(cf))then cd[cf]=true end end for ce,cf in
bT do if cc or not cd[ce]then cf.Button:Destroy()bT[ce]=nil end end for ce in cd
do if not bT[ce]then bT[ce]=ca(ce)end end table.clear(bU)for ce,cf in bT do
table.insert(bU,cf)end table.sort(bU,function(ce,cf)local cg,ch=string.lower(ce.
Player.DisplayName),string.lower(cf.Player.DisplayName)if cg~=ch then return cg<
ch end return ce.Player.UserId<cf.Player.UserId end)if bS.Selected and not bT[bS
.Selected]then bS.Selected=nil b2()end for ce,cf in bU do b7(cf,false)end bS:
_arrange()end local cc=function(cc)for cd,ce in b:GetPlayers()do if ce.UserId==
cc then return ce end end return nil end local cd=function()local cd={}for ce,cf
in bS.Tags do cd[tostring(ce)]=table.clone(cf)end bS.Value=cd end local ce=
function(ce,cf,cg)local ch=bS.Tags[ce]if cg then if ch and ch[cf]then return
false end if not ch then ch={}bS.Tags[ce]=ch end ch[cf]=true else if not(ch and
ch[cf])then return false end ch[cf]=nil if next(ch)==nil then bS.Tags[ce]=nil
end end cd()for ci,cj in bU do if cj.Player.UserId==ce then b8(cj)end end b2()
return true end function bS:SetTag(cf,cg,ch,ci)local cj=type(cf)=='number'and cf
or cf.UserId if ch==nil then ch=true end ch=ch and true or false if not ce(cj,cg
,ch)then return false end if not ci then local ck=type(cf)=='table'and cf or cc(
cj)if ck then aE(bS,ck,cg,ch)end end return true end function bS:GetTagged(cf)
local cg={}for ch,ci in bU do local cj=b0(ci.Player)if cj and cj[cf]then table.
insert(cg,ci.Player)end end return cg end function bS:Select(cf)local cg=cf and
bT[cf]bS.Selected=cg and cf or nil for ch,ci in bU do b7(ci,true)end b2()if cg
and cg.Button.Visible then local ch,ci=cg.Button.Position.Y.Offset,bQ-2 local cj
=bZ.CanvasPosition.Y if ch<cj then bZ.CanvasPosition=g(0,math.max(ch-2,0))elseif
ch+bL>cj+ci then bZ.CanvasPosition=g(0,ch+bL-ci+2)end end az(bF.OnSelect,bS.
Selected)end function bS:Refresh()cb(nil,true)end function bS:Set(cf,cg)local ch
={}if type(cf)=='table'then for ci,cj in cf do local ck=tonumber(ci)if ck and
type(cj)=='table'then for cl,cm in cj do if cm==true then ch[ck]=ch[ck]or{}ch[ck
][cl]=true end end end end end local ci={}for cj,ck in bS.Tags do for cl in ck
do if not(ch[cj]and ch[cj][cl])then table.insert(ci,{cj,cl,false})end end end
for cj,ck in ch do for cl in ck do if not(bS.Tags[cj]and bS.Tags[cj][cl])then
table.insert(ci,{cj,cl,true})end end end for cj,ck in ci do bS:SetTag(ck[1],ck[2
],ck[3],cg)end end function bS.Display()local cf=0 for cg,ch in bS.Tags do for
ci in ch do cf+=1 end end return cf..' tagged'end for cf,cg in bI do local ch={
Name=cg}ch.Button=al('TextButton',{Radius=n.Radius,Border='Outline',
BackgroundTransparency=0},bR.Frame)a0(ch.Button,'Element','HoveredElement',
'Inline')au(ch.Button)ch.Stroke=ch.Button:FindFirstChildOfClass'UIStroke'ae(ch.
Stroke,'Color',function()return not bJ[cg]and b1(cg)and v.Accent or v.Outline
end)ch.Text,ch.SetWidth=ao(ch.Button,10,{Text=cg,TextSize=12,RowH=n.ButtonH-2,Fg
=function()if not bS.Selected then return v.InactiveText end return not bJ[cg]
and b1(cg)and v.Accent or v.Text end})ch.Meter=an(ch.Button,{Text=cg,TextSize=12
,W=1000,RowH=n.ButtonH-2,TextTransparency=1})_[ch.Meter]=true ch.Meter:
GetPropertyChangedSignal'TextBounds':Connect(function()b4()end)ch.Button.
MouseButton1Click:Connect(function()local ci=bS.Selected if not ci then return
end if bJ[cg]then aE(bS,ci,cg,true)else bS:SetTag(ci,cg,not b1(cg))end end)bV[cf
]=ch end table.insert(bG.Connections,b.PlayerAdded:Connect(function()cb()end))
table.insert(bG.Connections,b.PlayerRemoving:Connect(function(cf)cb(cf)end))
table.insert(bG.ResizeJobs,function()b4()for cf,cg in bU do b6(cg)end end)b4()
cb()bm(self,bR,bS,bF.Description)bh(self,bS,bF,bR)return bS end function a3:Row(
bF)bF=bF or{}local bG,bH=self,self.Window local bI=self:_item(n.Row,'Row',nil,
false)local bJ={Item=bI,Cells={},Gap=bF.Gap or n.Gap+2}local bK=function(bK)
local bL={}for bM,bN in bJ.Cells do if bN.Item and bN.Item.Visible then table.
insert(bL,bN)end end local bM=bG.Tab and bG.Tab.Wide and bH.ColumnW*2+n.Pad or
bH.ColumnW local bN,bO=bI.CellWidth or bM-n.Pad*2,bJ.Gap local bP=(bN-bO*math.
max(#bL-1,0))/math.max(#bL,1)local bQ=0 for bR,bS in bL do bQ=math.max(bQ,bS.
Item.Height)end for bR,bS in bL do local bT=k((bR-1)*(bP+bO))local bU=bR==#bL
and bN or k((bR-1)*(bP+bO)+bP)local bV=bU-bT local bW=bS.Item.CellWidth~=bV bS.
Item.CellWidth=bV bS.Holder.Size=i(bV,bS.Item.Height)J(bS.Holder,'Position',i(bT
,bQ-bS.Item.Height),bK and not bW)if bW then for bX,bY in bS.Jobs do bY()end end
end local bR=#bL>0 local bS=bR~=bI.Visible or(bR and bQ~=bI.Height)bI.Visible=bR
if bR then bI.Height=bQ bI.Frame.Size=h(1,0,0,bQ)end return bS end function bJ:
Layout(bL)bK(bL)bG:Layout(bL)end local bL=function()local bL={Jobs={}}bL.Holder=
al('Frame',{Size=i(0,0)},bI.Frame)bL.Proxy=setmetatable({_item=function(bM,bN,bO
,bP,bQ)local bR=al('Frame',{Size=h(1,0,0,bN)},bL.Holder)local bS=setmetatable({
Frame=bR,Height=bN,Kind=bO,Name=bP,Section=bL.Proxy,Slots={},Visible=true,Row=bJ
},{__index=function(bS,bT)if bT=='Y'then return bI.Y+bL.Holder.Position.Y.Offset
end return nil end})bL.Item=bS if bP and bQ~=false then table.insert(bH.Index,bS
)end bJ:Layout(false)return bS end,Layout=function(bM,bN)bJ:Layout(bN)end},{
__index=bG,__newindex=bG})table.insert(bJ.Cells,bL)return bL end setmetatable(bJ
,{__index=function(bM,bN)local bO=a3[bN]if type(bO)~='function'or string.sub(bN,
1,1)=='_'then return nil end return function(bP,...)local bQ=bL()local bR=#bH.
ResizeJobs local bS=bO(bQ.Proxy,...)for bT=bR+1,#bH.ResizeJobs do table.insert(
bQ.Jobs,bH.ResizeJobs[bT])end if not bQ.Item then bQ.Holder:Destroy()table.
remove(bJ.Cells,table.find(bJ.Cells,bQ))end bJ:Layout(false)return bS end end})
table.insert(bH.ResizeJobs,function()bK(false)end)bI.Visible=false bG:Layout(
false)return bJ end local bF=function(bF)if type(bF)=='table'then return next(bF
)~=nil end return bF~=nil and bF~=false end local bG=function(bG,bH,bI,bJ)if
type(bH)=='function'then return bH end local bK=bA(bI)return function()local bL=
type(bH)=='string'and bG.Flags[bH]or bH if type(bL)~='table'then return bJ end
local bM=bL.Value if bI==nil then return bF(bM)end for bN,bO in bK do if type(bM
)=='table'then if bM[bO]then return true end elseif bM==bO then return true end
end return false end end local bH=function(bH,bI)return bG(bH,bI.DependsOn,bI.
DependsValue,true)end local bI=function(bI,bJ,bK,bL)if bI.Visible==bJ then
return end bI.Visible=bJ bI.Fader=bI.Fader or aT(bI.Frame)if bJ then bI.Frame.
Visible=true if bK then bI.Fader:Show(nil,'Fast')end elseif bK then bI.Fader:
Hide(function()if not bI.Visible then bI.Frame.Visible=false end end,'Fast')else
bI.Frame.Visible=false end local bM=bI.Section.Window if bJ then bM:ClosePopup()
else bM:CloseFloating(true)end if not bL then bI.Section:Layout(bK)end end local
bJ=function(bJ,bK,bL)local bM=bJ.Window local bN={Item=bK,Check=bH(bM,bL)}
function bN:Evaluate()local bO,bP=pcall(self.Check)return not bO or(bP and true
or false)end function bN:Update(bO)bI(self.Item,self:Evaluate(),true,bO)end
table.insert(bM.Dependents,bN)bI(bK,bN:Evaluate(),false)end local bK=function(bK
,bL,bM)aR(bL.Frame,function()if not bL.Locked then bK:_showTip(bL,bM)end end,
function()bK:_hideTip(bL)end)end local bL=0.55 local bM=function(bM,bN)local bO=
(bN.LockManual or bN.LockCond)and true or false local bP=bN.LockOverlay if bO==(
bN.Locked==true)and(bP or not bO)then return end local bQ=not bN.LockReady bN.
Locked=bO if bN.Object then bN.Object.Locked=bO end if bO then bM:CloseFloating(
true)bM:_hideTip()if not bP then bP=al('TextButton',{Name='Locked',Bg=
'Background',Size=h(1,0,1,0),ZIndex=40,Active=true,BackgroundTransparency=1},bN.
Frame)bN.LockOverlay=bP aR(bP,function()if bN.LockedReason and bN.LockedReason~=
''then bM:_showTip(bN,bN.LockedReason)end end,function()bM:_hideTip(bN)end)end
bP.Visible=true J(bP,'BackgroundTransparency',bL,not bQ)elseif bP then bM:
_hideTip(bN)H(bP,'BackgroundTransparency',1,'Fast',{Done=function()if not bN.
Locked then bP.Visible=false end end})end end local bN=function(bN,bO,bP,bQ)
local bR=bN.Window bO.Object=bP bO.LockedReason=bQ.LockedReason bO.LockManual=bQ
.Locked==true function bP:SetLocked(bS,bT)if bT~=nil then bO.LockedReason=bT end
bO.LockManual=bS and true or false bM(bR,bO)end if bQ.LockedWhen~=nil then local
bS={Item=bO,Check=bG(bR,bQ.LockedWhen,bQ.LockedValue,false)}function bS:Evaluate
()local bT,bU=pcall(self.Check)return bT and bU and true or false end bR.Lockers
=bR.Lockers or{}table.insert(bR.Lockers,bS)bO.LockCond=bS:Evaluate()end bP.
Locked=false bM(bR,bO)bO.LockReady=true end local bO=Color3.fromRGB(236,170,72)
local bP='This could be detected, and might cause rubberbanding.'local bQ=
function(bQ)bQ.Warned=true local bR=bQ.Label or bQ.Caption if not bR then return
end local bS=al('Frame',{Name='Warning',BackgroundTransparency=0,
BackgroundColor3=bO,Size=i(12,12),Radius=m},bQ.Frame)al('TextLabel',{Fg=function
()return Color3.fromRGB(30,22,10)end,TextSize=10,Text='!',Weight=Enum.FontWeight
.Bold,TextXAlignment=Enum.TextXAlignment.Center,Size=h(1,0,1,0)},bS)local bT=
function()bS.Position=i(math.ceil(bR.TextBounds.X)+5,k((n.Row-12)/2))end bR:
GetPropertyChangedSignal'TextBounds':Connect(bT)bT()if bQ.Label then bc(bQ)end
end for bR,bS in{'Toggle','Label','Keybind','Colorpicker','Slider','RangeSlider'
,'Number','Dropdown','Chips','Button','Textbox','Listbox','Paragraph',
'Segmented','PlayerDropdown','PlayerList','Divider'}do local bT=a3[bS]a3[bS]=
function(bU,bV,...)local bW=bT(bU,bV,...)local bX=type(bV)=='table'and type(bW)
=='table'and bW.Item if bX then local bY=bV.Tooltip if bV.Warning then local bZ=
type(bV.Warning)=='string'and bV.Warning or bP bY=bY and(bY..'\n\n'..bZ)or bZ
bQ(bX)end if bY then bK(bU.Window,bX,bY)end bU.Window:_track(bS,bU,bV,bW)if bV.
DependsOn~=nil then bJ(bU,bX,bV)end bN(bU,bX,bW,bV)end return bW end end
function a3:_beginDrag()if self.Dropping then return end local bR,bS=self.Window
,aJ()local bT=bS-self.Root.AbsolutePosition local bU=self.Card:
FindFirstChildOfClass'UIStroke'local bV,bW,bX=false local bY=function(bY)return
bY.Scroll.AbsolutePosition+g(0,self.Y-bY.Scroll.CanvasPosition.Y)end local bZ=
function(bZ)local b_=self.Tab local b0,b1=b_.Columns[1],b_.Columns[2]local b2=b0
if b1 and bZ.X>=(b0.Scroll.AbsolutePosition.X+b0.Scroll.AbsoluteSize.X+b1.Scroll
.AbsolutePosition.X)/2 then b2=b1 end local b3=table.find(b2.Sections,self)local
b4=1 for b5,b6 in b2.Sections do if b6~=self then local b7=b2.Scroll.
AbsolutePosition.Y-b2.Scroll.CanvasPosition.Y+b6.Y+b6.TotalH/2 local b8=(b3 and
b5<b3)and-14 or 14 if bZ.Y>b7+b8 then b4+=1 end end end return b2,b4 end local
b_=function()bV=true self.Dragging,self.PlacedY,self.PlacedH=true,nil,nil bR:
CloseFloating()local b_,b0=self.Root.AbsolutePosition,self.Root.AbsoluteSize
local b1=aK(b_)self.Root.Parent=bR.DragLayer self.Root.Size=i(b0.X,self.TotalH)
self.Root.Position=i(b1.X,b1.Y)af(bU)bW=al('Frame',{Bg='Accent',
BackgroundTransparency=0.92,Radius=n.CardRadius,Border='Accent',Position=i(b1.X,
b1.Y),Size=i(b0.X,self.TotalH),ZIndex=-1},bR.DragLayer)bX=aT(bW)bW.Visible=false
bX:Show(nil,'Fast')end local b0=function(b0)if not bV then if(b0-bS).Magnitude<5
then return end b_()end local b1=aK(b0-bT)J(self.Root,'Position',i(b1.X,b1.Y),
not S,'Follow')local b2,b3=bZ(b0)local b4=table.find(b2.Sections,self)if b2~=
self.Column or b4~=b3 then local b5=self.Column table.remove(b5.Sections,table.
find(b5.Sections,self))table.insert(b2.Sections,math.min(b3,#b2.Sections+1),self
)self.Column=b2 if b5~=b2 then b5:Layout(true)end b2:Layout(true)end end local
b1=function(b1)if not bV then return end local b2=self.Column local b3=b2.Scroll
local b4,b5=b3.AbsolutePosition.Y,b3.AbsolutePosition.Y+b3.AbsoluteSize.Y if b1.
X>=b3.AbsolutePosition.X and b1.X<=b3.AbsolutePosition.X+b3.AbsoluteSize.X then
if b1.Y<b4+36 then b2:ScrollTo(b2.Target-8)elseif b1.Y>b5-36 then b2:ScrollTo(b2
.Target+8)end end local b6=aK(bY(b2))H(bW,'Position',i(b6.X,b6.Y),'Smooth')end
aM(b0,function()if not bV then if self.Collapsible then self:SetCollapsed(not
self.Collapsed)end return end local b2=self.Column b2:Layout(true)self.Dragging=
false self.Dropping=true af(bU)local b3=aK(bY(b2))local b4=bW bX:Hide(function()
b4:Destroy()end)H(self.Root,'Position',i(b3.X,b3.Y),'Smooth',{Done=function()
self.Dropping=false self.Root.Parent=b2.Scroll self.Root.Size=h(1,0,0,self.
TotalH)self.Root.Position=i(0,self.Y)end})end,b1)end local bR={}bR.Chain={{
'LowerTorso','HumanoidRootPart','RootRigAttachment'},{'UpperTorso','LowerTorso',
'WaistRigAttachment','Waist'},{'Head','UpperTorso','NeckRigAttachment','Neck'},{
'LeftUpperArm','UpperTorso','LeftShoulderRigAttachment','LeftShoulder'},{
'LeftLowerArm','LeftUpperArm','LeftElbowRigAttachment','LeftElbow'},{'LeftHand',
'LeftLowerArm','LeftWristRigAttachment','LeftWrist'},{'RightUpperArm',
'UpperTorso','RightShoulderRigAttachment','RightShoulder'},{'RightLowerArm',
'RightUpperArm','RightElbowRigAttachment','RightElbow'},{'RightHand',
'RightLowerArm','RightWristRigAttachment','RightWrist'},{'LeftUpperLeg',
'LowerTorso','LeftHipRigAttachment','LeftHip'},{'LeftLowerLeg','LeftUpperLeg',
'LeftKneeRigAttachment','LeftKnee'},{'LeftFoot','LeftLowerLeg',
'LeftAnkleRigAttachment','LeftAnkle'},{'RightUpperLeg','LowerTorso',
'RightHipRigAttachment','RightHip'},{'RightLowerLeg','RightUpperLeg',
'RightKneeRigAttachment','RightKnee'},{'RightFoot','RightLowerLeg',
'RightAnkleRigAttachment','RightAnkle'}}bR.Strip={'BasePart','JointInstance',
'WeldConstraint','LuaSourceContainer','Sound','ParticleEmitter','Beam','Trail',
'LayerCollector','Light','ProximityPrompt'}function bR.Copy(bS,bT)local bU,bV=
pcall(bS.Clone,bS)if not bU or not bV then return nil end for bW,bX in bV:
GetDescendants()do for bY,bZ in bR.Strip do if bX:IsA(bZ)then bX:Destroy()break
end end end pcall(function()local bW=game:GetService'CollectionService'local bX=
bV:GetDescendants()table.insert(bX,bV)for bY,bZ in bX do for b_,b0 in bW:
GetTags(bZ)do bW:RemoveTag(bZ,b0)end end end)bV.Anchored=true bV.CFrame=bT
return bV end function bR.FromCharacter(bS)local bT=bS:FindFirstChild
'HumanoidRootPart'if not bT then return nil end local bU,bV,bW={HumanoidRootPart
=bT},{HumanoidRootPart=CFrame.new()},{}for bX,bY in bR.Chain do local bZ,b_,b0,
b1=bY[1],bY[2],bY[3],bY[4]local b2,b3=bS:FindFirstChild(bZ),bU[b_]if not(b2 and
b2:IsA'BasePart'and b3)then return nil end local b4,b5=b3:FindFirstChild(b0),b2:
FindFirstChild(b0)local b6,b7 if b4 and b5 then b6,b7=b5.CFrame,b4.CFrame else
local b8=b2:FindFirstChildOfClass'Motor6D'if not b8 then return nil end b6,b7=b8
.C1,b8.C0 end bV[bZ]=bV[b_]*b7*b6:Inverse()bU[bZ]=b2 if b1 then bW[b1]=(bV[bZ]*
b6).Position end end local bX={}local bY={}local bZ=bS:FindFirstChild'Equipped'
for b_,b0 in bS:GetDescendants()do if b0:IsA'JointInstance'or b0:IsA
'WeldConstraint'then local b1,b2=b0.Part0,b0.Part1 if b1 and b2 then bX[b1],bX[
b2]=bX[b1]or{},bX[b2]or{}table.insert(bX[b1],b2)table.insert(bX[b2],b1)end
elseif b0:IsA'BasePart'and not(bZ and b0:IsDescendantOf(bZ))then table.insert(bY
,b0)end end local b_,b0={},{}for b1,b2 in bU do b_[b2]=b1 table.insert(b0,b2)end
local b1=1 while b0[b1]do local b2=b0[b1]b1+=1 for b3,b4 in bX[b2]or{}do if not
b_[b4]then b_[b4]=b_[b2]table.insert(b0,b4)end end end local b2=Instance.new
'Model'for b3,b4 in bU do if b3~='HumanoidRootPart'then local b5=bR.Copy(b4,bV[
b3])if not b5 then b2:Destroy()return nil end b5.Parent=b2 end end for b3,b4 in
bY do local b5=b_[b4]if b4==bU[b5]or b4.Transparency>=1 then continue end if not
b5 then local b6=math.huge for b7,b8 in bU do local b9=(b8.Position-b4.Position)
.Magnitude if b9<b6 then b5,b6=b7,b9 end end end local b6=bR.Copy(b4,bV[b5]*bU[
b5].CFrame:ToObjectSpace(b4.CFrame))if b6 then b6.Parent=b2 end end for b3,b4 in
bS:GetChildren()do if b4:IsA'Clothing'or b4:IsA'ShirtGraphic'or b4:IsA
'BodyColors'then b4:Clone().Parent=b2 end end Instance.new'Humanoid'.Parent=b2
local b3={}for b4,b5 in bU do if b4~='HumanoidRootPart'then b3[b4]={CFrame=bV[b4
],Size=b5.Size}end end return{Model=b2,Limbs=b3,Joints=bW}end function bR.Dummy(
)local bS=Instance.new'Model'local bT,bU={},{}for bV,bW in{{'Head',0,1.5,1.2,1.2
},{'UpperTorso',0,0.1,2,1.6},{'LowerTorso',0,-0.9,2,0.4},{'LeftUpperArm',-1.5,
0.3,1,1.2},{'LeftLowerArm',-1.5,-0.8,1,1},{'LeftHand',-1.5,-1.5,1,0.4},{
'RightUpperArm',1.5,0.3,1,1.2},{'RightLowerArm',1.5,-0.8,1,1},{'RightHand',1.5,-
1.5,1,0.4},{'LeftUpperLeg',-0.5,-1.7,1,1.2},{'LeftLowerLeg',-0.5,-2.85,1,1.1},{
'LeftFoot',-0.5,-3.55,1,0.3},{'RightUpperLeg',0.5,-1.7,1,1.2},{'RightLowerLeg',
0.5,-2.85,1,1.1},{'RightFoot',0.5,-3.55,1,0.3}}do local bX=Instance.new'Part'bX.
Name=bW[1]bX.Size=Vector3.new(bW[4],bW[5],bW[1]=='Head'and 1.2 or 1)bX.CFrame=
CFrame.new(bW[2],bW[3],0)bX.Anchored=true bX.Color=Color3.fromRGB(163,162,165)if
bW[1]=='Head'then local bY=Instance.new'SpecialMesh'bY.MeshType=Enum.MeshType.
Head bY.Scale=Vector3.new(1.25,1.25,1.25)bY.Parent=bX end bX.Parent=bS bT[bW[1]
]={CFrame=bX.CFrame,Size=bX.Size}end for bV,bW in{Neck=Vector3.new(0,0.9,0),
Waist=Vector3.new(0,-0.7,0),LeftShoulder=Vector3.new(-1.2,0.6,0),LeftElbow=
Vector3.new(-1.5,-0.3,0),LeftWrist=Vector3.new(-1.5,-1.3,0),RightShoulder=
Vector3.new(1.2,0.6,0),RightElbow=Vector3.new(1.5,-0.3,0),RightWrist=Vector3.
new(1.5,-1.3,0),LeftHip=Vector3.new(-0.5,-1.1,0),LeftKnee=Vector3.new(-0.5,-2.3,
0),LeftAnkle=Vector3.new(-0.5,-3.4,0),RightHip=Vector3.new(0.5,-1.1,0),RightKnee
=Vector3.new(0.5,-2.3,0),RightAnkle=Vector3.new(0.5,-3.4,0)}do bU[bV]=bW end
return{Model=bS,Limbs=bT,Joints=bU}end function bR.Mark(bS)if not bS then return
''end local bT,bU=0,''for bV,bW in bS:GetDescendants()do if bW:IsA'BasePart'then
bT+=1 elseif bW:IsA'Shirt'then bU..=bW.ShirtTemplate elseif bW:IsA'Pants'then bU
..=bW.PantsTemplate end end return`{bT}{bU}`end function bR.Frame(bS,bT,bU,bV,bW
,bX,bY,bZ,b_)local b0,b1=math.huge,-math.huge local b2=function(b2,b3)local b4=
b2.Size/2 for b5=0,7 do b3(b2.CFrame*Vector3.new(b5%2==0 and b4.X or-b4.X,b5%4<2
and b4.Y or-b4.Y,b5<4 and b4.Z or-b4.Z))end end for b3,b4 in bS.Limbs do b2(b4,
function(b5)b0,b1=math.min(b0,b5.Y),math.max(b1,b5.Y)end)end local b3=(bU/2)/
math.tan(math.rad(bX/2))local b4=b3*(b1-b0)/bV/(b_ or 1)local b5=math.rad(15+(bY
or 0))local b6=CFrame.Angles(0,math.pi-b5,0)*CFrame.Angles(math.rad(bZ or 0),0,0
)local b7=CFrame.new(0,(b1+b0)/2,0)*b6*Vector3.new(0,(bW-bU/2)*b4/b3,b4)local b8
=CFrame.new(b7)*b6 local b9=function(b9)local ca=b8:PointToObjectSpace(b9)local
cb=math.max(-ca.Z,0.1)return bT/2+ca.X*b3/cb,bU/2-ca.Y*b3/cb,b3/cb end local ca,
cb,cc,cd=math.huge,math.huge,-math.huge,-math.huge for ce,cf in bS.Limbs do b2(
cf,function(cg)local ch,ci=b9(cg)ca,cc=math.min(ca,ch),math.max(cc,ch)cb,cd=math
.min(cb,ci),math.max(cd,ci)end)end local ce={}for cf,cg in bS.Joints do local ch
,ci=b9(cg)ce[cf]={ch,ci}end for cf,cg in{'Head','LeftHand','RightHand',
'LeftFoot','RightFoot'}do local ch,ci=b9(bS.Limbs[cg].CFrame.Position)ce[cg]={ch
,ci}end local cf,cg,ch=b9(bS.Limbs.Head.CFrame.Position)return b8,{Left=math.
floor(ca)-1,Top=math.floor(cb)-1,Right=math.ceil(cc)+1,Bottom=math.ceil(cd)+1,
Points=ce,HeadX=cf,HeadY=cg,HeadRadius=bS.Limbs.Head.Size.Y/2*ch}end function a3
:EspPreview(bS)local bT,bU=self.Window,bS.Parts local bV,bW,bX,bY=268,112,137,20
local bZ=self:_item(bV,'EspPreview',bS.Name or'ESP Preview')local b_={Name='Top'
,Distance='Bottom',Item='Bottom',Health='Left',Flags='Right'}local b0={Top=true,
Bottom=true,Left=true,Right=true}local b1={Item=bZ,Value=table.clone(b_),
Callback=bS.Callback,As='Enemy',Yaw=0,Pitch=0,Zoom=1}local b2=al('Frame',{Bg=
'Background',Position=i(1,1),Size=h(1,-2,1,-2),Radius=n.CardRadius,Border=
'Outline',ClipsDescendants=true},bZ.Frame)local b3=al('TextButton',{Size=h(1,0,1
,0)},b2)local b4=an(b2,{Fg='InactiveText',Text='ESP is off',TextSize=11,X=8,Y=4,
RowH=14,W=120})an(b2,{Fg='InactiveText',Text='Drag to turn, scroll to zoom',
TextSize=10,X=8,Y=bV-20,RowH=14,W=180,ZIndex=9})local b5=function(b5,b6)local b7
=Instance.new(b5)b7.BorderSizePixel=0 b7.ZIndex=b6 b7.Parent=b2 return b7 end
local b6=function(b6,b7)local b8=Instance.new'UIStroke'b8.ApplyStrokeMode=Enum.
ApplyStrokeMode.Border b8.Color=b7 or Color3.new(0,0,0)b8.Thickness=1 b8.Parent=
b6 return b8 end local b7=function(b7)return math.floor(b7+0.5)end local b8=
function(b8,b9,ca,cb,cc)b8.Position=i(b7(b9),b7(ca))b8.Size=i(b7(cb),b7(cc))end
local b9=function(b9,ca,cb,cc,cd)local ce,cf=cc-ca,cd-cb b9.AnchorPoint=g(0.5,
0.5)b8(b9,(ca+cc)/2,(cb+cd)/2,math.sqrt(ce*ce+cf*cf),1)b9.Rotation=math.deg(math
.atan2(cf,ce))end local ca=b5('ViewportFrame',1)ca.BackgroundTransparency=1 ca.
Ambient=Color3.fromRGB(175,175,175)ca.LightColor=Color3.new(1,1,1)ca.
LightDirection=Vector3.new(0.4,-0.6,1)local cb=Instance.new'Camera'cb.
FieldOfView=bY cb.Parent=ca ca.CurrentCamera=cb local cc=Instance.new
'WorldModel'cc.Parent=ca local cd,ce local cf=true local cg,ch=0 local ci=b5(
'Frame',2)local cj=b5('Frame',3)local ck={}for cl=1,8 do ck[cl]=b5('Frame',5)b6(
ck[cl])end local cl={}for cm,cn in{{'Head','Neck'},{'Neck','Waist'},{'Neck',
'LeftShoulder'},{'LeftShoulder','LeftElbow'},{'LeftElbow','LeftWrist'},{
'LeftWrist','LeftHand'},{'Neck','RightShoulder'},{'RightShoulder','RightElbow'},
{'RightElbow','RightWrist'},{'RightWrist','RightHand'},{'Waist','LeftHip'},{
'LeftHip','LeftKnee'},{'LeftKnee','LeftAnkle'},{'LeftAnkle','LeftFoot'},{'Waist'
,'RightHip'},{'RightHip','RightKnee'},{'RightKnee','RightAnkle'},{'RightAnkle',
'RightFoot'}}do table.insert(cl,{From=cn[1],To=cn[2],Frame=b5('Frame',4)})end
local cm=function()local cm if bS.Subject then cm=bS.Subject()else cm=b.
LocalPlayer.Character end local cn=bR.Mark(cm)if cd and cd.Character==cm and cn
==ce then return end ce=cn local co,cp=false if cm then co,cp=pcall(bR.
FromCharacter,cm)end cp=(co and cp)or bR.Dummy()cp.Character=cm if cd then cd.
Model:Destroy()end cd=cp cd.Model.Parent=cc ch=nil cf=true end local cn=b5(
'Frame',6)cn.BackgroundTransparency=1 al('UICorner',{CornerRadius=UDim.new(0.5,0
)},cn)local co=b6(cn)local cp=b5('Frame',6)local cq=b5('TextLabel',6)cq.
BackgroundTransparency=1 cq.Text,cq.TextSize=utf8.char(9664),14 b8(cq,6,bV/2-8,
16,16)local cr=b5('Frame',6)cr.BackgroundColor3=Color3.new(0,0,0)local cs=b5(
'Frame',7)cs.BackgroundColor3=Color3.fromRGB(215,215,40)local ct=b5('TextLabel',
8)ct.BackgroundTransparency=1 ct.Text='65'local cu=function(cu)local cv=b5(
'TextButton',cu)cv.BackgroundTransparency=1 cv.AutoButtonColor=false cv.Text=''
return cv end local cv={Name=cu(8),Distance=cu(8),Item=cu(8),Flags=cu(8),Health=
cu(9)}local cw={'Name','Distance','Item','Flags'}local cx local cy=0 local cz={}
local cA=function(cA)return cA~=nil and cA.Value==true end local cB=function()cy
=bp(bT,bZ)if not ch or cg~=cy then local cB cB,ch=bR.Frame(cd,cy,bV-2,bW,bX,bY,
b1.Yaw,b1.Pitch,b1.Zoom)cb.CFrame=cB ca.Size=i(cy,bV-2)cg=cy end local cB=math.
floor(cy/2)local cC,cD,cE,cF=ch.Left,ch.Right,ch.Top,ch.Bottom local cG,cH=ch.
HeadX,ch.HeadY local cI=cx or b1.Value table.clear(cz)local cJ=(bU.Info and bU.
Info.Value)or{}local cK,cL=b1.As=='Squad',b1.As=='Aiming'and cA(bU.Warning)local
cM if cL then cM=bU.Warning.Color.Value elseif b1.As=='Visible'and cA(bU.Visible
)then cM=bU.Visible.Color.Value end local cN=function(cN,cO)if cK and bU.
SquadColor then return bU.SquadColor.Value end if cM and not cO then return cM
end return cN.Color.Value end local cO=function(cO,cP,cQ,cR,cS,cT)if cP then
table.insert(cz,{cO,cQ,cR,cS,cT})end end b4.Visible=not cA(bU.Enabled)local cP=
cA(bU.Snapline)cj.Visible=cP if cP then cj.BackgroundColor3=cN(bU.Snapline)b9(cj
,cB,bV,cB,cF)cO(bU.Snapline,true,cB,bV,cB,cF)end cP=cA(bU.Box)ci.Visible=cP and
bU.BoxFill~=nil and bU.BoxFill.Value==true local cQ=bU.BoxStyle~=nil and bU.
BoxStyle.Value=='Corners'for cR,cS in ck do cS.Visible=cP and(cQ or cR<=4)end if
cP then local cR=cN(bU.Box)ci.BackgroundColor3,ci.BackgroundTransparency=cR,0.8
b8(ci,cC,cE,cD-cC,cF-cE)for cS,cT in ck do cT.BackgroundColor3=cR end if cQ then
local cS=math.floor(math.min(cD-cC,cF-cE)*0.25)b8(ck[1],cC,cE,cS,1)b8(ck[2],cC,
cE,1,cS)b8(ck[3],cD-cS,cE,cS,1)b8(ck[4],cD,cE,1,cS)b8(ck[5],cC,cF,cS,1)b8(ck[6],
cC,cF-cS,1,cS)b8(ck[7],cD-cS,cF,cS+1,1)b8(ck[8],cD,cF-cS,1,cS)else b8(ck[1],cC,
cE,cD-cC,1)b8(ck[2],cC,cF,cD-cC+1,1)b8(ck[3],cC,cE,1,cF-cE)b8(ck[4],cD,cE,1,cF-
cE)end cO(bU.Box,true,cC,cE,cD,cE)cO(bU.Box,true,cC,cF,cD,cF)cO(bU.Box,true,cC,
cE,cC,cF)cO(bU.Box,true,cD,cE,cD,cF)end cP=cA(bU.Skeleton)for cR,cS in cl do cS.
Frame.Visible=cP if cP then local cT,cU=ch.Points[cS.From],ch.Points[cS.To]local
cV,cW,cX,cY=cT[1],cT[2],cU[1],cU[2]cS.Frame.BackgroundColor3=cN(bU.Skeleton)b9(
cS.Frame,cV,cW,cX,cY)cO(bU.Skeleton,true,cV,cW,cX,cY)end end cP=cA(bU.HeadDot)cn
.Visible=cP if cP then co.Color=cN(bU.HeadDot,true)local cR=ch.HeadRadius b8(cn,
cG-cR,cH-cR,cR*2,cR*2)cO(bU.HeadDot,true,cG-cR,cH,cG+cR,cH)end cP=cA(bU.Look)cp.
Visible=cP if cP then cp.BackgroundColor3=cN(bU.Look,true)b9(cp,cG,cH,cG+36,cH+8
)cO(bU.Look,true,cG,cH,cG+36,cH+8)end cP=cA(bU.Arrow)cq.Visible=cP if cP then cq
.TextColor3=cN(bU.Arrow,not cL)cO(bU.Arrow,true,8,bV/2,20,bV/2)end local cR=({
Small=11,Medium=12,Large=14})[bU.TextSize and bU.TextSize.Value or'Medium']or 12
local cS=bU.Font and bU.Font.Value or'Plex'local cT=if cS=='UI'then
'SourceSansPro'elseif cS=='System'then'Arial'else'Inconsolata'local cU=Font.new(
`rbxasset://fonts/families/{cT}.json`)local cV=bU.Outline==nil or bU.Outline.
Value==true local cW=function(cW,cX,cY,cZ)cW.FontFace=cU cW.TextSize=cZ cW.Text=
cX cW.TextColor3=cY cW.TextStrokeColor3=Color3.new(0,0,0)cW.
TextStrokeTransparency=cV and 0.2 or 1 end local cX=cJ['Health Bar']==true local
cY=cI.Health local cZ=cY=='Left'or cY=='Right'for c_,c0 in{cr,cs,ct,cv.Health}do
c0.Visible=cX end local c_={Top=0,Bottom=0,Left=0,Right=0}if cX then cW(ct,'65',
Color3.new(1,1,1),cR-1)local c0,c1=cF-cE,cD-cC ct.TextXAlignment=Enum.
TextXAlignment.Center if cZ then c_[cY]=25 local c2=if cY=='Left'then cC-7 else
cD+3 b8(cr,c2,cE-1,4,c0+2)local c3=b7(c0*0.65)b8(cs,c2+1,cF-c3,2,c3)b8(ct,if cY
=='Left'then c2-17 else c2+5,cF-c3-cR/2,16,cR)b8(cv.Health,if cY=='Left'then c2-
18 else c2-4,cE-1,26,c0+2)else c_[cY]=7 local c2=if cY=='Top'then cE-7 else cF+3
b8(cr,cC-1,c2,c1+2,4)b8(cs,cC,c2+1,b7(c1*0.65),2)b8(ct,cD+3,c2-cR/2+2,16,cR)b8(
cv.Health,cC-1,c2-4,c1+2,12)end end local c0=bS.Words or{}local c1={Name={cA(bU.
Name),c0.Name or'PlayerName',cA(bU.Name)and cN(bU.Name,true)or nil,cR},Distance=
{cJ.Distance==true,'128 studs',Color3.new(1,1,1),cR},Item={cJ['Held Item']==true
or cJ.Attachments==true,c0.Item or(cJ.Attachments and'M4A1 [ACOG]'or'M4A1'),
Color3.fromRGB(210,210,210),cR},Flags={cA(bU.Flags)or cL,'',Color3.new(1,1,1),cR
-2}}local c2={}if cL then table.insert(c2,'AIMING')end if cA(bU.Flags)and c0.
Flags then table.insert(c2,c0.Flags)elseif cA(bU.Flags)then table.insert(c2,
'RELOAD')table.insert(c2,'AIM')table.insert(c2,'CROUCH')table.insert(c2,'LIGHT')
table.insert(c2,'INVENTORY')end c1.Flags[2]=table.concat(c2,'\n')if cL and not
cA(bU.Flags)then c1.Flags[3]=bU.Warning.Color.Value end local c3={Top={},Bottom=
{},Left={},Right={}}for c4,c5 in cw do local c6=c1[c5]local c7=cv[c5]c7.Visible=
c6[1]==true if c6[1]then local c8,c9=0,0 for da in string.gmatch(c6[2],'[^\n]+')
do c8+=1 c9=math.max(c9,#da)end cW(c7,c6[2],c6[3],c6[4])table.insert(c3[cI[c5] ]
,{Inst=c7,W=math.ceil(c9*c6[4]*0.65)+6,H=c8*c6[4]})end end for c4,c5 in c3 do
local c6=0 for c7,c8 in c5 do c6+=c8.H end local c7=if c4=='Top'then cE-3-c_.Top
-c6 elseif c4=='Bottom'then cF+2+c_.Bottom else cE-2 for c8,c9 in c5 do local da
,db=cB-c9.W/2,Enum.TextXAlignment.Center if c4=='Left'then da,db=cC-4-c_.Left-c9
.W,Enum.TextXAlignment.Right elseif c4=='Right'then da,db=cD+4+c_.Right,Enum.
TextXAlignment.Left end c9.Inst.TextXAlignment=db c9.Inst.TextYAlignment=Enum.
TextYAlignment.Top b8(c9.Inst,da,c7,c9.W,c9.H+4)c7+=c9.H end end if b1.OnDraw
then az(b1.OnDraw)end end function b1:Set(cC,cD)local cE=table.clone(b_)if type(
cC)=='table'then for cF,cG in cC do if b_[cF]and b0[cG]then cE[cF]=cG end end
end b1.Value=cE if cC==nil then b1:SetView(0,0,1)end cf=true if not cD then aE(
b1,cE)end end function b1:SetView(cC,cD,cE)b1.Yaw,b1.Pitch,b1.Zoom=cC%360,math.
clamp(cD,-60,60),math.clamp(cE,0.5,3)ch=nil cf=true end function b1:SetAs(cC)b1.
As=cC cf=true end local cC=function(cC,cD)local cE,cF=6 for cG,cH in cz do local
cI,cJ,cK,cL,cM=table.unpack(cH)local cN,cO=cL-cJ,cM-cK local cP=math.clamp(((cC-
cJ)*cN+(cD-cK)*cO)/math.max(cN*cN+cO*cO,1),0,1)local cQ=math.sqrt((cC-cJ-cN*cP)^
2+(cD-cK-cO*cP)^2)if cQ<cE then cF,cE=cI,cQ end end return cF end local cD=
function(cD)if cD and cD.Color then bT:OpenPicker(b2,cD.Color)end end b3.
InputBegan:Connect(function(cE)if not aH(cE)then return end local cF,cG=aJ(),
false local cH,cI=b1.Yaw,b1.Pitch aM(function(cJ)cG=cG or(cJ-cF).Magnitude>4 if
cG then b1:SetView(cH+(cJ.X-cF.X)*0.8,cI-(cJ.Y-cF.Y)*0.5,b1.Zoom)end end,
function()if not cG then local cJ=cF-b2.AbsolutePosition cD(cC(cJ.X,cJ.Y))end
end)end)bT:_onWheel(bZ,function(cE,cF)if not bZ.Visible or self.Collapsed==true
or self.Tab~=bT.CurrentTab then return false end if not aL(b2,cE)or not aL(self.
Column.Scroll,cE)then return false end b1:SetView(b1.Yaw,b1.Pitch,b1.Zoom*(if cF
>0 then 1.15 else 0.8695652173913044))return true end)for cE,cF in cv do cF.
InputBegan:Connect(function(cG)if not aH(cG)then return end local cH,cI=aJ(),
false local cJ=function(cJ)local cK=cJ.X-b2.AbsolutePosition.X-(ch.Left+ch.Right
)/2 local cL=cJ.Y-b2.AbsolutePosition.Y-(ch.Top+ch.Bottom)/2 cK,cL=cK/((ch.Right
-ch.Left)/2),cL/((ch.Bottom-ch.Top)/2)if math.abs(cK)>math.abs(cL)then return cK
<0 and'Left'or'Right'end return cL<0 and'Top'or'Bottom'end aM(function(cK)cI=cI
or(cK-cH).Magnitude>4 if not cI then return end local cL=cJ(cK)if not cx or cx[
cE]~=cL then cx=table.clone(b1.Value)cx[cE]=cL cf=true end end,function()if cx
then local cK=cx cx=nil b1:Set(cK)elseif not cI and cE=='Name'then cD(bU.Name)
end end)end)end local cE,cF,cG='',0,math.huge local cH={}for cI,cJ in{'Enabled',
'Box','BoxStyle','BoxFill','Name','Info','Skeleton','HeadDot','Look','Snapline',
'Arrow','Flags','Warning','Visible','SquadColor','Font','TextSize','Outline'}do
if bU[cJ]then table.insert(cH,bU[cJ])end end local cI=function()local cI={
tostring(bp(bT,bZ))}for cJ,cK in cH do local cL=cK.Value if type(cL)=='table'
then for cM,cN in cK.Options do table.insert(cI,cL[cN]and'1'or'0')end else table
.insert(cI,tostring(cL))end if cK.Color then table.insert(cI,tostring(cK.Color.
Value))end end return table.concat(cI,',')end local cJ=function(cJ)cF-=cJ cG+=cJ
if not cf and cF>0 then return end cF=5E-2 if not bT.Visible or bZ.Section.Tab.
Page.Parent~=bT.Pages then cG=math.huge return end if cG>=1 then cG=0 cm()end
local cK=cI()if cf or cK~=cE then cf,cE=false,cK cB()end end C[cJ]=true bZ.Frame
.Destroying:Once(function()C[cJ]=nil end)bh(self,b1,bS,bZ)return b1 end function
a2:Section(bS)local bT=self.Window local bU=self.Columns[bS.Side or 1]local bV=
bS.Description and n.HeaderDescH or n.HeaderH local bW=al('Frame',{Name=bS.Name,
Size=h(1,0,0,bV)},bU.Scroll)local bX=al('TextButton',{Size=h(1,0,0,bV-8)},bW)
local bY=false local bZ=function()return bY and v.Text or v.InactiveText end
local b_=aX(bX,bS.Icon or'cube',16,bZ,'Tab')local b0=an(bX,{Text=bS.Name,X=27,
Right=bS.Collapsible and 20 or 0,Fg=bZ,Truncate=Enum.TextTruncate.AtEnd})local
b1=bS.Collapsible and aX(bX,'chevron',12,bZ,'Tab',{AnchorPoint=g(1,0),Position=
h(1,-3,0,2)})or nil local b2 if bS.Description then b2=al('TextLabel',{Fg=
'InactiveText',Text=bS.Description,TextSize=11,TextWrapped=true,Position=i(0,18)
,Size=h(1,0,0,14)},bX)end local b3 local b4=al('Frame',{Bg='Inline',Active=true,
Position=i(1,bV+1),Size=h(1,-2,0,0),Radius=n.CardRadius},bW)local b5=al(
'UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=1},b4)ae(b5,
'Color',function()return b3 and b3.Dragging and v.Accent or v.Outline end)local
b6=al('Frame',{Position=i(n.Pad-1,-1),Size=h(1,-(n.Pad-1)*2,1,2)},b4)b3=
setmetatable({Window=bT,Tab=self,Column=bU,Name=bS.Name,Root=bW,Card=b4,Body=b6,
Items={},HeaderH=bV,TotalH=bV,CardH=0,Y=0,Dragging=false,Dropping=false,Title=b0
,Collapsible=bS.Collapsible==true,Collapsed=false,Chevron=b1},a3)table.insert(bU
.Sections,b3)table.insert(bT.Sections,b3)local b7=function()b_.Update()af(b0)if
b1 then b1.Update()end end aR(bX,function()bY=true b7()end,function()bY=false
b7()end)bX.MouseButton1Down:Connect(function()b3:_beginDrag()end)if b3.
Collapsible then b4.ClipsDescendants=true if bS.NoSave~=true then local b8=self.
Name..'/'..tostring(bS.Name)..'/Collapsed'b3.CollapseFlag={Root=bW,Value=false,
Set=function(b9,ca)b3:SetCollapsed(ca==true)end}bT.Flags[b8]=b3.CollapseFlag end
end b3:Layout(false)if bS.Collapsed then b3:SetCollapsed(true,false)end if b2
then local b8=bk(b2)local b9=function()local b9=math.max(math.ceil(b8.TextBounds
.Y),14)b2.Size=h(1,0,0,b9)local ca=n.HeaderDescH+b9-14 if ca~=b3.HeaderH then b3
.HeaderH=ca bX.Size=h(1,0,0,ca-8)b4.Position=i(1,ca+1)b3:Layout(false)end end b8
:GetPropertyChangedSignal'TextBounds':Connect(b9)table.insert(bT.ResizeJobs,b9)
b9()end return b3 end local bS=function(bS)local bT=false if typeof(gethui)==
'function'then bT=pcall(function()bS.Parent=gethui()end)end if not bT then bT=
pcall(function()bS.Parent=game:GetService'CoreGui'end)end if not bT or not bS.
Parent then bS.Parent=b.LocalPlayer:WaitForChild'PlayerGui'end end local bT=
function(bT,bU)if bU~=0 then bT.Position=bT.Position+UDim2.fromOffset(0,bU)end
end local bU=function(bU)bU.SidebarStart=bU.SidebarStart or bU.SidebarY bU.
RootTabs=bU.RootTabs or{}bU.CategoryList=bU.CategoryList or{}end function a1:
_onWheel(bV,bW)self.WheelTargets=self.WheelTargets or{}local bX=self.
WheelTargets table.insert(bX,bW)bV.Frame.Destroying:Once(function()local bY=
table.find(bX,bW)if bY then table.remove(bX,bY)end end)end function a1:Relayout(
)bU(self)local bV=self.SidebarStart local bW,bX=false,false local bY=function(bY
)bV+=bX and n.CategoryToTab or n.TabPitch bX,bW=false,true local bZ=bV-n.TabH/2
bT(bY.Button,bZ-bY.Y)bY.Y=bZ end for bZ,b_ in self.RootTabs do bY(b_)end for bZ,
b_ in self.CategoryList do local b0=bV+(bW and n.TabToCategory or 0)bT(b_.Label,
b0-b_.Y)b_.Y=b0 bV=b0 bX=true for b1,b2 in b_.Tabs do bY(b2)end end self.
SidebarY,self.SidebarHasTabs,self.SidebarAfterCategory=bV,bW,bX if self.
CurrentTab and self.Indicator then J(self.Indicator,'Position',i(n.Pad+1,self.
CurrentTab.Y+1),false,'Soft')end if self.Holder and self.Height and self.Height<
self:_minHeight()then if self.Moved[self.Holder]then self:SetSize(self.Width,
self:_minHeight())else self:_applySize(self.Width,self:_minHeight())end end end
function a1:Category(bV)bU(self)for bW,bX in self.CategoryList do if bX.Name==bV
then self.LastCategory=bX return bX end end local bW={Name=bV,Y=0,Tabs={},Label=
an(self.Sidebar,{Fg='InactiveText',Text=bV,TextSize=11,Weight=Enum.FontWeight.
Medium,X=n.Pad+1,RowH=14,Y=-7,W=120})}table.insert(self.CategoryList,bW)self.
LastCategory=bW self:Relayout()return bW end function a1:Tab(bV)bU(self)local bW
=bV.Category and self:Category(bV.Category)or self.LastCategory local bX=
setmetatable({Window=self,Name=bV.Name,Category=bW and bW.Name or nil,Y=0},a2)bX
.Wide=bV.Wide==true local bY=bX.Wide and self.ColumnW*2+n.Pad or self.ColumnW
local bZ=al('TextButton',{Position=i(n.Pad,bX.Y),Size=i(n.TabW,n.TabH),ZIndex=2}
,self.Sidebar)bX.Button=bZ local b_=false local b0=function()return self.
CurrentTab==bX end local b1=function()return(b0()or b_)and v.Text or v.
InactiveText end local b2=function()return b0()and v.Inline or v.Background end
bX.Icon=aX(bZ,bV.Icon or'cube',16,b1,b2,{Position=i(6,6)})bX.Label=an(bZ,{Text=
bV.Name,X=33,TextSize=13,RowH=n.TabH,Fg=b1,Right=6,Truncate=Enum.TextTruncate.
AtEnd})bX.LabelY=bX.Label.Position.Y.Offset bX.Page=al('Frame',{Name=bV.Name,
Size=h(1,0,1,0),Visible=false},self.Park)bX.Columns={}for b3=1,bX.Wide and 1 or
2 do local b4=al('ScrollingFrame',{Position=i(n.Pad+(b3-1)*(self.ColumnW+n.Pad),
0),Size=h(0,bY,1,0),ScrollBarThickness=0,CanvasSize=i(0,0),ScrollingEnabled=not
c.MouseEnabled,ClipsDescendants=true},bX.Page)local b5=setmetatable({Scroll=b4,
Sections={},Target=0,ContentH=0,Tab=bX,ShowTop=false,ShowBottom=false},a4)local
b6=function(b6,b7)local b8=al('Frame',{Bg='Tab',BackgroundTransparency=1,
Position=b6,Size=i(bY,14),ZIndex=4},bX.Page)al('UIGradient',{Rotation=b7,
Transparency=NumberSequence.new(1,0)},b8)return b8 end local b7=n.Pad+(b3-1)*(
self.ColumnW+n.Pad)b5.FadeTop,b5.FadeBottom=b6(i(b7,0),270),b6(h(0,b7,1,-14),90)
table.insert(self.Columns,b5)bX.Columns[b3]=b5 end local b3=function()bX.Icon.
Update()af(bX.Label)H(bX.Label,'Position',i(b_ and not b0()and 35 or 33,bX.
LabelY),'Smooth')end bX.Paint=b3 aR(bZ,function()b_=true b3()end,function()b_=
false b3()end)bZ.MouseButton1Click:Connect(function()self:SelectTab(bX)end)table
.insert(self.Tabs,bX)table.insert(bW and bW.Tabs or self.RootTabs,bX)self:
Relayout()if not self.CurrentTab then self:SelectTab(bX,true)end return bX end
function a1:SelectTab(bV,bW)if self.CurrentTab==bV then return end local bX=self
.CurrentTab self.CurrentTab=bV self:CloseFloating()if bX then bX.Page.Visible=
false bX.Page.Parent=self.Park bX.Paint()end bV.Page.Parent=self.Pages bV.Page.
Visible=true bV.Paint()self.Indicator.Visible=true J(self.Indicator,'Position',
i(n.Pad+1,bV.Y+1),not bW,'Soft')if not bW then self.Veil.BackgroundTransparency=
0 H(self.Veil,'BackgroundTransparency',1,'Soft')bV.Page.Position=i(0,10)H(bV.
Page,'Position',i(0,0),'Soft')end end function a1:SetHotkeyActive(bV,bW)local bX
=self.HotkeyEntries[bV]local bY=bW and bV.Key~=nil if bY and not bX then local
bZ=al('Frame',{Bg='Background',Size=i(40,24),Radius=n.FloatRadius,Border=
'Outline',Visible=false},self.Hotkeys)al('Frame',{Bg='Accent',Position=i(1,5),
Size=i(2,14),Radius=n.SmallRadius},bZ)local b_=an(bZ,{TextSize=12,X=n.Pad,W=1000
,RowH=24,Weight=Enum.FontWeight.SemiBold})bX={Frame=bZ,Label=b_,Fader=aT(bZ)}
self.HotkeyEntries[bV]=bX table.insert(self.HotkeyOrder,bV)b_:
GetPropertyChangedSignal'TextBounds':Connect(function()bZ.Size=i(math.ceil(b_.
TextBounds.X)+n.Pad*2,24)end)ai(b_,(bV.Name or'Key')..' - '..a7(bV.Key))bZ.Size=
i(math.ceil(b_.TextBounds.X)+n.Pad*2,24)bZ.Position=i(-14,33*#self.HotkeyOrder+1
)bX.Fader:Show()elseif bX and bY then ai(bX.Label,(bV.Name or'Key')..' - '..a7(
bV.Key))return elseif bX then self.HotkeyEntries[bV]=nil table.remove(self.
HotkeyOrder,table.find(self.HotkeyOrder,bV))H(bX.Frame,'Position',i(-14,bX.Frame
.Position.Y.Offset),'Smooth')bX.Fader:Hide(function()bX.Frame:Destroy()end)else
return end for bZ,b_ in self.HotkeyOrder do H(self.HotkeyEntries[b_].Frame,
'Position',i(1,33*bZ+1),'Settle')end end function a1:Notify(bV)if type(bV)==
'string'then bV={Text=bV}end local bW=al('Frame',{Bg='Background',Size=i(60,28),
Radius=n.FloatRadius,Border='Outline',Visible=false},self.Notifications)aX(bW,bV
.Icon or'check',14,function()return bV.Color or j(112,205,132)end,'Background',{
Position=i(8,7)})local bX=an(bW,{Text=bV.Text,TextSize=12,X=28,RowH=28,W=340,
Truncate=Enum.TextTruncate.AtEnd})local bY={Frame=bW,Fader=aT(bW)}table.insert(
self.NotifyStack,1,bY)local bZ=function()bW.Size=i(math.min(math.ceil(bX.
TextBounds.X),340)+38,28)if bY.Placed and not bY.Gone then self:
_stackNotifications()end end bX:GetPropertyChangedSignal'TextBounds':Connect(bZ)
bZ()function bY.Dismiss()if bY.Gone then return end bY.Gone=true table.remove(
self.NotifyStack,table.find(self.NotifyStack,bY))local b_=bW.Position H(bW,
'Position',i(b_.X.Offset,b_.Y.Offset+12),'Smooth')bY.Fader:Hide(function()bW:
Destroy()end)self:_stackNotifications()end self:_stackNotifications()bY.Fader:
Show()if#self.NotifyStack>6 then self.NotifyStack[#self.NotifyStack].Dismiss()
end task.delay(bV.Duration or 3,bY.Dismiss)end function a1:_notifyBottom()local
bV=self.Screen.AbsoluteSize.Y-44-8-28 local bW=self.NotifyLimit if bW then local
bX,bY=pcall(bW)if bX and type(bY)=='number'then bV=math.min(bV,k(bY)-8-28)end
end return bV end function a1:_stackNotifications()local bV=self.Screen.
AbsoluteSize if bV.X<=0 then return end local bW=self:_notifyBottom()self.
NotifyBottom=bW for bX,bY in self.NotifyStack do local bZ=bY.Frame local b_=k((
bV.X-bZ.Size.X.Offset)/2)local b0=bW-(bX-1)*36 if not bY.Placed then bY.Placed=
true bZ.Position=i(b_,b0+12)end H(bZ,'Position',i(b_,b0),'Settle')end end local
bV,bW=220,0.45 function a1:_tip()if self.Tip then return self.Tip end local bX=
al('Frame',{Name='Tooltip',Bg='Background',Radius=n.Radius,Border='Outline',
Visible=false,Size=i(40,24),ZIndex=60},self.Screen)local bY=al('TextLabel',{Fg=
'Text',TextSize=12,TextWrapped=true,Position=i(8,6),Size=i(bV,200),ZIndex=61},bX
)local bZ={Frame=bX,Text=bY,Fader=aT(bX)}function bZ.Fit()local b_=bY.TextBounds
bX.Size=i(math.ceil(math.min(b_.X,bV))+16,math.ceil(b_.Y)+12)end bY:
GetPropertyChangedSignal'TextBounds':Connect(bZ.Fit)self.Tip=bZ return bZ end
function a1:_showTip(bX,bY)local bZ=self:_tip()local b_={}bZ.Token,bZ.Owner=b_,
bX task.delay(bW,function()if bZ.Token~=b_ or not self.Visible or not bX.Frame.
Visible then return end ai(bZ.Text,bY)bZ.Fit()local b0,b1,b2=bX.Frame.
AbsolutePosition,bX.Frame.AbsoluteSize,self.Screen.AbsoluteSize local b3=bZ.
Frame.Size local b4=aK(g(b0.X,b0.Y+b1.Y+6))local b5=math.clamp(b4.X,4,math.max(4
,b2.X-b3.X.Offset-4))local b6=b4.Y if b6+b3.Y.Offset>b2.Y-4 then b6=aK(b0).Y-b3.
Y.Offset-6 end b5,b6=l(b5),l(b6)bZ.Frame.Position=i(b5,b6+4)H(bZ.Frame,
'Position',i(b5,b6),'Smooth')bZ.Fader:Show(nil,'Fast')end)end function a1:
_hideTip(bX)local bY=self.Tip if not bY or(bX and bY.Owner~=bX)then return end
bY.Token,bY.Owner=nil,nil if bY.Frame.Visible then bY.Fader:Hide(nil,'Fast')end
end local bX=function(bX)if bX.Buttons then return bX.Buttons end local bY=bX.
Callback local bZ={}if bX.Cancel~=false then table.insert(bZ,{Text=bX.Cancel or
'Cancel',Cancel=true,Callback=function()az(bY,false)end})end table.insert(bZ,{
Text=bX.Confirm or'Confirm',Primary=true,Delay=bX.Delay,Callback=function()az(bY
,true)end})return bZ end function a1:Dialog(bY)bY=bY or{}local bZ={Options=bY,
Closed=false}function bZ.Close()if bZ.Closed then return end bZ.Closed=true
local b_=table.find(self.DialogQueue,bZ)if b_ then table.remove(self.DialogQueue
,b_)end if bZ.Shut then bZ.Shut()end end if self.ActiveDialog then table.insert(
self.DialogQueue,bZ)else self:_openDialog(bZ)end return bZ end function a1:
_openDialog(bY)local bZ,b_=bY.Options,n.Pad local b0=bZ.Width or 320 self.
ActiveDialog=bY self:CloseSearch()self:CloseFloating()self:_hideTip()local b1=
al('Frame',{Name='DialogHost',Size=h(1,0,1,0),Visible=false,ZIndex=25},self.Root
)local b2=al('TextButton',{BackgroundTransparency=0.45,BackgroundColor3=Color3.
new(0,0,0),Size=h(1,0,1,0),Radius=n.WindowRadius},b1)local b3=al('TextButton',{
Bg='Background',Size=i(b0,120),Radius=n.WindowRadius,Border='Outline'},b2)an(b3,
{Text=bZ.Title or'',TextSize=14,Weight=Enum.FontWeight.SemiBold,X=b_*2,Y=b_+2,
RowH=20,W=b0-b_*4,Truncate=Enum.TextTruncate.AtEnd})local b4=al('TextLabel',{Fg=
'InactiveText',TextSize=13,TextWrapped=true,Text=bZ.Text or'',Position=i(b_*2,42
),Size=i(b0-b_*4,200)},b3)local b5=aV(b1,b2,0)local b6,b7={},120 local b8=
function(b8)return i(k((self.Width-b0)/2),k((self.Height-b7)/2)+b8)end local b9=
function()local b9=(bZ.Text and bZ.Text~='')and math.ceil(b4.TextBounds.Y)or 0
local ca=42+b9+(b9>0 and 18 or 4)b7=ca+28+b_*2 b3.Size=i(b0,b7)local cb=b0-b_*2
for cc=#b6,1,-1 do local cd=b6[cc]cd.Width=math.max(cd.Width or 0,76,math.ceil(
cd.Text.TextBounds.X)+28)cb-=cd.Width cd.Button.Position=i(cb+1,ca+1)cd.Button.
Size=i(cd.Width-2,26)cd.Text.Position=i(k((cd.Width-2-math.ceil(cd.Text.
TextBounds.X))/2),cd.TextY)cb-=6 end if bY.Shown then J(b3,'Position',b8(0),not
S,'Smooth')end end bY.Place=function()b3.Position=b8(0)end local ca=function(ca)
if not ca.Enabled or bY.Closed then return end bY.Close()az(ca.Spec.Callback)end
bY.Accept=function()local cb for cc,cd in b6 do if cd.Spec.Primary then cb=cd
end end ca(cb or b6[#b6])end bY.Dismiss=function()if bZ.Dismissable==false then
return end for cb,cc in b6 do if cc.Spec.Cancel then ca(cc)return end end bY.
Close()end for cb,cc in bX(bZ)do local cd={Spec=cc,Enabled=true,Hover=false}
local ce=cc.Primary==true cd.Button=al('TextButton',{Bg=function()local cf=(ce
and cd.Enabled)and v.Element:Lerp(v.Accent,0.25)or v.Element return(cd.Hover and
cd.Enabled)and cf:Lerp(v.HoveredElement,0.5)or cf end,Border=function()return(ce
and cd.Enabled)and v.Accent or v.Outline end,BackgroundTransparency=0,Radius=n.
Radius,Size=i(74,26)},b3)au(cd.Button)cd.Stroke=cd.Button:FindFirstChildOfClass
'UIStroke'cd.Fill=al('Frame',{Bg='Accent',BackgroundTransparency=0.75,Size=h(0,0
,1,0),Radius=n.Radius,Visible=false},cd.Button)cd.Text=an(cd.Button,{Text=cc.
Text or'OK',TextSize=13,RowH=26,Fg=function()return cd.Enabled and v.Text or v.
InactiveText end})cd.TextY=cd.Text.Position.Y.Offset cd.Text:
GetPropertyChangedSignal'TextBounds':Connect(b9)local cf=function()af(cd.Button,
'Fast')af(cd.Stroke,'Fast')af(cd.Text,'Fast')end aR(cd.Button,function()cd.Hover
=true cf()end,function()cd.Hover=false cf()end)cd.Button.MouseButton1Click:
Connect(function()ca(cd)end)local cg=tonumber(cc.Delay)if cg and cg>0 then cd.
Enabled,cd.Remaining=false,cg cd.Fill.Visible=true ai(cd.Text,('%s (%d)'):
format(cc.Text or'OK',math.ceil(cg)))local ch=math.ceil(cg)local function ci(cj)
if bY.Closed then C[ci]=nil return end cd.Remaining-=cj cd.Fill.Size=h(math.
clamp(1-cd.Remaining/cg,0,1),0,1,0)if cd.Remaining<=0 then C[ci]=nil cd.Enabled=
true ai(cd.Text,cc.Text or'OK')H(cd.Fill,'BackgroundTransparency',1,'Fast')cf()
elseif math.ceil(cd.Remaining)~=ch then ch=math.ceil(cd.Remaining)ai(cd.Text,(
'%s (%d)'):format(cc.Text or'OK',ch))end end C[ci]=true end b6[cb]=cd end bY.
Buttons=b6 b4:GetPropertyChangedSignal'TextBounds':Connect(b9)b9()b2.
MouseButton1Click:Connect(function()bY.Dismiss()end)bY.Shut=function()if self.
ActiveDialog==bY then self.ActiveDialog=nil end J(b3,'Position',b8(7),not S,
'Fast')b5:Hide(function()b1:Destroy()local cb=table.remove(self.DialogQueue,1)if
cb and not self.ActiveDialog then self:_openDialog(cb)end end)end bY.Shown=true
b3.Position=b8(10)J(b3,'Position',b8(0),not S,'Smooth')b5:Show()end function a1:
ApplyTheme(bY,bZ)local b_=o[bY]if not b_ then return end for b0,b1 in b_ do v[b0
]=b1 end self.ThemeName=bY local b0={}for b1,b2 in self.Tabs do if b2~=self.
CurrentTab then for b3,b4 in b2.Page:GetDescendants()do b0[b4]=true end end end
for b1 in W do af(b1,not b0[b1]and'Soft'or false)end for b1,b2 in self.ThemeRows
do b2.Color:Set(v[b2.Key],0,true)end if not bZ then self:Notify((
'Applied "%s" theme.'):format(bY))end end function a1:SetThemeColor(bY,bZ)v[bY]=
bZ self.PendingThemeKeys[bY]=true end function a1:_flushThemeColors(bY)self.
ThemeClock+=bY if next(self.PendingThemeKeys)==nil or self.ThemeClock<
3.333333333333333E-2 then return end self.ThemeClock=0 for bZ in self.
PendingThemeKeys do local b_=X[bZ]if b_ then for b0,b1 in b_ do I(b0,b1,v[bZ])
end end self.PendingThemeKeys[bZ]=nil end for bZ in Y do af(bZ,false)end end
local bY=3 local bZ=function(bZ)local b_,b0=pcall(function()return game:
GetService'ContentProvider'end)if not b_ or not b0 then return end local b1={}
for b2,b3 in{Enum.FontWeight.Regular,Enum.FontWeight.Medium,Enum.FontWeight.
SemiBold,Enum.FontWeight.Bold}do local b4=Instance.new'TextLabel'b4.Text=
'Blossom'b4.FontFace=Font.new(bZ,b3,Enum.FontStyle.Normal)table.insert(b1,b4)end
local b2=false task.spawn(function()pcall(b0.PreloadAsync,b0,b1)pcall(function()
local b3=Instance.new'GetTextBoundsParams'b3.Text,b3.Size,b3.Width='Blossom',13,
1000 b3.Font=Font.new(bZ,y,Enum.FontStyle.Normal)game:GetService'TextService':
GetTextBoundsAsync(b3)end)b2=true end)local b3=os.clock()while not b2 and os.
clock()-b3<bY do task.wait()end for b4,b5 in b1 do b5:Destroy()end end local b_=
{0.1,0.5,1.5,3}function a1:_remeasureSoon()self.MeasureToken={}local b0=self.
MeasureToken task.spawn(function()local b1=os.clock()for b2,b3 in b_ do local b4
=b3-(os.clock()-b1)if b4>0 then task.wait(b4)end if self.MeasureToken~=b0 or not
self.Screen or not self.Screen.Parent then return end if not self.Resizing then
local b5,b6=self.Width,self.Height self:_applySize(b5+1,b6)task.wait()if self.
Width==b5+1 and self.Height==b6 then self:_applySize(b5,b6)end end end end)end
function a1:SetCasing(b0,b1)w=b0 aj()self:_remeasureSoon()if not b1 then self:
Notify(('Set casing to "%s".'):format(b0))end end function a1:SetFont(b0)x=s[b0]
or b0 aj()self:_remeasureSoon()end function a1:SetTextWeight(b0)y=Enum.
FontWeight[b0]aj()self:_remeasureSoon()end function a1:CloseFloating(b0)if self.
OpenDropdown then self.OpenDropdown:Toggle(false)end self:ClosePopup()if not b0
then self:CloseSettings()end end function a1:OpenSettings(b0)if self.ShownPanel
==b0 then return end self:CloseFloating()self.ShownPanel=b0 b0.OpenedAt=os.
clock()b0.Slide=-6 b0.Follow()b0.Fader:Show()H(b0,'Slide',0,'Settle',{Step=b0.
Follow})b0.Paint()end function a1:CloseSettings()local b0=self.ShownPanel if not
b0 then return end self.ShownPanel=nil local b1=self.OpenDropdown if b1 and b1.
Input:IsDescendantOf(b0.Frame)then b1:Toggle(false)end local b2=self.ActivePopup
if b2 and b2.Anchor and b2.Anchor:IsDescendantOf(b0.Frame)then self:ClosePopup()
end if self.Listening and self.Listening.Chip and self.Listening.Chip:
IsDescendantOf(b0.Frame)then local b3=self.Listening self.Listening,b3.Listening
=nil,false b3.Refresh()end H(b0,'Slide',-4,'Fast',{Step=b0.Follow})b0.Fader:
Hide()b0.Paint()end function a1:ClosePopup()local b0=self.ActivePopup if not b0
then return end self.ActivePopup=nil self.LastPopupAnchor,self.LastPopupTime=b0.
Anchor,os.clock()if b0.OnClose then b0.OnClose()end local b1=b0.Frame.Position
J(b0.Frame,'Position',i(b1.X.Offset,b1.Y.Offset-4),not S,'Fast')b0.Fader:Hide()
end function a1:_openPopup(b0,b1,b2)if self.LastPopupAnchor==b1 and os.clock()-
self.LastPopupTime<0.2 then return false end self:ClosePopup()local b3=aK(b2)
local b4,b5=self.Screen.AbsoluteSize,b0.Frame.Size local b6=math.clamp(k(b3.X),8
,math.max(8,b4.X-b5.X.Offset-8))local b7=math.clamp(k(b3.Y),8,math.max(8,b4.Y-b5
.Y.Offset-8))b0.Anchor=b1 b0.Frame.Position=i(b6,b7-6)J(b0.Frame,'Position',i(b6
,b7),not S,'Settle')b0.Fader:Show()self.ActivePopup=b0 return true end function
a1:_Listen(b0)local b1=self.Listening if b1 and b1~=b0 then b1.Listening=false
b1.Refresh()end self.Listening=b0 b0.Listening=true b0.Refresh()end local b0=
function(b0)local b1=b0.Owner and b0.Owner.Section local b2=b1 and b1.Tab local
b3=b0.Name or'Keybind'if b2 and b1.Name and b2.Name then return b3..' ('..b2.
Name..' > '..b1.Name..')'end return b3 end function a1:_Bind(b1,b2)local b3=b1.
MirrorOf or b1 if b3.KeepsKey and not(b2 and b2.EnumType==Enum.KeyCode)then b1.
Refresh()return end local b4,b5,b6={},{},false if b2 and b2~=b1.Key then if b2==
self.MenuKey and b1~=self.MenuBind then b6=true table.insert(b5,
'Menu Key (opens this menu)')end for b7,b8 in self.Binds do if b8.Key==b2 and b8
~=b1 and b8~=b3 and b8~=self.MenuBind and not b8.MirrorOf then table.insert(b4,
b8)table.insert(b5,b0(b8))end end end if#b5==0 then b1:Set(b2)return end b1.
Refresh()local b7={}for b8,b9 in b5 do if b8>4 then table.insert(b7,'and '..(#b5
-4)..' more')break end table.insert(b7,b9)end local b8={{Text='Cancel',Cancel=
true},{Text='Use Both',Primary=b6,Callback=function()b1:Set(b2)end}}if not b6
then table.insert(b8,{Text='Replace',Primary=true,Callback=function()for b9,ca
in b4 do ca:Set(nil)end b1:Set(b2)end})end self:Dialog{Title=a7(b2)..
' is already bound',Text='It is used by:\n'..table.concat(b7,'\n')..
'\n\nBind it to '..(b3.Name or'this')..' as well'..(b6 and'?'or
', or move it here?'),Width=340,Buttons=b8}end function a1:OpenKeybindMenu(b1,b2
)local b3=self.KeybindMenu b3.Target=b2 b3.Paint(false)local b4,b5=b1.
AbsolutePosition,b1.AbsoluteSize self:_openPopup(b3,b1,g(b4.X,b4.Y+b5.Y+n.Gap))
end function a1:OpenPicker(b1,b2)local b3=self.Picker if self.LastPopupAnchor==
b1 and os.clock()-self.LastPopupTime<0.2 then return end local b4,b5=b1.
AbsolutePosition,b1.AbsoluteSize b3.Target=b2 b3.Sync()self:_openPopup(b3,b1,g(
b4.X-8,b4.Y+b5.Y+n.Pad))end function a1:_clamped(b1,b2,b3)local b4,b5,b6=self.
Screen.AbsoluteSize,b1.AbsoluteSize,b1.AnchorPoint local b7=math.min(60,b5.X)
local b8=math.clamp(b2-b6.X*b5.X,b7-b5.X,math.max(b7-b5.X,b4.X-b7))local b9=math
.clamp(b3-b6.Y*b5.Y,0,math.max(0,b4.Y-30))return i(l(b8+b6.X*b5.X),l(b9+b6.Y*b5.
Y))end function a1:_modalPosition(b1)return i(k((self.Width-420)/2),k((self.
Height-340)/2)+b1)end local b1=function(b1,b2,b3)local b4=math.clamp(k(b1),b2,
math.max(b2,b3))return b4-b4%2 end function a1:_minHeight()local b2=math.ceil(
self.SidebarY+n.TabH/2+n.Gap+n.SearchH+n.Pad)return b1(math.max(self.MinSize.Y,
b2+b2%2),0,math.huge)end function a1:_applySize(b2,b3)self.Width,self.Height=b2,
b3 self.ColumnW=(b2-n.ContentX-n.Pad*3)/2 self.Holder.Size=i(b2,b3)self.Park.
Size=i(b2-n.ContentX,b3-n.Pad*2)for b4,b5 in self.Tabs do local b6=b5.Wide and
self.ColumnW*2+n.Pad or self.ColumnW for b7,b8 in b5.Columns do local b9=n.Pad+(
b7-1)*(self.ColumnW+n.Pad)b8.Scroll.Position=i(b9,0)b8.Scroll.Size=h(0,b6,1,0)b8
.FadeTop.Position,b8.FadeTop.Size=i(b9,0),i(b6,14)b8.FadeBottom.Position,b8.
FadeBottom.Size=h(0,b9,1,-14),i(b6,14)b8:ClampScroll()if b8.Scroll.
CanvasPosition.Y>b8.Target then I(b8.Scroll,'CanvasPosition',g(0,b8.Target))end
end end for b4,b5 in self.ResizeJobs do b5()end if self.Search and not self.
Search.Open then self.Search.Modal.Position=self:_modalPosition(0)end end
function a1:SetSize(b2,b3)b2=b1(b2,self.MinSize.X,math.huge)b3=b1(b3,self:
_minHeight(),math.huge)local b4=self.Holder.Position I(self.Holder,'Position',i(
b4.X.Offset+(b2-self.Width)/2,b4.Y.Offset+(b3-self.Height)/2))self.Moved[self.
Holder]=true self:_applySize(b2,b3)if self.Places.Window then self:_notePlace(
self.Holder)self:_savePlaces()end end function a1:_beginResize(b2,b3,b4)if self.
Search.Open then return end self:CloseFloating()local b5,b6,b7=aJ(),self.Width,
self.Height local b8=self:_minHeight()local b9=self.Holder.Position local ca,cb=
b9.X.Offset-b6/2,b9.Y.Offset-b7/2 aM(function(cc)local cd,ce=cc-b5,self.Screen.
AbsoluteSize local cf=b2==1 and b1(b6+cd.X,self.MinSize.X,ce.X-ca-4)or b6 local
cg=b3==1 and b1(b7+cd.Y,b8,ce.Y-cb-4)or b7 if cf==self.Width and cg==self.Height
then return end self.Moved[self.Holder]=true I(self.Holder,'Position',i(ca+cf/2,
cb+cg/2))self:_applySize(cf,cg)self:_notePlace(self.Holder)end,function()self:
_savePlaces()if b4 then b4()end end)end function a1:_buildResize()local b2,b3=0,
false local b4=function()return(b2>0 or b3)and v.InactiveText or v.Outline end
local b5=aX(self.Root,'grip',12,b4,'Tab',{AnchorPoint=g(1,1),Position=h(1,-2,1,-
2),ZIndex=15})local b6=function(b6,b7,b8,b9,ca,cb)local cc=al('TextButton',{Name
=b6,AnchorPoint=b9,Position=b7,Size=b8,ZIndex=16},self.Root)aR(cc,function()b2+=
1 b5.Update()end,function()b2-=1 b5.Update()end)cc.MouseButton1Down:Connect(
function()b3,self.Resizing=true,true b5.Update()self:_beginResize(ca,cb,function
()b3,self.Resizing=false,false b5.Update()end)end)table.insert(self.
ResizeHandles,cc)end b6('ResizeRight',h(1,3,0,12),h(0,6,1,-30),g(1,0),1,0)b6(
'ResizeBottom',h(0,12,1,3),h(1,-30,0,6),g(0,1),0,1)b6('ResizeCorner',h(1,3,1,3),
i(18,18),g(1,1),1,1)end function a1:IsDragging()return R>0 end function a1:
SetShadows(b2)self.ShadowsOff=not b2 for b3,b4 in aw do b3.Parent=b2 and b4 or
nil end end function a1:SetInstant(b2)S=b2==true end function a1:_makeDraggable(
b2,b3,b4)b2.InputBegan:Connect(function(b5)if not aH(b5)then return end local b6
,b7=aJ(),b3.Position if b4 and not b4(b6)then return end aM(function(b8)local b9
=b8-b6 if b9.Magnitude<1 and not self.Moved[b3]then return end self.Moved[b3]=
true local ca=self:_clamped(b3,b7.X.Offset+b9.X,b7.Y.Offset+b9.Y)self:
_notePlace(b3,ca)J(b3,'Position',ca,not S,'Follow')end,function()if self.Moved[
b3]then self:_savePlaces()end end)end)end function a1:_overControl(b2)if self.
Search.Open then return true end if self.OpenDropdown and aL(self.OpenDropdown.
Panel,b2)then return true end if self.ActivePopup and aL(self.ActivePopup.Frame,
b2)then return true end if self.ShownPanel and aL(self.ShownPanel.Frame,b2)then
return true end if aL(self.SearchButton,b2)then return true end for b3,b4 in
self.ResizeHandles do if aL(b4,b2)then return true end end for b3,b4 in self.
Tabs do if aL(b4.Button,b2)then return true end end if self.CurrentTab then for
b3,b4 in self.CurrentTab.Columns do if aL(b4.Scroll,b2)then for b5,b6 in b4.
Sections do if aL(b6.Root,b2)then return true end end end end end return false
end function a1:_popupFrame(b2,b3)local b4=al('Frame',{Size=i(b2,b3),Visible=
false,Active=true},self.Popups)local b5=al('TextButton',{Bg='Background',Size=h(
1,0,1,0),Radius=n.PopupRadius,Border='Outline'},b4)ay(b5,'Large')local b6={}self
:_makeDraggable(b5,b4,function(b7)for b8,b9 in b6 do if aL(b9,b7,6)then return
false end end return true end)return b4,b5,b6 end function a1:_buildKeybindMenu(
)local b2,b3,b4=n.Pad,n.Gap,n.InputH local b5=202 local b6=b5-b2*2 local b7=(b6-
b3)/2 local b8,b9,ca=self:_popupFrame(b5,b2*2+b4*2+b3)local cb={Frame=b8,Fader=
aV(b8,b9,16),Target=nil}local cc=al('Frame',{Bg='Accent',Size=i(b7-2,b4-2),
Position=i(b2+b7+b3+1,b2+1),Radius=n.Radius,Border='Outline'},b9)au(cc)local cd=
al('TextButton',{Position=i(b2,b2),Size=i(b7,b4),ZIndex=2},b9)ao(cd,b7,{Text=
'On Toggle',RowH=b4})local ce=al('TextButton',{Position=i(b2+b7+b3,b2),Size=i(b7
,b4),ZIndex=2},b9)ao(ce,b7,{Text='On Hold',RowH=b4})local cf=al('TextButton',{
Position=i(b2+1,b2+b4+b3+1),Size=i(b6-2,b4-2),Radius=n.Radius,Border='Outline',
BackgroundTransparency=0},b9)a0(cf,'Element')au(cf)table.insert(ca,cd)table.
insert(ca,ce)table.insert(ca,cf)local cg=k(b6/2)aX(cf,'reset',14,'Text',
'Element',{Position=i(cg-32,5)})an(cf,{Text='Reset',X=cg-12,RowH=b4-2,W=50})
function cb.Paint(ch)local ci=cb.Target if not ci then return end local cj=ci.
Mode=='Hold'and b2+b7+b3 or b2 J(cc,'Position',i(cj+1,b2+1),ch,'Knob')end cd.
MouseButton1Click:Connect(function()if cb.Target then cb.Target.Mode='Toggle'cb.
Paint(true)aE(cb.Target,cb.Target.Key,cb.Target.Mode)end end)ce.
MouseButton1Click:Connect(function()if cb.Target then cb.Target.Mode='Hold'cb.
Paint(true)aE(cb.Target,cb.Target.Key,cb.Target.Mode)end end)cf.
MouseButton1Click:Connect(function()local ch=cb.Target if ch and not(ch.MirrorOf
or ch).KeepsKey then ch:Set(nil)end self:ClosePopup()end)self.KeybindMenu=cb end
function a1:_buildPicker()local b2,b3=n.Pad,n.Gap local b4=216 local b5,b6,b7=b4
-b2*3-12,168,12 local b8=b2+b6+b2 local b9=b8+b7+b2 local ca=b9+n.Row+b3 local
cb,cc,cd=self:_popupFrame(b4,ca+n.InputH+b2)local ce={Frame=cb,Fader=aV(cb,cc,16
),Target=nil,H=0,S=0,V=1,Alpha=0,Dragging=false}local cf=al('Frame',{
BackgroundTransparency=0,Position=i(b2+1,b2+1),Size=i(b5-2,b6-2),Radius=n.Radius
,Border='Outline'},cc)local cg=al('Frame',{BackgroundTransparency=0,
BackgroundColor3=Color3.new(1,1,1),Size=h(1,0,1,0),Radius=n.Radius},cf)al(
'UIGradient',{Transparency=NumberSequence.new(0,1)},cg)local ch=al('Frame',{
BackgroundTransparency=0,BackgroundColor3=Color3.new(0,0,0),Size=h(1,0,1,0),
Radius=n.Radius},cf)al('UIGradient',{Rotation=90,Transparency=NumberSequence.
new(1,0)},ch)local ci=function(ci)local cj=n.PickerKnob local ck=al('Frame',{
Name='Knob',BackgroundTransparency=0,AnchorPoint=g(0.5,0.5),Size=i(cj,cj),Radius
=m,ZIndex=3},ci)local cl=al('UIStroke',{Thickness=2},ck)ae(cl,'Color','Text')ay(
ck,'PickerKnob')return ck end local cj=ci(cf)ce.SVKnob=cj local ck=(n.PickerKnob
+4)/2-1 local cl=function(cl)return l(ck-ck*2*cl)end local cm=function(cm,cn,co)
return aG((cm-cn-ck)/(co-ck*2))end local cn=al('Frame',{BackgroundTransparency=0
,BackgroundColor3=Color3.new(1,1,1),Position=i(b2*2+b5+1,b2+1),Size=i(b7-2,b6-2)
,Radius=n.Radius,Border='Outline'},cc)local co={}for cp=0,6 do table.insert(co,
ColorSequenceKeypoint.new(cp/6,Color3.fromHSV((cp/6)%1,1,1)))end al('UIGradient'
,{Rotation=90,Color=ColorSequence.new(co)},cn)local cp=ci(cn)local cq=al('Frame'
,{Bg='Background',Position=i(b2+1,b8+1),Size=i(b4-b2*2-2,b7-2),Radius=n.Radius,
Border='Outline'},cc)local cr=al('CanvasGroup',{Name='AlphaClip',
BackgroundTransparency=0,BackgroundColor3=Color3.new(1,1,1),Size=h(1,0,1,0),
Radius=n.Radius},cq)for cs=0,48 do for ct=0,2 do if(cs+ct)%2==1 then al('Frame',
{BackgroundTransparency=0,BackgroundColor3=j(190,190,190),Position=i(cs*4,ct*4),
Size=i(4,4)},cr)end end end local cs=al('Frame',{BackgroundTransparency=0,Size=
h(1,0,1,0)},cr)al('UIGradient',{Transparency=NumberSequence.new(0,1)},cs)local
ct=ci(cq)an(cc,{Text='Animations',X=b2,Y=b9})local cu=al('Frame',{Position=i(b2,
ca),Size=i(b4-b2*2,n.InputH)},cc)for cv,cw in{cf,cn,cq,cu}do table.insert(cd,cw)
end local cv=function()local cv=Color3.fromHSV(ce.H,ce.S,ce.V)local cw=Color3.
fromHSV(ce.H,1,1)cf.BackgroundColor3=cw cj.BackgroundColor3=cv cj.Position=h(ce.
S,cl(ce.S),1-ce.V,cl(1-ce.V))cp.Position=h(0.5,0,ce.H,cl(ce.H))cp.
BackgroundColor3=cw cs.BackgroundColor3=cv ct.Position=h(ce.Alpha,cl(ce.Alpha),
0.5,0)ct.BackgroundColor3=cv end local cw=function()cv()if ce.Target then ce.
Target:Set(Color3.fromHSV(ce.H,ce.S,ce.V),ce.Alpha)end end function ce.Sync()
local cx=ce.Target if not cx then return end local cy,cz,cA=cx.Value:ToHSV()if
cz>0 and cA>0 then ce.H=cy end ce.S,ce.V,ce.Alpha=cz,cA,cx.Alpha or 0 cv()if ce.
Animation then ce.Animation:Set(cx.Animation or'None',true)end end local cx=
function(cx,cy,cz)local cA=al('TextButton',{Position=i(-6,-6),Size=h(1,12,1,12),
ZIndex=5},cx)cA.InputBegan:Connect(function(cB)if not aH(cB)then return end ce.
Dragging=true cz(aJ())aM(cz,function()ce.Dragging=false end)end)end cx(cf,cj,
function(cy)ce.S=cm(cy.X,cf.AbsolutePosition.X,cf.AbsoluteSize.X)ce.V=1-cm(cy.Y,
cf.AbsolutePosition.Y,cf.AbsoluteSize.Y)cw()end)cx(cn,cp,function(cy)ce.H=math.
min(cm(cy.Y,cn.AbsolutePosition.Y,cn.AbsoluteSize.Y),0.9999)cw()end)cx(cq,ct,
function(cy)ce.Alpha=cm(cy.X,cq.AbsolutePosition.X,cq.AbsoluteSize.X)cw()end)
self.Picker=ce ce.Animation=bB(self,cu,{Options={'None','Rainbow','Pulse'},
Default='None',MaxRows=3,Callback=function(cy)local cz=ce.Target if not cz then
return end cz.Animation=cy local cA=cz.MirrorOf or cz.Mirror if cA then cA.
Animation=cy end end})ce.OnClose=function()ce.Animation:Toggle(false)end end
local b2=function(b2,b3,b4)local b5=string.lower(b2)local b6,b7=string.find(b5,
b3,1,true)if b4 and not b6 then return nil end if b6 then local b8=b6==1 or
string.find(string.sub(b5,b6-1,b6-1),'[%s%p]')~=nil local b9=(b5==b3 and 1000)or
(b6==1 and 800)or(b8 and 600)or(400-b6)return b9,{{b6,b7}}end local b8,b9,ca,cb=
{},100,1,-2 for cc=1,#b3 do local cd=string.find(b5,string.sub(b3,cc,cc),ca,true
)if not cd then return nil end local ce=cd==1 or string.find(string.sub(b5,cd-1,
cd-1),'[%s%p]')~=nil b9+=(cd==cb+1 and 12 or 0)+(ce and 10 or 0)-math.min(cd-ca,
6)local cf=b8[#b8]if cf and cf[2]==cd-1 then cf[2]=cd else table.insert(b8,{cd,
cd})end cb,ca=cd,cd+1 end return b9,b8 end function a1:_buildSearch()local b3,b4
,b5=420,340,n.Pad local b6=48 local b7=40 local b8=al('Frame',{Name='SearchHost'
,Size=h(1,0,1,0),Visible=false,ZIndex=20},self.Root)local b9=al('TextButton',{
BackgroundTransparency=0.45,BackgroundColor3=Color3.new(0,0,0),Size=h(1,0,1,0),
Radius=n.WindowRadius},b8)local ca=al('TextButton',{Bg='Background',Position=
self:_modalPosition(0),Size=i(b3,b4),Radius=n.WindowRadius,Border='Outline'},b9)
an(ca,{Text='Search',TextSize=14,Weight=Enum.FontWeight.SemiBold,X=b5*2,Y=b5+2,
RowH=20,W=200})local cb=an(ca,{Fg='InactiveText',TextSize=11,X=b3-b5*2-120,Y=b5+
2,RowH=20,W=120})local cc=cb.Position.Y.Offset cb:GetPropertyChangedSignal
'TextBounds':Connect(function()cb.Position=i(b3-b5*2-math.ceil(cb.TextBounds.X),
cc)end)local cd=al('Frame',{Bg='Inline',Position=i(b5*2+1,43),Size=i(b3-b5*4-2,
34),Radius=n.PillRadius,Border='Outline'},ca)aX(cd,'search',14,'InactiveText',
'Inline',{Position=i(10,10)})local ce=at(cd,{Position=i(34,0),Size=h(1,-44,1,0),
RowH=34,TextSize=13,Placeholder='Type to search...'})local cf=ce.Box local cg=b4
-88-b5-24 local ch=al('ScrollingFrame',{Position=i(b5*2,88),Size=i(b3-b5*4+6,cg)
,CanvasSize=i(0,0),ScrollBarThickness=2,ScrollBarImageTransparency=0},ca)ae(ch,
'ScrollBarImageColor3','Accent')an(ca,{Fg='InactiveText',Text=
'\u{2191} \u{2193}  choose      Enter  open      Esc  close',TextSize=11,X=b5*2,
Y=b4-b5-18,RowH=16,W=b3-b5*4})local ci=ao(ca,b3,{Fg='InactiveText',Text=
'Find any tab, section or setting',Y=160})local cj={Overlay=b9,Modal=ca,Fader=
aV(b8,b9,0),Open=false,Rows={},Dirty=false,Box=cf,Input=ce,Order={},Selected=1,
CountLabel=cb}local ck=function(ck)self:CloseSearch()if ck.Page then self:
SelectTab(ck)return end local cl=ck.Section and ck.Section.IsPanel and ck.
Section or nil local cm=ck if cl then ck=cl.OwnerItem end local cn=ck.Section or
ck self:SelectTab(cn.Tab)if ck.Section and cn.Collapsed then cn:SetCollapsed(
false)end cn.Column:ScrollTo(cn.Y+(ck.Section and cn.HeaderH+ck.Y or 0)-40)if cl
then self:OpenSettings(cl)end local co=cm.Frame or cm.Card if co then local cp=
al('Frame',{Name='SearchFlash',Bg='Accent',BackgroundTransparency=0.7,Position=
i(-6,-3),Size=h(1,12,1,6),Radius=n.Radius,ZIndex=0},co)task.delay(0.2,function()
H(cp,'BackgroundTransparency',1,'Soft',{Done=function()cp:Destroy()end})end)end
end local cl,cm,cn={},0,false local co local cp=function(cp)if cp==''then return
0 end cp=ag(cp)local cq=cl[cp]if not cq then cq={Label=al('TextLabel',{Text=cp,
TextSize=13,TextTransparency=1,Position=i(0,b4+40),Size=i(10,18)},ca)}cq.Width=
cq.Label.TextBounds.X cl[cp],cm=cq,cm+1 cq.Label:GetPropertyChangedSignal
'TextBounds':Connect(function()local cr=cq.Label.TextBounds.X if cr==cq.Width
then return end cq.Width=cr if not cn then cn=true task.defer(co)end end)end
return l(cq.Width)end local cq=function()for cq,cr in cl do cr.Label:Destroy()
end table.clear(cl)cm=0 end local cr=function(cr,cs,ct)cr.MarkName,cr.MarkRanges
=cs,ct local cu=not cr.Revealed for cv,cw in cr.Marks do cw:Destroy()end cr.
Marks={}local cv=b3-b5*4-14-90 for cw,cx in ct do local cy,cz=cp(string.sub(cs,1
,cx[1]-1)),cp(string.sub(cs,1,cx[2]))if cy<cv then table.insert(cr.Marks,al(
'Frame',{Bg='Accent',BackgroundTransparency=cu and 1 or 0.72,Position=i(13+cy,5)
,Size=i(math.min(cz,cv)-cy+2,18),Radius=n.SmallRadius,ZIndex=1},cr.Frame))end
end end function co()cn=false for cs,ct in cj.Rows do if not ct.Retired and ct.
MarkName then cr(ct,ct.MarkName,ct.MarkRanges)end end end local cs=function(cs)
for ct,cu in cj.Rows do local cv=cu.Index==cj.Selected J(cu.Frame,
'BackgroundTransparency',cv and 0.35 or 1,cs,'Fast')end end local ct=function(ct
,cu)local cv=#cj.Order if cv==0 then return end cj.Selected=math.clamp(ct,1,cv)
cs(true)if cu then local cw=(cj.Selected-1)*b6 local cx=ch.CanvasPosition.Y if
cw<cx then H(ch,'CanvasPosition',g(0,cw),'Smooth')elseif cw+b6>cx+cg then H(ch,
'CanvasPosition',g(0,cw+b6-cg),'Smooth')end end end cj.Select=ct local cu=
function(cu)local cv=self.FlagOwners[cu]if not cv then return''end if cu.Kind==
'Toggle'then return cv.Value and'On'or'Off'end if cu.Kind=='Option'then return
cv:IsSelected(cu.Option)and'On'or'Off'end if cv.Display then return cv.Display()
end if cu.Kind=='Colorpicker'then return'#'..cv.Value:ToHex()end if cu.Kind==
'Keybind'then return a7(cv.Key)end if cu.Kind=='Textbox'then return cv.Value end
return''end local cv=function(cv,cw,cx)local cy=al('TextButton',{Bg=
'HoveredElement',BackgroundTransparency=1,Position=i(10,cx),Size=i(b3-b5*4,44),
Radius=n.Radius},ch)_[cy]=true local cz={Frame=cy,Y=cx,Retired=false,Marks={},
Entry=cv}cz.Bar=al('Frame',{Bg='Accent',BackgroundTransparency=1,Position=i(4,8)
,Size=i(3,28),Radius=n.SmallRadius},cy)cz.Name=an(cy,{Text=cw.Name,TextSize=13,X
=14,Y=5,RowH=18,TextTransparency=1,Right=96,Truncate=Enum.TextTruncate.AtEnd,
ZIndex=2})cz.Sub=an(cy,{Fg='InactiveText',Text=cw.Sub,TextSize=11,X=14,Y=22,RowH
=16,TextTransparency=1,Right=10,Truncate=Enum.TextTruncate.AtEnd,ZIndex=2})cz.
Value=an(cy,{Fg='InactiveText',TextSize=11,X=b3-b5*4-90,Y=6,RowH=16,W=80,
TextTransparency=1,Truncate=Enum.TextTruncate.AtEnd,ZIndex=2})aR(cy,function()if
cz.Index then ct(cz.Index)end end,function()end)cy.MouseButton1Click:Connect(
function()ck(cv)end)return cz end local cw=function()if cm>300 then cq()end
local cw=cf.Text local cx={}for cy in string.gmatch(string.lower(cw),'%S+')do
table.insert(cx,cy)end local cy,cz={},0 if#cx>0 then local cA={}local cB=
function()local cB={}for cC,cD in self.Tabs do table.insert(cB,cD.Name)end for
cC,cD in self.Sections do table.insert(cB,cD.Name)end for cC,cD in self.Index do
if cD.Name then table.insert(cB,cD.Name)end end return cB end local cC=cB()for
cD,cE in cx do for cF,cG in cC do if string.find(string.lower(cG),cE,1,true)then
cA[cE]=true break end end end local cD=0 local cE=function(cE,cF,cG,cH,cI)cD+=1
if not cF then return end local cJ,cK,cL=0,{}for cM,cN in cx do local cO,cP=b2(
cF,cN,cA[cN])if cO then cJ+=cO for cQ,cR in cP do table.insert(cK,cR)end else cL
=cL or table.concat(cG,' ')local cQ=b2(cL,cN,true)if not cQ then return end cJ+=
cQ*0.3 end end table.insert(cy,{Entry=cE,Name=cF,Parts=cG,Kind=cH,Score=cJ+cI,
Ranges=cK,Position=cD})end local cF=function(...)local cF={}for cG,cH in{...}do
if cH and cH~=''then table.insert(cF,cH)end end return cF end local cG=function(
cG,cH)if#cG==0 then return cH end return table.concat(cG,' / ')..'  \u{b7}  '..
cH end for cH,cI in self.Tabs do local cJ=cF(cI.Category)cE(cI,cI.Name,cJ,'Tab',
40)end for cH,cI in self.Sections do local cJ=cF(cI.Tab.Category,cI.Tab.Name)cE(
cI,cI.Name,cJ,'Section',20)end for cH,cI in self.Index do if cI.Visible~=false
then local cJ=cF(cI.Section.Tab.Category,cI.Section.Tab.Name,cI.Section.Name,cI.
Group)cE(cI,cI.Name,cJ,cI.Kind,0)end end table.sort(cy,function(cH,cI)if cH.
Score~=cI.Score then return cH.Score>cI.Score end return cH.Position<cI.Position
end)cz=#cy while#cy>b7 do table.remove(cy)end for cH,cI in cy do cI.Sub=cG(cI.
Parts,cI.Kind)end end local cA={}for cB,cC in cy do cA[cC.Entry]=true end for cB
,cC in cj.Rows do if not cA[cB]then cj.Rows[cB]=nil cC.Retired=true cC.Frame:
Destroy()end end local cB=0 cj.Order={}for cC,cD in cy do local cE,cF=cD.Entry,(
cC-1)*b6 table.insert(cj.Order,{cE,cD.Name,cD.Sub})local cG=cj.Rows[cE]if cG
then cG.Y=cF H(cG.Frame,'Position',i(0,cF),'Smooth')else cG=cv(cE,cD,cF)cj.Rows[
cE]=cG cB+=1 task.delay(math.min(cB,8)*0.025,function()if cG.Retired then return
end H(cG.Frame,'Position',i(0,cG.Y),'Smooth')H(cG.Bar,'BackgroundTransparency',0
,'Smooth')H(cG.Name,'TextTransparency',0,'Smooth')H(cG.Sub,'TextTransparency',0,
'Smooth')H(cG.Value,'TextTransparency',0,'Smooth')cG.Revealed=true for cH,cI in
cG.Marks do H(cI,'BackgroundTransparency',0.72,'Smooth')end end)end cG.Index=cC
ai(cG.Value,cu(cE))cr(cG,cD.Name,cD.Ranges)end ch.CanvasSize=i(0,#cy*b6)cj.
Selected=1 if ch.CanvasPosition.Y>0 then H(ch,'CanvasPosition',g(0,0),'Smooth')
end cs(false)if#cx==0 then ai(cb,'')elseif cz>#cy then ai(cb,('%d of %d results'
):format(#cy,cz))else ai(cb,cz==1 and'1 result'or cz..' results')end ai(ci,#cx==
0 and'Find any tab, section or setting'or'No results')ci.Visible=#cy==0 end
function cj.Choose()if cj.Dirty then cj.Dirty=false cw()end local cx=cj.Order[cj
.Selected]if cx then ck(cx[1])end end cf:GetPropertyChangedSignal'Text':Connect(
function()cj.Dirty=true end)cf.FocusLost:Connect(function(cx)if not cj.Open or
aq(cf)then return end if c:IsKeyDown(Enum.KeyCode.Escape)then self:CloseSearch()
elseif cx then cj.Choose()end end)b9.MouseButton1Click:Connect(function()self:
CloseSearch()end)cj.Sync=cw self.Search=cj end function a1:OpenSearch()local b3=
self.Search if b3.Open or self.ActiveDialog then return end b3.Open=true self:
CloseFloating()b3.Modal.Position=self:_modalPosition(10)J(b3.Modal,'Position',
self:_modalPosition(0),not S,'Smooth')b3.Fader:Show()b3.Box:CaptureFocus()local
b4=b3.Box.Text if b4==''then b3.Input.TypePlaceholder()else b3.Box.
CursorPosition=#b4+1 b3.Box.SelectionStart=1 b3.Dirty=true end end function a1:
CloseSearch()local b3=self.Search if not b3.Open then return end b3.Open=false
b3.Box:ReleaseFocus()J(b3.Modal,'Position',self:_modalPosition(7),not S,'Fast')
b3.Fader:Hide()end function a1:SetVisible(b3)if self.Visible==b3 then return end
self.Visible=b3 self:CloseFloating()self:_hideTip()if not b3 then self:
CloseSearch()end self.ModalButton.Visible=b3 if b3 then self.Fader:Show()else
self.Fader:Hide()end end function a1:SetLogo(b3,b4)self.Logo,self.TintLogo=b3,b4
==true for b5,b6 in self.LogoSpots do local b7=b6.Icon b6.Icon=a_(self,b6.Parent
,b6.Size,b6.Position)b7.Root:Destroy()end end function a1:SetUnlockMouse(b3)self
.UnlockMouse=b3==true self.ModalButton.Modal=self.UnlockMouse if self.
UnlockMouseToggle then self.UnlockMouseToggle:Set(self.UnlockMouse,true)end end
function a1:Toggle()self:SetVisible(not self.Visible)end local b3={}local b4,b5=
'Blossom','Blossom'local b6=function(b6)return b5..'/'..b6..'.json'end local b7=
function(b7)return b4..'/'..b7 end local b8=function(b8)if typeof(isfolder)~=
'function'or typeof(makefolder)~='function'then return end local b9 for ca in
string.gmatch(b8,'[^/]+')do b9=b9 and b9..'/'..ca or ca if not isfolder(b9)then
makefolder(b9)end end end local b9=function(b9)local ca=b9.Value if b9.Swatch
then ca={Color=b9.Value:ToHex(),Alpha=b9.Alpha,Animation=if b9.Animation~='None'
then b9.Animation else nil}elseif b9.Chip~=nil then ca={Key=b9.Key and b9.Key.
Name or false,Mode=b9.Mode}elseif b9.Multi then local cb={}for cc,cd in b9.Value
do if cd then table.insert(cb,cc)end end ca=cb end return ca end local ca=
function(ca,cb)pcall(function()if ca.Swatch then ca.Animation=if cb.Animation==
'Rainbow'or cb.Animation=='Pulse'then cb.Animation else'None'ca:Set(Color3.
fromHex(cb.Color),cb.Alpha)elseif ca.Chip~=nil then if ca.KeepsKey and not(cb.
Key and not string.find(cb.Key,'MouseButton',1,true))then return end ca.Mode=cb.
Mode or ca.Mode local cc if cb.Key then cc=string.find(cb.Key,'MouseButton',1,
true)and Enum.UserInputType[cb.Key]or Enum.KeyCode[cb.Key]end ca:Set(cc)else ca:
Set(cb)end end)end local cb=function(cb,cc,cd)for ce=1,2 do for cf,cg in cc do
local ch=cb[cf]if ch then if(ch.Early==true)==(ce==1)then ca(ch,cg)end elseif ce
==2 then cd[cf]=cg end end end end function a1:_serialize()local cc={}for cd,ce
in self.UnclaimedValues do cc[cd]=ce end for cd,ce in self.Flags do local cf=b9(
ce)if cf~=nil then cc[cd]=cf end end return e:JSONEncode(cc)end function a1:
_deserialize(cc)local cd,ce=pcall(e.JSONDecode,e,cc)if not cd or type(ce)~=
'table'then return false end cb(self.Flags,ce,self.UnclaimedValues)return true
end function a1:GetFlag(cc)return self.Flags[cc]end function a1:OnFlag(cc,cd,ce)
local cf=self.Flags[cc]if cf and cf.OnChanged then return cf:OnChanged(cd,ce)end
self.PendingFlags=self.PendingFlags or{}local cg=self.PendingFlags[cc]if not cg
then cg={}self.PendingFlags[cc]=cg end return aC(cg,cd,ce)end function a1:
ListConfigs()local cc={}if typeof(listfiles)=='function'and typeof(isfolder)==
'function'and isfolder(b5)then local cd=b5==b4 for ce,cf in listfiles(b5)do
local cg=string.match(cf,'([^/\\]+)%.json$')if cg and not(cd and(cg==
'favourites'or cg=='plugins'or cg=='layout'))then table.insert(cc,cg)end end
else for cd in b3 do table.insert(cc,cd)end end table.sort(cc)return cc end
local cc=function(cc,cd)if typeof(writefile)=='function'then b8(b5)writefile(b6(
cc),cd)else b3[cc]=cd end end function a1:SaveConfig(cd)cc(cd,self:_serialize())
end function a1:ReadConfig(cd)if typeof(readfile)=='function'and typeof(isfile)
=='function'and isfile(b6(cd))then return readfile(b6(cd))end return b3[cd]end
function a1:LoadConfig(cd)local ce=self:ReadConfig(cd)if ce then return self:
_deserialize(ce)end return false end function a1:DeleteConfig(cd)if typeof(
delfile)=='function'and typeof(isfile)=='function'and isfile(b6(cd))then
delfile(b6(cd))end b3[cd]=nil end local cd local ce=function()if typeof(readfile
)=='function'and typeof(isfile)=='function'then local ce=b7'autoload.txt'return
isfile(ce)and readfile(ce)or nil end return cd end local cf=function(cf)if
typeof(writefile)~='function'then cd=cf elseif cf then b8(b4)writefile(b7
'autoload.txt',cf)elseif typeof(delfile)=='function'and typeof(isfile)==
'function'and isfile(b7'autoload.txt')then delfile(b7'autoload.txt')end end
local cg={Path='Blossom/layout.json',Memory={}}function cg.read()local ch=cg.
Memory if typeof(readfile)=='function'and typeof(isfile)=='function'and isfile(
cg.Path)then local ci,cj=pcall(function()return e:JSONDecode(readfile(cg.Path))
end)ch=ci and type(cj)=='table'and cj or{}end local ci={}for cj,ck in ch do if
type(ck)=='table'and type(ck[1])=='number'and type(ck[2])=='number'then ci[cj]=
table.clone(ck)end end return ci end function cg.write(ch)if typeof(writefile)~=
'function'then cg.Memory=table.clone(ch)return end pcall(function()b8(b4)
writefile(cg.Path,e:JSONEncode(ch))end)end function a1:_notePlace(ch,ci)local cj
=self.PlaceNames[ch]if not cj then return end ci=ci or ch.Position local ck={ci.
X.Offset,ci.Y.Offset}if ch==self.Holder then ck[3],ck[4]=self.Width,self.Height
end self.Places[cj]=ck end function a1:_savePlaces()cg.write(self.Places)end
local ch={Path='Blossom/favourites.json',Memory={}}function ch.read()if typeof(
readfile)=='function'and typeof(isfile)=='function'then if not isfile(ch.Path)
then return{}end local ci,cj=pcall(function()return e:JSONDecode(readfile(ch.
Path))end)local ck={}if ci and type(cj)=='table'then for cl,cm in cj do if type(
cm)=='string'then table.insert(ck,cm)end end end return ck end return table.
clone(ch.Memory)end function ch.write(ci)if typeof(writefile)~='function'then ch
.Memory=table.clone(ci)return end b8(b4)writefile(ch.Path,e:JSONEncode(ci))end
local ci=function(ci)if type(ci)=='table'then return table.clone(ci)end return
ci end local cj=function(cj)if cj.Swatch then return{Value=cj.Value,Alpha=cj.
Alpha,Animation=cj.Animation}end if cj.Chip~=nil then return{Key=cj.Key,Mode=cj.
Mode}end return{Value=ci(cj.Value)}end local ck=function(ck,cl,cm)if ck.Swatch
then ck.Animation=cl.Animation ck:Set(cl.Value,cl.Alpha,cm)elseif ck.Chip~=nil
then ck.Mode=cl.Mode ck:Set(cl.Key)else ck:Set(ci(cl.Value),cm)end end local cl=
function(cl)local cm=cl.ResetTo if cl.Swatch then return{Color=cm.Value:ToHex(),
Alpha=cm.Alpha}end if cl.Chip~=nil then return{Key=cm.Key and cm.Key.Name or
false,Mode=cm.Mode}end if cl.Multi then local cn={}for co,cp in cm.Value do if
cp then table.insert(cn,co)end end return cn end return cm.Value end
local function cm(cn,co)if type(cn)~='table'or type(co)~='table'then return cn==
co end if#cn>0 or#co>0 then cn,co=table.clone(cn),table.clone(co)table.sort(cn,
function(cp,cq)return tostring(cp)<tostring(cq)end)table.sort(co,function(cp,cq)
return tostring(cp)<tostring(cq)end)end for cp,cq in cn do if not cm(cq,co[cp])
then return false end end for cp in co do if cn[cp]==nil then return false end
end return true end local cn='CT2:'local co=
[[ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_]]local cp=
function(cp)local cq=7 for cr=1,#cp do cq=(cq*131+string.byte(cp,cr))%16777213
end local cr=''for cs=1,4 do local ct=cq%64 cr..=string.sub(co,ct+1,ct+1)cq=math
.floor(cq/64)end return cr end local cq=function(cq)local cr={}for cs in cq do
local ct=cp(cs)if cr[ct]==nil then cr[ct]=cs else cr[ct]=false end end return cr
end local cr=function(cr,cs)if cr.Swatch then if cs.Animation then return`{cs.
Color}:{cs.Alpha or 0}:{cs.Animation}`end return if(cs.Alpha or 0)==0 then cs.
Color else`{cs.Color}:{cs.Alpha}`end if cr.Chip~=nil then return`{cs.Key or''}:{
cs.Mode or''}`end if type(cs)=='number'then return math.round(cs*10000)/10000
end return cs end local cs=function(cs,ct)if cs.Swatch then local cu,cv,cw=
string.match(ct,'^(%x+):?([^:]*):?(.*)$')return{Color=cu,Alpha=tonumber(cv)or 0,
Animation=cw}end if cs.Chip~=nil then local cu,cv=string.match(ct,
'^([^:]*):(.*)$')return{Key=cu~=''and cu or false,Mode=cv~=''and cv or nil}end
return ct end function a1:ExportConfig(ct)local cu=ct and self:ReadConfig(ct)or
self:_serialize()local cv,cw=pcall(e.JSONDecode,e,cu)if not cv or type(cw)~=
'table'then return nil end local cx=cq(self.Flags)local cy,cz,cA={},{},{}for cB,
cC in cw do if string.find(cB,'/Collapsed$')then continue end local cD=self.
Flags[cB]if not cD then continue end if cD.ThemeKey then local cE=self.
ThemeDropdown local cF=o[cE and cw[cE.Flag]or self.ThemeName]local cG=cF and cF[
cD.ThemeKey]if cG and(cC.Alpha or 0)==0 and not cC.Animation and cC.Color==cG:
ToHex()then continue end elseif cD.ResetTo then if cm(cC,cl(cD))then continue
end elseif type(cC)=='table'and next(cC)==nil then continue end local cE=cp(cB)
local cF=if cx[cE]==cB then cE else'='..cB if type(cC)=='boolean'and cF==cE then
table.insert(cC and cy or cz,cF)else cA[cF]=cr(cD,cC)end end table.sort(cy)table
.sort(cz)local cB=next(cA)and e:JSONEncode(cA)or''return`{cn}{table.concat(cy)}:{
table.concat(cz)}:{cB}`end local ct=function(ct,cu)local cv,cw,cx=string.match(
cu,'CT2:([%w%-_]*):([%w%-_]*):(.*)')if not cv or#cv%4~=0 or#cw%4~=0 then return
nil end local cy={}local cz=string.find(cx,'^%s*{')if cz then local cA=string.
match(cx,'^%s*(%b{})')if not cA then return nil end local cB,cC=pcall(e.
JSONDecode,e,cA)if not cB or type(cC)~='table'then return nil end cy=cC elseif
cx~=''and not string.find(cx,'^[%s`"\']')then return nil end local cA=cq(ct)
local cB={}local cC=cv~=''or cw~=''or next(cy)~=nil for cD in string.gmatch(cv,
'....')do if cA[cD]then cB[cA[cD] ]=true end end for cD in string.gmatch(cw,
'....')do if cA[cD]then cB[cA[cD] ]=false end end for cD,cE in cy do if string.
sub(cD,1,1)=='='then local cF=string.sub(cD,2)local cG=ct[cF]cB[cF]=if cG and
type(cE)=='string'then cs(cG,cE)else cE elseif cA[cD]then local cF=ct[cA[cD] ]
local cG,cH=pcall(cs,cF,cE)if cG then cB[cA[cD] ]=cH end end end if cC and next(
cB)==nil then return nil end return cB end function a1:ImportConfig(cu,cv)if
type(cv)~='string'then return nil end local cw,cx,cy if string.find(cv,cn,1,true
)then cw,cx=true,ct(self.Flags,cv)else local cz,cA=pcall(e.JSONDecode,e,cv)if
not cz or type(cA)~='table'then return nil end cw=cA.Format=='Changes'cy=true cx
=cA if cw then cx=cA.Values end end if type(cx)~='table'then return nil end
local cz=false for cA in cx do if self.Flags[cA]then cz=true break end end if
not cz and not(cw and next(cx)==nil)then return nil end cu=string.gsub(cu or'',
'[\\/:*?"<>|%.%c]','')cu=string.match(cu,'^%s*(.-)%s*$')if cu==''then cu=
'Imported'end local cA={}for cB,cC in self:ListConfigs()do cA[string.lower(cC)]=
true end local cB,cC=cu,1 while cA[string.lower(cB)]do cC+=1 cB=cu..' '..cC end
if cw then local cD=self.ThemeDropdown if cD and not cy then local cE=cx[cD.Flag
]or cD.ResetTo.Value self:ApplyTheme(cE,true)cD:Set(cE,true)for cF,cG in self.
Flags do if cG.ThemeKey then cG.Animation='None'end end end for cE,cF in self.
Flags do if cx[cE]~=nil or not cF.ResetTo or cF.ThemeKey or cF==cD then continue
end if cy and cF.Menu then continue end pcall(ck,cF,cF.ResetTo)end table.clear(
self.UnclaimedValues)end cb(self.Flags,cx,self.UnclaimedValues)self:SaveConfig(
cB)return cB end local cu={Toggle=true,Keybind=true,Colorpicker=true,Slider=true
,RangeSlider=true,Dropdown=true,PlayerDropdown=true,Chips=true,Button=true,
Textbox=true,Listbox=true,Segmented=true,Number=true,PlayerList=true}function a3
:_removeItem(cv)local cw=self.Window local cx=table.find(self.Items,cv)if cx
then table.remove(self.Items,cx)end cx=table.find(cw.Index,cv)if cx then table.
remove(cw.Index,cx)end cw.FlagOwners[cv],cw.MenuOwners[cv]=nil,nil cv.Frame:
Destroy()self:Layout(false)end function a3:_destroy()local cv,cw=self.Window,
self.Column local cx=table.find(cw.Sections,self)if cx then table.remove(cw.
Sections,cx)end cx=table.find(cv.Sections,self)if cx then table.remove(cv.
Sections,cx)end self.Root:Destroy()cw:Layout(true)end function a1:_track(cv,cw,
cx,cy)if not cu[cv]then return end local cz=cy.Item self.MenuOwners[cz]=cy cy.
MenuSpec={Method=cv,Section=cw,Options=cx}if type(cy.Set)~='function'then return
end cy.ResetTo=cj(cy)if cy.Color then cy.Color.ResetTo=cj(cy.Color)end if cy.
Keybind then cy.Keybind.ResetTo=cj(cy.Keybind)end function cy:Reset()ck(cy,cy.
ResetTo)if cy.Color then ck(cy.Color,cy.Color.ResetTo)end if cy.Keybind then ck(
cy.Keybind,cy.Keybind.ResetTo)end end local cA=cy.Flag if cA and self.
FavouritesOn and not self.FavMirrors[cA]and table.find(self.Favourites,cA)then
table.insert(self.FavQueue,cy)if#self.FavQueue==1 then task.defer(function()
local cB=self.FavQueue self.FavQueue={}if self.Screen.Parent==nil then return
end table.sort(cB,function(cC,cD)return table.find(self.Favourites,cC.Flag)<
table.find(self.Favourites,cD.Flag)end)for cC,cD in cB do local cE,cF=pcall(self
._mirror,self,cD)if not cE then warn('Blossom: could not restore favourite '..
tostring(cD.Flag)..': '..tostring(cF))end end end)end end end function a1:
_mirror(cv)local cw,cx=cv.MenuSpec,cv.Flag if not(cw and cx and self.
FavouritesOn)or self.FavMirrors[cx]then return end local cy=cw.Section local cz=
cy.Tab.Name..' / '..cy.Name local cA=self.FavTab if not cA then cA=self:Tab{Name
='Favourites',Icon='layout'}self.FavTab=cA end local cB=self.FavGroups[cz]if not
cB then local cC=#cA.Columns[1].Sections<=#cA.Columns[2].Sections and 1 or 2 cB=
{Section=cA:Section{Name=cz,Side=cC,NoSave=true},Count=0,Title=cz}self.FavGroups
[cz]=cB end local cC=false local cD local cE=function()if cC or not cD then
return end cC=true local cE,cF=pcall(function()ck(cD,cj(cv),true)end)cC=false if
not cE then warn('Blossom: favourite sync failed: '..tostring(cF))end end local
cF=function()if cC or not cD then return end cC=true local cF,cG=pcall(function(
)ck(cv,cj(cD))end)cC=false if not cF then warn(
'Blossom: favourite sync failed: '..tostring(cG))end end local cG=table.clone(cw
.Options)cG.NoSave,cG.Flag,cG.DependsOn,cG.DependsValue=true,nil,nil,nil cG.
Settings,cG.Color,cG.ColorCallback,cG.Keybind,cG.Callback=nil,nil,nil,nil,cF cG.
NoBind=true if type(cG.Options)=='table'then cG.Options=table.clone(cv.Options
or cG.Options)end if cw.Method=='Keybind'then cG.Callback=nil end local cH=cw.
Method=='PlayerDropdown'and'Dropdown'or cw.Method local cI=#self.ResizeJobs cD=
cB.Section[cH](cB.Section,cG)local cJ={}for cK=cI+1,#self.ResizeJobs do table.
insert(cJ,self.ResizeJobs[cK])end for cK=#self.Index,1,-1 do if self.Index[cK].
Section==cB.Section then table.remove(self.Index,cK)end end cB.Count+=1 cD.
MirrorOf=cv function cD:Reset()cv:Reset()end if cD.Chip~=nil then cD.
OnKeyChanged=cF end local cK={Set=rawget(cv,'Set'),Callback=cv.Callback,
OnKeyChanged=cv.OnKeyChanged,SetOptions=rawget(cv,'SetOptions')}cv.Set=function(
cL,...)local cM=cK.Set(cL,...)cE()return cM end cv.Callback=function(...)cE()if
cK.Callback then cK.Callback(...)end end if cv.Chip~=nil then cv.OnKeyChanged=
function()if cK.OnKeyChanged then cK.OnKeyChanged()end cE()end end if cK.
SetOptions and cD.SetOptions then cv.SetOptions=function(cL,cM)cK.SetOptions(cL,
cM)cD:SetOptions(table.clone(cM or{}))cE()end end cv.Mirror=cD self.FavMirrors[
cx]={Object=cv,Mirror=cD,Group=cB,Previous=cK,Jobs=cJ}cE()end function a1:
_unmirror(cv)local cw=self.FavMirrors[cv]if not cw then return end self.
FavMirrors[cv]=nil local cx,cy,cz,cA=cw.Object,cw.Mirror,cw.Group,cw.Previous cx
.Set,cx.Callback,cx.OnKeyChanged,cx.SetOptions=cA.Set,cA.Callback,cA.
OnKeyChanged,cA.SetOptions cx.Mirror=nil local cB=cy.Item if self.OpenDropdown==
cy then cy:Toggle(false)end local cC=self.ActivePopup if cC and cC.Anchor and cC
.Anchor:IsDescendantOf(cB.Frame)then self:ClosePopup()end if self.Listening==cy
then self.Listening=nil end for cD,cE in{self.Binds,self.Colors}do local cF=
table.find(cE,cy)if cF then table.remove(cE,cF)end end for cD,cE in cy.Pills or{
}do self.FlagOwners[cE.Entry]=nil end if typeof(cy.Panel)=='Instance'then cy.
Panel:Destroy()end for cD,cE in cw.Jobs do local cF=table.find(self.ResizeJobs,
cE)if cF then table.remove(self.ResizeJobs,cF)end end for cD=#(self.Lockers or{}
),1,-1 do if self.Lockers[cD].Item==cB then table.remove(self.Lockers,cD)end end
cz.Section:_removeItem(cB)cz.Count-=1 if cz.Count<=0 then cz.Section:_destroy()
self.FavGroups[cz.Title]=nil end end function a1:Favourite(cv,cw)if type(cv)==
'string'then cv=self.Flags[cv]end if type(cv)~='table'then return false end cv=
cv.MirrorOf or cv local cx=cv.Flag if not cx or not self.FavouritesOn or not cv.
MenuSpec or cv.MenuSpec.Method=='PlayerList'then return false end local cy=table
.find(self.Favourites,cx)if cw==nil then cw=cy==nil end if cw and not cy then
table.insert(self.Favourites,cx)self:_mirror(cv)ch.write(self.Favourites)elseif
not cw and cy then table.remove(self.Favourites,cy)self:_unmirror(cx)ch.write(
self.Favourites)end return cw==true end function a1:IsFavourite(cv)if type(cv)==
'string'then cv=self.Flags[cv]end cv=type(cv)=='table'and(cv.MirrorOf or cv)or
nil return cv~=nil and cv.Flag~=nil and table.find(self.Favourites,cv.Flag)~=nil
end function a1:_buildElementMenu()local cv,cw,cx=n.Pad,n.Gap,n.InputH local cy=
172 local cz=cy-cv*2 local cA,cB,cC=self:_popupFrame(cy,cv*2+cx)local cD={Frame=
cA,Fader=aV(cA,cB,16),Target=nil,Rows={},Width=cy}local cE=function(cE,cF,cG,cH)
local cI=al('TextButton',{Size=i(cz-2,cx-2),Radius=n.Radius,Border='Outline',
BackgroundTransparency=0,Visible=false},cB)a0(cI,'Element')au(cI)table.insert(cC
,cI)aX(cI,cF,14,'Text','Element',{Position=i(8,5)})local cJ=an(cI,{Text=cG,X=28,
RowH=cx-2,Right=6,Truncate=Enum.TextTruncate.AtEnd})cI.MouseButton1Click:
Connect(function()local cK=cD.Target self:ClosePopup()if cK then cH(cK)end end)
cD.Rows[cE]={Button=cI,Caption=cJ}end local cF=function(cF)return(cF.MirrorOf or
cF).Keybind end cE('Bind','key','Set Keybind',function(cG)local cH=cF(cG)self:
_Listen(cH)if cG.MirrorOf then self:Notify{Title='Keybind',Text=
'Press a key for '..(cH.Name or'it')..'. Escape clears it.'}end end)cE('Mode',
'gear','Mode: Toggle',function(cG)local cH=cF(cG)cH.Mode=cH.Mode=='Hold'and
'Toggle'or'Hold'aE(cH,cH.Key,cH.Mode)end)cE('Unbind','reset','Clear Keybind',
function(cG)cF(cG):Set(nil)end)cE('Reset','reset','Reset',function(cG)cG:Reset()
end)cE('Favourite','check','Favourite',function(cG)self:Favourite(cG)end)cE(
'Copy','file','Copy Flag',function(cG)local cH=cG.MirrorOf or cG if cH.Flag and
typeof(setclipboard)=='function'then setclipboard(cH.Flag)end end)self.
ElementMenu=cD end function a1:OpenElementMenu(cv,cw)local cx=self.ElementMenu
local cy=cv.MirrorOf or cv local cz={}local cA=cy.Keybind if cA then table.
insert(cz,'Bind')ai(cx.Rows.Bind.Caption,cA.Key and('Key: '..a7(cA.Key))or
'Set Keybind')if cA.Key then table.insert(cz,'Mode')table.insert(cz,'Unbind')ai(
cx.Rows.Mode.Caption,'Mode: '..cA.Mode)end end if cv.Reset then table.insert(cz,
'Reset')end if self.FavouritesOn and cy.Flag and cy.MenuSpec and cy.MenuSpec.
Method~='PlayerList'then table.insert(cz,'Favourite')end if cy.Flag and typeof(
setclipboard)=='function'then table.insert(cz,'Copy')end if#cz==0 then return
false end local cB,cC,cD=n.Pad,n.Gap,n.InputH cx.Target=cv for cE,cF in cx.Rows
do cF.Button.Visible=false end for cE,cF in cz do local cG=cx.Rows[cF]cG.Button.
Position=i(cB+1,cB+1+(cE-1)*(cD+cC))cG.Button.Visible=true end ai(cx.Rows.
Favourite.Caption,self:IsFavourite(cy)and'Unfavourite'or'Favourite')cx.Frame.
Size=i(cx.Width,cB*2+#cz*cD+(#cz-1)*cC)return self:_openPopup(cx,cv.Item.Frame,
cw+g(2,2))end function a1:_elementMenuAt(cv)if not self.Visible or self.
ActiveDialog or self.Search.Open or self.Listening or not self.CurrentTab then
return false end if self.ActivePopup and aL(self.ActivePopup.Frame,cv,6)then
return false end local cw=self.OpenDropdown if cw and aL(cw.Panel,cv)then return
false end local cx=self.ShownPanel local cy=cx and aL(cx.Frame,cv)local cz,cA=(
math.huge)for cB,cC in self.MenuOwners do local cD=cB.Frame if cB.Visible and
not cB.Locked and cD.Parent and aL(cD,cv)and aP(cD)then local cE if cy then cE=
cD:IsDescendantOf(cx.Frame)else cE=cD:IsDescendantOf(self.CurrentTab.Page)and
not(cx and cD:IsDescendantOf(cx.Frame))local cF=cD.Parent while cE and cF and cF
~=self.CurrentTab.Page do if cF:IsA'ScrollingFrame'and not aL(cF,cv)then cE=
false end cF=cF.Parent end end if cE then local cF=cC.Chip or(cC.Keybind and cC.
Keybind.Chip)if cF and cF.Visible and aL(cF,cv)then return false end local cG=cD
.AbsoluteSize if cG.X*cG.Y<cz then cA,cz=cC,cG.X*cG.Y end end end end if not cA
then return false end if cw then cw:Toggle(false)end self:_hideTip()return self:
OpenElementMenu(cA,cv)end local cv='Blossom/Plugins'local cw='Plugins'local cx={
Path='Blossom/plugins.json',Memory={}}function cx.read()if typeof(readfile)==
'function'and typeof(isfile)=='function'then if not isfile(cx.Path)then return{}
end local cy,cz=pcall(function()return e:JSONDecode(readfile(cx.Path))end)local
cA={}if cy and type(cz)=='table'and type(cz.Disabled)=='table'then for cB,cC in
cz.Disabled do if type(cC)=='string'then cA[cC]=true end end end return cA end
return table.clone(cx.Memory)end function cx.write(cy)if typeof(writefile)~=
'function'then cx.Memory=table.clone(cy)return end local cz={}for cA in cy do
table.insert(cz,cA)end table.sort(cz)b8(b4)writefile(cx.Path,e:JSONEncode{
Disabled=cz})end local cy={Notify=true,Dialog=true,GetFlag=true,OnFlag=true,
SelectTab=true,SetVisible=true,SaveConfig=true,LoadConfig=true,ListConfigs=true}
local cz=function(cz)return string.match(cz,'([^/\\]+)%.luau?$')end function a1:
_scanPlugins()local cA,cB={},{}local cC=function(cC,cD)if cB[cC]then return end
cB[cC]=true local cE=self.PluginByName[cC]or{Name=cC,Loaded=false,Cleanup={}}cE.
Source,cE.Path=cD.Source,cD.Path self.PluginByName[cC]=cE table.insert(cA,cE)end
for cD,cE in self.PluginSources do if type(cD)=='string'then cC(cD,{Source=cE})
end end if self.PluginFolderOn and typeof(listfiles)=='function'and typeof(
isfolder)=='function'then if not isfolder(cv)and typeof(makefolder)=='function'
then pcall(b8,cv)end local cD,cE=pcall(listfiles,cv)if cD and type(cE)=='table'
then for cF,cG in cE do local cH=cz(cG)if cH then cC(cH,{Path=cG})end end end
end table.sort(cA,function(cD,cE)return string.lower(cD.Name)<string.lower(cE.
Name)end)for cD,cE in self.PluginByName do if not cB[cD]then self:UnloadPlugin(
cD)self.PluginByName[cD]=nil end end self.Plugins=cA end local cA=function(cA)
local cB=cA.Cleanup cA.Cleanup={}for cC=#cB,1,-1 do local cD=cB[cC]local cE,cF=
pcall(function()if type(cD)=='function'then cD()elseif type(cD)=='thread'then
task.cancel(cD)else cD:Disconnect()end end)if not cE then warn((
'Blossom: plugin %s cleanup failed: %s'):format(cA.Name,tostring(cF)))end end
end function a1:_pluginContext(cB)local cC=self local cD={Name=cB.Name,Path=cB.
Path}cD.Window=setmetatable({},{__index=function(cE,cF)if cF=='Flags'then return
cC.Flags end if cy[cF]then return function(cG,...)return cC[cF](cC,...)end end
return nil end,__newindex=function()error('Plugin.Window is read-only',2)end})
function cD:Tab(cE)if cB.Tab then warn((
'Blossom: plugin %s already has a tab; each plugin gets one'):format(cB.Name))
return cB.Tab end cE=table.clone(cE or{})cE.Name=cE.Name or cB.Name cE.Category=
cw local cF=cC.LastCategory local cG=cC:Tab(cE)cC.LastCategory=cF cG.Plugin=cB
cB.Tab=cG return cG end function cD:Connect(cE,cF)local cG=cE:Connect(cF)table.
insert(cB.Cleanup,cG)return cG end function cD:Spawn(cE,...)local cF=task.spawn(
cE,...)table.insert(cB.Cleanup,cF)return cF end function cD:OnUnload(cE)table.
insert(cB.Cleanup,cE)end function cD:IsLoaded()return cB.Loaded and cB.Context==
cD end return cD end function a1:_pluginStatus(cB)local cC=self.PluginRows and
self.PluginRows[cB.Name]if not cC then return end local cD if cB.Error then cD=
'Error: '..cB.Error elseif cB.Loaded then cD=cB.Tab and('Loaded, in the %s tab')
:format(cB.Tab.Name)or'Loaded, no tab'else cD='Off'end cC.Toggle:Set(cB.Loaded
or(cB.Error~=nil and not self.PluginsOff[cB.Name]),true)cC.Toggle:
SetDescription(cD)end function a1:LoadPlugin(cB)local cC=self.PluginByName[cB]if
not cC then return false,'no plugin named '..tostring(cB)end if cC.Loaded then
return true end local cD,cE if type(cC.Source)=='function'then cD=cC.Source else
local cF=cC.Source if cC.Path then local cG,cH=pcall(readfile,cC.Path)if cG then
cF=cH else cE=tostring(cH)end end if cF and not cE then if typeof(loadstring)~=
'function'then cE='this executor has no loadstring'else cD,cE=loadstring(cF,'='
..cB)end end end if cD then local cF=self:_pluginContext(cC)cC.Loaded,cC.Context
,cC.Error=true,cF,nil local cG,cH=#self.ResizeJobs,#self.Connections local cI,cJ
=pcall(cD,cF)if cI and type(cJ)=='function'then cI,cJ=pcall(cJ,cF)end cC.
ResizeJobs=table.move(self.ResizeJobs,cG+1,#self.ResizeJobs,1,{})cC.Connections=
table.move(self.Connections,cH+1,#self.Connections,1,{})if cI then for cK,cL in
self.Flags do local cM=self.UnclaimedValues[cK]if cM~=nil and cC.Tab and self:
_ownedByTab(cL,cC.Tab)then self.UnclaimedValues[cK]=nil ca(cL,cM)end end self:
_pluginStatus(cC)return true end cE=cJ self:UnloadPlugin(cB)end cC.Error=
tostring(cE)warn(('Blossom: plugin %s failed: %s'):format(cB,cC.Error))self:
Notify{Text=('Plugin "%s" failed to load.'):format(cB),Icon='cube'}self:
_pluginStatus(cC)return false,cC.Error end function a1:UnloadPlugin(cB)local cC=
self.PluginByName[cB]if not cC or not cC.Loaded then return end cC.Loaded,cC.
Context=false,nil cA(cC)for cD,cE in cC.Connections or{}do pcall(function()cE:
Disconnect()end)local cF=table.find(self.Connections,cE)if cF then table.remove(
self.Connections,cF)end end for cD,cE in cC.ResizeJobs or{}do local cF=table.
find(self.ResizeJobs,cE)if cF then table.remove(self.ResizeJobs,cF)end end cC.
Connections,cC.ResizeJobs=nil,nil if cC.Tab then self:_removeTab(cC.Tab)cC.Tab=
nil end self:_pluginStatus(cC)end function a1:SetPluginEnabled(cB,cC)if not self
.PluginByName[cB]then return false end self.PluginsOff[cB]=(not cC)or nil cx.
write(self.PluginsOff)if cC then return self:LoadPlugin(cB)end self.PluginByName
[cB].Error=nil self:UnloadPlugin(cB)return true end function a1:ReloadPlugins()
for cB,cC in self.Plugins do self:UnloadPlugin(cC.Name)end self:_scanPlugins()
self:_syncPluginRows()for cB,cC in self.Plugins do cC.Error=nil if not self.
PluginsOff[cC.Name]then self:LoadPlugin(cC.Name)end end for cB,cC in self.
Plugins do self:_pluginStatus(cC)end end function a1:_ownedByTab(cB,cC)if type(
cB)~='table'then return false end local cD=cC.Page for cE,cF in{'Frame','Swatch'
,'Chip','Root','Scroll'}do local cG=rawget(cB,cF)if typeof(cG)=='Instance'then
if cG:IsDescendantOf(cD)then return true end for cH,cI in cC.Panels or{}do if cG
:IsDescendantOf(cI.Frame)then return true end end end end local cE=rawget(cB,
'Item')or rawget(cB,'Owner')return type(cE)=='table'and cE~=cB and self:
_ownedByTab(cE,cC)end function a1:_removeTab(cB)local cC=function(cC)return self
:_ownedByTab(cC,cB)end local cD=function(cD)if not cD then return end for cE=#cD
,1,-1 do if cC(cD[cE])then table.remove(cD,cE)end end end self:CloseFloating()if
self.Search and self.Search.Open then self:CloseSearch()end if self.Listening
and cC(self.Listening)then self.Listening=nil end for cE,cF in self.FavMirrors
do if cC(cF.Object)then self:_unmirror(cE)end end cD(self.FavQueue)for cE,cF in
self.Flags do if cC(cF)then local cG=b9(cF)if cG~=nil then self.UnclaimedValues[
cE]=cG end if cF.Listeners then for cH,cI in cF.Listeners do if cI.Connected
then self.PendingFlags=self.PendingFlags or{}self.PendingFlags[cE]=self.
PendingFlags[cE]or{}cI.List=self.PendingFlags[cE]table.insert(cI.List,cI)end end
end self.Flags[cE]=nil end end for cE,cF in table.clone(self.Binds)do if cC(cF)
and self.HotkeyEntries[cF]then self:SetHotkeyActive(cF,false)end end cD(self.
Binds)cD(self.Colors)cD(self.Index)cD(self.Dependents)cD(self.Lockers)cD(self.
Sections)cD(self.Columns)for cE,cF in{self.FlagOwners,self.MenuOwners}do for cG
in cF do if cC(cG)then cF[cG]=nil end end end local cE=table.find(self.Tabs,cB)
if cE then table.remove(self.Tabs,cE)end for cF,cG in self.CategoryList do local
cH=table.find(cG.Tabs,cB)if cH then table.remove(cG.Tabs,cH)if#cG.Tabs==0 then
cG.Label:Destroy()table.remove(self.CategoryList,table.find(self.CategoryList,cG
))if self.LastCategory==cG then self.LastCategory=self.CategoryList[#self.
CategoryList]end end break end end cE=table.find(self.RootTabs,cB)if cE then
table.remove(self.RootTabs,cE)end if self.CurrentTab==cB then self.CurrentTab=
nil local cF=self.Tabs[1]if cF then self:SelectTab(cF,true)else self.Indicator.
Visible=false end end cB.Button:Destroy()cB.Page:Destroy()for cF,cG in cB.Panels
or{}do ac(cG)ac(cG.Fader.Group)cG.Frame:Destroy()end self:Relayout()end function
a1:_syncPluginRows()local cB=self.PluginSection if not cB then return end self.
PluginRows=self.PluginRows or{}for cC,cD in self.PluginRows do if not self.
PluginByName[cC]then cB:_removeItem(cD.Toggle.Item)self.PluginRows[cC]=nil end
end for cC,cD in self.Plugins do if not self.PluginRows[cD.Name]then local cE=cD
.Name local cF=cB:Toggle{Name=cE,Default=not self.PluginsOff[cE],NoSave=true,
Description='Off',Callback=function(cF)self:SetPluginEnabled(cE,cF)end}self.
PluginRows[cE]={Toggle=cF}self:_pluginStatus(cD)end end local cC=self.
PluginEmpty and self.PluginEmpty.Item if cC and cC.Visible~=(#self.Plugins==0)
then bI(cC,#self.Plugins==0,true)end end function a1:_buildPluginSection(cB)
local cC=cB:Section{Name='Plugins',Icon='cube',Side=2}self.PluginSection=cC cC:
Button{Name='Reload Plugins',Callback=function()self:ReloadPlugins()end}self.
PluginEmpty=cC:Paragraph{Text='No plugins yet. Put .lua files in '..cv..
' and press Reload.'}self:_syncPluginRows()end function a1:BuildSettings(cB)
local cC local cD=ce()local cE,cF=cD~=nil,cD local cG local cH=cB:Section{Name=
'Profiles',Icon='cube',Side=1}cH:Label{Name='Configs'}local cI=cH:Listbox{Height
=177,Empty='No configs yet',Options=self:ListConfigs(),Callback=function(cI)cC=
cI end}local cJ=cH:Textbox{Placeholder='Config name',NoSave=true}local cK=
function()local cK=self:ListConfigs()cI:SetOptions(cK)cG:SetOptions(cK)end cH:
Button{Name='Create',Callback=function()local cL=cJ.Instance.Text if cL==''then
self:Notify{Text='Enter a config name first.'}return end if table.find(self:
ListConfigs(),cL)then self:Notify(('"%s" exists, use Overwrite.'):format(cL))
return end self:SaveConfig(cL)cK()self:Notify(('Created "%s".'):format(cL))end}
cH:Button{Name='Load',Callback=function()if cC and self:LoadConfig(cC)then self:
Notify(('Loaded "%s".'):format(cC))end end}cH:Button{Name='Delete',Callback=
function()if cC then self:DeleteConfig(cC)self:Notify(('Deleted "%s".'):format(
cC))cC=nil cI:Set(nil,true)cK()end end}cH:Button{Name='Overwrite',Callback=
function()if cC then self:SaveConfig(cC)self:Notify(('Overwrote "%s".'):format(
cC))end end}cH:Divider()local cL=cH:Textbox{Placeholder=
'Copy a config, press Import',NoSave=true}cH:Button{Name='Import',Callback=
function()local cM=cL.Instance.Text if cM==''and typeof(getclipboard)==
'function'then local cN,cO=pcall(getclipboard)if cN and type(cO)=='string'then
cM=cO end end local cN=self:ImportConfig(cJ.Instance.Text,cM)if not cN then self
:Notify{Text=cM==''and'Paste a config into the box first.'or
'That text is not a config for this menu.'}return end cL:Set('',true)cK()self:
Notify(('Imported "%s" and loaded it.'):format(cN))end}cH:Button{Name='Export',
Callback=function()local cM=self:ExportConfig(cC)if not cM then return end local
cN=cC and('"%s"'):format(cC)or'your current settings'if typeof(setclipboard)==
'function'and pcall(setclipboard,cM)then self:Notify((
'Copied %s to the clipboard.'):format(cN))else cL:Set(cM,true)self:Notify{Text=
'No clipboard here. Copy it from the box.'}end end}local cM=function()cf(cE and
cF or nil)end local cN=cB:Section{Name='Autoload',Icon='cube',Side=1}cN:Toggle{
Name='Load on start',Default=cE,NoSave=true,Callback=function(cO)cE=cO cM()end}
cG=cN:Dropdown{Name='Config',Options=self:ListConfigs(),Default=cD,Empty=
'No configs yet',NoSave=true,Callback=function(cO)cF=cO cM()end}local cO=cB:
Section{Name='Theming',Icon='cube',Side=2}local cP=cO:Dropdown{Name='Theme',
Options=p,Default=self.ThemeName,MaxRows=11,Callback=function(cP)if cP~=self.
ThemeName then self:ApplyTheme(cP)end end}cP.Early,cP.Menu=true,true self.
ThemeDropdown=cP cO:Dropdown{Name='Casing',Options=r,Default='Normal',Callback=
function(cQ)if cQ~=w then self:SetCasing(cQ)end end}.Menu=true cO:Divider()for
cQ,cR in q do local cS=cR[2]local cT=cO:Colorpicker{Name=cR[1],Default=v[cS],
Callback=function(cT)self:SetThemeColor(cS,cT)end}cT.ThemeKey,cT.Menu=cS,true
table.insert(self.ThemeRows,{Key=cS,Color=cT})end local cQ=cB:Section{Name=
'Menu',Icon='cube',Side=2}local cR=cQ:Keybind{Name='Menu Key',Default=self.
MenuKey}cR.OnKeyChanged=function()self.MenuKey=cR.Key end cR.KeepsKey,cR.Menu=
true,true self.MenuBind=cR cQ:Toggle{Name='Watermark',Default=true,Callback=
function(cS)self.Watermark.Visible=cS end}.Menu=true cQ:Toggle{Name=
'Hotkey List',Default=true,Callback=function(cS)self.Hotkeys.Visible=cS end}.
Menu=true self.UnlockMouseToggle=cQ:Toggle{Name='Unlock Mouse',Default=self.
UnlockMouse,Tooltip=
[[Frees the cursor while the menu is open, even in first person.]],Callback=
function(cS)self:SetUnlockMouse(cS)end}self.UnlockMouseToggle.Menu=true cQ:
Toggle{Name='Instant Menu',Default=S,Tooltip=
[[Opens and closes without a fade and drags without smoothing. Lighter on your frame rate; turn off for the animations.]]
,Callback=function(cS)self:SetInstant(cS)end}if self.Version then cQ:Paragraph{
Title='Version',Text=self.Version}end cQ:Dropdown{Name='Font',Options=t,Default=
'Inter',Callback=function(cS)if(s[cS]or cS)~=x then self:SetFont(cS)end end}.
Menu=true cQ:Dropdown{Name='Text Weight',Options=u,Default=y.Name,Callback=
function(cS)if cS~=y.Name then self:SetTextWeight(cS)end end}.Menu=true if self.
PluginsOn then self:_buildPluginSection(cB)end if cD then task.defer(function()
if self:LoadConfig(cD)then self:Notify(('Autoloaded "%s".'):format(cD))end end)
end end function a1:_buildWatermark(cB)local cC=b.LocalPlayer local cD=al(
'Frame',{Bg='Background',Size=i(298,28),Radius=n.FloatRadius,Border='Outline',
Active=true},self.Screen)table.insert(self.LogoSpots,{Parent=cD,Size=16,Position
=i(8,6),Icon=a_(self,cD,16,i(8,6))})local cE=function(cE,cF,cG)return an(cD,{
Text=cE,TextSize=cF,Weight=cG,RowH=28,W=1000})end local cF=function()return al(
'Frame',{Bg='Outline',Position=i(0,7),Size=i(1,14)},cD)end local cG,cH=cE(cB.
Script or'blossom.lua',12,Enum.FontWeight.Medium),cF()local cI,cJ=cE(cB.Build or
'release',12,Enum.FontWeight.SemiBold),cF()local cK=aX(cD,'user',13,'Text',
'Background')local cL=cE(('%s (@%s)'):format(cC.DisplayName,cC.Name),11,Enum.
FontWeight.SemiBold)local cM=cF()local cN=cE('',11,Enum.FontWeight.SemiBold)cM.
Visible,cN.Visible=false,false local cO=function()local cO=31 for cP,cQ in{{cG,
cH},{cI,cJ}}do local cR=math.ceil(cQ[1].TextBounds.X)cQ[1].Position=i(cO,cQ[1].
Position.Y.Offset)cO+=cR+8 cQ[2].Position=i(cO,7)cO+=9 end cK.Root.Position=i(cO
,7)cO+=20 local cP=math.ceil(cL.TextBounds.X)cL.Position=i(cO,cL.Position.Y.
Offset)cO+=cP local cQ=cN.Text~=''cM.Visible,cN.Visible=cQ,cQ if cQ then cM.
Position=i(cO+8,7)cN.Position=i(cO+17,cN.Position.Y.Offset)cO+=17+math.ceil(cN.
TextBounds.X)end cD.Size=i(cO+n.Pad,28)self:_placeOverlays()end for cP,cQ in{cG,
cI,cL,cN}do cQ:GetPropertyChangedSignal'TextBounds':Connect(cO)end self.
Watermark=cD self.PlaceNames[cD]='Watermark'self.WatermarkLayout=cO self.
WatermarkStats=cN self:_makeDraggable(cD,cD)end function a1:SetWatermarkStats(cB
)local cC=self.WatermarkStats if not cC or cC.Text==(cB or'')then return end cC.
Text=cB or''self.WatermarkLayout()end function a1:_buildHotkeys()local cB=al(
'Frame',{Size=i(200,300)},self.Screen)local cC=al('Frame',{Bg='Background',
Position=i(1,1),Size=i(88,25),Radius=n.FloatRadius,Border='Outline',Active=true}
,cB)aX(cC,'key',14,'Accent','Background',{Position=i(9,5)})local cD=an(cC,{Text=
'Hotkeys',TextSize=12,Weight=Enum.FontWeight.SemiBold,X=31,W=1000,RowH=25})local
cE=function()cC.Size=i(math.ceil(cD.TextBounds.X)+41,25)end cD:
GetPropertyChangedSignal'TextBounds':Connect(cE)cE()self.Hotkeys=cB self.
PlaceNames[cB]='Hotkeys'self:_makeDraggable(cC,cB)end function a1:Feed(cB)local
cC=self local cD,cE,cF=cB.Width or 320,cB.Rows or 8,cB.Lifetime or 12 local cG,
cH=26,22 local cI=al('Frame',{Name='Feed',Size=i(cD,cG),Visible=false},self.
Screen)local cJ=al('Frame',{Bg='Background',Size=h(1,0,1,0),Radius=n.FloatRadius
,Border='Outline',ClipsDescendants=true},cI)aX(cJ,cB.Icon or'target',14,'Accent'
,'Background',{Position=i(9,6)})an(cJ,{Text=cB.Title or'Log',TextSize=12,Weight=
Enum.FontWeight.SemiBold,X=31,RowH=cG})al('Frame',{Bg='Outline',Position=i(0,cG)
,Size=h(1,0,0,1)},cJ)local cK=an(cJ,{Fg='InactiveText',Text=cB.Empty or
'Nothing yet',TextSize=12,X=10,Y=cG+3,RowH=cH})local cL={}for cM=1,cE do local
cN=al('Frame',{Position=i(0,cG+3+(cM-1)*cH),Size=h(1,0,0,cH),Visible=false},cJ)
local cO={Frame=cN}cO.Bar=al('Frame',{BackgroundTransparency=0,Position=i(1,4),
Size=i(2,cH-8),Radius=n.SmallRadius},cN)cO.Clock=an(cN,{Fg='InactiveText',
TextSize=11,X=10,W=52,RowH=cH})cO.Tag=al('TextLabel',{TextSize=11,Weight=Enum.
FontWeight.SemiBold,Position=i(64,am(cH,11)),Size=i(48,cH)},cN)cO.Text=an(cN,{
TextSize=12,X=114,Right=62,RowH=cH,Truncate=Enum.TextTruncate.AtEnd})cO.Detail=
an(cN,{Fg='InactiveText',TextSize=11,X=cD-60,W=50,RowH=cH})cO.Detail.
TextXAlignment=Enum.TextXAlignment.Right cL[cM]=cO end local cM,cN={},true local
cO=false local cP={Holder=cI}function cP:Add(cQ)table.insert(cM,{At=os.clock(),
Clock=os.date'%H:%M:%S',Tag=cQ.Tag or'',Color=cQ.Color,Text=cQ.Text or'',Detail=
cQ.Detail or''})if#cM>cE then table.remove(cM,1)end cN=true end function cP:
Clear()table.clear(cM)cN=true end C[function()local cQ=cB.Shown==nil or cB.
Shown()==true if not cQ then if#cM>0 then cP:Clear()end if cO then cO=false cI.
Visible=false end return end while cM[1]and os.clock()-cM[1].At>cF do table.
remove(cM,1)cN=true end local cR=cC.Visible or#cM>0 if cR~=cO then cO=cR cI.
Visible=cR end if not cR then return end if cN then cN=false for cS,cT in cL do
local cU=cM[cS]cT.Frame.Visible=cU~=nil if cU then local cV=cU.Color or v.Accent
cT.Bar.BackgroundColor3=cV cT.Tag.TextColor3=cV ai(cT.Tag,cU.Tag)ai(cT.Clock,cU.
Clock)ai(cT.Text,cU.Text)ai(cT.Detail,cU.Detail)end end cK.Visible=#cM==0 cI.
Size=i(cD,cG+6+math.max(#cM,1)*cH)end end]=true self.Feeds=self.Feeds or{}table.
insert(self.Feeds,cI)self.PlaceNames[cI]='Feed '..(cB.Title or'Log')self:
_makeDraggable(cJ,cI,function()return cC.Visible end)self:_placeOverlays()return
cP end function a1:Card(cB)local cC=self local cD,cE=cB.Width or 232,cB.Rows or
8 local cF,cG=cB.LabelWidth or 72,cB.ValueWidth local cH,cI,cJ=26,18,44 local cK
=al('Frame',{Name='Card',Size=i(cD,cH),Visible=false},self.Screen)local cL=al(
'Frame',{Bg='Background',Size=h(1,0,1,0),Radius=n.FloatRadius,Border='Outline',
ClipsDescendants=true},cK)aX(cL,cB.Icon or'target',14,'Accent','Background',{
Position=i(9,6)})an(cL,{Text=cB.Title or'Info',TextSize=12,Weight=Enum.
FontWeight.SemiBold,X=31,RowH=cH})al('Frame',{Bg='Outline',Position=i(0,cH),Size
=h(1,0,0,1)},cL)local cM=an(cL,{Fg='InactiveText',Text=cB.Empty or'Nothing yet',
TextSize=12,X=10,Y=cH+4,RowH=cI})local cN=al('Frame',{Position=i(0,cH+1),Size=h(
1,0,0,cJ),Visible=false},cL)local cO=al('ImageLabel',{Bg='Element',Position=i(10
,7),Size=i(30,30),Radius=m},cN)local cP=an(cN,{Text='',TextSize=13,Weight=Enum.
FontWeight.SemiBold,X=48,Y=6,Right=10,RowH=16,Truncate=Enum.TextTruncate.AtEnd})
local cQ=an(cN,{Fg='InactiveText',Text='',TextSize=11,X=48,Y=22,Right=72,RowH=14
,Truncate=Enum.TextTruncate.AtEnd})local cR=al('TextLabel',{Text='',TextSize=11,
Weight=Enum.FontWeight.SemiBold,Position=i(cD-78,22+am(14,11)),Size=i(68,14),
TextXAlignment=Enum.TextXAlignment.Right},cN)local cS={}for cT=1,cE do local cU=
al('Frame',{Size=h(1,0,0,cI),Visible=false},cL)local cV={Frame=cU,Shown=false}cV
.Label=an(cU,{Fg=function()return if cV.Heading then v.Accent elseif cG then v.
Text else v.InactiveText end,Text='',TextSize=12,X=10,RowH=cI,W=not cG and cF or
nil,Right=cG and cG+14 or nil,Truncate=Enum.TextTruncate.AtEnd})cV.Value=al(
'TextLabel',{Fg=function()return cV.Color or v.Text end,Text='',TextSize=12,
TextTruncate=Enum.TextTruncate.AtEnd,Position=cG and i(cD-cG-10,am(cI,12))or i(
14+cF,am(cI,12)),Size=cG and i(cG,cI)or i(cD-cF-24,cI),TextXAlignment=cG and
Enum.TextXAlignment.Right or Enum.TextXAlignment.Left},cU)cS[cT]=cV end local cT
,cU=true local cV,cW=false ae(cR,'TextColor3',function()return cU and cU.
TagColor or v.Accent end)local cX={Holder=cK}function cX:Set(cY)cU=cY cT=true
end C[function()local cY=cB.Shown==nil or cB.Shown()==true local cZ=cY and(cC.
Visible or cU~=nil)if cZ~=cV then cV=cZ cK.Visible=cZ end if not cZ then return
end if cT then cT=false local c_=cH+1 local c0=cU~=nil and cU.Name~=nil cN.
Visible=c0 if c0 then ai(cP,cU.Name)ai(cQ,cU.Sub or'')ai(cR,cU.Tag or'')cO.
Visible=cU.UserId~=nil if cU.UserId and cU.UserId~=cW then cW=cU.UserId cO.Image
=('rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48'):format(cU.UserId)end cP.
Position=i(cU.UserId and 48 or 10,cP.Position.Y.Offset)cQ.Position=i(cU.UserId
and 48 or 10,cQ.Position.Y.Offset)c_+=cJ end c_+=4 local c1=cU and cU.Rows or{}
for c2,c3 in cS do local c4=c1[c2]if c3.Shown~=(c4~=nil)then c3.Shown=c4~=nil c3
.Frame.Visible=c3.Shown end if c4 then if c4[2]==nil and c2>1 then c_+=7 end if
c3.Y~=c_ then c3.Y=c_ c3.Frame.Position=i(0,c_)end ai(c3.Label,c4[1])ai(c3.Value
,c4[2]or'')c3.Heading,c3.Color=c4[2]==nil,c4[3]af(c3.Label,false)af(c3.Value,
false)c_+=cI end end cM.Visible=cU==nil if cU==nil then c_+=cI end cK.Size=i(cD,
c_+5)af(cR,false)end end]=true self.Cards=self.Cards or{}table.insert(self.Cards
,{Holder=cK,Top=cB.Top or 0.3,Width=cD})self.PlaceNames[cK]='Card '..(cB.Title
or'Info')self:_makeDraggable(cL,cK,function()return cC.Visible end)self:
_placeOverlays()return cX end function a1:_placeOverlays()local cB=self.Screen.
AbsoluteSize if cB.X<=0 then return end for cC,cD in self.PlaceNames do local cE
=self.Places[cD]if cE then self.Moved[cC]=true cC.Position=self:_clamped(cC,cE[1
],cE[2])end end if not self.Moved[self.Holder]then self.Holder.Position=i(k(cB.X
/2),k(cB.Y/2))end if self.Watermark and not self.Moved[self.Watermark]then self.
Watermark.Position=i(k((cB.X-self.Watermark.Size.X.Offset)/2),cB.Y-44)end if
self.Hotkeys and not self.Moved[self.Hotkeys]then self.Hotkeys.Position=i(14,k((
cB.Y-300)/2))end for cC,cD in self.Feeds or{}do if not self.Moved[cD]then cD.
Position=i(14,math.max(70,k(cB.Y*0.12)))end end for cC,cD in self.Cards or{}do
if not self.Moved[cD.Holder]then cD.Holder.Position=i(cB.X-cD.Width-14,math.max(
70,k(cB.Y*cD.Top)))end end if self.NotifyStack and#self.NotifyStack>0 then self:
_stackNotifications()end end local cB function a1:Destroy()R=0 for cC,cD in self
.Plugins or{}do if cD.Loaded then cD.Loaded=false cA(cD)end end for cC,cD in
self.Connections do cD:Disconnect()end table.clear(C)table.clear(U)table.clear(
aO)for cC,cD in A do cD.Dead=true end table.clear(A)table.clear(B)if M then M:
Disconnect()M=nil end if aN==self then aN=nil end if aI==self.Screen then aI=nil
end self.Screen:Destroy()if cB==self then cB=nil end local cC=typeof(getgenv)==
'function'and getgenv()or nil if cC and cC.__BlossomWindow==self then cC.
__BlossomWindow=nil end end local cC={Themes=o,ThemeOrder=p,Metrics=n,Fonts=s}
local cD=function(cD)local cE=0 for cF in cD do cE+=1 end return cE end function
cC.Stats(cE)T=true local cF={Animations=#A,Jobs=cD(C),Tracked=cD(B),Bound=cD(W),
Dynamic=cD(Y),Cased=cD(Z),Hovered=cD(aO),LoopMs=P>0 and O/P*1000 or 0}O,P=0,0
for cG,cH in Q do if cH[3]>0 then cF[cG..'Fps']=math.floor(cH[3]/cH[1]+0.5)cF[cG
..'BlossomMs']=cH[2]/cH[3]*1000 end cH[1],cH[2],cH[3]=0,0,0 end if cE then cF.
ResizeJobs,cF.Index,cF.Dependents=#cE.ResizeJobs,#cE.Index,#cE.Dependents cF.
Connections=#cE.Connections local cG=cE.Screen and cE.Screen:GetDescendants()or{
}cF.Instances,cF.CanvasGroups=#cG,0 for cH,cI in cG do if cI.ClassName==
'CanvasGroup'then cF.CanvasGroups+=1 end end end return cF end local cE function
cC.Profile(cF,cG)if cE then task.cancel(cE)cE=nil end if not cF then return end
cE=task.spawn(function()while true do task.wait(cG or 5)local cH,cI=cC.Stats(cF)
,{}for cJ,cK in cH do local cL=(cJ=='LoopMs'or string.find(cJ,'BlossomMs',1,true
))and('%.3f'):format(cK)or tostring(cK)table.insert(cI,('%s=%s'):format(cJ,cL))
end table.sort(cI)print('[Blossom] '..table.concat(cI,' '))end end)end function
cC.IsDragging()return R>0 end function cC.new(cF)cF=cF or{}b4=cF.Folder or
'Blossom'b5=cF.ConfigFolder or b4 cg.Path,ch.Path=b7'layout.json',b7
'favourites.json'cx.Path,cv=b7'plugins.json',b7'Plugins'local cG=typeof(getgenv)
=='function'and getgenv()or nil local cH=cB or(cG and cG.__BlossomWindow)if cH
then pcall(cH.Destroy,cH)end if cF.Theme and o[cF.Theme]then for cI,cJ in o[cF.
Theme]do v[cI]=cJ end end if cF.Font then x=s[cF.Font]or cF.Font end bZ(x)local
cI=cF.MinSize or g(n.MinWindowW,n.MinWindowH)cI=g(cI.X-cI.X%2,cI.Y-cI.Y%2)local
cJ=cF.Size or g(n.WindowW,n.WindowH)local cK,cL=b1(cJ.X,cI.X,math.huge),b1(cJ.Y,
cI.Y,math.huge)local cM=setmetatable({Width=cK,Height=cL,MinSize=cI,ColumnW=(cK-
n.ContentX-n.Pad*3)/2,ResizeJobs={},ResizeHandles={},Version=cF.Version,Title=cF
.Title or'Blossom',Logo=cF.Logo,TintLogo=cF.TintLogo==true,Tabs={},Sections={},
Columns={},Index={},Binds={},Colors={},Flags={},ThemeRows={},HotkeyEntries={},
HotkeyOrder={},NotifyStack={},Connections={},Jobs={},Moved={},PendingThemeKeys={
},FlagOwners={},ThemeClock=0,SidebarY=n.FirstCategory,SidebarHasTabs=false,
SidebarAfterCategory=false,Visible=true,ThemeName=cF.Theme or'Blossom',MenuKey=
cF.MenuKey or Enum.KeyCode.RightShift,LastPopupTime=0,DropdownClosedAt=0,
Dependents={},DialogQueue={},Places=cg.read(),PlaceNames={}},a1)cM.FavouritesOn=
cF.Favourites~=false cM.Favourites,cM.FavMirrors,cM.FavGroups,cM.FavQueue,cM.
MenuOwners=cM.FavouritesOn and ch.read()or{},{},{},{},{}cM.PluginsOn=cF.Plugins
~=false cM.PluginSources=type(cF.Plugins)=='table'and cF.Plugins or{}cM.
PluginFolderOn=cM.PluginsOn cM.Plugins,cM.PluginByName,cM.PluginsOff,cM.
UnclaimedValues={},{},cx.read(),{}V()cB,aN=cM,cM if cG then cG.__BlossomWindow=
cM end local cN=al('ScreenGui',{Name='Blossom',ResetOnSpawn=false,IgnoreGuiInset
=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=100})bS(cN)cM.
Screen=cN aI=cN local cO=cM.Places.Window if cO and type(cO[3])=='number'and
type(cO[4])=='number'then local cP=cN.AbsoluteSize cM.Width=b1(math.min(cO[3],cP
.X>0 and cP.X-8 or cO[3]),cI.X,math.huge)cM.Height=b1(math.min(cO[4],cP.Y>0 and
cP.Y-8 or cO[4]),cI.Y,math.huge)cM.ColumnW=(cM.Width-n.ContentX-n.Pad*3)/2 cK,cL
=cM.Width,cM.Height end local cP=al('Frame',{Name='Window',AnchorPoint=g(0.5,0.5
),Size=i(cM.Width,cM.Height),ZIndex=10},cN)cM.Holder=cP cM.PlaceNames[cP]=
'Window'local cQ=al('Frame',{Bg='Background',Active=true,Size=h(1,0,1,0),Radius=
n.WindowRadius,Border='Outline'},cP)ay(cQ,'Large')cM.Root=cQ cM.Fader=aV(cP,cQ,
24)cM.UnlockMouse=cF.UnlockMouse~=false S=cF.Instant~=false cM.ModalButton=al(
'TextButton',{Modal=cM.UnlockMouse,Size=i(1,1)},cP)local cR=al('Frame',{Size=h(0
,n.SidebarW,1,0)},cQ)cM.Sidebar=cR cM.LogoSpots={}table.insert(cM.LogoSpots,{
Parent=cR,Size=20,Position=i(n.Pad*2,15),Icon=a_(cM,cR,20,i(n.Pad*2,15))})an(cR,
{Text=cM.Title,TextSize=16,Weight=Enum.FontWeight.Bold,X=51,Y=11,RowH=28,W=85})
cM.Indicator=al('Frame',{Bg='Inline',Size=i(n.TabW-2,n.TabH-2),Radius=n.
PillRadius,Border='Outline',Visible=false},cR)local cS=al('TextButton',{Position
=h(0,n.Pad+1,1,-(n.Pad+n.SearchH)+1),Size=i(n.TabW-2,n.SearchH-2),Radius=n.
PillRadius,Border='Outline',BackgroundTransparency=0},cR)a0(cS,'Inline')cM.
SearchButton=cS aX(cS,'search',14,'InactiveText','Inline',{Position=i(6,6)})cM.
SearchLabel=an(cS,{Fg='InactiveText',Text='Search...',X=30,RowH=n.SearchH-2,
Right=6})cS.MouseButton1Click:Connect(function()cM:OpenSearch()end)al('Frame',{
Bg='Outline',Position=i(n.SidebarW,0),Size=h(0,1,1,0)},cQ)local cT=al('Frame',{
Bg='Tab',Position=i(n.ContentX,0),Size=h(1,-n.ContentX,1,0),Radius=n.
WindowRadius},cQ)al('Frame',{Name='CornerPatch',Bg='Tab',Size=h(0,12,1,0)},cT)cM
.Pages=al('Frame',{Name='Pages',Position=i(0,n.Pad),Size=h(1,0,1,-n.Pad*2),
ClipsDescendants=true},cT)cM.Veil=al('Frame',{Bg='Tab',BackgroundTransparency=1,
Size=h(1,0,1,0),ZIndex=5},cM.Pages)cM.Park=al('Frame',{Name='Park',Visible=false
,Size=i(cK-n.ContentX,cL-n.Pad*2)},cN)cM.DragLayer=al('Frame',{Name='Drag',Size=
h(1,0,1,0),ZIndex=30},cN)cM.Panels=al('Frame',{Name='Panels',Size=h(1,0,1,0),
ZIndex=38},cN)cM.Popups=al('Frame',{Name='Popups',Size=h(1,0,1,0),ZIndex=40},cN)
cM.Dropdowns=al('Frame',{Name='Dropdowns',Size=h(1,0,1,0),ZIndex=45},cN)cM.
Notifications=al('Frame',{Name='Notifications',Size=h(1,0,1,0),ZIndex=50},cN)cM:
_buildWatermark(cF)cM:_buildHotkeys()cM:_buildKeybindMenu()cM:_buildElementMenu(
)cM:_buildPicker()cM:_buildSearch()table.insert(cM.ResizeJobs,function()if cM.
ActiveDialog and cM.ActiveDialog.Place then cM.ActiveDialog.Place()end end)if cF
.Resizable~=false then cM:_buildResize()end cM:_placeOverlays()cM.
WatermarkLayout()table.insert(cM.Connections,cN:GetPropertyChangedSignal
'AbsoluteSize':Connect(function()cM:_placeOverlays()end))cM:_makeDraggable(cQ,cP
,function(cU)return not cM:_overControl(cU)end)table.insert(cM.Connections,c.
InputBegan:Connect(function(cU,cV)if aH(cU)then local cW=aJ()local cX=cM.
OpenDropdown local cY=cX and aL(cX.Panel,cW)if cX and not cY then if aL(cX.Input
,cW)then cM.DropdownClosedBy,cM.DropdownClosedAt=cX.Input,os.clock()end cX:
Toggle(false)end local cZ=cM.ActivePopup and aL(cM.ActivePopup.Frame,cW,6)if cM.
ActivePopup and not cY and not cZ then cM:ClosePopup()end local c_=cM.ShownPanel
if c_ and not cY and not cZ and not aL(c_.Frame,cW,6)and not aL(c_.Cog,cW,3)then
cM:CloseSettings()end cM:_hideTip()end local cW=cM.ActiveDialog if cW and cM.
Visible and cU.UserInputType==Enum.UserInputType.Keyboard then if cU.KeyCode==
Enum.KeyCode.Escape then cW.Dismiss()return elseif(cU.KeyCode==Enum.KeyCode.
Return or cU.KeyCode==Enum.KeyCode.KeypadEnter)and not cV and not c:
GetFocusedTextBox()then cW.Accept()return end end local cX=cM.Search if cX.Open
and cU.UserInputType==Enum.UserInputType.Keyboard then if cU.KeyCode==Enum.
KeyCode.Down or cU.KeyCode==Enum.KeyCode.Up then cX.Select(cX.Selected+(cU.
KeyCode==Enum.KeyCode.Down and 1 or-1),true)return elseif cU.KeyCode==Enum.
KeyCode.Escape then cM:CloseSearch()return elseif cU.KeyCode==Enum.KeyCode.
Return and not cX.Box:IsFocused()then cX.Choose()return end end if cU.KeyCode==
Enum.KeyCode.F and cM.Visible and not cX.Open and(c:IsKeyDown(Enum.KeyCode.
LeftControl)or c:IsKeyDown(Enum.KeyCode.RightControl))then cM:OpenSearch()return
end local cY=cM.Listening if cY then local cZ=cU.UserInputType==Enum.
UserInputType.Keyboard local c_=cU.UserInputType==Enum.UserInputType.
MouseButton2 or cU.UserInputType==Enum.UserInputType.MouseButton3 if cZ or c_
then cM.Listening=nil cY.Listening=false local c0 if not(cZ and cU.KeyCode==Enum
.KeyCode.Escape)then c0=cZ and cU.KeyCode or cU.UserInputType end cM:_Bind(cY,c0
)elseif aH(cU)then cM.Listening=nil cY.Listening=false cY.Refresh()end return
end if cU.KeyCode==Enum.KeyCode.Escape and cM.OpenDropdown then cM.OpenDropdown:
Toggle(false)return end if cU.KeyCode==Enum.KeyCode.Escape and cM.ShownPanel
then cM:CloseSettings()return end if cU.UserInputType==Enum.UserInputType.
MouseButton2 and cM:_elementMenuAt(aJ())then return end if cV then return end if
cU.KeyCode==cM.MenuKey then cM:Toggle()end for cZ,c_ in cM.Binds do if c_.Key
and not c_.Owner.Locked and(c_.Key==cU.KeyCode or c_.Key==cU.UserInputType)then
az(c_.OnPress)end end end))table.insert(cM.Connections,c.InputEnded:Connect(
function(cU)for cV,cW in cM.Binds do if cW.Key and(cW.Key==cU.KeyCode or cW.Key
==cU.UserInputType)then az(cW.OnRelease)end end end))table.insert(cM.Connections
,c.InputChanged:Connect(function(cU)if cU.UserInputType~=Enum.UserInputType.
MouseWheel or not cM.Visible or cM.Search.Open or not cM.CurrentTab then return
end local cV=aJ()local cW=cM.OpenDropdown if cW then if aL(cW.Panel,cV)then
return end cW:Toggle(false)end for cX,cY in cM.WheelTargets or{}do if cY(cV,cU.
Position.Z)then return end end local cX,cY=cM.ShownPanel,cM.ActivePopup if cM.
ActiveDialog or(cX and aL(cX.Frame,cV))or(cY and aL(cY.Frame,cV))then return end
for cZ,c_ in cM.CurrentTab.Columns do if aL(c_.Scroll,cV)then c_:ScrollTo(c_.
Target-cU.Position.Z*60)end end end))local cU,cV=0,0 local cW=function(cW)cU+=cW
cV+=cW cM:_flushThemeColors(cW)if cM.NotifyLimit and#cM.NotifyStack>0 and cM:
_notifyBottom()~=cM.NotifyBottom then cM:_stackNotifications()end local cX=cM.
Visible if cM.OpenDropdown then cM.OpenDropdown.Follow()end if cX and cM.
CurrentTab then for cY,cZ in cM.CurrentTab.Columns do local c_=cZ.Scroll.
CanvasPosition.Y local c0,c1=c_>1,c_<cZ.ContentH-cZ.Scroll.AbsoluteSize.Y-1 if
c0~=cZ.ShowTop then cZ.ShowTop=c0 H(cZ.FadeTop,'BackgroundTransparency',c0 and 0
or 1,'Fast')end if c1~=cZ.ShowBottom then cZ.ShowBottom=c1 H(cZ.FadeBottom,
'BackgroundTransparency',c1 and 0 or 1,'Fast')end end end if cM.Search.Dirty
then cM.Search.Dirty=false cM.Search.Sync()end local cY=cM.ShownPanel if cY then
if os.clock()-cY.OpenedAt>0.6 and not cY.InView()then cM:CloseSettings()else cY.
Follow()end end local cZ if cX then for c_,c0 in cM.Dependents do if c0:
Evaluate()~=c0.Item.Visible then c0:Update(true)cZ=cZ or{}cZ[c0.Item.Section]=
true end end end if cZ then for c_ in cZ do c_:Layout(true)end end if cM.Lockers
then for c_,c0 in cM.Lockers do local c1=c0:Evaluate()if c1~=c0.Item.LockCond
then c0.Item.LockCond=c1 bM(cM,c0.Item)end end end if cV>=3.333333333333333E-2
then cV=0 for c_,c0 in cM.Colors do if c0.MirrorOf then continue end if c0.
Animation=='Rainbow'then local c1,c2,c3=c0.Value:ToHSV()c0:Set(Color3.fromHSV((
cU*0.25)%1,math.max(c2,0.5),math.max(c3,0.6)))elseif c0.Animation=='Pulse'then
local c1,c2=c0.Value:ToHSV()c0:Set(Color3.fromHSV(c1,c2,0.65+math.sin(cU*4)*0.35
))end end end end C[cW]=true table.insert(cM.Jobs,cW)cM:_remeasureSoon()cP.
Visible,cM.Visible=false,false cM.Watermark.Visible,cM.Hotkeys.Visible=false,
false if cM.PluginsOn then cM:_scanPlugins()end task.defer(function()if cM.
Screen.Parent==nil or not cM.PluginsOn then return end for cX,cY in cM.Plugins
do if not cM.PluginsOff[cY.Name]then cM:LoadPlugin(cY.Name)end end end)task.
defer(function()if cM.Screen.Parent==nil then return end cM:SetVisible(true)aT(
cM.Watermark):Show()aT(cM.Hotkeys):Show()end)return cM end return cC end
function a.d()if not isfolder'Citadelle'then makefolder'Citadelle'end local aa={
}for ab,ac in {["lightning_1"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\1\0\0\0\0@\8\6\0\0\0\245]\169\190\0\0(\127IDATx\218\237\157\233\179%\197y\230\127\153Ug\187[\2394\208\141\160\217\26$\4\2$\1290\146\176d\131%\203\182F\227\136q\132\198\142\137\2490\243\213\127\205|\152\249\228q\204(f\28\10\135\228\9\143\4B\3Z0\208\13\136\6\154\134n\186\213\244F\239\203]\206VU9\31\234\173\170\204\172\172s\27h\154{\205\169\136\19\231\238\247\156\202|\183\231}\222'\149y\2190\189\166\215:\184\20\160Q\242\12\10E\132B\203\215\181\252\140\178~\199\0\6C\6d\129g\3d\242s\159\201+\158\238\171\233\181\238\140\1912\250\200\251\92\215\28\128!C\1610\242\219\185\209\23\142\194X\207S\0070\189\166\215:0\254\168|\182\31!\7\144\27\191\193\144\2ii\238\133k\200\29\3\159e'0u\0\211k-_E\170\175@\210\253\220\224cy\228\31S:\2\237\153x\145\234'\0244F2\129\234\251\0\233\212\1L\175\233\181v\141_{\17\1910\254\150\227\8\170\159-\12\188\168\2373\207)\20_\2110\205\2\166\14`z\173\23\227\207\141]\211\178\140\191\133\166M\196<1\243e&\0161\135\166U\254\238\144\19\244y\143\148>J\140\223Hfa\166\24\192\244\154^\235\193\248[\165\241k\218\165\19\232r\11\155y\146\136/\0- \2\230\128\182\252\189\8x\1413\252w\150y\11CR\254}\227d\7\211\12`zM\1755n\252m1\2546\138\136\152\0056\242\4\17?\4z\192Y`\12,\201\199\9\176\13x\140m\92\34\225\34\3~o\225\0\159\249k\234\0\166\215\2183\254\10\213oYi\127e\252\154\22\154\30s\220O\139\239H\196\255)K\252\150\140\1)K$,bH\232\178\147\5~\128\226N\218\220\196\128\223\127\150S\254\169\3\152^\235\193\248\237\154\223\142\250-b\230\233q;s|\137\22\223\2\238\5\246p\137\127f\133w0\130\250CJ\198\152!'HY&b\129\1G\165%Xt\8\140\229\12\166]\128\2335\189\214\140\241\187\245~G\162~\1519\238g\129\31\2\15K\205\255\6+\252#}\142\136Q\23=\255\20\200\200X\225\10/cHIY\193\144\150\198o\28\0070\205\0\166\215\244\186\238\198\175,Zo\216\248\219%\232\0231\203<\15\3\143\1\167\129g\185\194\191\176\194\1\178\210\184\19\239\145z\31W\206!\127\224e\2S\0070\189\166\215\0261\254NY\2 \237=\197\14\137\242\207p\134\255M\194\133\210\1923\198\24\198\158\225\167B\6\178\141\127\154\5L\29\192\244Z\163\198o\131}\185\3h\177\153.\187\152\227>\224\1 e\196I\18.Z\134?\0108\0\219\216\167\195@S\0070\189\214L\205?\201\248s\195\239H\218\191\192\6\30\167\195\247\129]\228\237\190\253\0129\142aL\198\152\140!\134Q\249\185\177p\0S\166\250.\240WE\254)\0060\189X\143\0032\147.\179\134_w\213\231o2\254\2\241\7M\155mt\248C`7\240\6\240:\203\188\1932o\1471\34c$\209\127$\209\127l\25~\234\25\186\169}\254\25_\231\169\3X_F\175>\196\198X\139\237-\229L\245\133\137>\29Z\220@\143\219Q\180\232q;p\15p\142\21\254\23W\216C\202\10\25\0031\250\161e\252\137\151\254\219F\207:j\251\233\171X\231k\242>\166\14`\253\24~a<\172\226\8L\0\2202k\238}\20\14\160\226\246\231\245~\204&\182\240\0201\223\1\230\129\25`+\240\34\3\142\146pY\234\247\145S\247g\226\0\220\154\223\172\179^\191\191\214\202\163(+\235\253(y\159\31+\27\152:\128\245\183\25\252\207\169\9` \131\175\238\244\155Y3\209\191\26\223mYd\159\150D\252;\136\249.9\193\231\16p\10x\1551\191a\196i\137\238#\1782\242\143<\227O=\146\143Y\135\163\207*0\221Hm\1621\159g\248X\239s\234\0\214\199f\168\171\225\1326F5\254Z!\221J\220\193\167\27\1\253\232\239;\129\220\17\180\216\204\6\30\1\238\2\14\177\194\127\163\207\17 c\204\5\18.\5\234\253\196#\255\216\247a\1899z\127\22\194\15193\165\200I\145\1(\178\1433\206<u\0k\219\248\181e,\213\166(\230\223]\243/\162^*\143b;\184\243\240\159f\252\167\204\0t-\3\232r\27\155\2496\240g\2423{X\230M\198\92\176\162\254\168\161\229\151x\145?\251W$u\230:\0%\206\221\144Z\162f\25\6}\149\153\158\227(\226\9u\164b:4\241i\161\228\174\2\14\14`\22\210\1913\22\240\165<Y\172\181 z\161,7\160-e\159\252=\245\184\157-\252\16\248c\242\241\221_p\133\231IY\145\223\205,b\2078\192\236[o)\191_\206i/+\138\157\161\168j\221\178\178\197Yi\26]\141\173\250\152\145\182\29\128\158\1282\170U\16\199\169\147\248d\162A\20P\192\177e\176\34\207\200S\233\153\207\1441`\204\165\210\24\148\3\8~\26\235\165<\12\160R\243Uh4m\230\184_\140_\3?\230\18\191`\200I\139\173\151\150Q\207e\245e\13H\255\2501|,@\180Z\239\200\1479\195\21060d\172\1441r\222{\238\228\181\151\253T\193@\133\129\227\226\159M\234/\26GAm\245~\164\153:\133\143m\252\2181z[\5'\20\2535=f\185\135\5\190\194\10\7\185\192\211\130\150W\162\23J\92\193\167\219\207VVD\139\228\161\173\204e\153>\251\25r\170\220\180~\230b\214\229\222\10\1\184\186!\195\179\31\154\136\25:\236\164\195\14\218l'e\145\139<\199\128c\14\169\170\217\232'\130\199\177\240\172\253\27;\169ojV\237I\174/\178\197Z\34|\212\211\227j\0206\22\160l\19mn\34b\166\188\231\29n\161\199\183\128mt\232\163\2328\11\255\201\16Q\204Gvr\202)o`\200q\186\156\4\238\164\203.\150\217/\236\190\172\166\254[\25\140\219\234S%\14\162\215\216\190\155\4\242E\142\184\169\171u\24\0171\203\2\1432\207w\129\219\201\167\31\223b\153\3\0129ai\27f\165\236\185\239l\253\146\209\13\30*F\211\1735\25B\204)\21p\0u\130E\145\142d\1503\200\166\142\224*\217q\213b\181<rL\11\205\12=v\177\137?D\2435`\193\2}\186\192\18\9Os\145\255G\198\242\4\227\157T\6\132\201F\202\195\20&\7\138\144\209k\235\253\213\203\1551\23\128\163\192n\20\247\16\243\27\198\92D\163\203-^\236-m\153y\230\188\230J\221w\237\204\250\251\237<]sd\218\137\248\149\208)(\186\220\202<\223\7\30\2\246\147\177\143\21\222f\204\185@'H\5\246\147[J\216\152\130d\0031\17\179\19\140?\155H,\1696Cf\181(\220\161\139\2348\134\245\214\158\249t\210c\2158r\227o\177\141\13<\202\12\223\5\190$?{\137\92\254*\1\14\178\1943\92\226y\134| \173\177\213\254\151\9\2D\2454Q\5\254\130\9\144\142|G\160\26z\255\197\166l\137ckc\24\3\31\200\239}NR\221\21\9<\154\172l}j2\249}S>W\160 \165\30\128Z\3\212\223\16\194\223\148\234\219\165^n\164\0173\204\243 p?p\138E\254\7Wx\153\148eR\150\3=\22\29\216G\197\223\140\27\228\211UL\196|\160\157\132\213K6\141\172*\219\168+\163w\199.+G\144\149\152\244\180<\8G\127\187\246/\234\254\136Y6\2428=\254#\176\3x\1311\2073\224H\217\10\27s\158!\199I\184b\173Uh3f\13\153\129]7\234\134\186\145\192\186\219N=\20mUP\219\175\18\245\204\169\191\16\145\177\132\198\0[is##\206\136\3\1684\1R\249\221\140\22\25#\148\12\1\249S\128\238\190\243\179\217\236:e\5.\194_\25\160m\148\246s\193\140\236\209\227V\230x\144\22\127B\206\134|\154%\222\18\153\1794\224hu\249\185_N\20CU\21\142\228\180\24cb6\5\0<\2110:\233\26\174\177Z\19\197\240EVk\211$(\11\197\173/Hh1\204:\24l\185\150-?m\201`E\206\166\136\217L\143\199\164\6|\142\203\252\136>\135\200\232[\27\127\92F\192\208\6\201\23=\171\137a\186\198\173\29\148\222\141`*\200D+\16z\21L\187m\231\22{3\254\0294]y\244\228y\190\4\0075=\34\230\196\29\141K\198\159f 3\0]y\30\1461D\201\247\139\251\144\213X\129v\16R\215\129\29\169\3\239\223N\243\139{\17;\25_\196<\243<\204,\223\7\190( \233^i\137^\182Z\162\166!\250kq\34\2468u\199\153\174\172\156\1418\128\22\27\189T\207X\134\157y\153\128\189\208\4\162~\130.\185\217#q\2#G\156\193]\16\179\10\144x5u\230zJ\243MC\0158\148\26\230\209\161\205V\224\22`\153\17/\138\238\221\216\185\143\198\234\147\187\27\219\223\28M\245\162\170Is\185\245\162\14\16\142\220v\156r\246\9\14\159A\151\229L\1674\250\136\25\34f\208\244d\15\222&\191\183B\198\16M\23E\132!#\34\21\18\208P\30\3q\128\3\235\243j*P\5\20\129\148\245z\171~\200'\145\137\214'\30\177\24\1436\168[\136\155\198l\164\195\14\22x\24\1977\129\27\129\195\24^\2302/\10(:\174\173\173\191\166\170,\173\242\251\28\149\206\181x.\166,-\12\160\199\29(\218\1409_\214O\238\12\181+\162h\130YBj\13d\140\27\184\218\174P\131\10\252\189\176\193\155u\216]h\26\214\2095V\156\170\161\193\149\151.\234\255\92\218\2502CNY\227\174\227\146\21W\17dR\171\132\171\218\138n\141\175k}y\31-\174\247\161\149WWg\222\204\189-\179U\245\165m\186o\206\247\239\6\28@\151\14;\129;)z\2211_$f\23p\137\148K$,I\239{(\239{HF\159\180\204\8\6\242\189\1615\34\236fGyVP<R+\154^\235\146@y\6\25\149)\191-q\214\230\6f\184\151\25\238&\226\14r\250\2436\224$\25?\226\10/\210\231()\139\130\145dV\154\175,\254Nd\221\235\216\186\207\246=\158%\162[\226J1\27\232r+\154-1\179\252'`\3\176\151>/\146\209\15,vFx\166\218\141\254\246x\166\155\162\13\157\197\1767Ls\215!\171a\12jM\207t\171\171$_\216\134\168\0035\155\237\0f\153\225.`#\240*#\1\248LYj\141\188\218\215x\140;\21\208\218W5\186q]\142;\246\14\221T\22\194n<f^\226d\31\198\217\164\145\21\233:(:\18\149ze\244\215\244\232\240E\137z\0\155\200IA\0#\34\22\137\184\8\156\3\1421\228\0)\151\201\232Y%\193\192\217o\245\0004B9S\1319xZ\157\24|\173\156@\8\211qg\30\34f\153e7\155x\10x\2\184A\192\220\11\192\11,\243\12\139\188N\202\21\139\0e\151\203\218\226\131\224em\149\147\141\152-\31\249\253\158\165\203Nb\238\5>\15\236\4\2181\249\212\21\192\159\203\236\245\11\1408[F\148\144\193\249\204\178*\202\167\226\0\134\229\162\164\12\172\175\141\172H\149:eF\189\182\204,Q\135\204J\225\178\134\236\193|\234D\158&\20]\213P\245z/\1842\252\150\164\204-f\185\7\205\227\192\34#~m9\128$\224LM\192\177D\13\244R\191\190o\34\165\248\172C\227\208\142\235\226\155i\13{\168\162\127\219IG#fP\180h\177\213\234l\24o\228\181\13l\145\199\157\192W\233p\0\248\13\3\142a\232ye\193\208q\4UVP}-\239\28h\25\147J\172\255x-\156\128\242f\30\92\2403\162\199<\15\177\129\127\15|\21X\6^ a\31}\0143\2288c\206\202\235v\247\181r(\193F\254K\225\188\11\224\184S\222[\205\12\17sD\204\138\164\218\215\229\127n\180^o\22[m<\13\220\7\220N\155\19\226q\207\1\23\197C\0217'\6f%k\216$\139t\130D\250\147\153\147\1\12,/=\180&\185\18G\175\205\173+\235\221\132\234\231\253Zn\1812\226z\26\190\14\244}\235\236+\183'\92\31\138Qr\188U\155\27Y\224Ir\25\172_p\153\23HY\182\162\191mt82[6\134\160-\18QE3\213\13\25Ad\181\171\226\134r\1938\152C\229\208\19\7\3p\223[\219\3\254\10\153\239Y:<\10\220\234\181'\235\192c\254\208\18\189v\208\229%\18\246\145p\25M\23\195\140c\248\149\209\247\229L\192\1\138>\138\190\180\21\1498\1<'`\174\137\212\153\251h\149\162\166\27\248\3\224\235\192Q\198\252\3\139\188\194\152\243d\12<\7jj\210i\21\146\227\2275.\198\146\167\254E\244\159\165\203\19\192\183\3\247R\199\210O\222h9\130\25\169G\238\146\175\13\203\225\131\234\141v\188\5z\128\152G\136y\7\195\235\0128\30\240\206\21PS\159\224r\13\1918\2109\171E\187\144\234Kf\213G\215K\253\165i\152\195>\195\190\217\17\168\26\7<v\198b#fX\224+\178QNp\133g\24q\186\188/8\239\157\1283\169k\235U\173\183\144\3p\209\255\234\185E\155\173(Z\162\194\211/\235p;\1313\181\215\147\191\166\138\228\210\177\228\190\242r\160\203\173\192\163\146\129F\158\225/\145\203~\207\8\225i\214;\245w\3\240$1w\17s\0\195Q\198\156#\165o\129\208\21X\168Y!e\133\212\226\217c\2535\188\6\245\135\231\1704\149Q\177s\186QE\127\142\128\19,\242\26C>p\214\160\202D\138\24\31\5\1784\237u\16\218V\150\213+S\254\28_\217\1|\197\11\244\10\24\0gb\224\199\192\31\144\203.i\207x\148\24;\1296\157\127\147\182\0\143\161\248<=^\34\225\13\18.Y\227\155\195\171p\0~\212\31[\191\239\3\138c\15\249\206\130=\233k[&\212[f\245\133\137\28\246\219j\179\253E\127X[\12\176\22[$2n\4~\198\10\7\157\210\201\222$\246\134\8\165\218U\196m7\204\19\184\153I13\0161K\143\175\201\230i\3+\192e\224\188d\133\231\232s\144\132\203r\143\211\134\250?v\168\204m\182\161y\16xP\12\219\159>}\27\216K\202y\217\216s\192f\224n\9J\218\26q\222\5\236Bq\1376G\129#d\162\22\156\178D*\206P\149-\176\152\180\236nT\235\153Y\16\243\135s\2*\208>\13\181s\243gC\194\144\163tX\2v\208b3#>p\246e1\212\163\29g\92\253M\237\28\139\30;\132\177\28c\177\219\171m\20\187\197\137\250\247x?p!f\2001\34\254\137\152\195r\147\183\10\249 \186J}:?M\219\8<E\204nb\2462\2300)\203\232Z\4Oj8\128_[VF?\244\0E\187\148p\203\9U\3-3o\137?\1703Xm\1323\10\212\221\161\209\221\208\252w\2132\210t\5\248\187\0078\2072\251H\185l!\239\174\145\185\232oG\188\127Oj\192<\26\1682\250\2508\128\242\156}\254\151\219l#\226[\34\193]\92\155\0058*\174\148\30o\147\2403\217\196\147\169\1681\243D\236\6\190,\192\151\31\145\206\0/1f?\25\3\235\181\157\7\222'\226]bvK\214\176\213\250}%{n#\240\0\154\203\1809+JB\167Ix\159!\199-\195\209\222\132\157\157\9\140\165eXT\217\217D\138\179\2358u\224l\131\234\145;\2E\194E:,\3\219\164\195\163\1886\173\189?\226\18\15R\222\201\200\186t\230E\240\232X{\160+\153\228\156\236#\172\180\255\4\240\27aZ\18\11\181p\1331\191B\179\151\152\13Dl\5n\2\182\147\2030\23\155%\150M\183,\209`I\188\248m\178(6\197\2446`'-\14\211\2265\198\28\2458\1\137\215\9\200\188\145O\219\1T\128b\22\4\21\147\134Q\209\204Q\200qg\20>Ly\160\188\246\139\154\200\233v\5<\194\19Yv\25\160\153\161\205\13t\216I\143;\136xD\238\253\243\2449h\1\172v\228\143\203\185\129P\235'O\1g\164\229\180\157\22\15K$\24{\198\191,\143\161\172\231F\201\8o\0108J\187\7\29\1\247\17\211C\241S\198\92\180\12+*{\2209\213|\155PZwy\134\171\129>\240;R^.%\191\92\26y\254^\13C\18\246\208\230}4\143Ay\28\184\159\177n\144\199\1572\238v\129\152\159\177\204+\214\186\132\231\28\138\217\130\1387@\160&'\16\4\194\20nU*\28\231\25P\204\6f\185W\238\241\17\18.\148\178^\149C\183\219\135\237\2189\9.k\176K\204<\138v\137\5U\193`V\192\213\237\222k\127\151\132+\197\25\1381\9\151\1727\176\204\152\243(\142\150\168b\181\209\170MW\9/\170\242\141)n\23\16\241&\235v\198\146U\220J\139\253\192\155d,\162KGR\252\173\138\216\146\210'e\209\194\12\198%\168\168\233\151u\168\251}\155\15\158\214\142\129\202\1C\2514\152&\18\18\19t\15\154\134,\226\224\24g~_6\210f\155\252\199\21\11\232QB\218\156\165\203\231\152\227~4\15\8\225\167\24\242y\131\21\158fX\166\136\197\204\183\242\210A\27\248\153)\129\159\252\185C\155\237D\252\169\213go\186R`$\233~\228Eg&L\3\222A\196\159\17\241[\249\249M\214c\131d\147sV\218\157Y\31\31\2^`\192!\185?\149\218\15^\153S8\186\1+D\156\165\195\155\228R\225\183K\249\25\2\13\149d.\127L\1513\0129Qc6\166^\230b\202GA)6\1z3\129\206I(Z\219\231\27\244X\224\171\192\159\2}R~\206\128c\178\1508L>\1513P\128\167U\0271f3\0177I\144\221!v\182(x^\193\24\188\203\202\216\138{~\1\195\187rF\226\24\1958\22\2\144\14\212,Q\227(\161k\0\17\25+\192\25Z\28@\179\155|z\201N\211:R\243\221\141f\137|z\173]r\152\149\164]\144\161\233\211\226\172\164*'\25s\166DI\11\246WZ\130Q6\241#Tb\212\143\137r\203\132Ic\206\166\145\221U\31\225\140k\228\157\30w\10\144w\159\252\141K\210\235\29Z\209o\179\24\230\141\18\153\143\1/1\226\16+\188C\159\195\146\14\27'\242W\6\209\181\250\234\179e\219'o\177uh\177\2172\254\236*\186\25=\171l\210b\0'\1971\216\209\127\1558\170\226>\221im\182\238\4\204H\151\27\17^f\204\235\34\2495\1465\245AFc\209[\171nB\198\128\132\203D\28\160\1976!\210\236\18G\176 \224\161\178\254\2396\34\30$\226\138\167\127\161j\206=C\139\3\26[\163\182\153\1511\132\135{\170T\191\237\156u\0161\199<\15\209\225\175\128\155\129\159\178\200^\12\169\204B\216\152\144}&b\183\196ub6\209\226nI\233o\242\218yXeUh\15k!@\253\134!',[\26+s\202<\17@\164c/\197\213\129y\230\240\204z~\148\21164_\150\26\178\227\181\30>\204U\16$^e\200^R\150\28\226G\133\15T\192\160\251\241\200\249:\14k\205L\24p\170\167\188a\228\222\159\223\158a\150/\176\129\167\164\214\221.\198sY\162j\199\138\182\197\198[\4\0140\2285V8\192\136\211\242>\135A~}\133\250v\172~\239li\248\5\143\190\2056\224qA\217\179\143\160\13p\25x\150!o\136\250L5H\212\227\11\192_ZkK\141+\16\254\127c\224-\12/\149\0271\239.\1728]\134\252\255\165Nj\28\162\19W\6\210!b\142\152\0054\155\196A\221'\209\177x-\2310\252\3#\206\146\177B\194\21\18.\147\178H\194\146\220\243\21\171}8rJ\203\250l\133\14\24~\203;\222,\207\1427\242\13b\254R\34\246[\172\240w\2449\236H\164\215\177\156\142tan \226>i\127\222<\225>\135p\173\194\222.\2\2073\224UR\174X\247z\28\147p\209\217\216\212\0-\29\232qk\207\243\217\30\171#\233\2509:\28\20\208\230\142\15\185\249\10\143\219\18#\250\14\29z\140\249\23\175\215[0\15}\163\31\213N\141\209N\231 \173\2058\172\14\18N\30\233\140Y`\129G\152\225\7R\239^\0~\197\136\215\24rR\234\181\13\194oO\228\191%\1408\203\128\247I\184 N\202L`\151\197V\228\175\140=\127\204\208f\187Ph\239\144\205\182\193\219$G%\237N-'4#\206\169\200\202\0\22\201x\149e\14`\24Z\209X\149\10>3<l\1L\170\1 N\196\1.\9\167d?c\14\149\142<\199\159\150J\28\202\205\0\18\239\222\183\172\146\167\227d?\154\158`FC4\139hN\17s\9\248sy_\249\148\161\226\1\34^\144J\153\154\2o\234etU\199\170\202\2\92]\131\216\209lp\163\127^B/\240(1\127#\17\250-F\252\132\17\167\5\168\211\22\216\215r\234|M\135\14\187\129oXe\181\241J3e9\214V\131\195\221G\198\11\12x_Z\161\203\226p\251y\9\144\143\144\170\0\152\161\3\253m\31\248\136k^\171\242\206\3R^'\230(m\238\19@b\147\252\173\177\128?\137\215\146\233J\10\215\242\156\129\6\30\167\1972\9\251\197\201$\222yp#/\226\143<j\232h\21*rV\01901^{\166\158\254\231\247\170\19766\243m\34\190/\14k\15}~\2062oH\2492\10\28\236\224\11\166\168Z\230\225f\29\177\149R\186\181~\139\205\2106|P\162\159\10\144>\222\7\158\177\14\212\2441\147\172tJU\134\149x\4\159\252\181\140H\152a\159\212\224\197\26\21\160\240\21\203\129\159\1Nb\28#\31\202\6\180\141\223v\0#\203\1T#\174X\135\136\20\251,\239\241wE\11q\134\136\17\17\0090C\194qb\14\201T]\145\189|\149\152\14\1778\229\184\188\199U\249\155\209\34\165\141*3\204\177\133y\225e\1296*\223&f#\179\220K\139\27\24s\6CJ\155\167\196\248\1433\230\167\244y\207\26\211\141\2\19\130\145d3_\6\190\22\200\160\11\241\147sR\158\157\148,rFJ\202-bGW\1287\233\179\191\196\212\138{\157\223\255\1\134QL\202R@\139\92\175\130b\135P\207vp\2043\163\207\152s\196\252\142\152\5\171\174\26K=^E\213\220+n\150\27\182S\234:m1\16\159 \166\5\28\19V\220\208\27V\162|\147\21\25d\0248<2i<%\214\159\132\172\143]\218\194\141y\203l\11\223\3\254\141\188\198\159q\153\127b\133\247\228\245e\181N\135\173\207\167j\147\130~+\200ezU-\190\185\178\238\239\240u\224[\158\211T^\228\127\154\145l\202\176\172vR+\161\220n\13%9H\17\177\194+\204\240(\24091\252gI9N\196\141\226\136n\20\135\191D\194\169r\152\167\138B\203\146z\231\31\167\130\239\184F\231\182<3\137\148\5\195\180r\4C\162r\141G2\149:\34f\175\128\132\179\22(\2530\176\139\14/\147\240\1347\175\208&\149\251\156\150L\214\145\231\4\181\135\210\183\136\152c\134\187\153\227\155\210A\217L\139s\210]\185M~\239M\134\156\146\182l\228dt\21\168\219\163\197MR>\222\27h\149^\1\222\3\222#\227\148\232\3\248e\138\150\223\26\148\0145\92j\13r\12\224]3_\219tn\205\171j\178\206u\161\135z\25P'\161\196\1\6\147\159u\180,\207\218#\226a\2241\234rV\23\5T[\178\192\171\182,\240E\224\5\250\28v2\129\240\233\177\153w\134\92\230\181#\141\131FW\189\223\252\245\182\217\206F\190K\165e\255c.\242\127\172\169\189\144f\189i\148\203\174gW6\151\190\206\243\214t\233\178\11\248wr\0152\15g\185\2\28 \229E\225\152\143\172\22jHW\223w\4\137s\192f\181is`k+\127\1\252u\201l\203\215\228\22\11 ,\152\164\191e\200\175\24qN6_\238\4\242)\191e\7\0\204\215*\241\1927\21\28\172\169\178N\27\8\157\21\206\193<\17styHh\176\243\129.\196\219d\252\146\17\167\1332\0282\146\145\7J\186t\235\152\141l\226\155h\190g\1819\199^\22\187\140\225\239\233s\168<\244T9\228\158\0301;\164\164\186K\162\185\253Z\13\176\15\216\195\152\179\164\12\130\221\174\162}^\241h\198\30\19w\197\153\2071$q\153\158\22-\166\166\227\168\194\2\18v'\160Pk\25x\34\4m\135\133\230c\11\225#\162;r\211_$.\251\153\198\138l\155\229\17\186n\2v\210\227yF\236+7TU\26$\222\25r&HG\174\151\8\8\161e#m\182\211\229\22\20\15JD\209\192O\184\196\207\203\174\10\165 \183\9\136\170Tc\185\161\225\157\138\180\226gV=\203\1\20=\246G,\244^\203\230{\0318\12\28a\200)\137\178\3gS\215K\34\155P\21\26\240\169z\242\249:\15\185\200/\216\196f\201>v\200\3II\207H'h\3\240u:\92f\196\211\242Z\250e\196w\241\156\250\176\24\214\145\24U\6\230\234Nh\198D\181\211\129\243G\159=\2448/\233\244n\171\197\169\128{\5]\248\185\204\20tH\229^\167\22 \232\150$\21h\23\179\129M<)\217\223\1888\220W\196\25\22\6=\3\236#\225\18\17\243N\230\12\154\152\157\2105\187\213\194`l\158\1962\240k\198\188.\153\173\139o\213q\173\1806.^\159\143(;-\177\144\30l\249\229\130\12\129w \165}\196T\168-\150\191\160\188\142\26zhh\203\235.\232 \168V\241\197\139Tw\0\252\146\152XP]\213 ?\174\202\249\238\252Z\0\190C\155Md\236\179P\2451\186\92HcQX\19O{\222\212\210\246\136Y\230y@@\205\29\226\128\138z\236\151,\242,)K\210\0131\229\251*\188\184)\239\170iH\241cO9\167U\195U*\129\135\142D\225\251eS\27\11t{\142\1487\173\25\250\129\149v\247\157M\157yJB\182\148\155\9\170\11i!\229\140\208t\164M\249w\204\241:\29\30\145\178\2374\9{\25r\146\14;\173s\254\190F\139\2231\228\164\183\9\235\14\153\154\16M\177'Si\225&\24\199\17\228\14>r\156Ve\20+\188K\204i\218|^:#[\173\148\249\30\34F(~-R\234U\167\1650\26\223\1\228 \226<\11<\5|Oj\238S\21059\34\237\236\227\196\188\139\162G\198ea\230\181\0295d\205.\25\9\158\243\34~\145\161\28\19\244\254`9\213\232\150J\163\154\195\171g\2\227\134c\212\19L>\13\1529PW\211\252z\232\227\194+\231N$\23h,\156AU\175\185\154g\149\128\129\246\234\127\31\224\2017}N\12\250G:\188#\232\246\13R[\246\188\1\145\196J\187\138z\239q4\247\1609/\229\194\18p\138\148S\130\130\166(\180\180\143\10\214\2279\134\28\23\250m\142D\231L\186'\196S\23\173\188%\2248\176\159>{\5\144\234Y\252r[IY\149\250\6a\222x\236\128IU\230\212\9dS\29\25\161\253\162dF\218\2188\7Hx\189LaS\150HXt\144_w\243\184\12\202\186\10\148?\223\175e\157[d\140\209\140\0240d\196\7\196\188L\139\205e\186\169\136\24p\1409\22\233\240\159\129\155\232\242y\150\216g\181\249R\239\132\219:\229:,T\171K'\145\146\160-\131\143\28M\192\2529\18G\150\241*].Hw`\171\0210\238G\179\1496\199\129\179\192\25\134\28\147\153\252n\0137\138Y`\150?\2\158\148=w\22x\1501\199\137\232\1493\29\133\92Y.\2429\235\177Jo\151a\175\158\23\241S\224\247\178\150\239\148\227\193Uy\210\183\216\176v\25\151y'#\219\129m\92\150\4\30\0117\166Y\127O\5\2321\1706\251l\202\23\159\150^Y\149\14!\14r\227\253\154\215\143~\21~P \188+\1409G\196^b\22\196\0\182\1381f\146\246\142\165\6{\200K\243\182Z\164\164\188>\139\248\128\136\247e\192\229F\169[7\150Q\180\195)\224 pD\188\251\215\5\236B\186\23{\129we\2m\17\195\136\136\217\192{\204\129+ce\29nK\175.\21\229k\184\229\247`NZ\136\155\229\245\238\14\240\233\151\129=$\92!\163/\134\191\232!\191}\7\15\169\15c\153\128\16\172\189\226E\198\146\136\192F\133\23\164\244\165\189\213.[a\160Y\226M:<\7\252\21p\31-\182\144p\193r,Z\130\136.%\192\148L\7\186T\92\155\184U\141\145+\178R2C[N\203X\250\17Ed\140\201\24p\132.\255\23\248\11\139u\169\164\199~s\137[tx\15x\137\1\135\165#\144\201t\221\205h\190j\149~\231\196\248OZ\204\217\200j\23*\235T\159\182\148\4;\196yw\1886\237\17\224U\18\14\147p\185\140\248\238\250\245k\165IH_c\242X}\225\28'\30\14jV\253\154q0\130\204JwSY\196\177g\232z\130Vz\28,\3rL\161+Y\193\128\132EF\156\14\234\231i\222'\230\188\164ys\13\229BK\12\254\150\134a\166\216\250\254P\22\185\229\177\170\20\25+\1306wk\154\238\138\184T\174\213\214\232\172K$\177\179\30\219\248+\254w\135]\18\233\11\230\221\1565\164e\191\1581\240\28\3\25\188\202\201-\190\3\240G\178C|\8\127&\222\0043>EZ:z#\25_\209\167\207\179\192!\153\220\143\140\1\139\252\154y\30\2ng\142\251\25\242>\25c/\11\202\202\34\195\148\243\10\137\165PMm\168K9\0342\25Ym*\180n\0081\9}\246\211\163-\224\237L`\143t\132x\179\139.\251\132;\209\19\199\187\203\250\157\162\236\186\149\22\219-:u\34\175\1910\248\158\172\223Fy\238\6f+^'\229\185\146\25\153\137\225\215\219\164\131\1989\152\186t_\2140n_\150\192\202\188m>\217\163\143V\19\201\8\19\139:\150\130lW\244\204:\158\129\248\236\171\10d\204\13\231Q\137\150\221\192Hs\182\202tc\2301\169\178@yt\6\248\29\25\7%\11HjRh\21(\149\5\216|\1773\213e\227%\17=b\190$\29\144\217\134\215^\188\182\19\192\175\25\240\22\9W,\227_*\251\236\21\195\205\7\254|5&\159af&\28\92Z?\207\206\30}\181\165\205\34\22\184\129\127\139\226?\0\239\177\200\127a\137}\0308\235\1799\147\224\180\167\11\166\186\251\205\189\151\29k8\170`J\206;\237\211\25\238\147{\188]\12U\7\248'\133\145G\1q\215&\18[\226\168\0025\19\221\138\191\255*\9\207\150\217[\221\240W<Pr\228\136\1940Q\182\2074|/\3\184V\14`\146#\2407\207\234\167\152\132\235\225\182\7*\182&R0\139\1809?\247`\131\148\1\187$\205k\5^\251\5I\1637xm\172\213\14N=\6\188A*\3-\213\20\163_\159\213\29\0r8f5\187]\156\211\240ea\19\170\192f\177[|\175\144\176W\232\195}1\248E\169\253\151\156\254\186\235\144\194'\234\154\198y\8\21\0203\245;9z\130\252\245,_`#\127+\25\205\223s\134\31\9\9\205\4\164\228\199\181\174\141+\132b<\236\192\13$.\136j\143G\207:3\19\133\34o\174Q\176U2\173-\146\253m\9h\21\152@)l&\4\19\19t\162\2135\2\2460\226y\209\206\0248\198_oI\14\27\8mf\226\1>\174\131\207\252\227\193\175\229Uyf\19\16\200l\2\27\141\183\1289\168\24\151-\12?\226\215\15W\240\29@\155\148%\198\156s\162R\204\188\16-\238\144va$\189\235\163d\28'\163/\181\252\173R\243o\145\236A[\227\208\179^t\188\5\216I\196~\34\246\144p^R_\0238\242Y\148\160\232\176]\230%\182[\211\145s\226\132\252(\180\34\28\135\243\192i\12\135Jzg\190q\150\156\168o\183\219\220\136\145xQ\223\92\1974dU\2PBs\153C\13\206\241\142\92\182-w\4\149d\155\34\165\207a\22x\1\205\189\192#\204\241\22\203\236\151\181\206y\31\153\0\138yF\149\15\230\232\1788\176\5;\210\154Q\22\19\158yl\27YrqY\9\14\250\200x$\200z>\150{\164\164\26\183\216$\29\150/Y\237\230\166Y\10\245!t32\1\143\207K\215\224 \3\201 \221Z\127\217\2r\155@\191Itv\26\6\221j\235z\1733\128\1719dRM\16RT\142\178N\211\17J\161\239\185B\9\157r\138J\2138\8\170\4\215\144\14F\129\246+K\146\1698n\187\210\212+\156\207Na\186\221\0280\210s\192k\18\157\187\146i\180\128\203\24\25\242A\192$\205\221\162\182\179y\149\20q$\160\227\1\18.\201fY)'!mf]\177q\252\168a\156(\154}\204\19r\212\132R.\242f\22Z\206\2334\11|\153\13\252\173\204\242\31\18\160u`\233K^d\145\159p\133\23\11\174z\131\180|\18h\01961([^7\197U%\246[\171\2468w5[\209\245\24y\182\230\127\241\220\18\231='\181\127Ay/\186O\203\192Y2\206\146p\137\132E\139\169\23\34!\245\29\208\182\174\165\153N\136\248W}\168\206\245r\0\31\245\4\213\200\19\170\12)\239\196\141\202)\245r!\1824\13TM\22\203\175\237l\213U;\195\200\231\177\31\182\228\178\252\2120\241\178+#\92\249\15$\138o\179\6\164\154R|$R<\199\136\3e?\186\34u\20\27d%`\244}/]\28\7\250\250\230\19(\247\148\199\214\139\29'\220b3\155\248\22=\158\148\247?'\239\191o\137y\236\225\34\255\149%\222,\15\150\169\191\23\159]\1535\240S\180\151%v\0023+\157\160lZ56\172\189\242\213\23P\213\150\211pO\222\169\183\222\0189=\203~_}\11\221\183\9R~\217f\207ed\215J\234n\1738\128\213\143R\174\139.\234\137\167\2344\149\12\225\3/\8\214\186\238\223m{\152D\151\14\247\0\223\244Zr\170\161fT\13\145\1900\252\129\213I\233\3G1\236\17\129U\159\210\233k#\132\181\241\195T\228\236:\28\132\25y\17\184:\0110f\129\0147\211\2296:\220\12\0249\29\24fxR\218\184\207p\142\0311\224\136%+\239\147X\146\134\153\13\2\173\230\216\147\234j{\18Z\157`\153\25n]7\207\205\216\142\194\148\2.\166\198\208\179En\178\137g\27\1726\193\250\177\1417fm]>h\161\28\1632\181E\240K\134j\227e\214\92\129KA\142,\213\219&\13\127\26\14\181\172\218\147\134!}^\163\195\7\162\221\255\128\23\197\213\4\230\34V\26\185\8\188*\228\143\145\240\183\151\25s\177<\255\207\221\28\253\160\14\190\177\162d\214h$\230\19\92\183\204:h\163\238\230\148\28\237]\1481\3~/\153A\161\8\28\145\178\196<[\128'\217J\143+\2523\139\188**U\1491\154\160\2276\129\255\136\211*\204\200D\25\170\2241\180\4cj5\24\127\211Y\10MS\178\254~\202&8\128qM\239\210f\234\185\179\24\245\161\181k\229\185\215X\6\208\156\17\212g\17\212\4G\160\1734\174Y\223@y\234\176!\209\206z\6\208u\168\1859V0O\151/\10\229u\214\138\226CIso\144\244\214w\8o\3/2\228\1325\172dG\186\1453\188\225\30\178\226\242\231]\145\212\186\222\226\2459+A5\140\150\1995\192\182\174\158\171\209\204\176\137o\208\229\0072E\247{V\248\159\156\231\231$\92\242D^\234\173\204\171?\162[7`K\173\218\129\157\205c\241*p\246b\232 \213,\192\206K\2G\233\133\1663\179\218)\221\215\248\138Y\219\151\241\184\224\212\162\181)1\226T\234.\23\144\178\157B\157\155\160\2\253\253\186\234\175v\250\244\133\244r\191\164+\231H\242\175\136xE$\158*y\245|~\127\1\205\13V{i\0\188\195\144\183\201\202\195>l!\147\161\197C\0316h\27\216\200~\19\29\244z\26?\30\34\143\195\2283B\220\209dd\164R\142\165@\92v\17\12)\23y\142\25N\178\129?\1\158`\134o\179\200\239D\184\230\163\188\158\20SN\212\217d\181\172d\172\134OC\210\19J\128\208\136|s\11\208\1572M\2\167*\249F\159\6\15\230\253\4\174\181\238\0\152\208\210p[\141\202\234\13\231\180\210D\22\190^6\184\199x\133)\206vm\1519\184B[\12\223?\230\186M\202\178\1339\196\229\220\195\152\243\24\14\163\216#\237\205q)\249U\1]\163\198s\237\234\233}}\234-L\148\201>\181ur\157@E\133.\210p%\173\222\226a\196\240\12c\174\2402\25}6q\27p+\29n\150S\145?\170\17dV\27\211\212X\171\245S\145tC\192\208\92\253\25\1444\16rR\2390\21{&\34\189\214 \223\191&\0070\217!\212i\201\202\195\14\148\2473\174$tH\214\202g)f\214(\172\174\241\246\219^\183!\170\201\131\215\233\153I\224\224\19;\186\143\26\4:\154\248\223k\229\172D\223\9\24\143\158\155\202=u\157\129)\163\175\161\207Q6\241:p\135\133\200g\1\221\198\143\194Q\209\229\192P\181\31\210\9\1\1639cT\19[\220\190\3\8\209sM`\2\245\186\173\225zv\0\171\149\11!\18\146\186\170A'e9\14_\0084\231\186\143J\0\169NM\142k\169\164\189yB\245\160[\243\143\27j\250\164aT7[\163\167%\219\233\175\178\1928\227\28\205]\221\219LJ\184H\14\208\184\192Y~J\196,}\14z\218|~\255\251\195\151\5\254\30\169\131\205\133\163\160\1\131j\230\181\212{\240WK\207\189\238k\184\214A\192k\13&\174\206\222RAL@O\152\221o9l\195\144\232I\5\16\209p\188\246\216\3\129BB\29Y\3\127\127\173\25\254j\224`\24(\196\1j\171\159u\211\228\180\241T\169k\183?\154(\235\225\189\163V\17\1875\141l\188\208\252\197u_\195\152\207\198\213$\197\21\250\201z\138\23\154IW\162 _\213\180\177U\215\250 \146j8b\219\149o\10\31\251\1576\204\232\175\7\195o\202\6Tm\220H9\197\92\228p\253M\9\160e\171\204.\92\235\236\209\172j\232fb6`\26\156\1\159\210i\214\181\235\255\3\129\221)\27cu^\12\0\0\0\0IEND\174B`\130",["lightning_2"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\1\0\0\0\0@\8\6\0\0\0\245]\169\190\0\0#PIDATx\218\237\157\219\179$\213\149\222\127{g\214\229\92\251J\3\221H\8\196E\128\144\16\214\140\4cI#\4\1785\30{<a9b\20v\132/\225\255\195\255\134\31\28~\152\151\177\28\142\24\28\154\152\152\177\4\154A\18\23!\25\169\161i\26\154\230\214M\211\247>\247\170\202\204\189\253\144+3\247\222\185\179\206\1\154\190@eDu\159S\167N\157\172\204\189\190\245\173\181\190\181\182\178G-\179\227\134;\212\212\175U\231\207\221\195\202\191\214\249\222\214\207_\187\207\165\229\252\19\20\26E\138\34q\190\215\206y[,\5\150\28K\1\20\242\189\1\2045\254,7\196\145\206.\193\13a\228\225s\202yFE~\166:~\214\24\127e@\1706\164\234u\215\210p\148\156\179\22cO\0-\198\159\136\241W\0a\177\228\242;\0260X\249\236\10%_\207\0`\6\0007\148\177\199\0136n\200\161\161+\199\24\220\159+\143\17\184\134okco<\166\189fl@{\159\161\241\250)\154\158\243\189\162\199\1\134\220\198\152S\140x\15\195X~\223D\174\145\253\0128\6\159\213\205\0\224\134\186\153\161\145\170\214\34\238\242\242\2023\26U\27\145\10\254o\27\131\193\202\163\252\186\164\207\229\163\242\174\230*\1\129\10\206\1854tH\196\240\171G*\175\154g\15\223f\158\0310\230\23\156\225\127\145qN~\199xL\224\211c\252]k\163\11\4v|\207f\0p\237\14\237\24\174\27\251V\134\236{\246\198\219\135\158R;\191\175\163\255\183\23H\5\0\185\19C\231B\169+ pC\133+\29\22(\231\26\16\208\254T\30\165\225k\2505\0h\6,\2415\230\249\215\192\237\192\175\228\247S9O\181\3/yc:\8\127=\196\195\186v(\183-+\152\1\192\181Mt\133\134\1558F\235zE\21\241\250:\136\139\181\147(K\130\247\13C\1282Yf\200\196\240'X2\249>\19 \208Xr\9\21\174TX\208\197x\170\207\146\212\198_\25\190f\128\162G\202\18\203|\147\5~\8\220\7\252\146U^\1960\150\223\203\197\243kg\241\127Z\152a\215\247\161\241\27'\167\163wr\191f\0p\237\140\191Y\244\212\11?q\158\211\1\149\247\191V-cw\223+\137\128\137r2\231\149\199\2070L\176L(\24\161\152`\24\215`P\158o\209J\28\198=\139\221&y\217\14s\220\207\130x\255\146\246\247\5\0\250\2\0)\243\220\203\2\255\14x\16\248%+<\201\152S(\18\172s\189\236\13\237\253c\134\174=\134D\11\0\92\227\2155\187S\24\135\13\216\25\0\92?7V\215\139\189zh\135\242v\3A\200\20\18\231}\146\14\0p\127\159z\161\148\180\127\130\17\1317\140P\2441l\161H1\140\132\1\232\154\13\208*\173\217\128Ut\231\245\219\11\187\137\247+\230\162\29\234_\26}\31\205\176\6\128\1\183\1w\1\155\140\2489\155\28\147w\235\161\200\5\8\180\243\254F\188\224\141R\14\156\198\12u\132\209\169\160\154c\234{[\253D\201O\166\132\0023\0\184Z\198\31\26o\19\227\246jO\215\196\187>\16\196\140?f\236\21\133\198{M\219S \241\127\9\0#\01061lQ\208C\177U\191O\197\6\154:{;1h\235%f\167\148\245\194k\224\135+\2023\254\202\235\15\228\235>\144\200\223\207\128y\185N\169\188\166\192\146\213\159\215\214\201@-F\161>j\134\252\26\229\131b\225\92\172\12\170\188\28\141ur7\13S33\6p}\220X\215x\221\133\222G1 a\136f(\11z\224,\240\212\3\128\184\135O\130p\192O\168i\6$,\144\176\27\216\11d\228\188K\198Y1\25294C\0106\208\244)\232Q\212\140$\149\16!\19\214P8\229\194r\129\169\150\182 \230\253\227\0\166\34\217~]\131\225\144\148]\244\185\133!\159#\229^`\0\204\209\231\22\18\230\234pF\145\9\11(P\22296f\194\212\240\229z2\254\240\190\166\1423\208u)\180\252\20F\140\222\162H$l3\242\158V\192YM\3\193\25\0\92\13\227\15\23\186\22z[\26\255<\1549\0181\196\242\249\134\25\1487_\7 P\153W\234\1\139fH\194\2\154]\192n`\31p\147\24\254\18\208\147\187~\137\148\227\192\171\1408A\206e1\254\138\129\2441lb\232K\1360\9\212v&`\20\211\1@yb\158pa\167\129\241\247\209\204\177\192\3\204\241\24p7p30t\140\248f\18\150\156Rf\225\133(\198\187\7>s\241\193\192^\135\14\34\1886\238C;\149\19M\202.z\236'e7\0\27\188\194\22\2398\159\215\204\202\128\215\234\198\250F\235f\182\7b\168C4\243\226\157\231\229\23594\243\164\236B\209\195J\34N\211\147:w\185`\251\220\132\226\14`\217)\27\206\137\209/\3\11\181\177\251GE\9\247\0\127\0<\196\144\19X~\206\22o\10\224\244\5\0\250\20l\161k\0\200\156\146\161\169\147M\1741\217\150Q\237dq\247<`T\244\152\231K\204\241\31\128{\156\243v\19\140\251IY\150\235S\233\26\172\23K\151\249\139Br\24\198K\142]\31@\160\167\132\134\169\195\138\92\6\208\151Dg\193\128C\236\227O\208|M\238\247y,\255\1311\167(\200#\249\167Y\14\224\26(\218B\202?\20\227\175\12~Q\0`\145\132y\18\230\153\231\171\192?\149{\243\30\2406\134\11Xr4\243(\238\2\30\18\239>\2370\17\241\136\14~\214\3\238E\177\135!\255\1551\239\213^\2160D\179\133a$\9\195\204\209\10\152\0\4\0260h\179\128\6\4}e_/X\236}\18\230Y\224>R\254T\140\127\0118\12\156\4\22)\203\127\11\192IaOK\206g\210^N\193\144z\249\11+\225A\147(\179\14p\92\237D\161\154\18\26\1665\11\171\128_\211\163\207\173,\2410)\139d\92b\158\251\129\239\3k\192\0172\142\147s\177%\19\1833\6pm\18~\205Mmhm\229\225+\163OY\20\227_D3d\200\23\128?\19/\14\2409\224\235h\222\7.\10\21>\20(\190\232P\137i\231u\155\178P&\18\14,\4\239q\0\205#\164\172I%\160\2\1289I\4\250\0\224\134\2U^\160i\192qcn7\182Mk\15W\1\0hY\240}z\236e\129?\6\254\24\216%\239\245<9\191\173K\92\9o\163H\2018G\194|\11`\10\199x\148\156\183u\206\219\144\3y\237E\20334;\172\153\219O\176\20\28gB\138\148\148]\204\243%v\241}\224Q`\142\30#\185\135g\216\226/Y\225\151d\92\164`M\238G<$\155\1\192Umfq=\255\156x\248\133\218\224S\150HXrX\192\2\138G\197\248\221\236m\31\248\130<\92\163\213\180k\238\153x\205U\224\18pY\128c\5\203\150\156\225.J\21\221]\146\31\168\222\243\1z\188E\198q4\3\10\134X\135\254\251\12\160\168\189\170\155\28\180^O\129\197U.\182\233\127B\143}\164\236\1972a\200\31\0\127*\159k\29x\9\195Q\185\134\137\240\150\145\252}HX\172=\189\155C(\24`\24\9p\185\231?A\137\208\169L\150\249b'?\140\128\237\165\182;\1\5\245\161=\127\163\127\2323\224 {x\140\148'\128\3\192\9\224\131\218A\140y\142K<\205\132\179\2t\153\19\150\133\226\173Y\8p\149\168\191\155\148\235\215\148\1914\242%R\150\229\255\198\248\21}R\238\4\238\173=\167\31\187\217\200\223\185\12\188\6\92\16\163\203\129u\12\171\20l\136\177\20\142\151\172\12e\29\197\7$\28\3\190',\195\8\208<B\143M\10\206\163\232\139\177\148F\164%\195l%\235\220\6\0\183\21\1831\168vi\171d\1\11\220G\194\19\192Aa({\228\179]\2\158\198p\6\205PB\157\161\2288\134R\9\216\192\242\6\25\231\28V1\160`\19\205P\0`$\231>\22\181`\197d\198RV\172\18\155J\206{\7\1329(\127\198\153\216v-\218aE\164W\179 \215\248\231\248\34\251\248s\224\159I\34\243o\185\196\207\152p\22M\31\139%\227\0029+^\142#\212kl\3j\202\30\181z\135\180g\214Z\185=\173\211\158\152\165\140\245\23\132\234/\145\178K\0`Y\190.\31\229\226\255\6p\155\3\0\6\24\203\194w\143\17\2402\240{2\206\137\167+\188Z\189me\128CP\26\0\9=\238\0\254\149\24\127\2459.\202\251\191\137a\132&\21\195[\4\230\129s\140y\27\203DVE\238x\213Jh4\233\244\128%\165}\20xL*\19\225\177\6\188%?\171\254fO\30\238\251\157\5~\143\225\24\25\23\196\211\143)j\227\223\238\225V7\242\160\1621\29\0|/kv\220\196\163\156\220P\152\15\169\140\191\204\3\221\195\30~\8<\1\156%\231I\199\211\231^(\230+:\243 L3\219\205FP\2465\155N\29\26a[ `g\128\208\153\245\175J}\3'\163\191T\27|\143\221\164\236f\129\135\128\175K\172;\239\149\232\26\0008\6\188\34q\255\173\226\249\206\1\175\136\1V\134\159I|\155\181\6c4\247\200\7\166&\0259G\143\199\229\92\220\208\2\224\140\128\205\162\196\155Cy~\2\28\198\242[r.IB\173G\143\155%LI\129\183\25s\130\156\139\242sM\194\18Cn\23\160{0\168J\176\195\1&6\146\2398\13\28\166\2245r.\201u\152x\198^\176\133a\211\17<m9aB\230U6\2269\149\176\210a:J\161\219) \187\250\30z\181\242q\145\7\217\205\191\7\30\1\222c\204\143\185\204/\200Y\13\26\1832\239\127\2275t\25G\179Ap~\214\7\128cvn*\226\197D\20\159|\9e\218\34\184\158\218<\195:wH\251\23IX\174\13?a\153%\190\2\252(\226\253\92\3\220\4\254\6\195\153Z\220a)\132\218o9\6?\137\160\127\17\168\246|\0\168DGU\217\177\207\205$|\31x 0J5\229\252*\15|X^w\151Py\23\196N\11\136\157\4\246Kxs\155\1956l``*r\159\217\1;\173^w\10x\137\156c\20\172\213\18\231F\2338\18\227\223p\190\31\213\215\174\2097\132\10F<\0255\142\228\182\187\138\16o\222\137\151D{\181\240\171\207\173\28\224?\1\255\0188\202&\255\147U^\172\147{m\176\207\130{^t\148h\167$\1\149\220\16\21\92\240\246\196\24C\216q\2283\4\251\17\194\0065u\218\205\206\22\192N\191\191\154\165\156\190cdn\226oY\188\237R\196\208\148\211|\243\0029\239\2131\171\31\207Nj\29\127\147\157\207\166\0\128r\26m\250\24\6\146\148l\178\251=\254\154>\175\3\127\24T\25b\189\232\213\243\7\128\199\167\148\30\15\202\195\4-\2011\195WN\149b\151s\0292y\140$\28\218p\254\246\254\224<\15\1\7I\2492)g\228\189\198\2428\195\6/3\225\140\156\139o\132\13s\178\129~\193o\166\177\142\228\182\201w\20\173\18\168\138\206k\208\145\92H\21\2\148\178\230%\30\2\190\13\1722\226IVx\190\206\229\248\221\154\153\23\246\249`\228\159\191\203\224#6\158\214\229\148\182\241\217(\234\169V\92a\162\0000\29\24\166w\137u3\1\187m\142\194n\11@\246c\148y\186(]\234\197\215\154\185 \243_\138}\250\220$I7w\225\27Y\252#\249\255(\25\175\214\222\190\157\208\154Hv\187Y\12%Kp\23\132\137\228\0R'<i\222+\17 \201\185L\159\227\164|\21\248\170T\8\180\24\208\166d\230\231\28\195s+\21\254\28\131\182\240\200F@\174R4\22\192\9,O\147s\145\0307I\24\145\9E7\142\152\167\202#,\1w\10k\1855\248[n\197\132\250o,\240\20\134\255\19-\2136!\128\1414,\169\160\141\218\180b\240\198\248lt\180\153?\155A\5\138\200\158H\189\2461\199#\192-\192\223\177\206\203\146K1^\172\31\26?\30k\209\173u<m>\164*\1`\169\245b\27L\142i\16/o\149}\26@\192c\5*\146%m\163\145\138N\183i\202G\31%'a\167\176\16\27a91\175\212=\174+\212\183\251\158\2235\254\5\207\251\151\207\29\160T\235)g\209>\11\188\133e\147\1305rV\1578uS@`\92\211\213F\1497\241b\191p fuO\26o\148b\232\161\197\243\235:\254\157\200\247e\205_s\150\30\191\163\199!\161\244[X6\5,\230\128/S\10\145\230\131\235\243\1pT\140\247^Il\246<#,\195\134\231$\209\248Ey\23716y]\242\9\6\197\137\128Q\249\255CB\193:\138\179\164\28Es\23\240\149)\250\8\4l\190\205\2o\176\198K(4E\13\220\253\0`\8\6\144\186\186\251\208\24s\167\18bZ\12\34l\199n\196P~\0114XR\246\212\206\193\240\166d\247q\1867cI\189\246\200\183X\2101\254\26a\0\165\2364\250C\231\3\23Sb\142\194\11\15\252\176\193zua\21\149\137\134}\225\177QVL\201A\224\1\144\138j\190\137\182\176\170\29\179\20Z\237\172.\149\171<\171_\242[\240j\252\1549\169\191\247\156\155\183\2\162\224*c\213\13\10\214\197\251o\8\8l9\177\234$\146\237\205\3\144\14cRW\149\216\171i\127R\179\135\137\24~\211\143P\176\206\152\247\156\210a\201pr4p\134\1\199$\1489 e\187\163\228\188I\198\5\241\208\207\210c\175,\232e1\248\211\140x\143\17\239\200\223{\6\176\20l9\221{\186s@J[J\220\163`\179\6\130\148\7\5\152n\234`\142C4\143\146r\130\156\21Yi)\186^\211.}O\234\249\9\2059\208\154\158d\234\225)!\0hO\255\144\176\132f\128aSXt\226%\4\193\200\250\152s\134\157\198\195\225\242\188t\199p0\2211\30Nw\135\0\229\141\0342<\178D\26\19\201:\182E!\161\28\180-\19U\129\208\34lpi\183=v\213\194\219I\200vF6\158\168t=\190\234h\14\217\9K\169\208\187\233ao\168\191\235\245\221:\127\159\219\196S\185\140\227\12\5\151$C\189N\206\26\5k\2\2\155u\178*\20\2280E\132\211\6>\151\242\230\34)\174\254\175\128`\140\150$Y\211\139\31\211\162\151\159;\231\18\154\215\1335lIb\178\02562\225\1723H\132\26d\154r[A\238x]_9\168;\250)\18gn\128\2239h\24\145q\158>\175\144p\167\168\29\149\228Z\238\23\166a\129\251Y\224\187\192e\12+l\240*\5\171\222\181\171\0 e\153\30\2511\140\201\185\236\148=\141\147\144\203\34a\151\159w\153\231\139,\240\184\128\229\17\214y\137\156Ui\250J\229^Z\137\255\15\214au\172k\210/\17O\235\184tAS\0053!Z\0\176/2j\200\214^\165\1\0007\227\156E\164\161&\160I]rQ\213\146p\186\143\6\4T$y\228\27l\200<b \212NT\134\229\28\255\247T$\155\219^\136\161\180uP\215\253\27\0X\170%\190e\236\255=\241\134\238M<F\206\10\5\155\228\172\138\241\175\145\179\30\208\255\137\92\2550\206/\2\150e\166\1321Z\128\184\1887\218auZ\0\192\23\1634:\244\202\240|\128\246\25\146\207B\10\1439\186\235 \222O\16\139\159c\211pB\0\0248\13V\165\135U\156\18)p\217<3\160\0\30\150\247\31\0\127\34\240\178\197\18?e\157\167)\216$a\129\1\7\157\207\255\8p\135(+\143\3\199\24\241\0309\1511^l\1589\177\184\34aY@?e\200\231\208<!!\17\192\215Y\228[\18\10-\11\27\156\200g\173\216\210\17F\156D\211\147\251dk\190jH\164\153\169\171\217*\28\161\158\4\172\154 \252\164\1\128x\34/\140y\170\172t\22A@\215\27\21\17\177B,a\17\246\130\247<\16h'a\218\13\28\241\166\20w\234m(\243\180S\154YL\132\1\232(\13\141\181\247\186\12 e\17\205\128\30{P|WbT\215+\31f\194\17\0106\196\248W\201Y%g\205\161\255a#NX\234\233b/1\0p\199\127\27\12\1330\130L\148~c\239\30\132\160\172\157\214c\130\2488~\31\252,\185\15\6\190c\216\158y\169\0x\195\225!\253`\166B\165\165\31ay\1\197=\162gp+\18\11\192?g\145E\224\188\1482\239\22\163L\4,\144\92\198A\224Q\134| \2\169#\140yW\194\151\198\1-p?\154\239\136z1\17\131\30\138JsE\222\235.y\196\142\215\200\248\9\25\231%$P2q!\17\160n\156h|~\128\238\24\12\211\132\3\214\0230);\178\255\21\139\165\207\205hn\19DZqb\209-\167\246\156;qh\28\0\154\239\187j\149n\146$unV\223k\130\240C\1\34\198\28\2@\1889\165\253{6\202V\252R\138\141^\228\238v\214\129\19\0024\173\189C\190\128\226q\185\225n\29\253\0049\127\205\132\211\228\172\9\11X\149\16`=\160\254Y\132e\217\136\199\223I\181Ew\136Q\210\128\234\167S\199\13951\236\244\170Q\252:\155\0223\156>L\132`\183\160$h*\26xCD\170{\225>\191\192c\226\249\19\231Zm7b\219L)Oo\2o\138(\235\13\0106\152\231.\224\207\157*IulI\226\243\188$P\239\1445\176!a\210\186\128\195Er~W\3\139\137\138\149l\224\152\146\200\206Ia\200\150\212\215\210O\12\215e\192\5R>/5\221}\181\218+aD\194\186h\206\143\147q\148\156\149HB0LDU@\145E\234\212n\169\165\185\137\205\13\0278,@\183t\212m\3\182\193l\251p\161\153\206\240\192Ob\22\1-\181\145\249}]\131\26\220A\22C\241F\139\204\241\144\208\254\189\129\241\159\166\224'\140y_\226\254\149\218\2517\198\191\229IU\219C8>\172\16\203\214I\172\242\243\248\163\164\170\153z\237y\131\254\208\209\248\92\186\184h\204\15\193\186\216\129\233H\214ve\180\221a\168eU\163\10W\1705\148\200=h\192\160\207\6O\177\192\136\178\205\250\214\136\194OE*AzJ\169x^\212\140\0150\224U\9\17\190!\198\159\3\239\10H\20\34P\154\7\190\227(>\149\211\145\153\0G\2009J\193\168nr*\234\220\210\196\0093\8\132]I\196\216\1950\173\17\168\165,\163\232\147s\137\130u@)k\237\147\192w\157\248\180K\140\243\22\240\0272N\8#(\34\165\145\208\227\231N\252\218\5\0\13\141\11\133\17Moz\238t\130\185\201\192\34\160\251\0049\8\19\169F\132\30)V\206q{\217\221zm\0180\148\1805\176\161\199^\250|\19\248\150\168\222\92\193\207\7X\158d\147\215%\227_\209\254*\254\223\8\140?\235\28\190q\229'\207\234\232$\226\174\239\195\242R<\28\233\202\215\152V\133h\250g\154&\165m\143X\243\217\192\176\238\200\28p+C\238\19\157\195\157N)3&R:#\6|\176C\169h\131\150\235\10D\14cy\190N\228\149^\255\155\29\128R\29\27\192\223\144sRl\166\209}\248\206\211\175R\208\154\169\152\214\247\170\2369\185\201\153\10\181_B\144\190\1683\127\197\132S\202Z\187&\241Q\151\252\210]\192\185\160\221\27\192\25rV\1960\141\24K9\191\221bj\15\215$\16]\189\181\246\0\1604\156=\2449(u\242\189r\178\203R\26\153\200\0139\133\229\12\5kr1\154\13#\170L\176\169\27QLGu\194:\226\146\34\146\175\136\1@\234\0@\234Q`\133F3\164\199^R\238\150\197u\135S\251\174\4/\175P\240SF\188+\198\191V\199\252\141\241o:7>N\251\175\254\236\249\152\162\173k\203\177\184>\195vTl\182\0315\174\34@\224Wb\194\169\202n8\16\130A\227\9w3\228v\210Z4\2449Ys\169\220\179#\228\252T4\29?\146\181\216%Y&`\16\207\137\4\26\209:\252\1453UYO\1453\159\4\254\175T%\242\160Q)L\160+\9\217\191 \239q\9#r\225\132]N\158a\255\148\142\223u\224ee\173\181\206\201\25\224}\135\162\204;\218\237\240\3\172J6\243\172\156De\180\187\228\231o`\248G\198\156\174\167\2086rK\237y\213\1\135P<\1|\190c\148U\216-\182*_\207\201\249U\217\212c\192\239\2008\239I;+\163m\199\161\185#\181,\130D%-m\130\139\182\154yI\240\29\148\5\244\249H\252W\157\2393\140\24859\23)\216\18\170\191\230\196\252\149\241\143\34C8\237'\188\209\133\218fC\209\174\13)\148S\151\182;\232$\181\157;\17o\175\222T\29y\129p\15Aw\154\206 x\12=\166Y\221\203\132yR\2462\2286\20{\129\02169N\193:\154!\11|\141rH\201A\7\204\17\137r/\2\12U\194/s\12\208\173\252\92\150\255\135\142\227\173>\227k\210_\177\129\173\133_#\199\9k\145\19\221-\225L\181\222\198b\19#\177\193\197H.C\7\207\2332\9X\2@\245!~I\193K\34n\25\10\8|^j\169\187\183i\22\137\29g\129\167\152p\162\165\149\174\16\188\20I\252\11\17\201\132\222CGb\181\237\254\238*\240\170(\211\22\132\2\237u\178\177\174Qe\192Ir~\239\212\131m\160\178J\232s@\22\199P\0nQh\213M\0294\178\186)\175b\2495[\28\175\19;\165\193W5\255\141@\242;\246\202JmI\239\213\222v\92u$\229\20\31\167W#\222Ko?2kiO\24N[\155\139ho\226\178\155l\214\173m\215\220\177\220e%g?C\190(\189\18\247\201\235O\201\26{P\156PW\248\92\25\219DT\159'\229\249\161\132\6\183\5\0002\146\144\160\26\238rF\30\23\229\185\7\228<z\219\252\205\208Vry\2239\231|\173\178\214n\200\11\159e\204\1792!%\241\228\139e\169\240+\242a\231#\232B\135\193V\211]\158\199\242\166\228\14\140\183\255\187\230\27\148\3*\187N\186pJ2\236`\14\158\238`,\211\142W1\252\3\150\177\183@\203\165\245\160$x\22\167\132Ha\179\140\2~\198\22O\2131})\236\217\8\212~\155N\198w\226l\203u-\140\255\147h\216\226c4\138}\152\189\5c#\199{\173\9;n\197\169b\12]\226\179j\141\186\27\150\12\185\157\1\255Y\24\223{\24\158Ds\1714\240\28\152\146O\200\129g0\28\241\214\137\230&\224\7\206\20(:\214\172\17\197e&\189\2]\235;|\238\130te\158\145\161\161\151Q,\2\255D\180\9*%\231\191\161HD\1629\9f\204\151\23\167\212^\191/\25\207/\9+\184\201\9\15pz\197+\193EEy\22\129\199Q|\133\132\211\148=\237\235\242\179\253\0183\187\6t\9x[\168\210e\241\164\203\148}\241\183\8\19I\4\24&\130\152Z<}\26xpC\247\174\170\238\235\238GsQ\180\236\238|\184\251)\251\178u\132\138\199\26`\170\247\187@\206a\10\214\133\198m\6\0\224\26\255\200k\242\184\190\140\127\154\209~\152m\170\175t\11\183ur,J\174\186m)O\149\132y\186\174H\249z\19\227\141U\215\209\225.\166.\243\150\10\199\1\23\4\0&\20l\145q\132>\231Q|Y\180\30\213 \147\2026.\2\207\145\241Jp\254\9\5\239\208\227\31)\135{\14\1668\23\29\12\129u\19\144\23\197\30\22d\253O\132\157\188\134\225\4\5\171\226\92\138:\20W\188\206\144/\0017\167\172\240l\176MSXsm\134\22\148\18\198\215E&y@\232\203>A\184\203\18\251\24\209d\223\23\236\217~\192A\201\204\153w\231\26\206\6\240\20\5\167\34\237\173\150\132\185\186L\226\150\239\202\144\229\160\147\221\213\145>\130q\16F\244\131\133\249U\185\152U~\225\14'{\27\11?\140\188\182\26\216\249e\1\170\12\248\7\198\188+\9\189\173Z\214\219\148\248Fu\157\191QU\22\142\178\239F\24\182b?\161\215~\148\243p\183\4\199\19<\217Z\249\152\3\0194=Q\212\165A\201\172-\247\174\214~\9\206}\25dz\169\254\27U\147\214\152\147\192\251\158\22D\177\0(r\206\146q.\232\21\160\254\219\134\255\199\128M\161\246\213\4\164y\1\132^\135\195\170\18\242\191\150pW\201\239\14\129\203d\156\150\4|\17i\230+m\170<g\149\146s\185\163\1331\236Yn\0309k\140\249\0-C\27\195D\140\230\28\9\23\157X%\252\0\177\231\0^$\231m\217\185v\18\180?\22r\174&8\199*+\127\142\132\227\244\184\155r\164\244\188$\224.\0088m\201\223\169& \29\146\243\171\12|I\168\220E\1\135[\2\253\245H\1342^\18\160[\195pAT[}z\220*\249\129\12\203\249z.\159;\162\202\214\25\254R\31a\156,\239\181\27Q\253i8\154uT\138f\181d\156\170}\0\10\138z\255\192,\186\229Z\1879\173Qz6NH\9\224#\6j\132\29\151\181\253\178\182n;\132e&\0248\162\157&\171\23\208\252\222\27\25\175Y\18\205\194!\249\127W\224\245\127I\198k\206\144\16W/PD\27\151\34\29\163)y\141htl\227\212\0116\175\236u\204uO\29q\198\0229O3\224\148\176\129[\197\192TGR\167,\147\229\252\134\156\181\218P\252\15\2296k\196\21z\5\235d\156E\241\27\209R\187e\19948\215\179h\246HHS\221\152\221N\1783L\224<E\206kA}\182\144\197\133P\185}\192.\20\143\144\240\186\8\167&^\223\190\219D\197'R\222\251\172\3\1\142\92\214:\27d\21\210E\23\1473\183;\232J\150\217\147\189\9\141\212\245\1493\148$\171\2439\229kc\250\148\162\197b}\0H\1301\224a\243\213Q4\3\153&u\179\132\2219\1347\24\243\190\183\211\179/\184\171\214\155\2235\218\6\0\155\146qy\234\182\205n\211\139?\195,\141\0\128?\215\188\2247$\188J\143\253h\14I\238\224\214`.}\6\188I\1983\245\144K\127\92\147/\132@\16\190\189\185\164\171\127V\209\157s\221\152N1F\243\188\131\174\1779\251Z\206\239\231d\28v\250\241\199\193\5/X\2299\150\153\7\254\13p/Cng\139\19\206\141(\166x\247X\162m\6\10\31\159\13T\251\227*\167\142\222\236x\220\181sq\227\157\27\199S\194\200\192\153\141x\158\140\139\228\172\214=\253\190\194\212t\12\13\241C\128\248~\0\254\230\176\19\206\1ox[\188\251\205H1\0\136\205\138\8\187G\197k\182'\242t\129@\218\249\240\203/\141\182\191\244\202\23Q\156\144\142\185E)1\170:\142*\165\137[\129\241\199\202ba\207\246\180\230\135\246\207\253\141:\134\20l1\228g\34\131\222\21,\164\92\244\219\191b\204\203\173\201<\190\130\176\156\22\179\206\179,\2420p7\9\127\196\30\10\214y\153-\222\142\212\220\181PR\151\165L\29\2248;>\22\16\168\0\8\154M3\149\243\189\146m\197\148L\191\162\222d\220J\254f\5\205\0048\192\28w\176\193\150\204 \204\2\131\239\26\217e#\186\146\144Y\167\193\230\176\225\128R_}\219\30\11\23o\196k\183-\163\236\235v\169c\234\141\191\135\187\27\231\251F\149t\236\245\230\2079or\5\190 \1619\201\137\19/\251\155:4\141\16\177\137+IG+d\216\34\153\6[q7\211q\7\28\146i=x\227\1833\2060\225\92d6\159[\178\179N\17t\158\253\252PX\192Pr\16?\225\28\127%\226\164\1377\221\199m\175voR[17;\174\172\232\137)\194'\237\209s\191\217k\200\2\15\176\151\31\137\16g\0298\202\152\231Y\225\133z\10r\152\192\142\179\191\184\1649l\230ilFy\10\215\134it\27}\247\166-\181\4;\149\210\159OAmG/\188\127\210\211v|\237\5@\224\211\154\176\135\220x\173\198n\162l\18\217\155\158m\6 \232\2320\9\213\234#o\212a9\151\130\6$\31e\195\193\156\237\222\6\164\92\186\197e\254\158]\172\162xX\146\140_c\1923R\1421\226Y\250\245U\174\186\244\145\27\168d\163\10\21\209\215\207\142+\197\10\2209\6\190\190AE:\19\173\211\133\191\193\17\10\254;\251x\23\205w\129\135%\139\255<9k\142\2345\143\24\160\141n!G\203\134\252\22\2238\3\8\231n\228S\134\196\152\200~\17\2\0\200\30i]\241hC\139\186\0\161]5\240\195\130\158\167\165ob/w\208b\238\128\192d\202f\148v\202x\174X\195J|\154L3\245f\224|\157z\163\160|`\1548\1604n\245\13\184\195M6y\131\17\239\178\196q\0228\4\220\1952\127\193\128_\176\198\139R=q\23V)\135\178r\173\171qP\229u\223n\208\199\236\184\178\250\134j\220\150\241\162\245\170\211\165\218||\147\215\2018\199\28/0\207]L8\207\132\15d\228\151\137t\200\154\206\28S\232\188\226\221\1511\0\176\209\233\196!\224\196{/hB\128\163V\237p\8\166j5d\196J'\221\189\2431:c;f\14fS\226'\166L\142Q\173\228N;\151\17v\143\245\156\0092\1373\17\169:\175\1373;\207W\235\181\233\92\149\200I\24p\27\251\249\11J\29\249^\224\0289?\230\2\127+\155<\228^\169\179a;\217\20\239afv{\213\246zH\130\158\149\180V\5\186=\246J$\185U\183j;\238\142O=r\165\199q\199\170\34\137J:6(1\219tYvM\236\174\149st\170\189l\16;U\20\21/q\162\234\18\139m]\188x\2055Fg\170\17d\1963\150\157\244M9\137\158\246T\225\2160\137\170\26\16\134&\218\155b[\158W\184\25Cl\19\137&k\92\138N\250\1409\205y~\204<\191e\158\239\3O\144\242\24\3^\198\240f-\144\178\146tj\190\174\166\192\132\141\166\230:\219\20\229\211\204\12T\29\152YG\201\216\132p\137\2203dj\178m\181\161G\18n\173\169Gm;\210^\194\146\150\241\2119\218n\187\249\150\241\1\185*\253\144\26n\213\138\153\92\212\156\22&\236\12\205\226\23/>\234J\5{\160\171\0\28\1487E5\140\1854)\214\217\179\222\167Z\182\197N\252R\138\241z\23\148\1475\214\152\154@\142x\135\9\1671\140Y\228.\224>v\243g,\241.9+\172\242\34\19N\215\231g\228\253\180\231\235\155J\182\157\149\8\175\210a\188\236L\147\2365\245\92\197P\21\218\30vb\167\14<\217\222\177\18\2173#6|eZ\183\229vk\197\166W\160\169#L\0266\165\150nT\11\223\213tL\146\217.\9\166<L\13/\148j1\24]\239UW\200>\241\241\25wD\135\135\196{\243u\189X\180p\6?\193\7\27\188\198\34\207\0\255\22\248\129@\208E\150Q\92\228\239(0\18>X\1\143J\193f\234\157\152\236u\183-\218g%GP\0252\158\236\184=\11\193N\141\189\183\219\222\204v\132\223v\138>\228\163wUr%\183\7\183\1u\10\193\160\141j\219\237\185\190\243\236\183\157\218\128b[\229\31\227$z*e\152\10\194\146\208\19\216)7U9jA\235\145z\227\140\31\207\184\192%\254\158]l\162\185\153\178\171\242\30\6|\139e.2\226$\19\209oW*\243*\156P\245\187\169O\168\177fv\236\92Uhj&k#\219\232}\220\145mq\199\186\221\14Y\31k-({\212~\210m\164]u\215\237'\201|R\131/\148\215N\218\181\19\209v\27\163\18\217\242Y\7Z\8\191\226P\142\11\159c/O\144\242_(\21\145\239\3oc8B\198Yr\214\24\241\22\235\28&\227\178\151\24\188\254:\5?K\218\129\216P\146\216\182t7T\2176\229\234P\168\24\170q\1497\243\180\17\150b\157\146d\17\29\247\2125\197\198-\147\198\232\153q\152@C\237\11\12\27\172\240\28\251\216M\217n|;\240\0294\127\200\128\203\12Xa\142\167\216\226\173Z\166m\163r\225\25\11\184\218\138B\188\233Gj\202Z\191a\238Mz\29\183\144^\157\250\175\157\218\223\190\147\141F\173\1470\242\249L3h\173\217\137Ha\25\241\14g\248+\18\150\217\203\247\208\252G\202\14\196\163\24\142\178\193QL0\156df\240\215\155\136\200^\135k\251\186\7\128\235\185\159\221~\204\172\177\155[h\22\140\145\194\158v\202HU\1873\156c\149Evs\31`\184\204_\178\206a\153 \180\254\17v8\158\29\159\29Gve\226\155O0\7\240Y\141\23ut\227\6\229\181T\167u\2331a\1299\238\196\146\179\201\27\20\172\5\13\30]\251\207\205\142\2171c\0\215\161g0\129\156\212\214\225A\201\17\154\137\196\10\141aB\198o\157\223\205[\251\20\216Y/\192\236\152\1\192\141\6\2\170\22\21+g\187\245\182\154L9\253\7\166\181\197\26;\222Agv\204\142\25\0\92\1515\228PS\16v-\218`K\246\176\193c\214\0178;f\0p\195f\141u=\10\221:\3+m-(Q^V9l\238\136\235\17f\199\236\152\1\0007\142\174<\28Oe;\246A\232\222Sof\252\179c\6\0\159\138\241T\26(\130\230\30\213\1705\207\134\129\204\142\25\0|J\19\132n\183\226Nz#f\199\236\152\1\192\167\178\203\236S\163(\155\0293\0\152\29\159aE\217\236\1841\15=\187\4\179cv\204\0`v\204\142\2171\3\128\2171;f\199g\233\248\255\251R\247\176=\232&W\0\0\0\0IEND\174B`\130",["lightning_3"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\1\0\0\0\0@\8\6\0\0\0\245]\169\190\0\0#\182IDATx\218\237\157\217\147\29\199\149\222\127Y\203]\186\209\141\149\4wp_$\0137QC\173#\1373#{\20a{d;\28\1587\251\201\203\171\223\253\127\248\217\142\24O\200\150-[tP\20Ek\23=\220\9\130\4\1\18$\1\16\0\137\189\183\187Ue\250\161NUefe\221n\130\0\9\144\149\0177\238E\163\251.u\243|\231\156\239|\231\1642o\26\190@K\1\17\10\229=\142\0\133\34\146\159\213\247\229\227z\25\12\26C\14\228\152\234\150\1\26\131\0014\240\133\186\176\221\1866W\242\5\250\172\165\145\2077x\223\240\149\252\174m\252\197\207\140e\236%\184\168\206\240\187\213\1\192\213\233\249k\227\175\141;\177\30\199\2428\14\24\191B\17\147\176\157\132\29\2048\203\148Sb\236e\132\160-\211\239\128\160[\29\0\92\133a\127i\232\177\24zR\253\187\254y\228\1Aa\2041\11\236\228\9\22\248&k\252\1463<IN^E\0196\200\152\206\248\187\213\1\192\213\22\246\199\18\218\151F\159\202\227\196\1\2\219\240U\21\250C\196\144\5\238\2\190\1936>\226<\191B\179\142\177\140\191[\221\234\0\2243\245\244\161\144\223\245\252\133\177\167D\164\22\8\164\214\255E\242\12=\18\150\208dD\244X\230k\192#@F\206z\245:\133\199\239\140\191[\29\0|\2309\190\235\181\149E\244\213\198_\27~J\204\34C\238&a\1371\199\209\172\163HIXf\145/\177\192\227\192X\158\235[@\12<\197y\158E\179q\137^_\181\220S\17\141\225\251nu\171\3\1289F\175\170`\221\245\252\145\229\221\19\20=\34z(\18\250\220\200\30\254%p?\19~\202:\7X\224^\6<\6<\8\220b\189\20694\127\199i\254\7\19>\144\178\31\146\239\155 \239\224\254\188~\143>H5\255\222x\207m: \232V\7\0[\169\231\215u{e\25\127l\133\250)\17}\20\0091\219\128[\129\135\232\179\141>'\128\7\128=\192{\192S\192\14\224:\224\143\156\225gL8\129!\195\160i\214\251Ue\222\198\242\238.@\217\145I(\1300U\137Q\201\243w@\208\173\14\0\130\198S{x\188{\183\188g\231\254=\20=\20\177\24\241\134\24\213]r;\11\252\146\17\207\178\206\235D\244\137\217\198\132\15\152p\210\18\1i\143\237\175\223Wa\188\198\9\241\221\146b\228\1\152\242\140_\163\208\22\200h\235\245l\237A\183\186\245\133\0\0\0210\158(P\206K\2%\1898\144\2\164@L\202.\224zy\238S\192s\140y\153\17\135\152r\26\205\8\205\12S\2212\10\245\159m\252\170\34\14\203\176_U\225;\141t\164\9Pm*C\237(\12\17\229!\2/\157\218\176[_\0\0P\13\175\239\215\241#+\180w\25\2536\16H\5\0\34\250\220*y~\6\252\31\206\243\0112V\209L\196\8\221\144\220T^\25\203\171\151\188\131q\34\2e\193C\19\176|\205\129\1734\172\165\197%\232\1487\1360d\150\210`\179\148\160\3\136n]\147\0\160\26!\178k\204\169\24~\175\10\235#y\92\3Aid\2023\184\164\170\12\244\185\1X\6\2060\22609\27\149\12\1844x\156P\220\246\234\1651\155\185\229H?b\241\181\0078\0P{}\205\20\195\20\195\12\205\20\205T\128JI$\160\130\0`Z\8\197\142?\232\214U\14\0\170\165~o\203vc\171\140\215\19\195\239\11\169\215\183@ \241d\190\197\243\197lc\129{\137Y\1960C\241u\185\6g\200YC\145V\158\182\169\238+=8b\248\225\252\222%\254|\5bbE)6\8\148\0P\26\255\12\195\20\205\152\156q\245{\5(DVZ\224F$\245;2AR\209\5\130\14\12.\239\2225_T\0P\1590\220\156_\190+C\230\176\225\15\172[O@ \181\12\213\141$\150x\148\136\191\1\150\196\155\14\229\254 \1541\17=4\160\200\196\232\242\202\243G\34\8VU\20\208\222H\228\167.\225JD\1\2.ph\1\128\137\220F(6\228\190\4\129\216J\11\180T\10\154\161\127m\240\218\34\14k\195\239\8\197O&2\219<\2372[x\158\16X\127\170\169[r\25\5,\151\34d\153\199\234\2519~\155\225\219\183\130\220\235q=\3\246\0019\25\23\201X\1970#\226Q`\151E\216\157\4~\207\136\23\228}\164D\149Q\232\138p3\196\194\9\24\11\172j.\34\34\153\211D\20\6\128\146\171\136\217FDJ\206\6\154q\149\247k&\228\172\163\232\145;\169\205D\34\129,\24\1\212\6^\27\190_U(\254m,B\177\139\10>\174\192l\171\198_\92a\213\2\2\155i?\1748\24$[\190\0\225z6\173ul7\0315-\245r5\199\240S\167lW\24\191m\236Cb\134\213\227\242\247\23\184\31\248\11!\247\12\9c\18V(\202}7\201\251\200\129w\129S\228\156 g$\239!\173\160\1614tCR\177\242\190\241\151FY\2\143\205;\184\196e$@\145: 0\224\203\192c\192\0008\13\28Es\140)\167\200\184`}\238\148\92n\1381\17S43I\25LPH\228\242\23\246\220\130\178\154\160\173\8\162\211\26\204wL\4\202\182\202az\252\235g\28%\8\158\253\1689\218\15\2559\174\232w\162d \136\10zz\223\224C\185n\27\2\26/\228lS\203mn\248\165\199\239{\134_\222jQO\159\175\1\127\6,X\175\217\6T3\249\191\243\192~r\2463\230=r\214\172\210_f\137~\176\154\138bGR\236\242\13Q@\130\0289\229\202\136\148\132G\128\239\130\128N\1896$2y\142\13^%gMn\235U\148PT)f-\17\0\213\207\235rb\201+\20eL]\1493mP\208\222\140\3\211\25~\235\204\8\229\13\137\1933~\237\237{\213\226\248B\128m<\226\153-\216\210'\2\1288\128P\180x\177(\0\4\254Ep\167\226\216C3\92C\178\203z\165\225\247\172\92\1906|\215\211\23\143c\6\2\20Ca\243\31\7\30\178\242\222\168a\20\243\163\151\11\192A\224 \27\188\206\140\243\141/\179\238&,\189x$\239yH\1942\9\187\128\221\242\251g\201Y\21&\223X\169@\143\136\135\129\175K%A\183\228\151#\224\1272\2265r6\200YG\179A\206\168\170\14\216eIU\209\127\198\243\252\153\163ep\193\173\188\255\162\3A\184\220\236F{~\2336\10\10\184p\174\191\11\0\174\13\169\6\23c\170*P\173\3q\159K{\17\223'\6\4e\14\154^\192\227\251\232\23\7\0317?\136\14\136Y\180\7\10~y\2046\254\190\23\226\215F_\131@_\26y\150\232q\11\240%\224>!\246l\227\31\1o\3;\129\27\197\216\182\178f\192KLy\134\9\0318\225\159\205\228G,\208\231n\10)\241\245\20\242\225e\203\163O\128\139r\179\27\135\150\129}\22s\172Z<I\4\156 \231\199\2048\139f$\17\192\4\195\1962\92\227\245\23`m\164\2042\252\169T\22\166\206c\211\136vrO\233\248y&\10U\203\176\24\183y\140\198c\187\186T\27\177\191\231\155io\20P\129\218\222?\247\190\135\204\2r;\165kK\179\183\10\6\170\6\128Cf\219\28\181]\29\194\170\138\232j\19\177\216\225K\238\205\204k\150\172\236<\218%\247J\131_\176\238\7UJ\144\178\139\132;\197\240o\151\252\217\246\240J\228\188O3\230 1\3Rn\18\16H(\186\251\198b\160\187\128;\228\150z\6y\18x\150\17\251\209\204\156\13\144\178\131\152\239\0\15\7x\20m\145\140l\194\22\151\175\245\174\188\159\235-\146\178\252\255g\153\241\188x\242Q\21\254\235\170\20h\188\141d\167aYe\228ueaR\129H\253\239\18\16J0\200\189M\247y\4\130P\136\31\238\26u\203\203\169\229\4\149C\186\214\196l\238}\02386\229*@K\145Y\153\158\205\26\160\172\29\5j\30\1368L\128H\244\185\135 \8(\243\182\217\211JZ\185\242\218\180!\185\245\135e\214aL\214@\179:\164\193b\199Ke\222@\194\250!\17\11\196r+\192\160\8\177S\174#\230^\224\203\192\205\214k\219\225\190\1\222\198\240\12#\222\147M=\17\17\141\159\162\128\34!e\7\11\220\7|C@\197N\0192\224\21\224Mr\206\161\217 e\183\144\140wn\209\224M\192\211+\235o_\6\14\200\191\251B\10\222e\253\2059\224Ir\206`\200\171\10\128k\164\134\152ER\246\0\134)\167%\253(\211\4\27\0\198\206-\23P)*\16~T\144;\222\204\4\9)s\13\15\138\177EZ\1377+\162tJ=Kc\210\179\202\183\145E\254\213)\151m\172.q\236\234Y\234\190\17]\2414.`\219\160\156\5l)\20\17\152\214iT-\149\8e\2225\251\2\225I\228)\214\18\167vm\3@\137d\2250\198\191\217\249tli\243]\227\143X\168\154p\6U\152\127\191\228\215~\152\92\134\237G\128\3L9\200\140\179\149\144\166\190\144\153\151\130\184R\225\148\157,\242#!\230\140w\161r\225\8NK\168\191'\240;#\9\247/HT\176]\194\253~\224\235\200\133||\5\205!\9@\19y\206=\192?\20\141B\249\252'\128\223\163\249\200\234\15\200E\146\180\13\197>\185F7\202\223|\8\28\198p\152)\31\146\179am\166R`\180a\165\21#y<\150\200`j\149\26\243\6\0164\189\140\153S\211\190\22\188\190M>\247\173\219\208\225\162j\0H=\192\215\129\208=\0926V\149NEY\21\4\237\168?\1818.SEg3\7\8\236\239\164~\29?\205nKw\28@P\230\168\249\147@\254\147X\185n\210\18\10\197\1R\205\246\254\246\155\158y$S\25\1\164VyoH\204\162\128\193\18\3\238\2\254\4\184\7\216\214\226m\215\128w\196\240\143\144q1\224\229&\1587\195\169<\212\161^\196\144\187\25\240\239\172r!\30\208\248\155[U\134\12'0\172\162\25U\19\133\34\150\4\8\0208Q\200\148\156\179\228\172\0046GD\1967\129\175zi\205E\224yiZJ$\245\185Y\162\133]-_\250\26E[\243\219h\1423\19\197ci\232\133\247\223\176H\198\145\144\140vj\208\1406\154,wH\128\244\169\213\178/\209\248m>\199\1758\217\149\166\1949\169Jq\234\207\139\180S\223Y\229\232l\0\240\203\198\133\254c\17\136e\172\92i\204\211F\170V\236\223Pd\230\2435\161H\141\205J\248\202\1564\127\21426+\1774\247\169\211E\167\170RXq\161\10\196\218\168B|\191\153\197E\175\26\21\235P\171\188\200=\250\220 \249\245\131@/\144\223#a\241\27\192[L8A\206\154\0\206\184\218\2005\0L\173\188\214Gdw<X\204\34;\249K\224\159\137\247f\19U\215Q\224W\2048\229\228~5Jg\129<\218N\9\34\143\12-\0006e7\138\127\228\1Q\217\3\176\34\215\165o\241\15~D\20JK.\10\175\241\30\154#L8J\198\154\24\253zu\211Ud`\167\4m \2084\244p=\252\179\212\23\1689\198o;\160~\131{\170\211\208a\5\18\3n%\226\14+\178+\247\230\0\248\1361/K\5\9\143\239\170mj\200\151\129?\149\239\241\13f\188F\198EI!\166\150\19\155XNl\26\224\7\218\128\128\22\0\136\154\0p\218\252\181S\223v\135d\218\179\243b\25\151\181\157\148\189\34\180\185EX\246u1\134w\152\241\145\132\156>\179\172\3\130\154\164\34\0\139\139{\7\240\231\194\172\251\249\189\150P\248M4\135\153Y\237\186\197E\218\168<Z\169\161\175\149u\185\5\0\202c\244]\178'e7\219x\144\148}\20\131@\254T*\12\198c\238\15\163\249\5\25\231,\222\195\206\217B\200\172\27\134\225\138\132\234\2058\2246\224\7\192m\1\3o#\28\203f\1618\192?\2169\224:\240<\19~M\198\5rF\149\214\160\140\8j\16-\155\1462\143\208u\165\198~9\203f\183\253\255\255\236\24~\191+\212\247\248\11\196,\138\241/J*:\144}\177G\180\27\143y\206\193_o\144\243\11&\28\247\210\233\152\136>)_\5\190g97\128\227\192\139d\188-:\148\137\197\219L\131\252\140\174\246u\136\180\213^\246\175\2CrE\9\152\178\203\10k\148\23\22\151\6\162H\216N\204\195\20\19sv\7\4,w\2_'\229\4)\199\196K\175\162\197\203d\172\136x\165\14\171\237*@\202\253\192\247\229\226\218\27\190T\237\29 \231]2.8\23\1666\248Q\21\194j+\151u\195\127\227\200s\253\252\207\208C3e\1989b\134\196lc\7\167\128\127!\159\215>\4\164\135\34\170\192\174\206\219fs\12F\183\176\195\1975\1757\228\2\27\28\166\199E\18\158\160\24F\170Z\200\172R\195pX@8\1462\227\237\146\26\168\0`,\2\223\163\207\16\197/P\92\172\174C);\206\5\144\148\128hA\164\214@\218\0043\151\1522\228(\11\248k)r|\133\244\5mb\27\229\17p\137\92k\187\220\92\26\252\162\0\1926\1\132>1\203\244x@\28\193\205\222uT\129\170\206\151\136\185\142\5\158a\194a\1\249\152\152%b\190\13<Z\165\14\245s\220\2\220D\194\251$\188\11\156$\231\180\164\180#\139\187q\203\182\218\139\4\220\8\2058\242e\21hp\3\148Y7\255\161\250a\161K\239W\243\238J\244J\184UX\242}\129\205\164\156\208\186YS\159J\217\237\0294/H\215\157\219\226\27s\27\240W\18F\217\225\254\25\224\15\130\140\171N\147Lm\236\163\170<f\231\253\245\197\202<FVyU\8[\210\219k\232\17z\92\199v~\8\252\131\0\242\255\1405\158\150\215\154T\30\211}\237\188E\28eG#\182G*\189\209\0341\3b\1823\168&\18/W\28B\161-\152HX\127\144\153D\34\165\183K\216\142\226\22\217\1807\8h\135R\170\231\153\241\0123\206I\255\193\134x\161\13\235Z\206\188\207c\2\236\179\2466bQ\1902\158\234\240\242\31\159\166\130F\31.g\219\223\241P@\2226\250m\18\5\12H\216A\143\187\196`\239\241f<\170\150r\174\29\181N$M]\147\235~\131e?m\127S\174\169\128\250\9\224U&\188oE\211\182\174#\243RN\27\160\141\211\169\234\170\27U]\6\28\153\255(\181\242\251%\239^\144\205\181&\247\3\17\218,\204\9Ei\1\6\223k\29\1~\131abu\236\245\164\172v\147w!\142\0\191f\202\137\202\184m5\156\205\92\215\30\127\226\133I.*\218\225p\179\212\233\170\17k\15\209'a'\203|\141\132\199\228}\222.\249\247\147\92\228'\150\225\143\156\186\186\159\0104\243f\187Y\200\141\0\202\144\180|\15)\187\133\241WU\179P\233\5j\1316^\239F$\227\205\151\137\217#z\135\135\229\187\180A\224MI\9\142\144\177Z\25\198\132S\1409*\252N\230\17\185\4<\127\222(g\149\21\24\155\188\10\165D\159\252\220\7\213\210\157\153x\181\253~%0\243\141\191x\188\196\128{$\212\191\219\210\135\216\251\254\132\168FW\171)ME\218\250\136\21)Fs\164\242J\156\226\138T}\230q7\235\226\4\247\163\25\201\245WD\164\24r\137\1723\139\128\215\155\12\163\245\34\0c\254N\216\246\2517is\212\30\251~Rnk\194\3\236\19!K\178\201\7?$lv&?\187Od\188\246z\21\205\239\152q^\12\191\204O\215-\230\186f\250\219\242#\1309+\13ys\147\248\172y\137\146\1\142Y a\137\1\251\24\242o\196\152\222b\198OXc\191xP?\2\201\188\174=\159\12+\191\140\18\128\250-Lt\223\170\188\196\1291b\198\19\5E\129iI\197\231\234q\143D3\219=\16(K\169\167\133w\216\5|\4\252\154\21\158c\198\153@y\11+\228\180\203\191S+M+\203Y3\143\197\254$\209\128\10\200\211c\15\212}\13\139_qZ\240\0`Q\188\254w-\130\206\223\247\171\192\203h\246\147q\222\225\184\10\14\235a\224\9\185\182!\2\185\180\175\243\192\11B\204\222(6\176g\14\191c\128\215%\21^\2\246\202\247c\128\131d\188X\157U\17\214\7D\178\175R\159\31P\198\152\153\24m\27\147l\163H\14\188\10\188&\228\215\180\250\128E\200\186W>\208\162\220\150\133HK\189M\255\158l\180\30p\175\212\188\203\205\251\6\25OY\0130k\214m\195\138\0\198\213FsK\142\185gt\186\165\17\137\192\156>7\29p\13r \233\208Nv\243#\224G\226I\1431\227\191p\142g\4\141\167\21\131\238\19\144\166\21\0\252~\8w\206A\9Fu\211\145j4\145\184\207\25Y\13K=\167\166]t!\222\13\252\208\210U\2329Q]\6\188\196\136\1592\225X\139\216D{D\232\180!6r\245\0053\15L\244\199\168\22\2163\30\226\150IK\238\224\21?\181s\9\191m\2\238\203\164\252\5\240\181\1925\185\0\188%\229\230\19\242\25|\2\174\200\245\135\220I\196\159K\148\152z\14\209\8O\243\130U\205)\5`{,%\232\14K\225j\188\158\131\144\147~\27\248=\25g\172\210cOJ\141;\228y\175\151r\186M\196\163\1401\198\251\176\19!j|O\254!\240\7\166\188)\155[\7\154\19\168*\7\245\6\190SPq0\231\3\24\171\214\253c\198\28C\179A\198\138\24\254\170\213\0137r\234\251:\232U\242\1502\20s\136\1628@\12\134\166\14\245\233\177\151]<!\229\194\221\192\127\229\20\255\137\25g,>`j\17g\225k\213d\168\155\17H=\197\216\30s\214\230\253\219\0\192VZ\14\165\202p;\138\239K\152\27\205!\183\202\199/3\226\199\2048\23T\152\25i\179\174g\25\140\26B\163Pi\214\173\208\2329\253\240\237\164^\179\139\212\158\254\156\6\192|\2320\2531CR\190i\137\192JG\184\10\236\23\195\255\208\19\150M\131\250\146\194\2v\211\231Fb\182\11\177}\135\0\233o\209\28\16b0\149\223O\196\171+\137\166\149\252\251^\17w\249\220\131i\9\241O\139sVV\132\176]\156\148\218l\30@$\2\147W%\191\233\11Z,\201\227sd\28bf)\209\92\150\27\7\1375)\17\19\20#\34^#%\145\242^\220R\6*7\224\11\140y_\136\168\0212V\197\248\203h`\20\8\249\2439B\1496!\138\17\25\166{\160g\221\31\175\209\213\227\154\201\142\228\179\143y\159\21^d\153\239\1)S\222\177\164\183S\207\211\229\129\190};\132.g\16\22\172\185\1784\20\138\20\221\152q\24\1814`\185S\136}0\137\24\160Y fL\196\144\13\14\146p\138>\247\200F\187#\16\186\218\4\239#\12Y%\225\143R\14^\146\253\209\3\2063\227\140\148\0207\136\152\0171D\179AD\143\188\26j\146T\0\235G\0025\183\160[e\173\205r^\234\1f\191\146\239\214\160\2216HfX5\156\21\220\206\183\27\141X\240\12S\142{\194\178Q@$\165\29bY\179\193\148\147(R\182\179 \209\128\1.\200\144\151\8\195H@\249\1\225eRy\205c\192\135\24~\135\226\164\164\199\203s&\18\149\239\249:\225\210\8v\232\182\180\240'\192\175\129\11L9@\198\249\198\168\162\166\182\223\239\30\171\235\217\245\151\226^p\195\223\211\163'\23\185m\8\201\171Ly\174\242\250\197\253\170\149\255\219\30d\182\137Bm+\196\146\9\0\129it5R\13i(\194\220\136\92\230\15,\10\186\30e\1577\1899\2\254\251\203\3\10-{\148\132\174R\172\2\0082\153\254;k\180\1626O \14\213\214#\143\245.C\223\177\3\2\15413\206\18\179\159\30{\165\26\243\229\0\235]\174\239\144\242\21\249\14\135V)xF\202ER\217\192\154#\1409F.FY\26aYb,F\156M\2\2346\127XI{\186d\15\131\173\13\218\159\16\213wn\202\17\253\20@\17\243\168\236\203\216\138\132\207\1?g\194\209J\228\230\206c\24[\242\242\220\147\151'\214\22531\25\199I\152H\4\252}R\238\147\148\226\188\132\229\15Y\169\192\14\241\252\167Q\188\130\225\8\138\29\146\150\24\139<<\34\247w{es\31\188\253\217\29\19\235\253\154\2\0.\242\159\173\188!\241\0@[a\218\172\170G\186\242^c\5\179\177\167\167\30\136\231\25\160\249%\3\142\11[\26[o:\19\5\213\27\34U\245\243\2545\139\245\159\4\6u\232O\1686\243\129\192\245\212Z\230\2i\25\199YD\0061SN\178\200I`\137\152mr-\92\213\156\171\163\15\191?c\133\181\198\26GV\2Ax\204\152j\140\143r#\128\200\242FE4Vl\220\1\177<\142\24W\181n\205\132\140\139(\142\144\240\18\3\190Bq\22\226\173\129M\181+p\237R\171G\226A\34VX\2247\140\249{\34V\171(\160t\14\154^%\2142\1\173\187\171\0270^\3Y\236\17z\3K\193\231WO\220i\209\145\213\212S(?\31\176\206|,\141\127\5xJ\140\127Df\13d\169\2311L\172\1+\186\5\0\138\215\217\224\16\203\252?\145v\239\144\155\191\142Y\19\171\150\132G\219\133\226\140\16\236~\185}U\170\16\199d\174\196\222\22\142kC\192\236C!\236\207Y\146t\141\193(s\218\252\147\150\1\31\166\193\238\250\147r\92\182\209\245:\254\20\159\154\201\182\155!\180t\184M\28)\175;\1g#\192\172\231s\152\245\2035\146\188-\207,\194\241\132\157\236\229oHy\1565~\194Y\158\148M\210v\141\244%\140B\143\2\165\174\208\20Z\211r\16I\28\152\183\2086S\177>1I\17\211c/}\30\150\244\224\182\128\244U\205\233z,{\31\254;c\25\184Z~\175M\165\161\175\157\152y\189\240:\208A\218\19\145\206\130W\206+\213{\165\188|\145\132\237$\236\150:\252.\241\182\145x\228\219\229s\217\198\2553y\207#+\5\181e\210\1816\130\198<\6\255z\151\3knf\200\29\244\171\182\244\189\194\29e\192~F\188@\206\136>7\147\242\144\148 w{\21\129\153\245\29\24\224\215h\222 bYR\136\219\5\200V%\157/R\137\140\243\149X\173\169\2104e/\0\129pAo\210\225\151{\13\15\254\128\143\1907\206\203\30\219\29[=\236\153\200ym\129\207\134\163\234+\181\208\237\198\127\229\218E\221\195<\18'\31\31p\7}n`\196\187r`\232\204\170\205\135\187\232>\222\153\8\180\206\160\11\15\131\8\157G\208\214\244\210\252~\234n\183^\245w\9;\24p\155L1z\204#s?\20\163\185\222\227\15J\131z\147\156\167\170\238\195\26\212\215\173\239v\28 \2152\7@\235\21{\181\252\5\167\140W\202x\135\220\133\226n1\250\189\242\222\250\155\148\1837(&0\29\144\189\183\234\1\128/\143\206\26\228ks\244\187\223A[\190\239E\18\201\2353\206\203\188\137HDqC\22\184\159>\223\149\210\2509\224\0\154\139D<.\145D\4\188F\206/\171\200=\18\34Q\11w\166\171\1611\225\241o\18=&\2048\239m\182&\195l\156'\200\130\204\182\189\225\234\1763\1816WZ\157\202\235N\231\201-\169\163\173\244\155x\140\241\172u*\202\229_u\224\223\156\165o$D\141\24q\136\17\135\172k\163\157\28\246\210\162\147\146M\159g\248\243\14\2\169[L\155\188BNT]\203\226zGL\156\158w\151=O\133'8C\194;,rHt\236\229,\132S\24\158C\177]@\224AI\3\202\247|;17\3\31\200\166\141\132\3\232\0195\0`\226\137\168BCO\34\139\208\27z\34\158\5\18\1823\224qa\243\151Z\234\234\190l\184T\237\253\92\134\191\212\158?\11rP\205\238R\127^\164\157\10\232\202!\198\192\136\220\153\8\0205\14\176\201Ye\1989R\222$agUU\130\136\1\167\25pS5\15\163x?\153|\223\231\28\30%,\31n\164\164\137\180\1642'\5\208\129!\147y \172u\2033\197\230J\209L\26ME\205a\10\153\1951\212)\193\180E\130\250i4\148\212 `\207})\211\29\19\24\135fGL\225\178\223\165p\19\225\227>\230\29\1\230\130\135q\14\24\205\201\4\12f\168\202\235\166r&\130{\210\146\182\134bd\24V\248#\139\92$\230_K.\187]^\239\2\138\21y\173\239[\4\226\16\248\0301\31\18\147\145r\138\156C\210\200\213\1834\19\19\175\3\206\221\180\245\231\139\27\237\227\165\241\167\236\162\199\19\34YW\1U]\168\165{&b\167\223\176\193+V\234\185:w\24k3=A\246CT\29 S\220fr\8m\226\13\136\13q:\238T\162B2\127\178\250\188\138\30SN2\224\132\0\192\16MF.}\28\181\20\219\30&2\9\140}s\162\210\164R\16\133s:\2SJC\141 \165\215)?H&\31\188\216d\5 \184\167\245\216\155\2118\3\21f\141)\182\159\190\2417g\236+\135ts9\147f'\156n\209\31|\178\247qi\196\166;2LU\30\34\183\128\192\6\234^\5\8%AX\228\2199\17}\198\188\207\34\239\11\0\236D\177@\2069\217\164'(\198\177]gy\237R\132R\154\240C\196\188L\198[d\156G\209\179\192\1919\162\172\1426k\1469\174x\139\34\228\239q\3\9?\0\190\18\16\241\148\179\25\207H\173|E\12\127\6\1723\229$S>\178\218\162k\209Y3\239\1596*O\238U\183K\186\133\29\216b\165\208\153\17~\179\142}\214\132\146\230\180\136)\17\253j\226U\145\138\221H\159}\172\241\2\154\181j\255\213\234\203i`\220[cZQ\130f\220\10\0\254p\135\230 \8\227mQe\133\157q\5\4nh\20\5G\0347\231\8f\129\144\255\211\158I\231J^\237\168%\12\0\243\196G\159\197r\251\244\149u\200\169B[\27t&\27.\1930u:#\235\2300{\164\219~\145\143o\7nCs\18\208(\166D\28\1444!\10L\11R\194t\223D\194\195$\28\2\1422\227C\233|\27\0199\13/6\0\16\232\153\24\146\178\155\132\127,%1\27\160\199\20\131Z\142\160\185 \205dcO2^{\202\130\147X\23\195w\21\167\181\231\159\181Dw\165\214\222.\233\214@`\2\227\196m;\8\9\210\180\213\149[~\23\154)+\252_\150\185S\244\1\127\1976\150\152r\128\17\239\138\22%\179\148\152\2540\145F\4\224N\5n\247:f\147\137/!\133\157\141h\246}\180\197T\195\92\129\206\177\203\217jJ@3q5\31\174\225\31p1\159\232\180\9\195z\34sQf\27p;\139\252[\169Y\31'\231\191\145\177\34Q\195\0021_\23\128\24n\210\23Rv\190\157\145\158\248\247\152\241\158\200\204so\34\174?F\174',\255_J-\221\159\158\244,3\14{\1314\166\222\144\212\169\1979\141\189\14\211\241\199\228\1606\235Jl;aH\5\143\145wgr\216\202\208!K<\2046\254\149t*\34\215\238i.\242[&\156\176*+c\135Sq\1\192\20\0`\159\11\176\245\243\206\204\199\26\196\208<@\211/e\153\134\172\245\2344\166y'#]+\167\240\170-\156\204\20[\146\218\19070cH\204\18\187\248\167\20s\18\166\192\223\178\193\129J\178\92\200\165o\1444\161$}\151\197K\223Hx\138Q\249\179\227\192+d\28&g\197\10\255U\163,\155\240\184\212\241mP9%\10\190\163V\24\28\154w\232\207\222\155\4&\240\180\25\142\222\18\208\182\157\181\225\14\233TA\231\233\146\137=\171\178\214\147Cn\239c;\143K\218s\159\188\175\223\177\194\147\172s@\142\195\155\6\134\139:\2065\217\228\195\92\202Fn\10k\92V\154\214Z\246\213\239EMKw\215\1814\25\183M\1\169-\142 \177\132OM\130j\192n\17\9\21\147\1475\235d\172VlwNL\1989\207`S\18^&\230n\169\22\220\2108X\163\248\247\173\192\173$|@\194A\224(9\23$\156\142\173R\243\3^\23\169\18\133\221\207\153\240\158\165\224+\181$\161y\13S\143-\159\182\12\225\212\31\163\156k\156\170\131\217\180\146\227\218DM&\230\2\0y%IW\214a/k\188\204\6o\209\227:\22x\128!?\0\190\1972\9S>b\202\233*\210\153#\158K\174\224\230\181\15/\152w\176\232gz:\234\167L\206]\157`V\147\183n\138\167eD\169!\22\18w\130b;K|[\140o\13x\154u\14\160YG{i\133\223\153\167\217@\241\17\9o\146p\15\197@\211\155\132K\2409\131\155\229\182F\204q\224}!\241\22D\156t\143\167\224\155\0\2070\230\136\211B\222>#r\230\9\2202\207P|\14J_B9\151@%G\205=5\216u\150\245\235\234\234\128\215\92x\146\172Rp\22\196\236\7\236\224\223\3\15\178\192\189\242\157L<.%\243\9\252\228S'\163>Gg\171\127\142V\25\18*\235\219P\14![n\160\194\11\223$\198\247[.\240\191\172R2\1\221\190\127,z\143\156\17S>\34\230%\18v\17s\163\168\13\247\137x\199V\28n\163\152Uq\159\213B;\244\216\254B\0257\2305\233\34]m\180\144\187\222?k\17\201l~\18\207\229\183\1\229\28[\2316\168\217\4n\1\0\17Z*8yu>\129f\194:\1753\228)\250<B\206\134\252\157\221\140\22\156\230\148t^\180[\141\20Ly=\9\182\24\172\216\92g\229\247\215*\246\222U\143\154\198i8\205\206\189^5+2\226\4\138\215I\217I\204=B\234\221\18\224\10\182{\134_\182\236\254\145\9\127\144\14\2105\175\131t\221j\224\153\5\134\182\134\15\218\18422\243\173\242k*pl\187\177\34\129\18\0\234\210\226\140\25g\248\0251\191\146\179 \214\2]\187\141N\217\164\219\247\221\10\182\142\218GU\155\170:c$\156>ID\6\236%f d\157\9\213\153\189\218\182{\248\134\219\1577\145.\193\211\164\28$\225A\10\141\251u\1\194\181,\243\189\134\225Ei!_\151.\210\144\247\159x\10\190\182\25\4\250*\225\160l\193\153\171A\169K\184\185\215\30\174\152p\212\27D\155\7\6\211:\159\171\3\128n\133\182\159\169\136A\2290\223\6\195\1481\199X`\5\184\147>\1830\225\148\151C\135;E\181\151\10\184=\252u_B\217\166\156\178\159\132\187$\5\184\149\162\15aDq\24\204\139\140y\167:\232\164 \34\215\188\241q\27^\222\31\238%i\150\182\175\150\168\212\6\227\178[4r:u]A\17\155\28\206\219\248l\29\0tkk\34(\251\12\187\17\239\176\192\27\192\183X\224Q\2149\192\140\243\158\20\213\29\150A\227t\229\1583\172C5:H\251\34\135=N\204\11\244\216K\196\0189\23\153r\146\156u!\194\198\149\92\2155\252QC\193\231\14$\189\172\199l\127*jT*\142\198U\163\154\214\22qw\192J\224\243u\0\208-\230\10\192\220T\192H\12p\146\25\191\151\214\213\135\233\243\172\140\10\211\129\163\201\253C2c'\26\176\129@y\3<J-B\206*SN9\158\186d\193k\1\143}\214\2258x\168\201\181{\210\177\159\18\216\18oZT\169l%\165\233\0\160[\155\17S\182\7\209\178\173&\172\242\10\187x\29x\132%\190\202\6\239\144s1 \239\246GUG\222\248\184\16\16\244\172\206\196\196\235 5\214@\206\169s\30\132;\34~\218\0\161+\223E\250i\165\4MA\145\9\170R7Mk:\0\232\214<&\192T!\167\1553k2.P\168\238\134(\238#aY\0\192\21\190\184G\194\249\186\131\216\155#Y\206@L\189\211\169\18\167\187\209\1410\166^\3\2044x,\221\181\231\245\217\210q\243M]\129\2508\169M\7\0\221\218J\19\148v\188\186\34\161\199^\153\11\160\129\147h\233YW\213M9\207bOj.#\1##\207\0106{\138\177\132C\205a\1686\168\228\206\168:\247<\136\172\245l\198\207o\148\230\158\208\2531V\7\0\221\154_\9p\195\127]IT\23\185\159\162\25\232\4\235\188@\206\1700\213\202\170\2097\163\129\250\249r\139\192\138\229\156\197\204S\17\198\206x\182\230\168:\0298\27/k\156\199\248\197\208\154\92\210g\236\0\160[\155\135\155\1989\240S\139 h\157\1485@W\185z\217\254Z\203\129#kN\4\158F\2228\210\215\162e6\175\180\2408\1953T\176\133\1889\168F_\193Y\145\159\203\213\1@\1836kz2\206\20\168b\136\235\152\21\158g\192\211\192\15\25\242\215\164\236!c\133\9\199\165,8i\155E\2390\213\166:#\177L\19\202iK\185#\139\13\143\1713-5}\221\25~\7\0\221\186<\137@y6B\25n'\0242&\156\224,?e7{\128\239\144\240\0\9S\6\188O\159\255\2059\158f\194\7\150\174]\205\237\1724\22\201W\252~n\213\185\219\26\200LcrUg\248\29\0t\2352W\1j/[\146n\17\154)#\14q\129\191e\7g(\154x\34\224F\6\252sv\146q\154\159\160\25m1G\181\219\148\195\167K\187\7\162p\149\170\247:\0\232\214\231\138T\210\2\3\229x\171\153\180\9\23p\176\202\203\1408R\157\132\179\200\151X\228\27\141\30\130\173\19Vm\236v\232\175:\163\239\0\160[\92I\225IA\206i\25$ZPr0\171f&\231\228h6\170\240}\204qVyI\154rV\2b\162\143k\188\157\145w\0\208\173\207\152\0124\150\4uV\25e\209\154\154XC/\13\154)\27\92pD8f\206\129\159\221\234\0\160[\215\4\23\224\30bj\139\132\202\201\1834t\3y`\148|\231\213;\0\232\2145\169\5P\214\220:\127j\13\222)JM\239\223\133\244W\225\250\255\185\191.#\10\177V\203\0\0\0\0IEND\174B`\130",["logo"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0\20\0\0\0\20\8\6\0\0\0\141\137\29\13\0\0\0022IDATx\1|\146Q\150\2350\8C\13376\233\202\154\174\172\217\216\171\222\21\164M\231g8\198\8\129!\196^\250K\234\29\252\0\213\27\2\2K\165,\181\148\22\174\34cg\215\149\161\17\203\246f\191\238v\24\242\2(jY\229p(`\189\241X\139\28\145NtV\157\158\165\187T\251\139\194\161JJ\19\5\19S\139K\159\145\147 \162\9F\129\242\203\219\203/\190\204\247\146\15I7l*\201\154\19\0hV\187\190\10R\28\214$K]\132b\16O\152'v\243\20\8~2\186M\163\212\136v\200\194\212U0\157:(\137_!$\135IRB\27\177\29\238\92x\210\01554\0312t\252\190\148\14\0157{\233\7@\1\223l\239\196\131Q\161\181\203\186IJ\147\2386\31P\138\179\186Cp\187\197\184\222\128\28\212n\213\179\170\131p\181Q\168yF\200\215o\255rA$\27\133\203\206\200xF\219+\171\24E\156\140\130CSX\20D!\2201\128\180\175ZG\233\20\143]c\134\166\222\184\189\15\23x!\209\16/\135\173\221\188K\157\2\219\232,\152\12M\239\170\135\92y\34$\204\247\0\206\149<\180p\163\242\150_\22\24+\218\157\5C\169\133\183\199\9mBL\2\230k]yg\251\201\11\237\164\153\127\24+\247Q\219\247\128\233\166\254\207\191\127\131\144\156\22\183\92=\197k\222+\252,\158M5r\239\217\172\139\177\1668vB\146\3\244\196\228\214q\252\147\166sFZg*\129^\140P\13\148\178U\217%\213u\155\165K\192\172\141\226g\31\189G\254\228\16L\248\227\7\236U\235\182\138a\164]\17R*vt\211\151s^\202D\200\219?1\227AWn\29\155Y\169\249\0\30\223\5\240\19\194\204\201_\5\135\154]\133\157\154$\251\28\169b7\136Y\214!\213|D~\164*#\151\222\194X\249\130\157\150\168\14\226\135>2y\156\131\243A\229\131\248\163\152\192\0|2y6\2339\169\148\129MB\213J\226\13\156\231\161\137\187\0150\246\173\214B+\241\3R\253\1904\242\31\0\0\255\255`#\251\9\0\0\0\6IDAT\3\0\188f\224/X3\227k\0\0\0\0IEND\174B`\130",["TracerArrows"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\6eIDATx\218\237\154=h#G\24\134\31+k\24\193\29H\144\194.r\156\154\128S\4\228\226\192)S^\25ww\233\156\206\2159E W\28\196\165S\4\236RE\138\164\8\220\21\9\231\210\165T\4\228\210E\138-\174\144!\133U\8v\138\13N\177\163\209\204\236\236zWNp\243\1731Z{g\231}w~\190ov\244l\220\210\226P\128B\161\128.\10\197\17\187\188D\3\154\12\1416\231\141\143d-\249\174\249\220a\0318d\228IjTs\11\201\154\242=\186lq\6\192K4\239\200\28\209\22\22\146V\242x\242#{\245\0008\231\134^{\11\201Z\242}\148#\15\25\7\92\193:\22:\173\228\251\230\233\21\167^\137.pb\140\245\236\8)\238\186\183\1e?\151#\160\199)\253H\201\145\177P\180\19\205,t\26v\1292\207\223\167\199qT\190\176P\148ha\161\211x\236/\229\143\24\212\148?5mT\148o`\161\211Z~\183\246\142>\167\206(PA7\1824\224\207\252>\138\175\216%\243\202\156pR\178pl\198B\2233\209\218\128+_T\248\156}3\226\139\169\7\239\209h\142\205_\203c\192Q\201B\165\141\143\2224\145W<\2309\7^\137M\166\252a\162\255\7\158y\215\182\25p\201\0069\155\228\0\228$\230\172\145\129P\190\207\128\239\200\216t\202L\249\149\140\5\26\152q\237\141\141\140'\192\21\155\228\252c\254Wa!f\160,\223\227\12<\249\25?\177`AN\142\6\254\6>\181\0227\129\207X\144\178\9\245\22\202\6\150=\246\136.\138G\244\233ya\23\224\1347\166\241srr@\243\129m\158x\165vY\144\146\147\212Y\8\13\172\230\238c\27\245\127.\201\1916\242\154\156\143\153\00399Wl\179\237u\1963\254D\215[\232\212D\190X\212\7\28y\216c`\147\142f\196\172\34C\168\170\12\209\169\9<\241\168\127\232\200\15\1533g\8\246\127\199\220D3D\17\158\239\136\3a\224\137E\253C+\14Cs\215\156=\199\194\235\136\5\229\196\198\160\13:\145\230/\198\190\10\162~\6\28;\171\190\161\201\249+\11X\11\229\12\2093mZ\138\141\157R\223c\186\224\251 \234w\25\145Z\249\29+\191l\133\161\185\162\209\28F2\196\178m\131\236\208\9\242~\225\178\203\139R\212\0311\182\131m\7\229\200/\143z\11'6E\171\170.X=\127,\234Om\245O#\242\202\12\202\149\133r\134\248!\150\154\226\211\240E\208\248S\206m\213[\244\29ym\215}\133\133\29[.e\20\140\251]\211\186\181\6\34E\1522\178c|\139\129\247\244\202;\215(c\0014\227R\4\141\172\14\238^\146\205\28y\197\128\185\243\244\1381c\231M\168\176\240\212\14\2131\239\131\142h\180\30\200*\194n\17xV\242=\174\208h.\232y\22\250lY\11\239\152\198\3P\181\1\237\201\127\235\133]_>\181\211r\18X\24\24\11\26\205\25\211\232\163U\24\200<\11\175*\229\21)\151\246\234\140\137\243\26\162\152\219\12\161\209\252\200\204\138\151^]\235Z\224\192y\215\29\6\242\218\200gd\220\160II\189VXf\136\194\194+n\188I}\199\24\208F\254\218\233\251\240\221\247\220\136\23\2153\224\178d\193\205\16_\155\12\161\235\186@\155g\210\2449&%3n\135N\216]\202c\197\177-1!\13:b\207<sF\198\1909\215\190\137\213\130$\1\18\18\18rr~\179\139\135\207I<y\248\221T\132]\17\229@B\206\181\233\251\196\212\184\224\19Rs\231\130\191\1521\183\1398\179,\217\184\141\133\226U\212\222u\194n\241yn\247B\220\249\143\2217y^\186cl\199Bf\207\236\189\157\232\0\92n6\148\147NL\30\167\218\162\196\178#\138\207/Je\157\191\235\34\225N\16\245{\92\148\228\181Sa\241\140pn\165]\11\241HSc`\232E}M\143\9\243\146<^\147VYP|\217\238\213\172\203N)\234OHm\215\232\232\148r{\250<H\213\202\204\136\134\6\6\165\168\159Zy\29\149\15[!\150!\246\154g\195\157\160\241S.k\229c\1730\143d\136;[@\1492B\17\245'\141\228\253\238\201H\189\12\129\29\19\21k\194p\211i\21\247&N\34\161v\31\212\31\148Y\144!\162[\21u\251\3\203\176\155\5}\92w\132\22.\3\11\186\249>\225:\242\171\232\167\237D\156\0\219\213\22:\149\189\8\2406\216\128n\182\253\170\189\1\153q\17Y\1947X\15(\206\29\217v{\224\225]o=\11\250\238P\92D\179\217\154\242\190\133\226\231\151\170\249\211\137\222\216g\204\204\222\220^\222OP\218\180\130\138Y\216\184-\199\1\197\144\203H\127\182?\2529?\224\134\235\176\190\152\129\186u\242z\22jj\236\220)u\31\249\0065n\220\214\185\190\159x\163\0267ny\216\163\131\24\16\3\15|$\255Y\136Ys\202\1747\13\149w\166\239c\34\185g\132\247C\140jo\161}\11\168\224\151\181W\13k\25P\206\171h\215[A\148^;\255\143.(\243\3\135\12\249\198\172\31\179\246_\222\223\151\31\216\229%p\196\217C\241\3'@\198>\243\135\228\7\186\194\15\8? \252\0\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8?\128|y-\6\16~@\248\1\225\7\132\31\16~@\248\1\225\7\132\31@\248\1\225\7\132\31\16~@\248\1\225\7\132\31\16~@\248\1\225\7\132\31@\248\1\225\7\132\31\16~@\248\1\225\7\132\31\16~@\248\1\225\7\132\31@\190\188\22\3\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15 \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\200\151\215b\0\225\7x\0~\224\222&\2141\224GxU\187T\23~\224\206\227_I\157\252C\141\28!a\0\0\0\0IEND\174B`\130",["TracerChain"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\5!IDATx\218\237\154-l\28G\20\199\127\185^\164\25\169\150vY\12\10\12\29\24\169 \129\6\5-s\130\234\178\1489\204\134\6\149\154\178\28\168te5k\194\26\230B\195\132%,&\149\12\175lWJ\164\29`)\5\251q\187\179_\179\215\147,U\2559\201\246y?\222\127\223\188y;\243\230w\2313\193\205\20\159\152]\150D8Lu\204\17\241\132\132\148\4\135\195\133\222t6\193|\222l\205\236\248\217[\0200~cS\251\4K\152\5;?\255i+\3]gY\12\182\18j\182%\192xOg{\5\1481b\194%\204\2\205\131!&\198\16\19\17u\220\222\177\143\193\18\21\231\4v\196\157\207\161Oo1DX\30rLL\210:\211\177K\198+^\147\145\226\200\170\209\2246\23P7\31ax\196\0091@\167\128\8\11d\188\226%\1424L\194\144\0\223\252\25\7\213\177~\1\0\215<#\193\213r\130\155.\160i>\230wvkG\147F\26\2\135)|S\182\167\92\133H\152\141\134`n\254\143\134\2492\184\92-\235\249\225v^\4e\255\176\29\20\208\28\247K\239\233\192\18A\17\235Q!\148\150\132\184\214-f\170\7\202Q\29q\204^\199q\139\225\138\21)\239\161%0o\203*/\244\14\201\249h\222\223\227q\199\25\31X\144V\253j0<\173\133h\217\2468\226\28\135\153\26\132\235\156\22\177\228~\235\248)\215\197H_\11\182D\188\240\34\0052\158\176j\4\227\132 \204\159\2237\159p\196\21\9+\210\198'!\229\25\239Z\2478,b\164'\14\186<\144\247W\212\243\252G\213;\191\237\1C\204\210\243B\198w\181Y\130\11\243@9pl\203\252\243\226f\9\9iu\211<\245\230\223O[>x\2089FF\187\192b\216\247\254\183\226=Y\213\163\235<\224*\143$8.\189\171\30n\146\7\202K\155\237\165g\18\239w\238\155s\239\170\0075\159\154q\1\1666\14\252\152\206\159?\171\210\175\171\254\162\150p\215g\228\237^m\1462\209\3\251^89/\253\214\223\5u!W^g\14L\232\166\204\9\155\134\187SK\254\236i\231;er\12\216\137\19V7 lb\16\14M\164\178Q\9\217\127\0230fb\139m\182\209U\238\182\5 \1\18 \1\18 \1\183-\192\220\158\0003y\150\176\145\128M\223vf\250Df6i\234aF\205\219\169\2213\155\240\222\143\27\181\175!C\247:\238\148u{vX\192\149\247=\170U\14\154\18LcQ{\223[Mf\253\29;\235\157Z:\28\215\222\177\131\162\20iZ\213\195u9#/]4\215S\27w\193\27\239\251a\163Ti:\139\180\134\19\239\170\183\181\9\189\11\23\144ux\192\242}Q\132,K\145\245O\140\193v,\232\223\12=\227\1887\248\242\170\198\165W\247x\204[\92\181\2440\141\165l.\235\231V\7\92\247\135`\183\7\234\203\172E\235\232\11\246\139rmLL\140%\174\190G,[Y\224\188\1752\144\183/~\234\246\203\13\6\184\203\156\175Z%\170o\152\2437w\217a\142\225K\12\134\29v\248\154_[\230W,\248\196Gn\184\225\166KD_\141\136\202\1651\23\157\17\242\154\191j\21\146G\28\182\214\210\0g\92\146\22\197\11\194\5\148#=\194\18\241-gd\157\0096+\170\195}\201\247\130\197Pyfx\20\148+}\199%\23\216\206\21\159\29\204\253\171\162\1487\184\1354\0274_V\128\22\188\235\145\208\223\18~l\148\178&\215\138]\149\195\29)\167\92Nz\203]\243\3IQ\178\223J\185\222\16q\192Y\160\249?\249-t\199 |\195\34\223/9\233(\200\226\21q\127a\21\190g\18\182eC\149jc\12\199\189\34>\176\224\159mn\217\248\18\242\189\3C\196s\162F\252gX\142\139\146m\189\1428:\187\154\7\20#Lkb\226\188\193\181~\133g\211\204\135\8\168\191\154r\143d\173\217\144)\140%\222\184\15\152[\206\9-\202\152\198Te\188D\229\182=-w\132\213\17'\237\157o\1780\201\130n\239\254\135K3\241\3\226\7\196\15\136\31\16? ~@\252\128\248\1\196\15 ~@\252\128\248\1\241\3\218\182\147\0\9\144\0\9@\252\128\248\1\241\3\226\7\196\15 ~\0\241\3\226\7\16?\128\248\1\241\3\226\7\196\15\136\31\16? ~@\252\128\248\1\241\3\226\7\196\15\136\31\16? ~@\252\128\248\1\241\3\218\182\147\0\9\144\0\9@\252\128\248\1\241\3\226\7\196\15\136\31\16? ~\0\241\3\136\31\16? ~@\252\128\248\1\241\3\226\7\196\15\136\31\16? ~@\252\128\248\1\241\3\226\7\196\15\136\31\16?\160m;\9\144\0\9\144\0\196\15\136\31\16? ~@\252\128\248\1\241\3\226\7\16?\128\248\1\241\3\226\7\196\15l\175\140\245/\18t\164\213\0ts\145\0\0\0\0IEND\174B`\130",["TracerDNA"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\6\194IDATx\218\237\154+\151\163J\16\128\191\221\131h\28\184\224\6\201:\226&?~e\226\0067H\198\129\11\142v{\5E\211\188\18\200\2049\215\20\231\172\216{\151TQU]\175\254~\253c\231c\0\131\193\16c\136\137\184\240NFAEEECG\139\165\195b\177\128\221\243\179\193a\241!\6\227\196\223\184bI\1\1680\251\132\30W`.>\229\194;\0097\174TX \197\136\10\195c\247\169\243\251\176\248\200\137\191\242W\196\151\148\196ddD\179\183~\192\2\243\175\207\184\144\147p\229F%\223\10\21\144\201\27\141g\129\167V\8\14\138\207\185p\193\240\151\194\19\15P\2\169D\195\1\21~\253{E\252\149b\227\141\4\248\228\139JN\3\207\206\195#\5\182\197o\249\214\18S\30S!x\34\158\133\248\242\201\9\175\156#\170=\142\8\158:`*\254\131\27\5\20895\172\247\175\7'\244*t{b!x |p\128!\227LN\196\149\27\5\221\170a\173\188\213\127\247\252D\244\191f\247*0M\187\153\156\251\130\130\130\187\136\238V\222\235\8E\5C\234\14\168\153Xj\135\2\211\224K9\147\147r\227*\226\173\216`\250\163f\18\7\6\200D\213\218\169\176b\131\224\161\248\136\132\156\1563WJJj'\222>\250*\207\10\253\191\172\229wWT\8\30\6_L\206\153\140OJ>\168\176X\238\224\20`\22\3\254SK\213@\222\178\18\0053\21\130\141\224C\130/#\163\165p\226\187\137\248\165\11F\1\13!\134\144\196\149g\158\7\225<\24822\12\31\148\148\158\241\237\170\223\151O\141!$\227D\231\142\228\194\13\235.\0081$dd\252\17\2393\17\187\167\234w\162BD\138\149Ve\229\237`\229\251C\207\252\159\148b|6\34~+\135\132r\2\34\12\9-\150\214\203\23v\203\5F\212H%\155\245\205\214^\209\2034fi\8\1379\209q\247\220\240\192\5}\244\247\10\148|If\235\227\23\186]*\132\158\18\150;5)-\9\173K_\206\6\193J\0\26\222HIi\169D\188\175\194\145\30rH\1991-\17\17\201\242\252\204c \4\18\18\18N\1484r\146\191\255\220Iii1\243\20\190v\12O$\156\176\212\188\241\246#\226-1\21\17\17\145+b\226\132\181S\16s\34\161>\222b?\177ALCL\179~\10\198\163\147\144\16\19SRQ\204r\255\206a\195\139\149!\173G\164$D\24\34\186\237 \4#\134\186s\167]d\191n\231\215\246ey\170\146\197b\1360\146!6\130p8\134--w\172\27\183\246\127\253\152p\167\127\239\176\132\132s\213\230y &\194`\188\186o\189\14\136\151T\232\243\135\165#\150c\222=\174\134\161\24\204\238\174\254\235q\2247b\198\169\212KpQ\245{\229EC81\187\221\232\0\158Y\192\174\148n?A\1535\11\212\20X**\233\127\252\230\243\168\5|7\196\210W_1\174,-\92`g\1bgqo\14\159}\227e\151\229\127\183K\23\248\2256f\134WD/kB\136\153d\148\133\5\172\215>[OG\243\141\2367v\23F\138\243b\160\9VB\199b\165\159\179\27\167z\191\2\161;WFb\191\149\6uf\129\161S\11\233\232\232\136\229\213\193|\221K\10\132\147\157RD=\25h\236\154\5:\233\223\140\235\142\248\166\255\141\236\148\250\250\210z\141\217FG\212\138\10\145\155r\127\226\137\165\190\2123+\204\20\232}}\231\196\1573\247oZ`\218\15$\2124\146\226\217\202\3}\28\180KC}\251\13704\2124\243\186\18\172\20\143>R?\8\169\168\188\163\179\167'0\139\241.\34\230\157\132\134\154\154\218\237\22\236\186\11\134\132\28\209\146\16\17\209L*\2\187\251\130q\200KI\137\184Q\241\229\142\249\147\253@?P\212$\180\210J\219Ib\182;\218\242qm\245F*\235\220\251r\175\176\22\3C+=\14\20\227w\239\233\12\1404]\189\239\199\1\167r\245\209>:\134HB\242\231\186\202\251?\219\149\209\204\234H?a\141\243\229\188\191\2208\134\195\4\196d\174[\170\176\174\184\15346\227|Y\202\249\127\186!\153\186\161\239\225R:\167\130?\219\218\141>\216\200h\246F\198\31,\165|\255}m\145\31<\248\154q\203\145be\194\183\147fkk.6n\183\20Q8\243\175\186/Xm&\173\248\243.\245 \155\4\206\214\206\207x\217?\229,\222\255\144\213\214Fk\27l\244\179\131?k\249\201T\214\242\251\214\154\253r#\231\131\130\130\154v\251\30%\216l\169\0073\215nc\128\23\140K\27\24\175\252\230\92\200\169\220n\233\1935N\240\176\132\244?\220\184\140f\189\139\25\191G\8'.\200\201\201\169\185q\221\14\190\231A\232\2397\135\205F\234Bs\222\172\141\29\127\206;g\217\172\149\147\180c\143-\171\167+\230\134\208e\245\236a$d\156\177\92\185z\163\237K\235\250\185\10\189\247\255py\208'Xb\178\13\241\246\149+\1555\21\178\135\213`)\254\201\29\226\175\127G\134\139\144\19\25\169t\10\211\178\155\144s9*~\207\173\217<\22\250`\204\220B\186\255\147\240\206\133\154\226\152\248}\23\151~n\132V\210Q\230m\193\7\241\195E\230\129\11\220`\247\172?\14\217-%V\246\200\21\144rq\231\190:z\127\28\28X7\248u\176r7C\134\11\239\148\220\184N\238\19v.5\246*\176T\167\17G\164\228\34\190=.\254U\5\198\187\129\148\139\196}\235\13\158\252\244\237\249Z\217\25.\240\251\1763\175\206\17\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\192\255\206\15\252\7\16\2549ss\25v>\0\0\0\0IEND\174B`\130",["TracerEqualizer"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\12+IDATx\218\221]+t\29G\18\189\1533\160\134\205\176\8\6\2382/\147\224\194,\20[\179U\152\196\34&\193@\135Ylm\20\195\133\161\9\147Q\142\217\10>\168e\239\177)\246\22\204tO\255?3\221\227s\210\231\196\142\245lM\171\187\171\186\170\238\1895\223\156\225\24\4\128@ t\243\255\171\159u\242\211\233\19\6\192\243\175#X\249\187\203\215\196\231\214h\225\30\226\241\189|\1609\189\229k4\255\202\243\164\212\199\143\0N8\202?'O\0\0:\220\226\22\219\1993\238p\4\207\1474F\227\217\128i\13J<~\196\21.\1415\140L@\140\30\165\198`mc\210\4N\24\11<\188\3pXw\6\128;\188\219<\1\194G\188\24\214\161\140o\206~\27\24\208c@o\156\237\156\193`\156p\4\227\136\147\219\16\219\132o\2\255\17J\248\151\144^\194\185\9M\210\34\210\202\197O\24\177\21\2487.6\159\130\27|vy\128\148\21\248\17\23\5,\225\209\240\153\25\142h\152\205h\219\232S\183\128\172]?\20qC\7\249\221Y>\131\237\9\232\215\203t\5}\194w\184\244\237^\226x\197\253\252\221T\251\144gB\248\1\146?7\205\203>m\1\201\139w\173\31`0\198\217\11\140\202W\231UPW\160Wn\255i\26[\30n\31;F/#\132\147X\129\214{\251\211&\31`F\10\189tES\132 \29\147\186\2en\255\180\8\225\173X\129F\11?\246\25#\174p%V\182\201s\156\197\6\217\142\136\139\220\254\169\17\194\255l?0\22\185\253S#\132\255\234~\128\0y\247\15\138?(;\132W8\130\241*\188A\163\197\239\167\249c\246\5P\133\30\127\148\206H\217\2\158\3g\200\223Qa\13\198\249\241\214e$\1883\131\240}5\131|\198\189\204\163\216\127\29\223V\180\2557\230\2306V*U\215\31\12\254\128D\28\188S5\127\208\185\34\140\182R6\16\202\16\180MP\243\2\2\161\1990g\4Tt3\132\9\158\230\12\129\2531!c\215\209x\178\162\218\23\17\185\207\192\244\229\159pU\233\209\175\184F\167F\132\250u<\133a\151\184\170d\7#.\240c|\11\134\170\215\240\16\159\192\161H2\18\206\17\130~\224\5O\248W\21[ |\198\7\127}`\138\9DU\160\188-\240|\217\159\212\203X\223\2\170\184\248\156\227\7\186\10?\191]W\244\248\1\194\219\170\225\2493\238t#ov\139\6\150\154a\167\174AS\1736\152\24\0174Uj\131\225\136`\244\159\1\6W\205\14\8\31\241\197\23\15\144\146\162\147VRP\243dJ49\245?\177\255\147/\24e\128\238\12H\160\160\4\2305\149V\172X\162\222\209\152\2\207\147`5 i\29\238\130\141\226d\151\153+-\9\200\146o\178\177:\2063\1922-\209k\164\140\1\0\225}F\205\240\6G\137\149\216\254\144\195\181b\178\254\212c\192\3\1741&\187\234\3\174u\159\239s\201m\196o\211\28\191pf\205\176W6\147\243bB\223d\242j\134\135P\129:\175Z>\157\141\17O\0255\195W\252\144:S7^\224\130\240\134\217K\244^\139\16\6x\148(\1\151X\1\17\195\0301\224\20pI\250\227\199\180\13H\223\2\150\190,\228\15x\198H\198\244\18G\155\232Z\150\194\197_\236\184N\25O\248d\22cs3\163\152=<\6\255\214mn\146\215 7\174\235K\0005\185\19\160d\12A\133\231\168\140\25\170`\245\148\182\135\238\132{\188(Wn\1946\164\251\1\17-\2510\4\150\247\253)\6\217\231X\1Y\197\252pL@\138\225\30uld\221\10\144\130\162vJ\200\18\15F\18\139\158m\18\2240\224}v\205\224\21\2550\226\139\149V@\192\138\154\193\136\11<\248A\251\244\9L\209`~\205\160K\17344\201Y}\183\162\22@r\19W\157\129\229\31\31\178k\6\132\207\248\4(\229\239l+ \141G\208eU\14\151\170`\212\18\154\168\9\14V\158\144~\14\18\0\1446\178\252\221*\252\148\20\202\206I:\167\20430y\191\203\224\237\1592\158\240\148\127\6D\1588\224?\248nsJ\2507?\131$n\134%\234\5}(\185k<\149\226r\12\130\209Ht\200\191\5d$\227]\244\246O\25\247x\145@\21+\9\176\167>\176$\227z\181`-\141G\173\8\140\6\245\207A\225P\25\132%\25\4\29\198\25\194gIb0\204p\201\127\250\249\1936op={`q\200\34N\128\139A\177\238\222\199\1708\193\3\217\212\195\10\2048\129\92\19\232*b\5\2228A'0\212\197\10\2128\193\184\11H~T\11+\240\198\9\130?@3\127\160+\142\24F\208\195\214*\212c\151s\160\241\7D\224\177\1497\149\19'\136\2310\2068\211\185?_\158\2558\2399\2548\255\243\220\159\233,\173\224{\236=\254>\173t\243UXD\176=\225i\231\9\144Ib\249\1327\5\130\175\244q\154\189\129\244\3=.p\1B_};\166:\218\171\240\4\141A\177\169\193 \178]\145\2Z4\218\227\2479\144ZP\166\231\5\15\213\163\1\193\34\24]\215\241\155\234\209\128\131E\208\236\194\28\8D\4\205n\204\1\15\139\160U\2\232\151\234\209\128\136\8\158\236\188@\196\3uoD\16178\201l\17\166\31\24+\174\128\19Ml\172\191\130]x\181\30\220\176C\25E\1\130\136\226\151Pv\92FQ\128\160\218 @\231C!EAF\197\1611\2\132\195\14>\128]\156Rq8\158\10(\10b\136\226\168\30w\181>@\10\30\160oD^\174\204\14\246\128\168\149\176N\234\181\11\20\228\149\247u\154\1980E\212`N\129\149I8\174\227\133\216kK\155\186\144N\198\203\31>i\22\207\22\187\194\201\31`\7\143@\20\26\175\147)>\19\127x\244\130\247Y\252\129\165r\242\156\236\231:\220\226wY%\14\146\186\218(\239\139\230o\250-\214\178\133x+^\192\153|\227\133-T\12=\207c\0249\216B(\0\92\246\22pG^\242\142\197\22\218\138\158CJs&N\137Y\251U\185\3\172\193\150(\201\31\0\142s\1\215E_`\205\207!5\197\201\229\15\8\179tU\144o\164p\131\203\195\247\172y\201[g\212\240\168x\190\228\216\170\1Vr\2\1872\216B\147\28L\199Q\0045\175H\142\171\219\172\178\179\184\166]:\196IW\168J\26\169\12\127@\215\34\1869\4\186\174p\12\196\4+V\192$0\1849\4dYL\34\149\167\205\228Q\233\184\10\28\29\8\132d\10\146\248\195[\207\192\244\243\254\154\153/\220\224s\202\0264\137\144\203Cv\190\240\152\130\157\199&\176|\131\252|\161_o\134\228\176\255C\17\181q\2\163\146\172\223\215)\144U\1811)\177\160\229\27t?`\199\255k\20\200>\181\177\139m\236X\1R:\141`\165\2\217T\27C\235R\162q\139Z\15g\160W\210\147\92\5\178Km\172c\200\28\210\23\148\224\12 \157K\208\1963\248\130\227\214^G\23|\223\239W\29\176'\192\224\1385\130\209\198%\220z\195Zu\162{;T3\9\12u\240C\21/4\242\133\198I\2387\148\177\5\202\243\172}\223\136\21\140\133u\232\228\195\10\92g@\92\28\215\197\229>\207\184\207\185\142o+i\142\19h<\152\147/\212\215\28\187\196n\181z\17\8\205\177\21#\181\142\232\183\134\246\152\240\17\7\208\172\236\14\244!Y\238\194\190`\23\0026\136\255\158>$K\216Q\135G\208\205\146JG\31\18A\222U\185S%\241CR\2282\163tG\1800(\196\3\127\173\140\21,9\195o\226\20\168,\154\135\234X\129#\226h\162Y\127\229\168\160\9i\130\177\27n8\153Jm\172\192\169B\210qC\170\16496\27\129(\184ak\169\1\143\210gS\181\199\143\174\188@\237CB\213X\4\163Y\198w\245!y\168\216\127\224\173){\180\227\1297U\251\15\220~\253\254\3\28k\132\242\213\250\15\240|]|\169\218\127\224)\214\135D\23\244`\227\189h6\16e;/h=h\17\225\164\212\4\177\129\216\172\226\7\14\28\193\13\219\177\162\188\166\34\145\144N\147b\191\246\156\148\252h\10Q\182r\203od\15&\184p\132\198\139\11\132\144\129\188\187\159\181*QB\129\130\149\201l\143\17\34\10\228\166\168\218x\133\2\185-\1686^\165@\246\225\5v\149\156\178tF\170\2460\1684j\147\213\198\233F\185@\189'\133\153\148-t2\133\204\235\156\208T\21\10\148:\218(Z(:u\189\207\198\11^\129\18\234\251\181\254\224Q\0186\130Sh\146\200\151\92\15/h\214\222\227\165:\16\180\21\186\15\168|!l\197\13I\147\253\13\193\204y\133\2306O\248<hD'\242>\254h\193\248E\26 \0Gt\18\1 \175\205\232\13\16\185,\129\161\3\227\219h\255\1.\223\127\128\21&dz\255\129\194\252\1N\180\239\10\253\7\244.\190\135,ua\0173\132\210\165'\165\255\128i\1\27\204\208\212 \134b\3[]\152\196!h\147\144\243N\235T\20\239?`\150\228h\221ul\226\136\225LIG\11\217\135\19\230\246\31\216\134#F4\199)\218\243\173\218\227\160\2308\213\19nA\15\250\152O\12\241\7\22\214\208P@s\236Q\160\155[PV{\172{\5\167_\8\241\7\182h\143\221\154\227HvL\197\181\199\139\230\152R\248\3pVH\214i\143m\205\177\231\141&m\181\183\151 \248F\147 |\127[\181;\161\177\162\141u\0\251\202\221\9\13\230\186\221$\147\255\220\253\138\15&\189M\197\13{%\250\239\171\148\235\245\138\129\0037\236\148\184\191\150\236\215\160\248\181\154\132\161\166\210\138\2281<b\176\223_@\160\138\252!;Nxg\246\174'\244\248mG\217\235_g\18\180f\134=\2405\223_\176'n8\186/\163\31\240\203N\216\241\253\226\236\246\212\27:\223_\208Z\180\141\161\146\2487\249\253\5u\219\231\143f\213\1765\16#\172\168\8\230\170\13G\191\226\178\12B\16g\14x\129\2032\8\193&>amo\144\16\15|\168\200\34x\197]\138\212\235g\208\204\34*\31\15DA\171\250\23910\156\92\227%vS\197\135S\136Y\253\174j\15\2\241\6\3OT\220U\238H\164\246\30 \247\25\24\246\237FdN`\220\161\7\193A?\228&x]\183\7\193\194 p\246-W\223jH\149\222c\194\230\251\11Z'b,\184DT8\22XJ\22\1G4Vk\1342\186\202\1836\131\130\138\189\2150\26\11\248\169\221ub\130G\151\139o2\244\132\229b\1\142M\224\176G\231\1?\183\188N\23\2\15\146\232\170\19\234(!6\189\2230\138$\182\1\136\142e\145~-\143H\133.<P^\235\133\232\0\200F\233[\173?\208D\186\13\160\132S%c\219\219\141^\2416\220@\186\137H2\182\177\11\23\6\225j\26\207P\144A\200\249\28\146\18\241\193a=v\188\157]\232d\16\166cFj\237\28\26\187\206\174\161\219X\192h\180\4\240L\34\165a\178\217\6\196l\130\224{s\137\179\239H\30\149K\133\23\200\219\147\132\20\206\228ISX\34\142\157\182\9\188\1U)\234\239I\226\234=\194[\129Kv6\189\238\28<\129IG\244\187\227\231\221,|\230d\142\192\144\255\248\184\240\217\1651w\233\144T\29\17\229\188)\175M`\14\184\26\1\220\225'\165\170\196 |PtD\161\14\22Y|B\243'\234\0125\146n\134\139\197\143\145w\27)\227\255\149\25{\251\162\0009\158\0\0\0\0IEND\174B`\130",["TracerFlame"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\3\0\0\0004\152\1284\0\0\1 PLTEx\0\0\174\17\0\145\6\0\198\24\0\130\0\0\248\162\17\248s\0\231C\0\248\208B\244d\0\248\131\3\216#\0\248\147\10\2242\0\240V\0\210 \0\248\232\167\160\8\0\248\196\34\235P\0\248\178\24\2248\0\224(\0\248\246\205\248\184 \248\227\139\248\216e\248\224t\248\2085\248p\0\248\240\179\168\16\0\175\18\0\184\24\0\160\8\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0f\31[4\0\0\0`tRNS\0L'k\17\255\238\175\255\217\255\136\255\153\204w\2552\255\187\255\170\145\255\255\255\255\255\255\221\255*\17f\17\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0i\216\249\229\0\0\13\252IDATx\218\173\156\231z\2356\12\134\173mY\203\178F\188\146\156\244\254/\178\152$%[\164rZ\255\236S\189\1\193\5|\0\207\225\0\1914\142\146\170\153\138\161m\2192?\193\175\134_^\22yv<\31\179\188H\250\190\143\248\23\199\233\225\245\7\128\174j\10$\148\159J\200\203\225\13\160\223\0\176\9\1970X\19NK\192\183\23\208G\9\19\138\161\204\133p*[\3\128\15{\5\188\249\30\156\208\211 \16\1&\16\162>\229\251\1\232F$\204M\3& \1\17y\233\0\162\200\11\16BW\129+\219\18\28I\132\223\0\0141\18\18\154\12  \2LP@\151D\222IP70a*`2\217\17\10\168\18!\244\219\0\26D\132\227\160\245\128\4\240\163\0\26!\244q\1885\2\26\0049:\169\148\0S)\128i\238\136\208\199\219\6\160\00911dU# c\192\0&\16\193\251\189!\240\170&\1928\18\160-d\16!@\138\0084a\198\229\128\128\11\1\202\150L\0\128\247{!Dl\2\0022\6\192\154&/\132\1D\232\29\192\229I\0\216\151E\3\128>>\236\0X\11\234\236r\92\0\130\6\28t\0083.Gp\193\243\14\128\17\247%zq\207\8b\217\2160\0118\130\227\227q>^\209\4\2\4\135\176\244!\204\193\253v;\31/h\194P\204\232\196\16\128w\20-E\0\92\143\143\243\249|\127\162\9-;!h@\175\6\128\11`\4\183\175\175\243\3M\1441\196\129\0250S\128;\26\0\143\243\199\199\215\237\254\28i)\132\188\200\171(\225e\216\162\11\192\128\143\143\0154\129\1980\7\1\238F\176\128\175\27\0jt\2LC\234\255\222N\1n\4p\193\7\254nwt\2\1B\155\153\214\192<\209\193\12.\184\159\23\1289\8\232#\185\29\200\0\246!:A\0U\16\128\223\203\34\194\173\252||) \2515\224\132\128\155\5\156\246\0z\5\180\12\16\31~\220x\26\167\29\128\196\2\234l\9\248\220\5p-\200d\25\208,\236\3\188\248\192\206\130\25\130\159 \128INd\216\204_\235i\140\21140\134N\22\18\174\131\227\1317\3\236&\1\244^B\172W<_\10x$\195y\130\187\233\169+\209O\224y\128\11^.\0058\147\239\15 \192v\188\214r\162\240\245\184\197\16\19\212\11h\2\157I7\4\240\137\34\132\13_\170\27yC\227R\192{\225\6\128\139\0\2w\180.\5\157\202:\187\194\205\4\7+\172$\0\208\21\237\189\164e)\216\197\128\203\241|\188\211R,\233\138\238\152\176=\6\140\16\18>\214\240T\163\235\253x'\0\222-\240\19O\166\1583!\146\131\177E\19\16p\228\205PLDH\18/\192\18\248z\5\192\147\0\224\132\162i\154\153L\216\4(!\161\219\5\239\6\0\192T\224\137\130N\128_\24 \132nF/\16\224\162\128\137\8^\128\156\2054\136iP\192S\1\211\212P\172\179\15\208\20\12\184^.\4\128H\169@G&\158P%u\188\128N \192\232\2B\193Rj'\194\5\140\4\24\216\132\189\128N\1350^\17pR\2\7K^\0\143\193\5d\12h\135\1\1\222x\241\13\224z\189f5\2\152\192\128\195o\0008\2\1\180\4\240\132\236\11\192 +q\5H\246\1~\222\2\208\7\254\211\221\157\133!_\2\232\251\169\10Z\208k\226\209\230\188\157!L\171O2\141S\179\0310)\224x\165Y,\249\251@\208\157\242V\192\1498Q\156t\166\243\132F \223\239\6\20\24-\227\153h\0\19\156'\201\30\0\254?\4\200\0040\214\28\177\139\1\222[ZOf\3\184?\254\7@\182\31\144n\0h\18~\5\192\173\192\0\25\1\166n3\3\250\29\128\14\143\196Sv\5\0\159\136\237@\147 \233\163?\226\215X\139r\1503y\224\19W\17\140\128\0\190\252y\25)\213\4\144) \3\2\235\144\182\162\9\184?5\241\148E\164\6x\14D\155\250J\136q5\153+8\144\254~\226K\189p#i\242\205q\214\213\230\206s%\223{F`\142\162\0093\6\140\14F\147\189\235\159\247k\24\177\220i\146\252\195\247*@\216\216\194s\28\9\128s6\10\178\178\218(\24\246\239o\198h\154\242``\128\34\12\132'\6\224~\191\0050\218\1\198\5(\3-\0\26^\209\247\169o\13\144\1(D!\160^\0~\216\1~\0\238\161\150\149,\4\156^-H\183\8\146\181U~@\191mB\170\10N\209\130\162\184\0068\17b\236\1412\187y2z\224\1529B\148\206C\191IHUz\24X\145<\185Nlt%\139\9\241V\164-\17*\11\146\14@\2263\138\175\224\247\214\4\20fA;\153\92\128\174\3\13n$\224\127\191\156U\217\197\131HDU\3\224k\181\0161iC\21\4\23t$\203\150\6\12860\128B\3\140\13\212\132W\2\186@\132@\6\144\9\178\157\225W\34\4\148\24Z\16\239Nv\30\129\11 7\208\129\130\242*\252>YM2\132\151\11\201nd\250\192\2 \1868\145F+I\199\187\131)\149e<\176(\156\179\174k\00051\248l\2135\245\30\192b*\14197\130$\206g]K\1689\217\219\225u\25Y\0\250\204\5dN\148d\174\135\151\141`\206\18\250\222\1\140L\2009\206\155\196\132\13\128\26\208\186\128Q\0e\235\92\145\27\128\210gAi-X\205\163\250`X\2j\215\7\160\233\1\192\92\242k'\246t\156\177\34\253\6@\19)\211\128\223\255\172\151\162\156\135D\248T\192I\0\181\172\4\190$5Jy\183\155'&\240/\151\1963\147udV\210\214^\208\237l\190\2079V\150\165\140\235\211\8\204\253\235\161\196K\209\18r\7\192\155\9}#;\250\221\129B\187\9\0084\19\92\162\176\0\220\138\192,U\30\222<\210*\145/\212\128Z\1\180\178JU\1847NeV/tO\243\193h\1-\254\215\214\163\14K\145\197\8\154T\232\145\237\204\2437\232\161\182u\177H\1289\139\162I\231\178\0(W((\233\219\212vSG\254\224\8\9\191\191\10\0s\5M\157\163\216\167\230%N\136\5\223_\12`\162:\24\173\130-\21\169\183&\136 \8Y\183\21\231q\141p\198\148\250\227|G\194Y\1\26\202X6\229m-\19%/\0R`\154Y\5\144\16\160\219\0`!n\174<\18\191\138H\175>P\17i&\9g;\210U\229\194\8\1380\9\8\184\18\0\3\4\186\223\3\1812-\14\2404\26\192PT*c\249\1\34\238\151.\128\132\180\169\194Zb\231\2076b\149\198\169r[\215k@G\135y\0 +Y\1O\7\0[-\148\180.\0018\132\231\157\1384(\10s\168\216\7\1\179\3\128\173p7\154.\3\226\157\0Y\7O\208T\169BR\226Q\22H\187\23C 1\18R\174;)\170\232\132\166\10\165\156\6`\18\158+I\2117\30\195T%Q\180C\27\239\164\220\201#\184\163\172|cY\185z\127\29x\1GT\215\191x\12\92*\243\215\137\254+\224\192I\231lei\1\220\127\0030i\171\241\129\2\154$T6^\236&\209\181a\22\0040\160\8\23\4p\165\169\18M\153\215\129\150\7\166*l\130\164\174,>\2125/\229\179;\143\129\194\175&\191\164\4\26u_\167\161\225H=\14\148<y\20\1485\176\186\127;\159\31\166J\19\2\152\220m\210c\21\203\3`\2\222\13E\21\212\144\172\8\210p\169\136.W\217O\249\192\27\178\15\214\142q9\204R\241C\0\212Y\30\0236\129\243\182`\245\26\131\29\1749R\128\177\222\210\251\0\147\156\204(\7>\176H\194\149\162]\21|\206\191\248X\226\10\199\237F\197\231r;D[\153@\0\186]\24\240\184=\142\166h\137\167R\154\166\1611\200\193\198\21\14\2P\245z\166\1319\246V\204\0240s\2G\170.\152\240\2\240\31M8\143\211&@\242o\159&\137J\136\11\0U\20\165a*\216\25\11\188\247\3\5\238\234\3\216Q\168)R\152Q\237\0\152\184]g\225\130u\34*Q\12\147Lc\26\251\228\168\200\149\227H\221\167\2399\206\17@\26ok9\145\1826Q\233\150\1394\92\225\24\180\151$}/\229\164\169lf\184\31\233z\146\165|\21i}(l\133\231\149\192\181\17s\170rs\22']\163*\235N\149\235\5\192Zd\239|Ow\131\13\247m\182EKh=\136T$}\231\251\193\166}\156l\205\174\166\188\2\172\191\31\134\161u\219\137$\215r\244\200\21@\227l\190\19\176\187\173\213 E$Qm\137\210\139a9\17\154*H\197\151\254\188\228\157\34\137N\149Qoh\1\176\203-\224\155\211\165\142j\206\220\226W\230\14@K\206\189\234\145o\0\29E\1623\9A\212#\2009\147\2\140\138&\223\175\1\137\0\26\2331|\7\136}\0\215\130w\128yi\193\203\16\184\230\238\0\196\5o\1\166\180\233N\163\164\140\212\220G]\142\234C\211\25\23y\143\1\202Zy\22\29@\189\4D\190cDR>\14\144\12 \27\23\0O\217_r\13)\2523\0\2198\174\153\219\29\216\135\2061\141\176\6c\192\11 \208?\0179\0t\225\197\12\193\168\218\251\186H\228b\30_\0i8DsR.\172\22\215N\139e\31\0\28LG\216\192\210\254u\9\232\227\208\173\204\233;\139\243\28\161\185\128>\14\2\180\9d\146\190@\188\13, \222\1H-\128\2\188%\128v`\26\6$\28\165f\151\191\5t\24\34R\23\204\223\2\160\241\129J\92\127\13\224H}\164!d\191\6\252p\223\3M\194\243o\0\2108!\210\193\2\16o_\233\203\200\164\24\184H\198\173\27\11@\186\7\208H\1945r\235\134\187\18\211\16B\244\249\150\19\247\209\5tR\226\242\19\22\0\242\194h\1\17\159\227\222\248p\5p\183s\149\232\189\18\10\239*\241\1\3\174\206\161\218\255\2\144[/:gb\223s\129'\14\205\194`4\164% r\227\131@\132\154\179\138u\189.\206D7@\240\198\200\210R\134\128\209\0lug\187\226x\176%\1307\128\132\162\24O\173\205\2\134\13@\18\6\244+\192\248\247\0<\16.\227\184\30B\228\7\20040\0Zx\150\0\19\230y\230A\156 +i\180\128\206\0\226\216\151\179a\172C\221`\180\31\169\178!\128\206\246\245\249v$'+\146\185g\14\128J\174;\0R\243\27T\24\183\0\211\147\23\188a{I\188\169\222h\227\196Y{\242v\156\139\145$\222'\23`Z\234\130y3\154`\229}\183h+\25_\186'\247\151 \195\188_\192\218@\195\9\215\142\220?\162\218\235\226\253\130\233d\218\0030\239z\22\25\203 &\244\251\0\1527\202r\146\170/\151\200v\1x=\131\13|Cq\213\183,\7\29\195\14\128\138\130+\0\142a\23\128\239\216j\1\248\228\134\172]O\24\172\184\171m\166\25\213\15\219b\223\19\6+\177\23\154\250J\229\187\13\246\180\173\227E\237S\205l\221{\151\19T\1\192y<)\128\138\141\131\152\144\238{\0051i\163k&\15\172\164\2319\142\131a\1306S\148\242\28I\250)r\18\211\162P\208\154:\237 \242 \138\27\9\248\13C\151D\129\184Y\250\11%\234\22\0\220\181\164\194\216\14\134\237\141mt\16|\24\149K\217\152\194\21.\246t\175\132\165K\180\169\135N\5\1P\200\198/\0\140\14`\183\246Z\204p\0\2424\143\34o\243\150\164KV]\20\127\254,]\146\154\215,\147\1\28\21\0J\1444Q\1603\249\15\255\249\254VB\186\0\192\134T\192\253\14j\26?\168\17\19\240\158\248\142\21`\162\200\212\0x?)\224\241x\220A\222>\0251\5kN\209w\239\0\226\29\128\204\1T!\192b\8O\248\30TUg\8+\0_X\10p\158\1470\0\1585\221\239\226D3\4\215\7\230\194S\0\247l\155i\28q\18\158\188\14t\22\168\133Af\225\159\149(\229T\13\25p\161\159k@\226\22\173V\162\150V)\26#\137j\176B.$\3~\22\128C\250\166AQ\203\158\172\230i\15\135m\210\220\172\154\233\1794S\184\181\29\16x\28\168 \23m\213:\196\0n\34\248\180\197\251\0195/L*\200\201^\218<\141:}\133\161/\235\184\179E\11~\17\189Y\237}\6\136\34\10\193\226h\239F\221\201\189'o\16\3f\238\196\160\6E\189\222%\194\136\162o\223\247\166\163\134\21Q\27d\153 \201\4\138\190\238\186\153\222\203\146\164j\27\28\23\253\133\135\141\239\229JA)\9\0\159x\29\188m\238\11\188\139\195%\128\162\234'\206\221\203+\211\216\223%\219\243\149\132\29\242m\238\0\186$\218\7\144\251\128\21\197-@\26(r\193\141\180\13\136\188\0\190\144&\2\148\11@\178\3\224<m\148n\30\247\181q\18\233\22\244\190\245\213c@\218\153\214\207\149\189\149kyYh\191\255=\160\215\194\136\26p*_\0\201f\233\154\12\1446\28m\167Z\190\249\22\192F\191\182\221E\173\1822\157\176\17\238\23\0\153\193AZ\227\0240\172\158lo\3t\9\25\0FU\175\15\231=\0c\128\136\226\27\128\159m@\226<\1806O\247\223\191\253\247H\15\246\31\0158\253\238\31\15\248\207\255\250\128m\17\253=\224_\21\213r\209\10\191<.\0\0\0\0IEND\174B`\130",["TracerFrost"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\21IIDATx\218\237\157=l\227\216v\199\127\227\168\184\4R\144\197\3\204n\217\4\144\129\20Rgm\245\180\157\220\217\11\4\176\6\8\1762\16 \154\206\222\202Z \192h\170\216\221(\213h\171\149\139\135\216\157\213\173\182\147;\169\179\138\20z\29]\4 ;\222b\128I\193\163+\146\162d\201#\205C\18k`\143\172\15\222s\207=\247\220\243\249\231\155/l\252P\128B\161p(Rb\204\132\0\141F\3z\179\139\237\2417~\188\18\240J\192+\1\175\4\188\18P\200\209\243y\15\253m8\160V\28@j\247\28PK\137\208\242\142\222%\1*\241\147$C\239v\17\0109\231<X\137W=\158\8\208(\249Y\223fX\139\236\189\133\149\246\24p\137-\255\254\157.\135\9\9Pk\12\157\148\151geg/3{\139:\30\138:.\14U4\30e\172\196e\213\218<\152\127C\173+\3\22\138!\154\26\17\3\20\167\132\180\240\229\2\207/A\252\254\156P-\191\215\92\130\152\11eJxh\20\10M\145*\142\204A\1739\239\217\236\21vB\180\213*\2\226\143\196\140\238sM\29W.\241\142\14\19\28\225\206s\154\34i\174z\140\228\138\17168\127\247o\241B(\10X\252=\255\194g4\138\1M\254\129\191\240\0258\197\230\31q\153\0\159\249,KW\160\128\197\159py\226\191y\195g\10|\150+\149\249'&\2523\127\194\225\191@\222\139\191\245y\2496<\166\2015\231\12\8\137p(\163\0\23\143!\21\30\185]c\219\197[x\138M\27\139\10\29\217\210si\200HE\146\128S\92\142qq\241\177\176\241\233\2\30M\238\240\184Yc\248\248\255\18\208\165\139O#\163\210\230D\232<\2~e\31\240\185\147\149\244)2f\194\7J\156\16\174$\192\226;\198\242\215\19\191\241\150\30U,n\229\155\22\17\10\189\184\147\222|\153Qn\227\160pe\240s:@\147.Oh\34B\180x?I\145\139=\163\34\0307\216\2449a@\0\20i\19\162P\0923LxL\145<KxP{Faj\34 \160H\147\143\242\177\144\14Mjhy7\255q\131\166M\25\139)E,,\158\248\128\135\226\1401\22\138K\138\216|\148\157\148\218\15{\153SO\0190`b\2165d\194\200\208\189L\165<\0U~\34\194\150\1417\21\9\138\213\155\139\143\194\227\19\131\172F\216K\13\31\161)\211\198\231\6\13\140\241iRY9\127\168\160\168S\167L\135\162Y\30\155\177\232\0\155\0\135.\30.\221\229\154P\11\163GLQ\12\8\240\233\18rO\143(1\255E.\12\233\0030\2\142\168e\14w\1971G\220\2\129\8x\174\30\152o\145\7\26<\153\247\175\137R\236\207_\4\143s\166\140\169c\211\161FK\244\129\162J\29\128\22c\34N\216g\154\254\234\155/\171\13\18\157\248\153[F\217\248\128N\233\130\22\251\12\1680\161\2\244\232S\164\142O\139Pv\20syz\243e}\147L/\13P\232\148\5\0005N\0\159.S#\192\135\248<,\0062\10k\219\191\171\14\213}9)\226GU\228@\167\216=H\237\34\157\191\11\150\15\190\218\14\8\169rI\17h\208\165\206\13S\238\153\210}\222\30(|\133\253o\153m8\164C\137\22\16\209b\138\226\1486\224\211\161G\159\10%<\174e\183\172$\224%\143\18\167\132x\192\189\28Y\26\11\13\244\25\240\145:C>\136\26\222\137k\230\226\1608\225\150\155\204biB\250\248\148\248\14\139\6\205]p\224\4\31\184\0\92B\179\230\243\249N\185\161D\7\232\210\217.\7b\245|K\135)\26\133o\196\245\19\22\158l\184\16\143\1\247@\149\253]y\199m\34|:DD\148\248\132\143\207%\223\17\0171\193C3\161I\192\249\162\152\23\182B\128N\168\161K~\228\20\155\255\2247\222\0180\165\11L\249+')\173\186#\0024?\160\168\162\137\184`\31_$\162\1597\248\246\8H\171\233..\1434\184\206\136c\238q\182\189\8IDD\132\166\194\144\136w\132x\242J\250\31\203\173b\190rGh\20\17\183\244\169\1\29c\1\146\209\13;Y\130\244@\229\133\131|\169\154\223\30\1\201UV\153\21\215\235\31F\219\218\11\207\206|7\28X\28Lo\26\166\219\230\240\250%q\194\237\243\2245T\251J\192+\1\175\4\252\255#@\253\173\8\216<\156\189U\2\172\151\146P\216\1\219\245&\233\157\237\17\160\2145AvA\128\133\197\159\177\232\155\144\196\218\233\157\194\139$Z\165\226\3`\3'x\20im6\252*!L&\92T&\19D*\15\208\195E\225\129\132!\173MD\177\176r\142\234\25>\204\2229\151\216\199\20\11\143\135M2\140o\190\172\18\171d\26/\202\184`\0226\10\151\18!m\34,\2\134\28\1\21\252\148\31\244\130%P&\130\174\176pP\216\28\224\200\2439\155+B\212#\22\224pD@\27m\164C}\157\34RX\184\252\142\141M\155{l!\200\146\1j\180\169\1\202\4`{\188\227a;\154p&t=\92nq\136\0\7\7\155\223\248I\222\29\224K \22\9\199\14\151,\225\0119\16g\17\193\225\138\3\192\198\198\161L\217,\195\5P\7< \144\21\255\179\16\165\150\228R\215\216\5\201\175\222\224s\129\151z=JD\146{\212\241(\1C@s\201\1\129\4\163T&\247\158\171!\159?\140\198\140d\15\196K\128\145\1\128\1\1\13<@sH\151\3z\28e\34\202*\149S\220H\19\214D\179\197\27\177m\254J^\166\203\5\22p\2\18\144\156k\202ha\238\11:\178\144\235\92)a\245\132!\154\9>.?aq)\145\208Y^XI\194\162\2\248\92H\206e\246\137\134\201\143h!&\167\8`5\7&\92\224`c\163\249@\27\139F\174\164\192\136N*\167\22\167A\247\233H\230\241\221\178sroe||\22d\138g\2142\2500}6\20%\24\143\201,)\20M\34npphQ\166$i\193\1334x\225\25?Wq\201\17\1\10$\1\9Uz&Q?S\212\147\148\180[\28c\209\197&N\253\222\242\132\194c\188y\140(\249q\155@\244c\151\134\153\137\3\4\153\4\174\162A\192\8\7h\2024\202D|/[X\175\203\1\5\252\194\7\163\251\227\159\174\200~\2528\148\249'O\207S\160\131\131\226\24\23dcZ\184B\234\154\28P)\30Df\247\199\210}E\151\169\216\1\227\140\173p\0044q\18\175\249\140\24\227\175\175\9\213\2\25*\145\188l\208%\162\193\149H@`\136+R\19\189\233\152\248\161\5t\25/\206>\223\30P\169\146\150l\34\207\146\172\168\197%\14\17!.\17\29B\170\148Rs\134\129\236\141\26U\224\1453BI\131'\164 K@v\248\223\185I\20.\204\172\127\27\11\155\6\238\194\242@\192\16\205\0090\162k\146\158\31\233\211\201\171>N\19\144\28\222AQ\225\10\8h%r\169\202\188[\23f\207\136\152\210gb.}N\25\24\2085\137\255\220\226\231<\2f\3\196\191\27T\129\17\215f3\214\168d\152\13W\11\21\6\176O\27\7\184`\152xo\5\1\201\225\155\212xg4W\1312p\143K1\197le\254\138\215{>\199\200d\148N\249A4i^\232:\135\128x}?q\0\220\243\135\232\245rj\190\143<0Eq\204\129!c\196\141! \202\228\157\151\14\159%`6\127\27\135C.\18\219h\182\206\15\244\241\141\136^b\209!\226\130\8\203\28HZN\1905\134_\166\136\170TE\192,\25\248\9\15x\1511\181-9\172\218\180\136(\211L%\230\244\138\0\246J\2\92cx\0\140\196\230ms\159\177\245\171r\10h\224\130+\34\202\162%\213\243\3\175\34\192'\194b@\196\17>7@D\27$/\26IZVQ\134\196\249\22\207\190B)Q\174\228p\207\207\171\157\245\189\92+\224\140*\0294\208! \160\140C\151\144\128(!\225\17778\203\22!\137Y\11\135t\34oC\223P\3\19\20\251\1560\149s\238\148\136^\162\20kn\142\164++\6T\137\176\164\8& D\203\30Y\139\3\243b\157\128\1441#\218\4\4\156b\165\12\174X!\1995\18\243\242\151\217\251\22p@\205\148\243\169\213\14Ja\133\17\242V\190\244\129'SI6\187X\27\215\16\144\182v\187\156bQAq\195\1E\20\29\1692\201\149\133\194\130\0092\187T\242\0\238\164\170\14\207\197)\133\178\169\23\152\219\210\19>\208\6\202Fy\13L\149\217\26\174\153N\1764$4K\18\167 \21\13\238\169pKO\132\2412\245\29D/\204\204\215\128:G\244W\137\226\222R{8\157\237\140/~O\157G\26\226\1?\209\197I\28\2013\13\24\251\6\177\195\222xY\132D/\24dJ\202\214\34\198\216\146\154|\196\199\167N_\230\27[\5\161,a|FT\217\231l\221]\176\200\137l\224\173\199\31\9\0290Fs\13\92\25\158\141\24\17\16\18\2\3\206\228\147\243J\180\0238\167y\199Hl\166`\130\18.\135\0343\191rFH@\0008\1324\9\248>QC\184A\140(\207L\137\205\236\185\181\251\200\175Dx\132\12\197\210\139\140\150p\205)\161\19\165p\250e\129\202\185\179j\211\2\238\169\224\16q\128\34\0)\215\154\215K\170D\205@\178\20\238\171\146\215\177X\1344x\194\230\8\184\161F\219\132h\230\167~\214\5\127\2304\220\2190':&\18Ka\2005\200&\212\11:de\209\194\230\28\152%\228#\169\27\131)!!'()\205\137R3\221 \133]\216`\2543\198^3!\18oH}m\246\184\176\241\2400\165#\165\239q\152\250\171\146\215\133\23\148i\232D\233>\219n\243y^\14\212\250\214\206\1829\144N\197\168D\188\240\27\166\237\244\1545\150;\204\154\189\160\179\2465u\251J\192+\1\175\4\188\18\240J\192\183-\231\219\208H+\236lj*\227g\234oA\128Z\248+\183\193mW\4\168D\214h\254[\175.l)l}\246\243\242\14\155\26~\162\173C?\31\162\225+\202X\34\1471\155\185\179\31qq\169H\163\224\146\206\229\237m\195\184\174\192\225P*+\154\92`SOt\179\146\215\181Z\216\234\0024)1\193\197\230\15J\212\185\227\20+\17\248\205\225\194\222V\133\176D\25\27\23\11\197/\28S\7\174%^\232\229\199\10\247\182*\132}\142phJ@\255\134\0227(\154\1844hr\176KU\28\175\238\132Kl\34\154(\20\251\248\128\162H\137\159\168Q\203\227\192v\139\217B\174\1\133\199\21\23(\226\1903\151\144k\142M\184S\239^\15\248t\232\18\2252\230\2\143&>ow\221\224\0\240\29-:\2484QL\217\231\134\0\152p\150)\131\250*\2\150;\164\31\185cJ\155\17]4U\0064L\23s\244\181\167\161Z\163\229\203\227\156\14\182d\24m\160\1951=Fh:\132\249D\20^4\92\222\251}\246yb\140\135\6\246%r8\230\1321=j\203\34\230\133\181.\174\214\240\152}:h\20\29,\254\149#\2\238\0\151\14\2231\224vY\188\176\176\162\140/\159\4\189\162\239\18)\233\10\232\162x\207\207D\132\216\12xZ&\5\133%\195\171\220\225+\137j\177e\129\11E\11\143O\28\209\0\238\208\248<$\194\152k,\193\34\1\22p\204\132\30e\19\3&\183\249/\190B\15\159+\137\150k\6K\130\222KqH\20U\170t\168$r\29\138C.\153\210\164\199T\206\180\197N\171\217\243&.}\19\190\214\171\226*\249g\193\148:\31\1[\180\250{\20\191b\177\143M\184$@\153\12\212\246\233\226\19\153d\246\138\128m!\183\140\177\198\144\0107(\190C\1\19*\4\196\2130\234\217>\171,\252\199J0\153\189%e\170C\1664\1690\193\194\226\129c\218\12\169p\143\243\12\17:\5r0\159\185~\2063J\214\205\220\209\231\29\208\230A\136\26\224\224\225\241#Qn\153\239b\16/9\180\222\4\12\199\2\26\212\164|\235P4X\153G>\172\25\158\253\138`\1812\219\232\14\133\162HK\18oU)\201\210(\254\147\31W\232\132\23vZ\165+\1350\229|\183tQ\20%m\9\138\247|@\241\145\210.\0\145fy\225}~\145\225\250\1844q\25\0112M\145\3j\156\227\224R\229d\187\238\185\194\226\18h36\1379\133\207\1\14\21:ti\201\144w\4hc\227l\209=\223\167B\1491\10\143^\162\153\213\226V\202\1784m\166\244\185\227\167\149\192\24/\12P\220\2\142\228:o\169\211\160A\7\232qb\148\233\5%\154&\163\190e\2\190g\192#\13\6L\185\145\1\235\244\0250\164md\252g\218)\92\142\173\17\160\137\152r\6\92\242\179y\205\165\15t\17796\159Z\163\153us\25\136\183\217\13\01082\1492\231<\2020\239\232R&\192\161/Ur[\221\134\139\142\179E\141\26\174T\211\1963\1839K\1813\171m/\1296)X\139{\169\161\249\179\129\241x\199\3\191Q\227x\155Y\147\189\156\243<B\227Sa\200!-n8$\34\162\200\148>\142\129\248\216Q\156p^\140v\206=\22S\134\20\209h\254*XU\158\216:;  ]C\28\242D\196)\154_\4\153(D\211\226N\186\234\163\237\16\144_S\26\151+\1408\161\200]\202\224L?\182\128U\187\188\136%\160\206\136\209\210\21W\187\9\213&\1638\131\21'\188\218m\2388\171\21\244\174\134\207\175\166{\22\192f{\195//fS+\231\207\238\195\245;C\229|\205\152\188\18\240J\192+\1\175\4\188\18\240J\192\255\1\2\230v\179\149i\17\254\230\28\200\2268\175\15*\252\21)\155\228\252U\170\197\241\133VT\225\133s\143{\239\171\180\128\128\183 \200|;\6DR)Lf'\5\6\1606\233\185\255:\14\196\243/\1549\199\9\170(\211\248\178\3\14$\231\127O\7e*\3\28\186\220\191\140\7\133\23U\10(&\148\185\146&\23\151\247\204\26_7\134\151\127\243e\147\188a\178\25\2382\213\1297\226\3\1a\194K^s)\242\8P+\151 \6\132p\176\169\152\14\146\17]BBC\194\6p\171{+n\19\144\5\254\152\189R\18\0290\149n\212\136;Y\253b\174:R\11\26c\141\180\221r>\28\210%\144f\246I\202\165\255\13\135\6\131\140\247\1722E>\25\231\183\144\219\242\154N\198\235\212\6\156\18\224\2401\213\18\8p\133C\192T:\203\242\192\246sA\179\11\185\27m\214\222\23525\216\1\152\252\232\17\2478\180M\27\172\6\206q\8\12\182w\18*F\225\9Re|%\157\142?d\241\138U\2i\228\158G\222\161\1\135c\19\176\140\223\189\197!\192\231@\154\27\28\2\222&\186n\21M\238\164Y\254#\7\28\153\232r\148\6I\217c\177\231\244=%\28\20\17\30\14\14\138s\26\28\166\216y\198\8G\202R,\28#\21\1524g\131s\28\28\28<\34l\28\154)e\181$mgq\200\17\29\154\216L\176\4\250c\0T\205\153\23\255\187\150\0\22@ \240\15$r\1750\144\1550XL\177\249D\29\151\247\171P\187g\128\207\16Q\229#.P\196\198f\10\6}\4\211S\2101$\180RlU\210\14\234c\227R\4<:\2\166r$\208\236K\239_\0-\145d\11\23\168\10\248G\128\151\184\143\195l\184;\153\127\18X}v\243\128\0\7K\26#-Y\170\17\213,\4@!'o|\193>-i\224)\227\208C1\166\138\189\160\201T\174\174\140\205\179\161@\208[\166\149\182\157\135\127\159\31\170\181\18\207=Z\148\136D\10\156\133~\211\2173\203\12oS\5\92\26\180R\141\226V^\22\185\176\16\170\182L\187\255l\155!\185\178C\134\132\178\150\139@ Z\16Z\20\138Ci\8\140\164)\220\195\225\128+\224\136\167\213%\28\17>\1>}\166\178\230s\148\129\3\188\0046w\246\156\176\13.G\213T\141Y<r'\18\226Q\195\197\207\198\157\179\138\200\22k\207\145\231q\254\248\200@\28Li\25\20\22%=\218\129 Rk\193pw\12(\194=c\25>4m\192\25\12\134Bn\1324\134\187\15\209\1489\164\152\232A\247\2321\160g\210\220\201[\144D\130\219\19\201.\130*.\15\140\18\240\7Q\214V(,9\173mN)\27\132\5\159>#\234TDGT\233H\201\222\236\211\154\10U\25\220bH\14325\92\233\189\1572\226\1540/\217\183\136?0;\142~\199%b\204\144\135\196\17\221\198\149\182\198\128.\22M \144\202\201x\230>\173\132\180\31R\161\132\133\207\15\249\247\0\200\199\160\176\1778\22\1561R'\155\162\200\185\25,Ja\19XD\92\11\10E\18\133AS\5\238\12l\254\10\12\138\172\231\151E$\177\164<\243\132j\142\1692\160O\128\150\170\177\228\158\159\131\234\172\141Y\173E\29%[\187\180\177u\6\1408Iap\4R\186GN\205H\0268zk\206\169\218N\8\191\176\194\251\201[\130\217\253\9*\11\190B\147@\10:Yh\131\211\203!\0006\17B%7\133h,`\175(#\150S\218\169>\244\141\1320\233|\164\183\161J\220\171\194\145m\24\241+E1<&\148DGX\192\128\158\25\162d\182\225Q>\20J!\23\145\205\194fH\25\143\138\0^\245\25Iep<H\143I\130\205\1}\2388\199\21Eu\200\13Z\176\136\16E\164\204mu\158\197!\153\159\6JT\177\149\2\189\25\209\145-Y\21\14\12D\201z\9\29\17\127~\204\144\169\129\137\9\179&i^\21\141elc\27\11\159>\1909\140,\163\231t*s6c\238\1323\142\229\240\142\176\8\25$\0040\144\22\217T\175A!\167\146\240\247\212q\28c\238X\130\1960\204\173\28\152\207Jq\199\128\142|\195\165\197\173\28\225\135\212p\249!\139JUX\216N.\142\24\220\1\211\132Y\1\143r\174EKJ\216\34\227\186<r`\148\245\137\248\13\136+\175WYD\10E\196\9EN9\192\145\175Y\140\1282\15\169\3\149\133\146F-\193\10x\224\128\27\2\1\141\155a\217\181\25\19ek\140\247r\139\179\131\4\222P@\155;|\144[M\233gn7\18H\17\167GH\219\228\159\227-\153\2271\22r\239\199\224%l\228.\154\136\10\152\225\243\28y\189P]Z\226\22\139\1\202h\205#\170\220\25\143r\201Y\2242\192\147KD\192-\129\172\22541\188J\0A\1963\155\219GZ\202\129\28\193b\24\2>\190\200R)\171\11\246\22\128p\238\197\220h2\5&\132\132\184 \0028\199[Q4\13\0X;e\172\199h\20\241\34\132L\196H\185\197\34\226,\187\128\139U4\191\16\208\229Ln\128\16\18J\195\255\192l4%.G9QIq\149\1940\211\226M\198\128\24\17EB~\229$\225A\1740\203\225\7a\169\197\163D|\174\153\242\144r\92>\225\152\2375\5<>\2416a\132<\208\21\131\28\166\28\136pN\22\133x1>\144<\136\221\4\190\4\9`\180{\28\2\1749\228\8\184\231!\17\160H\206q\0229\242\13T\150\206br,3J\151\221$\196b_\130\19-\0289\11\134\12\8\185\20\18\158R\214\143\202\169<f\149&\212&\146\1477|\236z\196\225\8;\243\137\11\174p\240\204-\148\242{\237V\222DC/\196\178\178\195+s\207+\219\196\136\193c@\132\230-\251<<{\7\7\253|%\21\185\245\192s\6\142e\149=\217\7\158\20\250\205p\26\151\7*\245z\205n\203\170\134t\194\222\211\130\214\134\185k\199\7\131\199\179Q\181\225\222\218\168\3\233\130\237\24\2421\144\211\34\162\204\229\194gv\6\128\16\161)\10\232\29\192\144\11\9\211\190 m\179\25\6\197\22099\162(\133\254\177\3\211d\178\26\246g\155\249\2\13\132r\231\203\153\9\146\237#\216\25\14\201\156\0073\164\170X\191\5/\155\255\250\9\139e\16\138.%\198\248)xD\189\203\164\149N\245\209\146\178\1\190q\231uD^\127\201\142\177h\178\165~*\151\156\255]\217\243\255\1/\152\255\142-A\220\4\0\0\0\0IEND\174B`\130",["TracerGalaxy"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\3\0\0\0004\152\1284\0\0\1 PLTE\166o\218d\160\239\166^\214\170d\214\149+\208\208J\203\165h\216\203T\207f$\205\208X\207\163\139\226\217U\206\232\217\243\165-\205\136\134\228\2248\200\144)\208\209\153\227\221\165\230m\34\206M\34\197k\163\2401\26\192(\24\184\157\146\230\2248\200\1820\200\223\202\240\2248\200\137\161\236\212\140\224\2248\2006\29\192x\144\232\143\193\246\182\212\248x\192\248x@\208W\168\247\2024\200\1742\204\1790\201\2014\200\1810\200\2024\200\1741\203\147w\224\207D\201\174c\215\2036\200\139\130\226\142(\208\148v\224\149u\224\2066\200\209C\200r!\207\206C\202\170d\215\147w\224\1820\200\1993\200\140(\208\196R\208\247\246\248\1983\200\196R\207\171d\215\205B\202\142\130\224\1730\203\149u\224\141\129\224p\148\234\134\131\227\137\130\227O\178\248\171d\215g\162\240\168g\215\207C\201n \207\173d\215u\147\233\162p\216J\180\248\224A\200\173c\215\2248\200J \196\141(\208\1992\200\208C\201\2248\200\198R\208\173B\209\178\202\221d\0\0\0`tRNS\226(W\161Y \29c`\239\234\163\225\30\34\225\164\239\163\150 R&\26\160\144\242\180Kaq&E\136S\144DD\0pn\145\142\178\249Nl\180\251\213\144*N\176\176\211)q\180\144\209MH\249\251*\178+\143\212,+\177KLq*KJ\212\246\17\146n\179\17\213nqM\17\17M\180\141k\225\227\150\151\0\0\16\1IDATx\218\181\220\11W\211\202\218\0\224\154\148\134\182\1l\180\10F\234\214}N)\133R\185\181\20,\196R\20E\5\145\13*\208\254\255\127q\222\203L23\153\180\184\191\245\205Z\186\92n\222\199wn\201d2\217\185:\150GP>}\250|vvp\224\238\239\239\187\131\193\160\221\238v\175\23\184\220w\154\205\230\10\150~\139K~n{{\2517\134\2302\129\238\4 \159\151\241\26p\150\153\193\189\9\204Y\129*\2\187\8\184*p}].\0159^\2s\22\224\19\2[\12\236\171\0\198\151\135C\142W\128\223V`\235`\247*\1\186\20\143@y\216S\128\15\4\212\167\1\148\2\198\7Q\168\3J\13R\192\174\14\208\191\239GQ0R\128\15J\0134\224\135\1\180\187\156\127\24E2\131T\13T\224G\10hs\253\203A\217\0\182\211\1927\19 \1\226\131(@\163\167\244\226\135\15I\13\24x\148\5\180\17(\167\129\185?\0\184h\227\136\128\250\195\0!,\169\128Sx\0 [Q\8*\224\132\17t\195\20`?\0014\161\223r\28\167\22@\252\4@N\6[\10=\136\199\26\232\192?\4|\139\129\184\17\186\24?\160~d\160\215\243<Go\2\29\168nm\157\170@\23\136AY\1\1880\10\157\194\220\195\128b\183\203\194\128\170\208\164\4\162(\154\4\252\216R\186\161(\133\182\4\226\12\182\183\191k\192?i`?W,\22/b\225~\169\201)8_\29\7\19\176\2\159\20\224\28\128\163\139\11A\148\229Eq\12\157\208\194\1698\0138\7\224\232H\10\237\182\0\26\13qA\253>\17\216\189:\7 \199\0\11\247|a'\0\166\178\210\4\10\240\141\129S\5\136\5\0058\132\248=\19\248\34[\241u\12\188\141\129\11\13\200O\6\170\18x\203\0\21\232\206\235\251N\231A\192\15\5P\5\29\216\203\0\190I\192\205)@1\170\168\192\161\29\248B@\149\128S\6\222Z\129|6P\141\129\211\92.\247V\173\0034\130\10\236\217\1297\254\155\229\229\229E\4\22\133`\2\141\137\0\2043\1,F\149\127\13\252X\132:,\250\165R)\167\212\225\226A\0V\161J\192\233b\169T\209R\16\192j\163q\152\13T\169\21_3P\225JX\129=+\240\5{\1\6\194kj\132\146\239\151P(\254\9\240M\0T|\159r(r\129V\164\201\176\138Mp8;%\3*QT\169TD\184_I\3O\159\166\1\30\203\139\139a\232\195\130\2\10f\129@\228\23i(\18\144\159\6\188&A\198\19\128\191?\28\248!\218\0\171 \235P\148\211\145\128\217\12\224\139\6\1324\150r\197\138o\1f\237\192\23\158\142\208\143[X\13\140\207\21!\147\226\219\7\2b:\194H\2!\0081\30S(\226p\146\192j\30\202\236\236S{\27T\151\171\213*\3\167\139\139.\132c\5xD\27\0\1504\224G\127/\235\0T@L\9\30\138\12\248\225\134o\3\222\240t$\1.J\148\1\197\167\0\255\191\142\14\212\25\240\163P\2[x]\164\18\3\11\157NGVa\246\169\21\160\12\170:\240\214\0\30S\188\29\248\15\12>\4~0\176\155\0 \164\129g\207L\160\250\230o\184\164-\211:\7\214\236\4\2489+\240\235\151\9\224\21\165Z]~\243F\1\174\176\21S\25<\158\205\2\190T\171\127G\208\145\0\156\197\192\2194\144\159\0\192\170>\212\128\183\6\176\166\1\207S@5\12\151a>-\131p@\221`\1\92\159\128_:P\23@\149\22\9gg\244\236\181k\0\155\12,2\240\204\10\224e\145\30\254\0248\183\0\212\138Y\0\199#p\198\25\156\155\192\218\227\199O\158\144\128\192s[\6\2\216\178\1k\10\240\151\1\252\163\0\159\4p\149\6\30g\1\245?\1\158d\0_d\27\224C\188\0\206%p\1\192f\2\204\2\240\2529\11\10PU\129\131)\0\9\10 \235 \1283\27\208\153\0`\10\143\34\159{A\2\180\92\20\192\5\0\155\2x\146\5\248\225\255\17x\244M\5\14&\1J+\10\160.\23\155\2\216@`_\8\18x\1836\13\192G\248\24pc\0n-i\224/\19x\148\0\159% \5\4\214\1xg\233\134\24\168K\2253\1\27\0188O\3Ol@=\13\224\134P&\0167\130\29\216\128\34\1Z\250\11\224\133\10<\179\1\143\8\248\204\128\171\1\235\255\10\216\151@\209\4\2285\197\14\236\164\0\172\195;l\132\24\248\139/k&\240\168*\1\165\17\4\160\244\227/N\225\217\255\7\240\153\0\189\0141\176\166\2\191\12\160\158\13\196\3!\190,\18\240\212\6\204O\7\92\223a\1np)`~~^\1\174\228\140\20#\137\175\171\143\131Y\9\192:C\7\230S@.\233\199Mqk\160[\252\172\21\152\159\247C\19\200\233\192\234\4\160\14@\228\207\203nt\92\20r|\131\226+\130\0\242\138`\2\178\10\152\192b\4\130X)\1p\189)\214\24\2\152\157\14\4\2\160g\151\163\235\235\182X\164\8`v\10\0\23\132\24\224e\127\187\13\0.\180\164\144\9P\27\30\160\128\209\240\16\8\207\14~\165Xn\195C\7.\217\165\0\203v\13\1527\128]\1\192\19L\5\127\149\219C|rk(\192\247\201\0\175\22K\17>\131!0\24\242\227\171\20\178\129\13\13(\225\227\19<\138\249\176?=l(\194\3\1\16J\248\0\229\195\238\242\176\215\171\141c!\11\2161\0\217\15\184C\222\171E\129\16\242\255\14\240Bo,jq\184m\7vl\0\214a\128\219\203P\26\162\29\14qw9\0198\176\1\188\173\136\241\2228\19\216\201\6\218KK+B\240\189\150\29\248\248\209\10\148\240\9n\208.3\128B\139\182\213L\224\227G;\0C\1\0\24H\229\159B\144\187\244\26P(\164\129\147\147\18\21\31\231\194`T\246\188\158\182\197=\0058\149\241\21|\28\135\173\209\145GB_\188h0\129\143& \227K8\21*\184\205\239\145\208\199\130\241\26PH\1\167\240/c\137D\193?\0065\207\235sy\255\222\10|T\128\147\18\0192>\12B\136\247^J\224\246v\26\16\183\1U!\224\26x/_>\8\1606\140{!\194x\6\238@x\201\128vg\18\241\25\128_Z\188r/\17\240\238\238\238@x\249\222\0\10\211\129\203\203\27\135\1 ^A1\0c\28\152\128\139\0\9H\204\204\204\128`\2\5\0138\197qT\145#I\0007\14'1C%\5\20\12\0\175\200\34\5\0\92\4X\152\177\0\199\6p \0\145C\9n\19\4\220\192\6\189\5(\20\142Y\136\129-\4J\145_J\0\151\129\175_\157B!\11\216\145\192\22\3\152|\169\4\127\128\185\9\247*\135\129\175\252\195\5\0218>\166\191tT\224\148\134\16\2''\8\28\184\142#\1\252\233\250\4\224\140\0\145?\196\2310\30\1\199\177\2\5\2\142\11\142\0\206\206d\6\28\207\9\28\0288\92\30\2,F\139\167b6\193\239\176\225\189\139\155d\203\142\179A/\155\10&@\241\199\248\223d\6\161\4N\0088\197x\216j\218\216\128\31\248X\16m(\1\145\192\241W\9`\27l\209P\2449\1\2\224\237+<\140 \128\165PO\1_\211\128\31%\9\128\176\156\0\133\135\1'J\2P\206\178\128c\19\224~<\225\18\199g\1q\2i\160d\2\27\15\5\182\166\0\28/\1\25\207\192\6\221\222\237M\176\241\0`C\5NT@\137\215\128\164\6$L\00062\128$>\6\248\130b\0\27\27\1472`\224F\8\242\198\162\0\0072~'\30\1351\128\4\199\11\128\239\238\10\128SQ\5\10&P\16\9\176pp\192\187a\185\19\190\20\240\92\150\241&\0\2156\188\146\136x\20\220\24\160\178+\4\173\6:\0\4]i\8\184\132\171\167\182BR\128\29\163\9\18`\6\222(;\28\127I\130\178DS\0\26\168V\192\243\132pyI\194\149\171'@\128\179\92\227\203Q\161`\3H\184\228\2\15l.\174\2064\0\222\187G\203\34\222\10\0\225r\252\254>\2\149\168\20\199\211M\193q\150\141\4\18\224\238\142\4\188\127a<\0089\6\92*\224\17\16_P-\0\9#~b\166w\215TD\184\10\208\229\219\6\192\187\245\17\20)\156\19p%\128\253K\188\185\203{\138\14\192B\1\227\1\232!0\16\2\189<\134\208 Z\132\248)\192\171\151\30\1\195\225\8\14\14\196\15\254\231\216\152a\20\164\128B=\5\188|\233\0170\28\12\136 \128\26\243J&\144\9\220\190\127\143\192\207\159\4H\193\221?\231\182\160N\185\156\0\220\2\208\239{\222\207\159?=\4\240\204\130\172\134\136\188\20\241\217\0u\34\8K\4\180e\18\174\26\207\1281\142\20\0:\17\128\165r\34\12\220\184\92^\138\149z\0060sW\139\160\13W\0XZ\26\210\233\17&F\28?\26\149\241X\18\15w\1778\210\128\187\187 \170\1\176\210\212\133Q\92\240TO\20\198@\221\0\250\208\4=z\150!A\28aa\192\243X\0 \200\6\250w\28/\1322\11C\138\247\136(\151k5\207\14\204a/\246Wdi\2q\127\207\192\144\158Ty\142x\162\220\165\129\15\31Z\26\208\4\224^\3\208\240\188d\153\157\6Z\173\21U\184gA\137\151%\19\128gQ\5\232\160p?\252C\160\161\0$,\149\179\129\216P\1A\16\128\4t\199O\217t\6\144d\161\3\13\1\176\128\128Y`\214R\180\31\8\1\129\185\185\150*H\160\147\1\192\245kf&\168i@>/\129\134\2@\127\218\129Wz\21~oo\195~F#\22\20\128Ob\165\129WZ#\2px\152\0\141\166\20$\160\150~\159\4\173\27M`\181\153\148\21\139\192O\172)\192*\172d\1\1836`<\150\192\2344\224}\10\128V\172E7\227\127\15\128\16D\222\248\230F\23\212\0256\1\224\20\28g<\14\2\217\0100\145\12 \0172\128<\0\178\21\26p-BA\3\154Y\192\247\239{T\7'\17\198=\223O\3M[?2\176\199\0\10D\140\189H\7\154&pk\0{\135\16\239\251h\212P\25\215\188^\26hN\6\240\186\141\203(\216p\4\1\230\254\4\224}\10\152\205Ch\132\139\184\16\135\195x\12\215\144\4\208\198E\10\168#\176Gm@\133\27\18zt5\22\180\177\157\1\204\198B2'`@i\241|\232\152\129[\21\144\2\29\177pZ\10\0\165\17\255\243\195\17\29\184\205\2\246f\15i89y\29\224B\241\145\223\235\153\173\168\0(\28R\22\22`\21G\183\31\246Vl@]\2R\160\17746\0\154\31\10p\171\2J\10\135tu\162\193\4A\240JC\169\133l\196L`O\0\173\198\216\9kc\23\129\184`\10\205L@O\1615\30\195\254Q\205U\227\215\214p\5\135\251\177\12\188W\1\163\14\249\150c\1\240f\15m\0\27\194\2\184\213\128\239J\29\16\128*8\0060\8\224\232w\15w\148\31\0\208\144\214\0\183\141\147M\0}\11\240]\7\184\23 \240\157\6\12\9h\165\128\186\9D>\141\3\4\222\169U@ \174\195$\192\199\183\16:\224\210\154\169\2090\26\193\0\182\147*\196\192\187\184\25\134\238*\1}+\240=\1\176\27\26\2HR\224Q\201@\223\4\234\26\208j\141\25\16)P\17\2.\0\212\161\148\1\220\212x2\174\233\194T`\27\239r\8\4\145\147\1\128\176\2\207\0223\178\14v\0&\19Of\21\136SX\185\243\253;\19\160\233\128'\137\241.\215\138/'k\182\20VV`\201;\9\160%\155\184\8\24)\8@\233\6\21\160\248\237\185|+\184I\1/^\168\205\136\192\7|\191\145\13\172\186\163X\160x\20\226f\164\215#\244\130C\5\182c\0\26\209\29\149\221\4x\193@\146\2\11\26@\203\4*\216\4c\183\12o\92\2154\224\197\159\0\174\27\4m\23\127\28b6\143\142\214\255\0\248@5p\131\16>\31\128\159_\235t\186\190\127\177\174\215!\27\160\165\251\24j\16\250e\252\0\1W\172]8Do\164\208\186\187kY\1\140\135\185\236\192c\166_.\139\175Y\186\23\23\235\6\208\11k-\238G\229\29\11\2\240\151x9\244\202\229\8\191\30\225\15j6\215\215\21`\141\0X\139\216\0\248\187B-\8\213\23KAy\147\0\163\17\224\12\191\5\152\195\4\188Z\16\248\226\176l\0\241E\142\23\130\210\138-\19\152\195xj\2\143\30\181E\21\186\18XW\235\208\200\6\224r\214\27\137F\164\22\136\129\245\184\14\19\0L\1731\30\194\179\182_\198O(\224\24\146\5X\157\0024`#%\8\139\28\158\196\175\175\235\211\193\4\234\2\192\167\158a;\8D|\26X\155\10\172\0P\14\210\9\172\191\211\26!\3\232\211\178\174\13\159\161p\252\5\142C\19X\205\2x'\1\129v\145\226a\24\23\19as2\0\1879\8\224v\20L\34\25_\137*V\160\145\5\220\193~\5l\195\196@\209/\154\192Z6\208\199\237\24\184\141\11\160{Q\241\143..\30\4\220\222\242\150\24\196\195Bb 2\128\10\28)\141\152\13\240\142\128\5\184P;!\27\144{\10f\21\244N\156\12\132\17\236\8\204 \1606\226\186^\240T\149\181\23ff\224q\197'\160\223S\187\209\140\215\1299\5\128O\157B\0\224}2|u4\196\167\2554\176I'\4\19`N\5f<\172\193\12nl\226H\20\128\145\0\206\14;\16\183\34\237\140\254\180\3\155\248YP'\185?\230U@\10\240V\28\2475\151,\0\196\251~\183\29'\144\215\1a\224\214(\2\247v \26\180\227\181Z&\208\235!p\223\225\153\160\180 T\128\239v\9\240\219\14\12\17\184\199\8u\26lv\225@R\187\195\1430t\144\133\190N\211\142\15@_\0160D`\1\128JE\10\152\15\220\176\241P\149L \191m\2\199\133\25\2185\131%1\2\11\215x[N\128N[\137\183\3\199_i\223\13\1282\1\215EY\7\140\167\173%%\1\19\224wU\2h\223/\8@& \246\182\148\4\14u@\188\172\1947\251\1805M_\233\22\139\26\128\207\191\28o\1\230\231C\31_V\129\128\147\177M\223\249\22\165\16\199\0159\158>H1\1?\154w\240]\219\136\128.gP,.\200\4(>\168e\3\243\243\5\1\140\232+[\4\240\20\209\130\10Da\92\3\11\192o\170\92\6\186\216\138\18\16\241\205\158\215\155\4\236H` >\244\149u\144\1288\14%\129\223)`\199\193We\174\1\224\193\194NS\5Z\24o\0056\240]\153\242\1772\29\234\139\1\17O_\141S\13\20\128\143g\198\192@\5\138xp\159v\15z\2420\149\13\192\3\162\0\208\171\190\129\168\3\220\23\17\128\147\137\24\143\155\203\2260U\220\134\6\128\231\26/\227:@\2\18\128g\206\209\8\142\18e\2\226\140\235\25\1\2511@U\240\163\2352\2\184#\208\235\201/\231\15\183S\192'\4\14\4 \26\129?\169\250C`\223\0\138\240\225v\7\0\143\170\160\0\191S\192\153\9\240|\186\198/\186\240\92\0314b\234\227\255\156r^\155\1\203\183\255\0118\12hs\127\165\149\13L\248\223\23,$\155\220)\224\127\223\215\228C\147m\210c\0\0\0\0IEND\174B`\130",["TracerHearts"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\11gIDATx\218\237\157?l\220\200\21\198\127\218\240\128aGvR\23\149rgwV\169R\238\164T\231\235\214\157\220Y\157\29 @\236N\238\172\206\235\234|U\172\206*u\157\220\201\157\182\92\23\7X\29\9$\0\167pp)8\203\157!g\134C\138+'9\142!c\181\154\229\2518\156\191\239{\239\219\141\223\249\190e\194\8`\0040\2\24\1\140\0\254\232\0\34\199\251\162\246\187\92\23\128\141\223\219L\175\25\134\9@x@\200\245\128\136\26\230E\13\136\172\129\16\195B\208[@T?\2\136\181Z\5 \145\21\28\185\142\22\208\205\199F;\200\234\174\229\208\247\223\28\5K\243{$|R\239=$\231b]\2210\170\25\23\196\220\231\13)\0\143\129\247\0d<\229s\163E\194\199\143\19\252\170\15\8\245/\229\3\219\20@\204W`K\189^pH\1344\250B\184q'\136\200q'e\23\220\130\234u\226\188\168\232\208\2\245q\213\0\16;\159s\14\196\150\1915\7o;\8\233\6P x\201\204\242\209\151j8\218\205\11\163\229\154\1650@h\16\34\11\1989\211\6\132)s\207\221\151\157\215\221\14\165\201X\205'\206N\136\234\132\130\132m\3\194\148\0059Ru\194\213E\132f\190\252\236C`\193\141\246\217M\182\129O\234\179E\189\27G\214\198\146,\180V\152\178P\31n\222\127\249S\154\127\201\158\250\203%\167\234\213\17\187\234\213\5/l\143\1609\21\235\247\243\15\224/.\236Z\253\20\193[\238i\2242^\1\207\213|R\150k\158T\173(\221-\176zF_y\7|\133\202\188\189\196\8\14\184GQu\193\130\148m 5\222\187\199\1g\245\145\212\92\142\155\203\145\185\20\201Z\237\132\152\164v\255\203O\213\199\1965O\200)\200]-\224Zv\218\215\193-K\187\216k\9\179/E\150\1c\155\237\219\150\225\175\198\211v\215j\92#\178\142Y\187)\223J\248\169\241\8\236\181\130v\197\182\238\230\238\130\229\251gd\173\2303\206\15472q^\214\252\231+\5\146\130\23\214\169Z\239\146/T\205\193\206\5R\27\29\146/\204\156+\1\196\204\248\162\213\246l\203\187\20s*J\217\225\196Q\243\1529\1536\13U\15b\227\150^2\29BB\204\166u%\157rCAn\219\208\12s4+/\155Sp\195\212i\222\218\155&\1836\189\252\201\144\228d\220p\200U\245\247+\14\185!\171\214\210\250lz\235G`[\196\0041?\147\2\25?U\139Xa\223On\12\226)\21\218\174h\9\226#\240H3\142};\27\13\212\7\154S\247\169\218G\174VR\219nz\160\0220W\210\242gK\155\251\157\230\135\4\224\218\31\183\172\164\27\131z\203\133\199\185!C\29\20C@\232\176\146n\172\129/\232\228\222\217\24\9\139\17\192\8`\0040\2\24\1\140\0F\0#\128\17\192\8\128\255R\234\182\237\168!oU3\248\92 ,\175\164\229\226\194\250\25\25\2\34\10d\130\132\147\1jc\142\172LQ{\11\136\198\145\219w\222u\241F\178\223\233X\212\188\30q\163a\139\218y_g\140l5= \220\241\3\186\195\165~\217\21\3\180\172\29\27\212\149\157!\147a}\192\230rJ\184\207\01410\231\162r\186\136\6wR\146\190;@\193\156\207\228\20\170^\225\226\92\235\143\160I\219l\242\172\230\9\255\202)\159+\199\211\1387\186\207Q\1417\184\23057N\202\199\203\152\164\138\11y^\145Nf\185\226U\245\140\203\230\127\206\3k\205K^)7e\128\159\176\238\251}kaBV\229\177\214\2\239\241\209\20O\236~b\219T\188\234z)o\188\230\225\13\9\155l\146\240\198[o\1397\164Z\159r\174\5\230\240;P\28\186\187\164\236\147\170\255\241\242\9\219\28\24\166\133o1*\145\198\236{\152\224eyDB\194\163\150Z1\176\175\174*\252\171\161\168\238\127\179\165\249W\23\143\131\234m\177\169]=`9\158\6\174\166;\236\4\214\156\134.FeS\133^v/x\225\223!F6#\16\238nC\34\190\247\142H\134\3\144\148\142\246aKn\0071\1772|E\02174\92\185PW\246\2X\145J\231\131\0038\183s\176\19'gz5\168\249+\23\7;qR\177\191\12\10\224\23\27m[\7 \13Bv\206\229`\230/\153\1876f\19+\15X\162}\29\192\136\135\148\140\215\234\138\22\222h\226 W\202\231u<\8\128\227\218>\160\181\19.\219 \227\134S/)\223V\10\224Tm\202\10;o6qP\242R}\232\220K\202\183\175\1493\206\213\2058\226\240&\173t\2449\179^\173P\1282\159\251\130 \34\7\11*\212%r5\133L{\222}I[\23\181\19U\235\209\204\220\156'\196\158\208\4<!\11\1332\239\10\131l9\27\154\16\146*\2083d\224=\173\2\150\188\230}}\0\141\249./\2464pz\190\0107\239\247\15\172vpi\21\164q\2288\168\232\179\222i\21\172\145\185H\251.\14\10=\2060E\176\239\237\1443\206\213\160\203|\164}8sZ\135 H=\16\202~/\195\205\195\159\254\230\7\240\141H\253\1927\254M\1967~\227_<\160\224\7c\212\255P\153\207\249g\168\249\16'\213r^X^(!\179\204\12\177f\190\0087\31J^\155\193\171\9\130\148mcf8fa\152\15\14\130\15e\207\155\16\244\201\169\156tz\152\15\223\150Km\133(\200\201\201\152\243\17\128\143\204\201\200\251\152\239\22?`\182B9C\92\2\187\10Z\15\243\221\194x\204P\199\130XE\11-C~{\152\239\26GT\143\182,8\0035\223\209\199|\159\16\142\186SR\132\184#\135\141!\1779e{\231\224\244\13b\17Ce!M\6;\235\202\1612\173\24)\155\17\192\8`\0040\2\24\1\140\0\24\227\7\184\203\216\226\187\138\172v\2YGly\167\212\241h-\198Ex\218k4\248\3\176e\159\22\238\1350\212#0\19\199\169\165\142/\131\25,~\131\161[`E\251\235\169\142\177b\206\215\214\7L\175\226\223\21\153{\193\12\152*n\241#\127\181=\134\201\224\227\127\159G\138\158\218c\151]\246\212o\143\216\183\209\215\238 \150.\167\34\221\143\246\179\22oa\166}^\243S3u8\234\145\196.\188\7\177-g\218\231\150-k?\26*\137\189\250\236\5\135\184\152\195 \1\4w\236T=8KX\143\168\2398\212F\0\218Hxg\131\28yS~\235\30\128\216\29\142S\165\206g\204,\158\212\152\25\1536%I\151\2\131\30\188dsA\152\129I\205$a\9\188GrT\3p\202\7[\190\229\10\128\208\0028\18vx\12\192L\11U*\239\234=\243Z\20\153\180d\174\127\224\186\202>\0078R\188a\225^\13\5(\247c\194Tk\194S\174\128\7\218\29\205\152\25\30A\217p\225\165\142\148\191\204\230G\155\212\132\31\4\187L\171'Up\196\22[\28i\239L\217U\243\189}\177\149\202i\153qHA\193a\245\187\180M\199Qc\4\28h\2277\6~4Ft\12\28piM\240\19\141\132\241W\180\166\252E\150X\15\17943\170\239\7\248\213K\143\226Y-\244/(\2251o\165\166n\130\19\31e{\202\223$l\190\10\174Qg\159e\155\134M\147\190o\143\1578\247\238s\1653u\188\133\182[\238Y2\142\157Tm\1\28+V\185-\11\217\255\142\179\5\202\208\133\153\17\176\169\207\2313w(\130'}>\224`\178\242\131\11\149\166o\159\207\207|T<\183\242\1486\179\200O\140\241\144q\236\206 \31J\145i\21\206\185\148\246H+\243+\9\143,\156\19\235+\9\149zR\184\0075\239\138)\165\130\144\242\0014%\162\0006\2486\167\227\213L\150\169}A\206\12X\180\167p\15+\140\166\239\140\18 w\138\161\172\1@\207\20\238!\1\244J\225\30\22@\143\20\238\161\1\220\153B\223\200\25\141\0F\0#\128\17\192\8`\0040\2\24\1\140\0F\0#\128\255\25\242Zt:\27u\168\29\154\252\222?\251\158\190\177\229\194qa{&u\183\218\157\142\231\225\135\244\246\2502\92:^4\146\218\129Z\174\136t\208\214u\145Y/\8[\234\183\233\162\17\181n\181t\233\218\0\152\180\245\210\1607\3?r\198N\163%*\215esE\195[\188\18[o\214\23\26\201\231\213\172n\134n/\243\233\31\178\13\192g.\249D\25\202\172\131\136+\255\34<dWQ\26\11>U\185\250\194\224\14\130\4\147Kw\2373\139\12\240\153\242\24\155\217\247\130\148\3\14,\18\193\175+\149NK\202\139\205W\188\204 8Q\247m+G|\209H8A\204\159\13\162\206,\11\229\228o\178m\22\229\246\210\252\182U\240\20\131\138\188\208\0\2365\168J\26\137\207\11\3\130\3@\169;P:h\241f\146\197\234\174P\173U\180&\197\29jz\165\21\128\137U\232\243-\4$\180\159\144\146\144\144r\18\144(\15o\141\145\34\92\196\165\224 8\165k\153\254\31VR%\2`huL,\147\201\143\193k\233\30\9I\135\252\243\31k_\205`M\255\223\233\148\224\152\6\183V\249\224v\218\210\255c\14:\237'\194\211\255\203\210\152'\162Z\226?\29/\184\11\29\1\151\1439\183\179\231\220\153\8\128\248^{B\233gN\191\3\144I-\231\28\21\162\177\1742\175v\8\142GP(q\243u\1493\191n\185D\178\184E\1665\173+\200\194\167?\176\2200\157\173\241\254=\217\247\178R\0308[\235\3\144\230WiL\26\234QR\233M\15_N\141\205\136\180\247\129\18\225\5\215\131\155\191\230BS!h\253\26\145Tc\206\25D\4\225\137\177\29q\180\0U\232\233P\226\7\212D\16\10\255L\184J\246\206\172*\244}\203T\19A\240\136\231\215\197\15\134\130P\138\231\7JB\181k\241\2473\239\20A\1528\164\220\138\129 L\141C\137\133\252\1598\191\14`\8\8\173\230\221*\28\210\128\240\184\135\34I\198c\223\145\172M\14h\213\25s2r\158\178\232d~\193S\245I\233\15\251\241K@\232A=\9\207\28\218kX4\24^k\34\8\222\192\15\191\143\168\155\248\1}D\16\218% 0N\204\155\173\11\213\145\154t\2e\0\194% \150\16\18\239\185y\170\154>X\133 D\2\162\2387pC\168\155\151C\168\247\215\0297\137\19\194\180\234\247\29\242\240'\29\149\7\150\195r:\140\249n\10\12\190V\176\153\31\92\129\193l\133\27M\131\226\164\250\182\150\162k\172\225\164\243\151\7\173 \252\170T\171.\249\181\175\249\174qDM\5\207\11`\207\255e1\12\172\192`J@|\128Jq\168W\160gt\171\19n\193\185E\2\130\187\148\128H\13\0\127\28\9\136\1\131\253\250G\211\137Q\2b\4\240\127\2\224?\128\24\9\173\158\220\202\149\0\0\0\0IEND\174B`\130",["TracerMatrix"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\10\228IDATx\218\237]-\151\229\198\17\189\214\17(1\13\219e\14\12\0923/\203\134y\152O\152\161\161\243\15b#;,f\14\139a\254\129\189\204\11\29\150\192\176\192\236\162\204C\171b2\144\158\212\234\238\234\170\254\208[o\206<\159\153\227\157\237\145Z\173\238\170[\247V\213~0\227\240!\231\11\0\216\249\242\199,\255\207\206\200}\28\5#\221\2358W\235\17~\158\227\9\1287\24\0010^\5\19\92\190\239\163\8\140\151\235T\174\223-\163\196\9\2367#0\200{\254\229\231\225\216\235S\146iTr\5~^\127\253Cppk\128\240\9\8\192+\252\211\249\155\23 \0/\183\139\167G\241\190\6\254\4x{jyU\200{\18\10\158W\27\229\188\130.\184\5C\251\248\235\194\145\159YGE&`\155\132t\27DW\143\229+v\198\27\17N\250\244\234\237(\185\30dZ=\202\153@\252\240\184\27\211?`\20=t\182Q\193\4HY\238\163U$\225\185\181Q\206\232\15\34\166\248\197j\189\158\172\203\207 \188\196\197{\182\143\0146\238U\228\182\169Q&K\200\222\210#j\23cv^\31\149\92\1\201\137p\1343\178\142\10&\224\254\146\252\230\194\157\194\145\157`\26\213G\150\137\132mU\242\9\205\186\242\10\172F\201\176\184\2\182`\139!\178\220^\245\244\30\182XF\5#\250\162\219\167\241\0\11^4z:\250\130\219\167=\189\21[d:#\223\211\211\230\229\216\2499<\171a\216\188]\209\2066yz\219\217\233P\247\137\221\152r&Q;\129\146\15\181\156\0\169\136\128\210\184\160kpS\233h\198\177\133\183U\251\236wn\246\244*\182(2\197d\192\3l\192\22\92\190\2d\192\3\22l\145X\1\237\24Q\244\253\198\157\145\134-\18\128D\246\243\210\155\149-Bb\175\28'@\222>e!@\183\155\27\210&\234N\224j\229\135\195\4\166\205\2263N\13L\150\155\223\129\2405\2381\225\21\158\131p\193=\24\211\138\137\249\188\9\16\8#\6\140\193\136q\221\189\0235J*\250\92_\1\129\240\20?b\4\225\15\1526';\224;\140 \252\30\175qI\5\153m^\193\136;\199\207\19\128a\253\25apB\147\134\159N\176\240\140\9\15\9\183r\194\4\142\167\245\250\18\166\245'\195Y\1\250\187\192\3\34(u\189\220\176=9\214\149\224\179'\192\17WJM\162\163\140\9\92\188x\198=\255\2119+\224\218\129\171!\250\211\193\18~\6\6\227a\245\225\167\217\1\6\214[\248\187\253r\174)\142;#\255@\222\196\25\185\222\255z\10&'\250\225z\8\30\187F'D8\147\1795Ko\1753g\9L8\28\172\0\23?;E\9\11\133-\255\28\207\192\2487~\3\194\5\223\20/}\3\189`L0^u,\130\184\9\9\192\247+2z\6\6c\1362\31\181,\194v\189N\136w\143\22\129\206c\17:#\186?\141E\232\5\216<5\245\255,?H\247.\181\2i\2\1909\174\159\6\201\191\221\169\230c\153\12\157\197\34\244&F\1432\143b\177^\176\220\250\139\213\18>\219v\243\136\175\240:#*\1606z\193E{\127\21,\2\210\20919\142\1684<\165r\241zy\223S`@\184\161UHN \155nU\207\194\176\129\155$\34\162\8\141V\27\15\239\135\152Vl\201rpz}\255\159\29\240\192_\148\141\149~\250\239V\132\253\17F\188\193\253\26\244\178\180\2\228\196D;6\26\214\253P\190\22\195\10\249i\205I\16\226\2\194\151 \16\190=\24\145\207A \252\25\1753\247\3\1\24A\184\195S\140\248;\128\7\220\135,C\239!\160\235\169\1596L8\202j\135\201\22\176\227Y#,C\127X\168\253\253\176\179\9\151\175\146\237\200zX\219E9\189\201\3\15Tu\2229\5pn\203\15\12\225$\186\168\167\26<\31P\23\21\145'\253\139\130\197\228\24\161#eI\133\252\24yhb\135:\20gH.\219\224\193\241\137\180\158\0.\138\13\92\203B\142U\12\188\225\30\27\127z\176\132\127u\252!gC\243\191\225\30\19\254\129\143W\127\192\184\195\11\252k\191V\175R0S\3_8\9\220C\192\15\236\206(\12\207e:\158\147\193\201\221!\165ia[XZ\129=\21mZ=\0G\213\160\152\22\198\2\174\224\195\9\11^f*<\31\4L@\135\239\172$w \202\182(\168x\216v\190\156\23\225~\241zP)\146\198\226\158\251I\207\166# \233\195sQCx-shv\244\225\242\217\190\142\190s|i\234Z\208Pq\202\135\231\160\134\2<\160\249p\218\8M\11j(\192\0036\31\158\131\26\178\240\128\197\135\0319\19\01354\194\3CC\150 \137\0072|\184\0175d\227\129\180\15\167\2\212\144\137\7R>\220\181\2336\212\144\141\7,>|\191\172\142\26\10\240\128\197\135K\1Z\0265\24\241\192n\189\134\128f|\240\14\92,\242\15\211\219\151k\141\142\203N\226\1\255\244\146\160\159S$\1379\30\200\239\215\224\92<0aX\133\1708A\225\166\128\179BW\239\227\166t:\159\251KC\17y\25:\237\225\128\25\146\12\137\236\233\217\1\29z\229\192\190Kb\185\8\193\171\206\227\7\200X9\144\206Ex\136\241\132VO\239*\1\28U\2x}\250t.\194\155\248\10\232\158^\175/ S.\194\134\27:\207\211\239\7\134\15\167\224\152[\147V\2|\170;\150\139\208\140\31`1,1\230\34\252\138\242\7\142\252\0\7te\158\152a\206E\232E~\0\27\228\216==GY\127\10\128\201\20\132n\34\229\157\203\15\232\245\5\215()\157\139\176\237\157<~\192Z_`\201E(\226\7\216X9\192\134\92\4\145\31\144\19\210\237\245\5\1903J\228\34\132\128$\12\188K*\7\210d\7\167\18\24(\184X\0099\227\147\29b.\130\132\136\210\228K\248\10R\186Z2\23\161\183\200*\21\245\5j.\194\237\234\11\198[\215\23\24s\17\206\172/0\229\34\156Y_`\202E8\187\190\128\29<\240\171\200'\164\214\19\208\234\11\212\92\1323\235\11L\185\8g\214\23\164r\17nP_`\204E\184U}\129\152\139 \173@\1743\138\159\250\157O\241s\17X\1757\212\234\6r\234\13\19\5\14=\208@\9\208^\151\127\13>\27\146edU\186\168X\230\7\216+S\161h%!\151\224'+?\192f~ S\228n\205\15\92r\215\1605?\144-\242\159\193\15\20\0238\180\226\7\232=\173/h\199\15\20o\194V\252@E\133E=?\192\229\217\245\237\248\1\174\1751\169\225\7\184\166\190\192\174\4X\157\145\154\222\31KhL\250\239L<\160\214.\246\209F0\28\205\131,E\143\20\184)\206A\197\20]\2144?@\129\164\231\202\184\172\165\247\167{\6P\149^\16\20\204\244j\0B\2\247S\174\23\192\229\201\206\232G\180,\253U/\248\214\209\11\190_\245\2\224\1414\129\250~D\21zA\171~D\133zA\171~D'\233\5\239Q?\162\10\189\160U?\162b\189\160M?\162b\189\160e?\162B\189\160M?\162\10\189 \183\31\145\0929\16\138\215,\233\5\189V\13\151i\21\228\8Q(\157,\239G\148\174\28p\245\2\202-p\2246\149\3\1\225\17\191\246\156\255\31\205\227\252d\254a\158\231\183\243\15\243\127\231\183\243\127\230\223\206Of\154){Tuh\22\203:\204\26U\218\18J\207\0204\230\19v\133Y\243\236\241\224!\179b\27U\208\147\202\156)\136\162|\194\134\149\3\183\173/\176e\29\14m\232zk\214aa>a\179\202\1\219\168\174\34\232\138g\10\230\141\170\182\132?\205o\231y\158\231\183\243\255\230y\254\221<nv\2066\170\248\24\0262\5Q\144Oh\239G\180`\30r\146\224\253L\193\227\168\253j\15G\197\160\164\31\145\181,\210\205\174\247s\0088\157\212\170\196\244^\179\4\22\168\12>\180\151\128.\223\1475\166\23\184\0176\34\11.\239G\228\174\148\218y\208\6o\242\250\17\165;\17\239\4\207\137\253\136N\212\11\244\152\158\3k\222T/ sL\127\146^P\214\143\232\255I/(\235G\212P/\208\251\17\229\247'l\220\143\136\163\25c\141\244\2k?\162\211\244\2[?\34\249)\27\233\5\182\230x\198\206\0026\189\160\1430\34lj\15\168\243\139!\182\160\156\142\205z\19\224\197TO\9A\203\208\2350\23\146\197\148\128\144\253H\233\5\10Ec\201%\180\160\134&z\129\212\163(\133\26x\251\179Q/\200\225\7\150\136\255NE\13(\173/\176f\19\234\168\161J/\200\225\205\165.\134\213zA*\192\182\161\134\247\177\190\192\26\11\218PC\133^\144cn\165.\134\21z\129\174\16\233\168\225\202\151\23\233\5\2501L\163\134\235\133\155\232\5\2415\208P\3o\127.\210\11\180|B\155\18P\161\23h\157\5lJ@\133^p\204\163\137\5\230f%\160\212\14\132\145\30\0119\4\178\18\16{\5\20_\197XF\229\23AM\0gu)\160v\249\3z\127\194x\167\161\226\252\1k\127B\6\225\143\248\10O1\226E\164,>#\127\160\164?\161\166\4\236\168a\216\34\174\229\170\203\207\14\244mi\127B-m\191\10\15\1685\1\9%\128\178PC\195\254\132\3p\203\254\132\154\0180E\19:Lx ^\19\192\209\196\253P\9\224D,EvK\168\245'Lw)\160,\174\161\168?a\186\179\192b%\154\224\1K\127\194P\9\224\154\252\1\27\17\175\233\5\199D\241l<`\237O\200N!_8\205\138\252\1k\127B]/(\200-/\233O\200BvM6\30\176u\26\34U/\160r~\160\182\255\128\2196)\155\31x\236?\240\216\127\224\177\255\192c\255\129\199\254\3m\235\0112\248\1\203?'\196\21\253\7v\190\92\192\3]\173\236v\6O\184C\178x\159\222\188\250\130,~\0\134\158\0017\173/\24o]_\160\241\0037\168/\2161\237\145\241\224[\213\23X\248\129\211\235\11t~\224\198x\128\222\133\29\176\254\251\5\205\235\11,\252\192\169\245\5Z\207\128\147\235\0114~\224\198\245\5\18?pr}\193\177\137\143\204\15X\241\128,q\139\242=\9\245\247\156\141\7t\145_x\5,n\187\188\222\3aS\165\224j\191\0\28\181;\226\183\24~B\0\0\0\0IEND\174B`\130",["TracerPlasma"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\29\132IDATx\218\157\1571\136\28I\151\231\127S\219\11\145\176F&\236A\23\156\1614\179\141\131\234\131\131.oj\188\146'}\214\167\207\26\201Z\141\167>\206P\15,l\143\215\1303\212k\141>kz\172\149\188.\227\150\1691\22\170\173\237\1305:\1415\178\141\131,\184\15*\225\0062\14\250\1843\242edDfdU\214\148\144\212juUD\188x\241\226\189\247\255\191\151_\253?\204KY\127\214\127\191c\202+4\160\8P(\34BB\2B\34\18\206HI\184#G\163)\209\20|K\19359\5\154-\26\204o\207k\212\249\1426\127k\224\3/9\231\1665-P(\1581!C\1471!4\239?fLF\225\249\196\189\19p\135n\190\186\228\21\175\184E\161d\232\0\1369E\147\162H\209\156\18\154\239C\214\187\172=\18\208\214W\246[\0207\252\1291\183\196\34\131\152\4\197\189L\232\30E\34?\27\147\146\25I\237}\141v\204\212\254:@\177\229%\0053^\0163!fM\129\34\2`M\204\4\1368%\245\140\211;\161#\175\176\252?^\169\225\138\132)\167\220\147\201w\2J\182\164\156\162\129\0073\1\133\150O\210\195%\208\214\6,\253\175\254\28\147\144\240\192\26\152Z\239\201x a\194\157\165'\3d0\218\185A\170\245\181\34b\34\202\167\129\21\10\133\146\137\166h\10B\231\164\4\242w\239\20F{tD\201\254\215\235OD\249\178\150\172N\209hB\20\9\177\252,\2307\253S8\218\171\166\202\172\161\26\254\132\149\236\1786\231E\179\2\166\20dL)\216\1785\171\175'\170D\187\244\240\9(\179\254\234\207Xv?\149\15\9\156\15\11\129/(B\18\182\20\228\168\214\193VF\193\245\190-P\158\245\31\147p\130&%\19\211Z\2\165\24`\205\140%\176%Es\194k\209\14em\31\29{\186S\7\236\183\6\132\156\144pLJ*B\175\167P}5\227\142-%\154\148\148c\182\156\240\145P\222\223\157\194\206\9\168\2066T\187\159\144\145\145[;_O$\1V\230;\25\25\9\9\215\192\143$\222)\168}\18p\215\127LLLAJ\10\148f\229\0%p\198\194\154RJJAL\140\226\156\130%c\2354\181\1640\234\209zZ\234\23\19\147\145\177\149U\219S\152\178\144\235xKIIIF&\239Q\192K\230\188\247\237\255>\9\212rh\134\183O\1273\133\156\20M)\202XoB5\133\8\133b\193\130[\142eI;\149P9\215O\179\254\144\204h\191\237^(\34\25\222\213\138\140\140Pd\160P<r\201g\153\1303\137Q\239\2547\235\127FLFNn\25\159j\247\199<7Ji+\166&''#\230\153\200@\241\200\23\222\29b\138\235\245\143\25\163\216\200\250\237W\196\156[\2279\232\142\0126\242\238zQ+f\196\187'\160Z\250\175\24s\204\152\141\179\254\2505\167\228\209\242\249\26\205\168e\176al\137\189\246,\7*!\4\226\225\141\201\201;\235\159\146\176\16[\216l\10\150q\202\201\0253\230X>q\194Z\212x\175%\172\175\145z\248\173\227dV\134i\206\146\141\199\147h\236c\193V\166P\173\250-\159v\235\128r\20\16\227\130o\217\176mY\177\25\25w(J\235\253e\203\161\171\222\23\18\162P\92q\222\185\196w^F\1\138\144\136\136\130m\203>\204\136Y\154m\234J\161\222\150-\5\17\17!\151\156\2438\212!\9\140$\34B\182l)\156\187=f\198J\196\175\140q\241M\166\242\12B\34.\250\220\190Q\207\6\4@DH`\142Y`~f\138\230W\179\29\161y\151kf\27\203\16\16Z\147+\135\222\134\213\199\134\162\128\202L!\230\140\149\245\19\205\240\237\215\140\175)\216\202\20{\188\227\163\222\13\168\197\171\197\151Qh\2`J\198\218\154d\228\157\192{V,Q\156\160\157m\218s\10\220\27[9\158Q\245\235\152\137\25\30\2\34B\34GC\18~!\224\7\238\172\245\170C\2\147\230\34\170\253\190R\236\216\0253\238\216\136K\234S\189wl\248\1967f\200\234<\4\135\132f\181\205r\239\197j\133\207\129\25\15^\239a\204%\240\19325\250\247\197\134\16\178\228\146?z4\3\2J\207i\142\129\220\28\180\129\3\239\202\15\228`\226\187\210\18\245\21+6\150QB\34\226lG\128\27\180\172\229\160\9\188\2289k+DW(\230\188eL(\183?(^H06d\205zh~\192}K\165BJ\220.(\136\216\2o\1\205\207\214\13\184\219\181\215\173[b\192)\168\245^S\16\17R\144\178\6\177h\215\1317\184\202$\21^\9H\1446\242\136J[\182\1884g\248k \240\248E\180|d\251\206\172$PRH\178j`\142\168y\213\183\217\31\129;\235`\234\29\187\170,\191\167{\155\14\208\129\210r,\234\219\236\231\223s\192\156\219\180r\215bf\195t\160\182^s2\10\34\142\229\242-\7%\159\154\92\2021\17\133H@\3?\18\176e1\204+\14\185`!~]dt\34\244\158\22\188V?$\18\127\178\232?\174G\157k8\16\149\155rI`\92\203J\249\182D\230fl\31Ae\190\19\200E^\187\179\27\19I\191a\236\174\191O\2S^\154\195\182!\231X\188\251\13c'g\224;x\245\213S\249\1959\27\241\1685\1545\159\219\146\240O\224[>\25\159\166$Gs\140\0022b\162\142\231SZ\129\1542\142L\204\177\200O\155\208\173\180\34+\221\127\10bN\196\200\150(4\143d\196\140%\222y\230x\11e\203\151\192\220\142cb2\30\201\204\192\165O\19|\167\160:z\5\154+\34V,\201\24\19\147S\240\192\9i\143B\217\233\185*\159`\7\180\157\181\247o\193\134\5s4\154\200$\159\171`\27\30\9E\15\92?/p\156Z;\160\183\197\175[\225m\175%\252@\204\25\154\215\220si\34\254\152c eB`)\155}\241\214\206\252\224\225}\201\234\234\135\223\136O\251\193J9\132$(\214\196b\13\234Ih\203k\174\188\132D\242\9\155\214\253\162\187\22\213\151\174\175\166\240\29\240^\18/[\201\252T\219p\199\212\8[\183r\138\1cbbR\201\167\149V\180\168}\6\253\175\254\190\254\234\137#\224\136'\142x\2\190\34\229\127\240\247<\241?\129'\158\128\1361[6$\252o~\3\142P\132\252\133\223\172wO8\165`\205=\27J4\191\153\236\137\247>\241\225\5\218HAs\206\130K\198h\182\164<\0080\177\180dP\221\28\181sZ\229\146cRG\252\186\223_l$P\203\224\201\145\2\192\130\191\240\223(\200y\34\224\20\205\6\197\127\224/\192\19\17\127A\243\215\192\19\127\195)\167\172\2497\254\25M\201ohJ\158x\146\161\159\134yD\218\177\247\154\16\248\30\197\140\132Tr\193k^X\206I\0295\213\185\228\149\152\29\189[\252}\30\145\157\239\217RRPP\162YqCJ,\16\213\130\153\21\148*\11\198J\197\9\211\173d\245\193\176\157\173\13\5\165\224\128?\24\136*\21\183\92\153\172\137\226\1585\185q\210\202\221\30q\255\22t\146\234 I\154\144-)\17S\180\24\159\250\167&\130$\228{\92\182\129\128E\0037)G&\10\205\1345\138\132;2^R\146\11\140w/I(m\214\175\29WU\31\6\217h\143q\170\163\133\1405\25\19\20\183\20@\200\132L\132\175{\189\159\1311#\221\177\144\205\170r\193K5\185Q\190\1968lz\0\0086\16\180\234\130\153\24542Q\198\1561\138{6\146\182\251\216I\197\168\30\159q\240\4\250<\225\13kb\198\132(\147G\212\188\161\228\138\215\157tO\207\231\141\6\13\172\188o\214\228\1729e\205\157\3a\1949\215\156s\211qS8\0043j\7Z\129\149C\175\255g\204\132{&@i\192\235\250\255\174y\197k~qrHj\24f\228\139\240l\240\169\246\127\142\153\144Q\1441!\227\140\177\249\153\250\245\137ox\203g\199\131\26\136\25\185j\19\180r\232\202\195\31X2\247x\135p\201\27ny\219\135\159\14\197\142'\220\242\153c\179\194\177\225\15\132\192=\138\24\205\204\217\168:\225W\242\146\136\207~\133\30\13\92\255G\34\34>\202\191\198\14\127@\161Y\19\179\21@\162\217\132f3\174Xr\219\194\147\7\31\195*1QR\18\16\161\8\153p*V?\144\225rRNYq\214\2022\218\250\144s\217\149\238h\16p\175Y\17\16H\138\182\225\15`\193\247k\30HH\196W\10\172)\212\147X0o\157\149\189\224u\147\186\253\193\92\1895\127\160\185\176\234WJ\132f\194\218\1287\245\21\20\0%\27\34\9\236\244p%lv-\167\180\200+\27\207m\177\225\30\197\137\128\181m\1564\16oiPp\218\15\225$\156\8\128\171[\195k\144\255I\156)4\231\2555?w\1475G\131-!D\198\231\171\243\0006PW}/5\252\129\218\133\209\226\220|\228\179\24g\231\138;\218\201\154\176Y\16\202\240\7r\249w\195\31h2K9)cN\4'h\166p\203\7>\251h]G{o\191z\31+\254\192\157\4\238.\27\194N\211\165$\196$\20<\200\20\230\204x\222\231#\28\237\8\177\27\248\30\139?PX\195\183\3\143\250\154\14H\4\180S\252\196\31\248\210\209\150^\192\194\253\170\214c\151?`\187]\138\152\151\173tU%\252\152\152k\20o\188\30\133\222\141\0234\201\198\154\160V\7\220\165\252\170?\226\180C\127\171\246\188\202'\92\181P\152\157>\161j\1936\13{\200\229\15\184\4\134\21%\183\30\195]\1674\2\31^\188\15\188\1989\195.\127\160vO\207\185\146\201\164\20\214\6\188\3\9K\27\254@\147\190\244(\250\16834\173\251\223\229\15\212\18X\178m%\234_p\140\230\131IG\181\249\3\202\177\172;%\224\186\31.\127\160\150\192\138s\203O\158\3_\12\148\173$\207\172\13\127\192\181'\206\149\220\165p\92\240\209a\144\218\252\129nJ\255\5@\235\152U\167\255\5\167\4\146/\182\241\232\22\157\169\141\158_\240\154\25?\25ul\248\3\180\210,\239\24\11n\21061c\182\6I\170\242\165\202Qj\1999=\234\177\127\181;\229\227\15\204\152p\205\15(\34k\240\210\228\202\198\220\163Y\177\34\225\1481c2\139\220hG\153\30Kx\9\196\92\202L+\254@\206\198\240\135~\228\130\5\203\222\147]\146\16\242h.\232-cB\162\142\239\208\147\170U\4\92sa\4e#\0301\239\208\188\241\179\0\28(\1759\176\13\127\160\17{\204\143\188\242\221\5\13<\141u\1W\136G\204\152%\31\172S\208g\217\198$,\205\167i\195\31P\6\6\249\12L\201\249RmC\31f\164\4\243\170\238\252;V{C\238@\220w\205\218\176\170p\248\3JX\168[c\194\247\176\233l\254@s\248\222sk\133 \238$\198\156r/\248@e\172]\254\128b\197\150H\228\17674{k\248\3\165\165dS\232 \203M\248\162\185\179\18\25\8\251 \176\18\219\207\185d\214\144BG\189\206\232\165\197(o\160\137\10\182<\239\160\132\149zMY\201\249w!\0297(\253b\211\127\250&\240Q\208\240\192\172\191V\191\27\166r+\1866\173dJfh\141\205\173\217\230\15\184\18\237\153\192\219\14<\187?\2315e\194\157I\208\234\158LK\135@?\242\12\0161\241\242\195\187\16\180\182\142\240\140\165uVtg\26\218\202\30\238\9Lt\11\198\14z\215\129El\219\242\171\229\172\248\248\3\218\243\1873\129\202\197^2\221\153\227T\29\237\159\176\144\11\171\244@\250v\226\182\220O\229\210\252#/,\254\128\242^\166\238\250\23=\164~\155?P\250r\199\254\92q\201\27\174,\254@\208\19+U??!e\233U\2136\127@wUt\212#(\205w\204\13\127\192\205\20a\5\223\149\253[\244\16\181\92\254\128\246\241-F^]\215r\226\183\156\200m\214\144\180\3k\26\149w\176@\131\1\184\237\225\155\219\180\240\230^\157\9h\199\225\170-\249-[\131\1587\176l#\149\185\8\255\154+\198\22\221G9\183i\209\2075\241\161f\165\5W\20\20(\142\1850\131\1352\133\0\197\220\4\170[\16>\189\13_7\252\1\237\215\0\191\18\2180E\205\31\184!0\147P\146+\186$\225N\222\245\131I\206\218L\188\200\1\240\189R8\242`E\245\129\9\208\226\15\143\25S\240\129\128\132c4sa\148,\188~D\147Gm\134\31\136\25\185g\161\10/j\254@\181\170\140\13/\129\25!K\10 \225-\243\14~\174\28\254\192\14\182Q_\161Ss\22r\225\15\196&Pkv\24\1581\22\31\161\205 h\248\3\7\214\154\181\245 \179\248\3J\178\163\1\240\133_{,\159\203\31\2009\184\210J\183dP\165%bY{\1925\15\172\228\167\30\185\21\162W\208\195\31\224P6]W\6\185\197\31\168\217\214k\235g\255\2045\1608\247\240\7\1824\229R\221\10\134\222\187\192'\131\204\200`*\25\21163\236\154\128\151\156\16\180\242\9m~\209\1l\186\198\0304\252\129g`\130\147\174n/\200H\152J>\1\139\236\249\222\127\157\31\237\192\12m{\144\17\17\146\176!\225\222\187~eb\227\152\144\148X\234N\0\254\142\231\0\252\215.\130x\180\7+kH\173\15R\228\169\188\193Y\147\182KH\216\144\178B\243\1545K\180\28\211\169\232\144\30^mg\223\11\8\127 \239DC8\0v\130\146j,\205\7\150\188\231L\168\174\159|\216\217\209^\188\176\150\129F\243\200\140\19\10\231\12\4V\19424\181h\185\153\246\247\132\252\2009\200\1899\248\24\250\232}\207(x \225\153\1995S\22\127 5\177QU\244\243\13\243nq\199!\200\1696\230\183\134l\143\29\235\31H`\222\240\7\138\22y\225\130\144\247>s<,]_M#\34\0347\144m;\146\142,\254\128\166\20'\172\249\245\1291\223\30\138\158\187em\161\16\188RRN\132}\221\248\204\19A\18\178N\201O-\133/\188\234\240\17\7\224\5n\144\161\165\198V\145P\144\203$4\137\240\7R\241\164l\12\161>z\153x\8\7O\1604$\255\192\152\1695\138\9%\218\224h\25k\225\157\151-;YO\34\246U\235\140\14\144\128v\24\132\1492V\155p*\133\144\182\232]\254HI\201\11\190to\199\209AC\219\164\214B\240\210\234\247\189\8\223G\12\171\243o5n\168wGF\253\27\177u\24%P\176\150\9\172\141y\214\22\127\198>\198\31\133\157\214\241\142F\7\136\191 o\133\0319k\2S?e[\198\192\201\28\228\252Y\18\30\250\240S\160\141\161\201)\164l\171IJM(\153\8\144\233\227\202(nX\9%\214\203(;\218;\188\189\235\25s\142\205\7T\186?&gB\201\214\128\184\202\248@\159H\13\160\227\215\140=\151Q\219\222gR\222_\13\127*~BF\196)\154\181\129\235\21\240O\252,\25\209\157t\174C\142!d\164\226\25\214\196\173\202\232\220\155\146\239\10\198\186e\204\31ZY6\237\159\200\232\0\246\140\2RN\137@\248\3\181\209\221H\255\129\152\23\204(xiJ\191\247\2455\216\171\3m\212+\229\129\9HF\180a\156\165\178%+Rc1\247q\146\6\145X\186\181GwL,\28\188\18\236\204\226\15\140[\212\151^\253\223-\1\213*\127WV\246\184\176\170p\20%\218T\157G\210\6 o\201@\29V\228\210%\2204+\170|\190\234Z\158Z\8y\181\13\247\166C\129\13\251\170\195\34#\213B\208m\172\167\230\15\20\204\128\165\24\169\1347^y\10\213\20\216\135\153\250\182\160[\246\239\235>\145\178f\206\177\229\158\151\230<4\252\129\212\226\14\168a\209\177\234\132\216\129SS\248\218\240\7J\150R-\162\204\14W\191S\233?\144\24\175\177\143\137F\151\214{\212\3\223\6\252-\255\157\13\127K\204\1545\240\196o|\197\127\225\223\8\136(\248\205\186\227~# \1\254\15\255\139\255\11<\0099\184\34\245>\237\7\175\219\195'\252\8\92\27\254@}\244V\2\188(\235\138-)%\150ND\19\130V\221\129:\12\188\30\179\164\224\194\196\251\141\199\175\209,8\235\228\194\17U\172\242\9\199\173\4\231@\6E\253\134\247lxi\197\251+2\199\209\200X07\190@i\221t\25c\166V\130J9\10\169w+\161\146\246>\159Y\176\240\212\01141\15\172\157HQ[Ss[ \168\161\157X\170\31Z\146\243\153K6\30\254@\219\237LMm\185\155Y\177\251\15\4\22\203\176\23\190\183i\6\231\188\227\11\143\166^\194\237?\208\198Br\158\139\199cK\162\233?\16\11n\218S\0264\242\162\1593VV5i\195\31\208\14$\165\229Co\153w\234\138\155\254\3o\185rd0\176\13\1366\23Q\195\31\232\242\228\149\241\132\231-\12\1\211\127`\197\7\231>\233\225\19jG\187\215Lh:L5\253\7\234\179n\147\182\3`A\210\226\213\34S\168\249\3\193a\204\234O\188\21}\176\249\3\190tsm\138\151\29\174\160\182\250\15\132\1732\152\189\19\200\132%\163\172\254\3zg\1\235\154\140Yk\149M\255\129\168\179\9{\10\28`\1959\151\22\226\161\187\136_\235\181\244\14836\252\129^.\209h\135\227x\225 \30\187\178\8U\212Pu\217\176\21\173p\248\3^nu_\201'\14\127`Wuqi>\240W\147\144s\211\157\129\153\130G\11F{<\226\138?\240u\183V\212\227d*V\156Ye\31\129\200 tZ+\169\225]\185\154\254\3\11\22\156y\147L\218\170\207\174Tq\234\136\186\225\15(?\197\127\180#lr\245\245\142\11\34~\233\18s[\167ab\210\250\244\208\3\247J\192-^\183u\127\2037\172y\237\235)#\3\164l85\13\3l\254\128\242k\193\232\192\4\141\6>\241\3\8N\216\160\199\181\9\127\216q\5\7\135s\203\251_\231\22820\92\144H\2B\241(\248R\151\155\170\14\171\176\208=\252\1w\139\22`$1\149\27`#\20\247Z\141\203\29]\159Z.\153\219\24oW\177\146\157\174\1703\127+\243\239c\167\2\0294\175\193\16\0\7\149z5d\139\254>#\218b\160\165\92\160\169z\19l\173\210\224*kr&\197\1\28f\7\92\254\128\218\169\160_\228\239\15bAkCT\241\7\234\226\128\3\179\229[\135?\208W\145\166:\27\150\17\16\24\23EQ:\197\1\7\244\166\171\208\243\19\185\205\180U\226\218%\129\23\0295\251\21\248\1505\17)+\22\210\92c\144\4J+3X\223f\236*\213\233\221\196\159\2296m\145\151\134#&\21\127 \146\226\247\190\1582mr\134\146\168\1\195\31\152u\25T\195\12\1456\252\129\208\19\225\181\169\253\165\201\31\22\134\18U\249\147\11\222\245\245\227\25\2371\187\13\127\192\165\251\7=e\16\213\176[\153H\211\254\224\130W\15694\145\189\18(y\203\152\210\240\7\198\214e\210 e\2370\165\138$6R\139t,\209aI\213\243u:\148\192PUD\204\184\244\240\7\154\149\186\197\239\129\25>&\3B\167\255\128F\243\137o\187z0\234\181\131\141\161\173\249\3cO\15&\221\10S\20\207\0043\175\249\3M\155\176*\1274\248\20\252\137%\23\20\18\235\22N\164\139\213\254\160\236Tb<\16\16\10\127 7\224])Gr\15\137\197\214\212\11\20\1\154\173\21\239\167\244\2450E2\9\21\171\184\206'h\171Fs\206\162\219\201\229hG\142\188I\203gB\201\200M\1394\127\27U\132\137x,\249\132\141\133=\207\137\249\211P\200\198.\218\174*\175k\254@\226hA\208\233\203\20\11\164\23J=F\253\25/\152\241'_`s\228Y\189\246\164VS\195\31\200\1331b\151\250\212\147\153r'\226\183\11\192K\174X\242\198j\130\161\247\183\130\233B/5\127\160\142\147\186d\248g(R\142\133?P\245\179,\248\154)o\172vq\3\211\245\237)h6\164\132LI(\200\156k\184\150\198\148\133\0012RJ41\175y\197\207\158\225u\127+\24\255\20\2342\174\136)\5\202L\161\201\252T\245\167u\5\250\150\152\25\223\243\202j\128\226\13\240\154Li\247\158\171\219 \192W\28\1\1\191\17\1608\229?\241\239<\17\240\215(\20O\130 \253\202\127\228\148\1405'|\197\191\240\207\230\34\214\29R\239\224\219\208\13\193\10\1h1]\23k\1634c!\152IL\202\13K\3a\151\157\27\195\171\3j\239$*4,\231\142\19Bb+\5Y\157~\205\4\197\138;\25x\235\233?\178\247:V{e\0009\159-\254@\149E\9P\134?\176\149v\9\131\134\1833\228\1419\209;e\160\200\4\182\171z\18\207\8\184a\204\153\244\31\208\166\200\167\183\251J\159\4\222\243\211N\175\175\161\172\231\210\127 \4\10n\13\127 C[\230g\192\240\246\4b\206y\222\170\154\239\30\205\250vH\132?\16\179\149>\4\1691\189\219\225\195\219\19\168L\236}\0071l\167n>\130\244\26\184G1&h\181\209\246uo\24\8Z}\195\212\161(\181U\2435W\148\1881\31X\8\191\182\225\15\216\167~\135\226\249M\1776\245T\202CS\189a\205\181\229\27#W\143b\202\202j\152{XM\130\153\128\238\163\27\2\145\224\224\129cz\21\9%0!g\1306\1414\15~\237\195\142?\179\150\150\143n\162!\226\140%S2\0022&\148\164\22J6\160g\253\144\9\188e\206\159\216z\207\196\156\165\240\7N\12d\1876Y%\229\196I\250\247pJ\21\159\137xi\186\243\185}\5fhb\20c\158SJ\255\129\166e|\151\127\127\192\4\148\25~\201U'\230\9\196\241\156\177%\150\21G\134O3\145\216a/T\231\219\2\151\174qIn\245\219\12Z=$\206X1\229\158\156[f\130$d\132\156r\10\210\179\29'\152\31\136\158kS/77%\11\1295|\181\178\169\233?\160)\172Z\203\181T\145\189j!\206\234\208'8@D\196\166\19\130\213\141a'\194\31h\218&i\135;\188e\2202\194\234\144'8\212\220\209\164\229r7\207/81\134W\183p\211+`+M\193\148\167k\201\224S\176\229g^;\133\208\246\227\0190\13\228q\168j\160\1856\252\1\134n\131\223\14\220\16\242\1457N\23\150\208\226\15h\19\19\132N\127\178\162\195\31\216\187\13G=\237\176\174\217\240\11/\173\225+\241c\250\15h/nRy\206U\255\129\199\14}A\237\138\140\218\188\169\5K~d\201\175\34\196\138\148\144\153\2317\244\149\127\165D\156\145P\8\210\166v_N\163\29\31\5\223\241+\255d\20976lz\234\232\26D\209\229\15\168]\173\128\134\177\233\222\160\248\196\0131\5\161\21\223\187\245\134[G\6!\145C\224\12\134q\201\180\167d\165:JW\2\224\171\29n\134\182N\145\13\222\219\252B5\252\249\5n'\162\154?\16\8-W\247\228\149j\215\221\229\15\168]m5G\3\30\161R\243\7\180\244\22x\215!}\187>\179\238\240\7\92\142\229 \192\194n\158^\243\7\234\12\215\15\192\177\212\221\235\142\2426\18195\127\192}\30\194\0&\149\11\177\215\252\129\220\234^\12\0257\2\216\248$\224>\191@\237j\0041\218\179\1M\255\1\228Q98\5\188\154\2100\198]%n\158_0\238\200@\237fR\217\27\224\246\31\168o:7\217\248gJ\18\254\161\21E\234\223\199\31P\173& 5\127\160\14\201\198\142\12J\211\10&\229{\224=skr6\127@\29\198\31P\157\231\23T+\171\186\148\246w\169\190\2243\9?\153\226\255\134?\208\238d\170\252T.\213j\211\208\238\184\92\25\217\198W\10L\10\187\209\1285/\129\247\196\206\243\11T\207s\158zI,\129<\131e*\136\7\166\208%\177*++2g]\226XZ\157\252\190'eFl\241\7z8\20\163\158\22P\255\192\13\17\247\166\151\1306\158\1596\4\151\234\28\4\189\153\149\165T\226\215\252\129`\8\153M9\150\187\233?P\187][\2389\181\158M\210\190\239\92r\127\233\240\7\188\138\216fR\213>\253\7\222Z\252\1\187\255\204\157\200@y\131x\31\246\168\8x\235P\24\188\141PTk\159\240\228\7\170\163\184bjU\217\180\167\160\189\201\157\27\174\186\245%\187\30\162\209\252\169)\185\148\21475F\156\249\192\23o#\237\134?p\193G\167\25\132w\2A\175\255\186ul}En>\244u--\242\130\174\4\154aC>\243\163\135+p\225\216\250\208@\179\3\158^ge\220'\221\250\236Q\135\1965\150\1671\248\250\15\212\18xEI$\204\154`\231\240m\254\192\1\220\242\178E\200\183\175\221-\1290\236\217Q\248\218\246\152\166,\187\221\9F\173^\164\175\201\201\165\203F\195\31([\167\252;V\92\179hmC\176\179\255\128\230\5\255\216\245)\143:\1577\159K\234U;\252\1\221\217*%\189\188\233<L\16+0k\250\15\92\241\166\221}a\23\141\167N\184\150=\2\213B`\27w\218Iu9\218%\5s\190k=zIw\137L\237\14\235\218\233\166c\135\161ME\209\202\200@Y\142LmO\171\219\244\132-7\214\178v\6&\218\9:l\254\128\143\190V]\209\167\166Yb[\17\171\30\215+\243\252\2O\31\183Q'\17m+\155\203\31p\21\205\230\213\206Z4x%\237\165\142Q\166\255\128\182\214?\160o9\173\254\3\161\167\229c}Cf$\1569S\8\185Dq\227<\191\192]\191\30\246\152Q\237\240\7\250_\11\230\230\233]\127d\6\92\26>j.\1\173w\253}\240}\2117$w\248\3\170\5m`\250\186\2231\7.Q,\184'  t\158_\224\221\255a%\1596\127\192\235\217\19\1628&\224k>X]\237\237\231\23\216\140\220\129\200i`\206B\5\92'l$&\160Ea\214<\2319\151\140\249\163\213m@1&&\229\145\172\219\254e_h\0229\14\166\238\240\7\26\199\173\186^o\185B\177e\205\215N\3\128\194\225\227\247\180\9\234N\224\23\30\228\220k\243\248@7\216F\24\183\245Ce6\198Q\25\139\151\16\154\128>wZ\1363D\9S\161`\216\2453\153\213o\240\132W(\174\189\34]15\235\183\251\15\28\244\168\2177\226n\149\150\232j\254\192\148\132\140\133\147=\158Z\129\202#\14406\252\1\221y\128\194\239(\247+\229V\140I\165\183\128\219\193u%\29j\170\215=\167\134?\144\13i\31?\26\192\10\155\243\142\156+R6\166\138\138\30\222\232#J\248\3\15F\252!\255j7\131;\4\186\213\204\249\200g~\16\224\250A\128\137~\28\160\234O\208\244\164\173X\4\1\241\208>\165\246\199&\252\196\27\190X\247^\205\31\216\138\243\17tXE\9'\242\216\197\198\242\221q\234y<\227\222<\2259\9\255\185\149^\173\153$[\214^\23\236\25\9\15D<\147\13\168\15\224\182_\15\250z\213^\161ymj\205\27\168\178JBVp\149\11fi\225\15\164\230\169/\131\158_p\212\131\151\141ye\245\228\197)uV\194$\209\157\206\132\138\21\25\138\19\34\171&C\239\154\134\15\180\138yeA1\165\245\224\204R\250\241\214\252\1\156\214`'R\10V\16\18\182\238}}H\201g\213U\210\181\5\129u7\164\194\31\24K\209\163\150\198\136\247\226\154\213\141\2\202!\192\165/[\158\147[\238\182\219\26\182\148'{\175\201\1643\15V\255\129\166T\92y\31\227>\208\18f|\145<\168-\186\178\149\13\174\251\15h0\143\225.;\153\211\242\247=v\252\178\213c\220\151\158NM3\140\138?P8\164\214=\229\206\187:2i\129*\170\158\1\221\238|\141V?Z\253\7\138\22\236\179\221\253H\189\221\21\22u\231\144?\147;\137\136\160\147\227\201\228\249\5\219\22\238\152\155C\184\247\245\255\1\2284h\155f\19\23\206\0\0\0\0IEND\174B`\130",["TracerSkulls"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\8/IDATx\218\237\156=l\27G\26\134\31mH`\22\176\128%pEX\28`\149r'uJq\133J\166\8\160tvw\234\226tV\145\194\197\21vgu\150\171c:\167\179\138\3\162\34\1\152\206\2RH\157T\164`:\186\219\5b`\167P\224+8;;\179\255k\14i\4\153\21\4q\151C\206;\223|\243\253\205\232\221\250\192\167\189\6\189Z\139\194\189\92\29@\176B\247UOz_[\31\250u/J\227\151\155\1\144w/\140\238\29@\24\244\156\2\129\224\152\17o\184E\34V\215\130>\18\16\8\224\191\140\145\8N\184E\26r\216\128\18\2L\24\179 F\242\181\155e\216\23\128\212\18\137?\13\128\25\151\140\25\179`\234\6@?\29X\254~A\196\204\152\127\1859;\176\134e\248\1511Du\134W\214\182\146\238\1TK\160\25\162t\13\160\29ZQ\2\210\165;\238\227+\178\206[\204\181+\0hS-JS\208\8a\224l\252\153\12\198L\16\92r\213m\10\220\232@\230\170\4\19\142\213\168/y\129lwW\129\211)\8yD\130D\178\224\128}\5\1701r\10\156\206\255\129\238*Dr\176\14g\212\205W\2460E\3\167]_\147h\157\23\2046/\129\148gH\34\34\4S\230]\148\208\229*XjB\200\30\130KR\213\245F\0\216\206Z\24\206\1865^p\235\11r\131,\187:\236\173\15.\237\0\5\0\27\179\132+\228\142\237\0\214\144\144v\7 \10\175\164{\16\131\142Q\160\232\227\227\221\0\16\21\145p\14\194\25\132\186)\176MK\174\217\169\171|\160\155/\200,\219\17c \230\23.\92\235@\181\4\242\0#d\194C\18\245<\226\154S%\5\185\137\18M\200\14\15Y\232\251\5{\28\17\186\92\134Ak:.\141\14C\18\14\180t\214\14@\0\247Kb\30\185\234\186\155\4\28\219\189~\0$0/\141wa\248\249\181K \229\135\194}\196\185[\185\4\13\130_\142\244\185V8\193\152\31\184&\221\13232-\129\224!\187\192\239\0920wk\5\154\1\228\203-4&\193\177)\174w\199\162\228\146\164U\154\145\235\143\7DC@\0347\19\144\212eurS\17Q\21\136\141\134d\27\184\2<\128\191;\128\129\131\252g\1655\242\241\165Z\177zu\164\255\166U\249oU\167\189\242\167\238\185a9O\10\173H\129\154\164\92\1860\197\166K\10[|DZrXrug$t\2159\140rU8\239:\131\209\1D\179;\182\147\179,<\217cO\21!C+J\184\226\154k\164\17\178t\136\30\2343\163\188\248<\210]O\1520n\209\153\5\23\92h\24\177\21\194\202n\0\204h(D\16\17\2429Ox\208cy\223p\202;R\18K\34\21\16\202\0L\209\143\212\239\11v>\194`\2059Q2\136\235\167\162\8 \239~\164\198\254\13_\174`i\127\228\149\146C\92\13\193\6P\236~\196\203\2149\167U'\190%\174\135\16T\170\224\178\251\29\222\172\220=\140y\195\14\145\250\214Foh\206|\196\142\171\205Y`j@(\148|\130RED8\239\222\132PJ\236s\29\200\222\28\0171\226\205\26\92\255\215\196$jE\232\2286(\213D\4!/\215\18{\188T\223^\169\3\194\144\193\145\3\213\171V\199#c\18DQ\2\153\187\25q\188\182\248\235\152\145Q\246\171X\5\2\193\227\181\134\128\143\139j\24X\155n\130\144\195\181\0028T\189\212J\224h\237a\240Q\149\4\132\14\178\14\215\14\224P\173\3\213gP\216z\220Y;\128\29c\192\165\188\224~\195\7cU%l\191\218Z\2227\143\0\13,\29\24\215\4\23\223+O\6\130\195\134bm\20293\221r\196\191+\131\1521\183u\153\209^E\243g\250\200VJ\8\1563\2271\251\21-\1758#1Z&<g\151\167\165v{\230\158j`\24a*Fv\2045\00911\11\18\22\196\196$\156\234\211\1f\247\167\21-\175+\204\154\213Ssr\250T\5\150\137\250\234\236\149\228\204\168\161/\195\142\179\154\150\178B\6\29\179\227\27\230$\202\131\197H\29\213,\159=-@M\140\184g\2497V\207\230\220t\1\144BA\176Yp\157j\7*u\128\185|\149\235}\249]i|\250\1620Y\228\213\214\192\202n\18\171\225\173\138\232e\1616\154\170\204\231\214j\153=\205\179\163\252s\183\214\247&\2451\225u\175l_\246nW\209K`4\147\218\1364\159\14\20249\210wQ\197\10\0185\165\206\216.\246\7\22\202\148\183F\211/\172\179AB\255d\190,\183\5\251\134?\181C\14\161\14\0\230\215[+\149W\0\164\150\193+\204\253\34\161B\20Q\232^ \216\181\198\181[xW\232\248z\153S\230\215+;M3\167`\169F7V\8\21\169\244,\255\137\212\179'\22\128'*\156\141\172\182\203gf\136w\163W\134\186>\251Of\146\7\8\182\24\240\27_\233\230\15HX\176\165\222\21\8\238\177\2056\130\151l[\0\134\28\242\19C\134\133\182\17\135<2\218}\199;\222s\135\228\142;\27\192\29\3`\136\228\159\134S\222g\196-C\182\25\18\18\178\205=\254\193\11\237\235R\222+\245\0119\228W`\168Z\142\8\185\199\177u\250v\198\255x\207\31H\222\195\18@1/Xf\5?\22|\220\140\11%\180]&\150\135;#\182l\226\13\23j\213\11&:\248\200\174/\173\204\160!1\217\231\133\242hm\158\255\20x\216\161r\144\18r\194USb\146[\174\132+\166\1576hO\145H\190\239\2082d\202\149:g&\171\236@\14b\137\2405S\211bW^ouij\2142z\152\242\218\248\246Fo(UA\225\188U\10\23\26\226\172u\244\231H\18s\249\21\151!\192\157^\11\240'\240;s\254\213\144\239&\2201d\8\12\152W\198HYL\2453\177\234\254\174\185@\145\251\177\148\132\152K\30\21\2\143\92\253bcCS\16\215\1565_p\204%\177U\170\146]\138T\249\146\140*#\192\148\164P\168\140*&,\229\132w\133\165'\219\202\245\249\1\21IBX\138\18\178y\13;\29\242\147\149\17EKHf\150[\211\21w\201\164\14Tj\170\165\205\155\215\171o\210\203\182\239\9z\30\211\92\229\152\167\236\183e#\17\164\165H\232\138K0j\8g\192\129V\210\215$D\150\247\147\171\158\160(Z\195\164r=\152\239&\149\150P\186\219\180J;\22398\220^\165<\146>[Ui\27\136\160\131\234\196\13\160d#\132\164\253\184K\208*p\201\185%\220\174\0\150^\1785w\8Z'@2\231-!\169\2\17[3\157\234\187\212(N\164\164\132\196Lu\182\180\194A\166\20\201\9sm|m\211\156\232\187\208\26gH\202\183\229\240\163\175\29\144jT#\0301\225\136\7j\209\165\186\10\146\168\177\199H\198*/\134w\204\152\26{F\31\181kV\2207\171\222-l2\228\157\206V\183\31j\1817-\187\219\138\142g\171\251\237\156\246wC\14NV\11>\238?L\165\203\147\213\194\201?<8\255O+'\238\219\31\227\241\0<\0\15\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15\248=#\15\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15\248c<\30\128\7\240\201\1\252\31D\27\162\23)G\132\127\0\0\0\0IEND\174B`\130",["TracerStars"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\20eIDATx\218\229\157?h$\217s\199?'\247\15^\195\29t\7\7\234\224\224&\176a60\204\4?\208\4\134\155\131_0\27\24\164L\250\225\224\228\232f\179\213E\167\5\195\201\217*1+G7\27y7\242*0\156\194Y\248\129\165\192\160\2014\129\15\250\224\12-\184\31\244\128\23\250\5:\206A\191~\253\250\127\207\168%\27\220\130\187\213\168\167\171^\189z\245\234U}\171\250\163\223X\235\0185\127\147\13\223\19\2449\161\7D,X\226\179dauD^\182\250\190\207!=\198\140\16\8\2\2\216\218\136\188\147!-[\146\143\175[\2069A\16\176d\181\30\3\9\27\14\19D\237dTII\34\137\144\220\178\226\167\152mk\237\199\244\216e\132d\190\214\184\243S\181 \136\255\177\181\1\3.\14\30\238\134\228c9\92\224\199\204|\244\219\186: \16L8\215\163\145k\170\174\2000\179\1\0031\11\171\214\218\223\176r\1826\152?\169\201\183g\218\169z\218\214F*\148ju[6\14\171\22\174\181\161\22\175s\245\1532\198\225\180Lr\22\15\127-\153!8S\228sC\248\232\183\135%.\244\226\245\203e\248X\12TN\225\214\3\139_6i\208CK \149D\133\250v\205\128Xw\189t\203\128X\127\217v\201\128\200\177\208j\175\176:'/r\18\16\245,l\209\181\4\134\188\196E\232\31\140\127\167\159u.\129t\171\1428`\201\5 \137J\244_\170\187e\247S \16\216\0\156\16\224+\241G%\147 \31j/\176\181xg\28rK\164\152\176\213\167QQ7\172\206u\1926XX\169i\144\1349\242p\185\222|;nZ\1\130\129\254t\198T\237\252R\141y\194\14Oxjj\134\213!y\27aLB\172\11\167H\34<\198\12\148lfz_\236\136\129\252B3\21\206e\138\164g|\0181\203\174\12\1713\242\241\248\157\156!\242r\247\159vi\9Ef\2499\184\5\242\249+\224*\191\12\183:Z\253\14\2\7\7\151\131\154\187O\138\150\192\234D\248\14\2\23\193\148'5\223\184a\165\237c\135\150\208F \24\241\188\241\176\246Z\155\34\217\149\14\196\27\203\148}m~\170\175\235\135\217\13\247\184\225\16\155\2000\179\229\2150c';c\224\29cf\4\216-d\240U\153\223\240\23\255\176)i\139;\0~e\193\5\127\194\2263~W\251\141O\249/~\230\3\191\34\129\187\248\251\245.\153\168q\181\179&\200\193E\224\241U\237:\128=BV\132\172\146\243a\145\1Q\195\136\2049\21Y\22l\28<\28\142k\151\226\179,\3V\133u\171fI*[.\13\191&\249\183 \172\29\127\196\19\246\152U\155\226\188c\153%\237\2AA\14\201o!.! \136\12\133\140x\205\231<a\27\27\176\129)\239L6\173\138]=\190\217d\192\225\7\158\170\175\202R\1757\4lV\134\7\4g\220r\1959\18\2323\224\9=\2220\1703D\130C<f\134$l\160\207K\34\227|/J\228 \144\132\8\150\154\192\15,u8\34\34P\174\234\0/}\146Ub\219.\184\230+\2069\215,\236\178\167Fk\151\0305R}\16\132\138\156\141\207[\164\250==\164D\138\141ZS\252\3O9\224\128kf\216\2363$\194f\169&GV0\145(\167\15\216\132\28)\2422\227\140\230\190k\149n.oyJ\132\205P\145\142\167\193\199V\218/\11\254\190)\131\216\229\250{B$+\162\18\134e\245n(\212\13\129\246eR\151\218\199!B\16\233E'K\205\148\15\28\227\171\173W\150JL\255\158\154b\1X\8>\225c\92~15\21\128?\3\255\201GH~U\159\220isl\154f\248\4\135\127\226\142\255\230\3\31\184C\26w\129L\140p\2172L\181\254\182`BBzxHC\15\1688\134\222\240\204P:Y\127B\182J\2076\34C:\157\201)\151\156k+X\165\138r\157\3z\186\23\8e\207\183qq\180\185\140\183\14\244\1292^\136\207\184\209\235[v\19\160\16\160<;\135\19\188\140/\15!\146\0pq\148A~\198e\133z\137\245\194\154V\206\139\31\179\131\7\0048\134Au\149\161\237\1\1\215\252\212],\213\202\249\237\30#|z\165\14\230-\167z+\141Z\7\235Y/D\227\179D0g\9Hz:\200\28\242\30\159\149\182l\178\11\226y\6$\240\1429}\2\229\235\135\244\24+\187~\173\200\175\148q\233\132|\234\148\154Kg\137$b\197\138\21oHr<\177\240\179\228ew\12\164\145\252x\221\175\8\9Yq\203\12\27\1840\230\190C\242Y;\128\142j\217\25\247\228\29\130/\21s\171f\219v\31\9$\15\222Q#]!Y1S\234\23vO\190\220\31\144\28\178P\246/\2\206Xdv\181\14\201\23\167\0v\153\208\231\150\11.\12\231Q\150\187\19]N\129\212\230\230\22\8\9\8u\130)I8vN>{0I\213\238{\190Q\190\92\2548\194c0\0#.\31\131x\25\3e)\135\7#^<\27\138\1422\133\0273Pv\14\228q\25x\244\203\218 \23$\31\198\14\180\15S\136\199\157\130\242\181!\31S\2\9\249q\247\227_'J&\216\167\223\25344M\129\2081\131]\28$s^\19t\185+\180\149\192%o\128\171\204\14\249(\20309\132-\241\233)\16\130\252\223Z\5\158\2\31u\186\14\218XB\145\137\28tl\140\218\153b\241p[T\219\189@t\138\171\185\199f$\186f\195\234\8)!6e\162\206!\145\181 \5\129\171\253F\185\1854\182*\192j\230\255\171\130\185\207\141;)\1375\173\201\128\153\1\165\244\209\34s\215\152\29\0142\204\154\224\4\177.\3\233\131\29\14q2\172\20SU\30\1758\1\14yE\207\184c\178\2546\181E1\253>fX2\0263C\34y\193\30\146#\190!\208\159{L3:\0346\153\2\27\135>\251\184*\31(\10\250a\243\157\146\208\92\5e\227\191\29\240=\30\2398\204iQ\3#Vf\1406\130\17\146\190\145\164\17zCJ\166\196e\206S\224B}\30\135\162\223\176\228[\142\240u,\185\0203R'\1\155mv\217'\2\158+\231CT\1284~`\27W\161el\197\21853\130\18\204\140\168SKK\147?\224+<\164:\146\14\25#\153s\198\178t\129E\10\162\225\234c\188\0\230*\208[\134\25i\176\132\1467\0923d\135>\18\129\207%W\220\148\196A\211x\178\201\1300,\162\25W\221\225\194Hi\201:S,\241Yq\201.{\248\28W\198\193\204\12\233\140)+\21O6I\219@D\159\9C\22\202\133\171\149\128\25|\190\224\0_\135\171\164\129\128)\155\2013\142T\158$\155\206\220e\132`E\200+\1748Kp\212\205q\194\8I\200\185\145j\200\143>\207\194Kf\6,\199eW\195UB\2`\201e]b\219*Q\147\0115\247&\0\135\154d\228\161\10eO4\233\132\153#\198\156\214\0075\173\146\252\223\235\92$P\20\2yy\169L3\201J\12\196\196\219\204Zh\144@\194BP\178pD\14'U\167\154h\196L\154\180\171<IX\165\153\175*\168\138Xc\171\157\171\176nT\239\31X\148'\230\139`\21[\165\232\219\194\250\223\232\8[m|\205\170\240\239DA\2441N\200A\24'\196\186\241K5\254\134\232\162\213\2\168\147\162\3\28\246\212\25\153Fh\1359\250\181\157Rs\252\182\206%\29\180$\30\143_\26\250/7\241\138Ef\230\167\173\137\1636\165\150.j\253\20\196\163\127\190\22q2{\194\198\168\218X\249\1829a\190\1\249i\206\155\20\2351 \244c\230\27\141=N\255\165vC\172\1274\19\218\205\156\176\219\0\204\169\186\142\240\9X\17\177\170[\136U\12\196L\184\234\191_0\166\223\2+\149\189\14T\162+\172[\142\245\12\164b\140aJ\187\185\253\174\254\186\225\133\1[\170\144A9\148+E\6H\238\248\149;5\134\5\127\226\10\193g\173\24\248\148\15\252\168\190O\0225\208\196@\202B\194F\204\196GH\238\248\137\143[\1780d\206\159\213\232\179p\135\22Q\178\180.l\133T9\179\248\191Q\198S\174\191^6\221P\135\166\187S\92\223\233\217\251\149;\165\3\227\18\235\255\158;\238\16\25L\157M\159\127\227N\13\232n\1470\0299\232NX\138\24\187\230\138\200p\227{\244\241\232\2250\2269'\155\237\134yk\158\194w\242\21S!o\213bK\238\190\229J\185\181\14\195\2056\163*\20\161$\1941`>\0\199\10\158\23\21\16$\18\159e7\12$\15\141\193LK\131\129\153RSY\136#F\25\127P\222\159\1\169`L\210\0\168_k\239/\158\160\149A\186ETuk\163\202\169\8_\17\00995\200K\14\2161Fnz\196\242\254\12H\163Zp\161\183\156\20\160)\129\129\242\24e\166\34Qv\27'\140\16\132D\216\204\212)R\2\219\12\25\2240\198\230\134\247\2504\216q\157Qb\11l\224\1343}\162\132\30;\244\1\193\14\14?\181Mk\172\31\170Mv\202W\156rk,<\161\236\225\130\147\140\6t\30\170M\188\188\23\25!'Fj\2015\235T\163n\1449\21\149>\158\0F\248\134\240\229C1PL`\148\199\153\229\195\228\142E\195\223\214\202\170l.\129\142\10\132\173NJ\27\239\17\174\1836\170\171\169\203\34\201\135\206\152$v`\196\165\242\142\162\251$n\1826\172\169\178\217\199S\0019\215(p\188W\184\190=#6\130'\140pp\216U\229\13\238f,lmX\212\181\131`\7\151\9\30}\4\251\153\24\146x\136\180]:\247\3\6\244\212\140\187\186\174\224\5\129\198\146\175\161\13\235*\161\171`\1751\144\223&Bp\131M\159\207\9\141\144\175h\203\194\186:\16\242\146?\178\199\28\151\21\199\156bsN\132Ti\30\251\2252\167B\163\143\227\185~\199\27\22\12\152\232\172\138d\201\130k\22\235L\130\181\2306\156\1386\192\199\163\15\184\202\18\184\244\17\132\218]\235\128\129\34\130\92\26\129\168\5p\141\2056S\4>\255\172\212\176\147)\16\141^\145k\248G{\236s\196\34\147c\184\199\20\136\6\140xzF\140T\6a\206d3\242u\133Nu\205\27dF+\34B.5\254\146\251lF\217\252`\28\132\255\130\139\2\217\162T\222\230R\28\247P\194\212\220\130\224[l\174re\154e\136\129\203M\225-V\165\181\143\215\251Snp\140\227x\186\16eEo\9\185\30\18o\171D\2\7l\171\224\252+\224\137*\231\181+\155\28U\19\16\205H<\171\228\11\30s\149?s\141F6\171\218\186\146\244\251\178\212{.+\143+\196\136,\245\179\228c\254\154\223\2331\255-\127\131\205\29+>\232\184Q\181\237H\158bN\171\197\239\249\5K\21\3e\190\191UQiu\157\139\253\30\242\170!n,\10\129\222\244\199\229\235\170\168q\213nx\150\251}\198\151z96\21\2\231\127l\246\23316\10\133E\2212\140T\31\9t.0\224\136\192(Y\147\13\29\8\178\201\188]\246q\9y\201\130Y&\149Q\1545K\190>\214)h\155\165\138\2456[:\193\136}^d\166c\206%#\246\217\211O\1695D\177\29\155\0027\156\179R\145\2066U%\177x\151\2361\212\1651\182\250\203\130>\135,\184(\218\13\171d\252\17>#e\138\15x\3\141\133=\194P\224\144\30sN2\225\220\9\19\220\130^UJ\0\206\148)\150\132\140\153\182,\236\137e\224\227\18q\2045o\1\24\176\139\173\140\181(\230\145\173\202PT\10D8jQ_\144(\159\139\207\16\27\24\226q\201Dk\210y\19\130\162,{,s5t\178\214\2\216J\11R\235\177g\232\130\223n7\148Fh\186=\152\217\92\245AE\246D\180\221\142\171\224y\178\193\2\218\186\17F\217u\129\192fU|\178\213\1@1\29\189\131`Zz\207J'\130e\183\253\7\178\227\2478\203U*&\215s\195\219\200\236\28[\0296\3\218\173I\208\184\156\20\240\138\0291\144l/\1758\172E\139\184\188*\211\145n$0\228\223\25V I\210M\206\229_\186/\241\16\170k\165\135G\159\30=z\170\212\191\138\141\167FA|g\12d\129\14\2\215\232\185\146=+\10\2\158\153\12X\1576\128\139\215\184\163\170W\19\215&\208\185\199l!|': \141\20g\92*\25\215e^\168\232Y\128\207\138[B\163Z5\179\177wQ\230#\10\25w\23\193;\34lNX\232\236y\148I\222t8\5\249^\20\182\154k\143\27\5g1\183s\217U7\158:&@p\201\30\255\136\212\24MY\30K\1816/\218\174\169\191\143\3\24#\22\218\157\171\220Q\173\154v\166\242\30,H\222\27\221\23j\182s\179\248]l\146p\168\133\191\203\230g\165\12\1966\189\175\18q\155\179P\150Qi\204\156\166\129\137=\198m\1927\13M\129\201\168]+8_\210}e@\196U\166\187\204}\154\2\175\25)\181\233\2270*\244W\227\225\11\30\5\219\140\217\165\167F\190d\206\251nK\186\154$\224\2093\16\1\30O*\92\171\7\147@l\197\7\156\16p\148)\242\127$\9\160\186\12\132,Y5v\216\162\251b\183$\7~\197u\14~\240(\12\164\231\161\185jf-\31w\21ti\138\239U\254\207c\151=\151\213\158?\34\241\255\19\149\215[\252\127g\192\218\8/ \31K\7DEo\186\14\25\177Z\22\187\138F?\184\189\175$\219I\192\236S\215\163\175\130\172\178\196P\201\251\180\15\183Zt\159\181\0250R\29Fm`\27\143K\131x\179\28DA\2-{\213\10]\0\215Wi\11\9\140\233\25'\222f\22R3\239\228\218\10\214\214\23\152\192\230\30\174J\208\10$}\1885:S\155S9\225\150\203,\211M\203\208a\194\24\135\136\239\184\226\2\176\233!\232\25\5\92\249\172r\213:\18\12\9\204^\197M\208\238\9\135\12\128@\137\205\5|\253*\132[\174y\143\1599\253\148\227\170\226\167\245\24\177\143d\166\170\207\148\211^\142+\142\179;?\243\158\5\1\159\2421 \249\15\150|\198'|\224\14\139\143\177\248\133[F\252\172\228x\167\243EV\225i\127\224\136?\0\130/\249Kn\249\185\190K\1670\252D\129\224%.\199*{\232\240-p\198O@\196\144\175\248cY\224\1614\27;SM\3I\219\8X\173\142\24\190\17\3\142\240qUg2\155osg(\179\230N\22\20\245\154\219\188\191e\213\180=\144\153\170\1694\128\189\160\167\136\244q\9\25\196/\133\201\21\197MX\26\145\243XI/\138\13\20\170\176\229\150\158\209O\152\18\224\243#R\161\204\3n\145X\8\142\249\132[$?*\12z\2\225\23\252\158\191\227\175\248\192/:Gx\199\29\183\1724\206\188\149!\146x<g\4\156\25\174\250\10\137\139`\132\135O\196\1289\159\179P\209A\9x\236\224a\179\163\26\168\215\236\167m\246\130C\163\181i\218\24\214\225XU\155\198\15\156q\165\1951\0\135,\181\209a\211\206\237\241\204\2052\240v['\246z\170'gR\153\1565G\239\218\229\27\170\151!\21u\245q\237\2136\175\176\129PW_\187\4\156\171\26\1875 ~V\163\19\146\175\157\138\19\19\187J\18.\1\30+\34N\212Z\160\6y\211\26\194Q\197@\218\24\248\169q\146v\17\92(\220\189\189\174\215dU\2XD\161\1483\198Q\197uwd\154'\218\10\212c\150<\203\166\247wT\161h\132\22uQ\3\18\9\20\19\249;\188\203D\150L\168\139\168\147\132U[[j\23\180\194\193V\189\167\201\161\14l\133\184X\149\140\187\166\2\223*\169\148\27gjH\150\4\153\12b\175\162\246lb\192}\132>\240\139\138\238\1985\237\1]\254u\163\242\182\1443\163\174\204,\238\168-\244\200\30N\147\13\248\7\188\210Rf\26\234\14$>\11\174\141\240FdD\203KY(2\16\167]\222m\244\214.\147\25\31\159\133F\152UF\157\170\24p\249\254\158,`4\31]r\205\1387eUw[\165o_\147H\158u\214{\201c\204\145\241n\139\218\8\1370\210.\219\217\6\223\247\146\1933\150\229\136\219\173\138\211[\220\16\243\176\19\242s\14\240\171B\127[\165\29\203#\149j\185?\11!\211\250\14\4[9/x\168\165\144d\250\166\247 \127\2053\245>\151\202\200\227V\206\6|m4\240\144\170e\234\241\134\228_\234\14\4\178:\246\154\15\215?\193V\239\34\136\180\1\0096PF\159)\11\3\234\221\170\23\141`\130\224\11\163\217I\178$\151\10\220\22\208\246\181\10'\170\221\172D\22\222eR\218\139\166\207\136\9\219\4L\153\176\228J\145\140\171\11#\21\188\0153m\148\171\212\238Te\139\19\232\211\215|c\248\6\162,o(\2321\160\167f\234\0096\18\159P5xI\220\142X\34v\131\9>\2055L\143wO\187\202'\176\148\198_p\137\203w\0129gVP\154\137\6\162\172\26\12\180\204m>0A\176\203y\155.\28\146s\134\156\2335\144\194-FD\220*\160\159\175\26gS\1\212H\153\1520\166GD\192!\135\220p^\134\166\1782\226[h\139%\0137l\164Z\135\0115\199!>n%N\34\34){Y \2333@\16\176\224\166\188Z\217\202\248\174\129q\8IW\199\231\185#\136[[I\224r\171\164\224\227s\193>S^\1764\242\231\162\2482\29\243\237\1552\211\218&.\234\136\211X.\18\193\19<\220\26U\244\12YDD\92\17h\242\13\134H\150\182\191\241t\253\128\163W\3\192M\133u\235\231\154!\221\168\10\228\138\0\142U\226F\155\167 \216\205x\199\241\2317\188\6\4\211\18#\179]\136\136\158\150$qE1B\34+\142d\163\1564n8\213\19tR\210\151\196+\156\138\130\146>/Z\23\172\202\166\144Y\129&\142\197\177r\171\34%\161\25\151\185\205\202\173\133z\155\1\156V1\162]\13\239\189\225\212h\28\158\128\189]\22\28rR2\238\34\6W\24\241B\193E\204FS|`\160\230\2524\211\181<\210\147\34q\144\28qhLE?\247\34^\153\11W\218\236\168f)\178\170\25N\226\23M\20q\223xY0\153\245\156(\211\153\154\138Hg\222e\169n\197\7\191!As\1686\174\163\158\170(y\241\132\131\1\219\1458\92\177\199+<`Pa\249\147s\167\1996!n\252,\171\182?\233Q\14WZ\246\130\8\243,x\192s\158\226V\194\192m\6\12\24\3\146\9\151,\170t@\150\190\149\144\146\213l\194\151\4\146\23,\152V\196M\199\2363T\205\194@\224\177b\209Tg$j\163=e!\13\232\169\150\7\178\244\229K\3\246\233\177\228*~\233r]\210\170]\199\202\170\204\179\204)\160\25{\248\158\165j\146R\187\12\229\198\149\183\178aJ\151\169\195fu\250n\211v\1771\201U\23\168\218t\254wK\222\2Q\22+K-\201\92'\189:x\189\224\132)\30\231m\27\30\228_Z}\223\220\177\203\16\161jP\219\231R\5\227d\247\176\238}\240>f\202\172U\153\155\169-\3\150q\218k\235\158\170'\161\21y\1451\198\14\14\159\223G\2\162\162\216\171\205\0048\140\25\19\226\209g\129\252\31^\243\172\209\233w\170\0\0\0\0\0IEND\174B`\130"} do local ad=`Citadelle/{ab}.png`writefile(ad,ac)aa[ab]=
getcustomasset(ad)end local ab=a.load'c'local ac=_P.vers if ac==nil or ac==''or
ac=='v0.0.0'then ac='local build'end if not isfolder'Citadelle/Configs'then
makefolder'Citadelle/Configs'pcall(function()if not isfolder'Blossom'then return
end for ad,ae in listfiles'Blossom'do local af=string.match(ae,'([^/\\]+)$')
local ag=af and string.match(af,'^(.+)%.json$')local ah if af=='autoload.txt'or
af=='layout.json'or af=='favourites.json'then ah=`Citadelle/{af}`elseif ag and
ag~='plugins'then ah=`Citadelle/Configs/{af}`end if ah and not isfile(ah)then
writefile(ah,readfile(`Blossom/{af}`))end end end)end local ad=ab.new{Title=
'Citadelle',Folder='Citadelle',ConfigFolder='Citadelle/Configs',Script=
'Citadelle',Build=`{_P.cfg} {ac}`,Version=`{ac} ({_P.cfg}), built {_P.genDate}`,
Theme='Slate',Logo=aa.logo,TintLogo=true}local ae={}local af=ad.Destroy function
ad:Destroy()for ag,ah in ae do task.spawn(function()local ai,aj=pcall(ah)if not
ai then warn('[Citadelle] unload:',aj)end end)end table.clear(ae)af(self)end
local ag={Flags=ad.Flags,Interface=ab,Window=ad,Icons=aa,OnCleanup=function(ag)
table.insert(ae,ag)end}do local ah={}local ai=false local aj=coroutine.create(
function()while true do ai=false local aj=table.remove(ah,1)if aj then pcall(ad.
Notify,ad,aj)else coroutine.yield()end end end)function ag.Notify(ak,al)table.
insert(ah,if type(ak)=='table'then ak else{Text=ak,Icon=al or'check'})if not ai
and coroutine.status(aj)=='suspended'then ai=true task.defer(aj)end end end do
local ah=coroutine.create(function()ad:Destroy()end)local ai=false function ag.
Unload()if not ai then ai=true task.defer(ah)end end end function ag.AddSettings
()ad:Category'Miscellaneous'local ah=ad:Tab{Name='Settings',Icon='gear'}ad:
BuildSettings(ah)local ai=ah:Section{Name='Script',Icon='gear',Side=1}ai:Button{
Name='Unload',Confirm=true,Callback=ag.Unload}end return ag end function a.e()
local aa={}local ab=game:GetService'Players'local ac=game:GetService
'UserInputService'local ad=ab.LocalPlayer local ae=function(ae,af,ag,ah)for ai,
aj in ae do if not aj(af,ag,ah)then return false end end return true end local
af=RaycastParams.new()af.FilterType=Enum.RaycastFilterType.Exclude local ag
local ah aa.Marks={}local ai=function(ai,aj)ai=ai or aj and ab:
GetPlayerFromCharacter(aj)return ai and aa.Marks[ai.UserId]end function aa.
IsSpared(aj,ak)local al=ai(aj,ak)return al~=nil and al.Whitelist==true end
function aa.IsPreferred(aj,ak)local al=ai(aj,ak)return al~=nil and al.Target==
true and al.Whitelist~=true end function aa.Allowed(aj,ak)return not aa.
IsSpared(aj,ak)end function aa.IsVisible(aj,ak,al)local am=workspace.
CurrentCamera.CFrame.Position local an=ad.Character if an~=ag or aa.Vehicle~=ah
then ag,ah=an,aa.Vehicle af.FilterDescendantsInstances={an,aa.Vehicle}end local
ao=workspace:Raycast(am,al.Position-am,af)return ao==nil or ao.Instance:
IsDescendantOf(ak)end local aj=500 local ak={'HumanoidRootPart'}function aa.
GetClosest(al)local am,an,ao=al.Radius,al.Filters,al.FOV local ap=al.Parts or ak
local aq=workspace.CurrentCamera local ar=ac:GetMouseLocation()local as local at
local au=math.huge local av=0 local aw=ao or aq.ViewportSize.Magnitude/2 local
ax=am or aj local ay=ad.Character local az=ay and ay:FindFirstChild
'HumanoidRootPart'if not az then return nil,nil,nil end local aA=function(aA)
local aB=(aA.Position-az.Position).Magnitude if am and aB>am then return nil end
local aC,aD=aq:WorldToViewportPoint(aA.Position)if not aD then return nil end
local aE=(ar-Vector2.new(aC.X,aC.Y)).Magnitude if ao and aE>=ao then return nil
end return{Part=aA,Mouse=aE,World=aB}end local aB=function(aB)local aC={}for aD,
aE in ap do local aF=aB:FindFirstChild(aE)if aF and aF:IsA'BasePart'then local
aG=aA(aF)if aG then table.insert(aC,aG)end if not al.ClosestPart then break end
end end table.sort(aC,function(aD,aE)return aD.Mouse<aE.Mouse end)return aC end
local aC={}local aD=function(aD,aE)if not aE then return end local aF=aB(aE)if#
aF==0 then return end local aG=math.huge for aH,aI in aF do if al.Score then aI.
Score=al.Score(aD,aE,aI.Mouse,aI.World)elseif al.Mode=='Mouse'then aI.Score=aI.
Mouse elseif al.Mode=='Player'then aI.Score=aI.World else aI.Score=aI.Mouse/aw+
aI.World/ax end aG=math.min(aG,aI.Score)end table.insert(aC,{Player=aD,Character
=aE,Entries=aF,Least=aG,Rank=if aa.IsPreferred(aD,aE)then 1 else 0})end for aE,
aF in ab:GetPlayers()do if aF~=ad then aD(aF,aF.Character)end end if al.Extra
then for aE,aF in al.Extra do aD(nil,aF)end end table.sort(aC,function(aE,aF)if
aE.Rank~=aF.Rank then return aE.Rank>aF.Rank end return aE.Least<aF.Least end)
for aE,aF in aC do if aF.Rank<av or(aF.Rank==av and aF.Least>=au)then break end
local aG,aH=aF.Player,aF.Character for aI,aJ in aF.Entries do if not an or ae(an
,aG,aH,aJ.Part)then if aF.Rank>av or aJ.Score<au then as,at,au,av=aH,aJ.Part,aJ.
Score,aF.Rank end break end end end return as,at,if as then au else nil end
function aa.BuildFilters(al,am)local an={aa.Allowed}for ao,ap in al do if am[ao]
then table.insert(an,ap)end end return an end return aa end function a.f()local
aa={}local ab=setmetatable({},{__mode='k'})local ac=150 local ad=0.16 local ae=
24 local af=0.25 function aa.Record(ag,ah,ai)local aj=ai or ad local ak=if ai
then math.ceil(ai*240)else ae local al=os.clock()local am=ab[ag]if not am then
ab[ag]={Points={{Time=al,Position=ah}},Velocity=Vector3.zero,Time=al}return end
local an=am.Points local ao=an[#an]local ap=al-ao.Time if ap<=0 then return end
if(ah-ao.Position).Magnitude/ap>ac then am.Points={{Time=al,Position=ah}}am.
Velocity=Vector3.zero am.Time=al return end table.insert(an,{Time=al,Position=ah
})while#an>ak or(#an>2 and al-an[1].Time>aj)do table.remove(an,1)end am.Velocity
=nil am.Time=al end local ag=function(ag)local ah=#ag local ai,aj=0,Vector3.zero
for ak,al in ag do ai+=al.Time aj+=al.Position end ai/=ah aj/=ah local ak,al=0,
Vector3.zero for am,an in ag do local ao=an.Time-ai ak+=ao*ao al+=(an.Position-
aj)*ao end return if ak>1e-6 then al/ak else Vector3.zero end function aa.
GetVelocity(ah)local ai=ab[ah]if not ai or os.clock()-ai.Time>af then return
Vector3.zero end if not ai.Velocity then ai.Velocity=ag(ai.Points)end return ai.
Velocity end return aa end function a.g()local aa={}local ab=16 local ac=1e-4
function aa.Solve(ad,ae,af,ag,ah,ai)if ag<=0 then return nil,nil,nil end local
aj=ai or 15 local ak=ae-ad local al=ak.Magnitude/ag for am=1,ab do local an=ak+(
if af then af(al)else Vector3.zero)-ah*al^2 local ao=math.min(an.Magnitude/ag,aj
)local ap=math.abs(ao-al)<ac al=ao if ap then break end end local am=ak+(if af
then af(al)else Vector3.zero)-ah*al^2 if am.Magnitude<1e-3 then return nil,nil,
nil end return am.Unit,al,ad+am end function aa.Position(ad,ae,af,ag,ah)return
ad+ae*af*ah+ag*ah^2 end return aa end function a.h()local aa=a.load'd'local ab=a
.load'e'local ac=a.load'f'local ad=a.load'g'local ae=aa.Flags local af=require(
game:GetService'ReplicatedFirst'.Framework)local ag={'Abstracts','Classes',
'Configs','Entities','Interface','Libraries'}local ah=function(ah)return
setmetatable({},{__index=function(ai,aj)local ak=af.require(ah,aj)rawset(ai,aj,
ak)return ak end})end local ai={Framework=af,SpectateTarget=nil,SpectatePosition
=nil,RealView=nil}for aj,ak in ag do ai[ak]=ah(ak)end function ai.MuzzleSpeed(aj
)return(aj.FireConfig.MuzzleVelocity or 0)*ai.Configs.Globals.MuzzleVelocityMod
end function ai.ShownName(aj,ak)return if ak then aj.DisplayName else aj.Name
end function ai.ActiveGun(aj)local ak=aj and aj.EquippedItem if ak and ak.Type==
'Firearm'then return ak end if aj and(not ak or ak.Type=='Melee')and ai.Holster
then return ai.Holster.Gun(aj)end return nil end ai.Checks={['Visible Only']=
function(aj,ak,al)return ab.IsVisible(aj,ak,al)end,['Team Check']=function(aj,ak
)return not ai.Interface.PlayerList:IsSquadCharacter(ak)end}local aj=function(aj
)local ak,al=pcall(ai.Classes.Animators.find,aj)return if ak and al then al.
States else nil end function ai.HoldsGun(ak)local al=aj(ak)local am=al and al.
EquippedItem local an=type(am)=='table'and am.ItemName or nil if not an or an==
''then local ao=ak:FindFirstChild'Equipped'local ap=ao and ao:
FindFirstChildWhichIsA'Model'an=ap and ap.Name end local ao=an and ai.Configs.
ItemData[an]return type(ao)=='table'and ao.Type=='Firearm'end function ai.
AimsAtMe(ak)local al=aj(ak)local am=al and al.Zooming==true and al.LookDirection
if typeof(am)~='Vector3'or am.Magnitude<0.01 then return false end local an=game
:GetService'Players'.LocalPlayer.Character local ao=an and an:FindFirstChild
'HumanoidRootPart'local ap=ak:FindFirstChild'Head'if not ao or not ap then
return false end am=am.Unit local aq=ao.Position-ap.Position local ar=aq:Dot(am)
return ar>0 and(aq-am*ar).Magnitude<=math.max(4,ar*0.07)end ai.Checks[
'Armed Only']=function(ak,al)return ak==nil or ai.HoldsGun(al)end ai.Checks[
'Aiming At Me']=function(ak,al)return ak==nil or ai.AimsAtMe(al)end function ai.
PriorityScore(ak)if ak=='Threat'then return function(al,am,an,ao)local ap=if not
al then 2 elseif ai.AimsAtMe(am)then 0 elseif ai.HoldsGun(am)then 1 else 2
return ap*100000+ao end elseif ak=='Retaliate'then return function(al,am,an,ao)
local ap=al and ai.ShotAtBy and ai.ShotAtBy(al)return if ap then os.clock()-ap
else 100+ao end elseif ak=='Most Hurt'then return function(al,an,ao,ap)local aq=
if al and ai.EstimateHealth then ai.EstimateHealth(al)else 1 return aq*100000+ap
end end return nil end function ai.GetLead(ak,al)local ao=(if ae[
'Combat/Silent/Strength']then ae['Combat/Silent/Strength'].Value else 100)/100
local ap=ac.GetVelocity(ak)local aq=ak:FindFirstChild'HumanoidRootPart'local ar=
Vector3.new(ap.X,0,ap.Z)if not aq then return function(as)return ap*as*ao end
end local as=RaycastParams.new()as.FilterType=Enum.RaycastFilterType.Exclude as.
FilterDescendantsInstances={ak,al,workspace:FindFirstChild'Effects',workspace:
FindFirstChild'Characters',workspace:FindFirstChild'Zombies'}local at=workspace:
Raycast(aq.Position,Vector3.new(0,-300,0),as)local au=if at then aq.Position.Y-
at.Position.Y else math.huge if(au<4.5 and ap.Y<20)or(not at and math.abs(ap.Y)<
20)then return function(av)return ar*av*ao end end local av=aj(ak)local aw=av
and av.MoveState if aw=='Climbing'or aw=='Sitting'or aw=='Swimming'or aw==
'SprintSwimming'then return function(ax)return ap*ax*ao end end local ax=
workspace.Gravity local ay=if at then-(au-3)else-math.huge return function(az)
local aA=ap.Y*az-0.5*ax*az^2 return(ar*az+Vector3.new(0,math.max(aA,ay),0))*ao
end end local ak={['Among-Us']=7227567562,['ar2 body']=2062015952,['ar2 head']=
2062016772,['ar2 limb']=6659353525,bag=364942410,bambi=8437203821,bamboo=
3769434519,bameware=7898991882,['bb hit']=4645745735,['bb kill']=2636743632,bell
=6534947240,bitchbot=5709456554,['bitchbot body']=3744371342,Blackout=3748776946
,body=3213738472,bonk=3765689841,bop=8829676038,bruh=4275842574,Bubble=
85730811347567,button=12221967,['carrier kill']=7139067012,Chomp=81906463817396,
click=8053704437,clink=711751971,['clutch kill']=7379106527,cod=160432334,crit=
296102734,['CSGO Headshot']=18315629371,Die=98450680047632,Ding=2868331684,[
'double kill']=6818527307,['doublekill 1']=1950547222,['doublekill 2']=130819307
,elevator=8322227967,emptygun=203691822,Exp=80611228518495,explosion=2101148,
fart=131314452,fart2=6367774932,fatality=7347423703,['fatality mkx']=6721975770,
['fatality original']=158012252,fortniteguns=3008769599,Gamesense=4817809188,
Gnome=115441166024380,['grenade hit']=5684745272,HEADSHOT=18362692980,headshot=
8418469749,Hitmarker=705502934,['hitmarker 2']=8543972310,['hl crowbar']=
546410481,['hl door']=4996094887,['hl elevator']=237877850,['hl med kit']=
4720445506,['hl revolver']=1678424590,['Mega kill!']=92723765069002,Minecraft=
6361963422,['MW2019 Killsound']=7644722553,Neverlose=8726881116,['nn dog']=
5902468562,OOF=79348298352567,['Osu!']=7151989073,['Plush toy']=136601315351295,
Quake=1455817260,Rust=1255040462,Sans=132322331764933,Snap=93172144688075,TF2=
8255306220,['Windows XP']=9066167010}local al={}for ao in ak do table.insert(al,
ao)end table.sort(al,function(ao,ap)return ao:lower()<ap:lower()end)ai.HitSounds
={Ids=ak,Names=al}local ao=function()local ao=workspace:FindFirstChild'Zombies'
return ao and ao:GetChildren()or{}end local ap={'Head','UpperTorso','LowerTorso'
,'LeftUpperArm','LeftLowerArm','LeftHand','RightUpperArm','RightLowerArm',
'RightHand','LeftUpperLeg','LeftLowerLeg','LeftFoot','RightUpperLeg',
'RightLowerLeg','RightFoot'}local aq={Head={Parts={'Head','HumanoidRootPart'}},
Torso={Parts={'UpperTorso','HumanoidRootPart'}},Closest={Parts=ap,ClosestPart=
true},Legs={Parts={'LeftUpperLeg','RightUpperLeg','LeftLowerLeg','RightLowerLeg'
,'LeftFoot','RightFoot'},ClosestPart=true}}ai.HitParts=aq local ar,as local at={
}local au=function(au,av,aw)local ax=aw or 0 local ay=0 local az=workspace:
FindFirstChild'Characters'local aA=workspace:FindFirstChild'Zombies'local aB=
workspace:FindFirstChild'Effects'if not ar then ar,as=RaycastParams.new(),
RaycastParams.new()ar.FilterType=Enum.RaycastFilterType.Exclude as.FilterType=
Enum.RaycastFilterType.Exclude end if az~=at.Characters or aA~=at.Zombies or aB
~=at.Effects then at.Characters,at.Zombies,at.Effects=az,aA,aB ar.
FilterDescendantsInstances={az,aA,aB}end local aC=ar local aD for aE=1,32+ax do
local aF=workspace:Raycast(au,av-au,aC)if not aF then return true,ay end local
aG=ai.Walled and ai.Walled[aF.Instance]if aG or(not ai.Libraries.Raycasting.
bulletCastLightFilter(aF.Instance,true)and not ai.IsWindow(aF.Instance))then if
ay>=ax or aF.Instance==workspace.Terrain then return false,ay end ay+=1 end aD=
aD or{az,aA,aB}table.insert(aD,aF.Instance)as.FilterDescendantsInstances=aD aC=
as end return false,ay end function ai.IsWindow(av)local aw=ai.Libraries.
Entities local ax=aw and aw:Search(av)return ax~=nil and ax.Type=='Window'end
local av=function(av,aw,ax,ay,az)local aA=Vector3.new(0,ai.Configs.Globals.
ProjectileGravity,0)local aB,aC=ad.Solve(av,aw,ax,ay,aA)if not aB then return
false end local aD=math.clamp(math.ceil((aw-av).Magnitude/60),1,6)local aE=az or
0 for aF=1,aD do local aG=if aF==1 then aD elseif aF==2 then 1 else aF-1 local
aH=if aG==1 then av else ad.Position(av,aB,ay,aA,aC*(aG-1)/aD)local aI=ad.
Position(av,aB,ay,aA,aC*aG/aD)local aJ,aK=au(aH,aI,aE)if not aJ then return
false end aE-=aK end return true end ai.Arrives=av local aw={{1,0,0},{-1,0,0},{0
,1,0},{0.7,0.7,0},{-0.7,0.7,0},{0.7,0,0.7},{-0.7,0,0.7},{0,0.7,0.7},{0.7,-0.7,0}
,{-0.7,-0.7,0},{0,-1,0},{0.7,0,-0.7},{-0.7,0,-0.7}}local ax=3 local ay=function(
ay,az)local aA=ai.HitboxRealSizes and ai.HitboxRealSizes[ay]or ay.Size local aB=
ay.Position local aC=(aB-az)*Vector3.new(1,0,1)local aD=if aC.Magnitude>1e-3
then aC.Unit:Cross(Vector3.new(0,1,0))else Vector3.new(1,0,0)local aE=Vector3.
new(0,aA.Y*0.38,0)local aF=aD*(math.min(aA.X,aA.Z)*0.38)return{aB+aE,aB+aF,aB-aF
,aB-aE}end ai.Edges=ay function ai.PartsOf(az,aA,aB)local aC={aA}for aD,aE in aB
or{}do if#aC>=ax then break end local aF=az:FindFirstChild(aE)if aF and aF~=aA
and aF:IsA'BasePart'then table.insert(aC,aF)end end return aC end function ai.
Manipulate(az,aA,aB,aC,aD,aE,aF)local aG=aB[1]local aH=ay(aG,aA)local aI={{aG.
Position,aG}}for aJ,aK in aH do table.insert(aI,{aK,aG})end for aJ=2,#aB do
table.insert(aI,{aB[aJ].Position,aB[aJ]})end local aJ=(aG.Position-aA)*Vector3.
new(1,0,1)local aK=if aJ.Magnitude>1e-3 then aJ.Unit else Vector3.new(0,0,-1)
local aL=aK:Cross(Vector3.new(0,1,0))local aM=ae['Combat/Guns/ManipulationRange'
].Value local aN=function(aN,aO)for aP,aQ in aI do if av(az,aQ[1],aC,aD,aN)then
return az,aQ[1],aQ[2]end if av(aA,aQ[1],aC,aD,aN)then return aA,aQ[1],aQ[2]end
end local aP={}local aQ={}local aR=0 repeat aR=math.min(aR+1,aM)for aS,aT in aw
do if aQ[aS]then continue end local aU=aL*aT[1]+Vector3.new(0,aT[2],0)+aK*aT[3]
local aV=aA+aU*aR if not au(aA,aV)then aQ[aS]=true continue end for aW,aX in aB
do local aY=aX.Position if av(aV,aY,aC,aD,aN)then local aZ=aA+aU*math.min(aR+0.5
,aM)if au(aA,aZ)and av(aZ,aY,aC,aD,aN)then aV=aZ end return aV,aY,aX end end
table.insert(aP,aV)end until aR>=aM for aS,aT in if aO then aP else{}do for aU,
aV in aH do if av(aT,aV,aC,aD,aN)then return aT,aV,aG end end end return nil,nil
,nil end local aO,aP,aQ=aN(0,not aF)local aR=0 if not aO and aE and aE>0 then aO
,aP,aQ=aN(aE,false)aR=aE end return aO,aP,aQ,aR end local az,aA={},0 local aB=1
function ai.ManipulateShot(aC,aD,aE,aF,aG,aH)local aI=aE[1]local aJ=os.clock()
local aK=az[aI]if aK and aJ-aK.At<aB and table.find(aE,aK.On)then if aK.Through>
0 and av(aC,aI.Position,aF,aG,0)then return aC,aI.Position,aI end local aL=if aK
.Shift then aD+aK.Shift else aC local aM=aK.On.Position+aK.Offset if(not aK.
Shift or au(aD,aL))and av(aL,aM,aF,aG,math.min(aK.Through,aH or 0))then return
aL,aM,aK.On end end local aL,aM,aN,aO=ai.Manipulate(aC,aD,aE,aF,aG,aH)if not aL
then az[aI]=nil return nil,nil,nil end if aA>50 then table.clear(az)aA=0 end if
not az[aI]then aA+=1 end az[aI]={At=aJ,Through=aO,Shift=if aL~=aC then aL-aD
else nil,On=aN,Offset=aM-aN.Position}return aL,aM,aN end local aC,aD={},0 local
aE=0.25 local aF,aG,aH=-math.huge,0,2 function ai.Reachable(aI,aJ)if not ae[
'Combat/Guns/Manipulation'].Value then return nil end local aK=os.clock()local
aL=aI[1]local aM=aC[aL]if aM and aK-aM.At<aE then return aM.Part end local aN=ai
.Classes.Players.get()local aO=aN and aN.Character local aP=ai.ActiveGun(aO)
local aQ=aO and aO.Instance and aO.Instance:FindFirstChild'Head'if not aQ or not
aP or not aP.FireConfig then return nil end if aK-aF>=0.1 then aF,aG=aK,0 end if
aG>=aH then return if aM and aK-aM.At<1 then aM.Part else nil end aG+=1 local aR
,aS,aT=ai.Manipulate(aQ.Position,aQ.Position,aI,nil,ai.MuzzleSpeed(aP),aJ,true)
if aD>100 then table.clear(aC)aD=0 end if not aC[aL]then aD+=1 end aC[aL]={At=aK
,Part=aT}return aT end local aI,aJ=(-math.huge)local aK=0.04 local aL=true local
aM=function(aM,aN,aO)local aP=ai.Classes.Players.get()local aQ=aP and aP.
Character local aS=aQ and aQ.Instance and aQ.Instance:FindFirstChild'Head'local
aT=ai.ActiveGun(aQ)if not aS or not aT or not aT.FireConfig then return ab.
IsVisible(aM,aN,aO)end local aU=if ae['Combat/Guns/Wallbang'].Value then ae[
'Combat/Guns/Wallbang/Max'].Value else 0 return av(aS.Position,aO.Position,nil,
ai.MuzzleSpeed(aT),aU)end function ai.GetTarget(aN)local aO=os.clock()if not aN
and aJ and aO-aI<aK then return aJ[1],aJ[2]end local aP=ae[
'Combat/Silent/FOV/Enabled'].Value and ae['Combat/Silent/FOV/Radius'].Value or
nil local aQ=ae['Combat/Selection/Checks'].Value local aS=table.clone(aQ)aS[
'Visible Only']=nil local aT=ab.BuildFilters(ai.Checks,aS)if aQ['Visible Only']
then table.insert(aT,aM)end local aU=aQ['Include Zombies']and ao()or nil local
aV=ae['Combat/Selection/Target'].Value local aW=if aV=='Near Crosshair'then
'Mouse'elseif aV=='Nearest'then'Player'else'Both'local aX=ae[
'Combat/Silent/Part'].Value if aX=='Mixed'then if aN then aL=math.random()*100<
ae['Combat/Silent/HeadChance'].Value end aX=if aL then'Head'else'Torso'end local
aY=aq[aX]or aq.Head ai.AimNames=aY.Parts local aZ={Radius=ae[
'Combat/Selection/Distance'].Value,Filters=aT,FOV=aP,Extra=aU,Mode=aW,Score=ai.
PriorityScore(aV),Parts=aY.Parts,ClosestPart=aY.ClosestPart}local a_,a0 local a1
=aJ and aJ[1]if ae['Combat/Silent/Sticky'].Value and a1 and a1.Parent then local
a2=table.clone(aZ)a2.Filters=table.clone(aT)table.insert(a2.Filters,1,function(
a3,a4)return a4==a1 end)a_,a0=ab.GetClosest(a2)end if not a_ then a_,a0=ab.
GetClosest(aZ)end if not a_ and aQ['Visible Only']and ae[
'Combat/Guns/Manipulation'].Value and ae['Combat/Silent/Enabled'].Value then
local a2=table.clone(aQ)a2['Visible Only']=nil aZ.Filters=ab.BuildFilters(ai.
Checks,a2)aZ.ClosestPart=false table.insert(aZ.Filters,function(a3,a4,a5)local
a6=if ae['Combat/Guns/Wallbang'].Value then ae['Combat/Guns/Wallbang/Max'].Value
else 0 return ai.Reachable(ai.PartsOf(a4,a5,aY.Parts),a6)~=nil end)a_,a0=ab.
GetClosest(aZ)end aJ,aI={a_,a0},aO return a_,a0 end return(ai)end function a.i()
local aa=game:GetService'HttpService'local ab=a.load'd'a.load'h'local ac=a.load
'e'local ad='Citadelle/players.json'return function(ae)local af=ab.Window:Tab{
Name='Ragebot',Icon='robot'}local ag=ab.Window:Tab{Name='Legitbot',Icon='target'
}local ah=ab.Window:Tab{Name='Weapons',Icon='bullet'}local ai=ab.Window:Tab{Name
='Targets',Icon='user'}do local aj=af:Section{Name='Main',Icon='robot',Side=1}aj
:Toggle{Name='Enabled',Default=false,KeybindName='Ragebot',Tooltip=
[[Targets anyone in range, on screen or not, and only bones a shot gets to with nothing in the way. Range, team check and zombies come from the Targets tab.]]
,Flag='Combat/Rage/Enabled'}aj:Toggle{Name='Auto Fire',Default=true,Tooltip=
[[Fires by itself while there is a target. Off: shots still go to the target when you fire.]]
,Flag='Combat/Rage/Fire'}aj:Slider{Name='Hit Chance',Min=0,Max=100,Default=30,
Suffix='%',Tooltip=
[[Holds auto fire until your spread gives at least this chance of hitting the bone. Lower it to shoot sooner, 0 fires at anything showing.]]
,Flag='Combat/Rage/HitChance'}aj:Toggle{Name='Force Head Hits',Default=false,
Tooltip=
[[A ragebot hit on the body counts as a headshot. Weapons > Always Head does it for every shot.]]
,Flag='Combat/Rage/Head'}aj:Toggle{Name='Auto Reload',Default=true,Tooltip=
[[Reloads by itself when the gun is empty, without turning on Auto Reload.]],
Flag='Combat/Rage/Reload'}aj:Toggle{Name='Best Gun',Default=false,Tooltip=
[[While it shoots from your inventory, uses whichever carried gun does the most to the target from here: a shotgun up close, a rifle far off.]]
,Flag='Combat/Rage/BestGun'}aj:Toggle{Name='Status Panel',Default=false,Tooltip=
[[A panel of the target, the bone, your chance of hitting it and why it is not firing. Drag it while the menu is open.]]
,Flag='Combat/Rage/Panel'}ab.RageCard=ab.Window:Card{Title='Ragebot',Icon=
'robot',Rows=7,Top=0.25,Empty='Waiting',Shown=function()return ab.Flags[
'Combat/Rage/Panel'].Value==true end}end do local aj=ah:Section{Name='Gun Mods',
Icon='bullet',Side=1}aj:Toggle{Name='No Recoil',Default=false,Tooltip=
'Removes the kick your gun and camera get when you fire.',Flag=
'Combat/Guns/NoRecoil'}aj:Slider{Name='Recoil Reduction',Min=0,Max=100,Default=0
,Suffix='%',Tooltip='Cuts the kick by this share instead of removing it.',Flag=
'Combat/Guns/RecoilReduction'}aj:Toggle{Name='No Spread',Default=false,Tooltip=
[[Bullets go where you aim, moving or not. Shotgun pellets still fan out.]],Flag
='Combat/Guns/NoSpread'}aj:Toggle{Name='No Sway',Default=false,Tooltip=
[[Holds the gun still: no bob from walking, no lag behind your mouse, no dip on crouching. This is where a scoped shot points. Recoil is its own option.]]
,Flag='Combat/Guns/NoSway'}aj:Toggle{Name='All Fire Modes',Default=false,Tooltip
=
[[Every gun can switch between semi, burst and automatic. The server may not agree with modes a gun does not have.]]
,Flag='Combat/Guns/AllFireModes'}aj:Toggle{Name='Always Suppressed',Default=
false,Tooltip='No tracer and a quieter sound on your screen.',Flag=
'Combat/Guns/Suppressed'}end do local aj=ah:Section{Name='Bullet Mods',Icon=
'bomb',Side=1}local ak=aj:Toggle{Name='Wallbang',Default=false,Tooltip=
[[Shots go through walls when a player or zombie is behind them. Missed shots still hit walls. The server may reject hits through walls.]]
,Flag='Combat/Guns/Wallbang'}ak:Settings():Slider{Name='Max Walls',Min=1,Max=20,
Default=8,Tooltip=
[[The most walls one shot goes through. A path with more is left as a normal shot.]]
,Flag='Combat/Guns/Wallbang/Max'}aj:Toggle{Name='Manipulation',Default=false,
Tooltip=
[[When a shot is blocked, aims at a part or edge of the target that is not, and if need be starts it from around your head where the way is clear. Targets it can reach behind cover are picked too. The server may refuse it.]]
,Flag='Combat/Guns/Manipulation'}aj:Slider{Name='Shift Distance',Min=1.5,Max=
10.5,Default=4.5,Decimals=1,Suffix='st',Flag='Combat/Guns/ManipulationRange'}
local al=aj:Toggle{Name='Load Far Targets',Default=false,Tooltip=
[[Shooting at someone far away builds the map around them and draws their character as if near, for a while. How often the server updates where they are is up to it.]]
,Flag='Combat/Guns/LoadTargets'}al:Settings():Slider{Name='Keep Loaded',Min=5,
Max=60,Default=15,Suffix=' s',Tooltip='How long after your last shot at them.',
Flag='Combat/Guns/LoadTargets/Time'}aj:Toggle{Name='Shoot From Inventory',
Default=false,KeybindName='Shoot From Inventory',Tooltip=
[[Shoot a gun you carry without taking it out, while your hands hold no gun. The ragebot does it too, and Auto Reload reloads it where it is.]]
,Warning=true,Flag='Combat/Guns/FromInventory'}aj:Toggle{Name='Always Head',
Default=false,Tooltip='Shots on a player or zombie count as headshots.',Flag=
'Combat/Guns/AlwaysHead'}aj:Toggle{Name='Instant Hit',Default=false,Tooltip=
[[Bullets land the moment you fire. The server is told about the hit after, see Match Travel Time.]]
,Flag='Combat/Guns/InstantHit'}aj:Toggle{Name='Match Travel Time',Default=true,
Tooltip=
[[Holds the hit back from the server until the bullet would really have got there, so it does not arrive too fast. Damage numbers and the kill come that much later, the impact on your screen does not.]]
,Flag='Combat/Guns/InstantDelay'}aj:Slider{Name='Travel Time',Min=10,Max=100,
Default=100,Suffix='%',Tooltip=
[[How much of the flight the hit is held for. The server may refuse a hit with too little.]]
,Flag='Combat/Guns/InstantDelay/Share'}end do local aj=ah:Section{Name=
'Reloading and Ammo',Icon='cube',Side=2}aj:Toggle{Name='Instant Reload',Default=
false,Tooltip='Finishes a reload straight away.',Flag=
'Combat/Guns/InstantReload'}aj:Toggle{Name='Switch When Empty',Default=false,
Tooltip=
[[When your gun runs dry, takes out your other primary or secondary that still has rounds, instead of reloading.]]
,Flag='Combat/Guns/AutoSwitch'}aj:Toggle{Name='Auto Reload',Default=false,
Tooltip='Reloads by itself when your gun runs empty.',Flag=
'Combat/Guns/AutoReload'}aj:Toggle{Name='Keep Firing',Default=true,Tooltip=
[[Holding the fire button on an automatic gun keeps shooting after a reload, without letting go.]]
,Flag='Combat/Guns/KeepFiring'}aj:Toggle{Name='Auto Fill Mags',Default=false,
Tooltip='Fills empty magazines from the ammo you carry.',Flag=
'Combat/Guns/AutoFillMags'}aj:Slider{Name='Minimum Rounds',Min=1,Max=60,Default=
10,Tooltip=
[[A magazine is only filled when at least this many rounds would go into it.]],
Flag='Combat/Guns/MinFillRounds'}aj:Toggle{Name='Grab Ground Ammo',Default=false
,Tooltip='Picks up ammo within reach when you have room for it.',Flag=
'Combat/Guns/GrabAmmo'}end do local aj=ah:Section{Name='Hitbox Expander',Icon=
'cube',Side=2}local ak=aj:Toggle{Name='Enabled',Default=false,Keybind=Enum.
KeyCode.H,KeybindName='Hitbox Expander',Color=Color3.fromRGB(255,90,90),
ColorAlpha=0.6,Tooltip='Makes enemy heads bigger so shots land more easily.',
Flag='Combat/Hitbox/Enabled'}local al=ak:Settings()al:Toggle{Name='Visualize',
Default=true,Tooltip='Shows the enlarged heads.',Flag='Combat/Hitbox/Visualize'}
al:Segmented{Name='Material',Options={'Neon','Glass','Flat'},Default='Glass',
Tooltip='How the shown heads look.',Flag='Combat/Hitbox/Material'}al:Slider{Name
='Update Every',Min=0,Max=1000,Default=100,Suffix='ms',Tooltip=
'Higher is lighter on FPS.',Flag='Combat/Hitbox/Rate'}aj:Slider{Name='Head Size'
,Min=0,Max=100,Default=0,Suffix='st',Tooltip=
[[Edge length of the enlarged head. Anything smaller than the real head leaves it alone.]]
,Flag='Combat/Hitbox/Multiplier'}aj:Chips{Name='Apply To',Options={'Players',
'Zombies','Teammates'},Default={'Players'},Multi=true,Flag=
'Combat/Hitbox/Targets',Tooltip='Whose heads are enlarged.'}aj:Slider{Name=
'Range',Min=50,Max=2000,Default=500,Suffix='st',Tooltip=
'Only heads this close are enlarged.',Flag='Combat/Hitbox/Range'}end do local aj
=ah:Section{Name='Grenades',Icon='bomb',Side=2}local ak=aj:Toggle{Name=
'Grenade Aim',Default=false,Tooltip=
[[Lands grenades on the selected target, leading it while it runs. With Silent Aim's Use FOV on, only targets inside that circle.]]
,Flag='Combat/Grenades/ThrowAim'}ak:Settings():Slider{Name='Aim Hold Tail',Min=0
,Max=1,Default=0.4,Decimals=2,Suffix='s',Tooltip=
'How long the aim is kept after you let go.',Flag='Combat/Grenades/HoldTail'}aj:
Slider{Name='Range',Min=10,Max=150,Default=60,Suffix='st',Tooltip=
'Only targets this close are aimed at.',Flag='Combat/Grenades/Range'}aj:Slider{
Name='Tolerance',Min=1,Max=10,Default=2,Suffix='st',Tooltip=
[[Only aimed when the simulated landing is this close to the target.]],Flag=
'Combat/Grenades/Tolerance'}end do local aj=af:Section{Name='Selection',Icon=
'search',Side=2}aj:Chips{Name='Hitboxes',Options={'Head','Torso','Arms','Legs'},
Default={'Head','Torso','Arms','Legs'},Multi=true,Tooltip=
[[The bones it may shoot. Each is checked on its own, head first, then body, then limbs, and only one with nothing in the way is taken.]]
,Flag='Combat/Rage/Bones'}aj:Slider{Name='Multipoint',Min=0,Max=100,Default=75,
Suffix='%',Tooltip=
[[How far out from the middle of the head and torso it looks for a way in. Higher finds more, lower hits more surely. 0 is the middle only.]]
,Flag='Combat/Rage/Multipoint'}aj:Segmented{Name='Body First',Options={'Off',
'When Hurt','Always'},Default='Off',Tooltip=
[[Takes the torso before the head: always, or once you have them under half health.]]
,Flag='Combat/Rage/BodyFirst'}aj:Toggle{Name='Force Body',Default=false,
KeybindName='Force Body',Tooltip=
[[Never goes for the head while on. Give it a key to use it for one fight.]],
Flag='Combat/Rage/ForceBody'}aj:Dropdown{Name='Priority',Options={'Nearest',
'Crosshair','Threat','Most Hurt','Retaliate'},Default='Nearest',Multi=false,
Tooltip=
[[Nearest to you or to where you look. Threat: who aims at you, then who holds a gun. Most Hurt: who you have damaged most. Retaliate: who shot at you last.]]
,Flag='Combat/Rage/Priority'}aj:Toggle{Name='Reloading First',Default=false,
Tooltip=
[[Takes a player who is reloading before anyone else, whatever Priority says, if a bone of theirs is showing. Marked players still come first.]]
,Flag='Combat/Rage/ReloadingFirst'}aj:Slider{Name='Field Of View',Min=10,Max=360
,Default=360,Suffix='\u{b0}',Tooltip=
[[Only targets inside this angle of where you look. 360 is everyone around you.]]
,Flag='Combat/Rage/FOV'}end do local aj=ag:Section{Name='Silent Aim',Icon=
'target',Side=1}local ak=aj:Toggle{Name='Enabled',Default=false,Keybind=Enum.
UserInputType.MouseButton2,KeybindMode='Hold',KeybindName='Silent Aim',Tooltip=
'Redirects your shots to the selected target while held.',Flag=
'Combat/Silent/Enabled'}local al=ak:Settings()al:Dropdown{Name='Hit Part',
Options={'Head','Torso','Legs','Closest','Mixed'},Default='Head',Multi=false,
Tooltip=
[[Closest takes the part nearest your mouse. Mixed rolls head or torso for each shot.]]
,Flag='Combat/Silent/Part'}al:Slider{Name='Head Chance',Min=0,Max=100,Default=40
,Suffix='%',Tooltip='How often a shot goes to the head.',Flag=
'Combat/Silent/HeadChance',DependsOn='Combat/Silent/Part',DependsValue='Mixed'}
al:Toggle{Name='Stick To Target',Default=false,Tooltip=
[[Keeps the same target for as long as it passes the checks and stays in the circle.]]
,Flag='Combat/Silent/Sticky'}al:Toggle{Name='Predict Movement',Default=true,
Tooltip='Leads moving targets.',Flag='Combat/Silent/Prediction'}al:Toggle{Name=
'Bullet Drop',Default=true,Tooltip='Aims above for gravity.',Flag=
'Combat/Silent/Drop'}al:Toggle{Name='Only While Aiming',Default=false,Tooltip=
'Only while you aim or are scoped in.',Flag='Combat/Shots/AimOnly'}al:Slider{
Name='Minimum Range',Min=0,Max=100,Default=0,Suffix='st',Tooltip=
'Closer targets are shot where you aim.',Flag='Combat/Shots/MinRange'}local ao=
aj:Toggle{Name='Use FOV',Default=true,Tooltip=
'Only targets inside a circle around your mouse.',Flag=
'Combat/Silent/FOV/Enabled'}ao:Settings():Toggle{Name='Show Circle',Default=true
,Color=Color3.fromRGB(255,255,255),ColorAlpha=0,Tooltip='Draws the FOV circle.',
Flag='Combat/Silent/FOV/Visible'}aj:Slider{Name='FOV Radius',Min=10,Max=800,
Default=150,Suffix='px',Tooltip='Size of the circle on screen.',Flag=
'Combat/Silent/FOV/Radius'}aj:Toggle{Name='Target Line',Default=false,Color=
Color3.fromRGB(255,255,255),ColorAlpha=0,Tooltip=
'Draws a line to the target while silent aim is held.',Flag=
'Combat/Silent/Line/Visible'}aj:Segmented{Name='Line From',Options={'Bottom',
'Center','Mouse'},Default='Bottom',Tooltip='Where on screen the line starts.',
Flag='Combat/Silent/Line/Origin'}end do local aj=ag:Section{Name='Camera Aim',
Icon='robot',Side=1}aj:Toggle{Name='Enabled',Default=false,Keybind=Enum.
UserInputType.MouseButton2,KeybindMode='Hold',KeybindName='Camera Aim',Tooltip=
'Turns your camera toward the selected target while held.',Flag=
'Combat/Aim/Enabled'}aj:Slider{Name='Smoothness',Min=1,Max=100,Default=20,Suffix
='%',Tooltip='Higher turns slower and looks more natural, 1% snaps.',Flag=
'Combat/Aim/Smoothness'}aj:Slider{Name='FOV',Min=10,Max=800,Default=120,Suffix=
'px',Tooltip='Only targets this close to your mouse are picked.',Flag=
'Combat/Aim/FOV'}aj:Toggle{Name='Sticky Target',Default=false,Tooltip=
'Keeps one target until you let go or it is no longer valid.',Flag=
'Combat/Aim/Sticky'}end do local aj=ag:Section{Name='Trigger Bot',Icon='bullet',
Side=2}aj:Toggle{Name='Enabled',Default=false,KeybindName='Trigger Bot',Tooltip=
'Fires when a target is under your crosshair.',Flag='Combat/Trigger/Enabled'}aj:
Slider{Name='Delay',Min=0,Max=500,Default=60,Suffix='ms',Tooltip=
'How long the target must stay under the crosshair first.',Flag=
'Combat/Trigger/Delay'}aj:Toggle{Name='Visible Only',Default=true,Tooltip=
'Off: also fires when the target is behind a wall.',Flag=
'Combat/Trigger/Visible'}end do local aj=ag:Section{Name='Auto Shoot',Icon=
'bullet',Side=2}aj:Toggle{Name='Enabled',Default=false,KeybindName='Autoshoot',
Tooltip=
[[Fires by itself whenever a target is inside the circle, even if your crosshair is off it.]]
,Flag='Combat/Auto/Enabled'}aj:Slider{Name='Delay',Min=0,Max=500,Default=40,
Suffix='ms',Tooltip='How long a target must stay in the circle before it fires.'
,Flag='Combat/Auto/Delay'}aj:Slider{Name='Circle Size',Min=10,Max=600,Default=
150,Suffix='px',Tooltip=
[[Only targets this close to your mouse count. Range, checks and priority come from the Targets tab.]]
,Flag='Combat/Auto/FOV'}aj:Toggle{Name='Needs Aim',Default=true,Tooltip=
[[Only fires while silent aim or camera aim is active (their keys held). Off: fires wherever you are looking.]]
,Flag='Combat/Auto/NeedsAim'}end do local aj=ai:Section{Name='Selection',Icon=
'search',Side=1}aj:Chips{Name='Checks',Options={'Visible Only','Team Check',
'Include Zombies','Armed Only','Aiming At Me'},Default={'Visible Only',
'Team Check'},Multi=true,Flag='Combat/Selection/Checks',Tooltip=
[[Visible Only skips targets behind walls, Team Check skips your squad, Include Zombies also targets zombies, Armed Only skips players without a gun out, Aiming At Me takes only players scoped in on you.]]
}local ak=aj:Dropdown{Name='Priority',Options={'Hit Chance','Near Crosshair',
'Nearest','Threat','Most Hurt','Retaliate'},Default='Hit Chance',Multi=false,
Tooltip=
[[Hit Chance mixes near crosshair and near you with a chance roll. Near Crosshair is closest to your mouse, Nearest is closest to you. Threat: who aims at you, then who holds a gun. Most Hurt: who you have damaged most. Retaliate: who shot at you last.]]
,Flag='Combat/Selection/Target'}aj:RangeSlider{Name='Hit Chance',Min=0,Max=100,
Default={20,80},Suffix='%',Tooltip=
[[Each shot's chance to be redirected is picked between these two.]],Flag=
'Combat/Selection/Chance',DependsOn=ak,DependsValue='Hit Chance'}aj:Slider{Name=
'Max Distance',Min=50,Max=10000,Default=800,Suffix='st',Tooltip=
'Targets further away are ignored.',Flag='Combat/Selection/Distance'}aj:Slider{
Name='Prediction Strength',Min=0,Max=150,Default=100,Suffix='%',Tooltip=
[[How far moving targets are led, by silent aim, the ragebot and camera aim alike. Lower it if you overshoot them, raise it if you trail them.]]
,Flag='Combat/Silent/Strength'}end do local aj=ai:Section{Name='Indicators',Icon
='layout',Side=1}aj:Toggle{Name='Highlight Target',Default=false,Color=Color3.
fromRGB(255,80,80),Tooltip='Outlines the selected target.',Flag=
'Combat/Aim/Highlight'}aj:Toggle{Name='Prediction Point',Default=false,Color=
Color3.fromRGB(80,200,255),Tooltip=
'Marks where shots are aimed after prediction.',Flag=
'Combat/Aim/PredictionPoint'}aj:Toggle{Name='Target Card',Default=false,Tooltip=
[[A panel on the current target: distance, what they hold and wear. Drag it while the menu is open.]]
,Flag='Combat/Card/Enabled'}ab.TargetCard=ab.Window:Card{Title='Target',Icon=
'user',Rows=14,Top=0.45,Empty='No target',Shown=function()return ab.Flags[
'Combat/Card/Enabled'].Value==true end}end do local aj=ai:Section{Name='Players'
,Icon='user',Side=2}local ak local al=function()pcall(function()writefile(ad,aa:
JSONEncode(ak.Value))end)end ak=aj:PlayerList{Name='Players',Tooltip=
[[Whitelisted players are never targeted. Targets are picked first.]],Height=154
,Actions={'Whitelist','Target'},NoSave=true,Callback=function(ao,ap)local aq=if
ap=='Target'then'Whitelist'else'Target'local ar=ak.Tags[ao.UserId]if ar and ar[
ap]and ar[aq]then ak:SetTag(ao,aq,false,true)end al()end}aj:Button{Name=
'Clear All Marks',Tooltip=
[[Removes everyone from the whitelist and the targets, including people who have left.]]
,Callback=function()ak:Set({},true)al()end}pcall(function()if isfile(ad)then ak:
Set(aa:JSONDecode(readfile(ad)),true)end end)ac.Marks=ak.Tags ab.OnCleanup(
function()ac.Marks={}end)end end end function a.j()local aa=a.load'd'return
function(ab)local ac=aa.Window:Tab{Name='Players',Icon='user'}do local ad=ac:
Section{Name='ESP',Icon='user',Side=1}ad:Toggle{Name='Enabled',Default=false,
KeybindName='Player ESP',Tooltip='Draws information over other players.',Flag=
'Visuals/Players/Enabled'}local ae=ad:Toggle{Name='Boxes',Default=false,Color=
Color3.fromRGB(255,255,255),Tooltip='A box fitted to the body from every angle.'
,Flag='Visuals/Players/Boxes'}ae:Settings():Segmented{Name='Box Style',Options={
'Full','Corners'},Default='Full',Tooltip='The whole box or its corners.',Flag=
'Visuals/Players/BoxStyle'}ae:Settings():Toggle{Name='Fill',Default=true,Tooltip
='A see-through wash of the box color inside it.',Flag='Visuals/Players/BoxFill'
}local af=ad:Toggle{Name='Names',Default=false,Color=Color3.fromRGB(255,255,255)
,Tooltip="The player's name above the box.",Flag='Visuals/Players/Names'}af:
Settings():Segmented{Name='Name Source',Options={'Username','Display Name'},
Default='Username',Tooltip='Which name is shown.',Flag=
'Visuals/Players/NameSource'}ad:Toggle{Name='Skeleton',Default=false,Color=
Color3.fromRGB(255,255,255),Tooltip=
'Lines through the joints, following every animation.',Flag=
'Visuals/Players/Skeleton'}ad:Toggle{Name='Visible Color',Default=false,Color=
Color3.fromRGB(90,220,120),Tooltip=
[[Boxes and skeletons of enemies you have line of sight to use this color.]],
Flag='Visuals/Players/Visible'}ad:Chips{Name='Info Lines',Options={'Distance',
'Held Item','Attachments','Health Bar'},Default={},Multi=true,Flag=
'Visuals/Players/Info',Tooltip=
[[Attachments names the sight, barrel and underbarrel parts on their gun. Health Bar is exact for your squad. Others are estimated from the damage you dealt, as the server sends only squad health.]]
}ad:Divider{Text='Markers'}ad:Toggle{Name='Head Dot',Default=false,Color=Color3.
fromRGB(255,255,255),Tooltip='A circle on each head.',Flag=
'Visuals/Players/HeadDot'}ad:Toggle{Name='View Direction',Default=false,Color=
Color3.fromRGB(255,255,255),Tooltip='A line where each player is looking.',Flag=
'Visuals/Players/Look'}ad:Toggle{Name='Off-screen Arrows',Default=false,Color=
Color3.fromRGB(255,255,255),Tooltip=
[[Arrows around the screen centre pointing at players you can't see.]],Flag=
'Visuals/Players/Arrows'}ad:Toggle{Name='Flags',Default=false,Tooltip=
[[Words beside the box: reloading, aiming, crouching, running, swimming, climbing, sitting, flashlight, binoculars and inventory (they have it open, looting or not).]]
,Flag='Visuals/Players/Flags'}ad:Toggle{Name='Aim Warning',Default=false,Color=
Color3.fromRGB(255,40,40),Tooltip=
[[Marks an enemy who is zoomed in and looking at you, on their box, skeleton and arrow.]]
,Flag='Visuals/Players/AimWarning'}ad:Toggle{Name='Snaplines',Default=false,
Color=Color3.fromRGB(255,255,255),Tooltip=
'A line from the bottom of the screen to each player on it.',Flag=
'Visuals/Players/Snaplines'}ad:Toggle{Name='Mark Killer',Default=false,Color=
Color3.fromRGB(255,80,80),Tooltip=
[[Puts YOUR KILLER over whoever killed you last, when they are on your screen.]]
,Flag='Visuals/Players/Killer'}ad:Toggle{Name='Players On Map',Default=false,
Tooltip=
[[Every player your game has loaded gets a marker with their name on the map. The markers are the game's own.]]
,Flag='Visuals/Players/Map'}end do local ad=ac:Section{Name='Chams',Icon='smile'
,Side=1}ad:Toggle{Name='Enabled',Default=false,KeybindName='Player Chams',Color=
Color3.fromRGB(255,80,80),Tooltip=
'Colors every limb, with no limit on how many players.',Flag=
'Visuals/Chams/Enabled'}ad:Toggle{Name='Through Walls',Default=true,Tooltip=
'Drawn on top of everything.',Flag='Visuals/Chams/Walls'}ad:Slider{Name='Fill',
Min=0,Max=1,Default=0.5,Decimals=2,Tooltip='How solid the color is.',Flag=
'Visuals/Chams/Fill'}ad:Toggle{Name='Visible Color',Default=false,Color=Color3.
fromRGB(90,220,120),Tooltip='Players you have line of sight to use this color.',
Flag='Visuals/Chams/Visible'}ad:Segmented{Name='Effect',Options={'None','Pulse',
'Rainbow'},Default='None',Tooltip=
'Pulse breathes the fill, Rainbow cycles the colors.',Flag=
'Visuals/Chams/Effect'}end do local ad=ac:Section{Name='Style',Icon='file',Side=
1}ad:Segmented{Name='Font',Options={'UI','System','Plex','Mono'},Default='Plex',
Tooltip='The font of every ESP label.',Flag='Visuals/Players/Font'}ad:Segmented{
Name='Font Size',Options={'Small','Medium','Large'},Default='Medium',Tooltip=
'Size of every ESP label.',Flag='Visuals/Players/TextSize'}ad:Toggle{Name=
'Outline',Default=true,Tooltip='A dark edge so text reads on any background.',
Flag='Visuals/Players/TextOutline'}ad:Toggle{Name='Distance Fade',Default=true,
Tooltip='Things far away are drawn fainter.',Flag='Visuals/Players/Fade'}end do
local ad=ac:Section{Name='Preview',Icon='user',Side=2}local ae=function(ae)
return aa.Flags['Visuals/Players/'..ae]end local af=ad:EspPreview{Flag=
'Visuals/Players/Layout',Parts={Enabled=ae'Enabled',Box=ae'Boxes',BoxStyle=ae
'BoxStyle',BoxFill=ae'BoxFill',Name=ae'Names',Info=ae'Info',Skeleton=ae
'Skeleton',HeadDot=ae'HeadDot',Look=ae'Look',Snapline=ae'Snaplines',Arrow=ae
'Arrows',Flags=ae'Flags',Warning=ae'AimWarning',Visible=ae'Visible',SquadColor=
ae'SquadColor',Font=ae'Font',TextSize=ae'TextSize',Outline=ae'TextOutline'}}ad:
Chips{Name='Preview As',Options={'Enemy','Visible','Aiming','Squad'},Default=
'Enemy',Multi=false,NoSave=true,Callback=function(ag)af:SetAs(ag)end}local ag={
'Box','Name','Skeleton','Health','Distance','Item','Attachments','Head Dot',
'View','Snapline','Arrow','Flags'}local ah={Box='Boxes',Name='Names',Skeleton=
'Skeleton',['Head Dot']='HeadDot',View='Look',Snapline='Snaplines',Arrow=
'Arrows',Flags='Flags'}local ai={Health='Health Bar',Distance='Distance',Item=
'Held Item',Attachments='Attachments'}local aj=ad:Chips{Name='Elements',Options=
ag,Default={},Multi=true,NoSave=true,Callback=function(aj)local ak={}for al,ao
in ag do if ah[ao]then ae(ah[ao]):Set(aj[ao]==true)elseif aj[ao]then table.
insert(ak,ai[ao])end end ae'Info':Set(ak)end}af.OnDraw=function()local ak=ae
'Info'.Value or{}local al,ao={},true for ap,aq in ag do local ar=if ah[aq]then
ae(ah[aq]).Value==true else ak[ai[aq] ]==true if ar then table.insert(al,aq)end
ao=ao and(aj.Value[aq]==true)==ar end if not ao then aj:Set(al,true)end end ad:
Button{Name='Reset Layout',Callback=function()af:Set(nil)end}end do local ad=ac:
Section{Name='Filters',Icon='search',Side=2}ad:Chips{Name='Show',Options={
'Squad Members','Enemies','Dead Players'},Default={'Enemies'},Multi=true,Flag=
'Visuals/Players/Show',Tooltip='Dead Players marks every corpse.'}ad:Slider{Name
='Max Distance',Min=100,Max=10000,Default=1000,Suffix='st',Tooltip=
'Players further away are not drawn.',Flag='Visuals/Players/MaxDistance'}ad:
Colorpicker{Name='Squad Color',Default=Color3.fromRGB(96,200,120),Tooltip=
'Replaces every color for squad members.',Flag='Visuals/Players/SquadColor'}end
end end function a.k()local aa=a.load'd'return function(ab)local ac=aa.Window:
Tab{Name='Zombies',Icon='smile'}do local ad=ac:Section{Name='ESP',Icon='smile',
Side=1}ad:Toggle{Name='Enabled',Default=false,KeybindName='Zombie ESP',Tooltip=
'Draws information over zombies.',Flag='Visuals/Zombies/Enabled'}local ae=ad:
Toggle{Name='Boxes',Default=false,Color=Color3.fromRGB(255,170,60),Tooltip=
'A box fitted to the body from every angle.',Flag='Visuals/Zombies/Boxes'}ae:
Settings():Segmented{Name='Box Style',Options={'Full','Corners'},Default='Full',
Tooltip='The whole box or its corners.',Flag='Visuals/Zombies/BoxStyle'}ae:
Settings():Toggle{Name='Fill',Default=true,Tooltip=
'A see-through wash of the box color inside it.',Flag='Visuals/Zombies/BoxFill'}
ad:Toggle{Name='Names',Default=false,Color=Color3.fromRGB(255,170,60),Tooltip=
[[The name you learn by inspecting a zombie, "Infected" before that.]],Flag=
'Visuals/Zombies/Names'}ad:Toggle{Name='Skeleton',Default=false,Color=Color3.
fromRGB(255,170,60),Tooltip='Lines through the joints.',Flag=
'Visuals/Zombies/Skeleton'}ad:Divider{Text='Info'}ad:Toggle{Name='Distance',
Default=false,Tooltip='Studs from you.',Flag='Visuals/Zombies/Distance'}ad:
Toggle{Name='Type',Default=false,Tooltip=
[[What kind of zombie it is, its Rare, Special, Legacy or Event tag, and whether it is buried.]]
,Flag='Visuals/Zombies/Type'}ad:Toggle{Name='Chase Flag',Default=false,Tooltip=
[[CHASING beside a zombie that is attacking, ALERT beside one that is investigating.]]
,Flag='Visuals/Zombies/Chase'}end do local ad=ac:Section{Name='Chams',Icon=
'cube',Side=1}ad:Toggle{Name='Enabled',Default=false,KeybindName='Zombie Chams',
Color=Color3.fromRGB(255,170,60),Tooltip='Colors every limb of a zombie.',Flag=
'Visuals/Zombies/Highlight'}ad:Toggle{Name='Through Walls',Default=true,Tooltip=
[[Drawn on top of everything. Off: hidden where a wall is in the way.]],Flag=
'Visuals/Zombies/ChamsWalls'}end do local ad=ac:Section{Name='Range',Icon=
'layout',Side=1}ad:Slider{Name='Max Distance',Min=50,Max=1500,Default=300,Suffix
='st',Tooltip='Zombies further away are ignored.',Flag=
'Visuals/Zombies/MaxDistance'}ad:Slider{Name='Max Drawn',Min=5,Max=100,Default=
30,Tooltip='Only the nearest ones are drawn and highlighted.',Flag=
'Visuals/Zombies/MaxCount'}end do local ad=ac:Section{Name='Preview',Icon='user'
,Side=2}local ae=function(ae)return aa.Flags['Visuals/Zombies/'..ae]end local af
=function(af)return aa.Flags['Visuals/Players/'..af]end local ag=setmetatable({
Options={'Distance','Held Item'}},{__index=function(ag,ah)if ah=='Value'then
return{Distance=ae'Distance'.Value==true,['Held Item']=ae'Type'.Value==true}end
return nil end})local ah local ai=ad:EspPreview{Flag='Visuals/Zombies/Layout',
Subject=function()if ah and ah.Parent then return ah end local ai=workspace:
FindFirstChild'Zombies'for aj,ak in if ai then ai:GetChildren()else{}do if ak:
FindFirstChild'HumanoidRootPart'then ah=ak return ak end end return nil end,
Words={Name='Infected',Item='Special Infected',Flags='CHASING'},Parts={Enabled=
ae'Enabled',Box=ae'Boxes',BoxStyle=ae'BoxStyle',BoxFill=ae'BoxFill',Name=ae
'Names',Skeleton=ae'Skeleton',Flags=ae'Chase',Info=ag,Font=af'Font',TextSize=af
'TextSize',Outline=af'TextOutline'}}local aj={'Box','Name','Skeleton','Distance'
,'Type','Chase'}local ak={Box='Boxes',Name='Names',Skeleton='Skeleton',Distance=
'Distance',Type='Type',Chase='Chase'}local al=ad:Chips{Name='Elements',Options=
aj,Default={},Multi=true,NoSave=true,Callback=function(al)for ao,ap in aj do ae(
ak[ap]):Set(al[ap]==true)end end}ai.OnDraw=function()local ao,ap={},true for aq,
ar in aj do local as=ae(ak[ar]).Value==true if as then table.insert(ao,ar)end ap
=ap and(al.Value[ar]==true)==as end if not ap then al:Set(ao,true)end end ad:
Button{Name='Reset Layout',Tooltip=
[[Text can be dragged to any side of the box in the preview. This puts it back.]]
,Callback=function()ai:Set(nil)end}end do local ad=ac:Section{Name='Alerts',Icon
='bomb',Side=2}local ae=ad:Toggle{Name='Horde Warning',Default=false,Tooltip=
'Labels groups of zombies and notifies you when one appears.',Flag=
'Visuals/Zombies/Horde'}ae:Settings():Slider{Name='Horde Size',Min=3,Max=30,
Default=8,Tooltip='How many zombies close together count as a horde.',Flag=
'Visuals/Zombies/HordeSize'}ad:Toggle{Name='Special Zombie Alert',Default=false,
Tooltip=
[[Notifies you when a Rare, Special, Legacy or Event zombie comes within Max Distance.]]
,Flag='Visuals/Zombies/Special'}end end end function a.l()local aa=a.load'd'
return function(ab)local ac=aa.Window:Tab{Name='Loot',Icon='search'}do local ad=
ac:Section{Name='Loot ESP',Icon='search',Side=1}ad:Toggle{Name='Enabled',Default
=false,KeybindName='Loot ESP',Tooltip='Marks lootable containers and items.',
Flag='World/Loot/Enabled'}ad:Toggle{Name='Containers',Default=true,Color=Color3.
fromRGB(255,220,90),Tooltip='Furniture you can search.',Flag=
'World/Loot/Containers'}ad:Toggle{Name='Items',Default=true,Color=Color3.
fromRGB(120,200,255),Tooltip='Items lying in the world.',Flag='World/Loot/Items'
}ad:Toggle{Name='Category Colors',Default=true,Tooltip=
[[Items take a color from their kind, and rare ones their own. Off: every item uses the Items color.]]
,Flag='World/Loot/CategoryColors'}ad:Toggle{Name='Show Names',Default=true,
Tooltip='Off: loot shows as a dot only.',Flag='World/Loot/Names'}ad:Slider{Name=
'Max Distance',Min=25,Max=1000,Default=250,Suffix='st',Tooltip=
'Loot, corpses and deployables further away are not marked.',Flag=
'World/Loot/MaxDistance'}ad:Textbox{Name='Watchlist',Placeholder=
'Watch for: m4a1, medkit',Default='',Tooltip=
[[Item names or parts of names, split by commas. Matching items get their own color, show whatever the filters say, and head their list.]]
,Flag='World/Loot/Watchlist'}ad:Colorpicker{Name='Watchlist Color',Default=
Color3.fromRGB(255,60,220),Flag='World/Loot/WatchColor'}end do local ad=ac:
Section{Name='Item Filters',Icon='layout',Side=2}ad:Chips{Name='Rarity',Options=
{'Normal','Rare','Special','Legacy','Event'},Default={'Normal','Rare','Special',
'Legacy','Event'},Multi=true,Flag='World/Loot/Rarity',Tooltip=
'The rarity marks the game gives items.'}ad:Chips{Name='Category',Options={
'Weapons','Ammo','Attachments','Medical','Food','Clothing','Other'},Default={
'Weapons','Ammo','Attachments','Medical','Food','Clothing','Other'},Multi=true,
Flag='World/Loot/Category',Tooltip=
"The kind of item, from its type in the game's item data."}end do local ad=ac:
Section{Name='Item Alert',Icon='bomb',Side=2}ad:Toggle{Name='Item Alert',Default
=false,Tooltip=
[[Notifies you once when an item that passes the filters comes in range. Works without the ESP.]]
,Flag='World/Loot/Alert'}ad:Slider{Name='Alert Range',Min=25,Max=500,Default=100
,Suffix='st',Tooltip='How close an item must be to notify you.',Flag=
'World/Loot/AlertRange'}end end end function a.m()local aa=a.load'd'return
function(ab)local ac=aa.Window:Tab{Name='World',Icon='globe'}do local ad=ac:
Section{Name='Vehicle ESP',Icon='cube',Side=1}ad:Toggle{Name='Enabled',Default=
false,KeybindName='Vehicle ESP',Tooltip=
[[Draws information over every vehicle in range, cars and boats.]],Flag=
'Visuals/Vehicles/Enabled'}local ae=ad:Toggle{Name='Boxes',Default=false,Color=
Color3.fromRGB(180,140,255),Tooltip='A box that turns with the vehicle.',Flag=
'Visuals/Vehicles/Boxes'}ae:Settings():Segmented{Name='Box Style',Options={
'Full','Corners'},Default='Full',Tooltip='The whole box or its corners.',Flag=
'Visuals/Vehicles/BoxStyle'}ae:Settings():Toggle{Name='Fill',Default=true,
Tooltip='A see-through wash of the box color inside it.',Flag=
'Visuals/Vehicles/BoxFill'}ad:Toggle{Name='Names',Default=false,Color=Color3.
fromRGB(180,140,255),Tooltip="The vehicle's name, like Humvee or Speed Boat.",
Flag='Visuals/Vehicles/Names'}ad:Toggle{Name='Distance',Default=false,Tooltip=
'Studs from you, under the box.',Flag='Visuals/Vehicles/Distance'}ad:Toggle{Name
='Tracers',Default=false,Color=Color3.fromRGB(180,140,255),Tooltip=
'A line from the bottom of the screen to each vehicle.',Flag=
'Visuals/Vehicles/Tracers'}ad:Toggle{Name='Highlight',Default=false,Color=Color3
.fromRGB(180,140,255),Tooltip=
[[Colors the vehicle through walls. Only the nearest 25 are highlighted: the game draws no more at once.]]
,Flag='Visuals/Vehicles/Highlight'}ad:Slider{Name='Max Distance',Min=100,Max=
5000,Default=2000,Suffix=' studs',Tooltip=
'Vehicles farther than this are not drawn.',Flag='Visuals/Vehicles/MaxDistance'}
end do local ad=ac:Section{Name='World Objects',Icon='cube',Side=1}ad:Toggle{
Name='Deployables',Default=false,Color=Color3.fromRGB(255,140,90),Tooltip=
'Tents, traps, barricades and storage.',Flag='World/Deployables'}ad:Toggle{Name=
'Corpses',Default=false,Color=Color3.fromRGB(200,120,255),Tooltip=
'Marks bodies, within Max Distance on the Loot tab.',Flag='World/Corpses'}ad:
Toggle{Name='Reveal Map',Default=false,Tooltip=
[[Clears the fog on the map and shows every place name. Only does something on servers where the map has fog.]]
,Flag='World/RevealMap'}end do local ad=ac:Section{Name='Events',Icon='globe',
Side=1}ad:Toggle{Name='Event Markers',Default=false,Color=Color3.fromRGB(255,205
,80),Tooltip="Each event's name and distance, where it is.",Flag=
'World/Events/Markers'}ad:Toggle{Name='Event List',Default=false,Tooltip=
[[A panel of the events and how far off they are. Drag it while the menu is open.]]
,Flag='World/Events/List'}aa.EventCard=aa.Window:Card{Title='Events',Icon=
'globe',Rows=8,ValueWidth=64,Top=0.12,Empty='No events announced',Shown=function
()return aa.Flags['World/Events/List'].Value==true end}end do local ad=ac:
Section{Name='Lighting',Icon='globe',Side=2}ad:Toggle{Name='Fullbright',Default=
false,Color=Color3.fromRGB(178,178,178),Tooltip=
[[Lights everything, night included. The box beside it picks the colour of the light.]]
,Flag='World/Fullbright'}ad:Slider{Name='Strength',Min=0,Max=100,Default=100,
Suffix='%',Tooltip=
[[How far from the game's own light toward yours. Lower keeps some of the night.]]
,Flag='World/Fullbright/Strength'}ad:Toggle{Name='No Shadows',Default=false,
Tooltip='Turns off shadows everywhere.',Flag='World/NoShadows'}ad:Toggle{Name=
'Custom Time',Default=false,Tooltip=
'Lights the world as it would be at this hour.',Flag='World/CustomTime'}ad:
Slider{Name='Time of Day',Min=0,Max=24,Default=12,Decimals=1,Suffix='h',Tooltip=
'0 and 24 are midnight, 12 is noon.',Flag='World/TimeOfDay'}end do local ad=ac:
Section{Name='Sky and Fog',Icon='globe',Side=2}ad:Toggle{Name='No Fog',Default=
false,Tooltip='Clears the haze and distance fog.',Flag='World/NoFog'}ad:Toggle{
Name='Custom Fog',Default=false,Tooltip='Sets how thick the air is yourself.',
Flag='World/Fog/Custom',LockedWhen='World/NoFog',LockedReason=
'Turn off No Fog first'}ad:Slider{Name='Fog Thickness',Min=0,Max=100,Default=30,
Suffix='%',Tooltip='Higher hides things sooner.',Flag='World/Fog/Density',
LockedWhen='World/NoFog',LockedReason='Turn off No Fog first'}ad:Slider{Name=
'Haze',Min=0,Max=10,Default=1,Decimals=1,Tooltip='Glow along the horizon.',Flag=
'World/Fog/Haze',LockedWhen='World/NoFog',LockedReason='Turn off No Fog first'}
ad:Toggle{Name='Sky Tint',Default=false,Color=Color3.fromRGB(120,170,255),
Tooltip='Tints the sky and haze.',Flag='World/SkyColor',LockedWhen='World/NoFog'
,LockedReason='Needs fog: turn off No Fog first'}ad:Toggle{Name='No Clouds',
Default=false,Tooltip='Removes the clouds from the sky.',Flag='World/NoClouds'}
ad:Toggle{Name='Custom Clouds',Default=false,Color=Color3.fromRGB(255,255,255),
Tooltip='Sets the clouds yourself, in the colour beside it.',Flag=
'World/Clouds/Custom',LockedWhen='World/NoClouds',LockedReason=
'Turn off No Clouds first'}ad:Slider{Name='Cloud Cover',Min=0,Max=100,Default=50
,Suffix='%',Tooltip='How much of the sky they fill.',Flag='World/Clouds/Cover',
LockedWhen='World/NoClouds',LockedReason='Turn off No Clouds first'}ad:Slider{
Name='Cloud Thickness',Min=0,Max=100,Default=50,Suffix='%',Tooltip=
'How solid they look.',Flag='World/Clouds/Density',LockedWhen='World/NoClouds',
LockedReason='Turn off No Clouds first'}ad:Toggle{Name='No Sun or Moon',Default=
false,Tooltip='Hides the sun and the moon.',Flag='World/NoSunMoon'}end do local
ad=ac:Section{Name='Color',Icon='smile',Side=2}ad:Toggle{Name='Color Tint',
Default=false,Color=Color3.fromRGB(255,224,196),Tooltip=
'Washes the whole screen in the colour beside it.',Flag='World/ColorTint'}ad:
Slider{Name='Exposure',Min=-2,Max=2,Default=0,Decimals=2,Tooltip=
[[Brightens or darkens what the camera sees. 0 is the game's own.]],Flag=
'World/Exposure'}ad:Slider{Name='Brightness',Min=-0.5,Max=0.5,Default=0,Decimals
=2,Tooltip="Added to the game's own brightness.",Flag='World/Brightness'}ad:
Slider{Name='Contrast',Min=-1,Max=1,Default=0,Decimals=2,Tooltip=
[[Added to the game's own contrast. Higher makes people stand out.]],Flag=
'World/Contrast'}ad:Slider{Name='Saturation',Min=-1,Max=1,Default=0,Decimals=2,
Tooltip="Added to the game's own saturation. -1 is grey, 1 is vivid.",Flag=
'World/Saturation'}end end end function a.n()local aa=a.load'd'return function(
ab)local ac=aa.Window:Tab{Name='View',Icon='cube'}local ad={'SmoothPlastic',
'Plastic','Neon','ForceField','Glass','Metal','DiamondPlate','Foil','Ice',
'Marble','Granite','Slate','Pebble','Wood','Concrete','Brick'}do local ae=ac:
Section{Name='Camera',Icon='target',Side=1}ae:Toggle{Name='Field of View',
Default=false,Tooltip=
[[Replaces the game's FoV setting, aiming still zooms from it.]],Flag=
'World/FOV/Enabled'}ae:Slider{Name='FoV',Min=60,Max=120,Default=90,Suffix=
'\u{b0}',Tooltip='Your field of view when not aiming.',Flag='World/FOV/Amount'}
ae:Toggle{Name='Zoom',Default=false,KeybindMode='Hold',KeybindName='Zoom',
Tooltip=
[[Zooms the view in. Click the box beside it to give it a key: it zooms while you hold the key. Right click the box to make the key switch it on and off instead.]]
,Flag='World/Zoom/Enabled'}ae:Slider{Name='Zoom Level',Min=1.5,Max=10,Default=3,
Decimals=1,Suffix='x',Tooltip=
[[How much closer things look. 3x shows a third as much of the view.]],Flag=
'World/Zoom/Amount'}ae:Segmented{Name='Zoom Transition',Options={'Smooth',
'Instant'},Default='Smooth',Tooltip=
[[Smooth eases in and out over about half a second. Instant jumps straight there.]]
,Flag='World/Zoom/Transition'}ae:Toggle{Name='Third Person Lock',Default=false,
KeybindName='Third Person',Tooltip=
[[Keeps the camera out of first person, aiming included. Scopes still zoom in. The game still reports that you are out of first person, which Hardcore servers may notice.]]
,Flag='Misc/ThirdPerson'}end do local ae=ac:Section{Name='Removals',Icon=
'layout',Side=1}ae:Toggle{Name='No Camera Shake',Default=false,Tooltip=
[[Removes the flinch from nearby shots and the jump and landing bob.]],Flag=
'World/NoShake'}ae:Toggle{Name='No Flinch',Default=false,Tooltip=
[[Your view and arms no longer jolt from hits and nearby shots.]],Flag=
'Misc/Actions/NoFlinch'}ae:Toggle{Name='No Blur',Default=false,Tooltip=
'Removes the damage, menu and radial menu blur.',Flag='World/NoBlur'}ae:Toggle{
Name='No Bloom',Default=false,Tooltip='Removes the glow around bright lights.',
Flag='World/NoBloom'}ae:Toggle{Name='No Sun Rays',Default=false,Tooltip=
'Removes the rays from the sun.',Flag='World/NoSunRays'}ae:Toggle{Name=
'No Damage Flash',Default=false,Tooltip=
'Removes the washed out colour and blur when you are hit.',Flag=
'World/NoDamageFlash'}ae:Toggle{Name='No Water Blur',Default=false,Tooltip=
'Removes the blur and tint when your camera is under water.',Flag=
'World/NoWater'}end do local ae=ac:Section{Name='Free Cam',Icon='globe',Side=1}
ae:Toggle{Name='Free Cam',Default=false,KeybindName='Free Cam',Tooltip=
[[Fly the camera with W A S D, Space and Left Control while your character stays where it is. Shift is faster.]]
,Flag='Misc/FreeCam/Enabled'}ae:Slider{Name='Speed',Min=10,Max=200,Default=50,
Suffix='st/s',Flag='Misc/FreeCam/Speed'}ae:Slider{Name='Shift Multiplier',Min=
1.5,Max=20,Default=3,Decimals=1,Suffix='x',Flag='Misc/FreeCam/Boost'}ae:Slider{
Name='Smoothing',Min=0,Max=1,Default=0.3,Decimals=2,Flag=
'Misc/FreeCam/Smoothing'}end do local ae=ac:Section{Name='Character',Icon=
'smile',Side=2}ae:Toggle{Name='Recolor Body',Default=false,Color=Color3.fromRGB(
255,120,200),Tooltip=
[[Paints your character one color. A costume takes over from this.]],Flag=
'Cosmetics/Body/Enabled'}ae:Toggle{Name='Rainbow',Default=false,Tooltip=
'Cycles the color through the rainbow.',Flag='Cosmetics/Body/Rainbow'}ae:Toggle{
Name='Clothes And Hair',Default=true,Tooltip=
'Paints your clothes, gear and hair too, not only the skin.',Flag=
'Cosmetics/Body/Clothes'}ae:Dropdown{Name='Material',Options=ad,Default=
'SmoothPlastic',Multi=false,MaxRows=8,Tooltip=
'Neon glows, ForceField shimmers, Glass is see-through.',Flag=
'Cosmetics/Body/Material'}ae:Slider{Name='Transparency',Min=0,Max=0.95,Default=0
,Decimals=2,Tooltip='How see-through your body is.',Flag=
'Cosmetics/Body/Transparency'}end do local ae=ac:Section{Name='Costume',Icon=
'smile',Side=2}ae:Toggle{Name='Steve',Default=false,Tooltip=
[[Hides your body and puts a Steve model over it. Your hitbox and what other players see do not change.]]
,Flag='Cosmetics/Steve'}ae:Slider{Name='Size',Min=0.5,Max=2,Default=1,Decimals=2
,Suffix='x',Tooltip=
[[The model is fitted to your height first. This is on top of that.]],Flag=
'Cosmetics/Steve/Size'}ae:Slider{Name='Height',Min=-3,Max=3,Default=0,Decimals=1
,Suffix=' st',Tooltip='Moves the model up or down.',Flag=
'Cosmetics/Steve/Height'}end do local ae=ac:Section{Name='Weapon',Icon='target',
Side=2}ae:Toggle{Name='Recolor Weapon',Default=false,Color=Color3.fromRGB(80,200
,255),Tooltip='Paints the weapon you are holding, guns and melee alike.',Flag=
'Cosmetics/Gun/Enabled'}ae:Toggle{Name='Rainbow',Default=false,Tooltip=
'Cycles the color through the rainbow.',Flag='Cosmetics/Gun/Rainbow'}ae:Toggle{
Name='Plain Color',Default=true,Tooltip=
[[Takes the weapon's textures off while this is on, so the color is the only thing you see. With it off the color only tints the textures.]]
,Flag='Cosmetics/Gun/Plain'}ae:Dropdown{Name='Material',Options=ad,Default=
'Neon',Multi=false,MaxRows=8,Tooltip=
'Neon glows, ForceField shimmers, Glass is see-through.',Flag=
'Cosmetics/Gun/Material'}ae:Slider{Name='Transparency',Min=0,Max=0.95,Default=0,
Decimals=2,Tooltip='How see-through the weapon is.',Flag=
'Cosmetics/Gun/Transparency'}end end end function a.o()local aa=a.load'd'local
ab=a.load'h'return function(ac)local ad=aa.Window:Tab{Name='Effects',Icon=
'bullet'}local ae do local af=ad:Section{Name='Bullet Tracers',Icon='bullet',
Side=2}local ag=af:Toggle{Name='Enabled',Default=false,Color=Color3.fromRGB(255,
255,255),KeybindName='Bullet Tracers',Tooltip=
'A beam from your gun to where each bullet lands.',Flag='Combat/Tracers/Enabled'
}local ah=ag:Settings()ah:Segmented{Name='Origin',Options={'Gun','Camera'},
Default='Gun',Tooltip='Where the tracer starts.',Flag='Combat/Tracers/Origin'}ah
:Toggle{Name='Hit Only',Default=false,Tooltip='Only shots that hit someone.',
Flag='Combat/Tracers/HitOnly'}ah:Toggle{Name='Hit Color',Default=false,Color=
Color3.fromRGB(255,70,70),Tooltip='Hits use this color instead.',Flag=
'Combat/Tracers/HitColor'}local ai=af:Dropdown{Name='Style',Options={'Plasma',
'DNA','Chain','Arrow Stream','Hearts','Stars','Skulls','Frost','Matrix',
'Equalizer','Flame','Galaxy','Solid','Beam','Rainbow','Pulse','Lightning',
'Dashed','Comet','Helix','Arc','Rings'},Default='Beam',Multi=false,MaxRows=10,
Tooltip=
[[Plasma through Galaxy are pictures that scroll toward the target (Flame and Galaxy keep their own colors). Solid is a plain line seen through walls. Beam, Rainbow and Pulse are glowing beams, Lightning crackles, Helix and Arc bend, Dashed and Rings march, Comet flies.]]
,Flag='Combat/Tracers/Style'}local aj=function(aj,ak)return function()if ak then
return table.find(ak,aj.Value)~=nil end return aj.Value==true end end af:Toggle{
Name='Taper',Default=true,Tooltip='The beam gets thinner toward the gun.',Flag=
'Combat/Tracers/Taper',DependsOn=aj(ai,{'Beam'})}af:Slider{Name='Comet Speed',
Min=50,Max=1500,Default=500,Suffix=' st/s',Tooltip='How fast the comet flies.',
Flag='Combat/Tracers/Speed',DependsOn=aj(ai,{'Comet'})}af:Slider{Name=
'Motion Speed',Min=50,Max=1500,Default=500,Suffix=' st/s',Tooltip=
'How fast the pattern moves or spins.',Flag='Combat/Tracers/DashSpeed',DependsOn
=aj(ai,{'Plasma','DNA','Chain','Arrow Stream','Hearts','Stars','Skulls','Frost',
'Matrix','Equalizer','Flame','Galaxy','Dashed','Pulse','Helix','Rings'})}af:
Slider{Name='Thickness',Min=1,Max=5,Default=2,Suffix='px',Tooltip=
'How thick the tracer is.',Flag='Combat/Tracers/Thickness'}af:Slider{Name=
'Lifetime',Min=0.1,Max=5,Default=1.5,Decimals=1,Suffix='s',Tooltip=
'How long a tracer stays.',Flag='Combat/Tracers/Lifetime'}af:Slider{Name='Fade',
Min=0,Max=2,Default=0.5,Decimals=1,Suffix='s',Tooltip=
'How long it takes to fade out at the end.',Flag='Combat/Tracers/Fade'}af:Toggle
{Name='Impact Marker',Default=false,Tooltip=
'Marks the spot where the bullet landed.',Flag='Combat/Tracers/Impact'}af:Slider
{Name='Marker Size',Min=2,Max=20,Default=6,Suffix='px',Tooltip=
'Size of the impact mark.',Flag='Combat/Tracers/ImpactSize'}end do local af=ad:
Section{Name='Kill Feed Preview',Icon='target',Side=1}local ag af:PlayerList{
Name='Players',Actions={},Height=124,Empty='No one else is here',NoSave=true,
OnSelect=function(ah)if ah then ag:Set(ab.ShownName(ah))end end}ag=af:Textbox{
Name='Name',Placeholder='Player',Tooltip='The other player in the line.',Flag=
'Visuals/KillFeed/Name'}local ah=af:Textbox{Name='Distance',Placeholder='100',
Tooltip='In studs. Left blank or not a number, it is 100.',Flag=
'Visuals/KillFeed/Distance'}af:Segmented{Name='Line',Options={'You Killed',
'Killed You'},Default='You Killed',Tooltip=
'Whether you got them or they got you.',Flag='Visuals/KillFeed/Line'}af:Button{
Name='Show Kill',Callback=function()if ab.ShowFakeKill then ab.ShowFakeKill(ag.
Instance.Text,ah.Instance.Text)end end}end do local af=ad:Section{Name='Hits',
Icon='check',Side=2}af:Toggle{Name='Hit Notifications',Default=false,Tooltip=
[[Who you hit, the damage, their estimated health left and the distance.]],Flag=
'Combat/Visuals/HitNotify'}af:Toggle{Name='Rejected Shots',Default=true,Tooltip=
[[Tells you when a hit on a player got no answer from the server, so you know it did not count.]]
,Flag='Combat/Visuals/RejectNotify'}af:Toggle{Name='Shot Log',Default=false,
Tooltip=
[[A panel of your last hits and rejected shots. Drag it while the menu is open.]]
,Flag='Combat/Visuals/ShotLog'}aa.ShotFeed=aa.Window:Feed{Title='Shot Log',Icon=
'target',Empty='No shots yet',Shown=function()return aa.Flags[
'Combat/Visuals/ShotLog'].Value==true end}end do local af=ad:Section{Name=
'Hit Sounds',Icon='target',Side=2}af:Toggle{Name='Enabled',Default=false,
KeybindName='Hit Sounds',Tooltip=
[[A sound whenever one of your bullets hits a player or a zombie.]],Flag=
'Combat/HitSound/Enabled'}af:Toggle{Name='Instant',Default=true,Tooltip=
[[Plays the moment your bullet lands, as soon as the game's own hit sound would. Off waits for the server to confirm the hit, which is later by your ping, but a hit the server rejects stays silent.]]
,Flag='Combat/HitSound/Instant'}af:Toggle{Name='Replace Game Sound',Default=true
,Tooltip="Silences the game's own hit sound so only yours plays.",Flag=
'Combat/HitSound/Replace'}local ag={table.unpack(ab.HitSounds.Names)}table.
insert(ag,'Custom')local ah={'Same As Body',table.unpack(ag)}af:Dropdown{Name=
'Sound',Options=ag,Default='Neverlose',Multi=false,MaxRows=10,Tooltip=
[[The sound for a normal hit. Custom plays the asset id below.]],Flag=
'Combat/HitSound/Body'}af:Dropdown{Name='Head Sound',Options=ah,Default=
'Same As Body',Multi=false,MaxRows=10,Tooltip='A different sound for headshots.'
,Flag='Combat/HitSound/Head'}af:Dropdown{Name='Limb Sound',Options=ah,Default=
'Same As Body',Multi=false,MaxRows=10,Tooltip=
'A different sound for hits on arms and legs.',Flag='Combat/HitSound/Limb'}af:
Textbox{Name='Custom Asset',Placeholder='Roblox sound asset id',Default='',
Tooltip='Used by every slot set to Custom.',Flag='Combat/HitSound/Custom'}af:
Slider{Name='Volume',Min=0.1,Max=5,Default=1,Decimals=1,Tooltip=
'How loud it is.',Flag='Combat/HitSound/Volume'}af:Slider{Name='Pitch',Min=0.5,
Max=2,Default=1,Decimals=2,Suffix='x',Tooltip=
'Speeds the sound up or slows it down.',Flag='Combat/HitSound/Pitch'}af:Button{
Name='Preview',Tooltip='Plays the body sound once.',Callback=function()if ab.
HitSoundPreview then ab.HitSoundPreview'Body'end end}end do local af=ad:Section{
Name='Crosshair',Icon='target',Side=1}ae=af:Toggle{Name='Enabled',Default=false,
Color=Color3.fromRGB(255,255,255),KeybindName='Crosshair',Tooltip=
'Draws your own crosshair on the screen.',Flag='Visuals/Crosshair/Enabled'}local
ag=ae:Settings()ag:Segmented{Name='Position',Options={'Center','Mouse'},Default=
'Center',Tooltip='Screen centre or your mouse.',Flag=
'Visuals/Crosshair/Position'}ag:Toggle{Name='Hide Game Crosshair',Default=true,
Tooltip="Hides the game's own crosshair while yours is on.",Flag=
'Visuals/Crosshair/HideGame'}ag:Toggle{Name='Outline',Default=true,Tooltip=
'A dark border for any background.',Flag='Visuals/Crosshair/Outline'}ag:Toggle{
Name='Rainbow',Default=false,Tooltip='Cycles colors instead of the swatch.',Flag
='Visuals/Crosshair/Rainbow'}local ah=af:Segmented{Name='Style',Options={'Cross'
,'Star','Triangle','Circle'},Default='Cross',Tooltip=
'The shape of the crosshair.',Flag='Visuals/Crosshair/Style'}af:Slider{Name=
'Length',Min=2,Max=40,Default=8,Suffix='px',Tooltip='How long each line is.',
Flag='Visuals/Crosshair/Length'}af:Slider{Name='Gap',Min=0,Max=40,Default=4,
Suffix='px',Tooltip='Space between the centre and the lines.',Flag=
'Visuals/Crosshair/Gap'}af:Slider{Name='Thickness',Min=1,Max=6,Default=2,Suffix=
'px',Tooltip='How thick the lines are.',Flag='Visuals/Crosshair/Thickness'}af:
Toggle{Name='Center Dot',Default=true,Tooltip='A dot in the middle.',Flag=
'Visuals/Crosshair/Dot'}af:Toggle{Name='T Style',Default=false,Tooltip=
'Leaves out the top line.',Flag='Visuals/Crosshair/TStyle',DependsOn=ah,
DependsValue='Cross'}end do local af=ad:Section{Name='Crosshair Motion',Icon=
'reset',Side=1}local ag=af:Dropdown{Name='Rotation',Options={'Off','Constant',
'On Shoot','Swing'},Default='Off',Multi=false,Tooltip=
[[Spins all the time, while you shoot, or swings back and forth.]],Flag=
'Visuals/Crosshair/Rotation'}af:Slider{Name='Rotation Speed',Min=10,Max=720,
Default=120,Suffix='\u{b0}/s',Tooltip='How fast it turns.',Flag=
'Visuals/Crosshair/Speed',DependsOn=ag,DependsValue={'Constant','On Shoot',
'Swing'}}af:Toggle{Name='Pulse',Default=false,Tooltip=
'The gap breathes in and out.',Flag='Visuals/Crosshair/Pulse'}af:Divider{Text=
'Dynamic'}af:Toggle{Name='Follow Spread',Default=true,Tooltip=
"The gap grows with your gun's real spread.",Flag='Visuals/Crosshair/Spread'}af:
Toggle{Name='Kick When Firing',Default=true,Tooltip=
'Opens up for a moment while you shoot.',Flag='Visuals/Crosshair/Kick'}end do
local af=ad:Section{Name='Hit Marker',Icon='check',Side=1}af:Toggle{Name=
'Hit Marker',Default=true,Color=Color3.fromRGB(255,70,70),Tooltip=
'Four small marks fly out when a bullet hits someone.',Flag=
'Visuals/Crosshair/HitMarker'}af:Toggle{Name='Flash On Hit',Default=true,Tooltip
='The crosshair takes the hit color for a moment.',Flag=
'Visuals/Crosshair/Flash'}af:Slider{Name='Duration',Min=0.1,Max=1,Default=0.35,
Decimals=2,Suffix='s',Tooltip='How long the hit effects last.',Flag=
'Visuals/Crosshair/HitTime'}end end end function a.p()local aa=a.load'd'local ab
=a.load'h'local ac=aa.Window local ad='Skins/Choices'local ae='Skin Texture'
local af={List={},ById={},Packs={},Weapons={},ByName={},Bared={}}local ag=
function(ag)local ah task.spawn(function()ah=table.pack(pcall(ag))end)if ah and
ah[1]then return table.unpack(ah,2,ah.n)end return nil end local ah={}local ai={
Value={},ResetTo={Value={}}}function ai:Set(aj)self.Value=if type(aj)=='table'
then table.clone(aj)else{}for ak,al in ah do task.spawn(al)end end ac.Flags[ad]=
ai if ac.UnclaimedValues and ac.UnclaimedValues[ad]~=nil then ai:Set(ac.
UnclaimedValues[ad])ac.UnclaimedValues[ad]=nil end af.Slots={'Hat','Accessory',
'Vest','Backpack','Belt','Top','Bottom'}local aj='Skins/Outfit'local ak={}local
al={Value={},ResetTo={Value={}}}function al:Set(ao)self.Value=if type(ao)==
'table'then table.clone(ao)else{}for ap,aq in ak do task.spawn(aq)end end ac.
Flags[aj]=al if ac.UnclaimedValues and ac.UnclaimedValues[aj]~=nil then al:Set(
ac.UnclaimedValues[aj])ac.UnclaimedValues[aj]=nil end function af.Outfit()return
al.Value end function af.Wear(ao,ap)local aq=table.clone(al.Value)aq[ao]=ap al:
Set(aq)end function af.Undress()al:Set{}end function af.OnOutfit(ao)table.
insert(ak,ao)end local ao function af.Wearables()if ao then return ao end local
ap,aq=ag(function()return ab.Libraries.Resources:Find
'ReplicatedStorage.Assets.Items',ab.Configs.ItemData end)if not(ap and aq)then
return nil end local ar,as,at={},{},{}for au,av in af.Slots do ar[av]={}end for
au,av in aq do if av.HidesHair or av.HidesFaceDecal then at[au]={Hair=av.
HidesHair and true,Face=av.HidesFaceDecal and true}end local aw=av.EquipSlot
local ax=aw and ar[aw]if not ax or((aw=='Top'or aw=='Bottom')and not av.
Is3DClothing)then continue end local ay=av.RealName or av.DisplayName local az=(
ay and ap:FindFirstChild(ay))or ap:FindFirstChild(au)if az then local aA=av.
DisplayName or au if as[aA]then aA=`{aA} ({au})`end as[aA]=true table.insert(ax,
{Name=au,Model=ay,Label=aA,Template=az,Clothing=av.Is3DClothing==true})end end
for au,av in ar do table.sort(av,function(aw,ax)return aw.Label<ax.Label end)end
ar.Hides=at ao=ar return ao end function af.OnChanged(ap)table.insert(ah,ap)end
function af.Get(ap)return ai.Value[ap]end function af.Set(ap,aq)local ar=table.
clone(ai.Value)ar[ap]=aq ai:Set(ar)end function af.SetAll(ap)local aq={}if ap
then for ar,as in af.Weapons do aq[as.Name]=ap end end ai:Set(aq)end local ap=
function()local ap=game:GetService'ReplicatedStorage':FindFirstChild'ShopConfig'
if not ap then return end local aq={}for ar,as in{'Skins','ItemPacks','Products'
,'Passes'}do local at=ap:FindFirstChild(as)for au,av in if at then at:
GetDescendants()else{}do if not av:IsA'ModuleScript'or string.sub(av.Name,1,1)==
'.'then continue end local aw=ag(function()return require(av)end)if type(aw)~=
'table'then continue end local ax=aw.DisplayName or av.Name local ay=function(ay
)local az=af.ById[ay]if az then az.Packs[ax]=true aq[ax]=true end return az end
if type(aw.RollsSkins)=='table'then local az=0 for aA,aB in aw.RollsSkins do az
+=aB end for aA,aB in aw.RollsSkins do local aC=ay(aA)local aD=az>0 and aB/az if
aC and aD and(not aC.Chance or aD>aC.Chance)then aC.Chance=aD end end end for az
,aA in if type(aw.GivesSkins)=='table'then aw.GivesSkins else{}do ay(aA)end end
end table.clear(af.Packs)for ar in aq do table.insert(af.Packs,ar)end table.
sort(af.Packs)end function af.Rarity(aq)if not aq then return'No Drop Chance'
elseif aq>=0.25 then return'Common'elseif aq>=0.1 then return'Uncommon'elseif aq
>=0.03 then return'Rare'end return'Very Rare'end function af.Load()if#af.List>0
then return true end local aq,ar,as=ag(function()local aq=ab.Libraries.Resources
return aq:Find'ReplicatedStorage.WeaponSkins',aq:Find
'ReplicatedStorage.Assets.Items',ab.Configs.ItemData end)if not(aq and ar and as
)then return false end local at={}for au,av in aq:GetDescendants()do if av:IsA
'ModuleScript'then local aw=ag(function()return require(av)end)local ax=type(aw)
=='table'and type(aw.Patterns)=='table'and aw.Patterns['1']if ax and ax.Channel1
and ax.Channel2 then local ay={Id=av.Name,Name=aw.DisplayName or av.Name,Data=aw
,Color=Color3.new(ax.Channel1[2],ax.Channel1[3],ax.Channel1[4]),Packs={}}table.
insert(at,ay)af.ById[ay.Id]=ay end end end table.sort(at,function(au,av)return
au.Name<av.Name end)local au={}local av={}for aw,ax in as do local ay=ax.
CanTakeCosmeticSkins and ar:FindFirstChild(aw)if ay then local az=ax.DisplayName
or aw if av[az]then az=`{az} ({aw})`end av[az]=true local aA={Name=aw,Label=az,
Template=ay}table.insert(au,aA)af.ByName[aw]=aA end end table.sort(au,function(
aw,ax)return aw.Label<ax.Label end)ap()af.List,af.Weapons=at,au return#at>0 end
function af.Strip(aq)for ar,as in aq:GetDescendants()do if as:IsA'Texture'and as
.Name==ae then as:Destroy()elseif as:IsA'SpecialMesh'then local at=as:
GetAttribute'OriginalVertexColor'local au=as:GetAttribute'OriginalTextureId'if
at then as.VertexColor=at end if au then as.TextureId=au af.Bared[as]=nil end
end end end local aq=function(aq)return Color3.new(aq[2],aq[3],aq[4])end local
ar=function(ar,as,at,au,av)local aw=Instance.new'Texture'aw.Name=ae aw.Texture=
as aw.Color3=at aw.Transparency=ar.Transparency aw.ZIndex=au if av then aw.Face=
av end aw.Parent=ar return aw end function af.Paint(as,at)af.Strip(as)local au={
Textures={},Meshes={},Patterned=0}for av,aw in as:GetDescendants()do local ax=aw
:GetAttribute'SkinPattern'if ax then au.Patterned+=1 end if ax and not at.
Patterns[ax]then ax=aw:GetAttribute'BackupPattern'end local ay=ax and at.
Patterns[ax]if not ay then continue end local az,aA=ay.Channel1,ay.Channel2 if
aw:IsA'MeshPart'then for aB,aC in Enum.NormalId:GetEnumItems()do ar(aw,az[1],aq(
az),1,aC)ar(aw,aA[1],aq(aA),2,aC)end table.insert(au.Textures,aw:FindFirstChild(
ae))else local aB=aw:FindFirstChildOfClass'SpecialMesh'if aB then if not aB:
GetAttribute'OriginalVertexColor'then aB:SetAttribute('OriginalVertexColor',aB.
VertexColor)end if not aB:GetAttribute'OriginalTextureId'then aB:SetAttribute(
'OriginalTextureId',aB.TextureId)end local aC=aq(az)aB.VertexColor=Vector3.new(
aC.R,aC.G,aC.B)aB.TextureId=az[1]table.insert(au.Meshes,{Mesh=aB,TextureId=aB.
TextureId})local aD=aw:FindFirstChildOfClass'Texture'if aD then aD.Texture=aA[1]
aD.Color3=aq(aA)aD.Transparency=aw.Transparency table.insert(au.Textures,aD)else
table.insert(au.Textures,ar(aw,aA[1],aq(aA),1))end end end end au.Count=#as:
GetDescendants()return au end local as=function(as,at)local au=as:
GetDescendants()if#au~=at.Count then local av=0 for aw,ax in au do if ax:
GetAttribute'SkinPattern'then av+=1 end end if av~=at.Patterned then return true
end at.Count=#au end for av,aw in at.Textures do if not aw.Parent then return
true end end for av,aw in at.Meshes do if(af.Bared[aw.Mesh]or aw.Mesh.TextureId)
~=aw.TextureId then return true end end return false end local at={}local au=
function()return ag(function()local au=ab.Classes.Players.get()return au and au.
Character end)end function af.Held()local av=au()local aw=av and av.EquippedItem
return aw and aw.Name end local av=function(av,aw)local ax=av.EquippedItem if ax
and ax.Name==aw then return af.ById[ax.SkinId]end local ay=av.Inventory and av.
Inventory.Equipment for az,aA in{'Primary','Secondary'}do local aB=ay and ay[aA]
if aB and aB.Name==aw then return af.ById[aB.SkinId]end end return nil end
function af.Apply()if not next(ai.Value)and not next(at)then return end local aw
=au()local ax=aw and aw.Instance if not ax then return end for ay,az in{
'Equipped','Equipment'}do local aA=ax:FindFirstChild(az)for aB,aC in if aA then
aA:GetChildren()else{}do local aD=af.ById[ai.Value[aC.Name] ]local aE=at[aC]if
aD then if not aE or aE.Id~=aD.Id or as(aC,aE)then aE=af.Paint(aC,aD.Data)aE.Id=
aD.Id at[aC]=aE end elseif aE then af.Strip(aC)local aF=av(aw,aC.Name)if aF then
af.Paint(aC,aF.Data)end at[aC]=nil end end end for ay in at do if not ay.Parent
then at[ay]=nil end end end function af.Favorite(aw)return ag(function()return
ab.Libraries.Purchases:IsSkinFavorited(aw)end)==true end function af.Owned(aw)
return ag(function()return ab.Libraries.Purchases:HasSkin(aw)end)==true end
function af.PaintReal(aw,ax)if not af.Owned(ax)then return 0 end local ay=au()
local az=ay and ay.Inventory if not az then return 0 end local aA={}local aB=
function(aB)if aB and aB.Name==aw and aB.SkinId~=ax then table.insert(aA,aB)end
end for aC,aD in az.Equipment or{}do aB(aD)end for aC,aD in az.Containers or{}do
if aD.IsCarried then for aE,aF in aD.Occupants do aB(aF)end end end for aC,aD in
aA do task.spawn(function()az:Request('Paint',aD.Id,ax)end)end return#aA end
local aw=task.spawn(function()local aw while true do if#af.List==0 then if next(
ai.Value)then af.Load()end else local ax,ay=pcall(af.Apply)if not ax and ay~=aw
then aw=ay warn('[Citadelle] skins:',ay)end end task.wait(0.1)end end)aa.
OnCleanup(function()task.cancel(aw)for ax in at do pcall(af.Strip,ax)local ay=
au()local az=ay and av(ay,ax.Name)if az then pcall(af.Paint,ax,az.Data)end end
table.clear(at)end)return af end function a.q()local aa=a.load'd'local ab=a.load
'p'local ac=aa.Flags local ad={['Very Rare']=Color3.fromRGB(235,75,75),Rare=
Color3.fromRGB(170,85,240),Uncommon=Color3.fromRGB(75,140,255),Common=Color3.
fromRGB(150,165,185),['No Drop Chance']=Color3.fromRGB(230,185,60)}local ae=
function(ae)local af=ae*100 return if af>=10 then`{math.round(af)}%`else`{math.
round(af*10)/10}%`end local af=function(af,ag)return af.Name<ag.Name end local
ag=function(ag,ah,ai)if(ag.Chance==nil)~=(ah.Chance==nil)then return ag.Chance~=
nil end if ag.Chance~=ah.Chance then if ai then return ag.Chance<ah.Chance end
return ag.Chance>ah.Chance end return af(ag,ah)end local ah={['Rarest First']=
function(ah,ai)return ag(ah,ai,true)end,['Most Common First']=function(ah,ai)
return ag(ah,ai,false)end,['Name A to Z']=af,['Name Z to A']=function(ah,ai)
return af(ai,ah)end,Color=function(ah,ai)local aj,ak=ah.Color:ToHSV()local al,ao
=ai.Color:ToHSV()local ap,aq=ak<0.15,ao<0.15 if ap~=aq then return aq end if not
ap and aj~=al then return aj<al end return af(ah,ai)end,['Owned First']=function
(ah,ai)if ah.Owned~=ai.Owned then return ah.Owned end return af(ah,ai)end}return
function(ai)local aj=aa.Window:Tab{Name='Skins',Icon='cube',Wide=true}local ak=
aj:Section{Name='Weapon Skins',Icon='cube'}local al=ak:Row()local ao=al:Dropdown
{Name='Weapon',Options={},Multi=false,MaxRows=8,Tooltip=
'The gun the cards below are for.',Flag='Skins/Weapon'}local ap=al:Dropdown{Name
='Sort By',Options={'Rarest First','Most Common First','Name A to Z',
'Name Z to A','Color','Owned First'},Default='Rarest First',Multi=false,Flag=
'Skins/Sort'}local aq=ak:Row()local ar=aq:Dropdown{Name='Rarity',Options={'All',
'Very Rare','Rare','Uncommon','Common','No Drop Chance'},Default='All',Multi=
false,Tooltip=
[[By the skin's chance in its shop pack. No Drop Chance: not rolled by any pack.]]
,Flag='Skins/Rarity'}local as=aq:Dropdown{Name='Pack',Options={'All Packs'},
Default='All Packs',Multi=false,MaxRows=8,Flag='Skins/Pack'}local at=ak:Row()
local au=at:Dropdown{Name='Show',Options={'Everything','Owned','Not Owned',
'Favorites'},Default='Everything',Multi=false,Flag='Skins/Show'}local av=at:
Textbox{Name='Search',Placeholder='Search skins',NoSave=true}local aw local ax
local ay={}local az=function(az)local aA=ay[az.Name]if aA then return aA end aA=
az.Template:Clone()local aB=aA:FindFirstChild'AmmoAnimation'for aC,aD in if aB
then aB:GetDescendants()else{}do if aD:IsA'BasePart'then aD.Transparency=1 end
end if aA.PrimaryPart then aA.PrimaryPart.Transparency=1 end ay[az.Name]=aA
return aA end local aA=function(aA,aB)local aC,aD=aB:GetBoundingBox()local aE=if
aD.X<=aD.Z then aC.RightVector else aC.LookVector local aF,aG=math.max(aD.X,aD.Z
),math.min(aD.X,aD.Z)local aH=Instance.new'Camera'aH.FieldOfView=30 local aI=
math.tan(math.rad(aH.FieldOfView/2))local aJ=1.6 local aK=math.max(aF/2/(aI*aJ),
aD.Y/2/aI)*1.08+aG/2 aH.CFrame=CFrame.lookAt(aC.Position+aE*aK,aC.Position)aH.
Parent=aA aA.CurrentCamera=aH end local aB=function(aB,aC)return function(aD)
local aE=az(aB):Clone()if aC then ab.Paint(aE,aC.Data)end aD.Ambient=Color3.
fromRGB(200,200,200)aD.LightColor=Color3.fromRGB(255,255,255)aD.LightDirection=
Vector3.new(-1,-2,-1)aE.Parent=aD aA(aD,aE)end end local aC,aD=false,false local
aE=function()return aa.Window.Visible and aa.Window.CurrentTab==aj end local aF=
function()aC=not aE()if aC then return end local aF=ax and ab.ByName[ax]if not
aF then aw:SetItems{}return end local aG=string.lower(av.Value or'')local aH,aI,
aJ=au.Value,ar.Value,as.Value local aK={}for aL,aM in ab.List do local aN=ab.
Owned(aM.Id)if aG~=''and not string.find(string.lower(aM.Name),aG,1,true)then
continue end if aI~='All'and ab.Rarity(aM.Chance)~=aI then continue end if aJ~=
'All Packs'and not aM.Packs[aJ]then continue end if(aH=='Owned'and not aN)or(aH
=='Not Owned'and aN)then continue end if aH=='Favorites'and not ab.Favorite(aM.
Id)then continue end table.insert(aK,{Skin=aM,Name=aM.Name,Chance=aM.Chance,
Color=aM.Color,Owned=aN})end table.sort(aK,ah[ap.Value]or ah['Rarest First'])
local aL={}if aG==''then table.insert(aL,{Key=false,Name='Default',Draw=aB(aF,
nil)})end for aM,aN in aK do local aO=aN.Skin table.insert(aL,{Key=aO.Id,Name=aO
.Name,Color=ad[ab.Rarity(aO.Chance)],Tag=if aN.Owned then'OWNED'else nil,Note=aO
.Chance and ae(aO.Chance),Draw=aB(aF,aO)})end aw:SetItems(aL)aw:SetSelected(ab.
Get(ax)or false)end aw=ak:Gallery{Name='Skin Cards',Columns=4,CellHeight=78,
Height=246,Empty='Waiting for the game to load its skins',Callback=function(aG)
if not ax then return end ab.Set(ax,aG or nil)if aG and ac['Skins/Real'].Value
then ab.PaintReal(ax,aG)end end}local aG=aj:Section{Name='Character Skins',Icon=
'smile'}local aH=aG:Row()local aI=aH:Dropdown{Name='Slot',Options=table.clone(ab
.Slots),Default='Hat',Multi=false,MaxRows=8,Tooltip=
[[Where it is worn. Top and Bottom list the 3D pieces: plain shirts and trousers cannot be shown.]]
,Flag='Skins/Slot'}local aJ=aH:Textbox{Name='Search',Placeholder='Search items',
NoSave=true}local aK local aL local aM=function(aM)return function(aN)local aO=
aM:Clone()aN.Ambient=Color3.fromRGB(200,200,200)aN.LightColor=Color3.fromRGB(255
,255,255)aN.LightDirection=Vector3.new(-1,-2,1)aO.Parent=aN for aP,aQ in aO:
GetDescendants()do if aQ:IsA'BasePart'and aQ.Parent:IsA'Model'and aQ.Parent.
PrimaryPart==aQ then aQ.Transparency=1 end end local aP,aQ=aO:GetBoundingBox()
local aS=Instance.new'Camera'aS.FieldOfView=30 local aT=math.tan(math.rad(aS.
FieldOfView/2))local aU=math.max(aQ.X/2/(aT*1.6),aQ.Y/2/aT)*1.15+aQ.Z/2 aS.
CFrame=CFrame.lookAt(aP.Position+Vector3.new(0.35,0.15,-1).Unit*aU,aP.Position)
aS.Parent=aN aN.CurrentCamera=aS end end local aN=function()aD=aL~=nil and not
aE()if not aL or aD then return end local aN=string.lower(aJ.Value or'')local aO
={}if aN==''then table.insert(aO,{Key=false,Name='Your Own'})end for aP,aQ in aL
[aI.Value]or{}do if aN==''or string.find(string.lower(aQ.Label),aN,1,true)then
table.insert(aO,{Key=aQ.Name,Name=aQ.Label,Draw=aM(aQ.Template)})end end aK:
SetItems(aO)aK:SetSelected(ab.Outfit()[aI.Value]or false)end aK=aG:Gallery{Name=
'Outfit Cards',Columns=4,CellHeight=78,Height=246,Empty=
'Waiting for the game to load its items',Callback=function(aO)ab.Wear(aI.Value,
aO or nil)end}aG:Button{Name='Take Everything Off',Tooltip=
[[Back to what you really wear. Character skins only change what you see.]],
Callback=function()ab.Undress()end}aI:OnChanged(aN)aJ:OnChanged(aN)ab.OnOutfit(
function()aK:SetSelected(ab.Outfit()[aI.Value]or false)end)local aO=task.spawn(
function()repeat aL=ab.Wearables()if not aL then task.wait(1)end until aL aN()
end)local aP=aj:Section{Name='Options',Icon='gear'}aP:Toggle{Name=
'Follow Held Weapon',Default=true,Tooltip=
'Picks the gun you are holding in the list above.',Flag='Skins/Follow'}aP:Toggle
{Name='Real Skin When Owned',Default=true,Tooltip=
[[For skins marked OWNED the game is asked to paint your gun, so everyone sees it. Any other skin shows on your screen only.]]
,Flag='Skins/Real'}aP:Button{Name='Use This Skin On Every Gun',Callback=function
()local aQ=ax and ab.Get(ax)if not aQ then aa.Notify{Text='Pick a skin first.',
Icon='cube'}return end ab.SetAll(aQ)end}aP:Button{Name='Clear All Skins',Confirm
=true,Callback=function()ab.SetAll(nil)end}local aQ={}local aS=function(aS)if aS
==ax or not ab.ByName[aS]then return end ax=aS aF()end ao:OnChanged(function(aT)
if aQ[aT]then aS(aQ[aT])end end)for aT,aU in{av,ap,ar,as,au}do aU:OnChanged(aF)
end ab.OnChanged(function()if ax then aw:SetSelected(ab.Get(ax)or false)end end)
local aT=task.spawn(function()while not ab.Load()do task.wait(1)end local aT={}
for aU,aV in ab.Weapons do table.insert(aT,aV.Label)aQ[aV.Label]=aV.Name end ao:
SetOptions(aT)local aU=table.clone(ab.Packs)table.insert(aU,1,'All Packs')as:
SetOptions(aU)local aV local aW=aQ[ao.Value]or(ab.Weapons[1]and ab.Weapons[1].
Name)if aW then aS(aW)ao:Set(ab.ByName[aW].Label)end while true do local aX=ab.
Held()if ac['Skins/Follow'].Value and aX~=aV and ab.ByName[aX]then ao:Set(ab.
ByName[aX].Label)aS(aX)end aV=aX task.wait(0.25)end end)local aU=task.spawn(
function()while true do task.wait(0.1)if(aC or aD)and aE()then if aC then aF()
end if aD then aN()end end end end)aa.OnCleanup(function()task.cancel(aT)task.
cancel(aO)task.cancel(aU)end)end end function a.r()local aa=a.load'd'local ab=a.
load'h'return function(ac)local ad=aa.Window:Tab{Name='Movement',Icon='globe'}do
local ae=ad:Section{Name='Sprint and Aim',Icon='target',Side=1}ae:Toggle{Name=
'Always Sprint',Default=false,KeybindName='Always Sprint',Tooltip=
[[Sprints whenever you move, unless you are crouching or aiming.]],Warning=true,
Flag='Misc/Actions/AlwaysSprint'}ae:Toggle{Name='Shoot While Sprinting',Default=
false,Tooltip='Using a weapon no longer stops your sprint.',Warning=true,Flag=
'Misc/Actions/ShootSprint'}ae:Toggle{Name='Aim While Sprinting',Default=false,
Tooltip=
[[Aiming keeps sprint speed, if you were sprinting or hold the sprint key. The server may check the speed.]]
,Warning=true,Flag='Misc/Actions/AimSprint'}ae:Toggle{Name='Aim While Jumping',
Default=false,Tooltip=
[[Jumping and falling no longer take you out of aim. The server may notice aiming in the air.]]
,Warning=true,Flag='Misc/Actions/JumpAim'}ae:Toggle{Name='Instant Aim',Default=
false,Tooltip=
[[The gun and the view snap into aim. Applies to a weapon from the moment you hold it with this on.]]
,Flag='Misc/Actions/InstantAim'}end do local ae=ad:Section{Name='No Limits',Icon
='gear',Side=1}ae:Toggle{Name='No Stagger',Default=false,Tooltip=
'Being staggered no longer stops you.',Warning=true,Flag=
'Misc/Actions/NoStagger'}ae:Toggle{Name='No Fall Stun',Default=false,Tooltip=
[[No landing animation, so no stop after a long drop. Fall damage is unchanged.]]
,Warning=true,Flag='Misc/Actions/NoFallStun'}ae:Toggle{Name='Bunny Hop',Default=
false,KeybindName='Bunny Hop',Tooltip=
[[Hold jump to keep jumping, with no pause between jumps. The server may count them.]]
,Warning=true,Flag='Misc/Actions/BunnyHop'}ae:Toggle{Name='No Jump Cooldown',
Default=false,Tooltip=
[[No pause between jumps, also not the longer one in a fight. The server may count them.]]
,Warning=true,Flag='Misc/Actions/NoJumpCooldown'}ae:Toggle{Name='Inventory Move'
,Default=false,Tooltip=
[[Walk, sprint and jump with the inventory open. The server may notice movement while a menu is up.]]
,Warning=true,Flag='Misc/Actions/InventoryMove'}ae:Toggle{Name='Instant Vault',
Default=false,Tooltip='Vaults and ledge climbs finish much faster.',Warning=true
,Flag='Misc/Actions/InstantVault'}ae:Toggle{Name='Ladder And Seat Equip',Default
=false,Tooltip=
[[Keeps what you hold when you get on a ladder or into a vehicle, and lets you take out, use, aim and reload there. The server may refuse what you take out or reload there; a gun already in your hands is the safest.]]
,Warning=true,Flag='Misc/Actions/LadderEquip'}ae:Toggle{Name='Use While Falling'
,Default=false,Tooltip='Falling no longer cancels reloads and consumables.',Flag
='Misc/Actions/UseFalling'}ae:Toggle{Name='No Swim Limits',Default=false,Tooltip
=
[[Water is treated as ground: shoot, aim and use items in it. Others see you walk, and the server may refuse.]]
,Warning=true,Flag='Misc/Actions/NoSwim'}local af=ae:Toggle{Name='Walk On Water'
,Default=false,KeybindName='Walk On Water',Tooltip=
[[Puts a floor only you have on the water, so you walk, shoot and use items on it. The server has no floor there and may put you back: it then stops until you have been on land.]]
,Warning=true,Flag='Misc/WaterWalk/Enabled'}af:Settings():Slider{Name='Sink',Min
=0,Max=5,Default=0,Decimals=1,Suffix=' st',Tooltip=
[[How far under the surface you walk. 0 is on top. The server judges your height over the floor under the water, so sink more if it puts you back.]]
,Flag='Misc/WaterWalk/Sink'}end do local ae=ad:Section{Name='Fly',Icon='globe',
Side=2}ae:Toggle{Name='Fly',Default=false,KeybindName='Fly',Tooltip=
[[Move where you look. Jump goes up, Left Ctrl goes down, Shift is faster. Turning it off in the air sets you down slowly.]]
,Warning=true,Flag='Misc/Fly/Enabled'}ae:Toggle{Name='Safe Takeoff',Default=true
,Tooltip=
[[Taking off from the ground, vaults and holds your flight to Takeoff Speed until you have been 50 studs up, falling, for Takeoff Wait. Switched on in the air it is full speed at once. A fall of 2 seconds starts fly by itself. Off: no takeoff, which can get you put back, and that fall kills.]]
,Flag='Misc/Fly/SafeTakeoff'}ae:Slider{Name='Takeoff Speed',Min=16,Max=24,
Default=24,Suffix=' st/s',Tooltip='The fastest you can fly while taking off.',
Flag='Misc/Fly/TakeoffSpeed'}ae:Slider{Name='Takeoff Wait',Min=1,Max=20,Default=
3,Suffix=' s',Tooltip=
'How long you have to be up before the takeoff limit ends.',Flag=
'Misc/Fly/TakeoffWait'}ae:Slider{Name='Speed',Min=10,Max=2000,Default=16,Suffix=
' st/s',Flag='Misc/Fly/Speed'}ae:Slider{Name='Shift Multiplier',Min=1.5,Max=20,
Default=3,Decimals=1,Suffix='x',Flag='Misc/Fly/Boost'}ae:Toggle{Name='Spider',
Default=false,KeybindName='Spider',Tooltip=
'Hold forwards against a wall to climb it.',Warning=true,Flag=
'Misc/Spider/Enabled'}ae:Slider{Name='Climb Speed',Min=6,Max=30,Default=14,
Suffix='st/s',Flag='Misc/Spider/Speed'}end do local ae=ad:Section{Name=
'Spin Bot',Icon='reset',Side=2}ae:Toggle{Name='Spin Bot',Default=false,
KeybindName='Spin Bot',Tooltip=
[[Spins your character on the spot, and turns the look direction your client reports. Whether the server shows it to others is its call, and it may notice.]]
,Warning=true,Flag='Misc/Spin/Enabled'}ae:Slider{Name='Spin Speed',Min=60,Max=
3600,Default=720,Suffix=' deg/s',Tooltip=
'How fast it turns. 360 is one turn a second.',Flag='Misc/Spin/Speed'}end local
ae=aa.Window:Tab{Name='Teleport',Icon='reset'}do local af=ae:Section{Name=
'To Player',Icon='globe',Side=1}af:PlayerList{Name='Teleport Players',NoSave=
true,Actions={'Teleport'},Momentary={'Teleport'},Callback=function(ag)aa.Window:
Dialog{Title='Teleport',Text=
[[To get you there, this kills you first (it keeps trying until the fall counts), and you lose what you carry. Once you have respawned you are taken to where the player is. Respawn yourself if you are not on Instant Respawn.]]
,Confirm='Kill And Teleport',Cancel='Cancel',Callback=function(ah)if ah and ab.
Teleport then ab.Teleport.Visit(ag)end end}end}end do local af=ae:Section{Name=
'To Map Spot',Icon='globe',Side=1}af:Toggle{Name='Click Map Teleport',Default=
false,Tooltip=
[[Right click a spot or an event on the game's map (with this menu closed) to go there. It asks first, then kills you, and you lose what you carry. If your ping key is the right mouse button, hold Left Ctrl too.]]
,Warning=true,Flag='Misc/MapTeleport'}end do local af=ae:Section{Name=
'To Vehicle',Icon='globe',Side=2}local ag={}for ah,ai in(if ab.Teleport then ab.
Teleport.Vehicles()else{})do table.insert(ag,ai.Label)end local ah=af:Dropdown{
Name='Vehicle',Options=ag,Default=ag[1],Empty='No vehicles found',Multi=false,
NoSave=true,MaxRows=8,Tooltip=
[[Every vehicle in the world. The list refreshes while the menu is open.]]}ab.
VehicleDropdown=ah local ai=function()if not ab.Teleport then return nil end for
ai,aj in ab.Teleport.Vehicles()do if aj.Label==ah.Value then return aj.Model end
end aa.Notify('Pick a vehicle first.','info')return nil end af:Button{Name=
'Kill And Teleport To Vehicle',Tooltip=
[[Kills you first, then you spawn at the vehicle. A jump right after a spawn is the one the server does not fight. You lose what you carry.]]
,Callback=function()local aj=ai()if not aj then return end aa.Window:Dialog{
Title='Teleport To Vehicle',Text=
[[This kills you first (it keeps trying until the fall counts), and you lose what you carry. Once you have respawned you are taken to the vehicle.]]
,Confirm='Kill And Teleport',Cancel='Cancel',Callback=function(ak)if ak and ab.
Teleport then ab.Teleport.VisitVehicle(aj)end end}end}aa.OnCleanup(function()ab.
VehicleDropdown=nil end)end do local af=ae:Section{Name='Respawn',Icon='reset',
Side=2}local ag=af:Toggle{Name='Instant Respawn',Default=false,Description=
[[Replaces the death screen: you respawn as soon as you die, looking at your body until you are back. You do not see who killed you, and how soon you return is up to the server.]]
,Flag='Misc/FastRespawn'}ag:Settings():Slider{Name='Death Camera',Min=0.5,Max=5,
Default=0.5,Decimals=1,Suffix=' s',Tooltip=
[[How long you stay on your body before the respawn is asked for.]],Flag=
'Misc/FastRespawn/Delay'}af:Toggle{Name='Auto Fix Loading Screen',Default=true,
Description=
[[If the loading screen stays up after you spawn, clears it. With no character for a while it opens the Play menu.]]
,Flag='Misc/AutoFixLoading'}af:Button{Name='Fix Respawn Screen',Tooltip=
[[For when you are stuck on the loading screen after dying. Clears it, and if you have no character, opens the Play menu so you can spawn again.]]
,Callback=function()if ab.FixRespawn then ab.FixRespawn()end end}af:Toggle{Name=
'Respawn Teleport',Default=false,Tooltip=
[[After you die and respawn, moves you back to where you died. The server may refuse a jump that far.]]
,Warning=true,Flag='Misc/Respawn/Enabled'}af:Slider{Name='Fall Height',Min=100,
Max=1500,Default=300,Suffix=' st',Tooltip=
[[How high you are thrown. A smaller jump is less likely to be rubberbanded, a bigger fall hurts more.]]
,Flag='Misc/Kill/Height'}af:Slider{Name='Fall Speed',Min=100,Max=800,Default=400
,Suffix=' st/s',Tooltip=
[[How fast you are thrown down, and the least speed you keep until you land. Faster kills sooner and in fewer tries, a speed the server will not accept is rubberbanded.]]
,Flag='Misc/Kill/Speed'}af:Button{Name='Force Kill',Tooltip=
[[Throws you far up and lets you fall, trying again when the server puts you back. The game has no way to die on request.]]
,Callback=function()aa.Window:Dialog{Title='Force Kill',Text=
[[You will be thrown into the air and fall, again and again (up to 10 times) until it counts and you die. You lose what you carry. Get out of any vehicle first.]]
,Confirm='Kill Me',Cancel='Cancel',Callback=function(ah)if ah and ab.Teleport
then ab.Teleport.Kill()end end}end}end end end function a.s()local aa=a.load'd'
local ab=a.load'h'return function(ac)local ad=aa.Window:Tab{Name='Vehicle',Icon=
'wrench'}do local ae=ad:Section{Name='Vehicle Fly',Icon='globe',Side=1}ae:Toggle
{Name='Vehicle Fly',Default=false,KeybindName='Vehicle Fly',Tooltip=
[[W and S fly where you look, A and D sideways, Space up, Left Control down. The server may notice a flying vehicle.]]
,Warning=true,Flag='Misc/Vehicle/Fly/Enabled'}ae:Slider{Name='Fly Speed',Min=10,
Max=1000,Default=80,Suffix=' st/s',Tooltip='How fast the vehicle flies.',Flag=
'Misc/Vehicle/Fly/Speed'}ae:Slider{Name='Ramp Time',Min=0.1,Max=5,Default=1.5,
Decimals=1,Suffix=' s',Tooltip=
[[How long going from standing still to full speed takes, and the same to stop. Applies with Safe Flight off too. The server hurt the engine when the vehicle stopped dead from a very high speed, so a longer time is gentler.]]
,Flag='Misc/Vehicle/Fly/Ramp'}ae:Toggle{Name='Height Limit',Default=true,Tooltip
=
[[Keeps the vehicle from rising more than this far above the ground, and brings it back down if it is higher. In case the server cannot take a vehicle that high.]]
,Flag='Misc/Vehicle/Fly/Limit'}ae:Slider{Name='Max Height',Min=5,Max=300,Default
=20,Suffix=' st',Tooltip='How far above the ground the vehicle may go.',Flag=
'Misc/Vehicle/Fly/Height'}ae:Toggle{Name='Lower On Damage',Default=true,Tooltip=
[[When the vehicle is hurt while flying, lowers Max Height by a third (down to 5), at most every few seconds, and brings it down to that height. Keeps lowering until the hits stop.]]
,Flag='Misc/Vehicle/Fly/LowerOnHit'}ae:Toggle{Name='Safe Flight',Default=false,
Tooltip=
[[Stops in front of walls and the ground instead of hitting them, turns gently and lands softly when you turn fly off. Hard impacts and sudden stops are what wreck a vehicle.]]
,Flag='Misc/Vehicle/Fly/Safe'}ae:Toggle{Name='Suppress Vehicle Step',Default=
false,Tooltip=
[[Stops the game's own driving step while you fly. The game moves the wheels, steers and adds drag to your vehicle every frame. Off for the length of the flight, the wheels stand still and nothing drags on it. It is switched back on when you land or leave the seat.]]
,Flag='Misc/Vehicle/Fly/NoStep'}end do local ae=ad:Section{Name='Handling',Icon=
'gear',Side=2}ae:Slider{Name='Top Speed',Min=0.5,Max=5,Default=1,Decimals=1,
Suffix='x',Tooltip=
[[Multiplies the top speed, forwards and in reverse. The server may notice speeds the vehicle cannot reach.]]
,Warning=true,Flag='Misc/Vehicle/Speed'}ae:Slider{Name='Acceleration',Min=0.5,
Max=5,Default=1,Decimals=1,Suffix='x',Tooltip=
[[Motor strength: how fast it gets up to speed and climbs hills.]],Warning=true,
Flag='Misc/Vehicle/Torque'}ae:Slider{Name='Grip',Min=0.5,Max=3,Default=1,
Decimals=1,Suffix='x',Tooltip='Tyre friction. Higher slides less in turns.',
Warning=true,Flag='Misc/Vehicle/Grip'}ae:Toggle{Name='All Terrain',Default=false
,Tooltip='Sand, mud and grass drive like a road.',Warning=true,Flag=
'Misc/Vehicle/AllTerrain'}ae:Toggle{Name='Full Steering',Default=false,Tooltip=
'Keeps the full turning angle at high speed.',Warning=true,Flag=
'Misc/Vehicle/FullSteering'}end do local ae=ad:Section{Name='Driving Aids',Icon=
'reset',Side=2}ae:Toggle{Name='Keep Upright',Default=false,Tooltip=
'Turns the vehicle back onto its wheels when it tips over.',Warning=true,Flag=
'Misc/Vehicle/Upright'}ae:Toggle{Name='Always Drivable',Default=false,Tooltip=
[[Keeps the throttle working when the server says the vehicle can't drive, most likely no fuel or a broken engine. The server may notice.]]
,Warning=true,Flag='Misc/Vehicle/AlwaysDrivable'}ae:Toggle{Name=
'Ignore Tire Damage',Default=false,Tooltip=
[[Damaged wheels drive at full speed. Only the slowdown your own game applies is removed.]]
,Warning=true,Flag='Misc/Vehicle/NoTireDamage'}ae:Button{Name='Flip Upright',
Callback=function()if ab.Vehicle then ab.Vehicle.FlipUpright()end end}end end
end function a.t()local aa=a.load'd'local ab=a.load'h'return function(ac)local
ad=aa.Window:Tab{Name='Inventory',Icon='search'}do local ae=ad:Section{Name=
'Auto Loot',Icon='cube',Side=1}ae:Toggle{Name='Enabled',Default=false,
KeybindName='Auto Loot',Tooltip=
[[Takes what you are short of from the ground and from searched containers in the inventory's list. Turn on Auto Search and Instant Interact to have them searched for you. The server decides what you get.]]
,Flag='Misc/Loot/Enabled'}ae:Toggle{Name='Floor Loot',Default=true,Tooltip=
'Also takes what lies on the ground nearby.',Flag='Misc/Loot/Ground'}ae:Toggle{
Name='Upgrade Weapons',Default=true,Tooltip=
'Swaps a held gun for one that scores at least 10% higher.',Flag=
'Misc/Loot/Upgrade'}ae:Dropdown{Name='Rank By',Options={'Damage Per Second',
'Damage Per Shot','Muzzle Velocity'},Default='Damage Per Second',Flag=
'Misc/Loot/RankBy'}ae:Toggle{Name='Gear And Clothing',Default=true,Tooltip=
[[Fills empty clothing and bag slots, and takes perk gear you don't have.]],Flag
='Misc/Loot/Gear'}ae:Slider{Name='Magazines Per Gun',Min=0,Max=10,Default=3,Flag
='Misc/Loot/Mags'}ae:Slider{Name='Loose Rounds',Min=0,Max=500,Default=90,Flag=
'Misc/Loot/Rounds'}ae:Slider{Name='Medical Items',Min=0,Max=20,Default=3,Flag=
'Misc/Loot/Meds'}ae:Slider{Name='Food',Min=0,Max=10,Default=2,Flag=
'Misc/Loot/Food'}ae:Slider{Name='Drinks',Min=0,Max=10,Default=2,Flag=
'Misc/Loot/Drinks'}ae:Slider{Name='Spare Guns',Min=0,Max=5,Default=0,Tooltip=
'Extra guns to carry in your bags, to sell or hand out.',Flag=
'Misc/Loot/SpareGuns'}ae:Slider{Name='Grab Delay',Min=0.2,Max=3,Default=0.6,
Decimals=1,Suffix='s',Flag='Misc/Loot/Delay'}end do local ae=ad:Section{Name=
'Interact',Icon='key',Side=1}ae:Toggle{Name='Instant Interact',Default=false,
Tooltip=
[[No hold time on interaction prompts. Containers in the inventory's list start searching with a click, with no need to hold, and keep searching if you let go. The server times the search itself, so it can still take a moment.]]
,Flag='Misc/InstantUse'}ae:Toggle{Name='Auto Search',Default=false,Tooltip=
[[Starts searching each container in the inventory's list by itself while the inventory is open, one after another. Needs Instant Interact on.]]
,Flag='Misc/Interact/AutoSearch'}ae:Toggle{Name='Interact Through Walls',Default
=false,Tooltip='Prompts stay available behind walls.',Flag='Misc/Interact/Walls'
}ae:Toggle{Name='No Inventory Blur',Default=false,Tooltip=
'Keeps the world sharp behind the inventory.',Flag='Misc/Interact/NoBlur'}ae:
Button{Name='Organize Inventory',Callback=function()ab.Inventory.Organize()end}
ae:Button{Name='Drop Everything',Confirm='Drop all items?',Callback=function()ab
.Inventory.DumpAll()end}end do local ae=ad:Section{Name='Auto Consume',Icon=
'check',Side=2}local af=ae:Toggle{Name='Enabled',Default=false,KeybindName=
'Auto Consume',Tooltip=
'Eats, drinks and heals for you when a bar drops low enough.',Flag=
'Misc/Consume/Enabled'}af:Settings():Toggle{Name='Notify On Use',Default=true,
Tooltip='A notification each time something is used.',Flag='Misc/Consume/Notify'
}ae:Slider{Name='Drink Below',Min=5,Max=95,Default=40,Suffix='%',Tooltip=
'Drinks when hydration drops under this.',Flag='Misc/Consume/Drink'}ae:Slider{
Name='Eat Below',Min=5,Max=95,Default=40,Suffix='%',Tooltip=
'Eats when energy drops under this.',Flag='Misc/Consume/Eat'}ae:Slider{Name=
'Heal Below',Min=5,Max=95,Default=50,Suffix='%',Tooltip=
'Heals when health drops under this.',Flag='Misc/Consume/Heal'}ae:Toggle{Name=
'Use Medical Too',Default=false,Tooltip=
[[Heals with bandages and medical items, not only food and drink.]],Flag=
'Misc/Consume/Medical'}end end end function a.u()local aa=a.load'd'local ab=a.
load'h'return function(ac)local ad=aa.Window:Tab{Name='Utility',Icon='wrench'}do
local ae=ad:Section{Name='Alerts',Icon='gear',Side=1}ae:Toggle{Name=
'Shot At Warning',Default=false,Color=Color3.fromRGB(255,90,60),Tooltip=
[[An arrow and a notice when someone's shot passes close to your head. Squad mates and whitelisted players are left out.]]
,Flag='Misc/ShotWarning'}ae:Toggle{Name='Join Alerts',Default=false,Tooltip=
'A notification when someone joins or leaves.',Flag='Misc/JoinAlerts'}local af=
ae:Toggle{Name='Staff Alert',Default=true,Tooltip=
[[A notification when a moderator, administrator, developer or tester is in your server, with their rank.]]
,Flag='Misc/Staff/Alert',Callback=function(af)if af and ab.StaffCheck then ab.
StaffCheck()end end}local ag=af:Settings()ag:Toggle{Name='Leave Server',Default=
false,Tooltip='Leaves the game as soon as one is found. Testers count too.',Flag
='Misc/Staff/Leave'}ag:Toggle{Name='Unload On Detection',Default=false,Tooltip=
[[Unloads the script when one is found or already here. Testers count too.]],
Flag='Misc/Staff/Unload'}local ah=ae:Toggle{Name='Nearby Player Alert',Default=
true,Tooltip=
[[A notification when a player comes within range. Squad mates are left out.]],
Flag='Misc/NearbyPlayer'}ah:Settings():Slider{Name='Range',Min=20,Max=500,
Default=120,Suffix=' st',Tooltip='How close a player has to get.',Flag=
'Misc/NearbyPlayer/Range'}local ai=ae:Toggle{Name='Low Health Alert',Default=
true,Tooltip='A notification when your health drops under the set share.',Flag=
'Misc/LowHealth'}ai:Settings():Slider{Name='Threshold',Min=5,Max=80,Default=35,
Suffix='%',Tooltip='The share of full health.',Flag='Misc/LowHealth/Threshold'}
end do local ae=ad:Section{Name='Auto Ping',Icon='search',Side=1}ae:Toggle{Name=
'Enabled',Default=false,KeybindName='Auto Ping',Tooltip=
[[Pings silent aim's target for your squad when you can see them, with the ping type you last used.]]
,Flag='Combat/Ping/Enabled'}ae:Slider{Name='Max Distance',Min=50,Max=1000,
Default=300,Suffix='st',Flag='Combat/Ping/Distance'}ae:Slider{Name='Interval',
Min=1,Max=15,Default=4,Suffix='s',Flag='Combat/Ping/Interval'}end do local ae=ad
:Section{Name='Privacy',Icon='user',Side=1}local af=ae:Toggle{Name='Hide Name',
Default=false,Tooltip=
[[Swaps your name in the game's and Roblox's menus, chat and player list. Only on your screen: everyone else still sees the real one.]]
,Flag='Misc/Privacy'}af:Settings():Toggle{Name='Hide Avatar',Default=true,
Tooltip=
[[Blanks your profile picture in the menus too. Your character looks the same.]]
,Flag='Misc/Privacy/Avatar'}ae:Textbox{Name='Shown As',Placeholder='Player',
Default='Player',Tooltip='The name shown in place of yours.',Flag=
'Misc/Privacy/Name'}local ag=ae:Toggle{Name='Hide Other Names',Default=false,
Tooltip=
[[Everyone else shows as Player 1, Player 2 and so on, on your screen only. ESP and this menu too.]]
,Flag='Misc/Privacy/Others'}ag:Settings():Toggle{Name='Hide Their Avatars',
Default=true,Tooltip='Blanks their profile pictures in the menus too.',Flag=
'Misc/Privacy/Faces'}ae:Toggle{Name='Hide Server Name',Default=false,Tooltip=
[[Hides this server's name, ID and location on your screen, so a video or stream does not give it away.]]
,Flag='Misc/Privacy/Server'}ae:Toggle{Name='Invite Blocker',Default=false,
Tooltip=
[[Declines squad invites as they arrive: no invite card, no sound, and the squad list stays closed.]]
,Flag='Misc/InviteBlocker'}end do local ae=ad:Section{Name='Staff',Icon='user',
Side=1}ab.StaffList=ae:PlayerList{Name='Staff',Actions={},Search=false,Height=
124,Empty='No staff in the server',NoSave=true,Filter=function(af)return ab.
StaffRanks~=nil and ab.StaffRanks[af]~=nil end,TagColors={Contractor=Color3.
fromRGB(120,170,220),Tester=Color3.fromRGB(120,170,220),Moderator=Color3.
fromRGB(240,170,80),['Senior Moderator']=Color3.fromRGB(240,170,80),
Administrator=Color3.fromRGB(230,88,88),['Chief Administrator']=Color3.fromRGB(
230,88,88),Developer=Color3.fromRGB(230,88,88)}}end do local ae=ad:Section{Name=
'Spectate',Icon='user',Side=2}ae:PlayerList{Name='Players',Actions={'Spectate'},
Momentary={'Spectate'},Callback=function(af)if ab.SpectateTarget then ab.
SpectateTarget=af return end aa.Window:Dialog{Title='Spectate',Text=
[[Spectating loads the map around the other player while your own character stays where it is. This can cause lag, missing or late rendering and brief frame drops, especially when they are far away. Press Stop Spectating to bring your view back.]]
,Confirm='Continue',Cancel='Cancel',Callback=function(ag)if ag then ab.
SpectateTarget=af end end}end}ae:Segmented{Name='View',Options={'Third Person',
'First Person'},Default='Third Person',Tooltip=
'Watch from behind them or through their eyes.',Flag='Misc/Spectate/View'}ae:
Slider{Name='Distance',Min=4,Max=40,Default=12,Suffix='st',Tooltip=
'How far behind them the camera sits.',Flag='Misc/Spectate/Distance',DependsOn=
'Misc/Spectate/View',DependsValue='Third Person'}ae:Toggle{Name='Info Panel',
Default=true,Tooltip=
[[Everything the server sends about them, on screen while you watch. Their inventory is not asked for.]]
,Flag='Misc/Spectate/Info'}aa.SpectateCard=aa.Window:Card{Title='Spectating',
Icon='user',Width=260,Rows=48,LabelWidth=104,Top=0.08,Empty=
'Not spectating anyone',Shown=function()return aa.Flags['Misc/Spectate/Info'].
Value==true end}ae:Button{Name='Stop Spectating',Callback=function()ab.
SpectateTarget=nil end}end end end function a.v()local aa={Threads={},Drawings={
},Connections={}}local ab=a.load'd'function aa.NewThread(ac,...)local ad=task.
spawn(ac,...)table.insert(aa.Threads,ad)return ad end function aa.Drawing(ac,ad)
local ae=Drawing.new(ac)for af,ag in ad do ae[af]=ag end table.insert(aa.
Drawings,ae)return ae end function aa.Connection(ac)table.insert(aa.Connections,
ac)return ac end function aa.Cleanup()for ac,ad in aa.Threads do if coroutine.
status(ad)~='dead'then pcall(task.cancel,ad)end end for ac,ad in aa.Connections
do pcall(ad.Disconnect,ad)end for ac,ad in aa.Drawings do pcall(function()ad:
Remove()end)end table.clear(aa.Threads)table.clear(aa.Drawings)table.clear(aa.
Connections)end ab.OnCleanup(function()aa.Cleanup()end)return aa end function a.
w()local aa=game:GetService'Players'local ab=game:GetService'RunService'local ac
=game:GetService'GuiService'local ad=a.load'd'local ae=a.load'v'local af=a.load
'e'local ag=a.load'g'local ah=a.load'h'local ai=ad.Flags local aj=aa.LocalPlayer
local ak=Color3.new(0,0,0)local al=math.rad(80)local ao=9 local ap=
DrawingImmediate local aq=3 return function(ar)local as=ah.Libraries.Cameras
local at,au local av=function()local av=as:GetCamera'Character'if not av or as:
GetCurrent()~=av then return nil,nil end local aw=av.Step if aw~=au then au,at=
aw,nil for ax,ay in debug.getupvalues(aw)do if type(ay)=='table'and type(rawget(
ay,'Pitch'))=='number'and type(rawget(ay,'Yaw'))=='number'then at=ay break end
end if not at then warn
'[Citadelle] camera aim: could not find the camera angles'end end return av,at
end local aw=function()local aw=ah.Classes.Players.get()return aw and aw.
Character end local ax=function(ax)local ay=ax:FindFirstChildOfClass'Humanoid'
return ax.Parent~=nil and(not ay or ay.Health>0)end local ay={}local az=0.04
local aA local aB=function(aB)local aC=aB or false local aD=ay[aC]local aE=os.
clock()if aD and aE-aD.At<az then return aD.Target,aD.Part end local aF,aG=aA(aB
)if not aD then aD={}ay[aC]=aD end aD.At,aD.Target,aD.Part=aE,aF,aG return aF,aG
end function aA(aC)local aD=ai['Combat/Selection/Checks'].Value local aE=ai[
'Combat/Selection/Target'].Value local aF=ah.HitParts[ai['Combat/Silent/Part'].
Value]or ah.HitParts.Head local aG=workspace:FindFirstChild'Zombies'return af.
GetClosest{Radius=ai['Combat/Selection/Distance'].Value,Filters=af.BuildFilters(
ah.Checks,aD),FOV=aC or ai['Combat/Aim/FOV'].Value,Extra=if aD['Include Zombies'
]and aG then aG:GetChildren()else nil,Mode=if aE=='Near Crosshair'then'Mouse'
elseif aE=='Nearest'then'Player'else'Both',Score=ah.PriorityScore(aE),Parts=aF.
Parts,ClosestPart=aF.ClosestPart}end local aC=function(aC,aD)if not aC or not aD
or aD.Parent~=aC or not ax(aC)then return false end local aE=aa:
GetPlayerFromCharacter(aC)if aE and aE.Character~=aC then return false end local
aF=aj.Character and aj.Character:FindFirstChild'HumanoidRootPart'if not aF or(aD
.Position-aF.Position).Magnitude>ai['Combat/Selection/Distance'].Value then
return false end local aG,aH=workspace.CurrentCamera:WorldToViewportPoint(aD.
Position)if not aH then return false end for aI,aJ in af.BuildFilters(ah.Checks,
ai['Combat/Selection/Checks'].Value)do if not aJ(aE,aC,aD)then return false end
end return true end local aD=function(aD,aE,aF,aG)local aH=aG.Position local aI=
aD and aD.EquippedItem if not aI or aI.Type~='Firearm'or not aI.FireConfig then
return aH end local aJ=ai['Combat/Silent/Prediction'].Value local aK=ai[
'Combat/Silent/Drop'].Value if not aJ and not aK then return aH end local aL if
aE and aE.FirstPerson then aL=aE.Instance.CFrame.Position else local aM=aD.
Animator and aD.Animator.BodyParts and aD.Animator.BodyParts.Head if not aM then
return aH end aL=aM.CFrame*Vector3.new(0,0,0.45)end local aM=ah.Configs.Globals
local aN=ah.MuzzleSpeed(aI)local aO=ah.InstantHitActive and ah.InstantHitActive(
)local aP=if aJ and not aO then ah.GetLead(aF,aD.Instance)else nil local aQ=if
aK then Vector3.new(0,aM.ProjectileGravity,0)else Vector3.zero local aS,aT,aU=ag
.Solve(aL,aH,aP,aN,aQ)return aU or aH end local aE,aF ab:BindToRenderStep(
'Citadelle Aim',ao,function(aG)if not ai['Combat/Aim/Enabled'].Value then aE,aF=
nil,nil return end local aH=aw()local aI,aJ=av()if not aH or not aI or not aJ or
not aI.Enabled or ah.SpectateTarget or ac.MenuIsOpen then aE,aF=nil,nil return
end if not(ai['Combat/Aim/Sticky'].Value and aC(aE,aF))then aE,aF=aB()end if not
aE then return end local aK=aI.Instance.CFrame local aL=aD(aH,aI,aE,aF)-aK.
Position if aL.Magnitude<0.5 then return end aL=aL.Unit local aM=aK.LookVector
local aN=(math.atan2(-aL.X,-aL.Z)-math.atan2(-aM.X,-aM.Z)+math.pi)%(math.pi*2)-
math.pi local aO=math.asin(math.clamp(aL.Y,-1,1))-math.asin(math.clamp(aM.Y,-1,1
))local aP=math.clamp((1-ai['Combat/Aim/Smoothness'].Value/100)^2,0.005,1)local
aQ=1-(1-aP)^(math.max(aG,0)*60)aJ.Yaw+=aN*aQ aJ.Pitch=math.clamp(aJ.Pitch+aO*aQ,
-al,al)end)ad.OnCleanup(function()pcall(ab.UnbindFromRenderStep,ab,
'Citadelle Aim')end)local aG,aH local aI,aJ=false local aK=0 local aL=function(
aL)if aI then aI=false if aL and aL.Actions then task.spawn(pcall,aL.Actions.
UseItem,aL,'End')end end end local aM=function(aM)local aN=workspace.
CurrentCamera.CFrame local aO=ai['Combat/Selection/Distance'].Value local aP=ai[
'Combat/Selection/Checks'].Value local aQ=workspace:FindFirstChild'Characters'
local aT=aP['Include Zombies']and workspace:FindFirstChild'Zombies'or nil local
aU=RaycastParams.new()local aV={}if ai['Combat/Trigger/Visible'].Value then aU.
FilterType=Enum.RaycastFilterType.Exclude table.insert(aV,aM.Instance)table.
insert(aV,workspace:FindFirstChild'Effects')table.insert(aV,af.Vehicle)else aU.
FilterType=Enum.RaycastFilterType.Include table.insert(aV,aQ)table.insert(aV,aT)
end aU.FilterDescendantsInstances=aV local aW=workspace:Raycast(aN.Position,aN.
LookVector*aO,aU)if not aW then return nil end local aX=aW.Instance while aX and
aX.Parent~=aQ and(not aT or aX.Parent~=aT)do aX=aX.Parent end if not aX or aX==
aM.Instance or not aX:IsA'Model'or not ax(aX)then return nil end local aY=aa:
GetPlayerFromCharacter(aX)if aX.Parent==aQ and(not aY or aY==aj)then return nil
end if af.IsSpared(aY,aX)then return nil end local aZ=aW.Instance for a_,a0 in
ah.Checks do if aP[a_]and a_~='Visible Only'and not a0(aY,aX,aZ)then return nil
end end return aX end local aN=function()local aN=aw()local aO=aN and aN.
EquippedItem local aP,aQ=ai['Combat/Trigger/Enabled'].Value,ai[
'Combat/Auto/Enabled'].Value if not(aP or aQ)or not aN or not aN.Actions or not
aO or aO.Type~='Firearm'or aO.Reloading or ah.SpectateTarget or ac.MenuIsOpen
then aG,aH=nil,nil aL(aN)return end if aJ~=aO then aL(aN)aJ=aO end local aT=os.
clock()local aU=false if aP and aM(aN)then aG=aG or aT aU=aT-aG>=ai[
'Combat/Trigger/Delay'].Value/1000 else aG=nil end if aQ and(not ai[
'Combat/Auto/NeedsAim'].Value or ai['Combat/Silent/Enabled'].Value or ai[
'Combat/Aim/Enabled'].Value)and aB(ai['Combat/Auto/FOV'].Value)then aH=aH or aT
aU=aU or aT-aH>=ai['Combat/Auto/Delay'].Value/1000 else aH=nil end if not aU
then if not aG and not aH then aL(aN)end return end if aI then if aO.FireMode~=
'Automatic'then aL(aN)elseif not aN.UsingItem or not aN.UseItemInput then aL(aN)
aK=os.clock()+0.15 end return end if aN.UseItemInput or os.clock()<aK or
workspace:GetServerTimeNow()<(aO.NextShotValid or 0)then return end aI=true task
.spawn(pcall,aN.Actions.UseItem,aN,'Begin')end ad.OnCleanup(function()aL(aw())
end)local aO,aP={},0 local aQ=function(aQ,aT,aU,aV,aW,aX,aY,aZ,a_,a0)aP+=1 local
a1=aO[aP]if not a1 then a1={}aO[aP]=a1 end a1[1],a1[2],a1[3],a1[4],a1[5]=aQ,aT,
aU,aV,aW a1[6],a1[7],a1[8],a1[9],a1[10]=aX,aY,aZ,a_,a0 end local aT={Circle=6,
FilledCircle=5,Rectangle=6,OutlinedText=9}if ap then local aU=ap.GetPaint(aq):
Connect(function()for aU=1,aP do local aV=aO[aU]local aW=aV[1]ap[aW](table.
unpack(aV,2,aT[aW]+1))end end)ad.OnCleanup(function()aP=0 pcall(function()aU:
Disconnect()end)end)else warn
[[[Citadelle] aim: this executor has no DrawingImmediate, the target indicators will not show]]
end local aU=function(aU,aV,aW,aX)local aY={}local aZ=ah.HitboxRealSizes if aZ
and next(aZ)then for a_,a0 in ah.HitParts.Closest.Parts do local a1=aV:
FindFirstChild(a0)if a1 then table.insert(aY,{a1.CFrame,(aZ[a1]or a1.Size)/2})
end end else local a_,a0=aV:GetBoundingBox()table.insert(aY,{a_,a0/2})end local
a_,a0,a1,a2=math.huge,math.huge,-math.huge,-math.huge for a3,a4 in aY do for a5=
-1,1,2 do for a6=-1,1,2 do for a7=-1,1,2 do local a8=aU:WorldToViewportPoint(a4[
1]*(a4[2]*Vector3.new(a5,a6,a7)))if a8.Z<=0 then return end a_,a0=math.min(a_,a8
.X),math.min(a0,a8.Y)a1,a2=math.max(a1,a8.X),math.max(a2,a8.Y)end end end end
local a3,a4=Vector2.new(a_,a0),Vector2.new(a1-a_,a2-a0)aQ('Rectangle',a3,a4,ak,
aX*0.8,0,3)aQ('Rectangle',a3,a4,aW,aX,0,1)end ae.Connection(ab.RenderStepped:
Connect(function()aN()end))ab:BindToRenderStep('Citadelle Aim Draw',Enum.
RenderPriority.Last.Value,function()aP=0 local aV=ai['Combat/Aim/Highlight']
local aW=ai['Combat/Aim/PredictionPoint']if not aV.Value and not aW.Value then
return end local aX=aw()local aY=av()local aZ=workspace.CurrentCamera if not aX
or not aZ or ah.SpectateTarget then return end local a_,a0=aE,aF if not a_ or
not a0 or a0.Parent~=a_ then a_,a0=aB()end if not a_ or not a0 then return end
if aV.Value then aU(aZ,a_,aV.Color.Value,1-aV.Color.Alpha)end if aW.Value then
local a1=aZ:WorldToViewportPoint(aD(aX,aY,a_,a0))if a1.Z>0 then local a2=Vector2
.new(a1.X,a1.Y)local a3=1-aW.Color.Alpha aQ('FilledCircle',a2,3,aW.Color.Value,
a3,12)aQ('Circle',a2,4,ak,a3*0.8,12,1)end end end)ad.OnCleanup(function()pcall(
ab.UnbindFromRenderStep,ab,'Citadelle Aim Draw')end)do local aV,aW pcall(
function()aV,aW=ah.Classes.Animators,ah.Configs.ItemData end)local aX={'Sight',
'Barrel','Underbarrel'}local aY={'Hat','Accessory','Vest','Backpack','Belt',
'Top','Bottom'}local aZ=1.5 local a_,a0=0 local a1=function(a1)local a2=aW and
aW[a1]return if type(a2)=='table'and a2.DisplayName then a2.DisplayName else a1
end local a2=function()if ai['Combat/Rage/Enabled'].Value and ah.Rage then
return(ah.Rage.Select())end if aE and aE.Parent then return aE end return(ah.
GetTarget())end local a3=function(a3,a4)local a5,a6=pcall(function()return aV.
find(a3)end)local a7=a5 and a6 and a6.States and a6.States.EquippedItem local a8
=type(a7)=='table'and a7.ItemName or nil if not a8 or a8==''then local a9=a3:
FindFirstChild'Equipped'local b=a9 and a9:FindFirstChildWhichIsA'Model'a8=b and
b.Name end table.insert(a4,{'Holding',if a8 then a1(a8)else'Nothing'})local a9=
a8 and type(a7)=='table'and a7.Attachments if type(a9)=='table'then for b,ba in
aX do local bb=a9[ba]if type(bb)=='string'and bb~=''then table.insert(a4,{ba,a1(
bb)})end end end end local a4=function(a4,a5)local a6=a4:FindFirstChild
'Equipment'if not a6 then return end local a7={}for a8,a9 in a6:GetChildren()do
local b=a9:GetAttribute'EquipSlot'if type(b)=='string'then table.insert(a7,{b,
a1(a9:GetAttribute'ItemName'or a9.Name),table.find(aY,b)or#aY+1})end end table.
sort(a7,function(a8,a9)if a8[3]~=a9[3]then return a8[3]<a9[3]end return a8[1]<a9
[1]end)for a8,a9 in a7 do table.insert(a5,{a9[1],a9[2]})end end local a5=
function(a5)local a6=a5:FindFirstChild'HumanoidRootPart'local a7=aj.Character
and aj.Character:FindFirstChild'HumanoidRootPart'local a8=if a6 and a7 then`{
math.round((a6.Position-a7.Position).Magnitude)} st`else'?'local a9=aa:
GetPlayerFromCharacter(a5)if not a9 then return{Name=a5.Name,Sub='Zombie',Rows={
{'Distance',a8}}}end local b={{'Distance',a8}}local ba=ah.EstimateHealth and ah.
EstimateHealth(a9)if ba and ba<1 then table.insert(b,{'Health',`about {math.
round(ba*100)}%`})end a3(a5,b)a4(a5,b)local bb=af.IsPreferred(a9)return{UserId=
a9.UserId,Name=a9.DisplayName,Sub='@'..a9.Name,Tag=if bb then'Target'else nil,
TagColor=if bb then Color3.fromRGB(230,88,88)else nil,Rows=b}end ae.NewThread(
function()while true do task.wait(0.15)if not ai['Combat/Card/Enabled'].Value or
not ad.TargetCard then a0=nil continue end local a6,a7=pcall(function()local a6=
os.clock()local a7=a2()if a7 then a0,a_=a7,a6 elseif a0 and(a6-a_>aZ or not a0.
Parent)then a0=nil end ad.TargetCard:Set(if a0 then a5(a0)else nil)end)if not a6
then warn('[Citadelle] target card: '..tostring(a7))task.wait(5)end end end)end
end end function a.x()local aa=game:GetService'RunService'local ab=game:
GetService'UserInputService'local ac=a.load'd'local ad=a.load'v'local ae=a.load
'h'local af=a.load'e'local ag=ac.Flags return function(ah)local ai=function(ai,
aj,ak,al)if aj[ak]~=al then aj[ak]=al ai[ak]=al end end do local aj=0 local ak=
function()local ak=os.clock()if ak-aj<ag['Combat/Ping/Interval'].Value then
return end local al=ae.Classes.Players.get()local ao=al and al.Character if not
ao or ao.Destroyed then return end local ap,aq=ae.GetTarget()local ar=workspace:
FindFirstChild'Zombies'if not aq or not aq.Parent or(ar and aq:IsDescendantOf(ar
))then return end local as=aq:FindFirstAncestorOfClass'Model'local at=as and as:
FindFirstChild'HumanoidRootPart'if not at or(at.Position-ao.RootPart.Position).
Magnitude>ag['Combat/Ping/Distance'].Value then return end if not af.IsVisible(
ap,as,aq)then return end local au=ao.LastPingIndex or ao.DefaultPingIndex if not
au then return end aj=ak local av=ae.Libraries.Network pcall(av.Send,av,
'Set World Ping',au,at.Position)end ad.NewThread(function()while true do task.
wait(0.2)if ag['Combat/Ping/Enabled'].Value then local al,ao=pcall(ak)if not al
then warn('[Citadelle] auto ping: '..tostring(ao))task.wait(5)end end end end)
end do local aj=ad.Drawing('Line',{Visible=false,Thickness=1,Color=ag[
'Combat/Silent/Line/Visible'].Color.Value,Transparency=1-ag[
'Combat/Silent/Line/Visible'].Color.Alpha})local ak={Visible=false}ad.
Connection(aa.RenderStepped:Connect(function()local al=ag[
'Combat/Silent/Line/Visible']local ao,ap if al.Value and ag[
'Combat/Silent/Enabled'].Value then ao,ap=ae.GetTarget()end if not ap then ai(aj
,ak,'Visible',false)return end local aq=workspace.CurrentCamera local ar=aq.
ViewportSize local as=ag['Combat/Silent/Line/Origin'].Value local at=if as==
'Mouse'then ab:GetMouseLocation()elseif as=='Center'then ar/2 else Vector2.new(
ar.X/2,ar.Y)local au,av=aq:WorldToViewportPoint(ap.Position)aj.From=at aj.To=
Vector2.new(au.X,au.Y)ai(aj,ak,'Color',al.Color.Value)ai(aj,ak,'Transparency',1-
al.Color.Alpha)ai(aj,ak,'Visible',av)end))end do local aj=(ad.Drawing('Circle',{
Visible=ag['Combat/Silent/FOV/Visible'].Value and ag['Combat/Silent/FOV/Enabled'
].Value,Radius=ag['Combat/Silent/FOV/Radius'].Value,Thickness=1,NumSides=64,
Color=ag['Combat/Silent/FOV/Visible'].Color.Value,Transparency=1-ag[
'Combat/Silent/FOV/Visible'].Color.Alpha,Filled=false}))local ak={}ad.
Connection(aa.RenderStepped:Connect(function()local al=ag[
'Combat/Silent/FOV/Visible'].Value and ag['Combat/Silent/FOV/Enabled'].Value ai(
aj,ak,'Visible',al)if not al then return end aj.Position=ab:GetMouseLocation()
ai(aj,ak,'Radius',ag['Combat/Silent/FOV/Radius'].Value)ai(aj,ak,'Color',ag[
'Combat/Silent/FOV/Visible'].Color.Value)ai(aj,ak,'Transparency',1-ag[
'Combat/Silent/FOV/Visible'].Color.Alpha)end))end end end function a.y()local aa
=game:GetService'RunService'local ab=a.load'd'local ac=a.load'v'local ad=a.load
'e'local ae=a.load'g'local af=a.load'f'local ag=a.load'h'local ah=ab.Flags local
ai='Citadelle Throw Aim'local aj=function()local aj=ag.Classes.Players.get()
return aj and aj.Character end local ak=function()local ak=ah[
'Combat/Selection/Checks'].Value local al=ah['Combat/Selection/Target'].Value
local ao=workspace:FindFirstChild'Zombies'return ad.GetClosest{Radius=ah[
'Combat/Grenades/Range'].Value,Filters=ad.BuildFilters(ag.Checks,ak),FOV=ah[
'Combat/Silent/FOV/Enabled'].Value and ah['Combat/Silent/FOV/Radius'].Value or
nil,Extra=if ak['Include Zombies']and ao then ao:GetChildren()else nil,Mode=if
al=='Near Crosshair'then'Mouse'elseif al=='Nearest'then'Player'else'Both',Score=
ag.PriorityScore(al),Parts={'HumanoidRootPart'}}end local al=function(al)local
ao=RaycastParams.new()ao.FilterType=Enum.RaycastFilterType.Exclude ao.
FilterDescendantsInstances={workspace:FindFirstChild'Characters',workspace:
FindFirstChild'Zombies',workspace:FindFirstChild'Effects',workspace:
FindFirstChild'Corpses'}local ap=workspace:Raycast(al.Position,Vector3.new(0,-15
,0),ao)local aq=ag.Libraries.Throwables.Radius or 0.3 return if ap then ap.
Position+Vector3.new(0,aq,0)else al.Position-Vector3.new(0,3,0)end local ao=
function(ao,ap)local aq=ag.Libraries.Throwables local ar=ao.RootPart local as,at
=ak()if not ar or not as or not at or type(ap.Speed)~='number'then return nil
end local au=ao.Instance and ao.Instance:FindFirstChild'Head'local av=aq:
GetThrowOrigin(if au then au.Position else ar.Position+Vector3.new(0,1.5,0),ar.
CFrame)local aw=af.GetVelocity(as)local ax=Vector3.new(aw.X,0,aw.Z)local ay=
function(ay)return ax*ay end local az=al(at)local aA=Vector3.new(0,-workspace.
Gravity/2,0)local aB,aC=ae.Solve(av,az,ay,ap.Speed,aA,6)if not aB then return
nil end local aD=aB local aE=math.rad(ap.UpwardAngle or 0)local aF=aB:Cross(
Vector3.yAxis)if aE~=0 and aF.Magnitude>0.01 then aD=CFrame.fromAxisAngle(aF.
Unit,-aE):VectorToWorldSpace(aB)end local aG,aH=aq:PredictImpact(av,aq:
GetLaunchVelocity(aD,ap),aq:BuildParams(),6,3.333333333333333E-2)local aI=az+ay(
aC or 0)if not aH or(aH-aI).Magnitude>ah['Combat/Grenades/Tolerance'].Value then
return nil end return aD end return function(ap)local aq local ar=0 local as aa:
BindToRenderStep(ai,Enum.RenderPriority.First.Value,function()if as then local
at=workspace.CurrentCamera if at then at.CFrame=as end as=nil end end)ab.
OnCleanup(function()pcall(aa.UnbindFromRenderStep,aa,ai)if as and workspace.
CurrentCamera then workspace.CurrentCamera.CFrame=as as=nil end end)ac.
Connection(aa.Stepped:Connect(function()if as or not ah[
'Combat/Grenades/ThrowAim'].Value then return end if ag.RealView or ag.
SpectateTarget or ag.FreeCamActive then return end local at=aj()local au=at and
at.EquippedItem if au and au.Type=='Explosive'and au.ThrowConfig then aq=au end
if not at or not aq or aq.Destroyed then aq=nil return end if aq.Holding then ar
=os.clock()elseif os.clock()-ar>ah['Combat/Grenades/HoldTail'].Value then return
end local av,aw=pcall(ao,at,aq.ThrowConfig)local ax=workspace.CurrentCamera if
av and aw and ax then as=ax.CFrame ax.CFrame=CFrame.lookAt(as.Position,as.
Position+aw)end end))end end function a.z()game:GetService'Players'local aa=game
:GetService'RunService'local ab=game:GetService'UserInputService'local ac=game:
GetService'GuiService'local ad=a.load'd'local ae=a.load'v'local af=a.load'h'
local ag=ad.Flags local ah={'Semiautomatic','Burst','Automatic'}local ai=1.5
local aj=0.15 local ak=function()local ak=af.Classes.Players.get()local al=ak
and ak.Character local ao=al and al.EquippedItem if ao and ao.Type=='Firearm'
then return al,ao end return al,nil end return function(al)local ao=
setmetatable({},{__mode='k'})local ap=function(ap,aq)ap.FireModes=aq.Modes local
ar=aq.Modes if ar and ar[1]and not table.find(ar,ap.FireMode)then ap.FireMode=ar
[1]pcall(function()af.Libraries.Network:Send('Change Firemode',ap.Id,ap.FireMode
)end)end end ae.Connection(aa.Heartbeat:Connect(function()if not ag[
'Combat/Guns/AllFireModes'].Value and next(ao)==nil then return end local aq,ar=
ak()if not ar then return end if ag['Combat/Guns/AllFireModes'].Value then if
not ao[ar]then ao[ar]={Modes=ar.FireModes}ar.FireModes=table.clone(ah)end elseif
ao[ar]then ap(ar,ao[ar])ao[ar]=nil end end))local aq=function(aq)local ar=aq.
Attachments and aq.Attachments.Ammo if ar then return(ar.WorkingAmount or 0)<=0
end if aq.FireConfig and aq.FireConfig.InternalMag then return(aq.WorkingAmount
or 0)<=0 end return false end local ar=0 local as,at=0 local au local av local
aw local ax,ay=false ae.Connection(aa.Heartbeat:Connect(function()local az,aA=
ak()local aB=aA~=nil and not aq(aA)local aC=aA~=nil and aA==ay and ax and not aB
ay,ax=aA,aB if aC and ag['Combat/Guns/AutoSwitch'].Value and not aA.Reloading
and aw then local aD=aw(az,aA)if aD then ar=os.clock()+aj task.spawn(pcall,az.
Equip,az,aD)return end end if os.clock()<ar or not(ag['Combat/Guns/AutoReload'].
Value or(ag['Combat/Rage/Enabled'].Value and ag['Combat/Rage/Reload'].Value))
then return end if not(aA and not aA.Reloading and aA.OnReload and aq(aA))then
av=nil if aA and not aq(aA)then as,au=0,nil end return end local aD=os.clock()
local aE=aA.Attachments and aA.Attachments.Ammo if au and au.Item==aA and au.
Magazine==aE and aD-au.At<2 then return end if aA.FireConfig and aA.FireConfig.
InternalMag and(aA.Amount or 0)>(aA.WorkingAmount or 0)then av=av or aD if aD-av
<1 then return end end av=nil if aA~=at then as,at=0,aA end local aF,aG=pcall(aA
.OnReload,aA,az)if aF and aG then as,au=0,{Item=aA,Magazine=aE,At=aD}ar=aD+aj
else as+=1 ar=aD+math.min(ai*2^(as-1),30)end end))local az={'WobblePos',
'WobbleRot','RotationVelocity','MoveVelocity','StanceBounce'}local aA local aB=
function()return Vector3.zero end local aC={}local aD=function()for aD,aE in aC
do rawset(aD,'GetPosition',aE)end table.clear(aC)aA=nil end local aE=function(aE
)for aF,aG in az do local aH=aE.Springs[aG]if aH then aC[aH]=rawget(aH,
'GetPosition')rawset(aH,'GetPosition',aB)end end end ae.Connection(aa.Heartbeat:
Connect(function()if not ag['Combat/Guns/NoSway'].Value then aD()return end
local aF=af.Classes.Players.get()local aG=aF and aF.Character and aF.Character.
Animator if aG~=aA then aD()if aG and aG.Springs then aE(aG)aA=aG end end end))
ad.OnCleanup(aD)local aF=af.Configs.Keybinds local aG=false local aH=0 local aI=
function()local aI=aF.Character and aF.Character.UseItem local aJ=aI and aI.Key
if not aJ or ab:GetFocusedTextBox()~=nil or ac.MenuIsOpen then return false end
if aJ.EnumType==Enum.KeyCode then return ab:IsKeyDown(aJ)elseif aJ.EnumType==
Enum.UserInputType then return ab:IsMouseButtonPressed(aJ)end return false end
ae.Connection(aa.RenderStepped:Connect(function()if not ag[
'Combat/Guns/KeepFiring'].Value then aG=false return end local aJ,aK=ak()if not
aK or aK.FireMode~='Automatic'or not aI()then aG=false return end if aJ.
UsingItem then aG=true return end if not aG or aK.Reloading or aq(aK)or os.
clock()-aH<0.1 then return end local aL=aJ.Actions if aL and aL.UseItem then aH=
os.clock()local aM=aK.LastShot pcall(aL.UseItem,aJ,'Begin')if aK.LastShot==aM
then aG=false end end end))local aJ={Semiautomatic='SemiFireRate',Automatic=
'AutoFireRate',Burst='BurstFireRate'}local aK=1.5 local aL local aM=false local
aN=-math.huge local aO=0.5 local aP local aQ=-math.huge local aT={}local aU={}
local aV=0 local aW=function(aW)if aW.FireConfig.InternalMag and(aW.
WorkingAmount or 0)>=1 then return aW,aW.WorkingAmount end local aX=aW.
Attachments and aW.Attachments.Ammo if aX and(aX.WorkingAmount or 0)>=1 then
return aX,aX.WorkingAmount end return nil,0 end local aX={}local aY,aZ local a_
local a0=function(a0,a1)if ag['Combat/Guns/AllFireModes'].Value then return true
end local a2=ao and ao[a0]local a3=if a2 then a2.Modes else a0.FireModes return
a3==nil or table.find(a3,a1)~=nil end local a1=function(a1)local a2=aX[a1.Id]
return if a2 and a0(a1,a2)then a2 else a1.FireMode end ae.Connection(aa.
Heartbeat:Connect(function()local a2=af.Classes.Players.get()local a3=a2 and a2.
Character local a4=a3 and a3.EquippedItem if not(a4 and a4.Type=='Firearm')then
aY=nil return end if a4~=aY then aY,aZ=a4,a4.Id local a5=aX[a4.Id]if a5 and a4.
FireMode~=a5 and a0(a4,a5)then a4.FireMode=a5 af.Libraries.Network:Send(
'Change Firemode',a4.Id,a5)end end if aX[a4.Id]==nil or a4.FireMode~=a4.
DefaultFireMode then aX[a4.Id]=a4.FireMode end end))ae.Connection(ab.InputBegan:
Connect(function(a2,a3)local a4=aF.Character and aF.Character.FireMode local a5=
a4 and a4.Key if a3 or not a5 or(a2.UserInputType~=a5 and a2.KeyCode~=a5)then
return end task.defer(function()if aY then aX[aY.Id]=aY.FireMode end end)end))
local a2=function(a2)return a2~=nil and a2.Type=='Firearm'and a2.CanEquipInHands
~=false and a2.FireConfig~=nil end local a3=function(a3)return a2(a3)and aW(a3)
~=nil end local a4=function(a4)local a5={}local a6=a4.Inventory if not a6 then
return a5 end local a7=a6.Equipment or{}for a8,a9 in{'Primary','Secondary'}do if
a2(a7[a9])then table.insert(a5,a7[a9])end end for a8,a9 in{a7,a6.Utilities or{}}
do for b,ba in a9 do if a2(ba)and not table.find(a5,ba)then table.insert(a5,ba)
end end end return a5 end local a5=function(a5)local a6=a4(a5)for a7,a8 in{a_ or
false,aZ or false}do for a9,b in a6 do if b.Id==a8 and aW(b)then return b end
end end for a7,a8 in a6 do if aW(a8)then return a8 end end return nil end aw=
function(a6,a7)local a8=a6.Inventory and a6.Inventory.Equipment or{}for a9,b in{
'Primary','Secondary'}do local ba=a8[b]if ba and ba~=a7 and a3(ba)then return ba
end end return nil end local a6=function(a6)if not ag[
'Combat/Guns/FromInventory'].Value or ac.MenuIsOpen or(not a6 and(ad.Window.
Visible or ab:GetFocusedTextBox()))then return nil end local a7=af.Classes.
Players.get()local a8=a7 and a7.Character if not a8 or a8.Destroyed or not(a8.
Animator and a8.Animator.BodyParts)then return nil end local a9=a8.EquippedItem
if a9 and a9.Type~='Melee'then return nil end if a8.MoveState=='Swimming'or a8.
MoveState=='SprintSwimming'then return nil end local b=af.Libraries.Interface if
b:IsVisible'MainMenu'or b:IsVisible'Map'then return nil end return a8 end local
a7=function(a7)local a8=a6(a7)if not a8 then return nil end local a9=a5(a8)
return if a9 then a8 else nil,a9 end local a8=function()local a8=aL if not a8
then return end aL=nil local a9=a8.Character if a9.Destroyed then return end
local b=a9.EquippedItem if b==nil then af.Libraries.Network:Send(
'Character Unequip Item',a8.Gun.Id)elseif b==a8.Held then af.Libraries.Network:
Send('Character Equip Item',b.Id)end end local a9=function(a9,b)if not aL or aL.
Gun~=b or aL.Character~=a9 or aL.Held~=a9.EquippedItem then af.Libraries.Network
:Send('Character Equip Item',b.Id)end aL={Character=a9,Gun=b,Held=a9.
EquippedItem,Until=os.clock()+aK}end local b=function()return ag[
'Combat/Guns/AutoReload'].Value or(ag['Combat/Rage/Enabled'].Value and ag[
'Combat/Rage/Reload'].Value)end local ba=function(ba)if _P and _P.cfg=='Debug'
then print(`[Citadelle] inventory reload: {ba}`)end end local bb=function(bb,bc)
local bd for be,bf in bb.Inventory.Containers do if not bf.IsCarried then
continue end for bg,bh in bf.Occupants do local bi=bh.Caliber==bc.Caliber and(bh
.Amount or 0)>0 if bc.FireConfig.InternalMag then bi=bi and bh.Type=='Ammo'and
bh.SubType~='Magazine'else bi=bi and bh.SubType=='Magazine'and table.find(bc.
MagazineTypes or{},bh.Name)~=nil end if bi and(not bd or bh.Amount>bd.Amount or(
bh.Amount==bd.Amount and bh.GridPosition[2]+bh.GridPosition[1]/10<bd.
GridPosition[2]+bd.GridPosition[1]/10))then bd=bh end end end return bd end
local bc=function(bc)local bd=aP if not bd then return end aP=nil aQ=os.clock()
pcall(bd.Callback,'Stopped','Manual')ba(`{bd.Gun.Name} {if bc then'done'else
'cancelled'}`)if bc then aV=os.clock()+math.min(2^((aU[bd.Gun]or 1)-1),30)else
aU[bd.Gun]=nil aV=os.clock()+0.2 end if aL then aL.Until=os.clock()+aK end end
local bd=function(bd,be)local bf=be.FireConfig if aP or be.Reloading or not be.
OnReload or bd.Sitting then return nil end if bf.InternalMag and((bf.
InternalMagSize-(be.Amount or 0)<=0)or((be.Amount or 0)>(be.WorkingAmount or 0)
and os.clock()-aN<1))then return nil end if not bb(bd,be)then ba(`{be.Name} has nothing to load`
)return false end a9(bd,be)local bg,bh af.CaptureReload=function(bi,bj)bg,bh=bi,
bj end local bi=bd.EquippedItem bd.EquippedItem=setmetatable({},{__index=be})
local bj,bk=pcall(be.OnReload,be,bd)bd.EquippedItem=bi af.CaptureReload=nil if
not bj then warn('[Citadelle] inventory reload: '..tostring(bk))return false end
if not bk or not bh then ba(`{be.Name} refused by the game`)return nil end local
bl=type(bg)=='table'and bg.LoopCount or 0 if ag['Combat/Guns/InstantReload'].
Value then for bm=1,bl+1 do bh('Commit','Load')end bh('Commit','End')bh(
'Stopped','Natrually')aQ=os.clock()aV=os.clock()+math.min(2^(aU[be]or 0),30)ba(`{
be.Name} done at once`)return true end local bm=af.Configs.ItemData[be.Name]
local bn=bm and bm.ReloadData and bm.ReloadData[type(bg)=='table'and bg.
ReloadCase or'Default']local bo=bn and bn.ThirdPerson if not bo or not bo[1]then
pcall(bh,'Stopped','Manual')ba(`{be.Name} has no reload timing`)return false end
local bp=0 for bq,br in bo do bp=math.max(bp,br.Time)end aP={Gun=be,Callback=bh,
Frames=bo,Length=bp,Time=0,Index=0,Loops=bl}ba(`{be.Name} started, {string.
format('%.1f',bp)} s`)return true end local be=function(be)local bf=aP if aL
then aL.Until=os.clock()+aK end bf.Time+=be while aP==bf do local bg=bf.Frames[
bf.Index+1]if not bg or bg.Time>bf.Time then break end bf.Index+=1 for bh,bi in
bg.Events or{}do if bi.Name=='Commit'then bf.Callback('Commit',bi.Value)elseif
bi.Name=='Loop'and bf.Loops>0 then if bi.Value=='Start'then bf.LoopStart,bf.
LoopIndex=bg.Time,bf.Index elseif bi.Value=='End'and bf.LoopStart then bf.Loops
-=1 bf.Time,bf.Index=bf.LoopStart,bf.LoopIndex-1 end end end end if aP==bf and
bf.Time>=bf.Length then bc(true)end end af.StopSilentReload=function()bc()end
local bf=function(bf)for bg,bh in a4(bf)do if not aW(bh)then aT[bh]=true end end
end ae.Connection(aa.Heartbeat:Connect(function(bg)if aP then local bh,bi=pcall(
be,bg)if not bh then warn('[Citadelle] inventory reload: '..tostring(bi))bc()end
return end if next(aT)==nil or os.clock()<aV or not b()then return end local bh=
a6(true)if not bh then return end if a5(bh)and(aM or os.clock()-aN<aO)then
return end for bi,bj in a4(bh)do if not aT[bj]then continue end if aW(bj)then aT
[bj],aU[bj]=nil,nil continue end local bk=bd(bh,bj)if bk==false then aT[bj]=nil
continue end if bk then aU[bj]=(aU[bj]or 0)+1 else aV=os.clock()+0.2 end return
end end))ae.Connection(ab.InputBegan:Connect(function(bg,bh)local bi=aF.
Character and aF.Character.Reload local bj=bi and bi.Key if bh or not bj or(bg.
UserInputType~=bj and bg.KeyCode~=bj)then return end local bk=a6()if not bk then
return end local bl=a4(bk)local bm=bl[1]for bn,bo in bl do if bo.Id==aZ then bm=
bo end end if bm then bd(bk,bm)end end))local bg=function(bg,bh)local bi=aW(bh)
if not bi then return end bc()a9(bg,bh)local bj=bg.Animator.BodyParts.Head local
bk=bj.CFrame:PointToWorldSpace(Vector3.new(0.6,-0.6,-1.5))local bl={Muzzle={
CFrame=CFrame.lookAt(bk,bk+workspace.CurrentCamera.CFrame.LookVector)}}local bm=
af.Libraries.Cameras:GetCamera'Character'local bn,bo=af.Interface.Reticle:
GetFirearmTargetInfo(bg,bm,bl)aU[bh],aV=nil,0 bi.WorkingAmount-=1 aN=os.clock()
bh.LastShot=af.Libraries.Bullets:Fire(bg,bm,bh,bn,bo)if not aW(bh)then aT[bh]=
true end end local bh=function(bh)local bi=bh.FireConfig return 60/(bi[aJ[a1(bh)
] ]or bi.FireRate or 100)end local bi=function(bi,bj)return workspace:
GetServerTimeNow()-(bi.LastShot or 0)>=bj end local bj=function(bj)local bk=bh(
bj)return bi(bj,if a1(bj)=='Burst'then bk*(bj.FireConfig.BurstCount or 1)else bk
)end local bk=function(bk,bl,bm)if not bj(bl)then return end if a1(bl)~='Burst'
then bg(bk,bl)return end local bn=math.min(select(2,aW(bl)),bl.FireConfig.
BurstCount or 1)local bo=bh(bl)*(bl.FireConfig.BurstFireRateModifier or 0.6)for
bp=1,bn do bg(bk,bl)while bp<bn and not bi(bl,bo)do aa.RenderStepped:Wait()end
if bp<bn and a7(bm)~=bk then return end end end local bl=function()local bl,bm=
a7()if not bl then local bn=a6()if bn then bf(bn)end return end if _P and _P.cfg
=='Debug'then print(`[Citadelle] inventory shot: {bm.Name}, fires {a1(bm)}, gun says {
bm.FireMode}, you chose {aX[bm.Id]}`)end bk(bl,bm)while a1(bm)=='Automatic'and
aI()do aa.RenderStepped:Wait()local bn,bo=a7()if not bn then local bp=a6()if not
bp then return end bf(bp)if not(ag['Combat/Guns/KeepFiring'].Value and b()and(aP
or next(aT)~=nil or os.clock()-aQ<1.5))then return end continue end if a1(bo)==
'Automatic'and bi(bo,bh(bo))then bg(bn,bo)bm=bo end end end local bm=function(bm
,...)aM=true local bn,bo=pcall(bm,...)aM=false if not bn then warn(
'[Citadelle] shoot from inventory: '..tostring(bo))end end ae.Connection(ab.
InputBegan:Connect(function(bn,bo)local bp=aF.Character and aF.Character.UseItem
local bq=bp and bp.Key if bo or aM or not bq or(bn.UserInputType~=bq and bn.
KeyCode~=bq)then return end bm(bl)end))af.Holster={Gun=function(bn)return if a6(
true)==bn then a5(bn)else nil end,Guns=function(bn)local bo={}for bp,bq in a4(bn
)do if aW(bq)then table.insert(bo,bq)end end return bo end,Prefer=function(bn)a_
=bn end,Fire=function(bn,bo)if not aM and bj(bo)then task.spawn(bm,bk,bn,bo,true
)end end,Reload=bf}ae.Connection(aa.Heartbeat:Connect(function()if aL and not aM
and not aP and os.clock()>=aL.Until then a8()end end))ad.OnCleanup(function()af.
Holster=nil af.StopSilentReload=nil pcall(bc)pcall(a8)end)local bn={}local bo={}
ae.NewThread(function()while true do task.wait(1)if not ag[
'Combat/Guns/AutoFillMags'].Value then continue end local bp=af.Classes.Players.
get()local bq=bp and bp.Character local br=bq and bq.Inventory if not br or not
br.Containers then continue end if af.Flying and af.Flying()then for bs,bt in br
.Items or{}do local bu=bt.Type=='Firearm'and bt.Attachments and bt.Attachments.
Ammo if bu and bu.Id then bo[bu.Id]=true end end end local bs,bt,bu={},{},{}for
bv,bw in br.Containers do if bw.IsCarried then for bx,by in bw.Occupants do if
by.Type=='Ammo'then if by.SubType=='Magazine'then if bo[by.Id]or(by.
WorkingAmount and by.WorkingAmount<by.Amount)then table.insert(bu,by)elseif by.
Capacity and by.Amount<by.Capacity then table.insert(bt,by)end elseif by.Amount>
0 then bs[by.Caliber]=(bs[by.Caliber]or 0)+by.Amount end end end end end for bv,
bw in bu do if os.clock()-(bn[bw.Id]or 0)>4 then bn[bw.Id]=os.clock()bo[bw.Id]=
nil pcall(br.RequestAndWait,br,'UnloadAmmo',bw.Id)pcall(br.Request,br,'FillAmmo'
,bw.Id)task.wait(0.3)end end for bv,bw in bt do local bx=bw.Capacity-bw.Amount
local by=bs[bw.Caliber]or 0 local bz=math.min(bx,by)if bz>=ag[
'Combat/Guns/MinFillRounds'].Value and os.clock()-(bn[bw.Id]or 0)>4 then bn[bw.
Id]=os.clock()bs[bw.Caliber]=by-bz pcall(br.Request,br,'FillAmmo',bw.Id)task.
wait(0.3)end end end end)local bp=9 local bq={}local br=function()for br,bs in
debug.getupvalues(af.Libraries.Entities.Find)do if type(bs)=='table'then return
bs end end return nil end ae.NewThread(function()local bs while true do task.
wait(0.35)if not ag['Combat/Guns/GrabAmmo'].Value then continue end local bt=af.
Classes.Players.get()local bu=bt and bt.Character local bv=bu and bu.Inventory
local bw=bu and bu.RootPart if not bv or not bw or(bu.Health and bu.Health:Get()
<=0)then continue end bs=bs or br()if not bs then continue end local bx=af.
Configs.ItemData local by=os.clock()local bz for bA,bB in bs do if type(bB)~=
'table'or bB.Type~='Loot Node'or type(bB.Interactables)~='table'then continue
end if typeof(bB.Position)=='Vector3'and(bB.Position-bw.Position).Magnitude>bp+6
then continue end local bC=bB:GetState'DrawItems'if type(bC)~='table'then
continue end for bD,bE in bB.Interactables do local bF=bC[bD]local bG=bF and bx[
bF.Name]if not bG or bG.Type~='Ammo'or bF.BagEmpty~=nil or type(bE.
InteractAction)~='function'then continue end if by-(bq[bE.Id]or 0)<3 then
continue end local bH,bI=pcall(bE.GetPosition,bE)if not bH or typeof(bI)~=
'Vector3'or(bI-bw.Position).Magnitude>bp then continue end local bJ,bK=pcall(bv.
ItemPickupCheck,bv,bv:FindItem(bD)or bG)if bJ and bK then bz=bE break end end if
bz then break end end if bz then bq[bz.Id]=by local bA=table.pack(pcall(bz.
InteractAction,bu,false))if bA[1]then local bB=af.Libraries.Network pcall(bB.
Send,bB,'Client Interacted',bz.Id,false,nil,table.unpack(bA,2,bA.n))end end end
end)ad.OnCleanup(function()for bs,bt in ao do ap(bs,bt)end table.clear(ao)end)
end end function a.A()local aa=a.load'd'local ab={Live={}}ab.__index=ab function
ab.new(ac,ad)assert(typeof(ac)=='function',
'function_to_hook must be a function.')assert(typeof(ad)=='function',
'hook must be a function.')local ae=setmetatable({Function=ac,Hook=ad,Reference=
nil},ab)ae:Enable()return ae end function ab:IsActive()return ab.Live[self.
Function]==self end function ab:Enable()if self:IsActive()then return end if
isfunctionhooked(self.Function)then restorefunction(self.Function)end self.
Reference=hookfunction(self.Function,self.Hook)ab.Live[self.Function]=self end
function ab:Disable()if not self:IsActive()then return end ab.Live[self.Function
]=nil restorefunction(self.Function)end function ab.Cleanup()local ac={}for ad,
ae in pairs(ab.Live)do table.insert(ac,ae)end local ad,ae=0,{}for af,ag in
ipairs(ac)do local ah,ai=pcall(ag.Disable,ag)if ah then ad+=1 else table.insert(
ae,string.format('%s: %s',tostring(ag.Function),tostring(ai)))end end if#ae>0
then warn(string.format('Hooks.Cleanup: %d hook(s) failed to restore:\n%s',#ae,
table.concat(ae,'\n')))end return ad,ae end function ab.FetchUpvalue(ac,ad)for
ae,af in debug.getupvalues(ac)do if typeof(af)=='function'and debug.getinfo(af).
name==ad then return ae end end return nil end aa.OnCleanup(function()ab.
Cleanup()end)return ab end function a.B()local aa=game:GetService'Players'local
ab=a.load'd'local ac=a.load'v'local ad=a.load'A'local ae=a.load'h'local af=ab.
Flags local ag=aa.LocalPlayer local ah=game:GetService'Stats'local ai=game:
GetService'SoundService'local aj=100 local ak=30 local al=10 return function(ao)
local ap={}local aq=0 local ar=function(ar)local as=ar.Name if as=='Head'then
return'Head'elseif as:find'Arm'or as:find'Leg'or as:find'Hand'or as:find'Foot'
then return'Limb'end return'Body'end local as=function(as)local at=af[
'Combat/HitSound/Body'].Value if as~='Body'then local au=af['Combat/HitSound/'..
as].Value if au and au~='Same As Body'then at=au end end if at=='Custom'then
return tostring(af['Combat/HitSound/Custom'].Value or''):match'%d+'end return ae
.HitSounds.Ids[at]end local at=function(at)local au=as(at)if not au then return
end local av=Instance.new'Sound'av.SoundId='rbxassetid://'..au av.Volume=af[
'Combat/HitSound/Volume'].Value av.PlaybackSpeed=af['Combat/HitSound/Pitch'].
Value av.Parent=ai av.Ended:Connect(function()av:Destroy()end)av:Play()task.
delay(10,function()av:Destroy()end)end ae.HitSoundPreview=function(au)at(au or
'Body')end local au={}local av=function()for av,aw in au do if os.clock()-aw[2]<
0.05 then aw[1].Volume=0 end end table.clear(au)end do local aw=ae.Libraries.
Resources local ax ax=ad.new(aw.Get,function(ay,az,...)local aA=ax(ay,az,...)if
type(az)=='string'and az:find'^ReplicatedStorage%.Assets%.Sounds%.Impact%.'and
typeof(aA)=='Instance'and aA:IsA'Sound'and af['Combat/HitSound/Enabled']and af[
'Combat/HitSound/Enabled'].Value and af['Combat/HitSound/Replace']and af[
'Combat/HitSound/Replace'].Value then if#au>=24 then table.remove(au,1)end table
.insert(au,{aA,os.clock()})end return aA end).Reference end local aw=function(aw
)local ax=os.clock()if ax-aq<0.04 then return end aq=ax at(aw)end ac.Connection(
ae.Libraries.Bullets.LocalHit:Connect(function(ax,ay,az,aA)local aB=ae.Libraries
.Raycasting av()if typeof(ax)~='Instance'or not ax:IsA'BasePart'then return end
if not(aB:IsHitCharacter(ax)or aB:IsHitZombie(ax))then return end local aC=ar(ax
)if af['Combat/HitSound/Enabled'].Value and af['Combat/HitSound/Instant'].Value
then aw(aC)end table.insert(ap,{Time=os.clock(),Position=if typeof(aA)==
'Vector3'then aA else ax.Position,Kind=aC})if#ap>16 then table.remove(ap,1)end
end))local ax=function(ax,az)if not af['Combat/HitSound/Enabled'].Value or af[
'Combat/HitSound/Instant'].Value or type(az)~='number'or az<=0 then return end
local aA=os.clock()if aA-aq<0.04 then return end aq=aA local aB,aC='Body',25 if
typeof(ax)=='Vector3'then for aD,aE in ap do local aF=(aE.Position-ax).Magnitude
if aA-aE.Time<2 and aF<aC then aB,aC=aE.Kind,aF end end end at(aB)end local az
for aA,aB in debug.getupvalues(ae.Libraries.Network.Add)do if type(aB)=='table'
and rawget(aB,'Bullet Damage')then az=aB break end end if not az then warn
[[[Citadelle] hit notifications: could not find the network handlers]]return end
local aA={}local aB=function(aB)local aC,aD=al for aE,aF in aa:GetPlayers()do
local aG=aF~=ag and aF.Character and aF.Character:FindFirstChild
'HumanoidRootPart'if aG then local aH=(aG.Position-aB).Magnitude if aH<aC then
aD,aC=aF,aH end end end local aE=aD and workspace:FindFirstChild'Zombies'for aF,
aG in if aE then aE:GetChildren()else{}do local aH=aG:FindFirstChild
'HumanoidRootPart'if aH and(aH.Position-aB).Magnitude<aC then return nil end end
return aD end local aC=function()local aC=ae.Classes.Players.get()local aD=aC
and aC.Character and aC.Character.Health return aD and aD.Max or aj end local aD
=function(aD)local aE=aA[aD]if aE and(os.clock()-aE.Time>ak or aE.Character~=aD.
Character)then aA[aD]=nil return nil end return aE end ae.EstimateHealth=
function(aE)local aF=aD(aE)return math.clamp(1-(if aF then aF.Damage else 0)/aC(
),0,1)end local aE=function(aE,aF)if type(aF)~='number'or aF<=0 then return end
local aG=aB(aE)if not aG then return end local aH=aD(aG)if not aH then aH={
Damage=0,Time=os.clock(),Character=aG.Character}aA[aG]=aH end aH.Damage+=aF aH.
Time=os.clock()local aI=ag.Character and ag.Character:FindFirstChild
'HumanoidRootPart'local aJ=aG.Character and aG.Character:FindFirstChild
'HumanoidRootPart'local aK=aI and aJ and(aI.Position-aJ.Position).Magnitude or 0
ae.ShotLog(aG.Name,aF,aK)if not af['Combat/Visuals/HitNotify'].Value then return
end ab.Notify{Text=string.format('Hit %s for %d  |  %d left  |  %d studs',aG.
Name,math.round(aF),math.max(math.round(aC()-aH.Damage),0),math.round(aK)),Icon=
'target'}end local aF=Color3.fromRGB(140,230,140)local aG=Color3.fromRGB(240,120
,110)local aH=function(aH,aI,aJ,aK)if ab.ShotFeed and af[
'Combat/Visuals/ShotLog'].Value then ab.ShotFeed:Add{Tag=aH,Color=aI,Text=aJ,
Detail=`{math.round(aK)} st`}end end ae.ShotLog=function(aI,aJ,aK)aH('HIT',aF,`{
aI}  {math.round(aJ)} dmg`,aK)end local aI={}local aJ={}local aK={}local aL=15
local aM=7 local aN=2 ae.ShotSent=function(aO)if typeof(aO)~='Vector3'or not(af[
'Combat/Visuals/RejectNotify'].Value or af['Combat/Visuals/ShotLog'].Value)then
return end local aP,aQ=aM for aT,aU in aa:GetPlayers()do local aV=aU~=ag and aU.
Character and aU.Character:FindFirstChild'HumanoidRootPart'local aW=aV and(aV.
Position-aO).Magnitude if aW and aW<aP then aQ,aP=aU,aW end end if not aQ then
return end local aT=false pcall(function()aT=ae.Interface.PlayerList:
IsSquadCharacter(aQ.Character)end)if aT then return end local aU=ag.Character
and ag.Character:FindFirstChild'HumanoidRootPart'table.insert(aI,{Time=os.clock(
),Position=aO,Player=aQ,Distance=aU and(aU.Position-aO).Magnitude or 0})if#aI>60
then table.remove(aI,1)end end local aO=function(aO)local aP,aQ=aL for aT,aU in
aI do local aV=(aU.Position-aO).Magnitude if aV<aP then aQ,aP=aT,aV end end if
aQ then table.remove(aI,aQ)end end ac.NewThread(function()while true do task.
wait(0.25)local aP,aQ=pcall(function()return ah.Network.ServerStatsItem[
'Data Ping']:GetValue()end)local aT=1+(aP and aQ or 100)*2/1000 local aU=os.
clock()for aV=#aI,1,-1 do local aW=aI[aV]if aU-aW.Time>aT then table.remove(aI,
aV)local aX=aJ[aW.Player]if not aX then aX={Count=0,Distance=0}aJ[aW.Player]=aX
end aX.Count+=1 aX.Distance=aW.Distance aH('REJECT',aG,aW.Player.Name,aW.
Distance)end end for aV,aW in aJ do if not aV.Parent then aJ[aV]=nil elseif aU>=
(aK[aV]or 0)then aK[aV]=aU+aN aJ[aV]=nil if af['Combat/Visuals/RejectNotify'].
Value then ab.Notify{Text=string.format('Server rejected %s on %s  |  %d studs',
if aW.Count>1 then`{aW.Count} hits`else'your hit',aV.Name,math.round(aW.Distance
)),Icon='bullet'}end end end end end)local aP=az['Bullet Damage']local aQ=
function(aQ,aT,aU,aV)local aW=table.pack(aP(aQ,aT,aU,aV))if typeof(aT)==
'Vector3'then pcall(aO,aT)end pcall(ax,aT,aU)pcall(aE,aT,aU)return table.unpack(
aW,1,aW.n)end az['Bullet Damage']=aQ ac.Connection(aa.PlayerRemoving:Connect(
function(aT)aA[aT]=nil aK[aT]=nil end))ab.OnCleanup(function()ae.ShotSent=nil ae
.ShotLog=nil ae.EstimateHealth=nil ae.HitSoundPreview=nil if az['Bullet Damage']
==aQ then az['Bullet Damage']=aP end end)end end function a.C()local aa=game:
GetService'Players'local ab=game:GetService'RunService'local ac=a.load'd'local
ad=a.load'v'local ae=a.load'h'local af=a.load'e'local ag=ac.Flags local ah=aa.
LocalPlayer local ai={Neon=Enum.Material.Neon,Glass=Enum.Material.Glass,Flat=
Enum.Material.SmoothPlastic}return function(aj)local ak=ae.Classes.Animators
local al={}local ao={}local ap=setmetatable({},{__mode='k'})local aq=false local
ar=setmetatable({},{__mode='k'})ae.HitboxRealSizes=ar local as=function(as,at)
local au=ap[as]if au~=nil then return au end local av=ak.find(as)local aw=av and
rawget(av,'Maid')local ax=aw and rawget(aw,'Items')if type(ax)~='table'then
return nil end for az,aA in ax do local aB=type(aA)=='table'and rawget(aA,
'Action')if type(aB)=='function'then for aC,aD in debug.getupvalues(aB)do if
type(aD)=='table'and type(rawget(aD,at))=='number'then ap[as]=aD return aD end
end end end ap[as]=false return false end local at=function(at)local au=ao[at]if
not au then return end ao[at]=nil local av=au.Head ar[av]=nil if au.Visual then
au.Visual:Destroy()end pcall(function()if au.Baseline then au.Baseline[av]=au.
BaselineValue end av.Size=au.Size av.CanCollide=au.CanCollide av.Massless=au.
Massless av.LocalTransparencyModifier=au.LocalTransparency if au.Mesh then au.
Mesh.Scale=au.MeshScale end end)end local au=function(au,av)local aw=ag[
'Combat/Hitbox/Enabled']if not ag['Combat/Hitbox/Visualize'].Value then if au.
Visual then au.Visual:Destroy()au.Visual=nil end return end local ax=au.Visual
if not ax or not ax.Parent then ax=Instance.new'Part'ax.Name='Hitbox'ax.Anchored
=false ax.CanCollide=false ax.CanQuery=false ax.CanTouch=false ax.Massless=true
ax.CastShadow=false ax.CFrame=au.Head.CFrame ax.Size=av local az=Instance.new
'WeldConstraint'az.Part0=ax az.Part1=au.Head az.Parent=ax ax.Parent=au.Head au.
Visual=ax end local az=ai[ag['Combat/Hitbox/Material'].Value]or Enum.Material.
Glass local aA,aB=aw.Color.Value,aw.Color.Alpha if ax.Size~=av then ax.Size=av
end if ax.Material~=az then ax.Material=az end if ax.Color~=aA then ax.Color=aA
end if ax.Transparency~=aB then ax.Transparency=aB end end local av=function(av,
aw,ax,az)local aA=ao[av]if aA and aA.Head~=aw then at(av)aA=nil end if not aA
then local aB=aw:FindFirstChildOfClass'SpecialMesh'aA={Head=aw,Size=aw.Size,
CanCollide=aw.CanCollide,Massless=aw.Massless,LocalTransparency=aw.
LocalTransparencyModifier,Mesh=aB,MeshScale=aB and aB.Scale,Baseline=az or nil,
BaselineValue=az and az[aw]}ao[av]=aA ar[aw]=aA.Size end local aB=aA.Size local
aC=Vector3.new(math.max(ax,aB.X),math.max(ax,aB.Y),math.max(ax,aB.Z))if aw.Size
~=aC then if aA.Baseline then aA.Baseline[aw]=aC.Magnitude end aw.Size=aC end if
aw.CanCollide then aw.CanCollide=false end if not aw.Massless then aw.Massless=
true end if aA.Mesh then if aA.Mesh.MeshType~=Enum.MeshType.FileMesh then local
aD=aA.MeshScale*aB/aC if aA.Mesh.Scale~=aD then aA.Mesh.Scale=aD end end elseif
aw:IsA'MeshPart'and aw.LocalTransparencyModifier~=1 then aw.
LocalTransparencyModifier=1 end au(aA,aC)end local aw=function(aw,ax,az,aA,aB,aC
)if ax=='Zombie'then if not az.Zombies then return nil end elseif aw==ah.
Character then return nil end local aD=aw:FindFirstChild'Head'if not aD or not
aD:IsA'BasePart'or aD.Transparency>=1 then return nil end local aE=ao[aw]and ao[
aw].Size or aD.Size if aC<=math.max(aE.X,aE.Y,aE.Z)then return nil end if(aD.
Position-aA).Magnitude>aB then return nil end if ax=='Zombie'then return az.
Zombies and aD or nil end if aw==ah.Character then return nil end local aF=aw:
FindFirstChildOfClass'Humanoid'if aF and aF.Health<=0 then return nil end if af.
IsSpared(nil,aw)then return nil end local aG,aH=pcall(ae.Interface.PlayerList.
IsSquadCharacter,ae.Interface.PlayerList,aw)if aG and aH then return az.
Teammates and aD or nil end return az.Players and aD or nil end local ax=
function()local ax=ag['Combat/Hitbox/Multiplier'].Value if not ag[
'Combat/Hitbox/Enabled'].Value or ax<=0 then for az in ao do at(az)end return
end local az=ag['Combat/Hitbox/Targets'].Value local aA=ag['Combat/Hitbox/Range'
].Value local aB=ah.Character and ah.Character:FindFirstChild'HumanoidRootPart'
local aC=if aB then aB.Position else workspace.CurrentCamera.CFrame.Position for
aD,aE in al do local aF=aw(aD,aE,az,aC,aA,ax)local aG if aF and aE=='Player'then
aG=as(aD,aF)if aG==false and not aq then aq=true warn
[[[Citadelle] hitbox expander: could not find the body part size check, players are left alone]]
end if not aG then aF=nil end end if aF then av(aD,aF,ax,aG)elseif ao[aD]then
at(aD)end end end local az=function(az,aA)local aB=function(aB)if aB:IsA'Model'
then al[aB]=aA end end ad.Connection(az.ChildAdded:Connect(aB))ad.Connection(az.
ChildRemoved:Connect(function(aC)al[aC]=nil ap[aC]=nil at(aC)end))for aC,aD in
az:GetChildren()do aB(aD)end end ad.Connection(ab.RenderStepped:Connect(function
()local aA=workspace.CurrentCamera if not aA then return end local aB=aA.CFrame.
Position local aC=ag['Combat/Hitbox/Enabled'].Color.Alpha for aD,aE in ao do
local aF=aE.Visual if aF and aF.Parent then local aG=aF.CFrame:
PointToObjectSpace(aB)local aH=aF.Size/2+Vector3.new(2,2,2)local aI=math.abs(aG.
X)<=aH.X and math.abs(aG.Y)<=aH.Y and math.abs(aG.Z)<=aH.Z local aJ=if aI then 1
else aC if aF.Transparency~=aJ then aF.Transparency=aJ end end end end))ad.
NewThread(function()az(workspace:WaitForChild'Characters','Player')az(workspace:
WaitForChild'Zombies','Zombie')while true do task.wait(math.max(ag[
'Combat/Hitbox/Rate'].Value,0)/1000)local aA,aB=pcall(ax)if not aA then warn(
'[Citadelle] hitbox expander: '..tostring(aB))end end end)ac.OnCleanup(function(
)for aA in ao do at(aA)end if ae.HitboxRealSizes==ar then ae.HitboxRealSizes=nil
end end)end end function a.D()local aa=game:GetService'Players'local ab=game:
GetService'RunService'local ac=game:GetService'GuiService'local ad=a.load'd'
local ae=a.load'v'local af=a.load'e'local ag=a.load'h'local ah=ad.Flags local ai
=aa.LocalPlayer local aj={Head={'Head'},Torso={'UpperTorso','LowerTorso'},Arms={
'LeftUpperArm','RightUpperArm','LeftLowerArm','RightLowerArm','LeftHand',
'RightHand'},Legs={'LeftUpperLeg','RightUpperLeg','LeftLowerLeg','RightLowerLeg'
,'LeftFoot','RightFoot'}}local ak={'Head','UpperTorso','LowerTorso',
'LeftUpperArm','RightUpperArm','LeftUpperLeg','RightUpperLeg','LeftLowerArm',
'RightLowerArm','LeftLowerLeg','RightLowerLeg','LeftHand','RightHand','LeftFoot'
,'RightFoot'}local al={Head=true,UpperTorso=true,LowerTorso=true}local ao=76
local ap=0.03 local aq=150 local ar=0.1 local as=0.5 local at=1.2 return
function(au)local av=function()local av=ag.Classes.Players.get()return av and av
.Character end local aw=function(aw)local ax=aw:FindFirstChildOfClass'Humanoid'
return aw.Parent~=nil and(not ax or ax.Health>0)end local ax=0.6 local az=15
local aA=function()local aA=ah['Combat/Rage/Bones'].Value local aB,aC={},false
for aD,aE in aj do if type(aA)=='table'and aA[aD]then aC=true for aF,aG in aE do
aB[aG]=true end end end local aD={}for aE,aF in ak do if not aC or aB[aF]then
table.insert(aD,aF)end end if ah['Combat/Rage/ForceBody'].Value and#aD>1 and aD[
1]=='Head'then table.remove(aD,1)end return aD end local aB=function(aB,aC)local
aD=ah['Combat/Rage/BodyFirst'].Value local aE=aD=='Always'or aD=='When Hurt'and
aC~=nil and ag.EstimateHealth~=nil and ag.EstimateHealth(aC)<=as if not aE then
return aB end local aF,aG={},{}for aH,aI in aB do table.insert(if aI==
'UpperTorso'or aI=='LowerTorso'then aF else aG,aI)end return table.move(aG,1,#aG
,#aF+1,aF)end local aC=function(aC,aD)local aE,aF=pcall(function()return ag.
Spread(aC,aD)end)return if aE and type(aF)=='number'then aF else 0 end local aD=
function(aD,aE,aF,aG,aH)if aG<=0 then return 1 end local aI=ag.HitboxRealSizes
and ag.HitboxRealSizes[aE]or aE.Size local aJ=math.min(aI.X,aI.Y)/2*aF local aK=
math.max((aE.Position-aD).Magnitude,0.1)local aL=math.min(math.atan(aJ/aK)/aG,1)
return 1-(1-aL)^aH end local aE local aF=function(aF,aG,aH)if not aE then aE=
RaycastParams.new()aE.FilterType=Enum.RaycastFilterType.Include end if not aF.
Listed then aF.Listed=true aE.FilterDescendantsInstances={workspace:
FindFirstChild'Characters',workspace:FindFirstChild'Zombies'}end local aI=aF.
From local aJ=(aG-aI).Unit for aK=1,4 do local aL=workspace:Raycast(aI,aG-aI,aE)
if not aL or aL.Instance:IsDescendantOf(aH)then return false end if not aL.
Instance:IsDescendantOf(aF.Own)then return true end aI=aL.Position+aJ*0.05 end
return false end local aG=function(aG,aH,aI)local aJ,aK,aL local aM for aN,aO in
aI do local aP=aH:FindFirstChild(aO)if not aP or not aP:IsA'BasePart'then
continue end local aQ local aT=1 local aU=0 while aU<aT do aU+=1 local aV=aP.
Position if aU==1 then if al[aO]and aG.Multipoint>0 then aT=2 end else if not aQ
then aQ=ag.Edges(aP,aG.From)aT=#aQ+1 if#aQ==0 then break end end aV+=(aQ[aU-1]-
aP.Position)*(aG.Multipoint/ao)end if aG.Traces>=aq then return aJ,aK,aL end aG.
Traces+=1 if not ag.Arrives(aG.From,aV,nil,aG.Speed,0)or aF(aG,aV,aH)then
continue end if not aG.Instant then aM=aM or ag.GetLead(aH,aG.Own)if not ag.
Arrives(aG.From,aV,aM,aG.Speed,0)then continue end end local aW=if aU==1 then 1
else math.max(1-aG.Multipoint/100,0.05)local aX=aD(aG.From,aP,aW,aG.Cone,aG.
Pellets)if aX>=aG.Need then return aP,aV-aP.Position,aX end if not aL or aX>aL
then aJ,aK,aL=aP,aV-aP.Position,aX end break end end return aJ,aK,aL end local
aH={At=-math.huge}local aI={}local aJ=function()local aJ=av()local aK=aJ and aJ.
Instance and aJ.Instance:FindFirstChild'HumanoidRootPart'if not aK then return
nil end local aL=workspace.CurrentCamera local aM=ah['Combat/Selection/Distance'
].Value local aN=ah['Combat/Selection/Checks'].Value local aO=ah[
'Combat/Rage/Priority'].Value local aP=aO=='Crosshair'local aQ=ag.PriorityScore(
aO)local aT=ah['Combat/Rage/ReloadingFirst'].Value local aU=aL.CFrame.LookVector
local aV=math.rad(ah['Combat/Rage/FOV'].Value/2)local aW={af.Allowed}for aX,aY
in ag.Checks do if aN[aX]and aX~='Visible Only'then table.insert(aW,aY)end end
local aX=aJ.Instance:FindFirstChild'Head'or aK local aY=ag.ActiveGun(aJ)local aZ
=aY and aY.FireConfig local a_={From=aX.Position,Own=aJ.Instance,Speed=if aZ
then ag.MuzzleSpeed(aY)else 2000,Pellets=math.max(aZ and aZ.PelletCount or 1,1),
Cone=if aZ then aC(aJ,aY)else 0,Need=ah['Combat/Rage/HitChance'].Value/100,
Multipoint=ah['Combat/Rage/Multipoint'].Value,Instant=ag.InstantHitActive~=nil
and ag.InstantHitActive()==true,Traces=0}local a0=aA()local a1={}local a2=
function(a2,a3)if not a3 or a3==aJ.Instance or not aw(a3)then return end local
a4=a3:FindFirstChild'HumanoidRootPart'if not a4 then return end local a5=(a4.
Position-aK.Position).Magnitude if a5>aM then return end local a6=math.acos(math
.clamp(aU:Dot((a4.Position-aL.CFrame.Position).Unit),-1,1))if a6>aV+1e-3 then
return end local a7=if aP then a6 elseif aQ then aQ(a2,a3,0,a5)else a5 if not aP
and not aQ and a3==aH.Target then a7*=ax end table.insert(a1,{Player=a2,Model=a3
,Score=a7,Marked=af.IsPreferred(a2,a3),Reloading=aT and a2~=nil and ag.
IsReloading~=nil and ag.IsReloading(a3),Later=a2==nil and a5>az})end for a3,a4
in aa:GetPlayers()do if a4~=ai then a2(a4,a4.Character)end end if aN[
'Include Zombies']then local a3=workspace:FindFirstChild'Zombies'if a3 then for
a4,a5 in a3:GetChildren()do a2(nil,a5)end end end table.sort(a1,function(a3,a4)
if a3.Marked~=a4.Marked then return a3.Marked end if a3.Reloading~=a4.Reloading
then return a3.Reloading end if a3.Later~=a4.Later then return a4.Later end
return a3.Score<a4.Score end)local a3=os.clock()local a4=0 local a5 for a6,a7 in
a1 do local a8=a7.Model if a_.Traces>=aq then break end if a8~=aH.Target and a3-
(aI[a8]or-math.huge)<ar then continue end local a9=true for b,ba in aW do if not
ba(a7.Player,a8,a8:FindFirstChild'HumanoidRootPart')then a9=false break end end
if not a9 then continue end a4+=1 local b=aB(a0,a7.Player)local ba,bb,bc=aG(a_,
a8,b)if not ba and a4<=4 then local bd for be,bf in b do bd=a8:FindFirstChild(bf
)if bd then break end end ba=bd and ag.Reachable(ag.PartsOf(a8,bd,b),0)if ba
then bb=Vector3.zero bc=aD(a_.From,ba,1,a_.Cone,a_.Pellets)end end if ba then aI
[a8]=nil if bc>=a_.Need then return a7.Player,a8,ba,bb,bc end a5=a5 or{a7.Player
,a8,ba,bb,bc}elseif a_.Traces<aq then aI[a8]=a3 end end if a5 then return table.
unpack(a5,1,5)end return nil end local aK=function()aH.Player,aH.Target,aH.Part,
aH.Offset,aH.Chance=aJ()aH.At=os.clock()for aK,aL in aI do if aH.At-aL>1 then aI
[aK]=nil end end end ag.Rage={Names=aA,Select=function(aL)if aL or os.clock()-aH
.At>ap then aK()end if aH.Target and(not aH.Part or aH.Part.Parent~=aH.Target or
not aw(aH.Target))then aK()end if not aH.Target then return nil end return aH.
Target,aH.Part,aH.Part.Position+aH.Offset,aH.Chance end}ad.OnCleanup(function()
ag.Rage=nil table.clear(aI)end)local aL=0 local aM=function(aM,aN,aO)local aP=ad
.RageCard if not aP or not ah['Combat/Rage/Panel'].Value or os.clock()-aL<0.1
then return end aL=os.clock()local aQ={Rows={{'State',aM}}}if aN and aH.Target
then local aT=aH.Player aQ.Name=if aT then ag.ShownName(aT,true)else'Zombie'aQ.
Sub=if aT then'@'..ag.ShownName(aT)else''if aT and ag.ShownName(aT)==aT.Name
then aQ.UserId=aT.UserId end local aU=aN.Instance:FindFirstChild'Head'table.
insert(aQ.Rows,{'Bone',aH.Part.Name})table.insert(aQ.Rows,{'Chance',`{math.
floor(aH.Chance*100)}% of {ah['Combat/Rage/HitChance'].Value}%`})if aU then
table.insert(aQ.Rows,{'Distance',`{math.round((aH.Part.Position-aU.Position).
Magnitude)} st`})end end if aO then table.insert(aQ.Rows,{'Gun',tostring(aO.
DisplayName or aO.Name)})end aP:Set(aQ)end local aN=function(aN,aO,aP,aQ)local
aT=aO.FireConfig local aU=math.max(aT.PelletCount or 1,1)local aV=aT.
AutoFireRate or aT.SemiFireRate or aT.BurstFireRate or aT.FireRate or 100 local
aW=aD(aP,aQ,1,aC(aN,aO),aU)return aW*(aT.Damage or 1)*aU*aV/60 end local aO=
function(aO,aP,aQ)if not ah['Combat/Rage/BestGun'].Value then ag.Holster.Prefer(
nil)return end local aT=aO.Instance:FindFirstChild'Head'if not aT then return
end local aU,aV=aQ,aQ and aN(aO,aQ,aT.Position,aP)*at or 0 for aW,aX in ag.
Holster.Guns(aO)do local aY=aN(aO,aX,aT.Position,aP)if aY>aV then aU,aV=aX,aY
end end if aU then ag.Holster.Prefer(aU.Id)end end local aP,aQ=false local aT=0
local aU=0.8 local aV=function(aV)if aP then aP=false if aV and aV.Actions then
task.spawn(pcall,aV.Actions.UseItem,aV,'End')end end end local aW=function(aW)
local aX=aW.Attachments and aW.Attachments.Ammo if aX then return(aX.
WorkingAmount or 0)<=0 end if aW.FireConfig and aW.FireConfig.InternalMag then
return(aW.WorkingAmount or 0)<=0 end return false end ae.Connection(ab.Heartbeat
:Connect(function()local aX=av()if not ah['Combat/Rage/Enabled'].Value then aV(
aX)if ag.Holster then ag.Holster.Prefer(nil)end aM('Ragebot off',nil,nil)return
end local aY=aX and aX.EquippedItem local aZ=aX~=nil and ag.Holster~=nil and ah[
'Combat/Guns/FromInventory'].Value and(not aY or aY.Type=='Melee')local a_=aY~=
nil and aY.Type=='Firearm'if not aX or not aX.Actions or not(aZ or a_)or ag.
SpectateTarget or ac.MenuIsOpen then aV(aX)aM('No gun to shoot',nil,nil)return
end if not ah['Combat/Rage/Fire'].Value then aV(aX)aM('Auto Fire is off',aX,a_
and aY or nil)return end local a0=ah['Combat/Rage/HitChance'].Value/100 local a1
,a2=ag.Rage.Select()if aZ then aV(aX)local a3=ag.Holster.Gun(aX)if a1 and a3
then aO(aX,a2,a3)a3=ag.Holster.Gun(aX)end if not a1 then aM('No target',aX,a3)
return end if not a3 then ag.Holster.Reload(aX)aM('Reloading',aX,nil)return end
if aH.Chance<a0 then aM('Hit chance too low',aX,a3)else ag.Holster.Fire(aX,a3)
aM('Firing from inventory',aX,a3)end return end if aQ~=aY then aV(aX)aQ=aY end
if aY.Reloading then aV(aX)aM('Reloading',aX,aY)return end if not a1 then aV(aX)
aM('No target',aX,aY)return end local a3=if aW(aY)then'Empty'elseif aH.Chance<a0
*(if aP then aU else 1)then'Hit chance too low'else nil if a3 then aV(aX)aM(a3,
aX,aY)return end aM('Firing',aX,aY)if aP then if aY.FireMode~='Automatic'then
aV(aX)elseif not aX.UsingItem or not aX.UseItemInput then aV(aX)aT=os.clock()+
0.15 end return end if aX.UseItemInput or os.clock()<aT or workspace:
GetServerTimeNow()<(aY.NextShotValid or 0)then return end aP=true task.spawn(
pcall,aX.Actions.UseItem,aX,'Begin')end))ad.OnCleanup(function()aV(av())end)end
end function a.E()local aa=game:GetService'Players'local ab=game:GetService
'RunService'local ac=a.load'd'local ad=a.load'v'local ae=a.load'e'local af=a.
load'h'local ag=ac.Flags local ah=aa.LocalPlayer local ai=10 local aj=10 local
ak=2.5 local al=5 local ao=30 local ap=0.7 return function(aq)local ar for as,at
in debug.getupvalues(af.Libraries.Network.Add)do if type(at)=='table'and rawget(
at,'Replicate Shot')then ar=at break end end if not ar then warn
[[[Citadelle] shot warning: could not find the network handlers]]return end
local as=false local at=function(at,au)local av=ar[at]if not av then warn(
'[Citadelle] no network handler '..at)return end local aw=function(...)local aw=
table.pack(av(...))local ax,az=true if not as then ax,az=pcall(au,...)end if not
ax then warn(`[Citadelle] {at}:`,az)end return table.unpack(aw,1,aw.n)end ar[at]
=aw ac.OnCleanup(function()if ar[at]==aw then ar[at]=av end end)end local au={}
local av={}local aw={}af.ShotAtBy=function(ax)local az=au[ax]return if az and os
.clock()-az<aj then az else nil end local ax=function()local ax=ah.Character
return ax and(ax:FindFirstChild'Head'or ax:FindFirstChild'HumanoidRootPart')end
local az=function(az,aA,aB,aC)local aD=aA.Unit local aE=(aB-az):Dot(aD)if aE<=0
then return nil end local aF=az+aD*aE local aG=af.Configs.ItemData[aC]local aH=
type(aG)=='table'and aG.FireConfig and(aG.FireConfig.MuzzleVelocity or 0)if aH
and aH>0 then local aI=aE/(aH*af.Configs.Globals.MuzzleVelocityMod)aF+=Vector3.
new(0,af.Configs.Globals.ProjectileGravity*aI*aI,0)end return(aF-aB).Magnitude
end local aA=function(aA)local aB=aA.Character if ae.IsSpared(aA,aB)then return
true end local aC,aD=pcall(af.Interface.PlayerList.IsSquadCharacter,af.Interface
.PlayerList,aB)return aC and aD==true end local aB=function(aB,aC,aD)local aE=aw
[aB]if not aE then local aF=Drawing.new'Triangle'aF.Filled=true aF.Visible=false
aE={Drawing=aF}aw[aB]=aE end aE.From,aE.Until=aC,os.clock()+ak if os.clock()-(av
[aB]or-math.huge)>=al then av[aB]=os.clock()ac.Notify(`{aB.Name} is shooting at you, {
math.round(aD)} studs`,'info')end end local aC={}local aD=function(aD,aE)local
aF=af.Configs.ItemData[aD]local aG=type(aF)=='table'and aF.ReloadData and aF.
ReloadData[type(aE)=='table'and aE.ReloadCase or'Default']local aH=aG and aG.
ThirdPerson if not aH then return nil end local aI,aJ,aK=0 for aL,aM in aH do aI
=math.max(aI,aM.Time)for aN,aO in aM.Events or{}do if aO.Name=='Loop'and aO.
Value=='Start'then aJ=aM.Time elseif aO.Name=='Loop'and aO.Value=='End'then aK=
aM.Time end end end local aL=type(aE)=='table'and tonumber(aE.LoopCount)or 0 if
aJ and aK then aI+=math.max(aL,0)*math.max(aK-aJ,0)end return math.min(aI,ao)end
local aE=function(aE)local aF=aC[aE]if not aF then return false end local aG=os.
clock()local aH=aG>=aF.Until or not aE.Parent local aI,aJ=pcall(af.Classes.
Animators.find,aE)local aK=aI and aJ and aJ.States if not aH and aK then local
aL=aK.EquippedItem local aM=type(aL)=='table'and aL.ItemName or nil if aM==aF.
Gun then aF.Seen=true elseif aF.Seen then aH=true end local aN=aK.Zooming==true
if aN and aF.Zooming==false then aH=true end aF.Zooming=aN aF.Falling=if aK.
MoveState=='Falling'then aF.Falling or aG else nil if aF.Falling and aG-aF.
Falling>ap or type(aK.MoveState)=='string'and aK.MoveState:find'Swimming'then aH
=true end end if aH then aC[aE]=nil end return not aH end af.IsReloading=aE at(
'Animator Action Run',function(aF,aG,aH,aI)if typeof(aF)~='Instance'then return
end if aG=='Stop Firearm Reload'then aC[aF]=nil elseif aG=='Play Firearm Reload'
then local aJ=os.clock()for aK,aL in aC do if aJ>=aL.Until then aC[aK]=nil end
end local aK=type(aH)=='string'and aD(aH,aI)aC[aF]=if aK then{Gun=aH,Until=aJ+aK
}else nil aE(aF)end end)at('Replicate Shot',function(aF,aG,aH,aI)if typeof(aF)==
'Instance'and aF~=ah and aF.Character then aC[aF.Character]=nil end if typeof(aF
)~='Instance'or aF==ah or typeof(aH)~='Vector3'or typeof(aI)~='Vector3'then
return end local aJ=ax()local aK=aJ and az(aH,aI,aJ.Position,aG)if not aK or aK>
ai or aA(aF)then return end au[aF]=os.clock()if ag['Misc/ShotWarning'].Value
then aB(aF,aH,(aH-aJ.Position).Magnitude)end end)local aF local aG local aH=
false local aI local aJ=function()if aH then aH=false aG.Visible=false end end
at('Killed By Player',function(aK)if typeof(aK)~='Instance'or aK==ah then return
end aF=aK if ag['Visuals/Players/Killer'].Value then ac.Notify(`Killed by {aK.
Name}: they are marked.`,'info')end end)ad.Connection(ab.RenderStepped:Connect(
function()local aK=workspace.CurrentCamera if next(aw)then local aL=aK.
ViewportSize/2 local aM=ag['Misc/ShotWarning'].Color.Value for aN,aO in aw do if
os.clock()>aO.Until or not ag['Misc/ShotWarning'].Value then aO.Drawing:Remove()
aw[aN]=nil continue end local aP=aK.CFrame:VectorToObjectSpace(aO.From-aK.CFrame
.Position)local aQ=math.atan2(aP.X,-aP.Z)local aT=Vector2.new(math.sin(aQ),-math
.cos(aQ))local aU=Vector2.new(-aT.Y,aT.X)aO.Drawing.PointA=aL+aT*150 aO.Drawing.
PointB=aL+aT*128+aU*10 aO.Drawing.PointC=aL+aT*128-aU*10 aO.Drawing.Color=aM aO.
Drawing.Visible=true end end if not aF or not ag['Visuals/Players/Killer'].Value
then aJ()return end local aL=aF.Character local aM=aL and(aL:FindFirstChild
'Head'or aL:FindFirstChild'HumanoidRootPart')if not aM then aJ()return end local
aN,aO=aK:WorldToViewportPoint(aM.Position+Vector3.new(0,2.5,0))if not aO then
aJ()return end if not aG then aG=Drawing.new'Text'aG.Center=true aG.Outline=true
aG.Size=14 end local aP=math.round((aM.Position-aK.CFrame.Position).Magnitude)if
aP~=aI then aI=aP aG.Text=`YOUR KILLER [{aP}]`end aG.Color=ag[
'Visuals/Players/Killer'].Color.Value aG.Position=Vector2.new(aN.X,aN.Y-14)if
not aH then aH=true aG.Visible=true end end))ad.Connection(aa.PlayerRemoving:
Connect(function(aK)au[aK],av[aK]=nil,nil if aK==aF then aF=nil end end))ac.
OnCleanup(function()as=true for aK,aL in aw do aL.Drawing:Remove()end table.
clear(aw)if aG then aG:Remove()aG=nil end table.clear(aC)af.IsReloading=nil af.
ShotAtBy=nil end)end end function a.F()local aa=game:GetService'RunService'local
ab=a.load'd'local ac=a.load'v'local ad=a.load'h'local ae=ab.Flags local af=0.1
local ag=40 local ah=600 local ai,aj=3,2 local ak=80 local al=8 local ao=45
local ap=3 local aq=0.5 local ar=4 local as=0.7 local at={{Style='Plasma',Icon=
'TracerPlasma',Scroll=1.5,Flicker=0.25},{Style='DNA',Icon='TracerDNA',Scroll=1},
{Style='Chain',Icon='TracerChain',Scroll=0.6},{Style='Arrow Stream',Icon=
'TracerArrows',Scroll=1.5},{Style='Hearts',Icon='TracerHearts',Scroll=0.8},{
Style='Stars',Icon='TracerStars',Scroll=0.8,Flicker=0.15},{Style='Skulls',Icon=
'TracerSkulls',Scroll=0.8},{Style='Frost',Icon='TracerFrost',Scroll=0.5},{Style=
'Matrix',Icon='TracerMatrix',Scroll=1.5},{Style='Equalizer',Icon=
'TracerEqualizer',Scroll=1,Flicker=0.45},{Style='Flame',Icon='TracerFlame',
Scroll=2,Flicker=0.3,Colored=true},{Style='Galaxy',Icon='TracerGalaxy',Scroll=
0.4,Colored=true}}local au={Beam=true,Rainbow=true,Pulse=true}local av=Color3.
new(1,1,1)local aw={Laser='Beam',Neon='Beam',Glitch='Lightning',Zigzag=
'Lightning',Wave='Helix',['Double Helix']='Helix',Dotted='Dashed',Chevrons=
'Arrow Stream',Ladder='DNA',Twin='Solid'}local ax=function(ax,az,aA,aB)local aC=
az-ax local aD=aC.Magnitude if aD<2 then return{ax,az}end local aE=aC.Unit local
aF=aE:Cross(Vector3.yAxis)if aF.Magnitude<0.01 then aF=Vector3.xAxis end aF=aF.
Unit local aG=aF:Cross(aE)aA=aA or 8 aB=aB or math.clamp(aD*0.02,0.2,2)local aH=
{ax}for aI=1,aA-1 do local aJ=aI/aA local aK=math.sin(aJ*math.pi)local aL=(aF*(
math.random()*2-1)+aG*(math.random()*2-1))*aB*aK table.insert(aH,ax+aC*aJ+aL)end
table.insert(aH,az)return aH end local az=function(az,aA,aB)local aC,aD=az.
CFrame.Position,az.CFrame.LookVector local aE=(aA-aC):Dot(aD)local aF=(aB-aC):
Dot(aD)if aE<=af and aF<=af then return nil,nil end if aE<=af then aA=aA:Lerp(aB
,(af-aE)/(aF-aE))elseif aF<=af then aB=aB:Lerp(aA,(af-aF)/(aE-aF))end local aG=
az:WorldToViewportPoint(aA)local aH=az:WorldToViewportPoint(aB)return Vector2.
new(aG.X,aG.Y),Vector2.new(aH.X,aH.Y)end return function(aA)local aB=ad.
Libraries.Bullets local aC=ad.Libraries.Raycasting local aD={}local aE={}for aF=
1,ap do aE[aF]=ab.Icons['lightning_'..aF]end local aF=#aE==ap local aG=function(
aG)local aH=Drawing.new'Line'aH.Visible=false aH.Thickness=aG return aH end
local aH=function(aH,aI,aJ)local aK=Instance.new'Beam'aK.Attachment0,aK.
Attachment1=aH.Start,aH.End aK.Width0,aK.Width1=aI,aJ aK.Segments=1 aK.
FaceCamera=true aK.LightEmission=1 aK.LightInfluence=0 aK.Transparency=
NumberSequence.new(1)aK.Parent=workspace.Terrain table.insert(aH.Instances,aK)
return aK end local aI=function(aI)for aJ,aK in aI.Objects do pcall(function()aK
:Remove()end)end for aJ,aK in aI.Instances do pcall(function()aK:Destroy()end)
end table.clear(aI.Objects)table.clear(aI.Instances)end local aJ=function(aJ,aK,
aL,aM,aN,aO)local aP,aQ=az(aJ,aL,aM)if aP then aK.From,aK.To=aP,aQ aK.Color,aK.
Transparency,aK.Visible=aN,aO,true else aK.Visible=false end end local aK=
function(aK,aL)local aM=aG(aL)table.insert(aK.Objects,aM)table.insert(aK.Lines,
aM)return aM end local aL=function(aL,aM,aN,aO,aP,aQ)for aT=1,#aO-1 do local aU=
aM.Lines[aN+aT]if aU then aJ(aL,aU,aO[aT],aO[aT+1],aP,aQ)end end end local aM=
function(aM,aN,aO)for aP=aN,aO do if aM[aP]then aM[aP].Visible=false end end end
local aN={}aN.Rainbow={Build=function(aO,aP)aO.Glow=aH(aO,aP*0.3,aP*0.3)aO.Core=
aH(aO,aP*0.1,aP*0.1)end,Update=function(aO,aP,aQ,aT,aU)local aV={}for aW=0,8 do
local aX=aW/8 table.insert(aV,ColorSequenceKeypoint.new(aX,Color3.fromHSV((aX*
0.7-aQ*0.6)%1,0.85,1)))end aO.Glow.Color=ColorSequence.new(aV)aO.Glow.
Transparency=NumberSequence.new(1-aU*0.9)aO.Core.Color=ColorSequence.new(av)aO.
Core.Transparency=NumberSequence.new(1-aU*0.7)end}aN.Pulse={Build=function(aO,aQ
)aO.Glow=aH(aO,aQ*0.3,aQ*0.3)aO.Speed=ae['Combat/Tracers/DashSpeed'].Value end,
Update=function(aO,aQ,aT,aU,aV)local aW=0.06+((aT*aO.Speed/aO.Length)%1)*0.88 aO
.Glow.Color=ColorSequence.new(aU)aO.Glow.Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1-aV*0.2),NumberSequenceKeypoint.new(aW-0.05,1-aV*
0.2),NumberSequenceKeypoint.new(aW,1-aV),NumberSequenceKeypoint.new(aW+0.05,1-aV
*0.2),NumberSequenceKeypoint.new(1,1-aV*0.2)}end}local aO=function(aO)return{
Build=function(aQ,aT,aU)aQ.Count=math.clamp(math.floor(aU),12,if aO==1 then 60
else 36)aQ.Pitch=math.max(8,aU/(aQ.Count/6))aQ.Radius=0.35+aT*0.12 aQ.Speed=ae[
'Combat/Tracers/DashSpeed'].Value for aV=1,aQ.Count*aO do aK(aQ,aT)end end,
Update=function(aQ,aT,aU,aV,aW)local aX=aQ.Count for aY=1,aO do local aZ={}for
a_=0,aX do local a0=a_/aX local a1=a0*aQ.Length/aQ.Pitch*math.pi*2+aU*aQ.Speed*
0.02+(aY-1)*math.pi local a2=math.sqrt(math.sin(a0*math.pi))*aQ.Radius aZ[a_+1]=
aQ.From+aQ.Direction*(aQ.Length*a0)+(aQ.Right*math.cos(a1)+aQ.Up*math.sin(a1))*
a2 end aL(aT,aQ,(aY-1)*aX,aZ,aV,aW)end end}end aN.Helix=aO(1)aN.Arc={Build=
function(aQ,aT,aU)local aV=math.clamp(math.floor(aU/3),10,40)local aW=math.
clamp(aU*0.1,1.5,15)aQ.Points={}for aX=0,aV do local aY=aX/aV aQ.Points[aX+1]=aQ
.From+aQ.Direction*(aU*aY)+Vector3.yAxis*math.sin(aY*math.pi)*aW end for aX=1,aV
do aK(aQ,aT)end end,Update=function(aQ,aT,aU,aV,aW)aL(aT,aQ,0,aQ.Points,aV,aW)
end}aN.Rings={Build=function(aQ,aT,aU)aQ.Sides=8 aQ.Spacing=math.max(6,aU/9)aQ.
Rings=math.min(math.ceil(aU/aQ.Spacing)+1,10)aQ.Radius=0.9+aT*0.15 aQ.Speed=ae[
'Combat/Tracers/DashSpeed'].Value for aV=1,aQ.Rings*aQ.Sides do aK(aQ,math.max(
aT*0.6,1))end end,Update=function(aQ,aT,aU,aV,aW)local aX=aQ.Sides local aY=(aU*
aQ.Speed)%aQ.Spacing for aZ=1,aQ.Rings do local a_=(aZ-2)*aQ.Spacing+aY local a0
=(aZ-1)*aX if a_>=0 and a_<=aQ.Length then local a1=aQ.From+aQ.Direction*a_
local a2={}for a3=0,aX do local a4=a3/aX*math.pi*2 a2[a3+1]=a1+(aQ.Right*math.
cos(a4)+aQ.Up*math.sin(a4))*aQ.Radius end aL(aT,aQ,a0,a2,aV,aW)else aM(aQ.Lines,
a0+1,a0+aX)end end end}for aQ,aT in at do au[aT.Style]=true aN[aT.Style]={Build=
function(aU,aV)local aW=aV*as local aX=aH(aU,aW,aW)aX.Texture=ab.Icons[aT.Icon]
aX.TextureMode=Enum.TextureMode.Wrap aX.TextureLength=aW*ar aX.TextureSpeed=ae[
'Combat/Tracers/DashSpeed'].Value/250*aT.Scroll aU.Picture,aU.Width=aX,aW end,
Update=function(aU,aV,aW,aX,aY)if aT.Flicker then local aZ=aU.Width*(1+math.
noise(aW*14,aU.Born)*aT.Flicker)aU.Picture.Width0,aU.Picture.Width1=aZ,aZ end
local aZ=if aT.Colored then aU.Color or av else aX if aU.ShownColor~=aZ then aU.
ShownColor=aZ aU.Picture.Color=ColorSequence.new(aZ)end if aU.ShownOpacity~=aY
then aU.ShownOpacity=aY aU.Picture.Transparency=NumberSequence.new(1-aY)end end}
end local aQ=function(aQ,aT,aU)local aV=ae['Combat/Tracers/Style'].Value aV=aw[
aV]or aV local aW=ae['Combat/Tracers/Thickness'].Value local aX=aT-aQ local aY=
aX.Magnitude if aY<0.5 then return end local aZ={Style=aV,Born=os.clock(),
Lifetime=ae['Combat/Tracers/Lifetime'].Value,Fade=ae['Combat/Tracers/Fade'].
Value,Thickness=aW,From=aQ,To=aT,Direction=aX.Unit,Length=aY,Objects={},Lines={}
,Instances={},Segments={}}local a_=aZ.Direction:Cross(Vector3.yAxis)if a_.
Magnitude<0.01 then a_=Vector3.xAxis end aZ.Right=a_.Unit aZ.Up=aZ.Right:Cross(
aZ.Direction)local a0=ae['Combat/Tracers/HitColor']if aU and a0.Value then aZ.
Color,aZ.Alpha=a0.Color.Value,a0.Color.Alpha end local a1=aN[aV]if au[aV]or(aV==
'Lightning'and aF)then aZ.Start,aZ.End=Instance.new'Attachment',Instance.new
'Attachment'aZ.Start.Parent,aZ.End.Parent=workspace.Terrain,workspace.Terrain aZ
.Start.WorldPosition,aZ.End.WorldPosition=aQ,aT table.insert(aZ.Instances,aZ.
Start)table.insert(aZ.Instances,aZ.End)end if a1 then a1.Build(aZ,aW,aY)elseif
aV=='Beam'then local a2=aW*0.3 local a3=ae['Combat/Tracers/Taper'].Value aZ.Glow
=aH(aZ,if a3 then a2*0.2 else a2*2.4,a2*2.4)aZ.Core=aH(aZ,if a3 then a2*0.08
else a2*0.8,a2*0.8)elseif aV=='Lightning'and aF then local a2=aW*aq local a3=aH(
aZ,a2,a2)a3.Texture=aE[1]a3.TextureMode=Enum.TextureMode.Wrap a3.TextureLength=
a2*ar aZ.Lightning,aZ.Width=a3,a2 elseif aV=='Lightning'then aZ.Points=ax(aQ,aT)
for a2=1,#aZ.Points-1 do table.insert(aZ.Objects,aG(aW))end elseif aV=='Dashed'
then for a2=1,math.min(math.ceil(aY/(ai+aj))+1,ak)do table.insert(aZ.Objects,aG(
aW))end aZ.Speed=ae['Combat/Tracers/DashSpeed'].Value elseif aV=='Comet'then aZ.
Speed=ae['Combat/Tracers/Speed'].Value aZ.Fade=0.3 aZ.Lifetime=aY/aZ.Speed+0.3
for a2=1,al do table.insert(aZ.Objects,aG(aW*(1.6-a2/al)))end else table.insert(
aZ.Objects,aG(aW))end if ae['Combat/Tracers/Impact'].Value then aZ.Marker=
Drawing.new'Circle'aZ.Marker.Visible=false aZ.Marker.NumSides=20 aZ.Marker.
Thickness=1.5 aZ.Marker.Filled=false aZ.Marker.Radius=ae[
'Combat/Tracers/ImpactSize'].Value table.insert(aZ.Objects,aZ.Marker)end table.
insert(aD,aZ)local a2=0 for a3,a4 in aD do a2+=#a4.Objects end while#aD>ag or(#
aD>1 and a2>ah)do local a3=table.remove(aD,1)a2-=#a3.Objects aI(a3)end end ac.
Connection(aB.LocalHit:Connect(function(aT,aU,aV,aW)if not ae[
'Combat/Tracers/Enabled'].Value then return end local aX=(aC:IsHitCharacter(aT)
or aC:IsHitZombie(aT))and true or false if ae['Combat/Tracers/HitOnly'].Value
and not aX then return end local aY=aV if ae['Combat/Tracers/Origin'].Value==
'Camera'then aY=workspace.CurrentCamera.CFrame:PointToWorldSpace(Vector3.new(0,-
1,0))end aQ(aY,aW,aX)end))ac.Connection(aa.RenderStepped:Connect(function()local
aT=workspace.CurrentCamera local aU=ae['Combat/Tracers/Enabled']local aV=os.
clock()for aW=#aD,1,-1 do local aX=aD[aW]local aY=aV-aX.Born if aY>=aX.Lifetime
then aI(aX)table.remove(aD,aW)continue end local aZ=if aX.Fade>0 then math.
clamp((aX.Lifetime-aY)/aX.Fade,0,1)else 1 local a_=aX.Color or aU.Color.Value
local a0=(1-(aX.Alpha or aU.Color.Alpha))*aZ local a1=aX.Style local a2=aN[a1]if
a2 then a2.Update(aX,aT,aY,a_,a0)elseif a1=='Beam'then if aX.ShownColor~=a_ then
aX.ShownColor=a_ aX.Glow.Color=ColorSequence.new(a_)aX.Core.Color=ColorSequence.
new(a_:Lerp(av,0.75))end if aX.ShownOpacity~=a0 then aX.ShownOpacity=a0 aX.Glow.
Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.3,1-a0*0.55),NumberSequenceKeypoint.new(1,1-a0*0.8)
}aX.Core.Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.3,1-a0*0.8),NumberSequenceKeypoint.new(1,1-a0)}end
elseif a1=='Lightning'and aX.Lightning then local a3=math.floor(aY*18)local a4=
aX.Width*(1+math.noise(a3*1.7,aX.Born)*0.35)aX.Lightning.Texture=aE[a3%ap+1]aX.
Lightning.Width0,aX.Lightning.Width1=a4,a4 aX.Lightning.TextureLength=a4*ar aX.
Lightning.Color=ColorSequence.new(a_)aX.Lightning.Transparency=NumberSequence.
new(1-a0)elseif a1=='Lightning'then for a3,a4 in aX.Objects do if aX.Points[a3+1
]then aJ(aT,a4,aX.Points[a3],aX.Points[a3+1],a_,a0)end end elseif a1=='Dashed'
then local a3=ai+aj local a4=(aY*aX.Speed)%a3 for a5,a6 in aX.Objects do if a6~=
aX.Marker then local a7=(a5-2)*a3+a4 local a8=a7+ai if a8>0 and a7<aX.Length
then aJ(aT,a6,aX.From+aX.Direction*math.max(a7,0),aX.From+aX.Direction*math.min(
a8,aX.Length),a_,a0)else a6.Visible=false end end end elseif a1=='Comet'then
local a3=math.min(aY*aX.Speed,aX.Length)local a4=math.min(a3,ao)/al for a5=1,al
do local a6=aX.Objects[a5]local a7,a8=a3-a5*a4,a3-(a5-1)*a4 if a4>0 then aJ(aT,
a6,aX.From+aX.Direction*a7,aX.From+aX.Direction*a8,if a5==1 then a_:Lerp(av,0.6)
else a_,a0*(1-(a5-1)/al))else a6.Visible=false end end else aJ(aT,aX.Objects[1],
aX.From,aX.To,a_,a0)end if aX.Marker then local a3=aT:WorldToViewportPoint(aX.To
)aX.Marker.Visible=a3.Z>0 aX.Marker.Position=Vector2.new(a3.X,a3.Y)aX.Marker.
Color=a_ aX.Marker.Transparency=a0 end end end))ab.OnCleanup(function()for aT,aU
in aD do aI(aU)end table.clear(aD)end)end end function a.G()local aa=Color3.new(
0,0,0)local ab=Color3.fromRGB(255,40,40)local ac=Color3.fromRGB(255,220,40)local
ad=Color3.fromRGB(60,255,60)local ae=0.35 local af=0.45 local ag=0.2 local ah=
Color3.new(1,1,1)local ai,aj=Vector2.new(6,6),Vector2.new(4,4)local ak={Small=13
,Medium=15,Large=18}local al={UI='UI',System='System',Plex='Plex',Mono=
'Monospace'}local ao={Line=5,Circle=6,FilledCircle=5,Triangle=6,FilledTriangle=5
,Rectangle=6,FilledRectangle=5,Text=7,OutlinedText=9}return function(ap,aq,ar)
local as=DrawingImmediate local at=(as and as.Fonts)or(Drawing and Drawing.Fonts
)or{}local au={Ready=as~=nil,TextSize=15}local av,aw={},0 local ax=at.Plex or at
.UI or 2 local az=true local aA=true local aB=function(aB,aC,aD,aE,aF,aG,aH,aI,
aJ,aK)aw+=1 local aL=av[aw]if not aL then aL={}av[aw]=aL end aL[1],aL[2],aL[3],
aL[4],aL[5]=aB,aC,aD,aE,aF aL[6],aL[7],aL[8],aL[9],aL[10]=aG,aH,aI,aJ,aK end au.
Push=aB if as then local aC=as.GetPaint(ar):Connect(function()for aC=1,aw do
local aD=av[aC]local aE=aD[1]as[aE](table.unpack(aD,2,ao[aE]+1))end end)aq(
function()aw=0 pcall(function()aC:Disconnect()end)end)end function au.Clear()aw=
0 end function au.Begin()aw=0 ax=at[al[ap['Visuals/Players/Font'].Value]or'Plex'
]or at.Plex or 2 au.TextSize=ak[ap['Visuals/Players/TextSize'].Value]or ak.
Medium az=ap['Visuals/Players/TextOutline'].Value aA=ap['Visuals/Players/Fade'].
Value end function au.Fade(aC,aD)if not aA then return 1 end local aE=(aC/math.
max(aD,1)-ae)/(1-ae)return 1-math.clamp(aE,0,1)*(1-af)end function au.Line(aC,aD
,aE,aF)aB('Line',aC,aD,aE,aF,1)end function au.Text(aC,aD,aE,aF,aG,aH)aG=aG or
au.TextSize if az then aB('OutlinedText',aD,ax,aG,aE,aF,aa,aF,aC,not aH)else aB(
'Text',aD,ax,aG,aE,aF,aC,not aH)end end function au.Stack(aC,aD,aE,aF,aG,aH)aH=
aH or#aC local aI=au.TextSize-1 local aJ=if aG then aE-aH*aI else aE for aK=1,aH
do au.Text(aC[aK][1],Vector2.new(aD,aJ+(aK-1)*aI),aC[aK][2],aF)end end function
au.Box(aC,aD,aE,aF,aG,aH,aI,aJ)local aK,aL=aE-aC,aF-aD local aM,aN if aJ or aI~=
'Corners'then aM,aN=Vector2.new(aC,aD),Vector2.new(aK,aL)end if aJ then aB(
'FilledRectangle',aM,aN,aG,aH*ag,0)end if aI=='Corners'then local aO=math.max(
math.floor(math.min(aK,aL)*0.25),3)for aQ=1,4 do local aT,aU=aC,1 local aV,aW=aD
,1 if aQ%2==0 then aT,aU=aE,-1 end if aQ>2 then aV,aW=aF,-1 end aB('Line',
Vector2.new(aT-aU,aV),Vector2.new(aT+aU*(aO+1),aV),aa,aH,3)aB('Line',Vector2.
new(aT,aV-aW),Vector2.new(aT,aV+aW*(aO+1)),aa,aH,3)end for aQ=1,4 do local aT,aU
=aC,aO local aV,aW=aD,aO if aQ%2==0 then aT,aU=aE,-aO end if aQ>2 then aV,aW=aF,
-aO end local aX=Vector2.new(aT,aV)aB('Line',aX,Vector2.new(aT+aU,aV),aG,aH,1)
aB('Line',aX,Vector2.new(aT,aV+aW),aG,aH,1)end else aB('Rectangle',aM,aN,aa,aH,0
,3)aB('Rectangle',aM,aN,aG,aH,0,1)end end function au.Side(aC,aD,aE,aF,aG,aH,aI)
local aJ=aF-2 if aC=='Top'then aJ=aF-3-aI for aK,aL in aD do aJ-=aL[4]-1 end
elseif aC=='Bottom'then aJ=aH+2+aI end for aK,aL in aD do local aM,aN=aL[1],aL[4
]if aC=='Right'then au.Text(aM,Vector2.new(aG+4+aI,aJ),aL[2],aL[3],aN,true)
elseif aC=='Left'then au.Text(aM,Vector2.new(aE-4-aI-#aM*aN*0.25,aJ),aL[2],aL[3]
,aN)else au.Text(aM,Vector2.new((aE+aG)/2,aJ),aL[2],aL[3],aN)end aJ+=aN-1 end
end function au.Health(aC,aD,aE,aF,aG,aH,aI)local aJ=if aG>0.5 then ac:Lerp(ad,
aG*2-1)else ab:Lerp(ac,aG*2)local aK=aG<0.995 local aL=if aK then tostring(math.
floor(aG*100+0.5))else''local aM=math.max(au.TextSize-2,11)local aN,aO if aI==
'Top'or aI=='Bottom'then local aQ=aE-aC local aT=if aI=='Top'then aD-7 else aF+3
aB('FilledRectangle',Vector2.new(aC-1,aT),Vector2.new(aQ+2,4),aa,aH,0)aB(
'FilledRectangle',Vector2.new(aC,aT+1),Vector2.new(math.floor(aQ*aG+0.5),2),aJ,
aH,0)aN,aO=aE+3+#aL*aM*0.25,aT+2-aM/2 else local aQ=aF-aD local aT=math.floor(aQ
*aG+0.5)local aU=if aI=='Right'then aE+3 else aC-7 aB('FilledRectangle',Vector2.
new(aU,aD-1),Vector2.new(4,aQ+2),aa,aH,0)aB('FilledRectangle',Vector2.new(aU+1,
aF-aT),Vector2.new(2,aT),aJ,aH,0)aN=if aI=='Right'then aU+6+#aL*aM*0.25 else aU-
2-#aL*aM*0.25 aO=aF-aT-aM/2 end if aK then au.Text(aL,Vector2.new(aN,aO),ah,aH,
aM)end if aI=='Top'or aI=='Bottom'then return 7 end return if aK then 25 else 7
end function au.Dot(aC,aD,aE,aF)aB('FilledRectangle',Vector2.new(aC-3,aD-3),ai,
aa,aF,0)aB('FilledRectangle',Vector2.new(aC-2,aD-2),aj,aE,aF,0)end function au.
Arrow(aC,aD,aE,aF,aG)local aH=Vector2.new(-aD.Y,aD.X)local aI=aC+aD*aG local aJ=
aC+aH*aG*0.6 local aK=aC-aH*aG*0.6 aB('FilledTriangle',aI,aJ,aK,aE,aF)aB(
'Triangle',aI,aJ,aK,aa,aF,1)end return au end end function a.H()local aa=game:
GetService'RunService'local ab=game:GetService'Players'local ac=game:GetService
'CoreGui'local ad=a.load'd'local ae=a.load'v'local af=a.load'G'local ag=a.load
'h'local ah=a.load'e'local ai=ad.Flags local aj=ab.LocalPlayer local ak=0.1
local al=6 local ao=1 local ap=6 local aq=12 local ar=Color3.new(1,1,1)local as=
Color3.fromRGB(210,210,210)local at=1.04 local au=0.12 local av=4 local aw=0.07
local ax={Crouching='CROUCH',Running='RUN',Swimming='SWIM',SprintSwimming='SWIM'
,Climbing='CLIMB',Sitting='SIT'}local az=Color3.fromRGB(255,90,90)local aA=
Color3.fromRGB(255,220,90)local aB=Color3.fromRGB(110,215,255)local aC=Color3.
fromRGB(255,160,60)local aD=Color3.fromRGB(190,140,255)local aE={'Sight',
'Barrel','Underbarrel'}local aF={'Head','UpperTorso','LowerTorso','LeftUpperArm'
,'LeftLowerArm','LeftHand','RightUpperArm','RightLowerArm','RightHand',
'LeftUpperLeg','LeftLowerLeg','LeftFoot','RightUpperLeg','RightLowerLeg',
'RightFoot'}local aG={Neck={'Head','Neck'},Waist={'UpperTorso','Waist'},
LeftShoulder={'LeftUpperArm','LeftShoulder'},LeftElbow={'LeftLowerArm',
'LeftElbow'},LeftWrist={'LeftHand','LeftWrist'},RightShoulder={'RightUpperArm',
'RightShoulder'},RightElbow={'RightLowerArm','RightElbow'},RightWrist={
'RightHand','RightWrist'},LeftHip={'LeftUpperLeg','LeftHip'},LeftKnee={
'LeftLowerLeg','LeftKnee'},LeftAnkle={'LeftFoot','LeftAnkle'},RightHip={
'RightUpperLeg','RightHip'},RightKnee={'RightLowerLeg','RightKnee'},RightAnkle={
'RightFoot','RightAnkle'}}local aH={{'Head','Neck'},{'Neck','Waist'},{'Neck',
'LeftShoulder'},{'LeftShoulder','LeftElbow'},{'LeftElbow','LeftWrist'},{
'LeftWrist','LeftHand'},{'Neck','RightShoulder'},{'RightShoulder','RightElbow'},
{'RightElbow','RightWrist'},{'RightWrist','RightHand'},{'Waist','LeftHip'},{
'LeftHip','LeftKnee'},{'LeftKnee','LeftAnkle'},{'LeftAnkle','LeftFoot'},{'Waist'
,'RightHip'},{'RightHip','RightKnee'},{'RightKnee','RightAnkle'},{'RightAnkle',
'RightFoot'}}local aI={Head='Head',LeftHand='LeftHand',RightHand='RightHand',
LeftFoot='LeftFoot',RightFoot='RightFoot'}return function(aJ)local aK=ag.Classes
.Animators local aL=ag.Interface.PlayerList local aM pcall(function()aM=ag.
Configs.ItemData end)local aN=ac if typeof(gethui)=='function'then pcall(
function()aN=gethui()end)end local aO={}local aQ={}local aT=af(ai,ad.OnCleanup,2
)if not aT.Ready then warn
[[[Citadelle] player ESP: this executor has no DrawingImmediate, only chams will show]]
end local aU=function(aU)if aU.ChamsShown then for aV,aW in aU.Chams do aW.
Visible=false end aU.ChamsShown=false end end local aV=function(aV)for aW,aX in
aV.Chams do pcall(function()aX:Destroy()end)end table.clear(aV.Chams)aV.
ChamsShown=false aV.ChamState=nil end local aW=function(aW)for aX,aY in aW.
Connections do aY:Disconnect()end aV(aW)aO[aW.Model]=nil end local aX=function(
aX)local aY=aX.Model local aZ,a_={},{}for a0,a1 in aF do local a2=aY:
FindFirstChild(a1)if a2 and a2:IsA'BasePart'then table.insert(aZ,a2)a_[a1]=a2
end end if#aZ==0 then for a0,a1 in aY:GetChildren()do if a1:IsA'BasePart'and a1.
Name~='HumanoidRootPart'then table.insert(aZ,a1)end end end local a0={}for a1,a2
in aG do local a3=a_[a2[1] ]local a4=a3 and a3:FindFirstChild(a2[2])if a4 and a4
:IsA'Motor6D'then a0[a1]=a4 end end local a1=aX.Parts local a2=a1~=nil and#a1==#
aZ if a2 then for a3,a4 in aZ do if a1[a3]~=a4 then a2=false break end end end
aX.Parts=if a2 then a1 else aZ aX.Named=a_ aX.Motors=a0 aX.Root=aY:
FindFirstChild'HumanoidRootPart'or aY.PrimaryPart or aZ[1]aX.Humanoid=aY:
FindFirstChildOfClass'Humanoid'aX.Dirty=#aZ<#aF aX.NextRebuild=os.clock()+ao end
local aY=function(aY,aZ,a_)local a0=aO[aY]if a0 then a0.Player=aZ return a0 end
a0={Model=aY,Player=aZ,Dead=a_,Chams={},ChamsShown=false,Connections={},Dirty=
true,NextRebuild=0}local a1=function()a0.Dirty=true a0.NextRebuild=0 end table.
insert(a0.Connections,aY.ChildAdded:Connect(a1))table.insert(a0.Connections,aY.
ChildRemoved:Connect(a1))aO[aY]=a0 return a0 end local aZ=function(aZ)for a_,a0
in aZ:GetChildren()do if a0:IsA'Model'then aQ[a0]=true end end ae.Connection(aZ.
ChildAdded:Connect(function(a_)if a_:IsA'Model'then aQ[a_]=true end end))ae.
Connection(aZ.ChildRemoved:Connect(function(a_)aQ[a_]=nil end))end ae.NewThread(
function()local a_=workspace:WaitForChild('Corpses',30)if a_ then aZ(a_)end end)
local a_=function(a_,a0)local a1=a_.Animator if a1 and a1.States and not a1.
Destroyed then return a1 end if a0<(a_.NextAnimator or 0)then return nil end a_.
NextAnimator=a0+ao local a2,a3=pcall(aK.find,a_.Model)a_.Animator=if a2 then a3
else nil return a_.Animator end local a0=function(a0)local a1=aM and aM[a0]
return if type(a1)=='table'and a1.DisplayName then a1.DisplayName else a0 end
local a1=function(a1,a2,a3)local a4=a_(a1,a2)local a5=a4 and a4.States and a4.
States.EquippedItem local a6=type(a5)=='table'and a5.ItemName or nil if not a6
or a6==''then local a7=a1.Model:FindFirstChild'Equipped'local a8=a7 and a7:
FindFirstChildWhichIsA'Model'a6=a8 and a8.Name end if not a6 then return nil end
local a7=a0(a6)if a3 and type(a5)=='table'and type(a5.Attachments)=='table'then
local a8={}for a9,b in aE do local ba=a5.Attachments[b]if type(ba)=='string'and
ba~=''then table.insert(a8,a0(ba))end end if#a8>0 then a7 ..=` [{table.concat(a8
,', ')}]`end end return a7 end local a2=function(a2)return a2==true or(type(a2)
=='string'and a2~='')end local a3=function(a3,a4)local a5=a_(a3,a4)local a6=a5
and a5.States local a7=a6~=nil and a6.InventorySearch==true local a8=a6~=nil and
(a6.Zooming==true or a2(a6.Binoculars))if not a7 then a3.ClosedInventory=nil
elseif a8 and a3.WasAiming==false then a3.ClosedInventory=true end a3.WasAiming=
a8 a3.InInventory=a7 and not a8 and not a3.ClosedInventory end local a4=function
(a4,a5,a6)if ag.IsReloading and ag.IsReloading(a4.Model)then table.insert(a6,{
'RELOAD',aC})end local a7=a_(a4,a5)local a8=a7 and a7.States if not a8 then
return end if a8.Zooming==true then table.insert(a6,{'AIM',az})end local a9=ax[
a8.MoveState]if a9 then table.insert(a6,{a9,ar})end if a2(a8.Light)then table.
insert(a6,{'LIGHT',aA})end if a2(a8.Binoculars)then table.insert(a6,{'BINOCS',aB
})end if a4.InInventory then table.insert(a6,{'INVENTORY',aD})end end local a5=
function(a5,a6,a7,a8)local a9=a_(a5,a6)local b=a9 and a9.States if not b or b.
Zooming~=true then return false end local ba=b.LookDirection if typeof(ba)~=
'Vector3'or ba.Magnitude<0.01 then return false end ba=ba.Unit local bb=a8-a7.
Position local bc=bb:Dot(ba)return bc>0 and(bb-ba*bc).Magnitude<=math.max(av,bc*
aw)end local a6=function(a6,a7,a8)local a9=a_(a6,a7)local b=a9 and a9.States and
a9.States.LookDirection if typeof(b)=='Vector3'and b.Magnitude>0.01 then return
b.Unit end return a8.CFrame.LookVector end local a7=function(a7,a8)if a8<(a7.
NextSquad or 0)then return a7.Squad==true end a7.NextSquad=a8+0.5 local a9,b=
pcall(aL.IsSquadCharacter,aL,a7.Model)a7.Squad=a9 and b==true return a7.Squad
end local a8=CFrame.identity local a9,b,ba=0,0,1 local bb,bc,bd,be=1,1,1,1 local
bf=function(bf)local bg=-bf.Z return Vector2.new(a9+bf.X/bg*ba,b-bf.Y/bg*ba)end
local bg=function(bg,bh)local bi,bj=a8*bg,a8*bh local bk,bl=-bi.Z,-bj.Z if bk<=
ak and bl<=ak then return nil,nil end if bk<=ak then bi=bi:Lerp(bj,(ak-bk)/(bl-
bk))elseif bl<=ak then bj=bj:Lerp(bi,(ak-bl)/(bk-bl))end return bf(bi),bf(bj)end
local bh=function(bh)local bi=-bh.Z if bi<-al then return false end return math.
abs(bh.X)<=bi*bb+al*bd and math.abs(bh.Y)<=bi*bc+al*be end local bi=function(bi)
local bj,bk,bl,bm=math.huge,math.huge,-math.huge,-math.huge for bn,bo in bi do
local bp=a8*bo.CFrame local bq=ag.HitboxRealSizes and ag.HitboxRealSizes[bo]
local br=(bq or bo.Size)*0.5 local bs=bp.Position local bt=bp.XVector*br.X local
bu=bp.YVector*br.Y local bv=bp.ZVector*br.Z for bw=0,7 do local bx=bs+(if bw%2==
0 then bt else-bt)+(if bw%4<2 then bu else-bu)+(if bw<4 then bv else-bv)local by
=-bx.Z if by<=ak then return nil end local bz=a9+bx.X/by*ba local bA=b-bx.Y/by*
ba if bz<bj then bj=bz end if bz>bl then bl=bz end if bA<bk then bk=bA end if bA
>bm then bm=bA end end end if bj==math.huge then return nil end return bj,bk,bl,
bm end local bj=function(bj)local bk=ai[bj]return bk.Color.Value,1-bk.Color.
Alpha end local bk={Whitelist=Color3.fromRGB(96,200,120),Target=Color3.fromRGB(
230,88,88)}local bl local bm=function(bm)if ah.IsSpared(bm)then return bk.
Whitelist end return if ah.IsPreferred(bm)then bk.Target else nil end local bn=
function(bn,bo,bp,bq)return bl or(if bn then bo.SquadColor else bp),bq end local
bo local bp=function(bp,bq)local br=bo if br then for bs,bt in br do if type(bt)
=='table'and bt.Character==bq and type(bt.Health)=='table'then local bu=bt.
Health[1]if type(bu)=='number'then return math.clamp(bu/100,0,1)end end end end
local bs=bp.Humanoid if bs and bs.Parent and bs.MaxHealth>0 and bs.Health<bs.
MaxHealth then return math.clamp(bs.Health/bs.MaxHealth,0,1)end if bp.Player and
ag.EstimateHealth then return ag.EstimateHealth(bp.Player)end return nil end
local bq=function(bq,br)local bs=aI[br]if bs then local bt=bq.Named[bs]return bt
and bt.Position end local bt=bq.Motors[br]local bu=bt and bt.Part1 if bu then
return bu.CFrame*bt.C1.Position end local bv=bq.Named[aG[br][1] ]return bv and
bv.Position end local br=function(br,bs,bt)local bu={}for bv,bw in aH do local
bx=bu[bw[1] ]or bq(br,bw[1])local by=bu[bw[2] ]or bq(br,bw[2])bu[bw[1] ],bu[bw[2
] ]=bx,by if bx and by then local bz,bA=bg(bx,by)if bz then aT.Line(bz,bA,bs,bt)
end end end end local bs=function(bs,bt,bu)local bv=Vector2.new(bs.X,-bs.Y)bv=if
bv.Magnitude>0.001 then bv.Unit else Vector2.new(0,1)local bw=Vector2.new(a9,b)+
bv*(math.min(a9,b)*0.8)aT.Arrow(bw,bv,bt,bu,aq)end local bt=RaycastParams.new()
bt.FilterType=Enum.RaycastFilterType.Exclude bt.IgnoreWater=true bt.
RespectCanCollide=true local bu=function(bu,bv,bw)if bw<(bu.NextSight or 0)then
return bu.Seen end bu.NextSight=bw+au local bx=bu.Named.Head or bu.Root local by
=bv.CFrame.Position local bz={bu.Model,bv}if aj.Character then table.insert(bz,
aj.Character)end local bA=workspace:FindFirstChild'Characters'if bA then table.
insert(bz,bA)end local bB=workspace:FindFirstChild'Effects'if bB then table.
insert(bz,bB)end if ah.Vehicle then table.insert(bz,ah.Vehicle)end bt.
FilterDescendantsInstances=bz bu.Seen=workspace:Raycast(by,bx.Position-by,bt)==
nil return bu.Seen end local bv=function(bv,bw,bx,by,bz,bA)if not bw or not bx.
Chams then aU(bv)return end if bv.ChamsFor~=bv.Parts then aV(bv)bv.ChamsFor=bv.
Parts for bB,bC in bv.Parts do local bD=Instance.new'BoxHandleAdornment'bD.
Adornee=bC bD.ZIndex=5 bD.Visible=false bD.Parent=aN bv.Chams[bC]=bD end end
local bB if bl then bB=bl elseif by then bB=bx.SquadColor elseif bx.Rainbow then
bB=bx.RainbowColor elseif bx.VisibleCheck and bu(bv,bz,bA)then bB=bx.
VisibleColor else bB=bx.ChamsColor end local bC=1-bx.Fill*bx.ChamsOpacity*bx.
Pulse local bD=bv.ChamState if not bD then bD={Sizes={},NextSize=0}bv.ChamState=
bD end local bE=bA>=bD.NextSize if bE then bD.NextSize=bA+0.25 end local bF=bD.
Color~=bB local bG=bD.Transparency==nil or math.abs(bD.Transparency-bC)>0.004
local bH=bD.Walls~=bx.Walls local bI=not bv.ChamsShown local bJ=ag.
HitboxRealSizes for bK,bL in bv.Chams do if bE then local bM=((bJ and bJ[bK])or
bK.Size)*at if bD.Sizes[bK]~=bM then bD.Sizes[bK]=bM bL.Size=bM end end if bF
then bL.Color3=bB end if bH then bL.AlwaysOnTop=bx.Walls end if bG then bL.
Transparency=bC end if bI then bL.Visible=true end end bD.Color,bD.Walls=bB,bx.
Walls if bG then bD.Transparency=bC end bv.ChamsShown=true end local bw=function
(bw,bx,by,bz,bA)local bB=bw.Model if bw.Dirty and bz>=bw.NextRebuild then aX(bw)
end local bC=bw.Root if not bC or not bC.Parent or#bw.Parts==0 then aU(bw)return
end local bD=bw.Dead local bE=not bD and a7(bw,bz)bl=bw.Player and bm(bw.Player)
or nil local bF=if bD then bx.Show['Dead Players']elseif bE then bx.Show[
'Squad Members']else bx.Show.Enemies local bG=(bC.Position-by).Magnitude bF=bF==
true and bG<=bx.MaxDistance bv(bw,bF,bx,bE,bA,bz)bw.Distance=bG if not bD then
a3(bw,bz)end if not bF or not bx.Enabled then return end local bH=aT.Fade(bG,bx.
MaxDistance)local bI=bw.Named.Head local bJ=bx.Warn and not bD and not bE and bI
~=nil and bx.Mine~=nil and a5(bw,bz,bI,bx.Mine)local bK=a8*bC.Position local bL,
bM,bN,bO local bP=not bh(bK)if not bP then bL,bM,bN,bO=bi(bw.Parts)if bL and(bN<
0 or bL>a9*2 or bO<0 or bM>b*2)then bL,bP=nil,true elseif not bL and bK.Z>0 then
bP=true end end if not bL then if bP and bx.Arrows and not bD then local bQ,bR=
bn(bE,bx,bx.ArrowColor,bx.ArrowOpacity)if bJ then bQ,bR=bx.WarnColor,bx.
WarnOpacity end bs(bK,bQ,bR*bH)end return end bL,bM=math.floor(bL)-1,math.floor(
bM)-1 bN,bO=math.ceil(bN)+1,math.ceil(bO)+1 local bQ=(bL+bN)/2 local bR if bJ
then bR=bx.WarnColor elseif bx.Sight and not bl and not bE and not bD and bu(bw,
bA,bz)then bR=bx.SightColor end if bx.Snaplines and not bD then local bS,bT=bn(
bE,bx,bx.SnaplineColor,bx.SnaplineOpacity)aT.Line(Vector2.new(a9,b*2),Vector2.
new(bQ,bO),bR or bS,bT*bH)end if bx.Boxes then local bS,bT=bn(bE,bx,bx.BoxColor,
bx.BoxOpacity)bS=bR or bS aT.Box(bL,bM,bN,bO,bS,bT*bH,bx.BoxStyle,bx.BoxFill)end
if bx.Skeleton then local bS,bT=bn(bE,bx,bx.SkeletonColor,bx.SkeletonOpacity)br(
bw,bR or bS,bT*bH)end if bx.HeadDot and bI then local bS=a8*bI.Position local bT
=-bS.Z if bT>ak then local bU,bV=bn(bE,bx,bx.HeadDotColor,bx.HeadDotOpacity)
local bW=math.clamp(((ag.HitboxRealSizes and ag.HitboxRealSizes[bI])or bI.Size).
Y*0.5/bT*ba,2,60)aT.Push('Circle',bf(bS),bW,bU,bV*bH,20,1)end end if bx.Look and
bI and not bD then local bS,bT=bg(bI.Position,bI.Position+a6(bw,bz,bI)*ap)if bS
then local bU,bV=bn(bE,bx,bx.LookColor,bx.LookOpacity)aT.Line(bS,bT,bU,bV*bH)end
end local bS=bx.Layout local bT={Top={},Bottom={},Left={},Right={}}local bU={Top
=0,Bottom=0,Left=0,Right=0}local bV=function(bV,bW,bX,bY,bZ)table.insert(bT[bS[
bV] ],{bW,bX,bY,bZ or aT.TextSize})end if bx.Health and not bD then local bW=bp(
bw,bB)if bW then bU[bS.Health]=aT.Health(bL,bM,bN,bO,bW,bH,bS.Health)end end if
bx.Names then local bW=if bD then'Corpse'elseif bw.Player then ag.ShownName(bw.
Player,bx.DisplayName)else bB.Name local bX,bY=bn(bE,bx,bx.NameColor,bx.
NameOpacity)bV('Name',bW,bX,bY*bH)end if bx.Distance then bV('Distance',string.
format('%d studs',math.round(bG)),ar,bH)end if(bx.Item or bx.Attachments)and not
bD then local bW=a1(bw,bz,bx.Attachments)if bW then bV('Item',bW,as,bH)end end
if not bD and(bx.Flags or bJ)then local bW={}if bJ then table.insert(bW,{
'AIMING AT YOU',bx.WarnColor})end if bx.Flags then a4(bw,bz,bW)end local bX=math
.max(aT.TextSize-3,11)for bY,bZ in bW do bV('Flags',bZ[1],bZ[2],bH,bX)end end
for bW,bX in bT do aT.Side(bW,bX,bL,bM,bN,bO,bU[bW])end end local bx={}local by=
{}local bz={}local bA=false local bB=function(bB,bC)return(bB.Distance or 0)>(bC
.Distance or 0)end ae.Connection(aa.RenderStepped:Connect(function()local bC=ai[
'Visuals/Players/Enabled'].Value local bD=ai['Visuals/Chams/Enabled'].Value aT.
Begin()if not bC and not bD then if not bA then for bE,bF in aO do aW(bF)end bA=
true end return end bA=false local bE=workspace.CurrentCamera if not bE then
return end local bF=bE.ViewportSize a8=bE.CFrame:Inverse()a9,b=bF.X/2,bF.Y/2 bc=
math.tan(math.rad(bE.FieldOfView)/2)bb=bc*bF.X/math.max(bF.Y,1)bd,be=math.sqrt(1
+bb*bb),math.sqrt(1+bc*bc)ba=b/bc bx.Enabled=bC bx.Show=ai[
'Visuals/Players/Show'].Value or{}bx.MaxDistance=ai[
'Visuals/Players/MaxDistance'].Value bx.SquadColor=ai[
'Visuals/Players/SquadColor'].Value bx.Boxes=ai['Visuals/Players/Boxes'].Value
bx.BoxColor,bx.BoxOpacity=bj'Visuals/Players/Boxes'bx.BoxStyle=ai[
'Visuals/Players/BoxStyle'].Value bx.BoxFill=ai['Visuals/Players/BoxFill'].Value
bx.Names=ai['Visuals/Players/Names'].Value bx.NameColor,bx.NameOpacity=bj
'Visuals/Players/Names'local bG=ai['Visuals/Players/Info'].Value or{}bx.Health=
bG['Health Bar']==true bx.Distance=bG.Distance==true bx.Item=bG['Held Item']==
true bx.Attachments=bG.Attachments==true bx.Flags=ai['Visuals/Players/Flags'].
Value bx.Sight=ai['Visuals/Players/Visible'].Value bx.SightColor=ai[
'Visuals/Players/Visible'].Color.Value bx.Warn=ai['Visuals/Players/AimWarning'].
Value bx.WarnColor,bx.WarnOpacity=bj'Visuals/Players/AimWarning'bx.Snaplines=ai[
'Visuals/Players/Snaplines'].Value bx.SnaplineColor,bx.SnaplineOpacity=bj
'Visuals/Players/Snaplines'bx.Skeleton=ai['Visuals/Players/Skeleton'].Value bx.
SkeletonColor,bx.SkeletonOpacity=bj'Visuals/Players/Skeleton'bx.Arrows=ai[
'Visuals/Players/Arrows'].Value bx.ArrowColor,bx.ArrowOpacity=bj
'Visuals/Players/Arrows'bx.HeadDot=ai['Visuals/Players/HeadDot'].Value bx.
HeadDotColor,bx.HeadDotOpacity=bj'Visuals/Players/HeadDot'bx.Look=ai[
'Visuals/Players/Look'].Value bx.LookColor,bx.LookOpacity=bj
'Visuals/Players/Look'bo=nil if bx.Health then local bH=aL and aL.
IsSquadCharacter if typeof(bH)=='function'then local bI,bJ=pcall(debug.
getupvalue,bH,1)if bI and type(bJ)=='table'then bo=bJ end end end bx.DisplayName
=ai['Visuals/Players/NameSource'].Value=='Display Name'bx.Layout=ai[
'Visuals/Players/Layout'].Value bx.Chams=bD bx.ChamsColor,bx.ChamsOpacity=bj
'Visuals/Chams/Enabled'bx.Walls=ai['Visuals/Chams/Walls'].Value bx.Fill=ai[
'Visuals/Chams/Fill'].Value bx.VisibleCheck=ai['Visuals/Chams/Visible'].Value bx
.VisibleColor=ai['Visuals/Chams/Visible'].Color.Value local bH=ai[
'Visuals/Chams/Effect'].Value bx.Pulse=if bH=='Pulse'then 0.55+0.45*math.sin(os.
clock()*4)else 1 bx.Rainbow=bH=='Rainbow'bx.RainbowColor=Color3.fromHSV((os.
clock()*0.25)%1,0.75,1)local bI=aj.Character and aj.Character:FindFirstChild
'HumanoidRootPart'local bJ=if bI then bI.Position else bE.CFrame.Position local
bK=os.clock()bx.Mine=bI and bI.Position table.clear(by)table.clear(bz)for bL,bM
in ab:GetPlayers()do local bN=bM~=aj and bM.Character if bN and bN.Parent then
by[bN]=true table.insert(bz,aY(bN,bM,false))end end if bx.Show['Dead Players']
then for bL in aQ do if bL.Parent then by[bL]=true table.insert(bz,aY(bL,nil,
true))end end end table.sort(bz,bB)for bL,bM in bz do bw(bM,bx,bJ,bK,bE)end for
bL,bM in aO do if not by[bL]then aW(bM)end end end))ad.OnCleanup(function()for
bC,bD in aO do aW(bD)end table.clear(aO)table.clear(aQ)end)end end function a.I(
)local aa=game:GetService'RunService'local ab=game:GetService'Players'local ac=
game:GetService'CoreGui'local ad=a.load'd'local ae=a.load'v'local af=a.load'G'
local ag=a.load'h'local ah=ad.Flags local ai=ab.LocalPlayer local aj=0.1 local
ak=6 local al=1 local ao=1.04 local ap=0.25 local aq=0.5 local ar=60 local as=60
local at=0.5 local au=20 local av=30 local aw=Color3.new(1,1,1)local ax=Color3.
fromRGB(210,210,210)local az=Color3.fromRGB(255,90,60)local aA={Attacking={
'CHASING',Color3.fromRGB(255,70,70)},Investigating={'ALERT',Color3.fromRGB(255,
215,70)}}local aB={'AgroState','Buried'}local aC={Rare=Color3.fromRGB(255,215,90
),Special=Color3.fromRGB(255,95,200),Legacy=Color3.fromRGB(255,140,50),Event=
Color3.fromRGB(70,235,215)}local aD={'Head','UpperTorso','LowerTorso',
'LeftUpperArm','LeftLowerArm','LeftHand','RightUpperArm','RightLowerArm',
'RightHand','LeftUpperLeg','LeftLowerLeg','LeftFoot','RightUpperLeg',
'RightLowerLeg','RightFoot'}local aE={Neck={'Head','Neck'},Waist={'UpperTorso',
'Waist'},LeftShoulder={'LeftUpperArm','LeftShoulder'},LeftElbow={'LeftLowerArm',
'LeftElbow'},LeftWrist={'LeftHand','LeftWrist'},RightShoulder={'RightUpperArm',
'RightShoulder'},RightElbow={'RightLowerArm','RightElbow'},RightWrist={
'RightHand','RightWrist'},LeftHip={'LeftUpperLeg','LeftHip'},LeftKnee={
'LeftLowerLeg','LeftKnee'},LeftAnkle={'LeftFoot','LeftAnkle'},RightHip={
'RightUpperLeg','RightHip'},RightKnee={'RightLowerLeg','RightKnee'},RightAnkle={
'RightFoot','RightAnkle'}}local aF={{'Head','Neck'},{'Neck','Waist'},{'Neck',
'LeftShoulder'},{'LeftShoulder','LeftElbow'},{'LeftElbow','LeftWrist'},{
'LeftWrist','LeftHand'},{'Neck','RightShoulder'},{'RightShoulder','RightElbow'},
{'RightElbow','RightWrist'},{'RightWrist','RightHand'},{'Waist','LeftHip'},{
'LeftHip','LeftKnee'},{'LeftKnee','LeftAnkle'},{'LeftAnkle','LeftFoot'},{'Waist'
,'RightHip'},{'RightHip','RightKnee'},{'RightKnee','RightAnkle'},{'RightAnkle',
'RightFoot'}}local aG={Head='Head',LeftHand='LeftHand',RightHand='RightHand',
LeftFoot='LeftFoot',RightFoot='RightFoot'}local aH={'Rare','Special','Legacy',
'Event'}return function(aI)local aJ,aK pcall(function()aJ=ag.Configs.Zombies end
)pcall(function()aK=ag.Interface.Inspect end)local aL=ac if typeof(gethui)==
'function'then pcall(function()aL=gethui()end)end local aM={}local aN={}local aO
=af(ah,ad.OnCleanup,1)if not aO.Ready then warn
[[[Citadelle] zombie ESP: this executor has no DrawingImmediate, only the highlight and alerts will work]]
end local aQ={}local aT=function(aT)local aU=aQ[aT]if aU then return aU end
local aV={}if aJ then local aW,aX=pcall(aJ.Get,aJ,aT)if aW and type(aX)=='table'
then for aY,aZ in aH do local a_,a0=pcall(function()return aX[aZ..'Tag']end)if
a_ and a0 then table.insert(aV,aZ)end end end end aU={Tags=aV,Label=if#aV>0 then
string.format('%s [%s]',aT,table.concat(aV,', '))else aT}aQ[aT]=aU return aU end
local aU=function(aU,aV)if aV<aU.NextName then return aU.KnownName end aU.
NextName=aV+aq aU.KnownName='Infected'if aK and aK.GetKnownName then local aW,aX
=pcall(aK.GetKnownName,aK,aU.Model)if aW and type(aX)=='string'then aU.KnownName
=aX end end return aU.KnownName end local aV=function(aV,aW,aX)local aY=aV.
States if aX>=aV.NextStates then aV.NextStates=aX+aq local aZ=aV.Model:
FindFirstChild'Animator'for a_,a0 in aB do local a1=aZ and aZ:FindFirstChild(a0)
aY[a0]=if a1 and a1:IsA'ValueBase'then a1 else nil end end local aZ=aY[aW]return
if aZ then(aZ).Value else nil end local aW=function(aW)if aW.ChamsShown then for
aX,aY in aW.Chams do aY.Visible=false end aW.ChamsShown=false end end local aX=
function(aX)for aY,aZ in aX.Chams do pcall(function()aZ:Destroy()end)end table.
clear(aX.Chams)aX.ChamsShown=false aX.ChamsFor=nil aX.ChamState=nil end local aY
=function(aY)for aZ,a_ in aY.Connections do a_:Disconnect()end aX(aY)aN[aY.Model
]=nil aY.Gone=true end local aZ=function(aZ,a_)if aZ.ChamsFor~=aZ.Parts then aX(
aZ)aZ.ChamsFor=aZ.Parts for a0,a1 in aZ.Parts do local a2=Instance.new
'BoxHandleAdornment'a2.Adornee=a1 a2.ZIndex=5 a2.AlwaysOnTop=a_.ChamsWalls a2.
Visible=false a2.Parent=aL aZ.Chams[a1]=a2 end end local a0=a_.HighlightColor
local a1=1-a_.HighlightOpacity*0.5 local a2=aZ.ChamState if not a2 then a2={
Sizes={},NextSize=0}aZ.ChamState=a2 end local a3=os.clock()local a4=a3>=a2.
NextSize if a4 then a2.NextSize=a3+0.25 end if a2.Walls~=a_.ChamsWalls then a2.
Walls=a_.ChamsWalls for a5,a6 in aZ.Chams do a6.AlwaysOnTop=a_.ChamsWalls end
end local a5=a2.Color~=a0 local a6=a2.Transparency==nil or math.abs(a2.
Transparency-a1)>0.004 local a7=not aZ.ChamsShown local a8=ag.HitboxRealSizes
for a9,b in aZ.Chams do if a4 then local ba=((a8 and a8[a9])or a9.Size)*ao if a2
.Sizes[a9]~=ba then a2.Sizes[a9]=ba b.Size=ba end end if a5 then b.Color3=a0 end
if a6 then b.Transparency=a1 end if a7 then b.Visible=true end end a2.Color=a0
if a6 then a2.Transparency=a1 end aZ.ChamsShown=true end local a_=function(a_)
local a0=a_.Model local a1,a2={},{}for a3,a4 in aD do local a5=a0:
FindFirstChild(a4)if a5 and a5:IsA'BasePart'then table.insert(a1,a5)a2[a4]=a5
end end local a3={}for a4,a5 in aE do local a6=a2[a5[1] ]local a7=a6 and a6:
FindFirstChild(a5[2])if a7 and a7:IsA'Motor6D'then a3[a4]=a7 end end local a4=a_
.Parts local a5=a4~=nil and#a4==#a1 if a5 then for a6,a7 in a1 do if a4[a6]~=a7
then a5=false break end end end a_.Parts=if a5 then a4 else a1 a_.Named=a2 a_.
Motors=a3 a_.Root=a0:FindFirstChild'HumanoidRootPart'or a0.PrimaryPart or a1[1]
a_.Dirty=#a1<#aD a_.NextRebuild=os.clock()+al end local a0=function(a0)local a1=
aN[a0]if a1 then return a1 end a1={Model=a0,Type=aT(a0.Name),Parts={},Named={},
Motors={},Chams={},ChamsShown=false,Connections={},Dirty=true,NextRebuild=0,
Distance=0,Skip=0,States={},NextStates=0,NextName=0,Halves={},Frames={},
NextMeasure=0,JointLimbs={},JointOffsets={},NextJoints=0}local a2=function()a1.
Dirty=true a1.NextRebuild=0 end table.insert(a1.Connections,a0.ChildAdded:
Connect(a2))table.insert(a1.Connections,a0.ChildRemoved:Connect(a2))aN[a0]=a1
return a1 end local a1=function(a1)for a2,a3 in a1:GetChildren()do if a3:IsA
'Model'then aM[a3]=true end end ae.Connection(a1.ChildAdded:Connect(function(a2)
if a2:IsA'Model'then aM[a2]=true end end))ae.Connection(a1.ChildRemoved:Connect(
function(a2)aM[a2]=nil local a3=aN[a2]if a3 then aY(a3)end end))end ae.
NewThread(function()local a2=workspace:WaitForChild('Zombies',30)if a2 then a1(
a2)end end)local a2=CFrame.identity local a3,a4,a5=0,0,1 local a6,a7,a8,a9=1,1,1
,1 local b=function(b)local ba=-b.Z return Vector2.new(a3+b.X/ba*a5,a4-b.Y/ba*a5
)end local ba=function(ba,bb)local bc,bd=-ba.Z,-bb.Z if bc<=aj and bd<=aj then
return nil,nil end if bc<=aj then ba=ba:Lerp(bb,(aj-bc)/(bd-bc))elseif bd<=aj
then bb=bb:Lerp(ba,(aj-bd)/(bc-bd))end return b(ba),b(bb)end local bb=function(
bb)local bc=-bb.Z if bc<-ak then return false end return math.abs(bb.X)<=bc*a6+
ak*a8 and math.abs(bb.Y)<=bc*a7+ak*a9 end local bc=function(bc,bd)local be=ag.
HitboxRealSizes for bf,bg in bc.Parts do bc.Halves[bf]=((be and be[bg])or bg.
Size)*0.5 end bc.MeasuredFor=bc.Parts bc.NextMeasure=bd+ap*(0.75+math.random()*
0.5)end local bd=function(bd,be)if bd.MeasuredFor~=bd.Parts or be>=bd.
NextMeasure then bc(bd,be)end local bf,bg=bd.Halves,bd.Frames local bh,bi,bj,bk=
math.huge,math.huge,-math.huge,-math.huge for bl,bm in bd.Parts do local bn=a2*
bm.CFrame bg[bl]=bn local bo=bn.Position local bp=bf[bl]local bq,br,bs=bn.
XVector*bp.X,bn.YVector*bp.Y,bn.ZVector*bp.Z for bt=1,4 do local bu=if bt<=2
then bo+bq else bo-bq bu=if bt%2==1 then bu+br else bu-br local bv,bw=bu+bs,bu-
bs local bx,by=-bv.Z,-bw.Z if bx<=aj or by<=aj then return nil end local bz,bA=
bv.X/bx,bw.X/by if bz>bA then bz,bA=bA,bz end if bz<bh then bh=bz end if bA>bj
then bj=bA end local bB,bC=bv.Y/bx,bw.Y/by if bB>bC then bB,bC=bC,bB end if bB<
bi then bi=bB end if bC>bk then bk=bC end end end if bh==math.huge then return
nil end return a3+bh*a5,a4-bk*a5,a3+bj*a5,a4-bi*a5 end local be=function(be)
local bf=ah[be]return bf.Color.Value,1-bf.Color.Alpha end local bf=function(bf,
bg)local bh,bi=bf.JointLimbs,bf.JointOffsets table.clear(bh)for bj,bk in aE do
local bl=bf.Motors[bj]local bm=bl and bl.Part1 local bn=bm and table.find(bf.
Parts,bm)if bn then bh[bj],bi[bj]=bn,bl.C1.Position else bh[bj],bi[bj]=table.
find(bf.Parts,bf.Named[bk[1] ]),Vector3.zero end end for bj,bk in aG do bh[bj],
bi[bj]=table.find(bf.Parts,bf.Named[bk]),Vector3.zero end bf.JointsFor=bf.Parts
bf.NextJoints=bg+ap*(0.75+math.random()*0.5)end local bg,bh={},{}local bi=
function(bi,bj,bk,bl)if bi.JointsFor~=bi.Parts or bj>=bi.NextJoints then bf(bi,
bj)end table.clear(bg)table.clear(bh)for bm,bn in bi.JointLimbs do local bo=bi.
Frames[bn]*bi.JointOffsets[bm]bg[bm]=bo if-bo.Z>aj then bh[bm]=b(bo)end end for
bm,bn in aF do local bo,bp=bn[1],bn[2]local bq,br=bh[bo],bh[bp]if not(bq and br)
then bq=nil if bg[bo]and bg[bp]then bq,br=ba(bg[bo],bg[bp])end end if bq then aO
.Line(bq,br,bk,bl)end end end local bj={Name='Top',Distance='Bottom',Item=
'Bottom',Flags='Right'}local bk={Top={},Bottom={},Left={},Right={}}local bl,bm={
},0 local bn=function()bm=0 for bn,bo in bk do table.clear(bo)end end local bo=
function(bo,bp,bq,br,bs)bm+=1 local bt=bl[bm]if not bt then bt={}bl[bm]=bt end
bt[1],bt[2],bt[3],bt[4]=bp,bq,br,bs or aO.TextSize table.insert(bk[bo],bt)end
local bp=function(bp)local bq=math.round(bp.Distance)if bp.Studs~=bq then bp.
Studs,bp.StudsText=bq,string.format('%d studs',bq)end return bp.StudsText end
local bq=function(bq,br,bs)local bt,bu,bv,bw=bd(bq,bs)if not bt or bv<0 or bt>a3
*2 or bw<0 or bu>a4*2 then return end bt,bu=math.floor(bt)-1,math.floor(bu)-1 bv
,bw=math.ceil(bv)+1,math.ceil(bw)+1 local bx=(bt+bv)/2 local by=aC[bq.Type.Tags[
1] ]local bz=aO.Fade(bq.Distance,br.MaxDistance)if br.Boxes then aO.Box(bt,bu,bv
,bw,br.BoxColor,br.BoxOpacity*bz,br.BoxStyle,br.BoxFill)end if br.Skeleton then
bi(bq,bs,br.SkeletonColor,br.SkeletonOpacity*bz)end local bA=br.Layout bn()local
bB=function(bB,...)bo(bA[bB]or bj[bB],...)end if br.Names then bB('Name',aU(bq,
bs),by or br.NameColor,br.NameOpacity*bz)end if br.Distance then bB('Distance',
bp(bq),ax,bz)end if br.Type then local bC=bq.Type.Label if aV(bq,'Buried',bs)==
true then bC..=' (buried)'end bB('Item',bC,by or aw,bz)end local bC=br.Chase and
aA[aV(bq,'AgroState',bs)]if bC then bB('Flags',bC[1],bC[2],bz,math.max(aO.
TextSize-3,11))end for bD,bE in bk do if#bE>0 then aO.Side(bD,bE,bt,bu,bv,bw,0)
end end end local br={}local bs=0 local bt=-math.huge local bu=function(bu,bv)
table.clear(br)local bw=#bu local bx=table.create(bw,0)for by=1,bw do bx[by]=by
end local by=function(by)while bx[by]~=by do bx[by]=bx[bx[by] ]by=bx[by]end
return by end local bz=au*au for bA=1,bw-1 do local bB=bu[bA]local bC,bD=bB.
Position,bB.Distance+au+0.01 for bE=bA+1,bw do local bF=bu[bE]if bF.Distance>bD
then break end local bG=bF.Position-bC if bG:Dot(bG)<=bz then local bH,bI=by(bA)
,by(bE)if bH~=bI then bx[bH]=bI end end end end local bA={}for bB,bC in bu do
local bD=by(bB)local bE=bA[bD]if not bE then bE={}bA[bD]=bE end table.insert(bE,
bC)end for bB,bC in bA do if#bC>=bv then table.insert(br,bC)end end end local bv
=function(bv,bw)local bx,by=math.huge,0 for bz,bA in br do local bB,bC=Vector3.
zero,0 for bD,bE in bA do local bF=bE.Root if bF and bF.Parent then bB+=bF.
Position bC+=1 end end if bC>0 then local bD=bB/bC local bE=(bD-bw).Magnitude if
bE<bx then bx,by=bE,bC end local bF=a2*(bD+Vector3.new(0,8,0))if-bF.Z>aj then
local bG=b(bF)local bH=string.format('HORDE x%d   %d studs',bC,math.round(bE))aO
.Text(bH,bG,az,1,aO.TextSize+2)end end end return bx,by end local bw={}local bx,
by={},{}local bz=false local bA=0 local bB,bC,bD=0,0 local bE=function(bE,bF,bG)
bE.LookedAt=bG if bE.Dirty and bG>=bE.NextRebuild then a_(bE)end local bH=bE.
Root if bH and#bE.Parts>0 then local bI=bH.Position local bJ=(bI-bF).Magnitude
if bJ>bw.MaxDistance then bE.Skip=bA+math.min(bJ-bw.MaxDistance,as)elseif bH.
Parent and bE.Model.Parent then bE.Position,bE.Distance=bI,bJ table.insert(bx,bE
)return end end aW(bE)end local bF=function()for bF=2,#bx do local bG=bx[bF]
local bH=bG.Distance local bI=bF-1 while bI>0 and bx[bI].Distance>bH do bx[bI+1]
=bx[bI]bI-=1 end if bI+1~=bF then bx[bI+1]=bG end end end ae.Connection(aa.
RenderStepped:Connect(function()local bG=ah['Visuals/Zombies/Enabled'].Value
local bH=ah['Visuals/Zombies/Highlight'].Value local bI=ah[
'Visuals/Zombies/Horde'].Value local bJ=ah['Visuals/Zombies/Special'].Value aO.
Begin()if not bG and not bH and not bI and not bJ then if not bz then for bK,bL
in aN do aX(bL)end table.clear(br)table.clear(bx)bz=true end return end bz=false
local bK=workspace.CurrentCamera if not bK then return end local bL=bK.
ViewportSize a2=bK.CFrame:Inverse()a3,a4=bL.X/2,bL.Y/2 a7=math.tan(math.rad(bK.
FieldOfView)/2)a6=a7*bL.X/math.max(bL.Y,1)a8,a9=math.sqrt(1+a6*a6),math.sqrt(1+
a7*a7)a5=a4/a7 bw.MaxDistance=ah['Visuals/Zombies/MaxDistance'].Value bw.
MaxCount=ah['Visuals/Zombies/MaxCount'].Value bw.Boxes=ah[
'Visuals/Zombies/Boxes'].Value bw.BoxColor,bw.BoxOpacity=be
'Visuals/Zombies/Boxes'bw.BoxStyle=ah['Visuals/Zombies/BoxStyle'].Value bw.
BoxFill=ah['Visuals/Zombies/BoxFill'].Value bw.Names=ah['Visuals/Zombies/Names']
.Value bw.NameColor,bw.NameOpacity=be'Visuals/Zombies/Names'bw.Skeleton=ah[
'Visuals/Zombies/Skeleton'].Value bw.SkeletonColor,bw.SkeletonOpacity=be
'Visuals/Zombies/Skeleton'bw.HighlightColor,bw.HighlightOpacity=be
'Visuals/Zombies/Highlight'bw.Type=ah['Visuals/Zombies/Type'].Value bw.Chase=ah[
'Visuals/Zombies/Chase'].Value bw.Distance=ah['Visuals/Zombies/Distance'].Value
bw.ChamsWalls=ah['Visuals/Zombies/ChamsWalls'].Value bw.Layout=ah[
'Visuals/Zombies/Layout'].Value local bM=ai.Character and ai.Character:
FindFirstChild'HumanoidRootPart'local bN=if bM then bM.Position else bK.CFrame.
Position local bO=os.clock()if bD then bA+=(bN-bD).Magnitude+(bO-bB)*ar+math.
max(bw.MaxDistance-bC,0)end bD,bB,bC=bN,bO,bw.MaxDistance bx,by=by,bx table.
clear(bx)for bP,bQ in by do if not bQ.Gone then bE(bQ,bN,bO)end end for bP in aM
do local bQ=a0(bP)if bQ.LookedAt~=bO and bA>=bQ.Skip then bE(bQ,bN,bO)end end
bF()if bJ then for bP,bQ in bx do if not bQ.Announced and#bQ.Type.Tags>0 then bQ
.Announced=true ad.Notify{Text=string.format('%s zombie nearby: %s  |  %d studs'
,table.concat(bQ.Type.Tags,', '),bQ.Model.Name,math.round(bQ.Distance)),Icon=
'info'}end end end if bI then if bO>=bs then bs=bO+at local bP=#br>0 bu(bx,ah[
'Visuals/Zombies/HordeSize'].Value)if not bP and#br>0 and bO-bt>=av then bt=bO
local bQ=0 for bR,bS in br do bQ=math.max(bQ,#bS)end ad.Notify{Text=string.
format('Horde nearby: %d zombies close together',bQ),Icon='info'}end end elseif#
br>0 then table.clear(br)end for bP=#bx,1,-1 do local bQ=bx[bP]if bP>bw.MaxCount
then aW(bQ)continue end local bR=bb(a2*bQ.Position)if not bH then aW(bQ)elseif
bR then aZ(bQ,bw)end if bG and bR then bq(bQ,bw,bO)end end if bI then bv(bw,bN)
end end))ad.OnCleanup(function()for bG,bH in aN do aY(bH)end table.clear(aN)
table.clear(aM)table.clear(br)table.clear(bx)table.clear(by)end)end end function
a.J()local aa=game:GetService'RunService'local ab=game:GetService'Players'local
ac=game:GetService'CollectionService'local ad=a.load'd'local ae=a.load'v'local
af=a.load'G'local ag=a.load'h'local ah=ad.Flags local ai=ab.LocalPlayer local aj
=0.25 local ak=250 local al=3 local ao=5 local ap=80 local aq={Weapons=Color3.
fromRGB(255,100,100),Ammo=Color3.fromRGB(255,205,80),Attachments=Color3.fromRGB(
90,210,255),Medical=Color3.fromRGB(90,235,140),Food=Color3.fromRGB(255,150,70),
Clothing=Color3.fromRGB(185,140,255),Other=Color3.fromRGB(200,210,225)}local ar=
{Rare=Color3.fromRGB(255,225,90),Special=Color3.fromRGB(255,95,200),Legacy=
Color3.fromRGB(255,120,40),Event=Color3.fromRGB(70,235,215)}local as,at,au=
'Entity Loot Node','Entity Loot Group','Entity Deployable'local av={Firearm=
'Weapons',Melee='Weapons',Explosive='Weapons',['Placed Explosive']='Weapons',
Detonator='Weapons',Ammo='Ammo',Attachment='Attachments',Medical='Medical',
Consumable='Food',Backpack='Clothing'}local aw={Accessory=true,Belt=true,Bottom=
true,Hat=true,Top=true,Vest=true}local ax={Rare='RareItem',Special='SpecialItem'
,Legacy='LegacyItem',Event='EventItem'}local az=function()local az={}local aA=
af(ah,ad.OnCleanup,0)local aB=function(aB)aB=string.gsub(tostring(aB),'<[^>]->',
'')aB=string.gsub(aB,'%s+',' ')return(string.match(aB,'^%s*(.-)%s*$'))end local
aC=function(aC,aD)local aE,aF,aG for aH,aI in debug.getupvalues(aD)do if type(aI
)=='table'then aE=aI end end for aH,aI in debug.getupvalues(aC)do if typeof(aI)
=='CFrame'then aF=aI elseif typeof(aI)=='Vector3'then aG=aI end end if not aE or
not aF or not aG then return end for aH,aI in aE do local aJ=aI:FindFirstChild
'TextLabel'local aK=aI.Position local aL=aF:PointToWorldSpace(Vector3.new(aK.X.
Scale*aG.X,0,aK.Y.Scale*aG.Z))if aJ and not az[aH]then az[aH]={Name=aB(aJ.Text),
Position=aL,Flat=true}end end end ae.NewThread(function()local aD while not aD
do for aE,aF in debug.getupvalues(ag.Libraries.Network.Add)do if type(aF)==
'table'and rawget(aF,'Add Map Marker')and rawget(aF,'Remove Map Marker')then aD=
aF break end end if not aD then task.wait(2)end end local aE,aF=aD[
'Add Map Marker'],aD['Remove Map Marker']local aG=function(aG,aH,...)pcall(
function()az[aG]={Name=aB(aH.MapText),Position=aH.WorldPosition,Flat=false}end)
return aE(aG,aH,...)end local aH=function(aH,...)az[aH]=nil return aF(aH,...)end
aD['Add Map Marker'],aD['Remove Map Marker']=aG,aH ad.OnCleanup(function()if aD[
'Add Map Marker']==aG then aD['Add Map Marker']=aE end if aD['Remove Map Marker'
]==aH then aD['Remove Map Marker']=aF end end)local aI,aJ=pcall(aC,aE,aF)if not
aI then warn('[Citadelle] event finder: could not read the map: '..tostring(aJ))
end end)local aD=function(aD,aE)local aF=aD.Position if aD.Flat then aF=Vector3.
new(aF.X,aE.CFrame.Position.Y,aF.Z)end local aG=ai.Character and ai.Character:
FindFirstChild'HumanoidRootPart'return aF,(aF-(if aG then aG.Position else aE.
CFrame.Position)).Magnitude end if aA.Ready then ae.Connection(aa.RenderStepped:
Connect(function()aA.Clear()local aE=ah['World/Events/Markers']local aF=
workspace.CurrentCamera if not aE.Value or not aF or not next(az)then return end
aA.Begin()local aG,aH=aE.Color.Value,1-aE.Color.Alpha for aI,aJ in az do local
aK,aL=aD(aJ,aF)local aM=aF:WorldToViewportPoint(aK)if aM.Z>0 then aA.Stack({{aJ.
Name,aG},{`{math.round(aL)} st`,aG}},aM.X,aM.Y,aH,true)end end end))end ae.
NewThread(function()while true do task.wait(0.5)local aE=workspace.CurrentCamera
if not ah['World/Events/List'].Value or not ad.EventCard or not aE then continue
end local aF={}for aG,aH in az do local aI,aJ=aD(aH,aE)table.insert(aF,{aH.Name,
`{math.round(aJ)} st`,nil,aJ})end table.sort(aF,function(aG,aH)return aG[4]<aH[4
]end)ad.EventCard:Set(if#aF>0 then{Rows=aF}else nil)end end)end return function(
aA)az()local aB=ag.Libraries.Entities local aC pcall(function()aC=ag.Configs.
ItemData end)local aD=function(aD)if not aD then return'Other'end if aD.SubType
=='Magazine'then return'Ammo'end if aD.EquipSlot and aw[aD.EquipSlot]then return
'Clothing'end return av[aD.Type]or'Other'end local aE=function(aE,aF,aG)if not
aG then return aF end local aH if aE then for aI,aJ in ax do if aE[aJ]then aH=aI
break end end end return(aH and ar[aH])or aq[aD(aE)]or aF end local aF=function(
aF,aG,aH)if not aH[aD(aF)]then return false end local aI=false if aF then for aJ
,aK in ax do if aF[aK]then aI=true if aG[aJ]then return true end end end end
return not aI and aG.Normal==true end local aG=function()local aG={}for aH in
string.gmatch(string.lower(ah['World/Loot/Watchlist'].Value or''),'[^,]+')do
local aI=string.match(aH,'^%s*(.-)%s*$')if aI~=''then table.insert(aG,aI)end end
return aG end local aH=function(aH,aI)local aJ=string.lower(aH)for aK,aL in aI
do if string.find(aJ,aL,1,true)then return true end end return false end local
aI={[as]={},[at]={},[au]={}}for aJ,aK in aI do local aL=function(aL)if aL:
IsDescendantOf(workspace)then aK[aL]=true end end for aM,aN in ac:GetTagged(aJ)
do aL(aN)end ae.Connection(ac:GetInstanceAddedSignal(aJ):Connect(aL))ae.
Connection(ac:GetInstanceRemovedSignal(aJ):Connect(function(aM)aK[aM]=nil end))
end local aJ=function(aJ)local aK=aB:Find(aJ)if aK and not aK.Destroyed and aK.
GetState then return aK end return nil end local aK=function(aK)if aK:IsA
'BasePart'then return aK end if aK:IsA'Model'then return aK.PrimaryPart or aK:
FindFirstChildWhichIsA('BasePart',true)end return nil end local aL=function(aL)
local aM=aC and aC[aL]return aM and aM.DisplayName or aL,aM end local aM={}
pcall(function()for aN,aO in aC do if type(aO)=='table'and type(aO.
DeployableModelName)=='string'and aO.DisplayName then aM[aO.DeployableModelName]
=aO.DisplayName end end end)local aN,aO={},0 local aQ={}local aT=function(aT,aU,
aV,aW,aX,aY,aZ)aO+=1 local a_=aN[aO]if not a_ then a_={}aN[aO]=a_ end a_.Part,a_
.Label,a_.Color,a_.Opacity,a_.Distance,a_.Loot=aT,aU,aV,aW,aX,aY a_.Watched=aZ==
true end local aU=function(aU)local aV=ah[aU]return aV.Color.Value,1-aV.Color.
Alpha end local aV=function()aO=0 local aV=ah['World/Loot/Enabled'].Value local
aW=aV and ah['World/Loot/Containers'].Value local aX=aV and ah[
'World/Loot/Items'].Value local aY=ah['World/Deployables'].Value local aZ=ah[
'World/Loot/Alert'].Value local a_=ah['World/Corpses'].Value if not(aW or aX or
aY or a_ or aZ)then return end local a0=workspace.CurrentCamera local a1=ai.
Character and ai.Character:FindFirstChild'HumanoidRootPart'local a2=if a1 then
a1.Position elseif a0 then a0.CFrame.Position else nil if not a2 then return end
local a3=ah['World/Loot/MaxDistance'].Value local a4=ah['World/Loot/AlertRange']
.Value local a5=ah['World/Loot/Rarity'].Value or{}local a6=ah[
'World/Loot/Category'].Value or{}if aX or aZ then local a7=math.max(if aX then
a3 else 0,if aZ then a4 else 0)local a8,a9=aU'World/Loot/Items'local b=ah[
'World/Loot/CategoryColors'].Value local ba=aG()local bb=ah[
'World/Loot/WatchColor'].Value local bc,bd={},0 for be in aI[as]do if not be:IsA
'BasePart'or(be.Position-a2).Magnitude>a7+10 then continue end local bf=aJ(be)
local bg=bf and bf:GetState'DrawItems'if type(bg)~='table'then continue end
local bh=bf.LootModels or{}for bi,bj in bg do if type(bj)~='table'or type(bj.
Name)~='string'then continue end local bk=bh[bi]if bk and not bk.Parent then
continue end local bl=bk and bk.PrimaryPart or be local bm=(bl.Position-a2).
Magnitude local bn,bo=aL(bj.Name)local bp=aH(bn,ba)if not bp and not aF(bo,a5,a6
)then continue end if aX and bm<=a3 then local bq=if bp then bb else aE(bo,a8,b)
aT(bl,if bj.BagEmpty==true then bn..' (empty)'else bn,bq,a9,bm,true,bp)end if aZ
and bm<=a4 then local bq=tostring(bf.Id)..tostring(bi)if not aQ[bq]then aQ[bq]=
true if#bc<al then table.insert(bc,`{bn} nearby ({math.floor(bm)} studs)`)else
bd+=1 end end end end end for be,bf in bc do ad.Notify{Text=bf,Icon='search'}end
if bd>0 then ad.Notify{Text=`{bd} more items nearby`,Icon='search'}end end if aW
then local a7,a8=aU'World/Loot/Containers'for a9 in aI[at]do local b=a9:IsA
'Model'and a9.PrimaryPart if not b then continue end local ba=(b.Position-a2).
Magnitude local bb=ba<=a3 and aJ(a9)if not bb then continue end local bc=bb.
Interactable local bd=bc and bc.VicinityTitle or'Container'if bb:GetState
'Locked'==true then bd..=' (locked)'end aT(b,bd,a7,a8,ba,true)end end if aY then
local a7,a8=aU'World/Deployables'for a9 in aI[au]do local b=aK(a9)if not b then
continue end local ba=(b.Position-a2).Magnitude if ba<=a3 and aJ(a9)then aT(b,aM
[a9.Name]or(aL(a9.Name)),a7,a8,ba)end end end local a7=a_ and workspace:
FindFirstChild'Corpses'if a7 then local a8,a9=aU'World/Corpses'for b,ba in a7:
GetChildren()do local bb=aK(ba)if not bb then continue end local bc=(bb.Position
-a2).Magnitude if bc<=a3 then aT(bb,if ab:FindFirstChild(ba.Name)then`{ba.Name}'s body`
else'Corpse',a8,a9,bc)end end end for a8=aO+1,#aN do aN[a8].Part=nil end local
a8=table.move(aN,1,aO,1,{})table.sort(a8,function(a9,b)if a9.Watched~=b.Watched
then return a9.Watched end return a9.Distance<b.Distance end)table.move(a8,1,aO,
1,aN)end ae.NewThread(function()while true do local aW,aX=pcall(aV)if not aW
then aO=0 warn('[Citadelle] loot ESP:',aX)end task.wait(aj)end end)local aW=af(
ah,ad.OnCleanup,0)if not aW.Ready then warn
[[[Citadelle] loot ESP: this executor has no DrawingImmediate, nothing will be drawn]]
return end ad.OnCleanup(function()aO=0 table.clear(aN)end)local aX={}local aY,aZ
={},0 local a_=function(a_,a0,a1)a_.Used+=1 local a2=a_.Lines[a_.Used]if not a2
then a2={}a_.Lines[a_.Used]=a2 end a2[1],a2[2]=a0,a1 end local a0=function(a0,a1
,a2,a3,a4,a5)local a6 local a7,a8=a0.X,a0.Y for a9=1,aZ do local b=aY[a9]if math
.abs(b.X-a7)<ap and math.abs(b.Y-a8)<a5 then a6=b break end end if not a6 then
aZ+=1 a6=aY[aZ]if not a6 then a6={Lines={}}aY[aZ]=a6 end a6.X,a6.Y,a6.Used,a6.
Extra,a6.Opacity=a7,a8,0,0,a4 end if a6.Used<ao then a_(a6,`{a1.Label} [{math.
floor(a2)}]`,a3)else a6.Extra+=1 end end ae.Connection(aa.RenderStepped:Connect(
function()aW.Clear()local a1=workspace.CurrentCamera if aO==0 or not a1 then
return end aW.Begin()local a2=ah['World/Loot/Names'].Value local a3=ah[
'World/Loot/MaxDistance'].Value local a4=ai.Character and ai.Character:
FindFirstChild'HumanoidRootPart'local a5=if a4 then a4.Position else a1.CFrame.
Position local a6=a1.ViewportSize local a7=a1.CFrame:Inverse()local a8,a9=a6.X/2
,a6.Y/2 local b=a9/math.tan(math.rad(a1.FieldOfView)/2)local ba=0 for bb=1,aO do
if ba>=ak then break end local bc=aN[bb]local bd=bc.Part if not bd or not bd:
IsDescendantOf(workspace)then continue end local be=bd.Position local bf=a7*be
local bg=-bf.Z if bg<=0.1 then continue end local bh,bi=a8+bf.X/bg*b,a9-bf.Y/bg*
b if bh<0 or bh>a6.X or bi<0 or bi>a6.Y then continue end ba+=1 local bj=aX[ba]
if not bj then bj={}aX[ba]=bj end bj.Mark,bj.Point=bc,Vector2.new(bh,bi)bj.
Distance=(be-a5).Magnitude bj.Opacity=bc.Opacity*aW.Fade(bj.Distance,a3)end for
bb=ba,1,-1 do local bc=aX[bb]aW.Dot(bc.Point.X,bc.Point.Y,bc.Mark.Color,bc.
Opacity)end aZ=0 for bb=1,ba do local bc=aX[bb]local bd=bc.Mark if a2 or not bd.
Loot then a0(bc.Point,bd,bc.Distance,bd.Color,bc.Opacity,aW.TextSize*2.5)end end
for bb=aZ,1,-1 do local bc=aY[bb]if bc.Extra>0 then a_(bc,`+{bc.Extra} more`,
Color3.fromRGB(210,210,210))end aW.Stack(bc.Lines,bc.X,bc.Y-5,bc.Opacity,true,bc
.Used)end end))end end function a.K()local aa=game:GetService'RunService'local
ab=game:GetService'Lighting'local ac=a.load'd'local ad=a.load'v'local ae=a.load
'h'local af=ac.Flags local ag=Color3.new(1,1,1)return function(ah)local ai=ae.
Libraries.Lighting local aj=ae.Libraries.Cameras local ak=ae.Libraries.
UserSettings local al={}local ao=0 local ap=function(ap,aq,ar)local as=al[ap]if
not as then as={}al[ap]=as end local at=ap[aq]local au=as[aq]if not au then au={
Original=at}as[aq]=au elseif at~=au.Written then au.Original=at end if type(ar)
=='function'then ar=ar(au.Original)end if at~=au.Written or ar~=au.Asked then if
at~=ar then ap[aq]=ar at=ap[aq]end au.Written,au.Asked=at,ar end au.Frame=ao end
local aq=function(aq,ar,as)pcall(function()if aq[ar]==as.Written then aq[ar]=as.
Original end end)al[aq][ar]=nil if next(al[aq])==nil then al[aq]=nil end end
local ar=function()for ar,as in al do for at,au in as do if au.Frame~=ao then
aq(ar,at,au)end end end end local as=function()for as,at in al do for au,av in
at do aq(as,au,av)end end end local at=function(at)ap(at,'Enabled',false)end
local au={BlurEffect='World/NoBlur',DepthOfFieldEffect='World/NoBlur',
BloomEffect='World/NoBloom',SunRaysEffect='World/NoSunRays'}local av={
'WaterBlur','UnderWater'}local aw={'FP Camera FoV','TP Camera FoV'}local ax={}
local az=function()ax[1],ax[2]=ab,workspace.CurrentCamera for az=1,2 do local aA
=ax[az]if aA then for aB,aC in aA:GetChildren()do local aD=au[aC.ClassName]if aD
and af[aD].Value then at(aC)end end end end end local aA local aB=function()
local aB,aC,aD=pcall(function()return debug.getupvalue(ai.SetMode,1),debug.
getupvalue(ai.SetMode,2)end)if aB and(aC==nil or type(aC)=='number')and(aD==nil
or type(aD)=='string')then return true,aC,aD end return false end local aC=
function()local aC,aD,aE=aB()local aF=af['World/CustomTime'].Value and(af[
'World/TimeOfDay'].Value*60)%1440 or nil if not aC or aE~=nil then aA=nil return
end if aF and aD~=aF then ai:SetMode(nil,aF)aA=aF elseif not aF and aA and aD==
aA then ai:SetMode(nil,nil)aA=nil end end local aD=function()local aD=aj:
GetCamera'Character'if not aD then return end local aE,aF local aG,aH=pcall(
debug.getupvalue,aD.GetAnimationSpringValue,1)if aG and type(aH)=='table'and
type(aH.SnapTo)=='function'then aE=aH end local aI,aJ=pcall(debug.getupvalues,aD
.Flinch)if aI then for aK,aL in aJ do if type(aL)=='table'and typeof(rawget(aL,
'p'))=='Vector3'and typeof(rawget(aL,'v'))=='Vector3'then aF=aL end end end
return aE,aF end local aE,aF aa:BindToRenderStep('Citadelle No Shake',9,function
()local aG,aH=af['World/NoShake'].Value,af['Misc/Actions/NoFlinch'].Value if not
aG and not aH then return end if not aE or not aF then aE,aF=aD()end if aE and
aG then aE:SnapTo()end if aF then aF.p=Vector3.zero aF.v=Vector3.zero end end)
local aG=false ad.NewThread(function()while true do local aH=af[
'Visuals/Players/Map'].Value if aH~=aG then local aI,aJ=pcall(function()local aI
=ae.Interface.Map if aH then aI:EnableGodview()else aI:DisableGodview()end end)
if aI then aG=aH else warn('[Citadelle] players on map: '..tostring(aJ))task.
wait(5)end end task.wait(0.5)end end)ac.OnCleanup(function()if aG then pcall(
function()ae.Interface.Map:DisableGodview()end)end end)local aH={
'World/Fullbright','World/NoShadows','World/CustomTime','World/NoFog',
'World/Fog/Custom','World/SkyColor','World/NoClouds','World/Clouds/Custom',
'World/NoSunMoon','World/ColorTint','World/NoBlur','World/NoBloom',
'World/NoSunRays','World/NoWater','World/NoDamageFlash','World/FOV/Enabled'}
local aI={'World/Exposure','World/Brightness','World/Contrast',
'World/Saturation'}local aJ=function()for aJ,aK in aH do if af[aK].Value then
return true end end for aJ,aK in aI do if af[aK].Value~=0 then return true end
end return false end local aK,aL,aM,aN,aO=0,0,0,0,0 local aQ,aT=ag local aU=
function(aU)return aU:Lerp(aQ,aK)end local aV=function(aV)return math.max(aV,2*
aK)end local aW=function(aW)return aW+(math.max(aW,0)-aW)*aK+aL end local aX=
function(aX)return aX+(math.max(aX,0)-aX)*aK+aM end local aY=function(aY)return
aY+(math.min(aY,0)-aY)*aK+aN end local aZ=function(aZ)return if aT.Value then aT
.Color.Value else aZ:Lerp(ag,aK)end local a_=function(a_)return math.clamp(a_+aO
,-1,1)end local a0=function(a0)local a1=af['World/Fullbright']aK=if a1.Value
then af['World/Fullbright/Strength'].Value/100 else 0 aL=af['World/Exposure'].
Value if a1.Value then aQ=a1.Color.Value ap(ab,'Ambient',aU)ap(ab,
'OutdoorAmbient',aU)ap(ab,'Brightness',aV)end if a1.Value or aL~=0 then ap(ab,
'ExposureCompensation',aW)end if not a0 then return end aM=af['World/Brightness'
].Value aN=af['World/Contrast'].Value aO=af['World/Saturation'].Value aT=af[
'World/ColorTint']if a1.Value or aM~=0 then ap(a0,'Brightness',aX)end if a1.
Value or aN~=0 then ap(a0,'Contrast',aY)end if a1.Value or aT.Value then ap(a0,
'TintColor',aZ)end if aO~=0 then ap(a0,'Saturation',a_)end end local a1=function
()local a1=ab:FindFirstChildOfClass'Atmosphere'local a2=af['World/NoFog'].Value
if a2 then ap(ab,'FogEnd',1e6)ap(ab,'FogStart',1e6)end if a1 then if a2 then ap(
a1,'Density',0)ap(a1,'Haze',0)elseif af['World/Fog/Custom'].Value then ap(a1,
'Density',af['World/Fog/Density'].Value/100)ap(a1,'Haze',af['World/Fog/Haze'].
Value)end local a3=af['World/SkyColor']if a3.Value then ap(a1,'Color',a3.Color.
Value)ap(a1,'Decay',a3.Color.Value)end end local a3=workspace.Terrain:
FindFirstChildOfClass'Clouds'if a3 then local a4=af['World/Clouds/Custom']if af[
'World/NoClouds'].Value then ap(a3,'Enabled',false)elseif a4.Value then ap(a3,
'Enabled',true)ap(a3,'Cover',af['World/Clouds/Cover'].Value/100)ap(a3,'Density',
af['World/Clouds/Density'].Value/100)ap(a3,'Color',a4.Color.Value)end end if af[
'World/NoSunMoon'].Value then local a4=ab:FindFirstChildOfClass'Sky'if a4 then
ap(a4,'CelestialBodiesShown',false)end end end local a2={ColorCorrectionEffect={
ColorCorrection=true,ColorCorrectionEffect=true},BlurEffect={Blur=true,
BlurEffect=true}}local a3=function(a3)for a4,a5 in ab:GetChildren()do local a6=
a2[a5.ClassName]if a6 and a6[a5.Name]and a5~=a3 then at(a5)end end end aa:
BindToRenderStep('Citadelle Lighting',Enum.RenderPriority.Last.Value,function()
if next(al)==nil and not aA and not aJ()then return end ao+=1 if aA or af[
'World/CustomTime'].Value then pcall(aC)end local a4=ab:FindFirstChild
'ColorCorrection'a0(a4)a1()if af['World/NoShadows'].Value then ap(ab,
'GlobalShadows',false)end if af['World/CustomTime'].Value and aA then ap(ab,
'ClockTime',aA/60)end if af['World/NoBlur'].Value or af['World/NoBloom'].Value
or af['World/NoSunRays'].Value then az()end if af['World/NoDamageFlash'].Value
then a3(a4)end if af['World/NoWater'].Value then for a5,a6 in av do local a7=ab:
FindFirstChild(a6)if a7 and a7:IsA'PostEffect'then at(a7)end end end if af[
'World/FOV/Enabled'].Value then local a5=af['World/FOV/Amount'].Value for a6,a7
in aw do local a8=ak:GetSettingConfig(a7)if type(a8)=='table'and type(a8.Value)
=='number'then ap(a8,'Value',a5)end end end ar()end)local a4=1 local a5 local a6
,a7 local a8 local a9=function()local a9=aj:GetCamera'Character'if not a9 or aj:
GetCurrent()~=a9 then return nil end if a9.Step~=a7 then a7,a6=a9.Step,nil for b
,ba in debug.getupvalues(a9.Step)do if type(ba)=='table'and type(rawget(ba,
'Pitch'))=='number'and type(rawget(ba,'Yaw'))=='number'then a6=ba break end end
end return a6,a9 end local b=function(b,ba)local bb,bc=pcall(function()local bb=
(ak:GetSetting'Camera Aim Sensitivity'or 75)/100 local bc=if b.FirstPerson then
ak:GetSetting'FP Camera FoV'or 75 else ak:GetSetting'TP Camera FoV'or 70 local
bd=math.clamp(math.tan(math.rad(ba)/2)/math.tan(math.rad(bc)/2),0,1)local be=
math.clamp((a4-1)*2,0,1)return(1-(1-bb)*be)*bd end)return if bb then bc else 1/
a4 end aa:BindToRenderStep('Citadelle Zoom Restore',Enum.RenderPriority.First.
Value,function()if a8 then local ba=a8 a8=nil local bb=a9()if bb==ba[1]then
local bc,bd=bb.Yaw-ba[2],bb.Pitch-ba[3]if(bc~=0 or bd~=0)and math.abs(bc)<1 and
math.abs(bd)<1 then bb.Yaw=ba[2]+bc*ba[4]bb.Pitch=ba[3]+bd*ba[4]end end end if
a5 then a5.Camera.FieldOfView=a5.FieldOfView a5=nil ae.ZoomReal=nil end end)aa:
BindToRenderStep('Citadelle Zoom',Enum.RenderPriority.Last.Value,function(ba)
local bb=if af['World/Zoom/Enabled'].Value and not ae.SpectateTarget then af[
'World/Zoom/Amount'].Value else 1 a4+=(bb-a4)*(1-math.exp(-14*ba))if af[
'World/Zoom/Transition'].Value=='Instant'or math.abs(bb-a4)<0.005 then a4=bb end
local bc=bb>1 local bd=workspace.CurrentCamera if a4>1.001 and bd then a5={
Camera=bd,FieldOfView=bd.FieldOfView}ae.ZoomReal=bd.FieldOfView bd.FieldOfView=
math.deg(2*math.atan(math.tan(math.rad(bd.FieldOfView)/2)/a4))local be=ae.
Classes.Players.get()local bf=be and be.Character local bg=bf and(bf.Zooming or(
bf.BinocularsEnabled or'')~='')if bc and not bg then local bh,bi=a9()if bh then
a8={bh,bh.Yaw,bh.Pitch,b(bi,bd.FieldOfView)}end end end end)ac.OnCleanup(
function()aa:UnbindFromRenderStep'Citadelle Zoom Restore'aa:UnbindFromRenderStep
'Citadelle Zoom'if a5 then a5.Camera.FieldOfView=a5.FieldOfView a5=nil end a8=
nil ae.ZoomReal=nil end)ac.OnCleanup(function()aa:UnbindFromRenderStep
'Citadelle Lighting'aa:UnbindFromRenderStep'Citadelle No Shake'as()local ba,bb,
bc=aB()if aA and ba and bc==nil and bb==aA then pcall(ai.SetMode,ai,nil,nil)end
aA=nil end)end end function a.L()local aa=game:GetService'RunService'local ab=a.
load'd'local ac=a.load'h'local ad=a.load'p'local ae=ab.Flags local af=
'Citadelle Cosmetics'local ag=0.9995 local ah={'Head','LowerTorso','UpperTorso',
'RightUpperArm','RightLowerArm','RightHand','LeftUpperArm','LeftLowerArm',
'LeftHand','RightUpperLeg','RightLowerLeg','RightFoot','LeftUpperLeg',
'LeftLowerLeg','LeftFoot'}return function(ai)local aj={Body={},Gun={},Hidden={},
Outfit={}}local ak=function(ak,al)local ao=ak[al]local ap=al.Transparency if not
ao then local aq=if ak==aj.Outfit or ak==aj.Hidden then aj.Body[al]else nil ao={
Transparency=if aq then aq.Transparency else ap}if ak~=aj.Hidden and ak~=aj.
Outfit and al:IsA'BasePart'then ao.Color,ao.Material=al.Color,al.Material end ak
[al]=ao ao.Gone=al.Destroying:Connect(function()ak[al]=nil if ao.Mesh then ad.
Bared[ao.Mesh]=nil end end)elseif ap~=ao.Wrote then ao.Transparency=ap end
return ao,ap end local al=function(al)local ao=al.Mesh if ao and ad.Bared[ao]
then ao.TextureId=ad.Bared[ao]ad.Bared[ao]=nil end al.Mesh=nil end local ao=
function(ao,ap,aq)ao[ap]=nil aq.Gone:Disconnect()al(aq)if ap.Parent then pcall(
function()if aq.Shown or ap.Transparency==aq.Wrote then ap.Transparency=aq.
Transparency end if aq.Color then ap.Color,ap.Material=aq.Color,aq.Material end
if aq.TextureID then ap.TextureID=aq.TextureID end if aq.Removed then for ar,as
in aq.Removed do as.Parent=ap end end end)end end local ap=function(ap)for aq,ar
in ap do ao(ap,aq,ar)end end local aq=function(aq,ar,as,at,au,av)local aw=aj.
Outfit[ar]if(not aq[ar]and not ar.Parent)or(aw and not aw.Shown)then return end
local ax,az=ak(aq,ar)if ax.Transparency>=0.99 then ax.Wrote=nil return end if ar
.Color~=as then ar.Color=as end if ar.Material~=at then ar.Material=at end local
aA=math.max(ax.Transparency,au)if az~=ax.Wrote or aA~=ax.Asked then ar.
Transparency=aA ax.Wrote,ax.Asked=ar.Transparency,aA end if not av and ax.Plain
then ax.Plain=nil pcall(function()if ax.TextureID then ar.TextureID=ax.TextureID
end for aB,aC in ax.Removed or{}do aC.Parent=ar end al(ax)end)ax.TextureID,ax.
Removed=nil,nil end if av and not ax.Plain and not ar:IsA'MeshPart'then ax.Plain
,ax.Mesh=true,ar:FindFirstChildOfClass'SpecialMesh'elseif av and not ax.Plain
then ax.Plain,ax.Removed=true,{}if ar.TextureID~=''then ax.TextureID=ar.
TextureID pcall(function()ar.TextureID=''end)end for aB,aC in ar:GetChildren()do
if aC:IsA'SurfaceAppearance'then table.insert(ax.Removed,aC)aC.Parent=nil end
end end local aB=ax.Mesh if aB and aB.TextureId~=''then if not aB:GetAttribute
'OriginalTextureId'then aB:SetAttribute('OriginalTextureId',aB.TextureId)end ad.
Bared[aB]=aB.TextureId aB.TextureId=''end end local ar=function(ar,as,at)local
au=aj.Gun[ar]if not au and not ar.Parent then return end local av=au and au.
Wrote local aw,ax=ak(aj.Gun,ar)if ax~=av then local az=aj.Gun[ar.Parent]if az
and ax==az.Wrote then aw.Transparency=az.Transparency end end if aw.Transparency
>=0.99 then aw.Wrote=nil return end local az=if at then ag else math.max(aw.
Transparency,as)if ax~=aw.Wrote or az~=aw.Asked then ar.Transparency=az aw.Wrote
,aw.Asked=ar.Transparency,az end end local as=function(as,at,au)local av,aw=ak(
at or aj.Hidden,as)if aw~=av.Wrote then as.Transparency=au or 1 av.Wrote=as.
Transparency end end local at={}local au=function(au)local av=at[au]if av and av
.Added then av.Added:Disconnect()av.Removing:Disconnect()end at[au]=nil end
local av=function(av,aw)local ax=at[av]if not ax or ax.Folder~=aw or ax.Dirty
then au(av)ax={Folder=aw,Items={},Parts={},Textures={},Dirty=false}at[av]=ax if
aw then local az=function(az)if az:IsA'BasePart'or az:IsA'Decal'then ax.Dirty=
true end end for aA,aB in aw:GetDescendants()do if aB:IsA'BasePart'then table.
insert(ax.Items,aB)table.insert(ax.Parts,aB)elseif aB:IsA'Decal'then table.
insert(ax.Items,aB)if aB:IsA'Texture'then table.insert(ax.Textures,aB)end end
end ax.Added=aw.DescendantAdded:Connect(az)ax.Removing=aw.DescendantRemoving:
Connect(az)end end return ax.Items,ax.Parts,ax.Textures end local aw local ax,az
local aA=function()if aw then aw.Folder:Destroy()aw=nil end end local aB=
10596556692 local aC=180 local aD={}local aE={}local aF=400 local aG=function(aG
)if aE[aG]then return end aE[aG]=true task.spawn(function()local aH,aI=pcall(
function()return game:GetObjects('rbxassetid://'..aG)end)if not aH or type(aI)~=
'table'then aH,aI=pcall(function()return{game:GetService'InsertService':
LoadAsset(aG)}end)end local aJ=Instance.new'Model'local aK=0 if aH and type(aI)
=='table'then for aL,aM in aI do for aN,aO in aM:GetDescendants()do if aO:IsA
'LuaSourceContainer'then aO:Destroy()end end local aN=aM:GetDescendants()table.
insert(aN,aM)for aO,aQ in aN do if aQ:IsA'BasePart'and aQ.Name~=
'HumanoidRootPart'and aQ.Transparency<0.99 and aK<aF then local aT=aQ:Clone()aT:
ClearAllChildren()for aU,aV in aQ:GetChildren()do if aV:IsA'SpecialMesh'or aV:
IsA'SurfaceAppearance'or aV:IsA'Texture'or aV:IsA'Decal'then aV:Clone().Parent=
aT end end aT.Parent=aJ aK+=1 end end pcall(function()aM:Destroy()end)end end if
aK==0 then aD[aG]=false warn(`[Citadelle] costume: asset {aG} gave no parts`)aJ:
Destroy()else local aL,aM=aJ:GetBoundingBox()local aN local aO local aQ=0 for aT
,aU in aJ:GetChildren()do for aV,aW in aU:GetChildren()do if aW:IsA'Decal'then
local aX=string.lower(aW.Name)local aY=if aX=='face'then 3 elseif string.lower(
aU.Name)=='head'and aW.Face==Enum.NormalId.Front then 2 else 0 if aY>aQ then
local aZ=aL:VectorToObjectSpace(aU.CFrame:VectorToWorldSpace(Vector3.
FromNormalId(aW.Face)))aZ=Vector3.new(aZ.X,0,aZ.Z)if aZ.Magnitude>0.5 then aQ,aN
,aO=aY,aZ.Unit,aU end end end end end if not aO then local aT=-math.huge for aU,
aV in aJ:GetChildren()do local aW=aL:ToObjectSpace(aV.CFrame).Position.Y if aV:
IsA'BasePart'and aW>aT then aT,aO=aW,aV end end end if aO then aO:SetAttribute(
'CitadelleFace',true)end aD[aG]={Model=aJ,Frame=aL,Size=aM,Count=aK,Id=aG,Facing
=aN}end end)end local aH={LeftUpperArm=true,LeftLowerArm=true,LeftHand=true,
RightUpperArm=true,RightLowerArm=true,RightHand=true,LeftUpperLeg=true,
LeftLowerLeg=true,LeftFoot=true,RightUpperLeg=true,RightLowerLeg=true,RightFoot=
true}local aI=function(aI,aJ)local aK=aD[aB]if aK==nil then aG(aB)return nil,
'loading',true elseif not aK then return nil,'the model would not load'end for
aL,aM in{'UpperTorso','LowerTorso','Head','LeftFoot','RightFoot'}do if not aJ[aM
]then return nil,'the character has no '..aM end end local aL,aM,aN=aJ.
UpperTorso,aJ.LowerTorso,aJ.Head local aO=Instance.new'Folder'aO.Name=
'Citadelle Costume'local aQ={For=aI,Folder=aO,Parts={}}local aT=function(aT)
return aL.CFrame:PointToObjectSpace(aT)end local aU=math.huge for aV,aW in{aJ.
LeftFoot,aJ.RightFoot}do aU=math.min(aU,aT(aW.Position-aW.CFrame.UpVector*(aW.
Size.Y/2)).Y)end local aV=aT(aN.Position+aN.CFrame.UpVector*(aN.Size.Y/2)).Y
local aW=(aV-aU)*ae['Cosmetics/Steve/Size'].Value/math.max(aK.Size.Y,0.01)local
aX=CFrame.new(aT(aM.Position).X,(aV+aU)/2+ae['Cosmetics/Steve/Height'].Value,aT(
aM.Position).Z)local aY=aK.Model:Clone()local aZ,a_,a0,a1=(CFrame.identity)if aK
.Facing then aZ=CFrame.lookAt(Vector3.zero,aK.Facing):Inverse().Rotation end aZ
*=CFrame.Angles(0,math.rad(if aK.Facing then 0 else aC),0)for a2,a3 in aY:
GetChildren()do if a3:IsA'BasePart'and a3:GetAttribute'CitadelleFace'then a0,a_,
a1=a3,aK.Frame:ToObjectSpace(a3.CFrame),a3.Size/2*1.2 end end local a2=function(
a2)if not a0 then return false end if a2==a0 then return true end local a3=a_:
PointToObjectSpace(aK.Frame:ToObjectSpace(a2.CFrame).Position)return math.abs(a3
.X)<=a1.X and math.abs(a3.Y)<=a1.Y and math.abs(a3.Z)<=a1.Z end local a3={}for
a4,a5 in aJ do table.insert(a3,{Name=a4,Part=a5,Half=a5.Size/2})end for a4,a5 in
aY:GetChildren()do if a5:IsA'BasePart'then local a6=aK.Frame:ToObjectSpace(a5.
CFrame)a5.Anchored,a5.CanCollide,a5.CanQuery,a5.CanTouch=false,false,false,false
a5.Massless,a5.CastShadow=true,false if a2(a5)then local a7=aZ*(a6.Position-a_.
Position)a6=CFrame.new(a_.Position+a7)*(aZ*a6.Rotation)end a5.Size=a5.Size*aW a5
.CFrame=aL.CFrame*aX*(CFrame.new(a6.Position*aW)*a6.Rotation)for a7,a8 in a5:
GetChildren()do if a8:IsA'SpecialMesh'and a8.MeshType==Enum.MeshType.FileMesh
then a8.Scale*=aW a8.Offset*=aW end end local a7,a8=aL,math.huge local a9=
'UpperTorso'for b,ba in a3 do local bb=ba.Part.CFrame:PointToObjectSpace(a5.
Position)local bc=Vector3.new(math.max(math.abs(bb.X)-ba.Half.X,0),math.max(math
.abs(bb.Y)-ba.Half.Y,0),math.max(math.abs(bb.Z)-ba.Half.Z,0))local bd=bc.
Magnitude*1000+bb.Magnitude if bd<a8 then a7,a8,a9=ba.Part,bd,ba.Name end end a5
.Parent=aO local b=Instance.new'WeldConstraint'b.Part0,b.Part1=a7,a5 b.Parent=a5
table.insert(aQ.Parts,{Part=a5,Mirror=if aH[a9]then a7 else aN})end end aY:
Destroy()return aQ end local aJ=function(aJ,aK)for aL,aM in aK do as(aM)local aN
=aL=='Head'and aM:FindFirstChild'Face'if aN then as(aN,nil,ag)end end for aL,aM
in av('Hair',aJ:FindFirstChild'Hair')do as(aM,nil,ag)end for aL,aM in av(
'Equipment',aJ:FindFirstChild'Equipment')do as(aM)end end local aK local aL=
function(aL)return type(aL)=='string'and aK.Slots[(string.gsub(aL,'%d+$',''))]==
true end local aM=function(aM)local aN=aK.For local aO=if aM then table.clone(aK
.Limbs)else{}local aQ,aT,aU=aM and aK.Hat,aM and aK.Hair,aM and aK.Face local aV
,aW=aN:FindFirstChild'Equipment',aN:FindFirstChild'Hair'for aX,aY in if aV then
aV:GetChildren()else{}do local aZ=aY:GetAttribute'EquipSlot'if aM and aL(aZ)then
continue end if aY:IsA'Model'then for a_,a0 in if string.find(aY.Name,
'3D Clothing',1,true)then aY:GetChildren()else{aY}do if a0:GetAttribute
'HidesLimb'and a0.PrimaryPart then aO[a0.PrimaryPart.Name]=true end end end
local a_=aK.Hides[aY:GetAttribute'ItemName'or aY.Name]aQ=aQ or aZ=='Hat'aT=aT or
(a_ and a_.Hair)aU=aU or(a_ and a_.Face)end local aX=aQ and aW and aW:
GetAttribute'VisibleUnderHats'return{Limbs=aO,Hair=(aT or(aQ and not aX))==true,
Face=aU==true}end local aN=function(aN,aO,aQ)local aT=aN.Parent==aK.For local aU
=if aT then aQ.Limbs[aN.Name]elseif aN:IsA'Decal'then aQ.Face else aQ.Hair aO.
Transparency=if not aU then 0 elseif aT then 0.999 else 1 local aV=aj.Body[aN]if
aV then aV.Transparency,aV.Wrote=aO.Transparency,aO.Transparency end end local
aO=function(aO,aQ)local aT,aU,aV=aK.For,aM(false),aM(true)local aW,aX=aK.Forced,
{}aK.Gear,aK.HairItems,aK.Forced,aK.Covered=aO,aQ,aX,{}for aY,aZ in{aU.Limbs,aV.
Limbs}do for a_ in aZ do local a0=aT:FindFirstChild(a_)if a0 and aU.Limbs[a_]~=
aV.Limbs[a_]then aX[a0]=aV.Limbs[a_]==true end end end if aU.Hair~=aV.Hair then
for aY,aZ in aQ do if aZ:IsA'BasePart'then aX[aZ]=aV.Hair end end end local aY=
aU.Face~=aV.Face and aT:FindFirstChild'Head'local aZ=aY and aY:FindFirstChild
'Face'if aZ then aX[aZ]=aV.Face end for a_,a0 in aW do local a1=aj.Outfit[a_]if
a1 and aX[a_]~=a0 then if a1.Shown then aN(a_,a1,aU)end ao(aj.Outfit,a_,a1)end
end local a_=aT:FindFirstChild'Equipment'for a0,a1 in aO do local a2=a1 while a2
.Parent and a2.Parent~=a_ do a2=a2.Parent end if aL(a2:GetAttribute'EquipSlot')
then table.insert(aK.Covered,a1)end end end local aQ=function(aQ)local aT,aU=ak(
aj.Outfit,aQ)local aV=aj.Body[aQ]aT.Shown=true if aU~=aT.Wrote and not(aV and aU
==aV.Wrote)then aQ.Transparency=0 aT.Wrote=0 end end local aT=function()if aK
then local aT=aM(false)for aU,aV in aj.Outfit do if aV.Shown then aN(aU,aV,aT)
end end aK.Folder:Destroy()aK=nil end ap(aj.Outfit)end local aU=function(aU,aV,
aW)local aX=aV.PrimaryPart local aY=aX and aU:FindFirstChild(aX.Name)if not aY
then aV:Destroy()return end if aV:GetAttribute'HidesLimb'then aW.Limbs[aY.Name]=
true end local aZ={}for a_,a0 in aV:GetDescendants()do if a0:IsA'BasePart'then
table.insert(aZ,{Part=a0,Offset=aX.CFrame:ToObjectSpace(a0.CFrame)})end end for
a_,a0 in aV:GetDescendants()do if a0:IsA'JointInstance'or a0:IsA'WeldConstraint'
or a0:IsA'Constraint'or a0:IsA'LuaSourceContainer'then a0:Destroy()end end aX.
Transparency=1 local a_=aX:FindFirstChildOfClass'Decal'if a_ then a_:Destroy()
end local a0=if aH[aY.Name]then aY else aU:FindFirstChild'Head'or aY for a1,a2
in aZ do local a3=a2.Part a3.Anchored,a3.CanCollide,a3.CanQuery,a3.CanTouch,a3.
Massless=false,false,false,false,true a3.CFrame=aY.CFrame*a2.Offset local a4=
Instance.new'Weld'a4.Part0,a4.Part1,a4.C0=aY,a3,a2.Offset a4.Parent=a3 table.
insert(aW.Parts,{Part=a3,Mirror=a0})end end local aV=function(aV,aW)local aX=ad.
Wearables()if not aX then return nil end local aY=Instance.new'Folder'aY.Name=
'Citadelle Outfit'local aZ={For=aV,Choices=aW,Folder=aY,Parts={},Slots={},Limbs=
{},Forced={},Hides=aX.Hides or{}}for a_,a0 in aW do for a1,a2 in aX[a_]or{}do if
a2.Name~=a0 then continue end local a3=a2.Template:Clone()a3.Parent=aY local a4=
#aZ.Parts for a5,a6 in if a2.Clothing then a3:GetChildren()else{a3}do if a6:IsA
'Model'then aU(aV,a6,aZ)end end if#aZ.Parts>a4 then local a5=aZ.Hides[a2.Model]
aZ.Slots[a_]=true aZ.Hat=aZ.Hat or a_=='Hat'aZ.Hair=aZ.Hair or(a5 and a5.Hair)aZ
.Face=aZ.Face or(a5 and a5.Face)end break end end aY.Parent=workspace.
CurrentCamera return aZ end local aW=function(aW,aX)local aY=ad.Outfit()if aX or
not next(aY)then if aK or next(aj.Outfit)then aT()end return end if not aK or aK
.For~=aW or aK.Choices~=aY or aK.Folder.Parent~=workspace.CurrentCamera then aT(
)aK=aV(aW,aY)if not aK then return end end local aZ,a_=av('Equipment',aW:
FindFirstChild'Equipment'),av('Hair',aW:FindFirstChild'Hair')if aK.Gear~=aZ or
aK.HairItems~=a_ then aO(aZ,a_)end for a0,a1 in aK.Covered do as(a1,aj.Outfit)
end for a0,a1 in aK.Forced do if a1 then as(a0,aj.Outfit,ag)else aQ(a0)end end
for a0,a1 in aK.Parts do local a2=a1.Mirror.LocalTransparencyModifier if a1.Part
.LocalTransparencyModifier~=a2 then a1.Part.LocalTransparencyModifier=a2 end end
end local aX,aY,aZ,a_={},0,false local a0={'Hair','Equipment'}local a1=false
local a2=function()local a2=ae['Cosmetics/Steve'].Value local a3,a4=ae[
'Cosmetics/Body/Enabled'],ae['Cosmetics/Gun/Enabled']if not(a2 or a3.Value or a4
.Value or aw or aK or next(ad.Outfit()))and not(next(aj.Body)or next(aj.Gun)or
next(aj.Hidden)or next(aj.Outfit))then ax=nil for a5 in at do au(a5)end return
end local a5=ac.Classes.Players.get()local a6=a5 and a5.Character local a7=a6
and not a6.Destroyed and a6.Instance local a8=os.clock()if not a7 or not a7.
Parent then aA()aT()return end if a_~=a7 or(a8-aY>1 and aZ)then a_,aY,aZ=a7,a8,
false table.clear(aX)for a9,b in ah do local ba=a7:FindFirstChild(b)if ba and ba
:IsA'BasePart'then aX[b]=ba else aZ=true end end end local a9=a2 and string.
format('%.2f|%.2f',ae['Cosmetics/Steve/Size'].Value,ae['Cosmetics/Steve/Height']
.Value)if a2 and not(ax==a7 and az==a9)then if aw and(aw.For~=a7 or aw.Sign~=a9)
then aA()end if not aw then local b,ba,bb,bc=pcall(aI,a7,aX)if b and ba then ba.
Folder.Parent=workspace.CurrentCamera ba.Sign=a9 aw=ba a1=false elseif b and bc
then if not a1 then a1=true ab.Notify('Loading Steve...','info')end else ax,az=
a7,a9 warn('[Citadelle] costume:',if b then bb else ba)ab.Notify(
'Steve could not be built: '..tostring(if b then bb else ba),'info')end end else
if not a2 then ax=nil end aA()end if aw then if next(aj.Body)then ap(aj.Body)end
if aK then aT()end if aw.Folder.Parent~=workspace.CurrentCamera then aw.Folder.
Parent=workspace.CurrentCamera end aJ(a7,aX)local b=aX.Head local ba=(workspace.
CurrentCamera.CFrame.Position-b.Position).Magnitude<3 for bb,bc in aw.Parts do
local bd=if ba and bc.Mirror==b then 1 else bc.Mirror.LocalTransparencyModifier
if bc.Part.LocalTransparencyModifier~=bd then bc.Part.LocalTransparencyModifier=
bd end end elseif next(aj.Hidden)then ap(aj.Hidden)end aW(a7,aw~=nil)if a3.Value
and not aw then local b=a3.Color.Value if ae['Cosmetics/Body/Rainbow'].Value
then b=Color3.fromHSV((a8*0.25)%1,0.8,1)end local ba=Enum.Material[ae[
'Cosmetics/Body/Material'].Value]or Enum.Material.SmoothPlastic local bb=ae[
'Cosmetics/Body/Transparency'].Value for bc,bd in aX do aq(aj.Body,bd,b,ba,bb,
false)end if ae['Cosmetics/Body/Clothes'].Value then for bc,bd in a0 do local be
,bf=av(bd,a7:FindFirstChild(bd))for bg,bh in bf do aq(aj.Body,bh,b,ba,bb,false)
end end for bc,bd in if aK then aK.Parts else{}do aq(aj.Body,bd.Part,b,ba,bb,
false)end end elseif next(aj.Body)then ap(aj.Body)end if a4.Value then local b=
a4.Color.Value if ae['Cosmetics/Gun/Rainbow'].Value then b=Color3.fromHSV((a8*
0.25+0.5)%1,0.8,1)end local ba=Enum.Material[ae['Cosmetics/Gun/Material'].Value]
or Enum.Material.Neon local bb=ae['Cosmetics/Gun/Transparency'].Value local bc=
ae['Cosmetics/Gun/Plain'].Value local bd,be,bf=av('Equipped',a7:FindFirstChild
'Equipped')for bg,bh in be do aq(aj.Gun,bh,b,ba,bb,bc)end for bg,bh in bf do ar(
bh,bb,bc)end elseif next(aj.Gun)then ap(aj.Gun)end end local a3 aa:
BindToRenderStep(af,Enum.RenderPriority.Last.Value+2,function()local a4,a5=
xpcall(a2,debug.traceback)if not a4 and a5~=a3 then a3=a5 warn(
'[Citadelle] cosmetics:',a5)end end)ab.OnCleanup(function()pcall(aa.
UnbindFromRenderStep,aa,af)for a4 in at do au(a4)end aA()aT()for a4,a5 in aj do
ap(a5)end end)end end function a.M()local aa=game:GetService'RunService'local ab
=game:GetService'UserInputService'local ac=a.load'd'local ad=a.load'v'local ae=a
.load'h'local af=ac.Flags local ag=Color3.new(0,0,0)local ah=DrawingImmediate
local ai=4 local aj={Cross={0,90,180,270},Star={0,45,90,135,180,225,270,315},
Triangle={0,120,240},Circle={}}return function(ak)local al=ae.Libraries.Bullets
local ao=ae.Libraries.Raycasting local ap,aq={},0 local ar=function(ar,as,at,au,
av,aw,ax)aq+=1 local az=ap[aq]if not az then az={}ap[aq]=az end az[1],az[2],az[3
],az[4],az[5],az[6],az[7]=ar,as,at,au,av,aw,ax end local as={Line=5,Circle=6,
FilledCircle=5}if ah then local at=ah.GetPaint(ai):Connect(function()for at=1,aq
do local au=ap[at]local av=au[1]ah[av](table.unpack(au,2,as[av]+1))end end)ac.
OnCleanup(function()aq=0 pcall(function()at:Disconnect()end)end)else warn
[[[Citadelle] crosshair: this executor has no DrawingImmediate]]end local at=-
math.huge ad.Connection(al.LocalHit:Connect(function(au)if ao:IsHitCharacter(au)
or ao:IsHitZombie(au)then at=os.clock()end end))local au=0 local av=0 local aw=0
local ax=function(ax)local az=ae.Classes.Players.get()local aA=az and az.
Character local aB=ae.Libraries.Cameras:GetCamera'Character'if not aA or not aB
then return 0 end local aC=al:GetSpreadAngle(aA,aB)local aD=math.tan(math.rad(ax
.FieldOfView)/2)return math.tan(aC)/aD*(ax.ViewportSize.Y/2)end ad.Connection(aa
.RenderStepped:Connect(function(az)local aA=af['Visuals/Crosshair/Enabled']aq=0
local aB=workspace.CurrentCamera local aC=aA.Value if not(aC or af[
'Visuals/Crosshair/HitMarker'].Value)or not aB then return end local aD=os.
clock()if not aC and aD-at>=math.max(af['Visuals/Crosshair/HitTime'].Value,0.05)
then av,aw=0,0 return end local aE=af['Visuals/Crosshair/Length'].Value local aF
=af['Visuals/Crosshair/Thickness'].Value local aG=af['Visuals/Crosshair/Style'].
Value local aH=af['Visuals/Crosshair/Outline'].Value local aI=af[
'Visuals/Crosshair/Gap'].Value local aJ=if af['Visuals/Crosshair/Position'].
Value=='Mouse'then ab:GetMouseLocation()else aB.ViewportSize/2 local aK=1-math.
exp(-az*14)local aL=0 if aC and af['Visuals/Crosshair/Spread'].Value then local
aM,aN=pcall(ax,aB)aL=if aM and type(aN)=='number'then aN else 0 end aw+=(aL-aw)*
aK local aM=false if af['Visuals/Crosshair/Kick'].Value or af[
'Visuals/Crosshair/Rotation'].Value=='On Shoot'then local aN=ae.Classes.Players.
get()local aO=aN and aN.Character and aN.Character.EquippedItem aM=ab:
IsMouseButtonPressed(Enum.UserInputType.MouseButton1)and aO~=nil and aO.Type==
'Firearm'end av=if aM then 1 else math.max(av-az*5,0)local aN=if af[
'Visuals/Crosshair/Kick'].Value then av*5 else 0 local aO=if af[
'Visuals/Crosshair/Pulse'].Value then math.sin(aD*5)*2.5 else 0 aI=math.max(aI+
aw+aN+aO,0)local aQ=af['Visuals/Crosshair/Rotation'].Value local aT=af[
'Visuals/Crosshair/Speed'].Value if aQ=='Constant'then au=(au+aT*az)%360 elseif
aQ=='On Shoot'then au=(au+aT*az*av)%360 elseif aQ=='Swing'then au=math.sin(aD*2)
*aT/6 else au=0 end local aU=aA.Color.Value local aV=1-aA.Color.Alpha if af[
'Visuals/Crosshair/Rainbow'].Value then aU=Color3.fromHSV((aD*0.25)%1,1,1)end
local aW=af['Visuals/Crosshair/HitMarker']local aX=math.max(af[
'Visuals/Crosshair/HitTime'].Value,0.05)local aY=(aD-at)/aX if aW.Value and af[
'Visuals/Crosshair/Flash'].Value and aY<1 then aU=aW.Color.Value:Lerp(aU,math.
clamp(aY,0,1))end if aC then local aZ=aj[aG]or aj.Cross local a_={}local a0={}
for a1,a2 in aZ do if aG=='Cross'and a2==0 and af['Visuals/Crosshair/TStyle'].
Value then continue end local a3=math.rad(a2+au)local a4=Vector2.new(math.sin(a3
),-math.cos(a3))local a5,a6=aJ+a4*aI,aJ+a4*(aI+aE)table.insert(a0,{a5,a6})table.
insert(a_,{a5-a4,a6+a4})end if aH then for a1,a2 in a_ do ar('Line',a2[1],a2[2],
ag,aV*0.8,aF+2)end end for a1,a2 in a0 do ar('Line',a2[1],a2[2],aU,aV,aF)end if
aG=='Circle'then local a1=aI+aE/2 if aH then ar('Circle',aJ,a1,ag,aV*0.8,48,aF+2
)end ar('Circle',aJ,a1,aU,aV,48,aF)end if af['Visuals/Crosshair/Dot'].Value then
if aH then ar('FilledCircle',aJ,aF+1,ag,aV*0.8,16)end ar('FilledCircle',aJ,aF,aU
,aV,16)end end if aW.Value and aY<1 then local aZ=1-math.clamp(aY,0,1)local a_=
aI+4+aY*14 for a0=1,4 do local a1=math.rad(45+(a0-1)*90)local a2=Vector2.new(
math.sin(a1),-math.cos(a1))ar('Line',aJ+a2*a_,aJ+a2*(a_+6),aW.Color.Value,aZ,aF)
end end end))end end function a.N()local aa=game:GetService'Players'local ab=a.
load'd'local ac=a.load'h'local ad=ab.Flags local ae=aa.LocalPlayer local af=
'Player'local ag=100 local ah=20 local ai=100000 return function()local aj=
function(aj)local ak=string.match((string.gsub(aj,'[<>&%c]','')),'^%s*(.-)%s*$')
if ak==''or not utf8.len(ak)then return af end local al=utf8.offset(ak,ah+1)
return if al then string.sub(ak,1,al-1)else ak end local ak=function(ak)local al
=string.gsub(string.lower(ak),'[%s,]','')al=string.gsub(string.gsub(al,'studs?$'
,''),'st$','')local ao=tonumber(al)if not ao or ao~=ao or ao<0 or ao==math.huge
then ao=ag end return tostring(math.round(math.min(ao,ai)))end ac.ShowFakeKill=
function(al,ao)local ap=aj(al)local aq=ak(ao)local ar=if ad[
'Visuals/KillFeed/Line'].Value=='Killed You'then`<b>{ap}</b> killed <b>you</b> at {
aq} studs`else`<b>{ae.Name}</b> killed <b>{ap}</b> at {aq} studs`task.spawn(
function()local as,at=pcall(function()if ac.Libraries.UserSettings:GetSetting
'Kill Feed'=='Off'then ab.Notify(
"Turn on Kill Feed in the game's settings first.",'info')return end ac.Interface
.GameLogs:Log('Death',ar)end)if not as then warn(`[Citadelle] kill feed preview: {
at}`)end end)end ab.OnCleanup(function()ac.ShowFakeKill=nil end)end end function
a.O()local aa=a.load'd'local ab=a.load'v'local ac=a.load'h'local ad=aa.Flags
return function()local ae=false local af=function(af)task.spawn(function()local
ag,ah=pcall(function()ac.Interface.Map:SetRevealed(af)end)if not ag then warn(`[Citadelle] reveal map: {
ah}`)end end)end aa.OnCleanup(function()if ae then ae=false af(false)end end)ab.
NewThread(function()while true do local ag=ad['World/RevealMap'].Value==true if
ag~=ae then ae=ag af(ag)end task.wait(0.25)end end)end end function a.P()local
aa=game:GetService'RunService'local ab=game:GetService'Players'local ac=game:
GetService'CoreGui'local ad=a.load'd'local ae=a.load'v'local af=a.load'G'local
ag=a.load'e'local ah=a.load'h'local ai=ad.Flags local aj=ab.LocalPlayer local ak
=0.1 local al=25 local ao=Color3.fromRGB(210,210,210)return function(ap)local aq
=ac if typeof(gethui)=='function'then pcall(function()aq=gethui()end)end local
ar=af(ai,ad.OnCleanup,0)if not ar.Ready then warn
[[[Citadelle] vehicle ESP: this executor has no DrawingImmediate, only the highlight will work]]
end local as={}local at=function(at)local au=as[at]if not au then local av,aw=
pcall(function()return ah.Interface.Vehicle:GetDisplayName(at)end)au=if av and
type(aw)=='string'then aw else at.Name as[at]=au end return au end local au={}
local av={}local aw=function(aw,ax,az)local aA=au[aw]if not aA or not aA.Parent
then aA=Instance.new'Highlight'aA.Name='CitadelleVehicle'aA.DepthMode=Enum.
HighlightDepthMode.AlwaysOnTop aA.OutlineTransparency=0 aA.Parent=aq au[aw]=aA
end local aB=av[aA]if not aB then aB={}av[aA]=aB aA.Adornee=aw end if aB.Color~=
ax then aB.Color=ax aA.FillColor=ax aA.OutlineColor=ax end if aB.Opacity~=az
then aB.Opacity=az aA.FillTransparency=1-az*0.35 end if not aB.Enabled then aB.
Enabled=true aA.Enabled=true end end local ax=function(ax)local az=au[ax]local
aA=az and av[az]if aA and aA.Enabled then aA.Enabled=false az.Enabled=false end
end local az=CFrame.identity local aA,aB,aC=0,0,1 local aD=function(aD,aE)local
aF=az*aD local aG=aE*0.5 local aH=aF.Position local aI=aF.XVector*aG.X local aJ=
aF.YVector*aG.Y local aK=aF.ZVector*aG.Z local aL,aM,aN,aO=math.huge,math.huge,-
math.huge,-math.huge for aQ=0,7 do local aT=aH+(if aQ%2==0 then aI else-aI)+(if
aQ%4<2 then aJ else-aJ)+(if aQ<4 then aK else-aK)local aU=-aT.Z if aU<=ak then
return nil end local aV=aA+aT.X/aU*aC local aW=aB-aT.Y/aU*aC if aV<aL then aL=aV
end if aV>aN then aN=aV end if aW<aM then aM=aW end if aW>aO then aO=aW end end
return aL,aM,aN,aO end local aE=function(aE)local aF=az*aE local aG=-aF.Z if aG
<=ak then return nil end return Vector2.new(aA+aF.X/aG*aC,aB-aF.Y/aG*aC)end
local aF=function(aF)local aG=ai[aF]return aG.Color.Value,1-aG.Color.Alpha end
local aG=function(aG,aH,aI,aJ,aK)local aL,aM,aN,aO=aD(aH,aI)local aQ=ar.Fade(aJ,
aK.MaxDistance)if not aL then local aT=aE(aH.Position)if aT and aK.Names then ar
.Text(at(aG),aT,aK.NameColor,aK.NameOpacity*aQ)end return end if aN<0 or aL>aA*2
or aO<0 or aM>aB*2 then return end aL,aM=math.floor(aL)-1,math.floor(aM)-1 aN,aO
=math.ceil(aN)+1,math.ceil(aO)+1 local aT=(aL+aN)/2 if aK.Boxes then ar.Box(aL,
aM,aN,aO,aK.BoxColor,aK.BoxOpacity*aQ,aK.BoxStyle,aK.BoxFill)end if aK.Tracers
then ar.Line(Vector2.new(aA,aB*2),Vector2.new(aT,aO),aK.TracerColor,aK.
TracerOpacity*aQ)end if aK.Names then ar.Text(at(aG),Vector2.new(aT,aM-ar.
TextSize-2),aK.NameColor,aK.NameOpacity*aQ)end if aK.Distance then ar.Text(
string.format('%d studs',math.round(aJ)),Vector2.new(aT,aO+2),ao,aQ)end end
local aH={}local aI=0 local aJ=function(aJ)if aJ-aI<1 then return end aI=aJ
local aK=workspace:FindFirstChild'Vehicles'for aL,aM in{as,au,aH}do for aN,aO in
aM do if aN.Parent~=aK then if aM==au then av[aO]=nil pcall(aO.Destroy,aO)end aM
[aN]=nil end end end end local aK=function(aK,aL)local aM=aH[aK]local aN=aK.
PrimaryPart if aM and aL<aM.Until then if aM.Offset and aN and aN.Parent then
return aN.CFrame*aM.Offset,aM.Size elseif not aM.Offset then return aM.Frame,aM.
Size end end local aO,aQ=aK:GetBoundingBox()if aM then table.clear(aM)else aM={}
aH[aK]=aM end aM.Size=aQ if aN and aN.Parent then aM.Offset=aN.CFrame:
ToObjectSpace(aO)aM.Until=aL+1+math.random()else aM.Frame=aO aM.Until=aL+0.2 end
return aO,aQ end local aL={}local aM={}local aN=false local aO=function(aO,aQ)
return aO.Distance<aQ.Distance end local aQ=function()for aQ in au do ax(aQ)end
end ae.Connection(aa.RenderStepped:Connect(function()ar.Begin()aJ(os.clock())if
not ai['Visuals/Vehicles/Enabled'].Value then if not aN then aQ()aN=true end
return end aN=false local aT=workspace.CurrentCamera local aU=workspace:
FindFirstChild'Vehicles'if not aT or not aU then return end local aV=aT.
ViewportSize az=aT.CFrame:Inverse()aA,aB=aV.X/2,aV.Y/2 aC=aB/math.tan(math.rad(
aT.FieldOfView)/2)aL.Boxes=ai['Visuals/Vehicles/Boxes'].Value aL.BoxColor,aL.
BoxOpacity=aF'Visuals/Vehicles/Boxes'aL.BoxStyle=ai['Visuals/Vehicles/BoxStyle']
.Value aL.Names=ai['Visuals/Vehicles/Names'].Value aL.NameColor,aL.NameOpacity=
aF'Visuals/Vehicles/Names'aL.Distance=ai['Visuals/Vehicles/Distance'].Value aL.
Tracers=ai['Visuals/Vehicles/Tracers'].Value aL.TracerColor,aL.TracerOpacity=aF
'Visuals/Vehicles/Tracers'local aW=ai['Visuals/Vehicles/Highlight'].Value local
aX,aY=aF'Visuals/Vehicles/Highlight'local aZ=ai['Visuals/Vehicles/MaxDistance'].
Value aL.MaxDistance=aZ aL.BoxFill=ai['Visuals/Vehicles/BoxFill'].Value local a_
=aj.Character and aj.Character:FindFirstChild'HumanoidRootPart'local a0=if a_
then a_.Position else aT.CFrame.Position local a1=os.clock()table.clear(aM)for
a2,a3 in aU:GetChildren()do local a4=a3:IsA'Model'and a3.PrimaryPart local a5=a4
and(a4.Position-a0).Magnitude>aZ+100 if a3:IsA'Model'and a3~=ag.Vehicle and not
a5 then local a6,a7=aK(a3,a1)local a8=(a6.Position-a0).Magnitude if a8<=aZ then
table.insert(aM,{Model=a3,Frame=a6,Size=a7,Distance=a8})continue end end ax(a3)
end table.sort(aM,aO)for a2,a3 in aM do if aW and a2<=al then aw(a3.Model,aX,aY)
else ax(a3.Model)end end for a2=#aM,1,-1 do local a3=aM[a2]aG(a3.Model,a3.Frame,
a3.Size,a3.Distance,aL)end end))ad.OnCleanup(function()for aT,aU in au do pcall(
aU.Destroy,aU)end table.clear(au)table.clear(av)end)end end function a.Q()local
aa=game:GetService'Players'local ab=game:GetService'RunService'local ac=game:
GetService'UserInputService'local ad=a.load'd'local ae=a.load'v'local af=a.load
'h'local ag=ad.Flags local ah=4 local ai='Citadelle Third Person'return function
(aj)local ak for al,ao in debug.getupvalues(af.Libraries.Network.Add)do if type(
ao)=='table'and rawget(ao,'Teleport Sequence')then ak=ao break end end local al=
ak and ak['Teleport Sequence']local ao=0 local ap=function(...)ao+=1 local ap=
table.pack(pcall(al,...))ao-=1 if not ap[1]then error(ap[2],0)end return table.
unpack(ap,2,ap.n)end local aq,ar,as,at=false,false local au=false local av local
aw,ax=1.5,6 local az,aA=false,0 local aB local aC=false if ak then ak[
'Teleport Sequence']=function(aD,...)if aB and typeof(aD)=='Vector3'then local
aE=aB()aB=nil if aE then aD,aC=aE,true end end local aE=table.pack(ap(aD,...))if
af.FlyResync then af.FlyResync()end if az then aA=os.clock()+aw end return table
.unpack(aE,1,aE.n)end ad.OnCleanup(function()ak['Teleport Sequence']=al end)end
local aD=0 local aE=ak and ak.Rubberbanding if aE then ak.Rubberbanding=function
(aF,...)if aF then aD=os.clock()if af.Flying and af.Flying()then return nil end
end return aE(aF,...)end ad.OnCleanup(function()ak.Rubberbanding=aE end)end
local aF=function(aF)if ar then return end local aG=af.Classes.Players.get()
local aH=aG and aG.Character if not aH or not aH.RootPart then ad.Notify(
'Spawn in first.','info')return end if not al then ad.Notify(
"The game's teleport was not found.",'info')return end ar=true local aI,aJ=
pcall(ap,aF,true,true)ar=false if af.FlyResync then af.FlyResync()end if not aI
then warn('[Citadelle] teleport:',aJ)end end local aG=24 local aH=3.2 local aI,
aJ=false,false local aK,aL local aM=false local aN=false local aO=2 local aQ=50
local aT local aU=0 local aV=true local aW=false local aX local aY=false local
aZ=function(aZ)local a_=aZ.Humanoid:GetState()return a_==Enum.HumanoidStateType.
Freefall or a_==Enum.HumanoidStateType.Ragdoll or a_==Enum.HumanoidStateType.
FallingDown end local a_=function(a_,a0)local a1=RaycastParams.new()a1.
FilterType=Enum.RaycastFilterType.Exclude a1.FilterDescendantsInstances={a_.
Instance,workspace:FindFirstChild'Effects',workspace:FindFirstChild'Characters',
workspace:FindFirstChild'Zombies'}a1.RespectCanCollide=true local a2=a0 or a_.
RootPart.Position local a3=workspace:Raycast(a2,Vector3.new(0,-1E3,0),a1)if not
a3 then return math.huge,nil end return a2.Y-a3.Position.Y,a3.Position end local
a0=RaycastParams.new()a0.FilterType=Enum.RaycastFilterType.Include a0.
FilterDescendantsInstances={workspace.Terrain}local a1=function(a1)local a2=
workspace:Raycast(a1+Vector3.new(0,40,0),Vector3.new(0,-40-aH,0),a0)if a2 then
return Vector3.new(a1.X,a2.Position.Y+aH,a1.Z)end return a1 end local a2=
function(a2)local a3=af.Configs.Keybinds.Character[a2].Key if typeof(a3)~=
'EnumItem'then return false end if a3.EnumType==Enum.UserInputType then return
ac:IsMouseButtonPressed(a3)end return ac:IsKeyDown(a3)end local a3,a4,a5={}local
a6=function()if not a4 then return end for a6,a7 in a3 do pcall(a4.
SetStateEnabled,a4,a6,a7)end a4,a5,a3=nil,nil,{}end local a7=function(a7,a8)if
a4==a7 and a5==a8 then return end a6()a4,a5=a7,a8 local a9={[a8]=true,[Enum.
HumanoidStateType.Dead]=true,[Enum.HumanoidStateType.None]=true}if a8==Enum.
HumanoidStateType.Freefall or a8==Enum.HumanoidStateType.Ragdoll then a9[Enum.
HumanoidStateType.Freefall]=true a9[Enum.HumanoidStateType.Ragdoll]=true end for
b,ba in Enum.HumanoidStateType:GetEnumItems()do local bb=a9[ba]==true if not bb
or ba==a8 then a3[ba]=a7:GetStateEnabled(ba)a7:SetStateEnabled(ba,bb)end end end
local a8=function(a8,a9,b,ba)local bb,bc=a8.Humanoid,a8.RootPart a7(bb,b)if bb:
GetState()~=b then bb:ChangeState(b)end local bd=CFrame.new(a9)*bc.CFrame.
Rotation bc.CFrame=bd a8.RenderCFrame=bd bc.AssemblyLinearVelocity=Vector3.new(0
,workspace.Gravity*ba,0)a8.FallingStarted=a9.Y end local a9=0.8 local b=0 local
ba=function(ba,bb,bc)local bd,be=pcall(function()local bd={Start=bb,HighGrab=bc}
af.Libraries.Network:Send('Character Vault',af.Libraries.Packets:Encode('Vault',
bd,ba.PacketKey))end)if not bd then warn('[Citadelle] fly:',be)end end local bb=
function(bb)if os.clock()-b<a9 then return end b=os.clock()ba(bb,bb.RootPart.
CFrame,0)end local bc=function(bc)local bd=bc.RootPart local be=bd.CFrame.
LookVector*Vector3.new(1,0,1)local bf=if be.Magnitude>0.01 then CFrame.lookAt(bd
.Position,bd.Position+be)else bd.CFrame pcall(function()bc.Animator:RunAction(
'Vault',false,1)end)b=os.clock()ba(bc,bf,0)end local bd=af.Configs.Character
local be=bd and bd.moveStateSolve if be then local bf=function(bf,bg,bh,bi,bj,bk
)if aI or aJ then bk=nil end return be(bf,bg,bh,bi,bj,bk)end if pcall(function()
bd.moveStateSolve=bf end)then ad.OnCleanup(function()if bd.moveStateSolve==bf
then bd.moveStateSolve=be end end)else warn
'[Citadelle] fly: the move state rule could not be replaced'end end local bf=
function(bf)local bg=af.Classes.Players.get()local bh=bg and bg.Character local
bi=bh and bh.RootPart local bj=ag['Misc/Fly/Enabled'].Value if ao>0 then aK,aT=
nil,nil return end if aM or not bi or not bi.Parent or bh.Health:Get()<=0 or bh.
Sitting or bh.Vehicle or bh.Climbing then aI,aJ=false,false aK=nil aT,aX,aU,aV,
aW=nil,nil,0,true,false if aN then aN=false if bh then bh.RunningInput=false end
end a6()return end local bk=ag['Misc/Fly/SafeTakeoff'].Value if not aZ(bh)then
aT=nil if not aI and not aJ then aV=true end elseif bh.Humanoid:GetState()==Enum
.HumanoidStateType.Freefall and bi.AssemblyLinearVelocity.Y>1 then aT=nil else
aT=aT or os.clock()end local bl=aT~=nil and os.clock()-aT>=aO if bk and bl and
aV and not bj and not aI and not aJ then aU=math.min(bi.AssemblyLinearVelocity.Y
,0)ag['Misc/Fly/Enabled']:Set(true)bj=true ad.Notify(
'Safe takeoff: you were falling, so flight has started.','info')end if bj then
if not aI then aW,aX,aY=false,nil,false end aI,aJ=true,false elseif aI then aI,
aJ,aV=false,true,false aU=0 end if not aI and not aJ then aK=nil a6()return end
if not aK or aL~=bi then aK,aL=bi.Position,bi end local bm=if aJ or(bk and not
aW)or aU<0 then a_(bh,aK)else math.huge if aJ and af.WaterFloor then local bn=af
.WaterFloor(aK)if bn and aK.Y-bn>2 then bm=aK.Y-bn end end if aJ and bm<=aH+1
then aJ=false if aN then aN,bh.RunningInput=false,false end bi.CFrame=CFrame.
new(aK)*bi.CFrame.Rotation bi.AssemblyLinearVelocity=Vector3.zero aK=nil a6()bh.
Humanoid:ChangeState(Enum.HumanoidStateType.Running)return end local bn=ag[
'Misc/Fly/Speed'].Value local bo=Vector3.zero local bp=ac:GetFocusedTextBox()~=
nil if not bp and not af.FreeCamActive then local bq=bh.MoveVector if bq.
Magnitude>0.01 then bo=workspace.CurrentCamera.CFrame:VectorToWorldSpace(bq.Unit
)end if aI then if a2'Jump'then bo+=Vector3.yAxis end if ac:IsKeyDown(Enum.
KeyCode.LeftControl)then bo-=Vector3.yAxis end if ac:IsKeyDown(Enum.KeyCode.
LeftShift)then bn*=ag['Misc/Fly/Boost'].Value end end end if bo.Magnitude>0.01
then bo=bo.Unit*bn end if aI and bk and not aW and not aY then aY=true local bq=
bm<=aH+3 or(af.OnWater~=nil and af.OnWater())if not bq or aZ(bh)then aW=true
else ad.Notify('Safe takeoff: speed is limited until you are up.','info')bc(bh)
end end if aI and bk and not aW then local bq=ag['Misc/Fly/TakeoffSpeed'].Value
if bo.Magnitude>bq then bo=bo.Unit*bq end if bm<aQ-0.5 or not aZ(bh)then aX=nil
else aX=aX or os.clock()if os.clock()-aX>=ag['Misc/Fly/TakeoffWait'].Value then
aW=true ad.Notify('Safe takeoff done: full speed.','check')end end end if aI and
aU<0 then aU=if bm<=aH+3 then 0 else math.min(aU*(1-math.min(bf*3,1)),0)aU=if aU
>-1 then 0 else aU if bf>0 then aU=math.max(aU,-math.max(bm-aH,0)/bf)end bo+=
Vector3.yAxis*aU end if aJ then bo=Vector3.new(bo.X,-aG,bo.Z)end local bq=
Vector3.new(bo.X,0,bo.Z).Magnitude>16 if bq then bh.RunningInput=true elseif aN
then bh.RunningInput=false end aN=bq local br=aK+bo*bf if bo.X~=0 or bo.Z~=0
then br=a1(br)end aK=br bb(bh)a8(bh,br,Enum.HumanoidStateType.Freefall,bf)end ab
:BindToRenderStep('Citadelle Fly Pin',1,function()if aM or ao>0 or not aK or not
(aI or aJ)then return end local bg=af.Classes.Players.get()local bh=bg and bg.
Character local bi=bh and bh.RootPart if bi and bi==aL and bi.Parent then local
bj=CFrame.new(aK)*bi.CFrame.Rotation bi.CFrame=bj bh.RenderCFrame=bj end end)af.
FlyResync=function()aK=nil end ae.Connection(ab.Stepped:Connect(function(bg,bh)
bf(bh)end))af.Flying=function()return aI or aJ end ad.OnCleanup(function()if aN
then local bg=af.Classes.Players.get()if bg and bg.Character then bg.Character.
RunningInput=false end end aI,aJ=false,false a6()pcall(ab.UnbindFromRenderStep,
ab,'Citadelle Fly Pin')af.Flying,af.FlyResync=nil,nil end)local bg=10 local bh
local bi=function(bi)local bj=af.Classes.Players.get()return bj.Character~=bi or
bi.Health:Get()<=0 end local bj=function(bj,bk)local bl=bk.Position local bm=os.
clock()local bn=ag['Misc/Kill/Speed'].Value local bo bk.CFrame=bk.CFrame+Vector3
.new(0,ag['Misc/Kill/Height'].Value,0)bk.AssemblyLinearVelocity=Vector3.new(0,-
bn,0)bj.FallingStarted=bk.Position.Y while os.clock()-bm<9 do task.wait()if bi(
bj)then return true end if not bk.Parent then local bp=os.clock()while os.clock(
)-bp<4 do if bi(bj)then return true end task.wait(0.1)end return false end if aD
>=bm then return false end if bk.Position.Y<bl.Y+25 and os.clock()-bm>0.2 then
bo=bo or os.clock()if os.clock()-bo>0.9 then return false end else local bp=bk.
AssemblyLinearVelocity if bp.Y>-bn then bk.AssemblyLinearVelocity=Vector3.new(bp
.X,-bn,bp.Z)end end end return false end local bk=function()if aM then return
nil end local bk=af.Classes.Players.get()local bl=bk and bk.Character local bm=
bl and bl.RootPart if not bm then ad.Notify('Spawn in first.','info')return
false elseif bl.Sitting then ad.Notify('Get out of the vehicle first.','info')
return false end aM=true as,au=bm.Position,true task.delay(150,function()au=
false end)local bn=false for bo=1,bg do bm=bl.RootPart if bi(bl)then bn=true
break end if not bm or not bm.Parent then break end if bo>1 then ad.Notify(`Force kill: try {
bo} of {bg}`,'info')end if bj(bl,bm)then bn=true break end local bp=os.clock()
while bl.Rubberbanding and os.clock()-bp<5 and not bi(bl)do task.wait(0.1)end if
bi(bl)then bn=true break end task.wait(0.15)end aM=false if not bn then au=false
ad.Notify('Force kill did not work.','info')end return bn end function av(bl)if
typeof(bl)~='Instance'or not bl.Parent then return nil end local bm=bl:
FindFirstChild'Seats'local bn=bm and bm:FindFirstChild'Driver'local bo=if bn and
bn:IsA'BasePart'then bn else bl.PrimaryPart if not bo then return nil end local
bp,bq=bl:GetBoundingBox()local br=(math.abs(bp.RightVector.Y)*bq.X+math.abs(bp.
UpVector.Y)*bq.Y+math.abs(bp.LookVector.Y)*bq.Z)/2 local bs=bo.Position return
Vector3.new(bs.X,math.clamp(bp.Position.Y-br+9,bs.Y+3,bs.Y+8),bs.Z)end local bl=
{}local bm=function()local bm=workspace:FindFirstChild'Vehicles'local bn,bo,bp={
},{},{}if not bm then return bn end for bq in bl do if not bq.Parent then bl[bq]
=nil end end for bq,br in bm:GetChildren()do if br:IsA'Model'then table.insert(
bp,br)if bl[br]then bo[bl[br] ]=true end end end for bq,br in bp do local bs=bl[
br]if not bs then local bt=1 while bo[`{br.Name} {bt}`]do bt+=1 end bs=`{br.Name
} {bt}`bl[br],bo[bs]=bs,true end table.insert(bn,{Label=bs,Model=br})end table.
sort(bn,function(bq,br)return bq.Label<br.Label end)return bn end af.Teleport={
Vehicles=bm,Kill=function()ae.NewThread(bk)end,Visit=function(bn)if not bn or bn
.Parent~=aa then ad.Notify('That player is not here anymore.','info')return end
bh={Name=af.ShownName(bn,true),Gone='They are not in the server anymore.',Where=
function()local bo=bn.Parent==aa and bn.Character and bn.Character:
FindFirstChild'HumanoidRootPart'return bo and bo.Position+Vector3.new(0,3,0)end}
ae.NewThread(function()if bk()==false then bh=nil end end)end,VisitVehicle=
function(bn)if not av(bn)then ad.Notify('That vehicle is gone.','info')return
end bh={Name=`the {bn.Name}`,Gone='That vehicle is gone.',Where=function()return
av(bn)end}ae.NewThread(function()if bk()==false then bh=nil end end)end,
VisitPoint=function(bn,bo)bh={Name=bo,Where=function()return bn end}ae.
NewThread(function()if bk()==false then bh=nil end end)end,Hold=function(bn)ao+=
if bn then 1 else-1 if not bn and af.FlyResync then af.FlyResync()end end}ad.
OnCleanup(function()af.Teleport=nil af.SpawnDestination,af.SpawnMoved=nil,nil
end)ae.NewThread(function()local bn while true do task.wait(1)local bo=af.
VehicleDropdown if bo and ad.Window.Visible then local bp={}for bq,br in bm()do
table.insert(bp,br.Label)end local bq=table.concat(bp,'|')if bq~=bn then bn=bq
bo:SetOptions(bp)end end end end)local bn=af.Classes.Players.get()ae.Connection(
ab.Heartbeat:Connect(function()local bo=bn.Character local bp=bo and bo.RootPart
if not au and bp and bp.Parent and bo.Health:Get()>0 then as=bp.Position end end
))local bo=function(bo)local bp=workspace:FindFirstChild'Map'local bq,br,bs=
pcall(function()local bq=Ray.new(bo,Vector3.new(0,-5E3,0))return af.Libraries.
Raycasting:CastWithWhiteList(bq,{bp.Elements,bp.Terrain})end)if not bq or not br
then return nil end return if bo.Y-bs.Y<=8 then bo else bs+Vector3.new(0,3,0)end
ae.Connection(bn.CharacterRemoving:Connect(function(bp)if as and bp.Health and
bp.Health:Get()<=0 then at=bo(as)aq=at~=nil local bq,br=bh,at af.SpawnMoved=
false if bq then af.SpawnDestination=bq.Where elseif ag['Misc/Respawn/Enabled'].
Value and br then af.SpawnDestination=function()return br+Vector3.new(0,1,0)end
end end end))ae.Connection(bn.CharacterAdded:Connect(function(bp)au=false af.
SpawnDestination=nil if af.SpawnMoved then af.SpawnMoved=false local bq=bh bh,aq
=nil,false ad.Notify(if bq then`Spawned next to {bq.Name}.`else
'Spawned where you died.','info')return end local bq=bh bh=nil local br if bq
then br=bq.Where elseif aq and ag['Misc/Respawn/Enabled'].Value and at then br=
function()return at+Vector3.new(0,1,0)end end aq=false if not br then return end
local bs=os.clock()az,aA,aC,aB=true,bs+aw,false,br ae.NewThread(function()while
not aC and(os.clock()-bs<ax or os.clock()<aA)do task.wait(0.1)end az,aB=false,
nil local bt=if bq then bq.Name else nil if aC then ad.Notify(if bt then`Sent to {
bt}.`else'Sent back to where you died.','info')return end if bn.Character~=bp or
(not bq and not ag['Misc/Respawn/Enabled'].Value)then return end local bu=br()if
not bu then ad.Notify(if bq then bq.Gone else
'They are not in the server anymore.','info')return end ad.Notify(if bt then`Teleporting to {
bt}.`else'Teleporting back to where you died.','info')aF(bu)end)end))local bp,bq
,br=0,0 local bs,bt=0,os.clock()local bu=function()if br then if br.Parent then
br.CFrame=br.CFrame*CFrame.Angles(0,-bp,0)end br,bp=nil,0 end end af.SpinReport=
function()if not ag['Misc/Spin/Enabled'].Value then bt=os.clock()return nil end
local bv=os.clock()local bw=(math.rad(ag['Misc/Spin/Speed'].Value)*(bv-bt))%(
math.pi*2)bt=bv if bw<math.rad(30)or bw>math.rad(330)then bw+=math.pi*2/3 end bs
=(bs+bw)%(math.pi*2)return bs end ae.Connection(ab.PreAnimation:Connect(bu))ab:
BindToRenderStep('Citadelle Spin',Enum.RenderPriority.Last.Value+1,function(bv)
bu()if not ag['Misc/Spin/Enabled'].Value then return end local bw=af.Classes.
Players.get()local bx=bw and bw.Character local by=bx and bx.RootPart if not by
or not by.Parent or bx.Destroyed or bx.Sitting or bx.Climbing or bx.Vehicle then
return end bq=(bq+math.rad(ag['Misc/Spin/Speed'].Value)*bv)%(math.pi*2)by.CFrame
=by.CFrame*CFrame.Angles(0,bq,0)br,bp=by,bq end)ad.OnCleanup(function()pcall(ab.
UnbindFromRenderStep,ab,'Citadelle Spin')bu()af.SpinReport=nil end)local bv=af.
Libraries.Cameras local bw repeat bw=bv:GetCamera'Character'if not bw then task.
wait(1)end until bw local bx local by=pcall(function()bx=debug.getupvalue(bw.
Step,1)assert(typeof(bx)=='function'and typeof(debug.getupvalue(bx,1))==
'function'and rawequal(debug.getupvalue(bx,11),bx)and type(debug.getupvalue(bx,2
))=='boolean'and type(debug.getupvalue(bx,3))=='number'and type(debug.
getupvalue(bx,8))=='number')end)if by then ab:BindToRenderStep(ai,9,function()if
not ag['Misc/ThirdPerson'].Value or not bw.Enabled or bw.VehicleBase then return
end local bz=bw.Character if not bz or bz.Destroyed then return end bz.
AimSnapRequested=false bw.AimSnapped=false local bA=debug.getupvalue(bx,3)if bw.
FirstPerson or bw.FirstPersonReturn or bA<ah then local bB=debug.getupvalue(bx,8
)bw.FirstPerson=false bw.FirstPersonReturn=nil debug.setupvalue(bx,3,math.max(bB
,ah))end end)ad.OnCleanup(function()ab:UnbindFromRenderStep(ai)end)else warn
[[[Citadelle] third person lock: the camera's setCameraOffsets did not match]]
end end end function a.R()local aa=game:GetService'RunService'local ab=game:
GetService'UserInputService'local ac=a.load'd'local ad=a.load'A'local ae=a.load
'v'local af=a.load'h'local ag=ac.Flags local ah=1.6666666666666665E-2 local ai=
function()local ai=af.Classes.Players.get()local aj=ai and ai.Character if not
aj or not aj.Sitting or not aj.IsVehicleDriver or not aj.Vehicle then return nil
end local ak=af.Classes.VehicleControler.get(aj.Vehicle)if ak and not ak.
Destroyed and ak.DriverSeat and ak.Config then return ak end return nil end
local aj=function(aj,ak,al)local ao=Vector3.new(ak.X,0,ak.Z)if ao.Magnitude<1e-3
then ao=Vector3.new(aj.CFrame.LookVector.X,0,aj.CFrame.LookVector.Z)end if ao.
Magnitude<1e-3 then ao=Vector3.new(0,0,-1)end return CFrame.lookAt(al or Vector3
.zero,(al or Vector3.zero)+ao.Unit)end local ak=function(ak,al,ao)local ap,aq=(
al.Rotation*ak.CFrame.Rotation:Inverse()):ToAxisAngle()if aq~=aq or ap.Magnitude
<1e-3 then return Vector3.zero end return ap.Unit*aq*ao end local al=function(al
,ao,ap,aq,ar)local as,at=(ao.Rotation*al.CFrame.Rotation:Inverse()):ToAxisAngle(
)if at~=at or as.Magnitude<1e-3 then return CFrame.identity end local au=at*(1-
math.exp(-ap*aq))if ar then au=math.min(au,ar*aq)end local av=al.Position return
CFrame.new(av)*CFrame.fromAxisAngle(as.Unit,au)*CFrame.new(-av)end return
function(ao)local ap,aq,ar={},0 local as=function(as)if ar~=as.Instance or os.
clock()-aq>1 then ar,aq=as.Instance,os.clock()table.clear(ap)local at={}for au,
av in as.Instance:GetDescendants()do if av:IsA'BasePart'and not av.Anchored then
local aw=av.AssemblyRootPart if aw and not at[aw]then at[aw]=true table.insert(
ap,aw)end end end end return ap end local at={}local au=function(au,av,aw)table.
clear(at)local ax=CFrame.new(av)*aw for az,aA in as(au)do aA.
AssemblyLinearVelocity=Vector3.zero aA.AssemblyAngularVelocity=Vector3.zero aA.
CFrame=ax*aA.CFrame at[aA]=aA.CFrame end end ae.Connection(aa.PostSimulation:
Connect(function()if next(at)==nil then return end for av,aw in at do if av.
Parent then av.CFrame=aw av.AssemblyLinearVelocity=Vector3.zero av.
AssemblyAngularVelocity=Vector3.zero end end table.clear(at)end))local av={}
local aw=function(aw,ax,az)local aA=av[aw]if not aA then aA={}av[aw]=aA end if
aA[ax]==nil then aA[ax]=aw[ax]end if aw[ax]~=az then aw[ax]=az end end local ax=
function(ax,az)local aA=av[ax]if aA and aA[az]~=nil then return aA[az]end return
ax[az]end local az=function()for az,aA in av do for aB,aC in aA do pcall(
function()az[aB]=aC end)end end table.clear(av)end ac.OnCleanup(az)local aA=
function(aA)local aB=aA.Config.Physics if type(aB)~='table'then return end local
aC=ag['Misc/Vehicle/Speed'].Value aw(aB,'DriveSpeed',ax(aB,'DriveSpeed')*aC)aw(
aB,'ReverseSpeed',ax(aB,'ReverseSpeed')*aC)local aD=ag[
'Misc/Vehicle/FullSteering'].Value aw(aB,'FullSteeringUntil',if aD then 1e5 else
ax(aB,'FullSteeringUntil'))aw(aB,'NoSteeringAfter',if aD then 100001 else ax(aB,
'NoSteeringAfter'))local aE=ag['Misc/Vehicle/Grip'].Value if type(aB.Wheels)==
'table'then for aF,aG in aB.Wheels do if type(aG)=='table'and type(aG.Friction)
=='number'then aw(aG,'Friction',ax(aG,'Friction')*aE)end end end local aF=ag[
'Misc/Vehicle/AllTerrain'].Value local aG=aB.MaterialGrip if type(aG)=='table'
and type(aG.Default)=='table'then local aH=aG.Default for aI,aJ in aG do if aI~=
'Default'and type(aJ)=='table'then aw(aJ,'Friction',if aF then ax(aH,'Friction')
else ax(aJ,'Friction'))aw(aJ,'Speed',if aF then ax(aH,'Speed')else ax(aJ,'Speed'
))end end end if type(aB.Wheels)=='table'then local aH=1 if type(aG)=='table'
then for aI,aJ in aG do if type(aJ)=='table'and type(aJ.Friction)=='number'then
aH=math.max(aH,aJ.Friction)end end end for aI,aJ in aB.Wheels do if type(aJ)==
'table'and type(aJ.Friction)=='number'and aJ.Friction*aH>2 then aw(aJ,'Friction'
,2/aH)end end end local aH=ag['Misc/Vehicle/Torque'].Value for aI,aJ in aA.
Wheels:GetChildren()do local aK=aJ:FindFirstChild'Drive Motor'if aK and aK:IsA
'HingeConstraint'then aw(aK,'MotorMaxTorque',ax(aK,'MotorMaxTorque')*aH)end end
end local aB=function()local aB=ai()if not aB then ac.Notify(
"Get in the driver's seat first.",'info')return end local aC=aB.DriverSeat local
aD=aj(aC,aC.CFrame.LookVector,aC.Position+Vector3.new(0,4,0))local aE=aB.
Instance aE:PivotTo(aD*aC.CFrame:ToObjectSpace(aE:GetPivot()))for aF,aG in as(aB
)do aG.AssemblyLinearVelocity=Vector3.zero aG.AssemblyAngularVelocity=Vector3.
zero end end af.Vehicle={FlipUpright=aB}local aC=function(aC)return not af.
FreeCamActive and ab:IsKeyDown(aC)and ab:GetFocusedTextBox()==nil end local aD,
aE=0 ae.Connection(aa.RenderStepped:Connect(function()local aF=ai()if not aF
then aE=nil return end if ag['Misc/Vehicle/AlwaysDrivable'].Value then aF.
Drivable=true end local aG=os.clock()if aE~=aF or aG-aD>=0.1 then aE,aD=aF,aG
pcall(aA,aF)end end))local aF=60 local aG=function(aG,aH,aI)local aJ=math.max(aF
,ag['Misc/Vehicle/Fly/Speed'].Value/ag['Misc/Vehicle/Fly/Ramp'].Value)local aK=
aH-aG local aL=aJ*aI return if aK.Magnitude<=aL then aH else aG+aK.Unit*aL end
local aH,aI=10,2.5 local aJ,aK,aL,aM=Vector3.zero,false,false,0 local aN=
RaycastParams.new()aN.FilterType=Enum.RaycastFilterType.Exclude local aO,aQ,aT,
aU=0,Vector3.zero,(CFrame.identity)local aV=function(aV,aW)local aX=af.Classes.
Players.get()local aY=aX and aX.Character aN.FilterDescendantsInstances={aV.
Instance,aY and aY.Instance or nil}aN.CollisionGroup=aV.DriverSeat.
CollisionGroup local aZ=aV.Instance local a_=aZ:GetPivot()local a0=os.clock()if
aU~=aZ or a0>aO then local a1,a2=aZ:GetBoundingBox()aU,aO,aQ,aT=aZ,a0+2,a2,a_:
ToObjectSpace(a1)end local a1,a2=pcall(workspace.Blockcast,workspace,a_*aT,aQ,aW
,aN)return if a1 then a2 else nil end local aW=function(aW)local aX=aW.Instance:
GetPivot()local aY=(aX*aT).Position return workspace:Raycast(aY,Vector3.new(0,-(
aQ.Y/2+3),0),aN)~=nil end local aX,aY,aZ=0 local a_=RaycastParams.new()a_.
FilterType=Enum.RaycastFilterType.Exclude local a0=function(a0,a1)local a2=ag[
'Misc/Vehicle/Fly/Limit']if not a2 or not a2.Value then return a1 end local a3=
a0.DriverSeat local a4=os.clock()if aZ~=a0.Instance or a4-aX>0.1 then local a5=
af.Classes.Players.get()local a6=a5 and a5.Character a_.
FilterDescendantsInstances={a0.Instance,a6 and a6.Instance or nil}local a7=
workspace:Raycast(a3.Position,Vector3.new(0,-3E3,0),a_)aY,aX,aZ=if a7 then a7.
Position.Y else nil,a4,a0.Instance end if not aY then return a1 end local a5=ag[
'Misc/Vehicle/Fly/Height'].Value local a6=a3.Position.Y-aY local a7=a6-a5 if a7>
2 then return Vector3.new(a1.X,math.min(a1.Y,-math.min(a7,aH)),a1.Z)elseif a1.Y>
0 then return Vector3.new(a1.X,a1.Y*math.clamp(-a7/5,0,1),a1.Z)end return a1 end
local a1=function(a1)local a2=(af.RealView or workspace.CurrentCamera).CFrame
local a3,a4=a2.LookVector,a2.RightVector local a5=Vector3.zero if aC(Enum.
KeyCode.W)then a5+=a3 end if aC(Enum.KeyCode.S)then a5-=a3 end if aC(Enum.
KeyCode.D)then a5+=a4 end if aC(Enum.KeyCode.A)then a5-=a4 end if aC(Enum.
KeyCode.Space)then a5+=Vector3.yAxis end if aC(Enum.KeyCode.LeftControl)then a5
-=Vector3.yAxis end if a5.Magnitude>0 then local a6=ag['Misc/Vehicle/Fly/Speed']
.Value a5=a5.Unit*(if a1 then math.min(a6,a1)else a6)end return a5,a3 end local
a2,a3,a4={},0 local a5={}local a6=0 local a7=function(a7)local a8=a7.Parent if
a8 and a8~=a4 and a8:IsA'Model'then return`{a8.Name}/{a7.Name}`end return a7.
Name end local a8=function()local a8,a9=0,0 local b=0 for ba=2,#a5 do local bb,
bc=a5[ba-1],a5[ba]local bd=bc[1]-bb[1]if bd>1e-3 then local be=(bc[2]-bb[2]).
Magnitude/bd a8=math.max(a8,be)if ba>2 then a9=math.max(a9,math.abs(be-b)/bd)end
b=be end end return a8,a9,b end local a9=function(a9,b,ba,bb)local bc=a9.
DriverSeat local bd,be,bf=a8()local bg=RaycastParams.new()bg.FilterType=Enum.
RaycastFilterType.Exclude bg.FilterDescendantsInstances={a9.Instance}local bh=
workspace:Raycast(bc.Position,Vector3.new(0,-2E3,0),bg)local bi=if bh then math.
round(bc.Position.Y-bh.Position.Y)else nil local bj={}if aU==a9.Instance then
local bk=OverlapParams.new()bk.FilterType=Enum.RaycastFilterType.Exclude bk.
FilterDescendantsInstances={a9.Instance}local bl=workspace:GetPartBoundsInBox(a9
.Instance:GetPivot()*aT,aQ*0.9,bk)for bm,bn in bl do if#bj<4 then table.insert(
bj,bn.Name)end end end local bk=string.format(
[[Vehicle %s lost %d (%d left)  |  %d st/s, %s up, %s, set %d st/s%s]],a7(b),
math.round(ba-bb),math.round(bb),math.round(bf),if bi then tostring(bi)else
'no ground',if#bj>0 then'inside '..table.concat(bj,', ')else'clear',ag[
'Misc/Vehicle/Fly/Speed'].Value,if ag['Misc/Vehicle/Fly/Safe'].Value then
', safe'else', unsafe')warn(`[Citadelle] {bk}  |  peak {math.round(bd)} st/s, fly {
if aK then'on'else'off'}, landing {tostring(aL)}`)ac.Notify{Text=bk,Icon='info'}
end local b=0 local ba=function()local ba,bb=ag['Misc/Vehicle/Fly/LowerOnHit'],
ag['Misc/Vehicle/Fly/Height']local bc=os.clock()if not ba or not ba.Value or not
ag['Misc/Vehicle/Fly/Enabled'].Value or bc-b<4 then return end local bd=bb.Value
local be=math.max(5,math.floor(bd*0.67))if be<bd then b=bc ag[
'Misc/Vehicle/Fly/Limit']:Set(true)bb:Set(be)ac.Notify(`Hurt in the air: height limit lowered to {
be} st.`,'info')end end ae.Connection(aa.Heartbeat:Connect(function()local bb=
ai()if not bb or not(aK or aL or ag['Misc/Vehicle/Fly/Enabled'].Value)then a4=
nil table.clear(a2)table.clear(a5)return end local bc=os.clock()local bd=bb.
DriverSeat table.insert(a5,{bc,bd.Position})while#a5>2 and bc-a5[1][1]>1 do
table.remove(a5,1)end if a4~=bb.Instance or bc-a3>3 then if a4~=bb.Instance then
table.clear(a2)end a4,a3=bb.Instance,bc for be,bf in bb.Instance:GetDescendants(
)do if bf:IsA'BasePart'and typeof(bf:GetAttribute'Health')=='Vector2'and not a2[
bf]then a2[bf]=bf:GetAttribute'Health'.X end end end for be,bf in a2 do local bg
=be.Parent and be:GetAttribute'Health'if not be.Parent then a2[be]=nil elseif
typeof(bg)=='Vector2'then if bg.X<bf-0.5 and(aK or aL)and bc-a6>0.5 then a6=bc
a9(bb,be,bf,bg.X)ba()end a2[be]=bg.X end end end))do local bb=af.Classes.
VehicleControler.Step local bc=bb and ad.FetchUpvalue(bb,'setWheelSpeeds')if bc
then local bd bd=ad.new(debug.getupvalue(bb,bc),function(be,...)bd(be,...)if not
ag['Misc/Vehicle/NoTireDamage'].Value then return end for bf,bg in be.Wheels:
GetChildren()do local bh=bg.PrimaryPart local bi=bg:FindFirstChild'Drive Motor'
local bj=be.Config.Physics.Wheels[bg.Name]local bk=bh and bh:GetAttribute
'Health'if bi and bj and bj.DoesDrive and typeof(bk)=='Vector2'and bk.Y<0.8 and
bh:FindFirstChild'Attachment'then bi.AngularVelocity/=1-(1-bk.Y/0.8)*0.7 end end
end).Reference else warn
[[[Citadelle] ignore tire damage: could not find the wheel speed function]]end
end local bb local bc=function()if bb then rawset(bb,'Step',nil)bb=nil end end
local bd=function(bd)if bb==bd then return end bc()pcall(function()for be,bf in{
bd.ThrottleSolver,bd.SteerSolver}do bf.Position,bf.Velocity,bf.Target=0,0,0 end
bd:Step(0,Vector3.zero)end)rawset(bd,'Step',function()end)bb=bd end ac.
OnCleanup(bc)ae.Connection(aa.PreSimulation:Connect(function(be)local bf=ai()if
not bf then bc()aJ,aK,aL=Vector3.zero,false,false return end if ag[
'Misc/Vehicle/Fly/NoStep'].Value and(ag['Misc/Vehicle/Fly/Enabled'].Value or aK
or aL)then bd(bf)else bc()end if ag['Misc/Vehicle/AlwaysDrivable'].Value then bf
.Drivable=true end local bg=bf.DriverSeat local bh=ag['Misc/Vehicle/Fly/Enabled'
].Value local bi=ag['Misc/Vehicle/Fly/Safe'].Value if bh and not bi then local
bj,bk=a1()bj=a0(bf,bj)be=be or ah if not aK then aJ=bg.AssemblyLinearVelocity
end aJ=aG(aJ,bj,be)au(bf,aJ*be,al(bg,aj(bg,bk),8,be))aK,aL=true,false return end
if aK and not bh then aL,aM=true,os.clock()end if bh and not aK then aJ=bg.
AssemblyLinearVelocity end if bh then aL=false end aK=bh if bh or aL then local
bj,bk=a1()if aL then bj=Vector3.new(0,-aH,0)bk=bg.CFrame.LookVector else bj=a0(
bf,bj)end aJ=aG(aJ,bj,be)local bl=aJ.Magnitude if bl>0.5 then local bm=bl*0.4+2
local bn=aV(bf,aJ.Unit*bm)if bn and bn.Normal.Magnitude>0.5 then local bo=1-math
.clamp(bn.Distance/bm,0,1)local bp=aJ:Dot(bn.Normal)if bp<0 then aJ-=bn.Normal*
bp*bo end end end au(bf,aJ*be,al(bg,aj(bg,bk),8,be,aI))if aL and(aV(bf,Vector3.
new(0,-3,0))or aW(bf)or os.clock()-aM>25)then aL=false end return end if ag[
'Misc/Vehicle/Upright'].Value then local bj=bg.CFrame.UpVector if bj.Y<0.5 then
bg.AssemblyAngularVelocity=ak(bg,aj(bg,bg.CFrame.LookVector),4)end end end))end
end function a.S()local aa={}local ab=function(ab)local ac={}for ad,ae in ab do
ac[ae.Id]={}end return ac end local ac=function(ac,ad,ae,af,ag,ah,ai)if ae<1 or
af<1 or ae+ag-1>ad.Width or af+ah-1>ad.Height then return false end local aj=ac[
ad.Id]for ak=af,af+ah-1 do for al=ae,ae+ag-1 do local ao=aj[(ak-1)*ad.Width+al]
if ao and ao~=ai then return false end end end return true end local ad=function
(ad,ae,af,ag)local ah=ad[ae.Id]for ai=af.Y,af.Y+af.Height-1 do for aj=af.X,af.X+
af.Width-1 do ah[(ai-1)*ae.Width+aj]=ag end end end local ae=function(ae)local
af={Width=ae.Width,Height=ae.Height,Rotated=ae.Rotated}if not ae.CanTurn or ae.
Width==ae.Height then return{af}end local ag={Width=ae.Height,Height=ae.Width,
Rotated=not ae.Rotated}return if af.Width>af.Height then{af,ag}else{ag,af}end
local af=function(af,ag,ah,ai)local aj=ae(ah)for ak,al in ag do for ao=1,al.
Height do for ap=1,al.Width do for aq,ar in aj do if ac(af,al,ap,ao,ar.Width,ar.
Height,ah.Id)then local as={Container=al.Id,X=ap,Y=ao,Width=ar.Width,Height=ar.
Height,Rotated=ar.Rotated}if not ai or ai(as)then return as,al end end end end
end end return nil end local ag=function(ag,ah)local ai=0 for aj,ak in ah do
local al=ag[ak.Id]local ao={}for ap=1,ak.Height do for aq=1,ak.Width do ao[aq]=
if al[(ap-1)*ak.Width+aq]then 0 else(ao[aq]or 0)+1 end for aq=1,ak.Width do
local ar=math.huge for as=aq,ak.Width do ar=math.min(ar,ao[as])ai=math.max(ai,ar
*(as-aq+1))end end end end return ai end local ah={function(ah)return ah.Width*
ah.Height end,function(ah)return math.max(ah.Width,ah.Height)*100+math.min(ah.
Width,ah.Height)end,function(ah)return math.min(ah.Width,ah.Height)*100+math.
max(ah.Width,ah.Height)end}local ai=function(ai,aj,ak)local al=ab(ai)local ao={}
for ap,aq in ai do ao[aq.Id]=aq end local ap={}for aq,ar in aj do if ar.Fixed
then ad(al,ao[ar.Container],ar,ar.Id)else table.insert(ap,ar)end end table.sort(
ap,function(aq,ar)local as,at=ak(aq),ak(ar)if as~=at then return as>at end if aq
.Group~=ar.Group then return aq.Group<ar.Group end if aq.Name~=ar.Name then
return aq.Name<ar.Name end return aq.Id<ar.Id end)local aq={}for ar,as in ap do
local at,au=af(al,ai,as)if not at then return nil end ad(al,au,at,as.Id)aq[as.Id
]=at end return aq,ag(al,ai)end local aj=function(aj,ak)return aj.Container==ak.
Container and aj.X<ak.X+ak.Width and ak.X<aj.X+aj.Width and aj.Y<ak.Y+ak.Height
and ak.Y<aj.Y+aj.Height end local ak=function(ak,al,ao)local ap=ab(ak)local aq={
}for ar,as in ak do aq[as.Id]=as end local ar={}local as={}for at,au in al do
local av={Container=au.Container,X=au.X,Y=au.Y,Width=au.Width,Height=au.Height,
Rotated=au.Rotated}ar[au.Id]=av ad(ap,aq[av.Container],av,au.Id)local aw=ao[au.
Id]if aw and not(aw.Container==av.Container and aw.X==av.X and aw.Y==av.Y and aw
.Width==av.Width and aw.Height==av.Height)then table.insert(as,au)end end local
at={}local au=function(au,av)ad(ap,aq[ar[au.Id].Container],ar[au.Id],nil)ad(ap,
aq[av.Container],av,au.Id)ar[au.Id]=av table.insert(at,{Id=au.Id,Container=av.
Container,X=av.X,Y=av.Y,Rotated=av.Rotated})end local av=0 while#as>0 do local
aw=false for ax=#as,1,-1 do local az=as[ax]local aA=ao[az.Id]if ac(ap,aq[aA.
Container],aA.X,aA.Y,aA.Width,aA.Height,az.Id)then au(az,aA)table.remove(as,ax)
aw=true end end if aw then continue end av+=1 if av>#al then return nil end
local ax=false for az,aA in{true,false}do for aB,aC in as do local aD=false for
aE,aF in as do if aF~=aC and aj(ar[aC.Id],ao[aF.Id])then aD=true break end end
if not aD then continue end local aE=af(ap,ak,aC,function(aE)if aj(aE,ar[aC.Id])
then return false end if aA then for aF,aG in as do if aG~=aC and aj(aE,ao[aG.Id
])then return false end end end return true end)if aE then au(aC,aE)ax=true
break end end if ax then break end end if not ax then return nil end end return
at end local al=function(al,ao)local ap=ab(al)local aq,ar={},{}for as,at in al
do aq[at.Id]=at ar[at.Id]=as end local as={}for at,au in ao do local av=table.
clone(au)ad(ap,aq[av.Container],av,av.Id)table.insert(as,av)end table.sort(as,
function(at,au)local av,aw=at.Width*at.Height,au.Width*au.Height return if av~=
aw then av>aw else at.Id<au.Id end)local at={}for au=1,10 do local av=false for
aw,ax in as do if ax.Fixed then continue end local az=af(ap,al,ax)local aA=az
and(ar[az.Container]<ar[ax.Container]or(az.Container==ax.Container and(az.Y<ax.Y
or(az.Y==ax.Y and az.X<ax.X))))if aA then ad(ap,aq[ax.Container],ax,nil)ax.
Container,ax.X,ax.Y=az.Container,az.X,az.Y ax.Width,ax.Height,ax.Rotated=az.
Width,az.Height,az.Rotated ad(ap,aq[ax.Container],ax,ax.Id)table.insert(at,{Id=
ax.Id,Container=ax.Container,X=ax.X,Y=ax.Y,Rotated=ax.Rotated})av=true end end
if not av then break end end return at end function aa.Plan(ao,ap)local aq=table
.clone(ao)table.sort(aq,function(ar,as)local at,au=ar.Width*ar.Height,as.Width*
as.Height return if at~=au then at>au else ar.Id<as.Id end)local ar={}for as=#aq
,1,-1 do table.insert(ar,aq[as])end local as={}for at,au in{aq,ar}do for av,aw
in ah do local ax,az=ai(au,ap,aw)if ax then table.insert(as,{Layout=ax,Room=az,
Rank=#as})end end end table.sort(as,function(at,au)return if at.Room~=au.Room
then at.Room>au.Room else at.Rank<au.Rank end)for at,au in as do local av=ak(aq,
ap,au.Layout)if av then return av end end return al(aq,ap),true end return aa
end function a.T()local aa=game:GetService'Lighting'local ab=game:GetService
'RunService'local ac=game:GetService'CollectionService'local ad=a.load'd'local
ae=a.load'v'local af=a.load'A'local ag=a.load'S'local ah=a.load'h'local ai=ad.
Flags local aj=function()local aj=ah.Classes.Players.get()return aj and aj.
Character end local ak=function()local ak=aj()return ak,ak and ak.Inventory end
local al=ad.Notify return function(ao)local ap=ah.Classes.Interactables local aq
={}ah.Inventory=aq local ar=setmetatable({},{__mode='k'})local as=30 local at=
function(at)local au=ar[at]if not au then return end ar[at]=nil pcall(function()
at.SightParts=au.Sight end)end local au=function(au,av)if not ar[au]then ar[au]=
{Sight=rawget(au,'SightParts')}end au.SightParts={av}end ae.NewThread(function()
while true do task.wait(0.5)local av=ai['Misc/Interact/Walls'].Value local aw=
aj()local ax=aw and aw.RootPart ax=ax or(aw and aw.Instance and aw.Instance:
FindFirstChild'HumanoidRootPart')if av and ax then for az,aA in ac:GetTagged
'__Interactable'do local aB=ap.find(aA)if aB then local aC,aD=pcall(aB.
GetPosition,aB)if aC and aD and(aD-ax.Position).Magnitude<=as then pcall(au,aB,
ax)else at(aB)end end end elseif next(ar)then for az in ar do at(az)end end end
end)local av=function()local av,aw=pcall(function()return getloadedmodules()end)
if av and type(aw)=='table'then for ax,az in aw do if az.Name=='Vicinity'then
local aA,aB=pcall(require,az)if aA and type(aB)=='table'and type(rawget(aB,
'Hold'))=='function'then return aB end end end end return nil end local aw=av()
if aw and type(rawget(aw,'LetGo'))=='function'and type(rawget(aw,'Scan'))==
'function'then local ax,az,aA ax=af.new(aw.Hold,function(aB,aC)if ai[
'Misc/InstantUse'].Value and type(aC)=='table'then aC.Seconds=0 end return ax(aB
,aC)end).Reference az=af.new(aw.LetGo,function(aB,...)local aC=aB.Searching if
ai['Misc/InstantUse'].Value and type(aC)=='table'and aB.Entries[aC.Id]==aC then
return end return az(aB,...)end).Reference aA=af.new(aw.Scan,function(aB,...)
local aC=table.pack(aA(aB,...))if ai['Misc/InstantUse'].Value and ai[
'Misc/Interact/AutoSearch'].Value and not aB.Searching then for aD,aE in aB.
Entries do if aE.State=='Search'and not aE.Locked and aE.Card then pcall(aB.Hold
,aB,aE)break end end end return table.unpack(aC,1,aC.n)end).Reference else warn
[[[Citadelle] instant interact: could not find the inventory's search list (getloadedmodules or the Vicinity module)]]
end local ax local az=function()local az=aa:FindFirstChild'GameMenuBlur'if az
and ax then az.Size=ax end ax=nil end ae.Connection(ab.RenderStepped:Connect(
function()if ai['Misc/Interact/NoBlur'].Value then local aA=aa:FindFirstChild
'GameMenuBlur'if aA and aA.Size~=0 then ax=aA.Size aA.Size=0 end elseif ax then
az()end end))local aA=0 local aB=function(aB,aC,aD)local aE,aF for aG,aH in aB.
Containers do if aH.IsCarried then for aI,aJ in aH.Occupants do local aK=aJ.
UseValue and aJ.UseValue[aC]local aL=aJ.UseRestore and aJ.UseRestore[aC]if aJ.
ConsumeConfig and(aJ.Type=='Consumable'or(aD and aJ.Type=='Medical'))then local
aM=(if type(aK)=='number'then aK else 0)+(if type(aL)=='table'and type(aL.Amount
)=='number'then aL.Amount else 0)if aM>0 and(not aE or aM<aF)then aE,aF=aJ,aM
end end end end end return aE end local aC={}ae.NewThread(function()while true
do task.wait(1)if not ai['Misc/Consume/Enabled'].Value or os.clock()-aA<4 then
continue end local aD,aE=ak()if not aD or not aE or aD.UsingItem~=false or aD.
Sitting then continue end if not aD.Health or aD.Health:Get()<=0 then continue
end local aF=ai['Misc/Consume/Medical'].Value local aG={{Stat='Hydration',Below=
ai['Misc/Consume/Drink'].Value,Medical=false},{Stat='Energy',Below=ai[
'Misc/Consume/Eat'].Value,Medical=false},{Stat='Health',Below=ai[
'Misc/Consume/Heal'].Value,Medical=aF}}for aH,aI in aG do local aJ=aD[aI.Stat]if
aJ and os.clock()>=(aC[aI.Stat]or 0)and aJ:Get(true)*100<aI.Below then local aK=
aB(aE,aI.Stat,aI.Medical)if aK then aA=os.clock()local aL=aK.UseRestore and aK.
UseRestore[aI.Stat]if type(aL)=='table'and type(aL.Time)=='number'then aC[aI.
Stat]=os.clock()+aL.Time end task.spawn(function()local aM,aN=pcall(aD.
EquipOverwriteUseSequence,aD,aK)if aM and aN and ai['Misc/Consume/Notify'].Value
then al(string.format('Used %s (%s at %d%%)',aK.DisplayName or aK.Name,aI.Stat,
math.round(aJ:Get(true)*100)),'check')end end)break end end end end end)local aD
={}local aE=function(aE,aF)local aG=aE.FireConfig if not aG then return 0 end if
aF=='Muzzle Velocity'then return tonumber(aG.MuzzleVelocity)or 0 end local aH=(
tonumber(aG.Damage)or 0)*(tonumber(aG.PelletCount)or 1)if aF=='Damage Per Shot'
then return aH end local aI=aG.AutoFireRate or aG.SemiFireRate or aG.
BurstFireRate or aG.FireRate return aH*(tonumber(aI)or 0)/60 end local aF=
function(aF,aG)if not aF.FireConfig or aG.Caliber~=aF.Caliber then return false
end if aF.FireConfig.InternalMag then return aG.Type=='Ammo'and aG.SubType~=
'Magazine'end return aG.SubType=='Magazine'and type(aF.MagazineTypes)=='table'
and table.find(aF.MagazineTypes,aG.Name)~=nil end local aG=function(aG,aH)local
aI=aG.UseValue and aG.UseValue[aH]local aJ=aG.UseRestore and aG.UseRestore[aH]
return(type(aI)=='number'and aI or 0)+(type(aJ)=='table'and tonumber(aJ.Amount)
or 0)>0 end local aH=function(aH)local aI,aJ={},{}local aK=function(aK)if type(
aK)=='table'and aK.Type=='Firearm'then table.insert(aI,aK)end end for aL,aM in
aH.Equipment do if type(aM)~='table'then continue end local aN=rawget(aM,'Items'
)if type(aN)=='table'then for aO,aQ in aN do aK(aQ)end else aK(aM)end end for aL
,aM in aH.Utilities do table.insert(aJ,aM)end for aL,aM in aH.Containers do if
aM.IsCarried then for aN,aO in aM.Occupants do table.insert(aJ,aO)end end end
return aI,aJ end local aI=function(aI,aJ)local aK=0 for aL,aM in aI do if aJ(aM)
then aK+=1 end end return aK end local aJ=function(aJ,aK,aL,aM)if aK.Type==
'Firearm'then local aN=aK.EquipSlot local aO=aN and aJ.Equipment[aN]if aN and
not aJ:IsEquipped(aN)then return'Equip'end if ai['Misc/Loot/Upgrade'].Value and
type(aO)=='table'and not rawget(aO,'Items')then local aQ=ai['Misc/Loot/RankBy'].
Value if aE(aK,aQ)>aE(aO,aQ)*1.1 then return'Equip'end end if aI(aM,function(aQ)
return aQ.Type=='Firearm'end)<ai['Misc/Loot/SpareGuns'].Value then return
'Pickup'end return nil end for aN,aO in aL do if aF(aO,aK)then if aO.FireConfig.
InternalMag then local aQ=0 for aT,aU in aM do if aF(aO,aU)then aQ+=tonumber(aU.
Amount)or 0 end end return if aQ<ai['Misc/Loot/Rounds'].Value then'Pickup'else
nil end local aQ=aI(aM,function(aQ)return aF(aO,aQ)and(tonumber(aQ.Amount)or 0)>
0 end)return if aQ<ai['Misc/Loot/Mags'].Value and(tonumber(aK.Amount)or 0)>0
then'Pickup'else nil end if aK.Type=='Ammo'and aK.SubType~='Magazine'and aK.
Caliber==aO.Caliber then local aQ=0 for aT,aU in aM do if aU.Type=='Ammo'and aU.
SubType~='Magazine'and aU.Caliber==aO.Caliber then aQ+=tonumber(aU.Amount)or 0
end end return if aQ<ai['Misc/Loot/Rounds'].Value then'Pickup'else nil end end
if aK.Type=='Ammo'then return nil end if aK.ConsumeConfig then local aN=function
(aN,aO)return if aI(aM,aO)<ai[aN].Value then'Pickup'else nil end if aK.Type==
'Medical'then return aN('Misc/Loot/Meds',function(aO)return aO.Type=='Medical'
end)end for aO,aQ in{['Misc/Loot/Food']='Energy',['Misc/Loot/Drinks']=
'Hydration'}do if aG(aK,aQ)then return aN(aO,function(aT)return aT.ConsumeConfig
~=nil and aG(aT,aQ)end)end end return nil end if not ai['Misc/Loot/Gear'].Value
then return nil end if aK.EquipSlot and not aJ:IsEquipped(aK.EquipSlot)then
return'Equip'end if aK.CanSlotAsUtility and not aK.AutoSlottingBlocked and aI(aM
,function(aN)return aN.Name==aK.Name end)==0 and aJ:ItemPickupCheck(aK)then
return'Pickup'end return nil end local aK={}local aL=function(aL)for aM,aN in aL
.Containers do if aN.IsCarried then for aO,aQ in aN.Occupants do aK[aQ.Id]=true
end end end for aM,aN in aL.Equipment or{}do if type(aN)=='table'then local aO=
rawget(aN,'Items')for aQ,aT in if type(aO)=='table'then aO else{aN}do if type(aT
)=='table'and aT.Id then aK[aT.Id]=true end end end end end local aM=function()
local aM,aN=ak()if aN then aL(aN)end if not aM or not aN or aM.UsingItem~=false
or not aM.Health or aM.Health:Get()<=0 then return end local aO,aQ=aH(aN)local
aT=os.clock()for aU,aV in aN.Containers do if aV.IsCarried or(aV==aN.
GroundContainer and not ai['Misc/Loot/Ground'].Value)then continue end for aW,aX
in aV.Occupants do if aX.Destroyed or aK[aX.Id]or aT<(aD[aX.Id]or 0)then
continue end local aY=aJ(aN,aX,aO,aQ)if not aY or(aY=='Pickup'and not aN:
ItemPickupCheck(aX))then continue end aD[aX.Id]=aT+15 if aY=='Equip'then aN:
RequestAndWait('Equip',aX.Id)else aN:RequestAndWait('Pickup',aX.Id,aV.Id)end
return true end end end ae.NewThread(function()while true do task.wait(0.25)if
not ai['Misc/Loot/Enabled'].Value then table.clear(aD)table.clear(aK)continue
end local aN,aO=pcall(aM)if not aN then warn('[Citadelle] auto loot: '..
tostring(aO))task.wait(5)elseif aO then task.wait(ai['Misc/Loot/Delay'].Value)
end end end)local aN=false local aO=function(aO,aQ)local aT,aU,aV,aW={},0,0,0
local aX=aO.RequestFinished:Connect(function(aX,aY)if aT[aX]then aT[aX]=nil aV+=
1 if aY then aW+=1 end end end)for aY,aZ in aQ do local a_,a0=pcall(aO.Request,
aO,table.unpack(aZ))if a_ and a0 then aT[a0]=true aU+=1 end end local aY=os.
clock()+5 while aV<aU and os.clock()<aY do task.wait(0.05)end pcall(aX.
Disconnect,aX)return aW end local aQ=function(aQ)if aN then return end local aT,
aU=ak()if not aU then return end aN=true task.spawn(function()local aV,aW=pcall(
aQ,aU)aN=false if not aV then warn(`[Citadelle] inventory: {aW}`)end end)end
function aq.DumpAll()aQ(function(aT)local aU=0 for aV=1,3 do local aW={}for aX,
aY in aT.Containers do if aY.IsCarried then for aZ,a_ in aY.Occupants do if not
a_.Destroyed then table.insert(aW,{'Drop',a_.Id,a_.Rotated})end end end end if#
aW==0 then break end local aX=aO(aT,aW)aU+=aX if aX==0 then break end task.wait(
0.3)end al(aU..' items dropped','check')end)end local aT=function(aT)local aU=ah
.Libraries.InventoryModel local aV,aW={},{}for aX,aY in aT.Containers do if not
aY.IsCarried or aY.IsGround or not aU.isOpen(aY)then continue end table.insert(
aV,{Id=aY.Id,Width=aY.Size[1],Height=aY.Size[2]})for aZ,a_ in aY.Occupants do if
not a_.Destroyed and a_.GridPosition and a_.GridSize then table.insert(aW,{Id=a_
.Id,Name=tostring(a_.Name),Group=`{a_.Type}/{a_.SubType}`,Width=a_.GridSize[1],
Height=a_.GridSize[2],Rotated=a_.Rotated==true,CanTurn=a_.IconRotationDirection
~=0,Fixed=aU.hasContents(a_)==true or aU.isHandCarried(a_)==true,Container=aY.Id
,X=a_.GridPosition[1],Y=a_.GridPosition[2]})end end end return aV,aW end local
aU=function(aU)local aV={}for aW,aX in aU.Containers do if aX.IsCarried and not
aX.IsGround then for aY,aZ in aX.Occupants do local a_,a0=tonumber(aZ.Amount),
tonumber(aZ.Capacity)if not aZ.Destroyed and aZ.Type=='Ammo'and aZ.SubType~=
'Magazine'and a_ and a0 and a_>0 and a_<a0 then aV[aZ.Name]=aV[aZ.Name]or{}table
.insert(aV[aZ.Name],{Id=aZ.Id,Amount=a_,Capacity=a0})end end end end local aW,aX
={},0 for aY,aZ in aV do table.sort(aZ,function(a_,a0)return a_.Amount>a0.Amount
end)local a_,a0=1,#aZ while a_<a0 do local a1,a2=aZ[a_],aZ[a0]local a3=math.min(
a1.Capacity-a1.Amount,a2.Amount)table.insert(aW,{'Craft',a1.Id,a2.Id})a1.Amount
+=a3 a2.Amount-=a3 if a2.Amount<=0 then a0-=1 aX+=1 end if a1.Amount>=a1.
Capacity then a_+=1 end end end if#aW>0 then aO(aU,aW)task.wait(0.2)end return
aX end function aq.Organize()aQ(function(aV)local aW=aj()if not aW or aW.
UsingItem~=false then al('Finish using your item first.','info')return end local
aX=aU(aV)local aY=0 for aZ=1,3 do local a_,a0=aT(aV)local a1,a2=ag.Plan(a_,a0)if
#a1==0 then if a2 and aY==0 then al(
'Too full to rearrange. Drop something and try again.','info')return end break
end local a3={}for a4,a5 in a1 do table.insert(a3,{'Move',a5.Id,a5.Container,{a5
.X,a5.Y},a5.Rotated})end local a4=aO(aV,a3)aY+=a4 if a4==#a3 then break end task
.wait(0.3)end al(if aY==0 and aX==0 then'Your inventory is already organized.'
else'Inventory organized.','check')end)end ad.OnCleanup(function()for aV in ar
do at(aV)end az()end)end end function a.U()local aa=game:GetService'Players'
local ab=game:GetService'RunService'local ac=game:GetService'GuiService'local ad
=a.load'd'local ae=a.load'v'local af=a.load'h'local ag=ad.Flags local ah=aa.
LocalPlayer local ai=ad.Notify local aj=function(aj)return if aj.DisplayName~=aj
.Name then`{aj.DisplayName} (@{aj.Name})`else aj.Name end return function(ak)
local al local ao=false ae.NewThread(function()while true do local ap,aq=pcall(
function()local ap=af.Interface.Hotbar local aq=ap:GetTop()if not aq then return
nil end local ar=ap.Gui:FindFirstAncestorWhichIsA'ScreenGui'return aq+(if ar and
not ar.IgnoreGuiInset then ac:GetGuiInset().Y else 0)end)if ap then al=aq elseif
not ao then ao=true warn(`[Citadelle] notification position: {aq}`)end task.
wait(0.2)end end)ad.Window.NotifyLimit=function()return al end ad.OnCleanup(
function()ad.Window.NotifyLimit=nil end)ae.NewThread(function()local ap=false
while true do task.wait(0.25)local aq,ar,as=pcall(function()local aq=af.Classes.
Players.get()local ar=aq and aq.Character and aq.Character.Health local as=ar
and ar:Get()return as and as/math.max(ar.Max or 100,1),as end)if aq and ar and
ar>0 then local at=ag['Misc/LowHealth/Threshold'].Value/100 if ar>=at+0.1 then
ap=false elseif ar<at and not ap and ag['Misc/LowHealth'].Value then ap=true ai{
Text=`Low health: {math.round(as)} left`,Icon='info'}end else ap=false end end
end)ae.NewThread(function()local ap,aq={},{}while true do task.wait(0.5)local ar
=ah.Character and ah.Character:FindFirstChild'HumanoidRootPart'local as=ag[
'Misc/NearbyPlayer/Range'].Value local at=os.clock()for au,av in aa:GetPlayers()
do local aw=av~=ah and ar and av.Character and av.Character:FindFirstChild
'HumanoidRootPart'local ax=aw and(aw.Position-ar.Position).Magnitude if ax and
ax<=as then if not ap[av]then ap[av]=true local az=false pcall(function()az=af.
Interface.PlayerList:IsSquadCharacter(av.Character)end)if ag['Misc/NearbyPlayer'
].Value and not az and at-(aq[av]or-math.huge)>30 then aq[av]=at ai{Text=`{aj(av
)} is nearby  |  {math.round(ax)} studs`,Icon='user'}end end else ap[av]=nil end
end for au,av in{ap,aq}do for aw in av do if not aw.Parent then av[aw]=nil end
end end end end)ae.Connection(aa.PlayerAdded:Connect(function(ap)if ag[
'Misc/JoinAlerts'].Value then ai(`{aj(ap)} joined`,'user')end end))ae.
Connection(aa.PlayerRemoving:Connect(function(ap)if ag['Misc/JoinAlerts'].Value
and ap~=ah then ai(`{aj(ap)} left`,'user')end end))local ap,aq,ar,as={},{},{},{}
local at={}local au=4 af.StaffRanks=ap local av=function()if not ag[
'Misc/Staff/Alert'].Value then return end for av,aw in ap do if not as[av]then
as[av]=true ai{Text=`Staff in the server: {aj(av)}, {aw}`,Icon='user'}if ag[
'Misc/Staff/Leave'].Value then ah:Kick(`Left because a staff member is here: {
aj(av)}, {aw}`)end end end if ag['Misc/Staff/Unload'].Value and next(ap)then ad.
Unload()end end local aw=function(aw)local ax,az,aA=false,false task.spawn(
function()az,aA=pcall(af.Configs.Staff,aw)ax=true end)while not ax do task.wait(
)end return az,aA end local ax=function(ax)if ax==ah or aq[ax]or ar[ax]or os.
clock()-(at[ax]or-math.huge)<au then return end ar[ax]=true local az,aA=aw(ax)ar
[ax]=nil if not az or not ax.Parent then at[ax]=os.clock()return end aq[ax]=true
if aA then ap[ax]=aA local aB=af.StaffList if aB then aB:SetTag(ax,aA,true,true)
aB:Refresh()end end av()end af.StaffCheck=function()table.clear(as)for az,aA in
aa:GetPlayers()do task.spawn(ax,aA)end av()end ad.OnCleanup(function()af.
StaffCheck=nil end)ae.Connection(aa.PlayerAdded:Connect(function(az)task.spawn(
ax,az)end))ae.Connection(aa.PlayerRemoving:Connect(function(az)aq[az],ar[az],ap[
az],as[az],at[az]=nil,nil,nil,nil,nil end))ae.NewThread(function()while true do
for az,aA in aa:GetPlayers()do if not aq[aA]and aA~=ah then task.spawn(ax,aA)end
end av()task.wait(1)end end)ae.NewThread(function()while true do task.wait(0.25)
local az=af.StaffList if az then local aA=false for aB,aC in ap do if aB.Parent
and az:SetTag(aB,aC,true,true)then aA=true end end if aA then az:Refresh()end
end end end)local az=af.Interface.DeathScreen local aA=az.Start local aB,aC=15,
45 local aD local aE local aF,aG local aH={}local aI=function(aI)if _P.cfg==
'Debug'then table.insert(aH,`{os.date'%X'}  {aI}`)while#aH>60 do table.remove(aH
,1)end pcall(writefile,'Citadelle/spawnlog.txt',table.concat(aH,'\n'))end end
local aJ=0 local aK=function(aK,aL)local aM,aN=pcall(function()local aM=af.
Classes.Players.get()local aN=aM and aM.Character local aO=aL:FindFirstChild
'HumanoidRootPart'return`character {aK}: in the world {aL:IsDescendantOf(
workspace)}, `..`anchored {aO and aO.Anchored}, the one you hold {aN~=nil and aN
.Instance==aL}, `..`the one Roblox says is yours {ah.Character==aL}`end)aI(if aM
then aN else`character {aK}: could not look: {aN}`)end local aL for aM,aN in
debug.getupvalues(af.Libraries.Network.Add)do if type(aN)=='table'and type(
rawget(aN,'Load Character'))=='function'then aL=aN break end end if aL then
local aM=aL['Load Character']local function aN(aO)aE=os.clock()if aF and os.
clock()-aF<aC then aI
[[another character arrived while one is being built: it waits its turn]]aG=aO
task.delay(aC,function()if aG==aO then aG,aF=nil,nil aN(aO)end end)return end
while aO do aF,aG=os.clock(),nil aJ+=1 local aQ,aT=aJ,aO.Instance aI(`character {
aQ} arrived`)local aU,aV=pcall(aM,aO)if aU then pcall(function()local aW=af.
Libraries.Interface if aW:IsVisible'DeathScreen'then aW:Hide'DeathScreen'aI(`character {
aQ}: took the death screen away`)end end)end aI(if aU then`character {aQ} built`
else`character {aQ} failed to build: {aV}`)task.delay(5,aK,aQ,aT)task.delay(40,
aK,aQ,aT)aO=aG if not aU then warn('[Citadelle] loading your character:',aV)end
end aF=nil end aL['Load Character']=aN ad.OnCleanup(function()if aL[
'Load Character']==aN then aL['Load Character']=aM end end)else warn
"[Citadelle] respawn: the game's load message was not found"end local aM=
function()local aM,aN=pcall(af.Libraries.Cameras.GetCamera,af.Libraries.Cameras,
'Corpse')return if aM then aN else nil end local aN=function()local aN=af.
Classes.Players.get()return aN~=nil and aN.Character~=nil end local aO=function(
aO)local aQ=os.clock()task.spawn(function()pcall(function()af.Interface.
DamageCorners:Clear()end)pcall(function()af.Libraries.Network:Fetch
'Death Sequence Complete'end)if aD==aO and not aN()then local aT,aU=pcall(af.
Classes.Players.playButtonPress)if not aT then warn(
'[Citadelle] instant respawn:',aU)end end end)while aD==aO and not aN()do if aE
and aE>=aQ then if os.clock()-aE>=aC then break end elseif os.clock()-aQ>=aB
then break end task.wait(0.1)end if aD==aO and not aN()then aD=nil aI
'no character in time: showing the death screen'ai(
'The server did not respawn you, here is the death screen.','info')aA(az)end end
az.Start=function(aQ,...)local aT=aM()if ag['Misc/FastRespawn'].Value and aT and
aD==aT.StartTime then return end return aA(aQ,...)end ae.Connection(ab.Heartbeat
:Connect(function()if not ag['Misc/FastRespawn'].Value then return end local aQ=
aM()if aQ and aQ.Enabled and aQ.StartTime and aD~=aQ.StartTime and os.clock()-aQ
.StartTime>=ag['Misc/FastRespawn/Delay'].Value then aD=aQ.StartTime task.spawn(
aO,aD)end end))ad.OnCleanup(function()aD=nil az.Start=aA end)af.FixRespawn=
function()pcall(function()af.Interface.Fade:SetText''end)pcall(function()af.
Interface.Fade:Fade(1,0.3)end)local aQ=af.Classes.Players.get()if aQ and aQ.
Character then pcall(function()af.Libraries.Cameras:SetCurrent'Character'end)ai(
'You are in the world. The loading screen is cleared.','info')return end local
aT,aU=pcall(function()af.Interface.MainMenu:Start('Home',af.Classes.Players.
playButtonPress)end)if aT then ai('No character yet. Press Play to spawn again.'
,'info')else warn('[Citadelle] fix respawn screen:',aU)ai(
'The loading screen is cleared, but the menu would not open.','info')end end ad.
OnCleanup(function()af.FixRespawn=nil end)local aQ,aT=2.5,14 local aU,aV=false
local aW=function()local aW,aX=pcall(function()local aW=af.Interface.Fade.Gui.
Cover return if aW.Visible and aW.GroupTransparency<0.9 then aW.TextCanvas.Label
.Text else''end)return if aW then aX else''end ae.NewThread(function()while true
do task.wait(0.5)if not ag['Misc/AutoFixLoading'].Value or aW()~=
'LOADING CHARACTER...'then aV,aU=nil,false continue end aV=aV or os.clock()local
aX=os.clock()-aV local aY=af.Classes.Players.get()if aY and aY.Character then if
aX>=aQ then af.FixRespawn()aV,aU=nil,false end elseif aX>=aT and not aU and not
aF then aU=true af.FixRespawn()end end end)local aX=aL and aL[
'Prompt Invite To Squad']local aY,aZ=pcall(function()local aY=debug.getupvalue(
aX,1)assert(type(debug.getupvalue(aY,1))=='table')assert(type(debug.getupvalue(
aY,2))=='boolean')assert(type(debug.getupvalue(aY,3))=='table')return aY end)if
aY then local a_=false local a0=function(a0)local a1,a2=debug.getupvalue(aZ,1),
debug.getupvalue(aZ,2)local a3=debug.getupvalue(aZ,3)if a2 or(a1[a0]and os.
clock()-a1[a0]<30)then return false end for a4,a5 in a3 do if a5.Player==a0 then
return false end end table.insert(a3,{Player=a0,ExpiresAt=0})return true end
local a1=function(a1,...)if not a_ and a1 and ag['Misc/InviteBlocker'].Value
then local a2,a3=pcall(a0,a1)if a2 and a3 then return elseif not a2 then warn(
'[Citadelle] invite blocker:',a3)end end return aX(a1,...)end aL[
'Prompt Invite To Squad']=a1 ad.OnCleanup(function()a_=true if aL[
'Prompt Invite To Squad']==a1 then aL['Prompt Invite To Squad']=aX end end)else
warn[[[Citadelle] invite blocker: the game's invite handling was not found]]end
end end function a.V()game:GetService'Players'local aa=game:GetService
'RunService'local ab=game:GetService'UserInputService'local ac=game:GetService
'CollectionService'local ad=a.load'd'local ae=a.load'v'local af=a.load'h'local
ag=ad.Flags return function(ah)local ai=function()local ai=af.Classes.Players.
get()local aj=ai and ai.Character if aj and not aj.Destroyed then return aj end
return nil end local aj=function(aj)if typeof(aj)~='EnumItem'then return false
end if aj.EnumType==Enum.KeyCode then return ab:IsKeyDown(aj)end return ab:
IsMouseButtonPressed(aj)end local ak=function()return af.Libraries.Interface:
IsVisible'MainMenu'==true end local al=false local ao=0 local ap=function(ap)
local aq=ap.EquippedItem local ar=aq and aq.Type=='Firearm'and aq.KickbackWalk
local as=ap.MoveImpulses if not ar or not as then return end for at=#as,1,-1 do
if math.abs(as[at].Direction.Magnitude-ar.Speed)<1e-3 then table.remove(as,at)
end end end local aq=function(aq)local ar=aq.EquippedItem return not(ar and ar.
CanTurnCharacter and not aq.AtEaseInput and aq.MoveVector.Z>-0.707)end local ar=
function(ar)return ag['Misc/Actions/ShootSprint'].Value and al and os.clock()-ao
<0.4 and not(ar.Zooming or ar.CrouchingInput or ar.Climbing or ar.Sitting)and
not(ar.Shoving or ar.Staggered or ar.FallImpacting or ar.UsingItem==true and ar.
EquippedItem and ar.EquippedItem.ConsumeConfig)and ar.MoveVector.Magnitude>0.01
and aq(ar)end local as=function(as)local at=as.EquippedItem local au=as.
MoveState=='Falling'and ag['Misc/Actions/JumpAim'].Value local av=(as.MoveState
=='Climbing'or as.MoveState=='Sitting')and ag['Misc/Actions/LadderEquip'].Value
if not((au or av)and as.AimingInput and at and at.AimFieldOfView)then return
false end if as.RunningInput and not(at.CanTurnCharacter and not as.AtEaseInput
and as.MoveVector.Z>-0.707)then return false end if at.
FireRateReloadingDisablesADS then local aw=workspace:GetServerTimeNow()if(at.
FireRateReloadDisablesADSDelay or 0)<aw-at.LastShot and aw<at.NextShotValid then
return false end end return true end local at=0 local au=function(au,av,...)
local aw=rawget(au,'Unequip')rawset(au,'Unequip',function()end)local ax,az=
pcall(av,...)rawset(au,'Unequip',aw)if not ax then error(az,0)end return az end
local av=function(av,aw,...)local ax,az=av.Climbing,av.Mounting local aA,aB=av.
Dismounting,av.Sitting av.Climbing,av.Mounting,av.Dismounting,av.Sitting=false,
false,false,false local aC,aD=pcall(aw,...)av.Climbing,av.Mounting=ax,az av.
Dismounting,av.Sitting=aA,aB if not aC then error(aD,0)end return aD end local
aw=function(aw)return ag['Misc/Actions/LadderEquip'].Value and(aw.Climbing or aw
.Mounting or aw.Dismounting or aw.Sitting)end local ax local az=function()local
az=ax if not az then return end ax=nil rawset(az.Spring,'StepTo',nil)rawset(az.
Falling,'Fire',nil)rawset(az.Character,'Equip',nil)rawset(az.Character,
'TryClimbing',nil)rawset(az.Character,'TryVaulting',nil)rawset(az.Character,
'SetSitting',nil)az.Actions.Reload=az.Reload pcall(function()az.Sprinting:
Disconnect()end)end local aA=function(aA)az()local aB=aA.MoveSpeedSpring local
aC=aA.Falling local aD=aB.StepTo local aE=aC.Fire rawset(aB,'StepTo',function(aF
,aG,...)local aH=af.Configs.Character.MoveSpeeds if as(aA)then aA.Zooming=true
end if af.FreeCamActive then aG=0 elseif not aA.Rubberbanding then if ag[
'Misc/Actions/InventoryMove'].Value and ak()and not(aA.Shoving or aA.Staggered
or aA.FallImpacting)then local aI=if aA.CrouchingInput then'Crouching'elseif aA.
RunningInput then'Running'else'Walking'aG=aH[aI]end if ag[
'Misc/Actions/AimSprint'].Value and aA.Zooming and al and aA.MoveVector.
Magnitude>0.01 then aG=aH.Running end if ar(aA)and not ak()then aG=math.max(aG,
aH.Running)ap(aA)end end return aD(aF,aG,...)end)rawset(aC,'Fire',function(aF,
...)if ag['Misc/Actions/UseFalling'].Value or(af.Flying and af.Flying())then
return end return aE(aF,...)end)local aF=aA.Equip rawset(aA,'Equip',function(aG,
aH,...)if not aw(aG)then return aF(aG,aH,...)end local aI=av(aG,aF,aG,aH,...)if
aI then aG.ClimbingReEquip=nil end return aI end)local aG=aA.TryClimbing rawset(
aA,'TryClimbing',function(aH,...)if af.Flying and af.Flying()then return false
end if not ag['Misc/Actions/LadderEquip'].Value then return aG(aH,...)end local
aI=au(aH,aG,aH,...)if aI then aH.ClimbingReEquip=nil end return aI end)local aH=
aA.TryVaulting rawset(aA,'TryVaulting',function(aI,...)if af.Flying and af.
Flying()then return false end return aH(aI,...)end)local aI=aA.SetSitting
rawset(aA,'SetSitting',function(aJ,...)if not ag['Misc/Actions/LadderEquip'].
Value then return aI(aJ,...)end return au(aJ,aI,aJ,...)end)local aJ=aA.Actions
local aK=aJ.Reload aJ.Reload=function(aL,...)if not aw(aL)then return aK(aL,...)
end return av(aL,aK,aL,...)end al=aA.RunningInput==true ax={Character=aA,Spring=
aB,Falling=aC,Actions=aJ,Reload=aK,Sprinting=aA.SprintInputChanged:Connect(
function(aL)al=aL==true end)}end local aB=af.Libraries.Vaulting local aC=aB.
GetVaultSequence aB.GetVaultSequence=function(aD,aE,aF,aG,aH,aI,aJ,...)if ag[
'Misc/Actions/InstantVault'].Value then aJ=(aJ or 1)*0.15 end return aC(aD,aE,aF
,aG,aH,aI,aJ,...)end local aD={}local aE=function(aE)if not aD[aE]then aD[aE]=
true ac:RemoveTag(aE,'Swim Surface')end end local aF=function()for aF in aD do
ac:AddTag(aF,'Swim Surface')end table.clear(aD)end local aG=function()local aG=
ai()if not aG or not aG.IsVehicleDriver or not aG.Vehicle then return false end
local aH=af.Classes.VehicleControler.get(aG.Vehicle)return aH~=nil and aH.Config
~=nil and aH.Config.Physics~=nil and aH.Config.Physics.BoatMode==true end local
aH=function()if ag['Misc/Actions/NoSwim'].Value and not aG()then for aH,aI in ac
:GetTagged'Swim Surface'do aE(aI)end elseif next(aD)then aF()end end local aI={}
local aJ=function(aJ,aK,aL)local aM=table.isfrozen(aJ)if aM then setreadonly(aJ,
false)end aJ.AimSpeed,aJ.CameraZoom=aK,aL if aM then setreadonly(aJ,true)end end
local aK=function()for aK,aL in aI do pcall(aJ,aK,aL[1],aL[2])end table.clear(aI
)end local aL=function(aL)if not ag['Misc/Actions/InstantAim'].Value then if
next(aI)then aK()pcall(aL.Animator.RunAction,aL.Animator,'Refresh Tool Data')end
return end local aM=aL.EquippedItem local aN=aM and aM.Handling if not aN or aI[
aN]or not(aN.AimSpeed and aN.CameraZoom)then return end local aO={aN.AimSpeed,aN
.CameraZoom}aJ(aN,{60,1},{60,1})aI[aN]=aO aL.Animator:RunAction
'Refresh Tool Data'local aQ=af.Libraries.Cameras:GetCamera'Character'if aQ and
aQ.FovSpring then aQ.FovSpring:Retune(60,1)end end local aM={0,-1.4,-2.6}local
aN=function(aN)local aO=aN.RootPart local aQ=workspace.CurrentCamera if aN.
MoveVector.Z>=0 or aN.Climbing or aN.Sitting or aN.Vehicle or aN.Vaulting then
return end local aT=aQ.CFrame.LookVector local aU=Vector3.new(aT.X,0,aT.Z)if aU.
Magnitude<1e-3 then return end local aV=RaycastParams.new()aV.FilterType=Enum.
RaycastFilterType.Exclude aV.FilterDescendantsInstances={aN.Instance,workspace:
FindFirstChild'Effects'}aV.RespectCanCollide=true for aW,aX in aM do if
workspace:Raycast(aO.Position+Vector3.new(0,aX,0),aU.Unit*2.5,aV)then local aY=
aN.Humanoid if aY:GetState()==Enum.HumanoidStateType.Running then aY:
ChangeState(Enum.HumanoidStateType.Freefall)end local aZ=aO.
AssemblyLinearVelocity aO.AssemblyLinearVelocity=Vector3.new(aZ.X,ag[
'Misc/Spider/Speed'].Value,aZ.Z)return end end end ae.Connection(aa.Stepped:
Connect(function()local aO=ai()if aO and aO.RootPart and ag[
'Misc/Spider/Enabled'].Value then aN(aO)end end))local aO=false af.SprintReport=
function()return aO end local aQ=function()local aQ=ai()aH()if not aQ then aO=
false az()return end if not ax or ax.Character~=aQ then aA(aQ)end aL(aQ)local aT
=af.Configs.Keybinds.Character local aU=ak()local aV=aQ.Climbing or aQ.Sitting
or aQ.Vehicle if ag['Misc/Actions/InventoryMove'].Value and aU and not ab:
GetFocusedTextBox()then local aW=(if aj(aT.MoveRight.Key)then 1 else 0)-(if aj(
aT.MoveLeft.Key)then 1 else 0)local aX=(if aj(aT.MoveBackwards.Key)then 1 else 0
)-(if aj(aT.MoveForwards.Key)then 1 else 0)aQ.MoveVector=Vector3.new(aW,0,aX)if
aT.Sprint.Mechanism.Value=='Hold'then aQ.RunningInput=aj(aT.Sprint.Key)end end
local aW,aX=aQ.UseItemInput,aQ.AimingInput local aY=aQ.EquippedItem if aW and aY
and aY.Type=='Firearm'then ao=os.clock()end if aT.Sprint.Mechanism.Value=='Hold'
then al=aj(aT.Sprint.Key)end local aZ=ag['Misc/Actions/AlwaysSprint'].Value if
aZ then al=not aQ.CrouchingInput end local a_=aQ.MoveVector.Magnitude>0.01 if
not aV and not aQ.CrouchingInput then if aX then if ag['Misc/Actions/AimSprint']
.Value then aQ.RunningInput=false end elseif al and ag[
'Misc/Actions/ShootSprint'].Value then aQ.RunningInput=true elseif aZ and a_ and
not aW then aQ.RunningInput=true end end if ar(aQ)then ap(aQ)end aO=ar(aQ)or ag[
'Misc/Actions/AimSprint'].Value and aQ.Zooming and al and a_ if ag[
'Misc/Actions/BunnyHop'].Value and not af.FreeCamActive and not aV and not aU
and not(aQ.Mounting or aQ.Vaulting or aQ.Rubberbanding)and not ab:
GetFocusedTextBox()and aj(aT.Jump.Key)then local a0=aQ.Humanoid:GetState()local
a1=a0==Enum.HumanoidStateType.Running or a0==Enum.HumanoidStateType.
RunningNoPhysics or a0==Enum.HumanoidStateType.Landed if a1 and os.clock()-at>
0.2 then at=os.clock()aQ.JumpDebounce=0 aQ.JumpCharges=0 local a2,a3=pcall(aQ.
Actions.Jump,aQ,'Begin')if not a2 then warn('[Citadelle] bunny hop: '..tostring(
a3))end end end if af.FreeCamActive then aQ.JumpDebounce=1 elseif ag[
'Misc/Actions/NoJumpCooldown'].Value then aQ.JumpDebounce=0 aQ.JumpCharges=0 end
end ae.Connection(aa.Heartbeat:Connect(aQ))ae.Connection(ab.InputBegan:Connect(
function(aT)if aT.KeyCode==Enum.KeyCode.Unknown or not ag[
'Misc/Actions/InventoryMove'].Value then return end local aU=ai()if not aU or aT
.KeyCode~=af.Configs.Keybinds.Character.Jump.Key then return end if not ak()or
ab:GetFocusedTextBox()or aU.Sitting or aU.Climbing then return end local aV=af.
Libraries.Interface local aW=aV.IsVisible aV.IsVisible=function(aX,aY,...)if aY
=='MainMenu'then return false end return aW(aX,aY,...)end local aX,aY=pcall(
function()aU.Actions.Jump(aU,'Begin')aU.Actions.Jump(aU,'End')end)aV.IsVisible=
aW if not aX then warn('[Citadelle] inventory jump: '..tostring(aY))end end))ad.
OnCleanup(function()af.SprintReport=nil az()aB.GetVaultSequence=aC aF()aK()end)
end end function a.W()local aa=game:GetService'GuiService'local ab=game:
GetService'UserInputService'local ac=a.load'd'local ad=a.load'v'local ae=a.load
'h'local af=ac.Flags local ag=Enum.UserInputType.MouseButton2 local ah,ai=6,0.5
local aj=3 local ak=5000 local al,ao='Citadelle Map Teleport',100 local ap=15
return function()local aq,ar=false,false local as,at,au local av=function(av,...
)local aw task.spawn(function(...)aw=table.pack(pcall(av,...))end,...)if not aw
then return nil end if not aw[1]then warn(`[Citadelle] map teleport: {aw[2]}`)
return nil end return table.unpack(aw,2,aw.n)end local aw=function()local aw=ae.
Classes.Players.get()return aw and aw.Character end local ax=function(ax)return
aw()==ax and ax.Health:Get()>0 end local az=function(az,aA)local aB,aC=az.
AbsolutePosition,az.AbsoluteSize return aA.X>=aB.X and aA.Y>=aB.Y and aA.X<=aB.X
+aC.X and aA.Y<=aB.Y+aC.Y end local aA=function(aA)return av(function()local aB=
ae.Interface.Map local aC=aB:GetWorldPointAt(aA)if not aC then return nil end
local aD=aA-aa:GetGuiInset()local aE=aB.Gui:FindFirstChild('DragBin',true)local
aF,aG,aH=(math.huge)for aI,aJ in(if aE then aE:GetChildren()else{})do local aK=
aJ:FindFirstChild'TextLabel'if aK and aK:FindFirstChild'Bright'and aJ.Visible
and(az(aJ,aD)or az(aK,aD))then local aL=(aJ.AbsolutePosition+aJ.AbsoluteSize*aJ.
AnchorPoint-aD).Magnitude if aL<aF then aG,aH,aF=aJ,aK.Text,aL end end end if
not aG then return aC,nil end local aI,aJ=aB.getMapPos(Vector3.zero),aB.
getMapPos(Vector3.new(10000,0,10000))local aK=aG.Position local aL=Vector3.new((
aK.X.Scale-aI.X)/(aJ.X-aI.X)*10000,0,(aK.Y.Scale-aI.Y)/(aJ.Y-aI.Y)*10000)aH=
string.gsub(string.gsub(aH,'<[^>]->',''),'%s+',' ')return aL,string.match(aH,
'^%s*(.-)%s*$')end)end local aB=function(aB)local aC=workspace.Map local aD=
RaycastParams.new()aD.FilterType=Enum.RaycastFilterType.Include aD.
FilterDescendantsInstances={aC.Elements,aC.Terrain}aD.RespectCanCollide=true
local aE,aF=Vector3.new(aB.X,ak,aB.Z),Vector3.new(0,-2*ak,0)local aG=workspace:
Raycast(aE,aF,aD)if not aG then return nil,'There is no ground there.'end local
aH=aC:FindFirstChild'Water'if aH then local aI=RaycastParams.new()aI.FilterType=
Enum.RaycastFilterType.Include aI.FilterDescendantsInstances={aH}local aJ=
workspace:Raycast(aE,aF,aI)if aJ and aJ.Position.Y>aG.Position.Y+aj then return
nil,'That spot is water.'end end if aG.Normal.Y<0.6 then return nil,
'That spot is too steep to stand on.'end return aG.Position+Vector3.new(0,aj,0)
end local aC=function(aC,aD)local aE=false local aF=function(aF)if aE then
return end aE=true local aG,aH=pcall(aD,aF)if not aG then warn(`[Citadelle] map teleport: {
aH}`)end end local aG=av(function()ae.Libraries.World:Set(aC,al,ao,true):
Connect(function()aF(true)end)return true end)if aG then task.delay(ap,aF,false)
else aF(false)end return function()while not aE do task.wait()end end end local
aD=function()local aD=au if not aD then return nil end au=nil local aE=function(
)if aD.Root.Parent then aD.Root.Anchored=aD.Anchored end aD.Teleport.Hold(false)
end if not ax(aD.Character)then aE()return nil end return aC(aD.Root.Position,aE
)end local aE=function(aE,aF,aG)local aH,aI=aw(),ae.Teleport if ar or aq or not
af['Misc/MapTeleport'].Value then return end if not aI then ac.Notify(
'The teleport is not ready yet.','info')return elseif not aH or not aH.RootPart
or aH.Health:Get()<=0 then ac.Notify('Spawn in first.','info')return elseif aH~=
aG then ac.Notify('You died since you asked, pick the spot again.','info')return
elseif aH.Sitting or aH.Vehicle then ac.Notify('Get out of the vehicle first.',
'info')return end ar=true ac.Notify('Looking at that spot. Nothing is lost yet.'
,'info')local aJ=aH.RootPart au={Character=aH,Teleport=aI,Root=aJ,Anchored=aJ.
Anchored}aI.Hold(true)aJ.Anchored=true aJ.AssemblyLinearVelocity=Vector3.zero
local aK,aL,aM=false aC(aE,function(aN)aK=aN if aN then aL,aM=aB(aE)end end)()
local aN=aD()if aN then aN()end ar=false if aq or not af['Misc/MapTeleport'].
Value then return end if not ax(aH)then ac.Notify(
'You died first, the teleport is off.','info')elseif not aK then ac.Notify(
'The map there did not load, nothing was done.','info')elseif not aL then ac.
Notify(`{aM or'That spot could not be read.'} Nothing was done.`,'info')else aI.
VisitPoint(aL,if aF then`the {aF}`else'that spot')end end local aF=function(aF,
aG)av(function()if aG and(ae.Libraries.Interface:IsVisible'MainMenu'or(aF.
BinocularsEnabled or'')~='')then return end aF:RunInputActionIf('MapToggle',true
,aG)end)end local aG=function(aG,aH)local aI=aw()if aq or not aI or not aI.
RootPart then return end if at then at.Close()at=nil end local aJ=(aG-aI.
RootPart.Position)*Vector3.new(1,0,1)aF(aI,false)ac.Window:SetVisible(true)at=ac
.Window:Dialog{Title=if aH then'Teleport To Event'else'Teleport To Map Spot',
Text=(if aH then`{aH}, `else'The spot you clicked, ')..`{math.floor(aJ.Magnitude
+0.5)} studs away.\n\n`..
[[This kills you first (it keeps trying until the fall counts), and you lose what you carry. Once you have respawned you are taken there, on top of whatever is there, a roof included. Respawn yourself if you are not on Instant Respawn.]]
,Confirm='Kill And Teleport',Cancel='Cancel',Callback=function(aK)at=nil ac.
Window:SetVisible(false)if aK then task.spawn(aE,aG,aH,aI)elseif ax(aI)then aF(
aI,true)end end}end local aH=function()if not af['Misc/MapTeleport'].Value or ar
or ac.Window.Visible or aa.MenuIsOpen or(ac.Window.ActiveDialog and ac.Window.
ActiveDialog~=at)or ab:GetFocusedTextBox()or ab:IsMouseButtonPressed(Enum.
UserInputType.MouseButton1)then return false end return av(function()local aH=ae
.Configs.Keybinds.Character.Ping if aH and aH.Key==ag and not ab:IsKeyDown(Enum.
KeyCode.LeftControl)then return false end return ae.Libraries.Interface:
IsVisible'Map'and not ae.Interface.RadialMenu:IsBusy()end)==true end ad.
Connection(ab.InputBegan:Connect(function(aI)if aI.UserInputType==ag then as=if
aH()then{At=ab:GetMouseLocation(),Time=os.clock()}else nil end end))ad.
Connection(ab.InputEnded:Connect(function(aI)local aJ=as if aI.UserInputType~=ag
or not aJ then return end as=nil local aK=ab:GetMouseLocation()if(aK-aJ.At).
Magnitude>ah or os.clock()-aJ.Time>ai or not aH()then return end local aL,aM=aA(
aK)if aL then task.defer(aG,aL,aM)end end))ac.OnCleanup(function()aq,as=true,nil
aD()if at then at.Close()at=nil end end)end end function a.X()local aa=game:
GetService'Players'local ab=game:GetService'CoreGui'local ac=game:GetService
'RunService'local ad=game:GetService'ReplicatedStorage'local ae=a.load'd'local
af=a.load'v'local ag=a.load'h'local ah=ae.Flags local ai=aa.LocalPlayer local aj
='Player'local ak='Hidden'return function()local al=ai.Name local ao=ai.
DisplayName local ap=ai.UserId local aq={}local ar={}local as={}local at={}local
au={}local av=0 local aw={Name=false,Avatar=false,Others=false,Faces=false,
Server=false}local ax=aj local az={}local aA={}local aB={}local aC={}local aD={}
local aE=0 local aF={}local aG=false local aH=function(aH,aI,aJ)local aK={}local
aL=1 local aM=1 while true do local aN,aO=string.find(aH,aI,aM,true)if not aN
then break end if not string.find(string.sub(aH,aN-1,aN-1),'[%w_]')and not
string.find(string.sub(aH,aO+1,aO+1),'[%w_]')then table.insert(aK,string.sub(aH,
aL,aN-1))table.insert(aK,aJ)aL=aO+1 end aM=aO+1 end table.insert(aK,string.sub(
aH,aL))return table.concat(aK)end local aI=function(aI,aJ)local aK=string.match(
(string.gsub(aI,'<[^<>]*>','')),'^%s*(.-)%s*$')return aK==aJ or aK=='@'..aJ end
local aJ=function(aJ,aK)for aL,aM in aB do aJ=aH(aJ,aM[1],aM[2])end if aK~=
'Game'then for aL,aM in if aK=='Menu'then aD else aA do local aN=aM[1]if string.
find(aJ,aN,1,true)and(aK=='Roblox'or aI(aJ,aN)or string.find(aJ,aN..' (@',1,true
))then aJ=aH(aJ,aN,aM[2])end end end return(string.gsub(aJ,'[%w_]+',if aK==
'Menu'then aC else az))end local aK=function()table.clear(az)table.clear(aA)
local aK=function(aK,aL,aM)az[aK]=aM if aL~=aK and aL~=''then table.insert(aA,{
aL,aM})end end if aw.Others then for aL,aM in au do aK(aM.Name,aM.DisplayName,aM
.Alias)end end if aw.Name then aK(al,ao,ax)end table.sort(aA,function(aL,aM)
return#aL[1]>#aM[1]end)table.clear(aC)table.clear(aD)for aL,aM in{string.upper,
string.lower}do for aN,aO in az do aC[aM(aN)]=aM(aO)end end for aL,aM in az do
aC[aL]=aM end for aL,aM in aA do table.insert(aD,aM)for aN,aO in{string.upper,
string.lower}do if aO(aM[1])~=aM[1]then table.insert(aD,{aO(aM[1]),aO(aM[2])})
end end end end local aL=function(aL)local aM=tonumber(string.match(aL,
'[Ii]d=(%d+)'))return aM~=nil and((aw.Avatar and aM==ap)or(aw.Faces and au[aM]~=
nil))end local aM=function(aM,aN,aO,aQ)if aM[aN]then return end local aT={}aM[aN
]=aT function aT.Look(aU)local aV=aN[aO]if aV~=aT.Shown then aT.Real=aV elseif
not aU then return end aT.Shown=aQ(aT.Real)at[aT]=if aT.Shown~=aT.Real then true
else nil if aV~=aT.Shown then aN[aO]=aT.Shown end end aT.Changed=aN:
GetPropertyChangedSignal(aO):Connect(function()aT.Look()end)aT.Destroying=aN.
Destroying:Connect(function()aT.Changed:Disconnect()aT.Destroying:Disconnect()aM
[aN]=nil at[aT]=nil end)aT.Look()end local aN=function()aK()for aN,aO in{aq,ar}
do for aQ,aT in aO do pcall(aT.Look,true)end end end local aO=function(aO,aQ)for
aT,aU in aO do aU.Changed:Disconnect()aU.Destroying:Disconnect()at[aU]=nil
pcall(function()if aT[aQ]==aU.Shown and aU.Shown~=aU.Real then aT[aQ]=aU.Real
end end)end table.clear(aO)end local aQ=function(aQ,aT)pcall(function()if aQ:IsA
'TextLabel'or aQ:IsA'TextButton'or(aQ:IsA'TextBox'and not aQ.TextEditable)then
local aU=ae.Window.Screen local aV=if aU and aQ:IsDescendantOf(aU)then'Menu'
elseif aT==ab then'Roblox'else'Game'aM(aq,aQ,'Text',function(aW)return aJ(aW,aV)
end)elseif(aw.Avatar or aw.Faces)and(aQ:IsA'ImageLabel'or aQ:IsA'ImageButton')
then aM(ar,aQ,'Image',function(aU)return if aL(aU)then''else aU end)end end)end
local aT=function(aT,aU)for aV,aW in aT:GetDescendants()do if aV%1500==0 then
task.wait()end if aE~=aU then return end aQ(aW,aT)end end local aU=function()aE
+=1 for aU,aV in as do aV:Disconnect()end table.clear(as)table.clear(aF)aO(aq,
'Text')aO(ar,'Image')end local aV=function()local aV=aE local aW={ab,ai:
FindFirstChildOfClass'PlayerGui'}local aX=ae.Window.Screen if aX and not aX:
IsDescendantOf(ab)then table.insert(aW,aX)end aK()for aY,aZ in aW do table.
insert(aF,aZ)table.insert(as,aZ.DescendantAdded:Connect(function(a_)aQ(a_,aZ)end
))aT(aZ,aV)if aE~=aV then return end end end local aW=function()task.spawn(
function()local aW,aX=pcall(function()local aW=ag.Libraries.ServerNames local aX
=game.JobId local aY={}if aX~=''then local aZ=aW:ForJob(aX)table.insert(aY,{aX,
ak})table.insert(aY,{aZ,ak})table.insert(aY,{string.upper(aZ),string.upper(ak)})
table.insert(aY,{aW:ShortId(aX),ak})end local aZ=ad:FindFirstChild
'Server Location'if aZ then local a_=aZ:GetAttribute'Area'local a0=if a_ then`{
a_} | {aZ:GetAttribute'City'or'?'}, {aZ:GetAttribute'State'or'?'}, {aZ:
GetAttribute'CountryCode'or'?'}`else aZ.Value if type(a0)=='string'and a0~=''
then table.insert(aY,{a0,ak})end end table.clear(aB)for a_,a0 in aY do table.
insert(aB,a0)end aG=true end)if not aW then warn(`[Citadelle] hide server name: {
aX}`)end end)end local aX=function(aX)local aY=string.match((string.gsub(aX,
'[<>&]','')),'^%s*(.-)%s*$')return if aY==''then aj else aY end local aY=
function(aY)if aY==ai or au[aY.UserId]then return end av+=1 au[aY.UserId]={Name=
aY.Name,DisplayName=aY.DisplayName,Alias=`{aj} {av}`}end for aZ,a_ in aa:
GetPlayers()do aY(a_)end af.Connection(aa.PlayerAdded:Connect(function(aZ)aY(aZ)
if aw.Others then aN()end end))local aZ=ag.ShownName ag.ShownName=function(a_,a0
)if a_==ai then if aw.Name then return ax end elseif aw.Others then aY(a_)return
au[a_.UserId].Alias end return aZ(a_,a0)end af.Connection(ac.PreRender:Connect(
function()for a_ in at do pcall(a_.Look)end end))ae.OnCleanup(function()ag.
ShownName=aZ aU()end)local a_=''af.NewThread(function()while true do local a0=ah
['Misc/Privacy'].Value==true local a1=a0 and ah['Misc/Privacy/Avatar'].Value==
true local a2=ah['Misc/Privacy/Others'].Value==true local a3=a2 and ah[
'Misc/Privacy/Faces'].Value==true local a4=ah['Misc/Privacy/Server'].Value==true
local a5=aX(tostring(ah['Misc/Privacy/Name'].Value or''))local a6=`{a0} {a1} {a2
} {a3} {a4} {a5}`if a6~=a_ then a_=a6 local a7=(a1 and not aw.Avatar)or(a3 and
not aw.Faces)local a8=a4 and(not aw.Server or#aB==0)aw.Name,aw.Avatar,aw.Others,
aw.Faces,aw.Server=a0,a1,a2,a3,a4 ax=a5 if not a4 then table.clear(aB)elseif a8
then aW()end local a9,b=pcall(function()if not(a0 or a2 or a4)then aU()elseif#as
==0 then aV()else aN()if a7 then for a9,b in table.clone(aF)do aT(b,aE)end end
end end)if not a9 then warn(`[Citadelle] hide names: {b}`)end elseif aG then aG=
false aN()end task.wait(0.2)end end)end end function a.Y()local aa=game:
GetService'Players'local ab=game:GetService'RunService'local ac=game:GetService
'UserInputService'local ad=game:GetService'HttpService'local ae=a.load'd'local
af=a.load'v'local ag=a.load'h'local ah=ae.Flags local ai=aa.LocalPlayer local aj
=0.004 return function(ak)local al,ao=0,-0.25 local ap local aq local ar={}local
as=function()local as=ag.Libraries.Cameras:GetCurrent()return as and as.Instance
end local at=function()if aq then local at=aq.Camera at.CFrame,at.Focus,at.
FieldOfView=aq.CFrame,aq.Focus,aq.FieldOfView aq=nil ag.RealView=nil end end
local au=0.25 local av,aw=0 local ax=function()for ax in ar do ax.
LocalTransparencyModifier=0 end table.clear(ar)aw=nil end local az=function(az)
if az:IsA'BasePart'or az:IsA'Decal'or az:IsA'ParticleEmitter'then ar[az]=true if
az.LocalTransparencyModifier~=1 then az.LocalTransparencyModifier=1 end end end
local aA=function(aA)az(aA)for aB,aC in aA:GetDescendants()do az(aC)end end
local aB=function(aB,aC)local aD=os.clock()if aw==aB and aD-av<au then return
end aw,av=aB,aD az(aC)local aE=aC:FindFirstChild'Face'if aE then az(aE)end local
aF,aG=aB:FindFirstChild'Hair',aB:FindFirstChild'Equipment'if aF then aA(aF)end
for aH,aI in if aG then aG:GetChildren()else{}do local aJ=aI:GetAttribute
'EquipSlot'if aJ=='Hat'or aJ=='Accessory'then aA(aI)elseif aI:GetAttribute
'Is3DClothing'then local aK=aI:FindFirstChild'Head'if aK then aA(aK)end end end
end local aC,aD=(Vector3.zero)local aE,aF=false,'Citadelle Free Cam'ag.
FreeCamActive=false local aG=function()aD,aC=nil,Vector3.zero ag.FreeCamActive=
false at()ag.SpectatePosition=nil local aG=as()if aG then pcall(ag.Libraries.
World.Set,ag.Libraries.World,aG.CFrame.Position,'Camera',1)end end local aH=
function(aH,aI)if not aE then local aJ=ag.Libraries.Cameras:GetCamera'Character'
if aJ and aJ.AddPanningBlockCase then aE=true aJ:AddPanningBlockCase(function()
return not ag.FreeCamActive end,aF)end end if not aD then local aJ=aH.CFrame
local aK,aL=aJ:ToOrientation()aD,ao,al=aJ.Position,aK,aL end ag.FreeCamActive=
true local aJ=CFrame.fromOrientation(ao,al,0)local aK=Vector3.zero if not ac:
GetFocusedTextBox()then local aL=function(aL,aM)return(if ac:IsKeyDown(aL)then 1
else 0)-(if ac:IsKeyDown(aM)then 1 else 0)end aK=aJ.LookVector*aL(Enum.KeyCode.W
,Enum.KeyCode.S)+aJ.RightVector*aL(Enum.KeyCode.D,Enum.KeyCode.A)+Vector3.yAxis*
aL(Enum.KeyCode.Space,Enum.KeyCode.LeftControl)if aK.Magnitude>0 then aK=aK.Unit
*ah['Misc/FreeCam/Speed'].Value if ac:IsKeyDown(Enum.KeyCode.LeftShift)then aK*=
ah['Misc/FreeCam/Boost'].Value end end end local aL=ah['Misc/FreeCam/Smoothing']
.Value aC=if aL>0 then aC:Lerp(aK,1-math.exp(-aI/(aL*0.3)))else aK aD+=aC*aI if
not aq then aq={Camera=aH,CFrame=aH.CFrame,Focus=aH.Focus,FieldOfView=aH.
FieldOfView}ag.RealView=aq end ag.SpectatePosition=aD aH.CFrame=aJ+aD end local
aI=function()ax()at()ap=nil ag.SpectatePosition=nil local aI=as()if aI then
pcall(ag.Libraries.World.Set,ag.Libraries.World,aI.CFrame.Position,'Camera',1)
end end af.Connection(ac.InputChanged:Connect(function(aJ)if aJ.UserInputType~=
Enum.UserInputType.MouseMovement or not(ap or aD)then return end al-=aJ.Delta.X*
aj ao=math.clamp(ao-aJ.Delta.Y*aj,-1.4,1.4)end))ab:BindToRenderStep(
'Citadelle Spectate Restore',Enum.RenderPriority.First.Value,at)ab:
BindToRenderStep('Citadelle Spectate',Enum.RenderPriority.Last.Value,function(aJ
)local aK=ag.SpectateTarget if not aK and not ap and not aD and not ah[
'Misc/FreeCam/Enabled'].Value then return end local aL=as()if aK and aK.Parent~=
aa then aK,ag.SpectateTarget=nil,nil end if ah['Misc/FreeCam/Enabled'].Value and
not aK and aL then if ap then aI()end aH(aL,aJ)return end if aD then aG()end
local aM=aK and aK~=ai and aK.Character local aN=aM and aM:FindFirstChild
'HumanoidRootPart'local aO=aM and aM:FindFirstChild'Head'if not aL or not aN or
not aO then if ap then aI()end return end if ap~=aK then ax()ap=aK local aQ,aT=
aN.CFrame:ToOrientation()al,ao=aT,-0.25 end local aQ,aT if ah[
'Misc/Spectate/View'].Value=='First Person'then aB(aM,aO)aQ=aO.CFrame*CFrame.
new(0,0.15,-0.6)aT=80 else ax()local aU=aN.Position+Vector3.new(0,1.5,0)local aV
=CFrame.fromOrientation(ao,al,0)local aW=ah['Misc/Spectate/Distance'].Value
local aX=RaycastParams.new()aX.FilterType=Enum.RaycastFilterType.Exclude aX.
FilterDescendantsInstances={aM,ai.Character,workspace:FindFirstChild'Effects'}
local aY=workspace:Raycast(aU,aV.LookVector*-aW,aX)if aY then aW=math.max(1,(aY.
Position-aU).Magnitude-0.5)end aQ=CFrame.new(aU)*aV*CFrame.new(0,0,aW)aT=70 end
if not aq then aq={Camera=aL,CFrame=aL.CFrame,Focus=aL.Focus,FieldOfView=aL.
FieldOfView}ag.RealView=aq end ag.SpectatePosition=aN.Position aL.CFrame=aQ aL.
FieldOfView=aT end)local aJ={Root=nil}local aK={}local aL={}do local aM for aN,
aO in debug.getupvalues(ag.Libraries.Network.Add)do if type(aO)=='table'and
rawget(aO,'Replication Update')then aM=aO break end end local aN=function(aN,aO)
local aQ=aM and aM[aN]if type(aQ)~='function'then warn(`[Citadelle] spectate panel: no handler for "{
aN}"`)return end local aT=function(...)local aT=table.pack(aQ(...))pcall(aO,...)
return table.unpack(aT,1,aT.n)end aM[aN]=aT ae.OnCleanup(function()if aM[aN]==aT
then aM[aN]=aQ end end)end aN('Replication Update',function(aO,aQ,aT,aU,aV)if aO
==aJ.Root then aJ.CFrame,aJ.Velocity,aJ.Ping=aT,aU,aV end end)aN(
'Replicate Shot',function(aO,aQ)local aT=aO and aO.Character if aT then local aU
=aK[aT]aK[aT]={Count=(aU and aU.Count or 0)+1,At=os.clock(),Weapon=aQ}end end)
aN('Inspect Watch Changed',function(aO,aQ)aL[aO]=aQ==true or nil end)end local
aM={EquippedItem='Item',AtEase='At Ease',FirstPerson='First Person',ShoulderSwap
='Shoulder Swap',InventorySearch='Searching',CleanGun='Gun Cleaning Kit',Ninja=
'Padded Soles',LookDirection='Looking',GroundMaterial='Standing On',
GroundSoundLoop='Ground Sound',GroundVelocity='Ground Speed',MoveState=
'Move State',UserId='User ID'}local aN={'MoveState','LookDirection','AtEase',
'FirstPerson','ShoulderSwap','Zooming','Binoculars','Light','InventorySearch',
'CleanGun','Ninja','GroundMaterial','GroundSoundLoop','GroundVelocity'}local aO=
{'N','NE','E','SE','S','SW','W','NW'}local aQ=function(aQ)return aM[aQ]or(string
.gsub(tostring(aQ),'(%l)(%u)','%1 %2'))end local aT=function(aT)local aU=ag.
Configs.ItemData[aT]return if type(aU)=='table'and aU.DisplayName then aU.
DisplayName else aT end local function aU(aV)local aW=typeof(aV)if aV==nil or aV
==''or aV=='__NIL,'then return'None'elseif aW=='boolean'then return if aV then
'Yes'else'No'elseif aW=='number'then return tostring(math.round(aV*100)/100)
elseif aW=='string'then return aT(aV)elseif aW=='Vector3'then return`{math.
round(aV.X)}, {math.round(aV.Y)}, {math.round(aV.Z)}`elseif aW=='CFrame'then
return aU(aV.Position)elseif aW=='table'then local aX={}for aY,aZ in aV do table
.insert(aX,`{aY}: {aU(aZ)}`)end table.sort(aX)return if#aX>0 then table.concat(
aX,', ')else'None'end return tostring(aV)end local aV=function(aV)local aW=math.
deg(math.atan2(aV.X,-aV.Z))%360 local aX=math.round(math.deg(math.asin(math.
clamp(aV.Unit.Y,-1,1))))local aY=if aX>0 then`{aX} up`elseif aX<0 then`{-aX} down`
else'level'return`{aO[math.floor((aW+22.5)/45)%8+1]} {math.round(aW)}, {aY}`end
local aW=function(aW)local aX={}local aY=aW:FindFirstChild'Animator'for aZ,a_ in
if aY then aY:GetChildren()else{}do local a0,a1=pcall(function()if a_:
GetAttribute'IsTable'then return if a_.Value=='__NIL,'then nil else ad:
JSONDecode(a_.Value)end return a_.Value end)if a0 then aX[a_.Name]=if a1==nil
then''else a1 end end return aX end local aX=function(aX)local aY=ag.Interface.
PlayerList and ag.Interface.PlayerList.IsSquadCharacter if typeof(aY)~=
'function'then return nil end local aZ,a_=pcall(debug.getupvalue,aY,1)return if
aZ and type(a_)=='table'then a_[aX.UserId]else nil end local aY=function(aY,aZ)
local a_=aZ:GetAttributes()local a0={}for a1 in a_ do table.insert(a0,a1)end
table.sort(a0)for a1,a2 in a0 do table.insert(aY,{aQ(a2),aU(a_[a2])})end end
local aZ=function(aZ,a_,a0)local a1=aW(a_)local a2={}local a3=function(a3)table.
insert(a2,{a3})end local a4=function(a4,a5,a6)table.insert(a2,{a4,a5,a6})end
local a5=a1.EquippedItem a1.EquippedItem=nil a3'Holding'if type(a5)=='table'and
a5.ItemName and a5.ItemName~=''then a4('Item',aT(a5.ItemName))local a6={}for a7
in a5 do if a7~='ItemName'then table.insert(a6,a7)end end table.sort(a6)for a7,
a8 in a6 do local a9=a5[a8]if a8=='Attachments'and type(a9)=='table'then for b,
ba in a9 do if ba~=''then a4(aQ(b),aU(ba))end end else a4(aQ(a8),aU(a9))end end
else a4('Item','Nothing')end a3'State'local a6=function(a6)local a7=a1[a6]if a7
==nil then return end a1[a6]=nil if a6=='LookDirection'and typeof(a7)=='Vector3'
then a4(aQ(a6),aV(a7))elseif a6=='GroundVelocity'and typeof(a7)=='Vector3'then
a4(aQ(a6),`{math.round(a7.Magnitude)} st/s`)else a4(aQ(a6),aU(a7))end end for a7
,a8 in aN do a6(a8)end local a7={}for a8 in a1 do table.insert(a7,a8)end table.
sort(a7)for a8,a9 in a7 do a6(a9)end a3'Movement'if aJ.Ping then a4('Ping',`{
math.round(aJ.Ping*1000)} ms`)end a4('Speed',`{math.round((aJ.Velocity or a0.
AssemblyLinearVelocity).Magnitude)} st/s`)a4('Position',aU(if aJ.CFrame then aJ.
CFrame.Position else a0.Position))local a8=ai.Character and ai.Character:
FindFirstChild'HumanoidRootPart'if a8 then a4('Distance',`{math.round((a0.
Position-a8.Position).Magnitude)} st`)end a3'Player'local a9=aX(aZ)if a9 and
type(a9.Health)=='table'then local b,ba=a9.Health[1],a9.Health[2]a4('Health',if
a9.Dead then'Dead'else`{math.round(b or 0)}`)a4('Bonus Health',`{math.round(ba
or 0)}`)a4('Squad Leader',aU(a9.Leader==true))else a4('Health','Squad only')end
local b=aK[a_]a4('Shots Seen',tostring(b and b.Count or 0))if b then a4(
'Last Shot',`{math.floor(os.clock()-b.At)}s ago`)a4('Shot With',aU(b.Weapon))end
a4('Inspecting You',aU(aL[aZ]==true),if aL[aZ]then Color3.fromRGB(255,110,110)
else nil)a4('Account Age',`{aZ.AccountAge} days`)a4('User ID',tostring(aZ.UserId
))aY(a2,aZ)aY(a2,a_)return{UserId=aZ.UserId,Name=aZ.DisplayName,Sub=`@{aZ.Name}`
,Tag=if a9 then'SQUAD'else'',Rows=a2}end af.NewThread(function()local a_=false
while true do local a0=ae.SpectateCard local a1=ag.SpectateTarget local a2=a1
and a1.Parent==aa and a1.Character local a3=a2 and a2:FindFirstChild
'HumanoidRootPart'if aJ.Root~=a3 then table.clear(aJ)aJ.Root=a3 end for a4 in aK
do if not a4.Parent then aK[a4]=nil end end for a4 in aL do if a4.Parent~=aa
then aL[a4]=nil end end if a0 then local a4 if a3 and ah['Misc/Spectate/Info'].
Value then local a5,a6=pcall(aZ,a1,a2,a3)if a5 then a4=a6 elseif not a_ then a_=
true warn('[Citadelle] spectate panel:',a6)end end a0:Set(a4)end task.wait(0.2)
end end)ae.OnCleanup(function()ab:UnbindFromRenderStep'Citadelle Spectate'ab:
UnbindFromRenderStep'Citadelle Spectate Restore'ag.FreeCamActive=false aI()if aE
then ag.Libraries.Cameras:GetCamera'Character':RemovePanningBlockCase(aF)end end
)end end function a.Z()local aa=game:GetService'RunService'local ab=game:
GetService'CollectionService'local ac=a.load'd'local ad=a.load'v'local ae=a.load
'h'local af=ac.Flags local ag=8 local ah=0.6 local ai=5 local aj=0.6 local ak=4
local al=0.25 return function(ao)local ap local aq={}local ar local as local at=
-math.huge local au local av=false local aw=function()if not ap or not ap.Parent
then return end ap.Parent=nil for aw,ax in aq do ax:Destroy()end table.clear(aq)
end local ax=RaycastParams.new()ax.FilterType=Enum.RaycastFilterType.Include
local az=RaycastParams.new()az.FilterType=Enum.RaycastFilterType.Exclude az.
RespectCanCollide=true az.IgnoreWater=true local aA=OverlapParams.new()aA.
FilterType=Enum.RaycastFilterType.Include local aB,aC=0 local aD=function(aD)if
aC==aD and os.clock()-aB<al then return end aC,aB=aD,os.clock()local aE=ab:
GetTagged'Water Part'local aF=table.clone(aE)table.insert(aE,workspace.Terrain)
local aG=workspace:FindFirstChild'Map'local aH=aG and aG:FindFirstChild'Water'if
aH then table.insert(aE,aH)end ax.FilterDescendantsInstances=aE table.insert(aF,
aD.Instance)for aI,aJ in{'Effects','Characters','Zombies','Corpses'}do local aK=
workspace:FindFirstChild(aJ)if aK then table.insert(aF,aK)end end az.
FilterDescendantsInstances=aF end local aE=function(aE)local aF=aE+Vector3.new(0
,8,0)for aG=1,4 do local aH=workspace:Raycast(aF,Vector3.new(0,-500,0),ax)if not
aH then return nil end if aH.Material==Enum.Material.Water or aH.Instance:HasTag
'Water Part'or aH.Instance.Name=='Water'then return aH.Position.Y end if aH.
Instance==workspace.Terrain then return nil end aF=Vector3.new(aF.X,aH.Position.
Y-0.05,aF.Z)end return nil end local aF=function(aF,aG)return workspace:Raycast(
aF,aG,az)end local aG=function(aG,aH)local aI=aG-af['Misc/WaterWalk/Sink'].Value
return if aH then math.max(aI,aH+0.1)else aI end local aH=function()local aH=
workspace:FindFirstChild'Vehicles'if not aH then return end aA.
FilterDescendantsInstances={aH}for aI,aJ in workspace:GetPartBoundsInBox(ap.
CFrame,ap.Size+Vector3.new(4,4,4),aA)do if not aq[aJ]then local aK=Instance.new
'NoCollisionConstraint'aK.Part0=ap aK.Part1=aJ aK.Parent=ap aq[aJ]=aK end end
end local aI=function(aI,aJ,aK)local aL=workspace:FindFirstChild'Effects'if not
aL then return aw()end if not ap then ap=Instance.new'Part'ap.Name='Water'ap.
Size=Vector3.new(ag,1,ag)ap.Anchored=true ap.CanCollide=true ap.CanTouch=false
ap.CastShadow=false ap.Transparency=1 end local aM=if aK then aK.CollisionGroup
else'Default'if ap.CollisionGroup~=aM then ap.CollisionGroup=aM end ap.CFrame=
CFrame.new(aI.X,aJ-0.5,aI.Z)ap.Parent=aL aH()end local aJ=function()if not af[
'Misc/WaterWalk/Enabled'].Value then as,av=nil,false return aw()end local aJ=ae.
Classes.Players.get()local aK=aJ and aJ.Character local aL=aK and aK.RootPart if
aK~=ar then ar,as,at,av=aK,nil,-math.huge,false end if not aL or not aL.Parent
or aK.Health:Get()<=0 then as=nil return aw()end if aK.Rubberbanding then if not
av and os.clock()-at<ak then av=true local aM=if au then string.format(
' You were %.1f studs above the floor under the water.',au)else''ac.Notify(`Walk On Water: the server put you back.{
aM} A higher Sink may pass. It starts again once you have stood on land.`,'info'
)end as=nil return aw()end if aL.Anchored or aK.Sitting or aK.Vehicle or aK.
Climbing or aK.Mounting or aK.Dismounting or aK.Vaulting or(ae.Flying and ae.
Flying())then as,at=nil,-math.huge return aw()end local aM=aK.Humanoid.HipHeight
+aL.Size.Y/2 local aN=aL.Position local aO=aN.Y-aM aD(aK)local aQ=aF(aN,Vector3.
new(0,-500,0))local aT=aQ and aQ.Instance local aU=aQ and aQ.Position.Y local aV
=aU~=nil and aO-aU<0.5 local aW=workspace:FindFirstChild'Vehicles'if aT and aW
and aT:IsDescendantOf(aW)then if aV then as=nil return aw()end aT,aU=nil,nil end
local aX=aE(aN)if not aX or(aU and aU>=aX-0.1)then if aV then av=false end as=
nil return aw()end if av then return aw()end local aY=aG(aX,aU)local aZ=ae.
Configs.Globals.FallDamageStart if aZ and aK.MoveState=='Falling'and aK.
FallingStarted-(aY+aM)>aZ then as=nil return aw()end local a_=ap~=nil and ap.
Parent~=nil if aO<aY-0.05 and not(a_ and aO>=aY-ah)then local a0=aY+ai-aN.Y if
a0>0 and aF(aN,Vector3.new(0,a0,0))then as=nil return aw()end if aO<aY-ah then
if not aV then as=nil return aw()end as=as or os.clock()if os.clock()-as<aj then
return aw()end local a1=aL.CFrame+Vector3.new(0,aY+aM+0.05-aN.Y,0)aL.CFrame=a1
aK.RenderCFrame=a1 aL.AssemblyLinearVelocity*=Vector3.new(1,0,1)aK.
FallingStarted=a1.Position.Y aN,aO=a1.Position,aY+0.05 end end as=nil if math.
abs(aO-aY)<ah then at,au=os.clock(),aU and aY-aU end aI(aN,aY,aT)end ad.
Connection(aa.Heartbeat:Connect(aJ))ae.OnWater=function()return os.clock()-at<
0.25 end ae.WaterFloor=function(aK)if not af['Misc/WaterWalk/Enabled'].Value or
av or not ar then return nil end aD(ar)local aL=aE(aK)local aM=aL and aF(aK,
Vector3.new(0,-500,0))local aN=aM and aM.Position.Y if not aL or(aN and aN>=aL-
0.1)then return nil end return aG(aL,aN)end ac.OnCleanup(function()ae.OnWater,ae
.WaterFloor=nil,nil aw()if ap then ap:Destroy()ap=nil end end)end end function a
._()return{Interface={{Category='Combat',Name='Aim',Load=a.load'i'},{Category=
'Visuals',Name='Players',Load=a.load'j'},{Category='Visuals',Name='Zombies',Load
=a.load'k'},{Category='Visuals',Name='Loot',Load=a.load'l'},{Category='Visuals',
Name='World',Load=a.load'm'},{Category='Visuals',Name='View',Load=a.load'n'},{
Category='Visuals',Name='Effects',Load=a.load'o'},{Category='Visuals',Name=
'Skins',Load=a.load'q'},{Category='Misc',Name='Movement',Load=a.load'r'},{
Category='Misc',Name='Driving',Load=a.load's'},{Category='Misc',Name='Inventory'
,Load=a.load't'},{Category='Misc',Name='Utility',Load=a.load'u'}},Features={{
Category='Combat',Name='Aim',Load=a.load'w'},{Category='Combat',Name='Players',
Load=a.load'x'},{Category='Combat',Name='Grenades',Load=a.load'y'},{Category=
'Combat',Name='Guns',Load=a.load'z'},{Category='Combat',Name='HitNotify',Load=a.
load'B'},{Category='Combat',Name='Hitbox',Load=a.load'C'},{Category='Combat',
Name='Ragebot',Load=a.load'D'},{Category='Combat',Name='Threats',Load=a.load'E'}
,{Category='Combat',Name='Tracers',Load=a.load'F'},{Category='Visuals',Name=
'Players',Load=a.load'H'},{Category='Visuals',Name='Zombies',Load=a.load'I'},{
Category='Visuals',Name='Loot',Load=a.load'J'},{Category='Visuals',Name='World',
Load=a.load'K'},{Category='Visuals',Name='Cosmetics',Load=a.load'L'},{Category=
'Visuals',Name='Crosshair',Load=a.load'M'},{Category='Visuals',Name='KillFeed',
Load=a.load'N'},{Category='Visuals',Name='Map',Load=a.load'O'},{Category=
'Visuals',Name='Vehicles',Load=a.load'P'},{Category='Misc',Name='Movement',Load=
a.load'Q'},{Category='Misc',Name='Driving',Load=a.load'R'},{Category='Misc',Name
='Inventory',Load=a.load'T'},{Category='Misc',Name='Utility',Load=a.load'U'},{
Category='Misc',Name='Actions',Load=a.load'V'},{Category='Misc',Name=
'MapTeleport',Load=a.load'W'},{Category='Misc',Name='Privacy',Load=a.load'X'},{
Category='Misc',Name='Spectate',Load=a.load'Y'},{Category='Misc',Name=
'WaterWalk',Load=a.load'Z'}}}end function a.aa()local aa=a.load'd'local ab=a.
load'e'local ac=a.load'A'local ad=a.load'g'local ae=a.load'f'local af=a.load'v'
local ag=game:GetService'RunService'game:GetService'Players'local ah=game:
GetService'CollectionService'local ai=a.load'h'local aj=aa.Flags return function
(ak)do local al=ai.Libraries.Packets local ao=ai.Libraries.Telemetry local ap=0
pcall(function()ap=ao:Digest()end)pcall(function()local aq=al.CanaryCode or 16
for ar,as in debug.getupvalues(al.Note)do if type(as)=='table'then local at=#as>
0 for au,av in as do if type(av)~='number'then at=false break end end if at and
table.find(as,aq)then table.clear(as)table.insert(as,aq)end elseif type(as)==
'number'then debug.setupvalue(al.Note,ar,aq*7+1)end end end)ac.new(al.Note,
function()end)ac.new(ao.Digest,function()return ap end)end local al=ai.Libraries
.Bullets local ao do local ap=ac.FetchUpvalue(al.Fire,'getSpredAngle')or 3 local
aq=ac.FetchUpvalue(al.Fire,'getSpreadVector')or 5 local ar=debug.getupvalue(al.
Fire,ap)local as=debug.getupvalue(al.Fire,aq)local at=function(at,au)local av=
math.sqrt(au.Y^2+au.Z^2)if math.abs(at.Y)>av then return at end local aw=math.
atan2(au.Z,au.Y)local ax=math.acos(math.clamp(at.Y/av,-1,1))local az=math.asin(
math.clamp(at.Y,-1,1))local aA for aB,aC in{ax-aw,-ax-aw}do aC=math.atan2(math.
sin(aC),math.cos(aC))if math.cos(aC)>0 and(not aA or math.abs(aC-az)<math.abs(aA
-az))then aA=aC end end if not aA then return at end local aB=au.Y*math.sin(aA)+
au.Z*math.cos(aA)local aC=math.atan2(at.X,at.Z)-math.atan2(au.X,aB)return
Vector3.new(-math.cos(aA)*math.sin(aC),math.sin(aA),-math.cos(aA)*math.cos(aC))
end if typeof(as)=='function'then debug.setupvalue(al.Fire,aq,function(au,av,aw)
local ax=ao if not ax then return as(au,av,aw)end if not ax.Direction then local
az=au:Clone()local aA,aB=(math.huge)for aC=1,ax.Pellets do local aD=az:
NextNumber(0,aw)local aE=az:NextNumber(-math.pi,math.pi)if aD<aA then aA=aD aB=(
CFrame.Angles(0,0,aE)*CFrame.Angles(aD,0,0)).LookVector end end ax.Direction=at(
av.Unit,aB)*av.Magnitude end return as(au,ax.Direction,aw)end)aa.OnCleanup(
function()pcall(debug.setupvalue,al.Fire,aq,as)end)else warn
[[[Citadelle] no spread: could not find getSpreadVector in Bullets.Fire]]end if
typeof(ar)=='function'then ai.Spread=function(au,av)return ar(au,ai.Libraries.
Cameras:GetCamera'Character',av)end aa.OnCleanup(function()ai.Spread=nil end)end
if typeof(ar)=='function'then local au au=ac.new(ar,function(av,aw,ax,az)if not
ao and aj['Combat/Guns/NoSpread'].Value and ax and ax.FireConfig and(ax.
FireConfig.PelletCount or 1)<=1 then return 0 end return au(av,aw,ax,az)end).
Reference end end local ap=false local aq=10 local ar=function()return ap and aj
['Combat/Guns/InstantHit'].Value end local as={}local at local au=function(au,av
,aw)if not ap or type(au)~='number'or type(av)~='table'or typeof(aw)~='Vector3'
then return end local ax=os.clock()for az,aA in as do if ax-aA.Time>15 then as[
az]=nil end end as[au]={Origin=aw,Gun=av,Time=ax}end local av=function(av)local
aw=as[av.ShotSeed]local ax=av.Position if not aw or not at or typeof(ax)~=
'Vector3'then return nil end local az=aw.Gun.FireConfig.MuzzleVelocity*at.
MuzzleVelocityMod if type(az)~='number'or az<=0 then return nil end local aA=(ax
-aw.Origin).Magnitude/az for aB=1,6 do aA=(ax-aw.Origin-Vector3.new(0,at.
ProjectileGravity*aA*aA,0)).Magnitude/az end return aA end local aw=function(aw)
if type(aw)~='table'or not ai.HitboxRealSizes then return end local ax,az=aw.
RelativeImpact,aw.Position if typeof(ax)~='Vector3'or typeof(az)~='Vector3'then
return end for aA,aB in ai.HitboxRealSizes do local aC=aA.CFrame:
PointToObjectSpace(az)local aD=aA.Size/2 if(aC-ax).Magnitude<0.05 and math.abs(
aC.X)<=aD.X+3 and math.abs(aC.Y)<=aD.Y+3 and math.abs(aC.Z)<=aD.Z+3 then local
aE=aB/2*0.9 local aF=Vector3.new(math.clamp(ax.X,-aE.X,aE.X),math.clamp(ax.Y,-aE
.Y,aE.Y),math.clamp(ax.Z,-aE.Z,aE.Z))aw.RelativeImpact=aF aw.Position=aA.CFrame:
PointToWorldSpace(aF)local aG,aH=aw.RelativeOrigin,aw.RelativeDirection if
typeof(aG)=='Vector3'and typeof(aH)=='Vector3'and(aF-aG).Magnitude>0 then aw.
RelativeDirection=(aF-aG).Unit*aH.Magnitude end return end end end do local ax=
ac.FetchUpvalue(al.Fire,'castLocalBullet')or 6 local az=debug.getupvalue(al.Fire
,ax)local aA if typeof(az)=='function'then for aB,aC in debug.getupvalues(az)do
if rawequal(aC,ag)then aA=aB break end end end if aA then local aB=ag.Heartbeat
local aC=setmetatable({Heartbeat={Wait=function()if not ar()then return aB:Wait(
)end task.defer(coroutine.running())coroutine.yield()return aq end}},{__index=
function(aC,aD)return ag[aD]end})debug.setupvalue(az,aA,aC)aa.OnCleanup(function
()pcall(debug.setupvalue,az,aA,ag)end)ap=true local aD=ac.FetchUpvalue(az,
'updateTracer')if aD then local aE=debug.getupvalue(az,aD)debug.setupvalue(az,aD
,function(...)if not ar()then return aE(...)end end)aa.OnCleanup(function()
pcall(debug.setupvalue,az,aD,aE)end)end local aE=ai.Libraries.Packets local aF
for aG,aH in debug.getupvalues(az)do if rawequal(aH,aE)then aF=aG elseif type(aH
)=='table'and at==nil then local aI,aJ=pcall(function()return aH.
MuzzleVelocityMod~=nil and aH.ProjectileGravity~=nil end)if aI and aJ then at=aH
end end end if aF and at then local aG=setmetatable({Encode=function(aG,aH,aI,
...)if aH=='BulletImpact'then aw(aI)end if aH=='BulletImpact'and type(aI)==
'table'and aj['Combat/Guns/InstantHit'].Value and aj['Combat/Guns/InstantDelay']
.Value then local aJ,aK=pcall(av,aI)local aL=aI.ShotSeed if aJ and aK and type(
aL)=='number'then local aM=aj['Combat/Guns/InstantDelay/Share'].Value/100 local
aN=math.min(aK*aM-(workspace:GetServerTimeNow()-aL),12)if aN>0.005 then task.
wait(aN)end end end return aE:Encode(aH,aI,...)end},{__index=aE})debug.
setupvalue(az,aF,aG)aa.OnCleanup(function()pcall(debug.setupvalue,az,aF,aE)end)
else warn
[[[Citadelle] instant hit: could not hold back hits to match travel time (Packets or Globals not found in castLocalBullet)]]
end else warn
[[[Citadelle] instant hit: could not find castLocalBullet's RunService in Bullets.Fire]]
end end ai.InstantHitActive=ar aa.OnCleanup(function()ai.InstantHitActive=nil
end)local ax=ai.Libraries.Raycasting local az='Bullets Penetrate'local aA={}
local aB={}ai.Walled=aB local aC=function(aC)for aD,aE in aC do if not aA[aE]
then continue end aA[aE]-=1 if aA[aE]<=0 then aA[aE]=nil pcall(ah.RemoveTag,ah,
aE,az)end end end aa.OnCleanup(function()for aD in aA do pcall(ah.RemoveTag,ah,
aD,az)end table.clear(aA)end)local aD=8 local aE={'Characters','Zombies'}local
aF=function(aF,aG,aH,aI)local aJ local aK=aH:Dot(aH)for aL,aM in aE do local aN=
workspace:FindFirstChild(aM)if aN then for aO,aQ in aN:GetChildren()do local aT=
aQ~=aF.Instance and aQ:FindFirstChild'HumanoidRootPart'if aT then local aU=aT.
Position local aV=math.max((aU-aG):Dot(aH)/aK,0)for aW=1,3 do local aX=aH+2*aI*
aV local aY=aG+aH*aV+aI*aV^2 aV=math.max(aV+(aU-aY):Dot(aX)/math.max(aX:Dot(aX),
1),0)end local aW=aG+aH*aV+aI*aV^2 if(aU-aW).Magnitude<aD and(not aJ or aV>aJ)
then aJ=aV end end end end end return aJ end local aG=function(aG)for aH,aI in
aG do if aB[aI]then aB[aI]-=1 if aB[aI]<=0 then aB[aI]=nil end end end aC(aG)end
local aH=function(aH,aI,aJ,aK,aL)local aM=ai.Configs.Globals local aN=aK.Unit*ai
.MuzzleSpeed(aI)local aO=Vector3.new(0,aM.ProjectileGravity,0)local aQ=aM.
ShotMaxDistance or 3000 local aT=aj['Combat/Guns/Wallbang/Max'].Value local aU=
aF(aH,aJ,aN,aO)if aL then aU=math.max(aU or 0,(aL-aJ).Magnitude/math.max(aN.
Magnitude,1))end if not aU then return end local aV=math.min(aU+0.25,aQ/math.
max(aN.Magnitude,1))local aW=RaycastParams.new()aW.FilterType=Enum.
RaycastFilterType.Exclude aW.FilterDescendantsInstances={aH.Instance,workspace:
FindFirstChild'Effects'}if typeof(aH.Vehicle)=='Instance'then aW:AddToFilter(aH.
Vehicle)end local aX={}local aY=false local aZ,a_=aJ,0 while not aY and a_<aV do
a_+=1.6666666666666665E-2 local a0=aJ+aN*a_+aO*a_^2 local a1=false local a2=a0-
aZ if aL and a2.Magnitude>0 then local a3=math.clamp((aL-aZ):Dot(a2)/a2:Dot(a2),
0,1)local a4=aZ+a2*a3 if a3<1 and(aL-a4).Magnitude<3 then a0,a1=a4,true end end
for a3=1,32 do local a4=workspace:Raycast(aZ,a0-aZ,aW)if not a4 then break end
local a5=a4.Instance if ax:IsHitCharacter(a5)or ax:IsHitZombie(a5)then aY=true
break end if a5==workspace.Terrain then return end if aB[a5]or(not ax.
bulletCastLightFilter(a5,true)and not ai.IsWindow(a5))then if#aX>=aT then return
end table.insert(aX,a5)end aW:AddToFilter(a5)end aZ=a0 aY=aY or a1 end if not aY
or#aX==0 then return end for a0,a1 in aX do aB[a1]=(aB[a1]or 0)+1 aA[a1]=(aA[a1]
or 0)+1 if aA[a1]==1 then ah:AddTag(a1,az)end end task.delay(a_+0.5,aG,aX)end
local aI,aJ,aK={},0 local aL=function()local aL=ai.Classes.Players.get()local aM
=aL and aL.Character local aN=aM and aM.Vehicle return if typeof(aN)=='Instance'
and aN.Parent then aN else nil end af.Connection(ag.Heartbeat:Connect(function()
local aM=aL()if aM~=aK then aC(aI)aK,aI,aJ=aM,{},-math.huge ab.Vehicle=aM end if
not aM or os.clock()-aJ<1 then return end aJ=os.clock()for aN,aO in aM:
GetDescendants()do if not aA[aO]and aO:IsA'BasePart'and not ax.
bulletCastLightFilter(aO,true)then table.insert(aI,aO)aA[aO]=(aA[aO]or 0)+1 ah:
AddTag(aO,az)end end end))aa.OnCleanup(function()ab.Vehicle=nil end)local aM,aN=
0 local aO=0.3 local aQ=function(aQ)local aT=aQ[1]local aU=aj[
'Combat/Rage/Enabled'].Value and ai.Rage if not aU then if aj[
'Combat/Shots/AimOnly'].Value and not(type(aT)=='table'and(aT.Zooming==true or
aT.AimingInput==true))then return end if aj['Combat/Selection/Target'].Value==
'Hit Chance'then local aV=aj['Combat/Selection/Chance'].Value local aW=aV[1]+
math.random()*(aV[2]-aV[1])if math.random()*100>=aW then return end end end
local aV,aW,aX if aU then aV,aW,aX=aU.Select()else aV,aW=ai.GetTarget(true)end
if not aV or not aW then return end local aY=aQ[4]local aZ=aX or aW.Position if
not aU and(aZ-aY).Magnitude<aj['Combat/Shots/MinRange'].Value then return end
local a_=aU or aj['Combat/Silent/Prediction'].Value local a0=aU or aj[
'Combat/Silent/Drop'].Value local a1=ai.Configs.Globals local a2=ai.MuzzleSpeed(
aQ[3])local a3=ar()local a4=if a_ and not a3 then ai.GetLead(aV,type(aQ[1])==
'table'and aQ[1].Instance or nil)else nil local a5=false if aU and type(aT)==
'table'and aT.Instance then local a6=aT.Instance:FindFirstChild'Head'if ai.
Arrives(aY,aZ,a4,a2,0)then a5=true elseif a6 and ai.Arrives(a6.Position,aZ,a4,a2
,0)then aY,aQ[4]=a6.Position,a6.Position a5=true end end if not a5 and aj[
'Combat/Guns/Manipulation'].Value and type(aT)=='table'and aT.Instance and not(
aN==aV and os.clock()-aM<aO)then local a6,a7,a8=pcall(function()local a6=aT.
Instance:FindFirstChild'Head'if not a6 then return nil end local a7=if aU then
aU.Names()else ai.AimNames local a8=if aj['Combat/Guns/Wallbang'].Value and not
aU then aj['Combat/Guns/Wallbang/Max'].Value else 0 return ai.ManipulateShot(aY,
a6.Position,ai.PartsOf(aV,aW,a7),a4,a2,a8)end)if not a6 then warn(
'[Citadelle] manipulation:',a7)elseif a7 then aY,aQ[4]=a7,a7 aZ=a8 else aN,aM=aV
,os.clock()end end local a6=(aZ-aY).Unit local a7=aZ if a_ or a0 then local a8=
if a0 then Vector3.new(0,a1.ProjectileGravity,0)else Vector3.zero local a9,b,ba=
ad.Solve(aY,aZ,a4,a2,a8)if a9 then a6,a7=a9,ba+a8*b^2 end end aQ[5]=a6 return a7
end do local aT={'Characters','Zombies'}af.Connection(ag.Heartbeat:Connect(
function()local aU=aj['Combat/Silent/Enabled'].Keybind if not(aj[
'Combat/Silent/Enabled'].Value or(aU and aU.Key)or aj['Combat/Aim/Enabled'].
Value or aj['Combat/Aim/PredictionPoint'].Value or aj['Combat/Grenades/ThrowAim'
].Value or aj['Combat/Rage/Enabled'].Value)then return end local aV=aj[
'Combat/Selection/Checks'].Value local aW=type(aV)=='table'and aV[
'Include Zombies']local aX=aj['Combat/Selection/Distance'].Value+50 local aY=
workspace.CurrentCamera.CFrame.Position for aZ,a_ in aT do if a_=='Zombies'and
not aW then continue end local a0=workspace:FindFirstChild(a_)if a0 then for a1,
a2 in a0:GetChildren()do local a3=a2:FindFirstChild'HumanoidRootPart'local a4=a3
and a3.Position local a5=a4 and(a4-aY).Magnitude if a5 and(a_~='Zombies'or a5<aX
)then ae.Record(a2,a4,if a5>500 then 0.5 else nil)end end end end end))end local
aT do local aU=ai.Libraries.World local aV={}local aW=3 local aX=math.rad(3)
local aY={'Characters','Zombies'}local aZ=function(aZ,a_,a0)local a1=Vector3.
new(a0.X,0,a0.Z)if a1.Magnitude<1e-3 then return nil end a1=a1.Unit local a2=aU:
GetDistance'ElementDetail'local a3,a4=aX for a5,a6 in aY do local a7=workspace:
FindFirstChild(a6)for a8,a9 in(if a7 then a7:GetChildren()else{})do local b=a9~=
aZ.Instance and a9:FindFirstChild'HumanoidRootPart'if not b then continue end
local ba=b.Position-a_ local bb=Vector3.new(ba.X,0,ba.Z)if ba.Magnitude<a2 then
local bc=ba:Dot(a0.Unit)if bc>0 and(ba-a0.Unit*bc).Magnitude<4 then return nil
end continue end if bb.Magnitude<1e-3 then continue end local bc=math.acos(math.
clamp(a1:Dot(bb.Unit),-1,1))local bd=math.abs(math.asin(math.clamp(ba.Unit.Y,-1,
1))-math.asin(math.clamp(a0.Unit.Y,-1,1)))if bc<a3 and bd<math.rad(10)then a4,a3
=a9,bc end end end return a4 end local a_=function()pcall(aU.Set,aU,workspace.
CurrentCamera.CFrame.Position,'Camera',1)end local a0=function(a0,a1,a2,a3)if
not aj['Combat/Guns/LoadTargets'].Value or type(a0)~='table'or typeof(a2)~=
'Vector3'or typeof(a3)~='Vector3'then return end local a4=aZ(a0,a2,a3)if not a4
then return end local a5=aV[a4]==nil aV[a4]=os.clock()+aj[
'Combat/Guns/LoadTargets/Time'].Value if not a5 then return end local a6,a7=0
for a8,a9 in aV do a6+=1 if not a7 or a9<aV[a7]then a7=a8 end end if a6>aW then
aV[a7]=nil end a_()end aT=function(...)local a1,a2=pcall(a0,...)if not a1 then
warn('[Citadelle] load far target:',a2)end end af.Connection(ag.Heartbeat:
Connect(function()for a1,a2 in aV do if os.clock()>a2 or not a1.Parent or not aj
['Combat/Guns/LoadTargets'].Value then aV[a1]=nil end end end))local a1=ac.
FetchUpvalue(aU.GetNearChunkNames,'getChunkNames')or 1 local a2 a2=ac.new(debug.
getupvalue(aU.GetNearChunkNames,a1),function(a3,a4,a5)local a6=a2(a3,a4,a5)if a5
~=nil or type(a6)~='table'or next(aV)==nil then return a6 end local a7={}for a8,
a9 in a6 do a7[a9]=true end for a8 in aV do local a9=a8:FindFirstChild
'HumanoidRootPart'for b,ba in(if a9 then a2(a9.Position,1)else{})do if not a7[ba
]then a7[ba]=true table.insert(a6,ba)end end end return a6 end).Reference local
a3=ai.Configs.Animators local a4=a3.canSleep local a5=function(a5)local a6=table
.isfrozen(a3)if a6 then setreadonly(a3,false)end a3.canSleep=a5 if a6 then
setreadonly(a3,true)end end a5(function(a6,a7,...)if aV[a7]then return false,0,
true end return a4(a6,a7,...)end)aa.OnCleanup(function()table.clear(aV)a5(a4)end
)end do local aU aU=ac.new(al.Fire,function(aV,...)local aW=aj[
'Combat/Rage/Enabled'].Value local aX=aj['Combat/Silent/Enabled'].Value or aW
local aY=aj['Combat/Guns/Suppressed'].Value local aZ=aj['Combat/Guns/Wallbang'].
Value local a_,a0,a1=...ao=if aj['Combat/Guns/NoSpread'].Value and type(a1)==
'table'and a1.FireConfig then{Pellets=math.max(a1.FireConfig.PelletCount or 1,1)
}else nil if not aX and not aY and not aZ then local a2=aU(aV,...)ao=nil local
a3,a4,a5,a6,a7=...au(a2,a1,a6)aT(a3,a1,a6,a7)return a2 end local a2=table.pack(
...)local a3 if aX then a3=aQ(a2)end if aZ and type(a2[1])=='table'and type(a2[3
])=='table'and typeof(a2[4])=='Vector3'and typeof(a2[5])=='Vector3'then local a5
,a6=pcall(aH,a2[1],a2[3],a2[4],a2[5],a3)if not a5 then warn(
'[Citadelle] wallbang:',a6)end end local a5,a6=(a2[3])if aY and type(a5)==
'table'then a6=a5.SuppressedByDefault pcall(function()a5.SuppressedByDefault=
true end)end local a7=table.pack(pcall(aU,aV,table.unpack(a2,1,a2.n)))ao=nil if
a7[1]then au(a7[2],a2[3],a2[4])aT(a2[1],a2[3],a2[4],a2[5])end if aY and type(a5)
=='table'then pcall(function()a5.SuppressedByDefault=a6 end)end if not a7[1]then
error(a7[2],0)end return table.unpack(a7,2,a7.n)end).Reference end do local aU=
ai.Libraries.Raycasting local aV aV=ac.new(aU.CastWithWhiteList,function(aW,aX,
aY)if(aj['Combat/Guns/AlwaysHead'].Value or(aj['Combat/Rage/Enabled'].Value and
aj['Combat/Rage/Head'].Value))and type(aY)=='table'then local aZ=aY[1]if typeof(
aZ)=='Instance'and aZ.Name=='Head'and aZ:IsA'BasePart'then local a0,a2,a3,a5=aV(
aW,aX,aY)if a0==aZ then return a0,a2,a3,a5 end local a6=aX.Direction local a7=
math.clamp((aZ.Position-aX.Origin):Dot(a6)/a6:Dot(a6),0,1)local a8=aX.Origin+a6*
a7 local a9=a8-aZ.Position local b=aZ.Size.Y/2.5 if a9.Magnitude>b then a9=a9.
Unit*b end return aZ,aZ.Position+a9,-a6.Unit,a5 or Enum.Material.Plastic end end
return aV(aW,aX,aY)end).Reference end do local aU=ai.Libraries.World local aV aV
=ac.new(aU.Set,function(aW,aX,aY,...)if aY=='Camera'and ai.SpectatePosition then
aX=ai.SpectatePosition end if aY=='Spawn'and ai.SpawnDestination and typeof(aX)
=='Vector3'then local aZ=ai.SpawnDestination ai.SpawnDestination=nil local a0=
aZ()local a2=workspace:FindFirstChild'Characters'if a0 and a2 then local a3,a5=1
for a6,a7 in a2:GetChildren()do local a8=a7:FindFirstChild'HumanoidRootPart'
local a9=a8 and(a8.Position-aX).Magnitude if a9 and a9<a3 then a5,a3=a8,a9 end
end if a5 then a5.CFrame=CFrame.new(a0)*a5.CFrame.Rotation aX=a5.Position ai.
SpawnMoved=true end end end return aV(aW,aX,aY,...)end).Reference end do local
aU=ai.Libraries.UserSettings local aV aV=ac.new(aU.GetSetting,function(aW,aX,...
)if aX=='Crosshair Behavior'and aj['Visuals/Crosshair/Enabled'].Value and aj[
'Visuals/Crosshair/HideGame'].Value then return'Hidden'end return aV(aW,aX,...)
end).Reference end local aU=ai.Classes.Animators do local aV local aW=function(
aW)local aX=ai.Classes.Players.get()local aY=aX and aX.Character return aY~=nil
and aY.Animator==aW end local aX={Stagger='Misc/Actions/NoStagger',[
'Fall Impact']='Misc/Actions/NoFallStun',Flinch='Misc/Actions/NoFlinch'}aV=ac.
new(aU.RunAction,function(aY,aZ,...)local a0=aX[aZ]if a0 and aj[a0].Value and
aW(aY)then return end if aZ=='FireImpulse'then if aj['Combat/Guns/NoRecoil'].
Value then return aV(aY,aZ,Vector2.zero,0,0,0,0)end local a2=aj[
'Combat/Guns/RecoilReduction'].Value if a2>0 then local a3=1-a2/100 local a5=
table.pack(...)for a6=1,a5.n do local a7=a5[a6]local a8=typeof(a7)if a8==
'number'or a8=='Vector2'or a8=='Vector3'then a5[a6]=a7*a3 end end return aV(aY,
aZ,table.unpack(a5,1,a5.n))end end if aZ=='Play Firearm Reload'and ai.
CaptureReload then local a2,a3=select(2,...)if type(a3)=='function'then ai.
CaptureReload(a2,a3)return end end if aZ=='Stop Firearm Reload'and ai.
StopSilentReload and aW(aY)then ai.StopSilentReload()end if aZ==
'Play Firearm Reload'and aj['Combat/Guns/InstantReload'].Value then local a2,a3=
select(2,...)if type(a3)=='function'then for a5=1,(type(a2)=='table'and a2.
LoopCount or 0)+1 do a3('Commit','Load')end a3('Commit','End')a3('Stopped',
'Natrually')return end end return aV(aY,aZ,...)end).Reference end local aV=ai.
Classes.Interactables do local aW aW=ac.new(aV.inputPrompt,function(...)local aX
=aW(...)if aj['Misc/InstantUse'].Value then aX.Time=0 end return aX end).
Reference end local aW=ai.Libraries.Packets do local aX aX=ac.new(aW.Encode,
function(aY,aZ,a0,a2)if aZ=='StateReport'and type(a0)=='table'then local a3=ai.
SpinReport and ai.SpinReport()local a5=a0.LookDirection if a3 and typeof(a5)==
'Vector3'then local a6,a7=math.cos(a3),math.sin(a3)a0.LookDirection=Vector3.new(
a5.X*a6+a5.Z*a7,a5.Y,a5.Z*a6-a5.X*a7)end if ai.SprintReport and ai.SprintReport(
)then a0.RunningInput=true end local a6=ai.RealView if a6 then a0.Camera=a6.
CFrame a0.FieldOfView=a6.FieldOfView elseif ai.ZoomReal then a0.FieldOfView=ai.
ZoomReal end end if aZ=='BulletFired'and type(a0)=='table'and ao and ao.
Direction then a0.Direction=ao.Direction end if aZ=='BulletImpact'then aw(a0)end
if aZ=='BulletImpact'and type(a0)=='table'and ai.ShotSent then pcall(ai.ShotSent
,a0.Position)end return aX(aY,aZ,a0,a2)end).Reference end end end function a.ab(
)local aa=a.load'd'local ab=a.load'_'local ac=a.load'aa'local ad=aa.Window local
ae={Combat='Aimbot',Visuals='Visuals',Misc='Miscellaneous'}return function(af)
local ag for ah,ai in ab.Interface do if ai.Category~=ag then ag=ai.Category ad:
Category(ae[ag]or ag)end local aj,ak=pcall(ai.Load,af)if not aj then warn(`[Citadelle] menu {
ai.Category}/{ai.Name}: {ak}`)aa.Notify(
'Part of the menu failed to load, see the console (F9).','info')end end aa.
AddSettings()local ah=function(ah,ai)local aj=task.spawn(function()local aj,ak=
xpcall(ai,debug.traceback,af)if not aj then warn(`[Citadelle] {ah}: {ak}`)aa.
Notify('Part of the script failed to load, see the console (F9).','info')end end
)aa.OnCleanup(function()pcall(task.cancel,aj)end)end ah('hooks',ac)for ai,aj in
ab.Features do ah(`{aj.Category}/{aj.Name}`,aj.Load)end end end end local aa=
game:GetService'Players'local ab=a.load'a'local ac=a.load'b'local ad={{Name=
'Apocalypse Rising 2',Load=function()return a.load'ab'end,UniverseId=358276974}}
for ae,af in ad do if af.UniverseId and af.UniverseId==game.GameId then local ag
local ah=os.clock()task.spawn(function()ag=ac.Check()end)ab.WaitForCharacter()
while not ag and os.clock()-ah<8 do task.wait(0.1)end if ag and ag.Status==
'Available'then local ai=ag.Latest local aj=ab.Ask{Title='Update available',Text
=`{ai.Tag}{ai.Beta and' (beta)'or''} is out, and this is {ag.Current}. Execute loads the new version now, Skip keeps going with this one.`
,Code=ag.Loadstring,Accent=Color3.fromRGB(104,150,222),Confirm='Execute',Cancel=
'Skip'}if aj then local ak,al=pcall(function()return loadstring(game:HttpGet(ai.
Url))end)if ak and al then task.spawn(al)return end warn
[[Citadelle: the update could not be loaded, continuing with this version.]]end
end local ai='Citadelle/accepted.txt'if not(typeof(isfile)=='function'and
isfile(ai))then local aj,ak=ab.Ask{Title='Citadelle is detected',Text=`{af.Name}'s anti-cheat can detect this script, and using it can get this account banned. Use an account you are willing to lose.\n\nPress Continue to load it, or Cancel to stop now. Nothing has been changed in the game yet.`
,Confirm='Continue',Cancel='Cancel',Delay=3,Remember=true}if not aj then return
end if ak then pcall(function()if not isfolder'Citadelle'then makefolder
'Citadelle'end writefile(ai,'Continue')end)end end local aj=af.Load()(af)local
ak=ac.Summary(ag)if ak then a.load'd'.Notify{Text=ak,Icon='info'}end return aj
end end aa.LocalPlayer:Kick'Citadelle does not support this game.'
