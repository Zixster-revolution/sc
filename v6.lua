-- ZIX V6 Part 1/9
local P=game:GetService("Players")
local R=game:GetService("RunService")
local U=game:GetService("UserInputService")
local W=game:GetService("Workspace")
local T=game:GetService("TweenService")
local L=game:GetService("Lighting")
local pl=P.LocalPlayer
local pg=pl:WaitForChild("PlayerGui")
local cm=W.CurrentCamera
local dO,sL,dL,fL=false,3,3,3
local ya,pi=0,0
local lF=nil
local cC,cH,cU=nil,nil,nil
local cD,tF=6,70
local tc={}
local aC=nil
local gu=nil
local iA=false
local rebuildLock=false
local bT,tE,tW=0,0,0
local fBOn,rFOn=false,false
local fBOrig,rFOrig={},{}
local db,fb,rf=nil,nil,nil
local pP=UDim2.new(0.5,0,0.5,0)
local uiW,uiH=340,420
local PS=UDim2.new(0,uiW,0,uiH)
local PC=UDim.new(0,14)
local CO=Vector3.new(0,2,0)
local A={neon=true}
local eN,wN,wG,bg,cE={},{},{},{},{}
local BB=Color3.fromRGB(80,140,220)
local bT2=0.5
local GB=ColorSequence.new({
 ColorSequenceKeypoint.new(0,Color3.fromRGB(160,80,255)),
 ColorSequenceKeypoint.new(.35,Color3.fromRGB(220,140,255)),
 ColorSequenceKeypoint.new(.65,Color3.fromRGB(130,90,255)),
 ColorSequenceKeypoint.new(1,Color3.fromRGB(200,120,255))
})
local NS=ColorSequence.new({
 ColorSequenceKeypoint.new(0,Color3.fromRGB(30,70,160)),
 ColorSequenceKeypoint.new(.5,Color3.fromRGB(255,255,255)),
 ColorSequenceKeypoint.new(1,Color3.fromRGB(30,70,160))
})
local WQ=ColorSequence.new({
 ColorSequenceKeypoint.new(0.00,Color3.fromRGB(120,40,200)),
 ColorSequenceKeypoint.new(0.15,Color3.fromRGB(180,80,255)),
 ColorSequenceKeypoint.new(0.30,Color3.fromRGB(220,140,255)),
 ColorSequenceKeypoint.new(0.45,Color3.fromRGB(140,100,255)),
 ColorSequenceKeypoint.new(0.50,Color3.fromRGB(80,180,255)),
 ColorSequenceKeypoint.new(0.55,Color3.fromRGB(140,100,255)),
 ColorSequenceKeypoint.new(0.70,Color3.fromRGB(220,140,255)),
 ColorSequenceKeypoint.new(0.85,Color3.fromRGB(180,80,255)),
 ColorSequenceKeypoint.new(1.00,Color3.fromRGB(120,40,200))
})
local PQ=ColorSequence.new({
 ColorSequenceKeypoint.new(0,Color3.fromRGB(160,80,255)),
 ColorSequenceKeypoint.new(.5,Color3.fromRGB(220,140,255)),
 ColorSequenceKeypoint.new(1,Color3.fromRGB(160,80,255))
})
local E1=NumberSequence.new({NumberSequenceKeypoint.new(0,.9),NumberSequenceKeypoint.new(.5,0),NumberSequenceKeypoint.new(1,.9)})
local E2=NumberSequence.new({NumberSequenceKeypoint.new(0,.9),NumberSequenceKeypoint.new(.25,0),NumberSequenceKeypoint.new(.5,.9),NumberSequenceKeypoint.new(.75,0),NumberSequenceKeypoint.new(1,.9)})
local stretchOn=false
local stretchVal=0.76
local stretchBound=false
local v3ESPOn,v3KorbloxOn=false,false
local ambActive=false
local loadedOnce=false
local function mS()return .0015+sL*.0012 end
local function tS()return .003+sL*.0025 end
local function lS()return 3.5-dL*.3 end
local function ch()cC=pl.Character if cC then cH=cC:FindFirstChild("HumanoidRootPart")or cC.PrimaryPart cU=cC:FindFirstChildOfClass("Humanoid")else cH=nil cU=nil end end
local function sn()local l=cm.CFrame.LookVector ya=math.atan2(-l.X,-l.Z)pi=math.asin(math.clamp(l.Y,-1,1))end
local function rB(b)b.BackgroundColor3=BB b.BackgroundTransparency=bT2 bg[#bg+1]=b cE[#cE+1]={o=b,b=bT2,t=b.TextTransparency} end
-- ZIX V6 Part 2/9
local function sD()
 pcall(function()R:UnbindFromRenderStep("CD")end)
 lF=nil
 for k in pairs(tc)do tc[k]=nil end
 if cU then cm.CameraSubject=cU end
 if cm.CameraType==Enum.CameraType.Scriptable then cm.CameraType=Enum.CameraType.Custom end
 pcall(function()pl.CameraMaxZoomDistance=128 pl.CameraMinZoomDistance=.5 end)
end
local function gD()
 sD()
 ch()
 if not cH then return end
 sn()
 lF=cH.Position+CO
 local mn,mx=math.rad(-85),math.rad(85)
 R:BindToRenderStep("CD",Enum.RenderPriority.Camera.Value+1000,function(dt)
  cm=W.CurrentCamera
  if not cm then return end
  if not cH or not cH.Parent then ch()if not cH then return end end
  if cm.CameraType~=Enum.CameraType.Scriptable then cm.CameraType=Enum.CameraType.Scriptable end
  local t=cH.Position+CO
  local mv=cU and cU.MoveDirection.Magnitude>.05
  local sp=lS()local s=mv and sp or sp*2.5
  local lH=1-math.exp(-s*dt)local lV=1-math.exp(-s*.5*dt)
  lF=Vector3.new(lF.X+(t.X-lF.X)*lH,lF.Y+(t.Y-lF.Y)*lV,lF.Z+(t.Z-lF.Z)*lH)
  pi=math.clamp(pi,mn,mx)
  local ro=CFrame.fromEulerAnglesYXZ(pi,ya,0)
  local p=lF-ro.LookVector*cD
  cm.CFrame=CFrame.new(p)*ro
 end)
end
local function fvH()cm=W.CurrentCamera if cm and cm.FieldOfView~=tF then cm.FieldOfView=tF end end
local function startStretch()
 if stretchBound then return end
 stretchBound=true
 R:BindToRenderStep("ST",Enum.RenderPriority.Camera.Value+1100,function()
  if not stretchOn then return end
  local c=W.CurrentCamera if not c then return end
  c.CFrame=c.CFrame*CFrame.new(0,0,0,1,0,0,0,stretchVal,0,0,0,1)
 end)
end
local function stopStretch()
 if stretchBound then pcall(function()R:UnbindFromRenderStep("ST")end) stretchBound=false end
end
U.InputBegan:Connect(function(i,p)if not dO or i.UserInputType~=Enum.UserInputType.Touch or p then return end local v=cm and cm.ViewportSize if not v then return end local q=i.Position if not((q.X<v.X*.4)and(q.Y>v.Y*.5))then tc[i]=true end end)
U.InputEnded:Connect(function(i)tc[i]=nil end)
U.InputChanged:Connect(function(i)if not dO then return end if i.UserInputType==Enum.UserInputType.MouseMovement then local m=mS()ya=ya-i.Delta.X*m*U.MouseDeltaSensitivity pi=pi-i.Delta.Y*m*U.MouseDeltaSensitivity elseif i.UserInputType==Enum.UserInputType.Touch and tc[i]then local t=tS()ya=ya-i.Delta.X*t pi=pi-i.Delta.Y*t end end)
local function fS(b)
 local s=b:FindFirstChildOfClass("UIScale")
 if not s then s=Instance.new("UIScale")s.Parent=b end
 s.Scale=1
 T:Create(s,TweenInfo.new(0.09,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1.07}):Play()
 T:Create(s,TweenInfo.new(0.16,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
end
local function fP(b)
 local r=Instance.new("Frame")
 r.Size=UDim2.new(1,0,1,0)r.BackgroundColor3=Color3.new(1,1,1)r.BackgroundTransparency=.3
 r.BorderSizePixel=0 r.ZIndex=10 r.Active=false r.Parent=b
 local c=b:FindFirstChildOfClass("UICorner")
 Instance.new("UICorner",r).CornerRadius=c and c.CornerRadius or UDim.new(0,6)
 local g=Instance.new("UIGradient",r)g.Color=PQ g.Rotation=135
 local t=T:Create(r,TweenInfo.new(0.3,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{BackgroundTransparency=1})
 t:Play()t.Completed:Connect(function()r:Destroy()end)
end
local function oT(b,cb)
 if not b then return end
 local s,t,m,mc=nil,nil,false,nil
 b.InputBegan:Connect(function(i)
  if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
   s=i.Position t=tick()m=false
   if mc then mc:Disconnect()end
   mc=U.InputChanged:Connect(function(x)
    if x.UserInputType==Enum.UserInputType.MouseMovement or x.UserInputType==Enum.UserInputType.Touch then
     if x.Delta.Magnitude>2 then m=true end
    end
   end)
  end
 end)
 b.InputEnded:Connect(function(i)
  if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
   local ok=s and (i.Position-s).Magnitude<8 and (tick()-t)<0.4 and not m
   s=nil t=nil
   if mc then mc:Disconnect() mc=nil end
   if ok then fP(b)fS(b)if cb then cb() end end
  end
 end)
      end
-- ZIX V6 Part 3/9
local function wB(p,rd,isPanel)
 local g=Instance.new("Frame")
 g.Size=UDim2.new(1,0,1,0)g.BackgroundColor3=Color3.fromRGB(10,6,28)g.BorderSizePixel=0 g.ZIndex=1 g.Parent=p
 Instance.new("UICorner",g).CornerRadius=rd
 local gr=Instance.new("UIGradient",g)
 gr.Color=WQ gr.Rotation=isPanel and 90 or 0 gr.Offset=Vector2.new(0,0)
 gr.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,.94),NumberSequenceKeypoint.new(.2,.82),NumberSequenceKeypoint.new(.5,.2),NumberSequenceKeypoint.new(.8,.82),NumberSequenceKeypoint.new(1,.94)})
 wG[#wG+1]={g=gr,panel=isPanel}
 return g,gr
end
local function aE(s)if s:FindFirstChildOfClass("UIGradient")then return end local g=Instance.new("UIGradient",s)g.Color=NS g.Transparency=E1 g.Rotation=0 eN[#eN+1]=g end
local function aW2(s,tb)if s:FindFirstChildOfClass("UIGradient")then return end local g=Instance.new("UIGradient",s)g.Color=NS g.Transparency=E2 g.Rotation=0 g.Offset=Vector2.new(-1,0)tb[#tb+1]=g end
local function aG(l)if l:FindFirstChildOfClass("UIGradient")then return end local g=Instance.new("UIGradient",l)g.Color=GB g.Rotation=135 end
local function sA()
 if aC then return end
 local acc=0
 aC=R.Heartbeat:Connect(function(dt)
  acc=acc+dt
  if acc<0.04 then return end
  local d=acc acc=0
  if A.neon then
   tE=(tE+d*14)%360
   for i=1,#eN do local g=eN[i]if g and g.Parent then g.Rotation=tE end end
   tW=tW+d*1.1
   local ox=-1+((tW%2)*1)
   for i=1,#wN do local g=wN[i]if g and g.Parent then g.Offset=Vector2.new(ox,0)end end
   bT=(bT+d*14)%360
   for i=1,#wG do
    local item=wG[i]
    local g=item.g or item
    if g and g.Parent then
     if type(item)=="table" and item.panel then
      g.Rotation=(bT%180)
      g.Offset=Vector2.new(0,math.sin(math.rad(bT*2))*.08)
     elseif type(item)=="table" and item.fixed then
      g.Rotation=135
     else
      g.Rotation=bT
     end
    end
   end
  end
  if db and db.Parent then db.BackgroundTransparency=dO and 0.3 or 0.85 end
  if fb and fb.Parent then fb.BackgroundTransparency=fBOn and 0.3 or 0.85 end
  if rf and rf.Parent then rf.BackgroundTransparency=rFOn and 0.3 or 0.85 end
  if fBOn then L.Brightness=2 L.ClockTime=14 L.Ambient=Color3.fromRGB(200,200,200)L.OutdoorAmbient=Color3.fromRGB(200,200,200)L.GlobalShadows=false end
  if rFOn then L.FogEnd=1e6 L.FogStart=1e6 for _,a in ipairs(L:GetChildren())do if a:IsA("Atmosphere")then a.Density=0 end end end
 end)
end
local function mB(p,t,o)
 local b=Instance.new("TextButton")
 b.Size=UDim2.new(1,0,0,32)rB(b)
 b.BorderSizePixel=0 b.Text=t b.TextColor3=Color3.fromRGB(225,220,255)
 b.Font=Enum.Font.GothamBold b.TextSize=11 b.LayoutOrder=o b.ZIndex=5
 b.AutoButtonColor=false b.Selectable=false b.ClipsDescendants=true b.Parent=p
 Instance.new("UICorner",b).CornerRadius=UDim.new(0,7)
 local g=Instance.new("UIStroke",b)g.Color=Color3.fromRGB(150,110,255)g.Thickness=1.4 g.Transparency=.15 aW2(g,wN)aG(b)
 return b
end
local function mM(p,o,lb,gt,mn,pl2)
 local r=Instance.new("Frame")
 r.Size=UDim2.new(1,0,0,32)r.BackgroundTransparency=1 r.LayoutOrder=o r.ZIndex=5 r.Parent=p
 local function mk(t,pos)local b=Instance.new("TextButton")b.Size=UDim2.new(0,28,1,0)b.Position=pos rB(b)b.BackgroundTransparency=.8 b.BorderSizePixel=0 b.Text=t b.TextColor3=Color3.fromRGB(235,215,255)b.Font=Enum.Font.GothamBold b.TextSize=15 b.ZIndex=5 b.AutoButtonColor=false b.Selectable=false b.ClipsDescendants=true b.Parent=r Instance.new("UICorner",b).CornerRadius=UDim.new(0,7)local s=Instance.new("UIStroke",b)s.Color=Color3.fromRGB(150,110,255)s.Thickness=1.3 s.Transparency=.15 aW2(s,wN)aG(b)return b end
 local m=mk("-",UDim2.new(0,0,0,0))
 local l=Instance.new("TextLabel")l.Size=UDim2.new(1,-62,1,0)l.Position=UDim2.new(0,30,0,0)rB(l)l.BackgroundTransparency=.3 l.BorderSizePixel=0 l.Text=lb..": "..gt()l.TextColor3=Color3.fromRGB(215,225,255)l.Font=Enum.Font.GothamBold l.TextSize=11 l.ZIndex=5 l.ClipsDescendants=true l.Parent=r Instance.new("UICorner",l).CornerRadius=UDim.new(0,7)local ls=Instance.new("UIStroke",l)ls.Color=Color3.fromRGB(120,100,255)ls.Thickness=1 ls.Transparency=.2 aW2(ls,wN)aG(l)
 local pp=mk("+",UDim2.new(1,-28,0,0))
 oT(m,function()mn()l.Text=lb..": "..gt()end)oT(pp,function()pl2()l.Text=lb..": "..gt()end)return l
end
local function mSB(p,t,o)
 local f=Instance.new("Frame")
 f.Size=UDim2.new(1,0,0,32)f.BackgroundTransparency=1 f.LayoutOrder=o f.ZIndex=5 f.Parent=p
 local nb=Instance.new("TextButton")
 nb.Size=UDim2.new(1,-28,1,0)nb.Position=UDim2.new(0,0,0,0)rB(nb)
 nb.BorderSizePixel=0 nb.Text=t nb.TextColor3=Color3.fromRGB(225,220,255)
 nb.Font=Enum.Font.GothamBold nb.TextSize=11 nb.ZIndex=5 nb.AutoButtonColor=false nb.Selectable=false nb.ClipsDescendants=true nb.Parent=f
 Instance.new("UICorner",nb).CornerRadius=UDim.new(0,7)
 local ng=Instance.new("UIStroke",nb)ng.Color=Color3.fromRGB(150,110,255)ng.Thickness=1.4 ng.Transparency=.15 aW2(ng,wN)aG(nb)
 local ab=Instance.new("TextButton")
 ab.Size=UDim2.new(0,26,1,0)ab.Position=UDim2.new(1,-26,0,0)rB(ab)
 ab.BackgroundTransparency=.3 ab.BorderSizePixel=0 ab.Text=">"
 ab.TextColor3=Color3.fromRGB(170,200,255)ab.Font=Enum.Font.GothamBold ab.TextSize=13
 ab.ZIndex=6 ab.AutoButtonColor=false ab.Selectable=false ab.ClipsDescendants=true ab.Parent=f
 Instance.new("UICorner",ab).CornerRadius=UDim.new(0,7)
 local ag=Instance.new("UIStroke",ab)ag.Color=Color3.fromRGB(150,110,255)ag.Thickness=1.3 ag.Transparency=.18 aW2(ag,wN)aG(ab)
 return f,nb,ab
end
local function hC()for i=1,#cE do local e=cE[i]e.b=e.o.BackgroundTransparency e.t=e.o.TextTransparency e.o.BackgroundTransparency=1 e.o.TextTransparency=1 end end
local function sC()for i,e in ipairs(cE)do local el=e task.spawn(function()task.wait(i*0.02)T:Create(el.o,TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{BackgroundTransparency=el.b,TextTransparency=el.t}):Play()end)end end
-- ZIX V6 Part 4/9
local v3ESP_btn,v3Kor_btn
local v3Conn,v3KorConn=nil,nil
local espCache,espCacheTime=nil,0
local ESP_C={
 T1=Color3.fromRGB(255,60,60),
 T2_OK=Color3.fromRGB(46,204,113),
 T2_INJ=Color3.fromRGB(200,100,0),
 T2_DWN=Color3.fromRGB(241,196,15),
 GEN=Color3.fromRGB(150,0,200),
 GEN_DONE=Color3.fromRGB(150,255,110),
 PINK=Color3.fromRGB(255,105,180),
 GATE=Color3.fromRGB(255,255,255),
 HOOK=Color3.fromRGB(132,255,169)
}
local function v3StartESP()
 if v3Conn then return end
 local existing=pg:FindFirstChild("ZIX_Tags")
 if existing then existing:Destroy() end
 local gui=Instance.new("ScreenGui")
 gui.Name="ZIX_Tags"
 gui.IgnoreGuiInset=true
 gui.DisplayOrder=999
 gui.ResetOnSpawn=false
 gui.Parent=pg
 local activeGens={}
 local lastUpd=0
 local lastFull=0
 local refreshBusy=false
 local function GetVal(obj,name)
  if not obj then return nil end
  local attr=obj:GetAttribute(name)
  if attr~=nil then return attr end
  local child=obj:FindFirstChild(name)
  if child then
   local ok,val=pcall(function() return child.Value end)
   if ok then return val end
  end
  return nil
 end
 local function ApplyHL(obj,color)
  if not obj then return end
  local myRoot=pl.Character and pl.Character:FindFirstChild("HumanoidRootPart")
  if myRoot and obj:IsA("BasePart") then
   if (obj.Position-myRoot.Position).Magnitude>120 then return end
  end
  local h=obj:FindFirstChild("ZIX_H") or Instance.new("Highlight")
  h.Name="ZIX_H"
  h.Adornee=obj
  h.FillColor=color
  h.OutlineColor=color
  h.FillTransparency=0.8
  h.OutlineTransparency=0.3
  h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
  h.Parent=obj
 end
 local function CreateBB(text,color)
  local bb=Instance.new("BillboardGui")
  bb.Name="ZIX_BB"
  bb.AlwaysOnTop=true
  bb.Size=UDim2.new(0,104,0,26)
  local lb=Instance.new("TextLabel")
  lb.Name="ZIX_LB"
  lb.Size=UDim2.new(1,0,1,0)
  lb.BackgroundTransparency=1
  lb.Text=text
  lb.TextColor3=color
  lb.TextStrokeTransparency=0.15
  lb.TextStrokeColor3=Color3.new(0,0,0)
  lb.Font=Enum.Font.GothamBold
  lb.TextSize=10
  lb.TextWrapped=true
  lb.RichText=true
  lb.Parent=bb
  return bb
 end
 local function UpdatePlayer(player)
  if not gui or not gui.Parent then return end
  local char=player.Character
  if not char then return end
  local root=char:FindFirstChild("HumanoidRootPart")
  local head=char:FindFirstChild("Head")
  local hum=char:FindFirstChildOfClass("Humanoid")
  if not root then return end
  local myRoot=pl.Character and pl.Character:FindFirstChild("HumanoidRootPart")
  local dist=0
  if myRoot then dist=math.floor((root.Position-myRoot.Position).Magnitude) end
  if dist>250 then return end
  local teamName=(player.Team and player.Team.Name:lower()) or ""
  local isT1=teamName:find("kill")~=nil
  local color
  if isT1 then
   color=ESP_C.T1
  else
   if GetVal(char,"Knocked") then
    color=ESP_C.T2_DWN
   elseif hum and hum.Health<hum.MaxHealth then
    color=ESP_C.T2_INJ
   else
    color=ESP_C.T2_OK
   end
  end
  local hpPct=hum and math.floor((hum.Health/math.max(hum.MaxHealth,1))*100) or 100
  local nameText=player.Name.." ["..dist.."m]\nHP "..hpPct.."%"
  local bb=root:FindFirstChild("ZIX_BB")
  if not bb then
   bb=CreateBB(nameText,color) bb.Adornee=head or root bb.Parent=head or root
  else
   bb.Adornee=head or root
   local lb=bb:FindFirstChild("ZIX_LB")
   if lb then lb.Text=nameText lb.TextColor3=color end
  end
  ApplyHL(char,color)
 end
 local function UpdateGen(gen)
  if not gen or not gen.Parent then return true end
  local pct=GetVal(gen,"RepairProgress") or GetVal(gen,"Progress") or 0
  local cp=math.clamp(pct,0,100)
  if cp>=100 then
   local bb=gen:FindFirstChild("ZIX_GEN")
   if bb then bb:Destroy() end
   return true
  end
  local bb=gen:FindFirstChild("ZIX_GEN")
  local targetPart=gen:FindFirstChild("defaultMaterial",true) or gen
  local col=ESP_C.GEN
  local txt=string.format("[%.0f%%]",cp)
  if not bb then
   bb=CreateBB(txt,col) bb.Name="ZIX_GEN" bb.StudsOffset=Vector3.new(0,2,0) bb.Adornee=targetPart bb.Parent=targetPart
  else
   local lb=bb:FindFirstChild("ZIX_LB")
   if lb then lb.Text=txt lb.TextColor3=col end
  end
  ApplyHL(gen,col)
  return false
 end
 local function RefreshAsync()
  if refreshBusy then return end
  refreshBusy=true
  task.spawn(function()
   local newGens={}
   local map=workspace:FindFirstChild("Map")
   if not map then refreshBusy=false return end
   local now=tick()
   local useCache=espCache and (now-espCacheTime)<60
   if not useCache then
    espCache={windows={},gens={},hooks={},pallets={},gates={}}
    local count=0
    for _,o in ipairs(map:GetDescendants())do
     count=count+1
     if count%40==0 then task.wait() end
     if o.Name=="Window" then
      table.insert(espCache.windows,o)
     elseif o.Name=="Generator" then
      table.insert(espCache.gens,o)
     elseif o.Name=="Hook" then
      table.insert(espCache.hooks,o)
     elseif o.Name=="Palletwrong" or o.Name=="Pallet" then
      table.insert(espCache.pallets,o)
     elseif o.Name=="Gate" then
      table.insert(espCache.gates,o)
     end
    end
    espCacheTime=now
   end
   for _,o in ipairs(espCache.windows)do if o.Parent then ApplyHL(o,ESP_C.PINK) end end
   for _,o in ipairs(espCache.gens)do if o.Parent then
    local pct=GetVal(o,"RepairProgress") or GetVal(o,"Progress") or 0
    local col=pct>=100 and ESP_C.GEN_DONE or ESP_C.GEN
    ApplyHL(o,col)
    table.insert(newGens,o)
   end end
   for _,o in ipairs(espCache.hooks)do if o.Parent then
    local m=o:FindFirstChild("Model")
    if m then for _,p in ipairs(m:GetChildren())do if p:IsA("MeshPart") then ApplyHL(p,ESP_C.HOOK) end end end
   end end
   for _,o in ipairs(espCache.pallets)do if o.Parent then ApplyHL(o,ESP_C.PINK) end end
   for _,o in ipairs(espCache.gates)do if o.Parent then ApplyHL(o,ESP_C.GATE) end end
   activeGens=newGens
   refreshBusy=false
  end)
 end
 RefreshAsync()
 v3Conn=R.Heartbeat:Connect(function()
  local now=tick()
  if now-lastUpd<0.8 then return end
  lastUpd=now
  if now-lastFull>35 then lastFull=now RefreshAsync() end
  for _,p in ipairs(P:GetPlayers())do
   if p~=pl and p.Character then UpdatePlayer(p) end
  end
  for i=#activeGens,1,-1 do
   local g=activeGens[i]
   if g and g.Parent then
    if UpdateGen(g) then table.remove(activeGens,i) end
   else
    table.remove(activeGens,i)
   end
  end
 end)
end
local function v3StopESP()
 if v3Conn then v3Conn:Disconnect() v3Conn=nil end
 local g=pg:FindFirstChild("ZIX_Tags")
 if g then g:Destroy() end
 espCache=nil
 espCacheTime=0
 local function strip(root)
  for _,o in ipairs(root:GetDescendants())do
   if o.Name=="ZIX_H" and o:IsA("Highlight") then o:Destroy() end
   if o:IsA("BillboardGui") and (o.Name=="ZIX_BB" or o.Name=="ZIX_GEN") then o:Destroy() end
  end
 end
 local map=workspace:FindFirstChild("Map")
 if map then strip(map) end
 for _,c in ipairs(workspace:GetChildren())do
  if c:IsA("Model") or c:IsA("BasePart") then strip(c) end
 end
 for _,p in ipairs(P:GetPlayers())do
  if p.Character then strip(p.Character) end
 end
        end
-- ZIX V6 Part 5/9
local KOR_CACHE=nil
local function getKorbloxAsset()
 if KOR_CACHE and KOR_CACHE.Parent and #KOR_CACHE:GetDescendants()>0 then return KOR_CACHE end
 local ok,obj=pcall(function()return game:GetObjects("rbxassetid://139607718")[1]end)
 if ok and obj then KOR_CACHE=obj end
 return KOR_CACHE
end
local function v3RemoveKorblox(char)
 if not char then return end
 for _,v in ipairs(char:GetChildren())do if v.Name:sub(1,8)=="Korblox_"then v:Destroy() end end
 local rl=char:FindFirstChild("Right Leg")
 if rl then
  local m=rl:FindFirstChild("Korblox_Mesh")if m then m:Destroy() end
  local s1=rl:FindFirstChild("Korblox_SavedMesh")
  if s1 then local c=s1:Clone()c.Name="CharacterMesh"c.Parent=char s1:Destroy() end
  local s2=rl:FindFirstChild("Korblox_SavedSpecialMesh")
  if s2 then local c=s2:Clone()c.Name="SpecialMesh"c.Parent=rl s2:Destroy() end
  local oc=rl:FindFirstChild("Korblox_OriginalColor")
  if oc then rl.Color=oc.Value oc:Destroy() end
 end
 for _,part in ipairs(char:GetDescendants())do
  if part:IsA("BasePart") and (part.Name=="RightUpperLeg" or part.Name=="RightLowerLeg" or part.Name=="RightFoot")then
   if part:GetAttribute("ZIX_OrigTransp")~=nil then
    part.Transparency=part:GetAttribute("ZIX_OrigTransp")
    part:SetAttribute("ZIX_OrigTransp",nil)
   else
    part.Transparency=0
   end
  end
 end
end
local function v3ApplyKorblox(char)
 if not char then return end
 v3RemoveKorblox(char)
 local hum=char:FindFirstChildOfClass("Humanoid")if not hum then return end
 if hum.RigType.Name=="R15" then
  local asset=getKorbloxAsset()if not asset then return end
  local bh=hum:FindFirstChild("BodyHeightScale")and hum.BodyHeightScale.Value or 1
  local bw=hum:FindFirstChild("BodyWidthScale")and hum.BodyWidthScale.Value or 1
  local bd=hum:FindFirstChild("BodyDepthScale")and hum.BodyDepthScale.Value or 1
  local parts={}
  for _,d in ipairs(asset:GetDescendants())do if d:IsA("MeshPart") then parts[d.Name]=d end end
  for _,nm in ipairs({"RightUpperLeg","RightLowerLeg","RightFoot"})do
   local cp=char:FindFirstChild(nm)local ap=parts[nm]
   if cp and ap then
    cp:SetAttribute("ZIX_OrigTransp",cp.Transparency)cp.Transparency=1
    local clone=ap:Clone()clone.Name="Korblox_"..nm clone.CanCollide=false
    clone.Size=Vector3.new(ap.Size.X*bw,ap.Size.Y*bh,ap.Size.Z*bd)
    clone.CFrame=cp.CFrame clone.Parent=char
    local w=Instance.new("WeldConstraint")w.Name="Korblox_Weld"w.Part0=cp w.Part1=clone w.Parent=clone
   end
  end
 else
  local rl=char:FindFirstChild("Right Leg")if not rl then return end
  if not rl:FindFirstChild("Korblox_OriginalColor") then
   local cv=Instance.new("Color3Value")cv.Name="Korblox_OriginalColor"cv.Value=rl.Color cv.Parent=rl
  end
  for _,child in ipairs(char:GetChildren())do
   if child:IsA("CharacterMesh") and child.BodyPart==Enum.BodyPart.RightLeg then
    local s=child:Clone()s.Name="Korblox_SavedMesh"s.Parent=rl child:Destroy()
   end
  end
  for _,child in ipairs(rl:GetChildren())do
   if child:IsA("SpecialMesh") and child.Name~="Korblox_Mesh" then
    local s=child:Clone()s.Name="Korblox_SavedSpecialMesh"s.Parent=rl child:Destroy()
   end
  end
  rl.Color=Color3.fromRGB(64,64,64)
  local mesh=Instance.new("SpecialMesh")mesh.Name="Korblox_Mesh"
  mesh.MeshType=Enum.MeshType.FileMesh
  mesh.MeshId="rbxassetid://101851696"
  mesh.TextureId="rbxassetid://101851254"
  mesh.Scale=Vector3.new(1,1,1)mesh.Parent=rl
 end
end
local function v3StartKorblox()
 if v3KorConn then return end
 local c=pl.Character
 if c and c:FindFirstChildOfClass("Humanoid")then v3ApplyKorblox(c)end
 v3KorConn=pl.CharacterAdded:Connect(function(ch)
  local hum=ch:WaitForChild("Humanoid",10)
  task.wait(0.5)
  if v3KorbloxOn and hum then v3ApplyKorblox(ch) end
 end)
end
local function v3StopKorblox()
 if v3KorConn then v3KorConn:Disconnect() v3KorConn=nil end
 v3RemoveKorblox(pl.Character)
        end
-- ZIX V6 Part 6/9
local ambPreset="blue"
local ambRange=1200
local ambOpacity=0.45
local ambOrig=nil
local ambConn=nil
local ambTint=nil
local ambAtmSaved={}
local AMB_PRESETS={
 blue={Ambient=Color3.fromRGB(90,130,185),Outdoor=Color3.fromRGB(110,150,200),Fog=Color3.fromRGB(120,160,210),Bright=1.8,Clock=5.5,Tint=Color3.fromRGB(120,160,255)},
 crimson={Ambient=Color3.fromRGB(150,55,55),Outdoor=Color3.fromRGB(170,70,70),Fog=Color3.fromRGB(140,60,60),Bright=1.5,Clock=18.2,Tint=Color3.fromRGB(255,90,90)},
 space={Ambient=Color3.fromRGB(125,60,180),Outdoor=Color3.fromRGB(190,90,210),Fog=Color3.fromRGB(165,85,205),Bright=1.6,Clock=0,Tint=Color3.fromRGB(180,110,255)},
 snow={Ambient=Color3.fromRGB(240,240,245),Outdoor=Color3.fromRGB(255,255,255),Fog=Color3.fromRGB(245,245,250),Bright=2.2,Clock=12,Tint=Color3.fromRGB(230,240,255)}
}
local function saveAmbOrig()
 if ambOrig then return end
 ambOrig={
  Ambient=L.Ambient,
  OutdoorAmbient=L.OutdoorAmbient,
  Brightness=L.Brightness,
  ClockTime=L.ClockTime,
  FogEnd=L.FogEnd,
  FogStart=L.FogStart,
  FogColor=L.FogColor,
  GlobalShadows=L.GlobalShadows
 }
 ambAtmSaved={}
 for _,a in ipairs(L:GetChildren())do
  if a:IsA("Atmosphere") then
   ambAtmSaved[a]={Density=a.Density,Haze=a.Haze,Color=a.Color}
  end
 end
end
local function restoreAmbOrig()
 if ambOrig then
  L.Ambient=ambOrig.Ambient
  L.OutdoorAmbient=ambOrig.OutdoorAmbient
  L.Brightness=ambOrig.Brightness
  L.ClockTime=ambOrig.ClockTime
  L.FogEnd=ambOrig.FogEnd
  L.FogStart=ambOrig.FogStart
  L.FogColor=ambOrig.FogColor
  L.GlobalShadows=ambOrig.GlobalShadows
  ambOrig=nil
 end
 if ambTint then pcall(function()ambTint:Destroy()end) ambTint=nil end
 for a,s in pairs(ambAtmSaved)do
  if a and a.Parent then
   pcall(function() a.Density=s.Density a.Haze=s.Haze a.Color=s.Color end)
  end
 end
 ambAtmSaved={}
end
local function applyAmbient()
 if not ambActive then return end
 saveAmbOrig()
 local p=AMB_PRESETS[ambPreset] or AMB_PRESETS.blue
 L.Ambient=p.Ambient
 L.OutdoorAmbient=p.Outdoor
 L.Brightness=p.Bright
 L.ClockTime=p.Clock
 L.GlobalShadows=false
 L.FogColor=p.Fog
 L.FogEnd=ambRange
 L.FogStart=math.max(0,ambRange*(1-ambOpacity*0.85))
 if not ambTint or not ambTint.Parent then
  ambTint=Instance.new("ColorCorrectionEffect")
  ambTint.Name="ZIX_AmbientTint"
  ambTint.Parent=L
 end
 ambTint.TintColor=p.Tint
 ambTint.Brightness=0.1+ambOpacity*0.3
 ambTint.Contrast=0.1+ambOpacity*0.25
 ambTint.Saturation=0.15+ambOpacity*0.4
 for _,a in ipairs(L:GetChildren())do
  if a:IsA("Atmosphere") then
   a.Density=math.max(0.05,ambOpacity*0.2)
   a.Color=p.Fog
   a.Haze=0
  end
 end
end
local function startAmbient()
 if ambConn then return end
 applyAmbient()
 local ambAcc=0
 ambConn=R.Heartbeat:Connect(function(dt)
  ambAcc=ambAcc+dt
  if ambAcc<0.15 then return end
  ambAcc=0
  if not ambActive then return end
  local p=AMB_PRESETS[ambPreset] or AMB_PRESETS.blue
  L.Ambient=p.Ambient
  L.OutdoorAmbient=p.Outdoor
  L.Brightness=p.Bright
  L.ClockTime=p.Clock
  L.GlobalShadows=false
  L.FogColor=p.Fog
  L.FogEnd=ambRange
  L.FogStart=math.max(0,ambRange*(1-ambOpacity*0.85))
  if ambTint and ambTint.Parent then
   ambTint.TintColor=p.Tint
   ambTint.Brightness=0.1+ambOpacity*0.3
   ambTint.Contrast=0.1+ambOpacity*0.25
   ambTint.Saturation=0.15+ambOpacity*0.4
  end
  for _,a in ipairs(L:GetChildren())do
   if a:IsA("Atmosphere") then
    a.Density=math.max(0.05,ambOpacity*0.2)
    a.Color=p.Fog
    a.Haze=0
   end
  end
 end)
end
local function stopAmbient()
 if ambConn then ambConn:Disconnect() ambConn=nil end
 restoreAmbOrig()
        end
-- ZIX V6 Part 7/9
local kbGui=nil
local kbKeys={}
local kbConn=nil
local kbConn2=nil
local kbHB=nil
local kbSpin=0
local pressed={}
local mouseState={l=false,r=false,mid=false}
local mouseEls=nil
local KB_CODES={W=Enum.KeyCode.W,A=Enum.KeyCode.A,S=Enum.KeyCode.S,D=Enum.KeyCode.D,Space=Enum.KeyCode.Space}
local blurFx=nil
local dotPool={}
local dotWave=nil
local dotMouse={x=0.5,y=0.5,down=false,visible=false}
local dotHB=nil
local dotHalo=nil
local dotInputConn=nil
local dotContainer=nil
local DOT_SPACING_X=56
local DOT_SPACING_Y=34
local DOT_DIAG=28
local DOT_SIZE=6
local DOT_MAX=400
local function getBlur()
 if not blurFx or not blurFx.Parent then
  blurFx=Instance.new("BlurEffect")
  blurFx.Name="ZIX_BackdropBlur"
  blurFx.Size=0
  blurFx.Parent=L
 end
 return blurFx
end
local function kbBuild()
 if kbGui and kbGui.Parent then return end
 local g=Instance.new("ScreenGui")
 g.Name="ZIX_Keys"
 g.IgnoreGuiInset=true
 g.ResetOnSpawn=false
 g.DisplayOrder=997
 g.Parent=pg
 kbGui=g
 local cont=Instance.new("Frame")
 cont.Name="KB_Cont"
 cont.AnchorPoint=Vector2.new(0,0.5)
 cont.Position=UDim2.new(0,16,0.5,0)
 cont.Size=UDim2.new(0,220,0,156)
 cont.BackgroundTransparency=1
 cont.ZIndex=2
 cont.Parent=g
 local function mkKey(name,x,y,w,h)
  local k=Instance.new("TextButton")
  k.Name="K_"..name
  k.Position=UDim2.new(0,x,0,y)
  k.Size=UDim2.new(0,w,0,h)
  k.BackgroundColor3=Color3.fromRGB(12,8,32)
  k.BackgroundTransparency=0.55
  k.BorderSizePixel=0
  k.Text=""
  k.AutoButtonColor=false
  k.Selectable=false
  k.ClipsDescendants=false
  k.ZIndex=5
  k.Parent=cont
  local c=Instance.new("UICorner",k)c.CornerRadius=UDim.new(0,8)
  local st=Instance.new("UIStroke",k)
  st.Color=Color3.new(1,1,1)
  st.Thickness=2.4
  st.Transparency=0.05
  st.LineJoinMode=Enum.LineJoinMode.Round
  st.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
  st.ZIndex=6
  local sg=Instance.new("UIGradient",st)
  sg.Color=ColorSequence.new({
   ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),
   ColorSequenceKeypoint.new(0.25,Color3.fromRGB(240,200,255)),
   ColorSequenceKeypoint.new(0.55,Color3.fromRGB(220,140,255)),
   ColorSequenceKeypoint.new(0.85,Color3.fromRGB(160,80,255)),
   ColorSequenceKeypoint.new(1,Color3.fromRGB(255,255,255))
  })
  sg.Rotation=0
  local fill=Instance.new("Frame",k)
  fill.Name="Fill"
  fill.Size=UDim2.new(1,0,1,0)
  fill.BackgroundColor3=Color3.new(1,1,1)
  fill.BackgroundTransparency=1
  fill.BorderSizePixel=0
  fill.ZIndex=1
  local fc=Instance.new("UICorner",fill)fc.CornerRadius=UDim.new(0,8)
  local fg=Instance.new("UIGradient",fill)
  fg.Color=ColorSequence.new({
   ColorSequenceKeypoint.new(0,Color3.fromRGB(224,176,255)),
   ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,158,240)),
   ColorSequenceKeypoint.new(1,Color3.fromRGB(212,112,255))
  })
  fg.Rotation=135
  local lb=Instance.new("TextLabel",k)
  lb.Name="LB"
  lb.Size=UDim2.new(1,0,1,0)
  lb.BackgroundTransparency=1
  lb.Text=name
  lb.TextColor3=Color3.new(1,1,1)
  lb.Font=Enum.Font.GothamBold
  lb.TextSize=(name=="Space")and 12 or 15
  lb.ZIndex=7
  local tg2=Instance.new("UIGradient",lb)
  tg2.Color=ColorSequence.new({
   ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),
   ColorSequenceKeypoint.new(0.5,Color3.fromRGB(240,200,255)),
   ColorSequenceKeypoint.new(1,Color3.fromRGB(255,255,255))
  })
  tg2.Rotation=135
  kbKeys[name]={btn=k,stroke=st,sgrad=sg,fill=fill,fgrad=fg,label=lb,tgrad=tg2}
  return k
 end
 mkKey("W",50,0,46,46)
 mkKey("A",0,52,46,46)
 mkKey("S",50,52,46,46)
 mkKey("D",100,52,46,46)
 mkKey("Space",4,104,146,40)
 local m=Instance.new("Frame")
 m.Name="Mouse"
 m.Position=UDim2.new(0,160,0,44)
 m.Size=UDim2.new(0,46,0,68)
 m.BackgroundColor3=Color3.fromRGB(12,8,32)
 m.BackgroundTransparency=0.55
 m.BorderSizePixel=0
 m.ZIndex=5
 m.Parent=cont
 local mc=Instance.new("UICorner",m)mc.CornerRadius=UDim.new(1,0)
 local ms=Instance.new("UIStroke",m)
 ms.Color=Color3.new(1,1,1)
 ms.Thickness=2.4
 ms.Transparency=0.05
 ms.LineJoinMode=Enum.LineJoinMode.Round
 ms.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
 ms.ZIndex=6
 local msg=Instance.new("UIGradient",ms)
 msg.Color=ColorSequence.new({
  ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),
  ColorSequenceKeypoint.new(0.25,Color3.fromRGB(240,200,255)),
  ColorSequenceKeypoint.new(0.55,Color3.fromRGB(220,140,255)),
  ColorSequenceKeypoint.new(0.85,Color3.fromRGB(160,80,255)),
  ColorSequenceKeypoint.new(1,Color3.fromRGB(255,255,255))
 })
 msg.Rotation=0
 local split=Instance.new("Frame")
 split.Name="Split"
 split.Size=UDim2.new(0,1.5,0,28)
 split.Position=UDim2.new(0.5,-0.75,0,0)
 split.BackgroundColor3=Color3.fromRGB(200,160,255)
 split.BackgroundTransparency=0.45
 split.BorderSizePixel=0
 split.ZIndex=2
 split.Parent=m
 local wheel=Instance.new("Frame")
 wheel.Name="Wheel"
 wheel.Size=UDim2.new(0,8,0,14)
 wheel.Position=UDim2.new(0.5,-4,0,12)
 wheel.BackgroundColor3=Color3.fromRGB(200,160,255)
 wheel.BackgroundTransparency=0.55
 wheel.BorderSizePixel=0
 wheel.ZIndex=3
 wheel.Parent=m
 local wc=Instance.new("UICorner",wheel)wc.CornerRadius=UDim.new(1,0)
 local fillL=Instance.new("Frame")
 fillL.Name="FillL"
 fillL.Size=UDim2.new(0.5,0,0,30)
 fillL.Position=UDim2.new(0,0,0,0)
 fillL.BackgroundColor3=Color3.new(1,1,1)
 fillL.BackgroundTransparency=1
 fillL.BorderSizePixel=0
 fillL.ZIndex=1
 fillL.Parent=m
 local flc=Instance.new("UICorner",fillL)flc.CornerRadius=UDim.new(1,0)
 local flg=Instance.new("UIGradient",fillL)
 flg.Color=ColorSequence.new({
  ColorSequenceKeypoint.new(0,Color3.fromRGB(224,176,255)),
  ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,158,240)),
  ColorSequenceKeypoint.new(1,Color3.fromRGB(212,112,255))
 })
 flg.Rotation=135
 local fillR=Instance.new("Frame")
 fillR.Name="FillR"
 fillR.Size=UDim2.new(0.5,0,0,30)
 fillR.Position=UDim2.new(0.5,0,0,0)
 fillR.BackgroundColor3=Color3.new(1,1,1)
 fillR.BackgroundTransparency=1
 fillR.BorderSizePixel=0
 fillR.ZIndex=1
 fillR.Parent=m
 local frc=Instance.new("UICorner",fillR)frc.CornerRadius=UDim.new(1,0)
 local frg=Instance.new("UIGradient",fillR)
 frg.Color=ColorSequence.new({
  ColorSequenceKeypoint.new(0,Color3.fromRGB(224,176,255)),
  ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,158,240)),
  ColorSequenceKeypoint.new(1,Color3.fromRGB(212,112,255))
 })
 frg.Rotation=135
 mouseEls={frame=m,stroke=ms,sgrad=msg,wheel=wheel,fillL=fillL,fillR=fillR}
 kbConn=U.InputBegan:Connect(function(i)
  if i.UserInputType==Enum.UserInputType.Keyboard then
   for nm,code in pairs(KB_CODES)do
    if i.KeyCode==code then pressed[nm]=true end
   end
  elseif i.UserInputType==Enum.UserInputType.MouseButton1 then
   mouseState.l=true
  elseif i.UserInputType==Enum.UserInputType.MouseButton2 then
   mouseState.r=true
  elseif i.UserInputType==Enum.UserInputType.MouseButton3 then
   mouseState.mid=true
  end
 end)
 kbConn2=U.InputEnded:Connect(function(i)
  if i.UserInputType==Enum.UserInputType.Keyboard then
   for nm,code in pairs(KB_CODES)do
    if i.KeyCode==code then pressed[nm]=false end
   end
  elseif i.UserInputType==Enum.UserInputType.MouseButton1 then
   mouseState.l=false
  elseif i.UserInputType==Enum.UserInputType.MouseButton2 then
   mouseState.r=false
  elseif i.UserInputType==Enum.UserInputType.MouseButton3 then
   mouseState.mid=false
  end
 end)
 local acc=0
 kbHB=R.Heartbeat:Connect(function(dt)
  acc=acc+dt
  if acc<0.04 then return end
  acc=0
  kbSpin=(kbSpin+0.12)%360
  if not kbGui or not kbGui.Parent then return end
  for nm,data in pairs(kbKeys)do
   if data.btn and data.btn.Parent then
    data.sgrad.Rotation=kbSpin
    if pressed[nm] then
     data.stroke.Transparency=0
     data.stroke.Thickness=2.8
     data.fill.BackgroundTransparency=0.08
     data.fgrad.Rotation=135
     data.label.TextColor3=Color3.new(1,1,1)
     if data.tgrad then data.tgrad:Destroy() data.tgrad=nil end
    else
     data.stroke.Transparency=0.05
     data.stroke.Thickness=2.4
     data.fill.BackgroundTransparency=1
     if not data.tgrad then
      local tg3=Instance.new("UIGradient",data.label)
      tg3.Color=ColorSequence.new({
       ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),
       ColorSequenceKeypoint.new(0.5,Color3.fromRGB(240,200,255)),
       ColorSequenceKeypoint.new(1,Color3.fromRGB(255,255,255))
      })
      tg3.Rotation=135
      data.tgrad=tg3
     end
    end
   end
  end
  if mouseEls then
   mouseEls.sgrad.Rotation=kbSpin
   if mouseState.l then
    mouseEls.fillL.BackgroundTransparency=0.1
    mouseEls.stroke.Transparency=0
    mouseEls.stroke.Thickness=2.8
   else
    mouseEls.fillL.BackgroundTransparency=1
   end
   if mouseState.r then
    mouseEls.fillR.BackgroundTransparency=0.1
    mouseEls.stroke.Transparency=0
    mouseEls.stroke.Thickness=2.8
   else
    mouseEls.fillR.BackgroundTransparency=1
   end
   if not mouseState.l and not mouseState.r then
    mouseEls.stroke.Transparency=0.05
    mouseEls.stroke.Thickness=2.4
   end
   if mouseState.mid then
    mouseEls.wheel.BackgroundTransparency=0
    mouseEls.wheel.BackgroundColor3=Color3.new(1,1,1)
   else
    mouseEls.wheel.BackgroundTransparency=0.55
    mouseEls.wheel.BackgroundColor3=Color3.fromRGB(200,160,255)
   end
  end
 end)
