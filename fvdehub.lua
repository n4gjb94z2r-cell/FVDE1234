-- FVDEHUB MINI (STUDIO)

local P=game.Players.LocalPlayer
local RS=game:GetService("RunService")
local UIS=game:GetService("UserInputService")

local function char() return P.Character or P.CharacterAdded:Wait() end

-- ==== KEY UI ====
local kg=Instance.new("ScreenGui",P.PlayerGui)
local kf=Instance.new("Frame",kg)
kf.Size=UDim2.fromScale(.4,.25)
kf.Position=UDim2.fromScale(.3,.35)
kf.BackgroundColor3=Color3.new(0,0,0)

local kb=Instance.new("TextBox",kf)
kb.Size=UDim2.fromScale(.8,.4)
kb.Position=UDim2.fromScale(.1,.15)
kb.PlaceholderText="key"

local kbtn=Instance.new("TextButton",kf)
kbtn.Size=UDim2.fromScale(.8,.3)
kbtn.Position=UDim2.fromScale(.1,.6)
kbtn.Text="ENTER"

-- ==== MAIN UI ====
local gui=Instance.new("ScreenGui",P.PlayerGui)
gui.Enabled=false

local f=Instance.new("Frame",gui)
f.Size=UDim2.fromScale(.42,.48)
f.Position=UDim2.fromScale(.3,.28)
f.BackgroundColor3=Color3.fromRGB(10,10,10)
f.Active,f.Draggable=true,true

local t=Instance.new("TextLabel",f)
t.Size=UDim2.fromScale(1,.12)
t.Text="FVDEHUB"
t.TextScaled=true
t.BackgroundTransparency=1

task.spawn(function()
	while true do
		for h=0,1,.02 do
			t.TextColor3=Color3.fromHSV(h,1,1)
			task.wait()
		end
	end
end)

local function btn(txt,y)
	local b=Instance.new("TextButton",f)
	b.Size=UDim2.fromScale(.8,.1)
	b.Position=UDim2.fromScale(.1,y)
	b.Text=txt
	return b
end

local flyB=btn("FLY : OFF",.15)
local spd=Instance.new("TextBox",f)
spd.Size=UDim2.fromScale(.8,.1)
spd.Position=UDim2.fromScale(.1,.28)
spd.Text="60"

local upB=btn("UP",.4)
local dnB=btn("DOWN",.52)
local nocB=btn("NOCLIP : OFF",.64)
local jmpB=btn("INF JUMP : OFF",.76)

-- ==== LOGIC ====
local fly,noclip,inf=false,false,false
local up,down=false,false
local speed=60
local bv,bg

kbtn.MouseButton1Click:Connect(function()
	if kb.Text=="fvde" then
		kg:Destroy()
		gui.Enabled=true
	end
end)

flyB.MouseButton1Click:Connect(function()
	fly=not fly
	flyB.Text=fly and "FLY : ON" or "FLY : OFF"
	local hrp=char():WaitForChild("HumanoidRootPart")
	if fly then
		bg=Instance.new("BodyGyro",hrp)
		bg.MaxTorque=Vector3.new(9e9,9e9,9e9)
		bv=Instance.new("BodyVelocity",hrp)
		bv.MaxForce=Vector3.new(9e9,9e9,9e9)
	else
		if bg then bg:Destroy() end
		if bv then bv:Destroy() end
	end
end)

upB.MouseButton1Down:Connect(function() up=true end)
upB.MouseButton1Up:Connect(function() up=false end)
dnB.MouseButton1Down:Connect(function() down=true end)
dnB.MouseButton1Up:Connect(function() down=false end)

RS.RenderStepped:Connect(function()
	if fly and bv then
		local v=char().Humanoid.MoveDirection*speed
		if up then v+=Vector3.new(0,speed,0) end
		if down then v-=Vector3.new(0,speed,0) end
		bv.Velocity=v
	end
end)

nocB.MouseButton1Click:Connect(function()
	noclip=not noclip
	nocB.Text=noclip and "NOCLIP : ON" or "NOCLIP : OFF"
end)

RS.Stepped:Connect(function()
	if noclip then
		for _,v in pairs(char():GetDescendants()) do
			if v:IsA("BasePart") then v.CanCollide=false end
		end
	end
end)

jmpB.MouseButton1Click:Connect(function()
	inf=not inf
	jmpB.Text=inf and "INF JUMP : ON" or "INF JUMP : OFF"
end)

UIS.JumpRequest:Connect(function()
	if inf then
		char().Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end)

spd.FocusLost:Connect(function()
	local n=tonumber(spd.Text)
	if n then speed=math.clamp(n,20,300) end
end)