end
local function kbDestroy()
 if kbConn then pcall(function() kbConn:Disconnect() end) kbConn=nil end
 if kbConn2 then pcall(function() kbConn2:Disconnect() end) kbConn2=nil end
 if kbHB then pcall(function() kbHB:Disconnect() end) kbHB=nil end
 if kbGui then pcall(function() kbGui:Destroy() end) kbGui=nil end
 kbKeys={}
 pressed={}
 mouseState={l=false,r=false,mid=false}
 mouseEls=nil
end
local function dotsBuild()
 if dotPool and #dotPool>0 then return end
 dotPool={}
 if not gu then return end
 local cont=Instance.new("Frame")
 cont.Name="ZIX_Dots"
 cont.Size=UDim2.fromScale(1,1)
 cont.Position=UDim2.fromScale(0,0)
 cont.BackgroundTransparency=1
 cont.BorderSizePixel=0
 cont.ZIndex=2
 cont.Visible=false
 cont.Parent=gu
 dotContainer=cont
 local cam=W.CurrentCamera
 local W_,H_=cam and cam.ViewportSize.X or 1280, cam and cam.ViewportSize.Y or 720
 if W_<=0 then W_=1280 end
 if H_<=0 then H_=720 end
 local cols=math.min(28,math.max(10,math.floor(W_/DOT_SPACING_X)+1))
 local rows=math.min(28,math.max(8,math.floor(H_/DOT_SPACING_Y)+1))
 while cols*rows>DOT_MAX do
  cols=math.max(8,math.floor(cols*0.9))
  rows=math.max(6,math.floor(rows*0.9))
 end
 local sx=W_/math.max(1,(cols-1))
 local sy=H_/math.max(1,(rows-1))
 local idx=0
 for r=0,rows-1 do
  for c=0,cols-1 do
   idx=idx+1
   local px=c*sx+(r*DOT_DIAG)%sx
   local py=r*sy
   local el=Instance.new("Frame")
   el.Name="D_"..idx
   el.Size=UDim2.new(0,DOT_SIZE,0,DOT_SIZE)
   el.AnchorPoint=Vector2.new(0.5,0.5)
   el.Position=UDim2.new(0,px,0,py)
   el.BackgroundColor3=Color3.fromRGB(230,180,255)
   el.BackgroundTransparency=0.7
   el.BorderSizePixel=0
   el.ZIndex=3
   el.Parent=cont
   local cc=Instance.new("UICorner",el)cc.CornerRadius=UDim.new(1,0)
   dotPool[#dotPool+1]={
    el=el,
    nx=px/W_,
    ny=py/H_,
    seed=math.random()*math.pi*2,
    noise=0.02+math.random()*0.10,
   }
  end
 end
 dotHalo=Instance.new("Frame")
 dotHalo.Name="Halo"
 dotHalo.AnchorPoint=Vector2.new(0.5,0.5)
 dotHalo.Size=UDim2.new(0,90,0,90)
 dotHalo.BackgroundTransparency=1
 dotHalo.ZIndex=4
 dotHalo.Parent=cont
 local hc=Instance.new("UICorner",dotHalo)hc.CornerRadius=UDim.new(1,0)
 local hs=Instance.new("UIStroke",dotHalo)
 hs.Color=Color3.fromRGB(220,140,255)
 hs.Thickness=1
 hs.Transparency=0.75
 dotMouse.visible=true
 local acc=0
 dotHB=R.Heartbeat:Connect(function(dt)
  acc=acc+dt
  if acc<0.05 then return end
  acc=0
  if not dotContainer or not dotContainer.Parent then return end
  if not dotContainer.Visible then return end
  local t=os.clock()
  local cam2=W.CurrentCamera
  local W2,H2=cam2 and cam2.ViewportSize.X or 1280, cam2 and cam2.ViewportSize.Y or 720
  local asp=W2/H2
  local waveR=-1
  if dotWave and dotWave.active then
   dotWave.r=dotWave.r+0.05*1.8
   waveR=dotWave.r
   if dotWave.r>1.9 then dotWave.active=false dotWave=nil waveR=-1 end
  end
  for _,d in ipairs(dotPool)do
   local dxM=d.nx-dotMouse.x
   local dyM=(d.ny-dotMouse.y)/asp
   local dm=math.sqrt(dxM*dxM+dyM*dyM)
   local mR=0.14+0.03*math.sin(t*2)
   local mf=0
   if dm<mR then mf=1-dm/mR end
   local wf=0
   if waveR>=0 then
    local dxW=d.nx-dotWave.x
    local dyW=(d.ny-dotWave.y)/asp
    local dw=math.sqrt(dxW*dxW+dyW*dyW)
    local nr=waveR+math.sin(t*6+d.seed)*d.noise
    local band=0.22
    local diff=math.abs(dw-nr)
    if diff<band then
     wf=1-diff/band
     if wf<0 then wf=0 end
    end
   end
   local int=math.max(mf,wf)
   d.el.BackgroundTransparency=0.7-int*0.65
   local bs=DOT_SIZE*(1+int*0.35)
   d.el.Size=UDim2.new(0,bs,0,bs)
   d.el.BackgroundColor3=Color3.fromRGB(230+int*25,180+int*60,255)
  end
  if dotHalo and dotHalo.Parent then
   local hs=90+30*(0.5+0.5*math.sin(t*2))
   dotHalo.Size=UDim2.new(0,hs,0,hs)
   dotHalo.Position=UDim2.new(0,dotMouse.x*W2,0,dotMouse.y*H2)
  end
 end)
end
local function dotsDestroy()
 if dotHB then pcall(function() dotHB:Disconnect() end) dotHB=nil end
 if dotContainer then pcall(function() dotContainer:Destroy() end) dotContainer=nil end
 dotPool={}
 dotWave=nil
 dotHalo=nil
end
local function bd()
 if rebuildLock then return end
 rebuildLock=true
 if gu and gu.Parent then pcall(function()gu:Destroy()end)end
 if dotHB then pcall(function() dotHB:Disconnect() end) dotHB=nil end
 if kbConn then pcall(function() kbConn:Disconnect() end) kbConn=nil end
 if kbConn2 then pcall(function() kbConn2:Disconnect() end) kbConn2=nil end
 if kbHB then pcall(function() kbHB:Disconnect() end) kbHB=nil end
 kbKeys={}
 pressed={}
 mouseState={l=false,r=false,mid=false}
 mouseEls=nil
 dotPool={}
 dotWave=nil
 dotHalo=nil
 dotContainer=nil
 local oldDots=pg:FindFirstChild("ZIX_Dots")
 if oldDots then pcall(function() oldDots:Destroy() end) end
 local oldKeys=pg:FindFirstChild("ZIX_Keys")
 if oldKeys then pcall(function() oldKeys:Destroy() end) end
 kbGui=nil
 eN={}wN={}wG={}cE={}bg={}bT=0 tE=0 tW=0
 if aC then aC:Disconnect()aC=nil end
 local s=Instance.new("ScreenGui")
 s.Name="ZIX_Main"
 s.ResetOnSpawn=false
 s.IgnoreGuiInset=true
 s.DisplayOrder=1000000
 s.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
 s.Enabled=true
 s.Parent=pg
 gu=s
 local backdrop=Instance.new("Frame")
 backdrop.Name="Backdrop"
 backdrop.Size=UDim2.fromScale(1,1)
 backdrop.Position=UDim2.fromScale(0,0)
 backdrop.BackgroundColor3=Color3.new(1,1,1)
 backdrop.BackgroundTransparency=1
 backdrop.BorderSizePixel=0
 backdrop.ZIndex=1
 backdrop.Visible=false
 backdrop.Parent=s
 local bdg=Instance.new("UIGradient",backdrop)
 bdg.Color=WQ
 bdg.Rotation=135
 wG[#wG+1]={g=bdg,panel=false,fixed=true}
 dotsBuild()
 kbBuild()
 local zBtn=Instance.new("TextButton")
 zBtn.Name="ZButton"
 zBtn.AnchorPoint=Vector2.new(0,0.5)
 zBtn.Position=UDim2.new(0,14,0.5,0)
 zBtn.Size=UDim2.new(0,42,0,42)
 zBtn.BackgroundColor3=Color3.fromRGB(8,8,25)
 zBtn.BorderSizePixel=0
 zBtn.Text="Z"
 zBtn.TextColor3=Color3.fromRGB(220,230,255)
 zBtn.Font=Enum.Font.GothamBlack
 zBtn.TextSize=20
 zBtn.AutoButtonColor=false
 zBtn.Selectable=false
 zBtn.ZIndex=20
 zBtn.Parent=s
 local zc=Instance.new("UICorner",zBtn)zc.CornerRadius=UDim.new(0,10)
 local zs=Instance.new("UIStroke",zBtn)
 zs.Color=Color3.fromRGB(150,110,255)
 zs.Thickness=2
 zs.Transparency=0.4
 local zsg=Instance.new("UIGradient",zs)
 zsg.Color=WQ
 zsg.Rotation=0
 wG[#wG+1]={g=zsg,panel=false}
 local pn=Instance.new("Frame")
 pn.Name="MainFrame"
 pn.AnchorPoint=Vector2.new(0.5,0.5)
 pn.Size=PS pn.Position=pP pn.BackgroundColor3=Color3.fromRGB(8,8,25)pn.BorderSizePixel=0
 pn.Visible=false pn.Active=true pn.ClipsDescendants=true pn.ZIndex=10
 pn.Parent=s
 local pC=Instance.new("UICorner",pn)pC.CornerRadius=PC
 local pw=wB(pn,PC,true)pw.Name="__wave"
 local pS=Instance.new("UIStroke",pn)pS.Color=Color3.fromRGB(150,110,255)pS.Thickness=2 pS.Transparency=0.03 aE(pS)
 local cv=Instance.new("Frame")
 cv.Size=UDim2.new(1,0,1,0)cv.BackgroundColor3=Color3.fromRGB(40,100,220)cv.BorderSizePixel=0 cv.ZIndex=50 cv.Visible=false cv.Parent=pn
 local cc=Instance.new("UICorner",cv)cc.CornerRadius=PC
 local cg=Instance.new("UIGradient",cv)
 cg.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(180,120,255)),ColorSequenceKeypoint.new(0.3,Color3.fromRGB(50,110,230)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(40,100,220)),ColorSequenceKeypoint.new(0.7,Color3.fromRGB(50,110,230)),ColorSequenceKeypoint.new(1,Color3.fromRGB(180,120,255))})
 cg.Rotation=90
 local ti=Instance.new("TextLabel")
 ti.Size=UDim2.new(1,0,0,30)rB(ti)ti.BorderSizePixel=0 ti.Text="◆ ZIX V6 ◆"
 ti.TextColor3=Color3.fromRGB(225,225,255)ti.Font=Enum.Font.GothamBold ti.TextSize=12 ti.ZIndex=5 ti.ClipsDescendants=true ti.Parent=pn
 Instance.new("UICorner",ti).CornerRadius=UDim.new(0,12)
 local tig=Instance.new("UIGradient",ti)tig.Color=GB tig.Rotation=135
 local leftRail=Instance.new("ScrollingFrame")
 leftRail.Size=UDim2.new(0,46,1,-36)leftRail.Position=UDim2.new(0,8,0,34)leftRail.BackgroundTransparency=1 leftRail.BorderSizePixel=0 leftRail.ScrollBarThickness=0 leftRail.CanvasSize=UDim2.new(0,0,0,0)leftRail.AutomaticCanvasSize=Enum.AutomaticSize.Y leftRail.Parent=pn
 local railL=Instance.new("UIListLayout",leftRail)railL.Padding=UDim.new(0,6)railL.SortOrder=Enum.SortOrder.LayoutOrder
 local contentHost=Instance.new("Frame")
 contentHost.Size=UDim2.new(1,-62,1,-36)contentHost.Position=UDim2.new(0,56,0,34)contentHost.BackgroundTransparency=1 contentHost.ClipsDescendants=true contentHost.Parent=pn
 local function mT(o,x)
  local b=Instance.new("TextButton")
  b.Size=UDim2.new(1,0,0,28)rB(b)b.BorderSizePixel=0 b.Text=x b.TextColor3=Color3.fromRGB(215,225,255)b.Font=Enum.Font.GothamBold b.TextSize=10 b.LayoutOrder=o b.ZIndex=5 b.AutoButtonColor=false b.Selectable=false b.ClipsDescendants=true b.Parent=leftRail
  Instance.new("UICorner",b).CornerRadius=UDim.new(0,7)
  local q=Instance.new("UIStroke",b)q.Color=Color3.fromRGB(150,110,255)q.Thickness=1.2 q.Transparency=0.18 aW2(q,wN)aG(b)
  return b
 end
 local bC=mT(1,"CAM")local bV=mT(2,"VIS")local bS=mT(3,"SURV")local bM=mT(4,"MISC")
 local function mTC()
  local f=Instance.new("ScrollingFrame")
  f.Size=UDim2.new(1,0,1,0)f.BackgroundTransparency=1 f.BorderSizePixel=0 f.ZIndex=5 f.CanvasSize=UDim2.new(0,0,0,0)f.AutomaticCanvasSize=Enum.AutomaticSize.Y f.ScrollBarThickness=2 f.ScrollBarImageColor3=Color3.fromRGB(90,160,255)f.Visible=false f.Parent=contentHost
  local l=Instance.new("UIListLayout",f)l.Padding=UDim.new(0,6)l.SortOrder=Enum.SortOrder.LayoutOrder
  local p=Instance.new("UIPadding",f)p.PaddingTop=UDim.new(0,3)p.PaddingBottom=UDim.new(0,3)p.PaddingLeft=UDim.new(0,3)p.PaddingRight=UDim.new(0,5)
  return f
 end
 local tC,tV,tS,tM=mTC(),mTC(),mTC(),mTC()
 tC.Visible=true
 local function sT(w)tC.Visible=w=="c"tV.Visible=w=="v"tS.Visible=w=="s"tM.Visible=w=="m"end
 sT("c")oT(bC,function()sT("c")end)oT(bV,function()sT("v")end)oT(bS,function()sT("s")end)oT(bM,function()sT("m")end)
-- ZIX V6 Part 8/9
 db=mB(tC,dO and "STIFFNESS: ON"or"STIFFNESS: OFF",1)db.BackgroundTransparency=dO and 0.3 or 0.85
 local strBtn=mB(tC,stretchOn and "STRETCH: ON"or"STRETCH: OFF",2)strBtn.BackgroundTransparency=stretchOn and 0.3 or 0.85
 mM(tC,3,"WIDTH",function()return string.format("%.2f",stretchVal)end,function()stretchVal=math.clamp(stretchVal-0.05,0.30,1.00)end,function()stretchVal=math.clamp(stretchVal+0.05,0.30,1.00)end)
 mM(tC,4,"SENS",function()return sL end,function()sL=math.clamp(sL-1,1,10)end,function()sL=math.clamp(sL+1,1,10)end)
 mM(tC,5,"DIST",function()return dL end,function()dL=math.clamp(dL-1,1,10)end,function()dL=math.clamp(dL+1,1,10)end)
 mM(tC,6,"FOV",function()return fL end,function()fL=math.clamp(fL-1,1,10)tF=60+fL*5 end,function()fL=math.clamp(fL+1,1,10)tF=60+fL*5 end)
 fb=mB(tV,fBOn and "FULLBRIGHT: ON"or"FULLBRIGHT: OFF",1)fb.BackgroundTransparency=fBOn and 0.3 or 0.85
 rf=mB(tV,rFOn and "NO FOG: ON"or"NO FOG: OFF",2)rf.BackgroundTransparency=rFOn and 0.3 or 0.85
 v3ESP_btn=mB(tV,v3ESPOn and "ESP: ON"or"ESP: OFF",3)v3ESP_btn.BackgroundTransparency=v3ESPOn and 0.3 or 0.85
 local ambRow,ambName,ambArrow=mSB(tV,ambActive and "AMBIENT: ON"or"AMBIENT: OFF",4)
 ambName.BackgroundTransparency=ambActive and 0.3 or 0.85
 local ambSub=Instance.new("Frame")
 ambSub.Size=UDim2.new(1,0,0,170)ambSub.BackgroundTransparency=1 ambSub.LayoutOrder=5 ambSub.ZIndex=5 ambSub.Visible=false ambSub.Parent=tV
 local ambL=Instance.new("UIListLayout",ambSub)ambL.Padding=UDim.new(0,5)ambL.SortOrder=Enum.SortOrder.LayoutOrder
 local ambBlue=mB(ambSub,"BLUE HOUR",1)ambBlue.TextSize=10 ambBlue.BackgroundTransparency=0.85
 local ambCrim=mB(ambSub,"CRIMSON HOUR",2)ambCrim.TextSize=10 ambCrim.BackgroundTransparency=0.85
 local ambSpace=mB(ambSub,"SPACE HOUR",3)ambSpace.TextSize=10 ambSpace.BackgroundTransparency=0.85
 local ambSnow=mB(ambSub,"SNOW HOUR",4)ambSnow.TextSize=10 ambSnow.BackgroundTransparency=0.85
 local ambRngRow=mM(ambSub,5,"RANGE",function()return tostring(ambRange)end,function()ambRange=math.clamp(ambRange-100,100,4000)end,function()ambRange=math.clamp(ambRange+100,100,4000)end)
 local ambOpRow=mM(ambSub,6,"OPACITY",function()return string.format("%.2f",ambOpacity)end,function()ambOpacity=math.clamp(ambOpacity-0.05,0.05,1.00)end,function()ambOpacity=math.clamp(ambOpacity+0.05,0.05,1.00)end)
 v3Kor_btn=mB(tS,v3KorbloxOn and "KORBLOX: ON"or"KORBLOX: OFF",1)v3Kor_btn.BackgroundTransparency=v3KorbloxOn and 0.3 or 0.85
 local function toggleStretch()
  stretchOn=not stretchOn
  strBtn.Text="STRETCH: "..(stretchOn and"ON"or"OFF")
  strBtn.BackgroundTransparency=stretchOn and 0.3 or 0.85
  if stretchOn then startStretch()else stopStretch()end
 end
 local function toggleESP()
  v3ESPOn=not v3ESPOn
  v3ESP_btn.Text="ESP: "..(v3ESPOn and"ON"or"OFF")
  v3ESP_btn.BackgroundTransparency=v3ESPOn and 0.3 or 0.85
  if v3ESPOn then v3StartESP()else v3StopESP()end
 end
 local function toggleKorblox()
  v3KorbloxOn=not v3KorbloxOn
  v3Kor_btn.Text="KORBLOX: "..(v3KorbloxOn and"ON"or"OFF")
  v3Kor_btn.BackgroundTransparency=v3KorbloxOn and 0.3 or 0.85
  if v3KorbloxOn then v3StartKorblox()else v3StopKorblox()end
 end
 local function toggleAmbient()
  ambActive=not ambActive
  ambName.Text="AMBIENT: "..(ambActive and"ON"or"OFF")
  ambName.BackgroundTransparency=ambActive and 0.3 or 0.85
  if ambActive then startAmbient()else stopAmbient()end
 end
 local function toggleStiff()
  dO=not dO
  if dO then
   db.Text="STIFFNESS: ON"
   db.BackgroundColor3=BB
   db.BackgroundTransparency=0.3
   task.spawn(gD)
  else
   db.Text="STIFFNESS: OFF"
   db.BackgroundColor3=BB
   db.BackgroundTransparency=0.85
   task.spawn(sD)
  end
 end
 local function toggleFullbright()
  fBOn=not fBOn
  if fBOn then
   fBOrig={Brightness=L.Brightness,ClockTime=L.ClockTime,Ambient=L.Ambient,OutdoorAmbient=L.OutdoorAmbient,GlobalShadows=L.GlobalShadows}
   fb.Text="FULLBRIGHT: ON"
  else
   if fBOrig.Brightness~=nil then
    L.Brightness=fBOrig.Brightness L.ClockTime=fBOrig.ClockTime
    L.Ambient=fBOrig.Ambient L.OutdoorAmbient=fBOrig.OutdoorAmbient
    L.GlobalShadows=fBOrig.GlobalShadows
   end
   fb.Text="FULLBRIGHT: OFF"
  end
  fb.BackgroundColor3=BB
  fb.BackgroundTransparency=fBOn and 0.3 or 0.85
 end
 local function toggleNoFog()
  rFOn=not rFOn
  if rFOn then
   rFOrig={FogEnd=L.FogEnd,FogStart=L.FogStart,FogColor=L.FogColor}
   rf.Text="NO FOG: ON"
  else
   if rFOrig.FogEnd~=nil then
    L.FogEnd=rFOrig.FogEnd L.FogStart=rFOrig.FogStart L.FogColor=rFOrig.FogColor
   end
   rf.Text="NO FOG: OFF"
  end
  rf.BackgroundColor3=BB
  rf.BackgroundTransparency=rFOn and 0.3 or 0.85
                    end
  -- ZIX V6 Part 9/9
 oT(strBtn,toggleStretch)
 oT(v3ESP_btn,toggleESP)
 oT(v3Kor_btn,toggleKorblox)
 oT(ambName,toggleAmbient)
 oT(ambArrow,function() ambSub.Visible=not ambSub.Visible ambArrow.Text=ambSub.Visible and "v"or">" end)
 oT(ambBlue,function() ambPreset="blue" ambBlue.BackgroundTransparency=0.3 ambCrim.BackgroundTransparency=0.85 ambSpace.BackgroundTransparency=0.85 ambSnow.BackgroundTransparency=0.85 if ambActive then applyAmbient()end end)
 oT(ambCrim,function() ambPreset="crimson" ambCrim.BackgroundTransparency=0.3 ambBlue.BackgroundTransparency=0.85 ambSpace.BackgroundTransparency=0.85 ambSnow.BackgroundTransparency=0.85 if ambActive then applyAmbient()end end)
 oT(ambSpace,function() ambPreset="space" ambSpace.BackgroundTransparency=0.3 ambBlue.BackgroundTransparency=0.85 ambCrim.BackgroundTransparency=0.85 ambSnow.BackgroundTransparency=0.85 if ambActive then applyAmbient()end end)
 oT(ambSnow,function() ambPreset="snow" ambSnow.BackgroundTransparency=0.3 ambBlue.BackgroundTransparency=0.85 ambCrim.BackgroundTransparency=0.85 ambSpace.BackgroundTransparency=0.85 if ambActive then applyAmbient()end end)
 ambBlue.BackgroundTransparency=0.3
 oT(db,toggleStiff)
 oT(fb,toggleFullbright)
 oT(rf,toggleNoFog)
 if not dotInputConn then
  dotInputConn=U.InputChanged:Connect(function(i)
   if not dotContainer then return end
   if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then
    local v=cm and cm.ViewportSize
    if v then
     dotMouse.x=i.Position.X/v.X
     dotMouse.y=i.Position.Y/v.Y
     dotMouse.visible=true
    end
   end
  end)
  U.InputBegan:Connect(function(i)
   if not dotContainer then return end
   if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
    dotMouse.down=true
    local v=cm and cm.ViewportSize
    if v then
     dotMouse.x=i.Position.X/v.X
     dotMouse.y=i.Position.Y/v.Y
     dotMouse.visible=true
     dotWave={x=dotMouse.x,y=dotMouse.y,r=0,active=true}
    end
   end
  end)
  U.InputEnded:Connect(function(i)
   if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
    dotMouse.down=false
   end
  end)
 end
 local function toC()
  if iA then return end iA=true
  local bl=getBlur()
  T:Create(bl,TweenInfo.new(0.3,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Size=0}):Play()
  T:Create(backdrop,TweenInfo.new(0.3,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{BackgroundTransparency=1}):Play()
  if dotContainer then
   for _,d in ipairs(dotPool)do
    T:Create(d.el,TweenInfo.new(0.25,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{BackgroundTransparency=1}):Play()
   end
   if dotHalo then
    local hs=dotHalo:FindFirstChildOfClass("UIStroke")
    if hs then T:Create(hs,TweenInfo.new(0.25,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Transparency=1}):Play() end
   end
  end
  local sc=pn:FindFirstChildOfClass("UIScale")
  if not sc then sc=Instance.new("UIScale")sc.Parent=pn end
  sc.Scale=1
  T:Create(sc,TweenInfo.new(0.28,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Scale=0.82}):Play()
  T:Create(pn,TweenInfo.new(0.28,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{BackgroundTransparency=1}):Play()
  task.wait(0.3)
  pn.Visible=false
  if dotContainer then dotContainer.Visible=false end
  backdrop.Visible=false
  sc.Scale=1
  pn.Size=PS
  pn.BackgroundTransparency=0
  cv.Visible=false
  iA=false
 end
 local function toP()
  if iA then return end iA=true
  pn.Visible=true
  pn.AnchorPoint=Vector2.new(0.5,0.5)
  pn.Position=pP
  pn.Size=PS
  pn.BackgroundTransparency=0
  cv.Visible=false
  backdrop.Visible=true
  backdrop.BackgroundTransparency=1
  if dotContainer then dotContainer.Visible=true end
  local sc=pn:FindFirstChildOfClass("UIScale")
  if not sc then sc=Instance.new("UIScale")sc.Parent=pn end
  sc.Scale=0.75
  local bl=getBlur()
  T:Create(bl,TweenInfo.new(0.35,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Size=14}):Play()
  T:Create(backdrop,TweenInfo.new(0.35,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{BackgroundTransparency=0.7}):Play()
  for _,d in ipairs(dotPool)do
   d.el.BackgroundTransparency=1
   T:Create(d.el,TweenInfo.new(0.35,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{BackgroundTransparency=0.7}):Play()
  end
  if dotHalo then
   local hs=dotHalo:FindFirstChildOfClass("UIStroke")
   if hs then hs.Transparency=1 T:Create(hs,TweenInfo.new(0.35,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Transparency=0.75}):Play() end
  end
  local inf=TweenInfo.new(0.45,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
  local a=T:Create(sc,inf,{Scale=1.04})
  a:Play()
  a.Completed:Connect(function()
   T:Create(sc,TweenInfo.new(0.12,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
   task.wait(0.14)
   iA=false
  end)
 end
 oT(zBtn,function()
  if iA then return end
  if pn.Visible then toC()else toP()end
 end)
 sA()
 rebuildLock=false
end
local function loadingScreen()
 if loadedOnce then return end
 loadedOnce=true
 local g=Instance.new("ScreenGui")
 g.Name="ZIX_Loading"
 g.IgnoreGuiInset=true
 g.ResetOnSpawn=false
 g.DisplayOrder=1000001
 g.Parent=pg
 local overlay=Instance.new("Frame")
 overlay.Size=UDim2.fromScale(1,1)
 overlay.BackgroundColor3=Color3.fromRGB(4,2,12)
 overlay.BackgroundTransparency=0.4
 overlay.BorderSizePixel=0
 overlay.ZIndex=1
 overlay.Parent=g
 local lb=Instance.new("BlurEffect")
 lb.Size=8
 lb.Parent=L
 local box=Instance.new("Frame")
 box.Name="LoadBox"
 box.AnchorPoint=Vector2.new(0.5,0.5)
 box.Position=UDim2.new(0.5,0,0.5,0)
 box.Size=UDim2.new(0,340,0,180)
 box.BackgroundColor3=Color3.fromRGB(8,8,25)
 box.BorderSizePixel=0
 box.ZIndex=5
 box.Parent=g
 local bc=Instance.new("UICorner",box)bc.CornerRadius=UDim.new(0,14)
 local bs=Instance.new("UIStroke",box)
 bs.Color=Color3.fromRGB(150,110,255)
 bs.Thickness=2
 bs.Transparency=0.05
 local bsg=Instance.new("UIGradient",bs)
 bsg.Color=WQ
 bsg.Rotation=0
 local bg2=Instance.new("UIGradient",box)
 bg2.Color=WQ
 bg2.Rotation=90
 bg2.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,.94),NumberSequenceKeypoint.new(.5,.82),NumberSequenceKeypoint.new(1,.94)})
 local title=Instance.new("TextLabel")
 title.Size=UDim2.new(1,0,0,34)
 title.Position=UDim2.new(0,0,0,14)
 title.BackgroundTransparency=1
 title.Text="Zixster Revolution"
 title.TextColor3=Color3.fromRGB(235,225,255)
 title.Font=Enum.Font.GothamBold
 title.TextSize=18
 title.ZIndex=6
 title.Parent=box
 local tgr=Instance.new("UIGradient",title)
 tgr.Color=ColorSequence.new({
  ColorSequenceKeypoint.new(0,Color3.fromRGB(220,140,255)),
  ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
  ColorSequenceKeypoint.new(1,Color3.fromRGB(180,80,255))
 })
 tgr.Rotation=135
 local sub=Instance.new("TextLabel")
 sub.Size=UDim2.new(1,0,0,16)
 sub.Position=UDim2.new(0,0,0,48)
 sub.BackgroundTransparency=1
 sub.Text="v6.0"
 sub.TextColor3=Color3.fromRGB(170,150,220)
 sub.Font=Enum.Font.GothamBold
 sub.TextSize=10
 sub.ZIndex=6
 sub.Parent=box
 local pct=Instance.new("TextLabel")
 pct.Size=UDim2.new(0,60,0,16)
 pct.Position=UDim2.new(1,-70,0,74)
 pct.BackgroundTransparency=1
 pct.Text="0%"
 pct.TextColor3=Color3.fromRGB(230,210,255)
 pct.Font=Enum.Font.GothamBold
 pct.TextSize=10
 pct.TextXAlignment=Enum.TextXAlignment.Right
 pct.ZIndex=6
 pct.Parent=box
 local barBg=Instance.new("Frame")
 barBg.Size=UDim2.new(1,-40,0,16)
 barBg.Position=UDim2.new(0,20,0,92)
 barBg.BackgroundColor3=Color3.fromRGB(20,14,40)
 barBg.BorderSizePixel=0
 barBg.ZIndex=6
 barBg.Parent=box
 local bbc=Instance.new("UICorner",barBg)bbc.CornerRadius=UDim.new(1,0)
 local bar=Instance.new("Frame")
 bar.Size=UDim2.new(0,0,1,0)
 bar.BackgroundColor3=Color3.new(1,1,1)
 bar.BorderSizePixel=0
 bar.ZIndex=7
 bar.Parent=barBg
 local brc=Instance.new("UICorner",bar)brc.CornerRadius=UDim.new(1,0)
 local brg=Instance.new("UIGradient",bar)
 brg.Color=ColorSequence.new({
  ColorSequenceKeypoint.new(0,Color3.fromRGB(160,80,255)),
  ColorSequenceKeypoint.new(0.5,Color3.fromRGB(220,140,255)),
  ColorSequenceKeypoint.new(1,Color3.fromRGB(255,158,240))
 })
 brg.Rotation=0
 local bst=Instance.new("UIStroke",bar)
 bst.Color=Color3.fromRGB(220,140,255)
 bst.Thickness=1.5
 bst.Transparency=0.4
 local tip=Instance.new("TextLabel")
 tip.Size=UDim2.new(1,-20,0,18)
 tip.Position=UDim2.new(0,10,0,118)
 tip.BackgroundTransparency=1
 tip.Text="tips: click Z to spawn the UI"
 tip.TextColor3=Color3.fromRGB(220,210,245)
 tip.Font=Enum.Font.Gotham
 tip.TextSize=11
 tip.ZIndex=6
 tip.Parent=box
 local dots={}
 for i=1,3 do
  local d=Instance.new("Frame")
  d.Size=UDim2.new(0,6,0,6)
  d.Position=UDim2.new(0.5,-14+(i-1)*12,0,146)
  d.BackgroundColor3=Color3.fromRGB(200,150,255)
  d.BackgroundTransparency=0.4
  d.BorderSizePixel=0
  d.ZIndex=6
  d.Parent=box
  local dc=Instance.new("UICorner",d)dc.CornerRadius=UDim.new(1,0)
  dots[i]=d
 end
 local t0=os.clock()
 local hb
 hb=R.Heartbeat:Connect(function()
  local el=os.clock()-t0
  local p=math.clamp(el/5,0,1)
  bar.Size=UDim2.new(p,0,1,0)
  pct.Text=string.format("%d%%",math.floor(p*100))
  bst.Transparency=0.3+0.3*math.sin(el*4)
  for i,d in ipairs(dots)do
   d.BackgroundTransparency=0.4+0.4*math.sin(el*4+i*0.8)
  end
 end)
 task.spawn(function()
  task.wait(5.2)
  if hb then hb:Disconnect() hb=nil end
  local fade=TweenInfo.new(0.5,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
  T:Create(overlay,fade,{BackgroundTransparency=1}):Play()
  T:Create(box,fade,{BackgroundTransparency=1}):Play()
  T:Create(title,fade,{TextTransparency=1}):Play()
  T:Create(sub,fade,{TextTransparency=1}):Play()
  T:Create(pct,fade,{TextTransparency=1}):Play()
  T:Create(tip,fade,{TextTransparency=1}):Play()
  T:Create(bs,fade,{Transparency=1}):Play()
  T:Create(barBg,fade,{BackgroundTransparency=1}):Play()
  T:Create(bst,fade,{Transparency=1}):Play()
  for _,d in ipairs(dots)do T:Create(d,fade,{BackgroundTransparency=1}):Play() end
  T:Create(lb,TweenInfo.new(0.4,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Size=0}):Play()
  task.wait(0.55)
  pcall(function() g:Destroy() end)
  if lb then pcall(function() lb:Destroy() end) end
 end)
end
local function en()if not gu or not gu.Parent or not gu.Enabled then bd()end end
bd()
tF=60+fL*5
R:BindToRenderStep("FV",Enum.RenderPriority.Camera.Value+2000,fvH)
loadingScreen()
task.spawn(function()while true do task.wait(0.6)en()end end)
pl.CharacterAdded:Connect(function(c)
 cC=c cH=c:WaitForChild("HumanoidRootPart",5)cU=c:FindFirstChildOfClass("Humanoid")
 en()
 if dO then task.wait(.1)gD()end
end)
pl.CharacterRemoving:Connect(function()
 cC=nil cH=nil cU=nil
 if dO then sD()end
end)                  
