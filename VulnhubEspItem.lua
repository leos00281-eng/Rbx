local _q9x = game:GetService("Players")
local _w4m = game:GetService("RunService")
local _e7k = game:GetService("UserInputService")
local _r2p = game:GetService("Workspace")
local _t8v = game:GetService("VirtualInputManager")

local _p0l = _q9x.LocalPlayer

local _k3n = Enum.KeyCode.RightShift
local _z1b = true
local _z2c = true
local _z3d = false
local _z4e = true
local _s5f = ""
local _n6g = 0.25
local _n7h = 500

local _f8j = {}

local _c1a = Color3.fromRGB(0, 255, 170)
local _c2b = Color3.fromRGB(255, 255, 255)
local _c3c = Color3.fromRGB(255, 255, 255)

local _d9m = {}
local _i1q = 1
local _s2w = ""
local _s3e = "Status: Idle"
local _vSavedCf = nil
local _fnA
local _fnB
local _fnGetAutoQ
local _fnSyncBtns

local function _fn1(_x1)
	if #_f8j == 0 then
		return true
	end
	local _x2 = string.lower(_x1)
	for _, _x3 in ipairs(_f8j) do
		if string.find(_x2, string.lower(_x3), 1, true) then
			return true
		end
	end
	return false
end

local function _fn2(_x1)
	local _x2 = _x1.Parent
	while _x2 and _x2 ~= _r2p do
		if _x2:IsA("Tool") or _x2:IsA("Model") then
			return _x2.Name
		end
		_x2 = _x2.Parent
	end
	return _x1.Parent and _x1.Parent.Name or _x1.Name
end

local function _fn3(_x1)
	local _x2 = _x1.Parent
	if not _x2 then
		return nil
	end
	if _x2:IsA("BasePart") then
		return _x2
	end
	if _x2:IsA("Model") then
		if _x2.PrimaryPart then
			return _x2.PrimaryPart
		end
		return _x2:FindFirstChildWhichIsA("BasePart", true)
	end
	return _x2:FindFirstChildWhichIsA("BasePart", true)
end

local function _fn4(_x1)
	return _x1:IsA("ProximityPrompt") or _x1:IsA("ClickDetector")
end

local function _fn5()
	local _x1 = _p0l.Character
	if not _x1 then
		return nil
	end
	return _x1:FindFirstChild("HumanoidRootPart")
end

local function _fnSavePos()
	local _hrp = _fn5()
	if _hrp then
		_vSavedCf = _hrp.CFrame
	end
end

local function _fn6(_x1)
	local _x2 = _fn5()
	if not _x2 or not _x1 or not _x1.Parent then
		return nil
	end
	return (_x1.Position - _x2.Position).Magnitude
end

local function _fn7(_x1)
	if not _x1 then
		return false
	end
	local _x2 = _fn5()
	if not _x2 then
		return false
	end
	_x2.AssemblyLinearVelocity = Vector3.zero
	_x2.AssemblyAngularVelocity = Vector3.zero
	_x2.CFrame = _x1
	return true
end

local function _fn8(_x1, _saveOrigin)
	if not _x1 or not _x1.Parent then
		return false
	end
	if _saveOrigin then
		_fnSavePos()
	end
	local _x2 = _x1:GetPivot() * CFrame.new(0, 3.5, 0)
	return _fn7(_x2)
end

local function _fnBackToSaved()
	if not _vSavedCf then
		if _fnB then
			_fnB("Status: No saved location")
		end
		return false
	end
	local _ok = _fn7(_vSavedCf)
	if _ok and _fnB then
		_fnB("Status: Returned to saved location")
	end
	return _ok
end

local function _fn9(_x1, _x2)
	if not _x1 or not _x1.Parent then
		return
	end

	if _x1:IsA("ProximityPrompt") then
		if not _x1.Enabled then
			return
		end

		if typeof(fireproximityprompt) == "function" then
			local _ok = pcall(fireproximityprompt, _x1)
			if _ok then
				task.wait(0.08)
				return
			end
		end

		local _dur = (_x1.HoldDuration or 0) + 0.12
		pcall(function()
			_x1:InputHoldBegin()
		end)
		if _t8v and _x1.KeyboardKeyCode then
			pcall(function()
				_t8v:SendKeyEvent(true, _x1.KeyboardKeyCode, false, game)
			end)
		end
		task.wait(_dur)
		if _t8v and _x1.KeyboardKeyCode then
			pcall(function()
				_t8v:SendKeyEvent(false, _x1.KeyboardKeyCode, false, game)
			end)
		end
		pcall(function()
			_x1:InputHoldEnd()
		end)
	elseif _x1:IsA("ClickDetector") then
		local _done = false
		if typeof(fireclickdetector) == "function" then
			local _ok = pcall(fireclickdetector, _x1, 0)
			_done = _ok
		end
		if not _done then
			pcall(function()
				_x1.MouseHoverEnter:Fire(_p0l)
				_x1.MouseClick:Fire(_p0l)
			end)
		end
	end
end

local function _fn10(_x1, _x2)
	if _z2c and _x2 then
		return string.format("%s [%d]", _x1._a1, math.floor(_x2))
	end
	return _x1._a1
end

local function _fn11(_x1)
	if not _x1._a2 or not _x1._a2.Parent then
		return
	end
	local _x2 = _fn6(_x1._a2)
	local _x3 = (not _x2) or (_x2 <= _n7h)
	local _x4 = _z1b and _x3

	if _x1._a5 then
		_x1._a5.Enabled = _x4
	end
	if _x1._a6 then
		_x1._a6.Enabled = _x4
		if _x4 and _x1._a7 then
			_x1._a7.Text = _fn10(_x1, _x2)
		end
	end
end

local function _fn12(_x1)
	local _x2 = _d9m[_x1]
	if not _x2 then
		return
	end
	if _x2._a5 then
		_x2._a5:Destroy()
	end
	if _x2._a6 then
		_x2._a6:Destroy()
	end
	_d9m[_x1] = nil
	if _fnA then
		_fnA()
	end
end

local function _fn13(_x1)
	if _d9m[_x1] then
		return
	end

	local _x2 = _fn3(_x1)
	if not _x2 then
		return
	end

	local _x3 = _fn2(_x1)
	if _x1:IsA("ProximityPrompt") and _x1.ObjectText ~= "" then
		_x3 = _x1.ObjectText
	elseif _x1:IsA("ProximityPrompt") and _x1.ActionText ~= "" and _x3 == "Part" then
		_x3 = _x1.ActionText
	end

	local _x4 = _x1:GetFullName()
	if not _fn1(_x3) and not _fn1(_x2.Name) and not _fn1(_x1.Name) and not _fn1(_x4) then
		return
	end

	local _x5 = Instance.new("Highlight")
	_x5.Name = "R_" .. tostring(_i1q)
	_x5.Adornee = _x2.Parent and _x2.Parent:IsA("Model") and _x2.Parent or _x2
	_x5.FillColor = _c1a
	_x5.OutlineColor = _c2b
	_x5.FillTransparency = 0.65
	_x5.OutlineTransparency = 0
	_x5.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	_x5.Enabled = _z1b
	local _x6 = pcall(function()
		_x5.Parent = game:GetService("CoreGui")
	end)
	if not _x6 or not _x5.Parent then
		_x5.Parent = _p0l:WaitForChild("PlayerGui")
	end

	local _x7 = Instance.new("BillboardGui")
	_x7.Name = "B_" .. tostring(_i1q)
	_x7.Adornee = _x2
	_x7.Size = UDim2.new(0, 150, 0, 30)
	_x7.StudsOffset = Vector3.new(0, 2.0, 0)
	_x7.AlwaysOnTop = true
	_x7.Enabled = _z1b
	_x7.Parent = _p0l:WaitForChild("PlayerGui")

	local _x8 = Instance.new("TextLabel")
	_x8.Size = UDim2.new(1, 0, 1, 0)
	_x8.BackgroundTransparency = 1
	_x8.TextColor3 = _c3c
	_x8.TextStrokeTransparency = 0.2
	_x8.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	_x8.Font = Enum.Font.GothamBold
	_x8.TextSize = 12
	_x8.Text = _x3
	_x8.Parent = _x7

	local _x9 = {
		_a0 = _x1,
		_a2 = _x2,
		_a1 = _x3,
		_a4 = _x1:IsA("ProximityPrompt") and "Prompt" or "Click",
		_a5 = _x5,
		_a6 = _x7,
		_a7 = _x8,
		_a8 = _i1q,
	}
	_i1q += 1
	_d9m[_x1] = _x9
	_fn11(_x9)

	if _fnA then
		_fnA()
	end
end

local function _fn14(_x1)
	_z1b = _x1
	for _, _x2 in pairs(_d9m) do
		_fn11(_x2)
	end
	if _fnSyncBtns then
		_fnSyncBtns()
	end
end

local function _fn15(_x1)
	_z2c = _x1
	for _, _x2 in pairs(_d9m) do
		_fn11(_x2)
	end
	if _fnSyncBtns then
		_fnSyncBtns()
	end
end

local function _fnDisableAllOnExit(_gui)
	_z3d = false
	_fn14(false)
	if _fnB then
		_fnB("Status: Idle")
	end
	if _fnSyncBtns then
		_fnSyncBtns()
	end
	if _gui then
		_gui.Enabled = false
	end
end

local function _fn16(_x1, _overrideQ)
	local _rawQ = _overrideQ ~= nil and _overrideQ or (_fnGetAutoQ and _fnGetAutoQ() or _s5f)
	local _x2 = string.lower((_rawQ or ""):gsub("^%s+", ""):gsub("%s+$", ""))
	if _x2 == "" then
		return true
	end
	local _x3 = string.lower(_x1._a1 or "")
	local _x4 = string.lower(_x1._a2 and _x1._a2.Name or "")
	local _x5 = string.lower(_x1._a0 and _x1._a0.Name or "")
	local _x6 = (_x1._a0 and _x1._a0:IsA("ProximityPrompt")) and string.lower(_x1._a0.ActionText or "") or ""
	local _x7 = (_x1._a0 and _x1._a0:IsA("ProximityPrompt")) and string.lower(_x1._a0.ObjectText or "") or ""
	local _x8 = _x1._a0 and string.lower(_x1._a0:GetFullName()) or ""

	return string.find(_x3, _x2, 1, true) ~= nil
		or string.find(_x4, _x2, 1, true) ~= nil
		or string.find(_x5, _x2, 1, true) ~= nil
		or string.find(_x6, _x2, 1, true) ~= nil
		or string.find(_x7, _x2, 1, true) ~= nil
		or string.find(_x8, _x2, 1, true) ~= nil
end

local function _fn17(_x1)
	local _x2 = string.lower((_s2w or ""):gsub("^%s+", ""):gsub("%s+$", ""))
	if _x2 == "" then
		return true
	end
	local _x3 = string.lower(_x1._a1 or "")
	local _x4 = string.lower(_x1._a2 and _x1._a2.Name or "")
	local _x5 = _x1._a0 and string.lower(_x1._a0:GetFullName()) or ""
	return string.find(_x3, _x2, 1, true) ~= nil
		or string.find(_x4, _x2, 1, true) ~= nil
		or string.find(_x5, _x2, 1, true) ~= nil
end

local function _fn18()
	local _x1 = {}
	for _, _x2 in pairs(_d9m) do
		if _x2._a2 and _x2._a2.Parent and _x2._a0 and _x2._a0.Parent then
			table.insert(_x1, _x2)
		end
	end
	table.sort(_x1, function(_u, _v)
		return _u._a8 < _v._a8
	end)
	return _x1
end

local function _fn19()
	local _x1 = _p0l:WaitForChild("PlayerGui")
	local _x2 = _x1:FindFirstChild("VulnHub Esp Item")
	if _x2 then
		_x2:Destroy()
	end
	pcall(function()
		local _cg = game:GetService("CoreGui"):FindFirstChild("VulnHub Esp Item")
		if _cg then
			_cg:Destroy()
		end
	end)

	local _x3 = Instance.new("ScreenGui")
	_x3.Name = "VulnHub Esp Item"
	_x3.ResetOnSpawn = false
	_x3.DisplayOrder = 2147483647
	_x3.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	local _cgOk = pcall(function()
		_x3.Parent = game:GetService("CoreGui")
	end)
	if not _cgOk or not _x3.Parent then
		_x3.Parent = _x1
	end

	local _fullW, _fullH = 248, 292
	local _miniW, _miniH = 248, 30

	local _x4 = Instance.new("Frame")
	_x4.Name = "_F_M"
	_x4.AnchorPoint = Vector2.new(0, 0)
	_x4.Size = UDim2.new(0, _fullW, 0, _fullH)
	_x4.Position = UDim2.new(0.5, -(_fullW / 2), 0.5, -(_fullH / 2))
	_x4.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	_x4.BorderSizePixel = 0
	_x4.Active = true
	_x4.Draggable = true
	_x4.ZIndex = 100
	_x4.Parent = _x3

	local _x5 = Instance.new("UICorner")
	_x5.CornerRadius = UDim.new(0, 7)
	_x5.Parent = _x4

	local _x6 = Instance.new("UIStroke")
	_x6.Color = Color3.fromRGB(40, 40, 40)
	_x6.Thickness = 1
	_x6.Parent = _x4

	local _x7 = Instance.new("TextLabel")
	_x7.Size = UDim2.new(1, -56, 0, 22)
	_x7.Position = UDim2.new(0, 8, 0, 4)
	_x7.BackgroundTransparency = 1
	_x7.TextXAlignment = Enum.TextXAlignment.Left
	_x7.TextTruncate = Enum.TextTruncate.AtEnd
	_x7.Font = Enum.Font.GothamBold
	_x7.TextSize = 11
	_x7.TextColor3 = Color3.fromRGB(255, 255, 255)
	_x7.Text = "VulnHub Esp Item"
	_x7.ZIndex = 101
	_x7.Parent = _x4

	local _bodyGroup = Instance.new("Frame")
	_bodyGroup.Name = "_BODY"
	_bodyGroup.Size = UDim2.new(1, 0, 1, -26)
	_bodyGroup.Position = UDim2.new(0, 0, 0, 26)
	_bodyGroup.BackgroundTransparency = 1
	_bodyGroup.ZIndex = 100
	_bodyGroup.Parent = _x4

	local _minBtn = Instance.new("TextButton")
	_minBtn.Name = "_B_MIN"
	_minBtn.Size = UDim2.new(0, 20, 0, 20)
	_minBtn.Position = UDim2.new(1, -48, 0, 5)
	_minBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	_minBtn.BorderSizePixel = 0
	_minBtn.Font = Enum.Font.GothamBold
	_minBtn.TextSize = 11
	_minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	_minBtn.Text = "-"
	_minBtn.ZIndex = 102
	_minBtn.Parent = _x4

	local _minC = Instance.new("UICorner")
	_minC.CornerRadius = UDim.new(0, 5)
	_minC.Parent = _minBtn

	local _minimized = false
	_minBtn.MouseButton1Click:Connect(function()
		_minimized = not _minimized
		_bodyGroup.Visible = not _minimized
		_minBtn.Text = _minimized and "+" or "-"
		_x4.Size = _minimized and UDim2.new(0, _miniW, 0, _miniH) or UDim2.new(0, _fullW, 0, _fullH)
	end)

	local _x8 = Instance.new("TextButton")
	_x8.Name = "_B_X"
	_x8.Size = UDim2.new(0, 20, 0, 20)
	_x8.Position = UDim2.new(1, -26, 0, 5)
	_x8.BackgroundColor3 = Color3.fromRGB(165, 35, 42)
	_x8.BorderSizePixel = 0
	_x8.Font = Enum.Font.GothamBold
	_x8.TextSize = 11
	_x8.TextColor3 = Color3.fromRGB(255, 255, 255)
	_x8.Text = "X"
	_x8.ZIndex = 102
	_x8.Parent = _x4

	local _x9 = Instance.new("UICorner")
	_x9.CornerRadius = UDim.new(0, 5)
	_x9.Parent = _x8

	_x8.MouseButton1Click:Connect(function()
		_fnDisableAllOnExit(_x3)
	end)

	local _btnSyncList = {}

	local function _fnBtn(_t, _xs, _ys, _ws, _getSt, _cb)
		local _b = Instance.new("TextButton")
		_b.Size = UDim2.new(_ws, 0, 0, 22)
		_b.Position = UDim2.new(_xs, 0, 0, _ys)
		_b.BorderSizePixel = 0
		_b.Font = Enum.Font.GothamBold
		_b.TextSize = 10
		_b.TextColor3 = Color3.fromRGB(255, 255, 255)
		_b.ZIndex = 101
		_b.Parent = _bodyGroup

		local _c = Instance.new("UICorner")
		_c.CornerRadius = UDim.new(0, 5)
		_c.Parent = _b

		local function _paint()
			local _cur = _getSt()
			_b.Text = string.format("%s: %s", _t, _cur and "ON" or "OFF")
			_b.BackgroundColor3 = _cur and Color3.fromRGB(26, 130, 92) or Color3.fromRGB(32, 32, 32)
		end
		_paint()
		table.insert(_btnSyncList, _paint)

		_b.MouseButton1Click:Connect(function()
			local _next = not _getSt()
			_cb(_next)
			_paint()
		end)

		return _b
	end

	_fnSyncBtns = function()
		for _, _fn in ipairs(_btnSyncList) do
			pcall(_fn)
		end
	end

	_fnBtn("ESP", 0.03, 2, 0.46, function() return _z1b end, function(_v)
		_fn14(_v)
	end)

	_fnBtn("Dist", 0.51, 2, 0.46, function() return _z2c end, function(_v)
		_fn15(_v)
	end)

	_fnBtn("Return", 0.03, 27, 0.46, function() return _z4e end, function(_v)
		_z4e = _v
	end)

	local _backBtn = Instance.new("TextButton")
	_backBtn.Size = UDim2.new(0.46, 0, 0, 22)
	_backBtn.Position = UDim2.new(0.51, 0, 0, 27)
	_backBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
	_backBtn.BorderSizePixel = 0
	_backBtn.Font = Enum.Font.GothamBold
	_backBtn.TextSize = 10
	_backBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	_backBtn.Text = "Back Loc"
	_backBtn.ZIndex = 101
	_backBtn.Parent = _bodyGroup

	local _backC = Instance.new("UICorner")
	_backC.CornerRadius = UDim.new(0, 5)
	_backC.Parent = _backBtn

	_backBtn.MouseButton1Click:Connect(function()
		_fnBackToSaved()
	end)

	local _tb1 = Instance.new("TextBox")
	_tb1.Size = UDim2.new(0.94, 0, 0, 21)
	_tb1.Position = UDim2.new(0.03, 0, 0, 52)
	_tb1.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
	_tb1.TextColor3 = Color3.fromRGB(255, 255, 255)
	_tb1.PlaceholderText = "Auto target name (blank = all)"
	_tb1.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
	_tb1.Text = _s5f
	_tb1.ClearTextOnFocus = false
	_tb1.Font = Enum.Font.Gotham
	_tb1.TextSize = 10
	_tb1.ZIndex = 101
	_tb1.Parent = _bodyGroup

	local _c1 = Instance.new("UICorner")
	_c1.CornerRadius = UDim.new(0, 5)
	_c1.Parent = _tb1

	_fnGetAutoQ = function()
		_s5f = _tb1.Text
		return _s5f
	end

	_tb1:GetPropertyChangedSignal("Text"):Connect(function()
		_s5f = _tb1.Text
	end)

	_tb1.FocusLost:Connect(function()
		_s5f = _tb1.Text
	end)

	_fnBtn("Auto TP", 0.03, 76, 0.94, function() return _z3d end, function(_v)
		_s5f = _tb1.Text
		_z3d = _v
		if _v then
			_fnSavePos()
		elseif _fnB then
			_fnB("Status: Idle")
		end
	end)

	local _stLbl = Instance.new("TextLabel")
	_stLbl.Size = UDim2.new(0.94, 0, 0, 14)
	_stLbl.Position = UDim2.new(0.03, 0, 0, 100)
	_stLbl.BackgroundTransparency = 1
	_stLbl.TextXAlignment = Enum.TextXAlignment.Left
	_stLbl.TextTruncate = Enum.TextTruncate.AtEnd
	_stLbl.Font = Enum.Font.GothamMedium
	_stLbl.TextSize = 10
	_stLbl.TextColor3 = Color3.fromRGB(210, 210, 210)
	_stLbl.Text = _s3e
	_stLbl.ZIndex = 101
	_stLbl.Parent = _bodyGroup

	_fnB = function(_msg)
		_s3e = _msg
		_stLbl.Text = _msg
	end

	local _tb2 = Instance.new("TextBox")
	_tb2.Size = UDim2.new(0.94, 0, 0, 20)
	_tb2.Position = UDim2.new(0.03, 0, 0, 116)
	_tb2.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
	_tb2.TextColor3 = Color3.fromRGB(255, 255, 255)
	_tb2.PlaceholderText = "Filter ESP list..."
	_tb2.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
	_tb2.Text = ""
	_tb2.ClearTextOnFocus = false
	_tb2.Font = Enum.Font.Gotham
	_tb2.TextSize = 10
	_tb2.ZIndex = 101
	_tb2.Parent = _bodyGroup

	local _c2 = Instance.new("UICorner")
	_c2.CornerRadius = UDim.new(0, 5)
	_c2.Parent = _tb2

	_tb2:GetPropertyChangedSignal("Text"):Connect(function()
		_s2w = _tb2.Text
		if _fnA then
			_fnA()
		end
	end)

	local _lstHdr = Instance.new("TextLabel")
	_lstHdr.Size = UDim2.new(0.94, 0, 0, 14)
	_lstHdr.Position = UDim2.new(0.03, 0, 0, 138)
	_lstHdr.BackgroundTransparency = 1
	_lstHdr.TextXAlignment = Enum.TextXAlignment.Left
	_lstHdr.Font = Enum.Font.GothamBold
	_lstHdr.TextSize = 10
	_lstHdr.TextColor3 = Color3.fromRGB(220, 220, 220)
	_lstHdr.Text = "ESP List (0)"
	_lstHdr.ZIndex = 101
	_lstHdr.Parent = _bodyGroup

	local _sc = Instance.new("ScrollingFrame")
	_sc.Name = "_S_L"
	_sc.Size = UDim2.new(0.94, 0, 0, 106)
	_sc.Position = UDim2.new(0.03, 0, 0, 153)
	_sc.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
	_sc.BorderSizePixel = 0
	_sc.ScrollBarThickness = 4
	_sc.CanvasSize = UDim2.new(0, 0, 0, 0)
	_sc.ZIndex = 101
	_sc.Parent = _bodyGroup

	local _c3 = Instance.new("UICorner")
	_c3.CornerRadius = UDim.new(0, 5)
	_c3.Parent = _sc

	local _ll = Instance.new("UIListLayout")
	_ll.Padding = UDim.new(0, 3)
	_ll.SortOrder = Enum.SortOrder.LayoutOrder
	_ll.Parent = _sc

	local _pd = Instance.new("UIPadding")
	_pd.PaddingTop = UDim.new(0, 3)
	_pd.PaddingBottom = UDim.new(0, 3)
	_pd.PaddingLeft = UDim.new(0, 3)
	_pd.PaddingRight = UDim.new(0, 3)
	_pd.Parent = _sc

	local _upds = {}

	_fnA = function()
		table.clear(_upds)
		for _, _ch in ipairs(_sc:GetChildren()) do
			if _ch:IsA("Frame") then
				_ch:Destroy()
			end
		end

		local _all = _fn18()
		local _flt = {}
		for _, _it in ipairs(_all) do
			if _fn17(_it) then
				table.insert(_flt, _it)
			end
		end

		_lstHdr.Text = string.format("ESP List (%d/%d)", #_flt, #_all)

		for _idx, _ent in ipairs(_flt) do
			local _rw = Instance.new("Frame")
			_rw.Size = UDim2.new(1, -6, 0, 24)
			_rw.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
			_rw.BorderSizePixel = 0
			_rw.LayoutOrder = _idx
			_rw.ZIndex = 102
			_rw.Parent = _sc

			local _rc = Instance.new("UICorner")
			_rc.CornerRadius = UDim.new(0, 4)
			_rc.Parent = _rw

			local _ib = Instance.new("TextButton")
			_ib.Size = UDim2.new(1, -42, 1, 0)
			_ib.Position = UDim2.new(0, 5, 0, 0)
			_ib.BackgroundTransparency = 1
			_ib.TextXAlignment = Enum.TextXAlignment.Left
			_ib.Font = Enum.Font.Gotham
			_ib.TextSize = 10
			_ib.TextColor3 = Color3.fromRGB(255, 255, 255)
			_ib.TextTruncate = Enum.TextTruncate.AtEnd
			_ib.ZIndex = 103
			_ib.Parent = _rw

			local function _rl()
				local _d = _fn6(_ent._a2)
				local _ds = _d and string.format("%dm", math.floor(_d)) or "?"
				_ib.Text = string.format("%d.%s [%s]", _idx, _ent._a1, _ds)
			end
			_rl()
			table.insert(_upds, _rl)

			local _tb = Instance.new("TextButton")
			_tb.Size = UDim2.new(0, 32, 0, 18)
			_tb.Position = UDim2.new(1, -36, 0.5, -9)
			_tb.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
			_tb.BorderSizePixel = 0
			_tb.Font = Enum.Font.GothamBold
			_tb.TextSize = 10
			_tb.TextColor3 = Color3.fromRGB(255, 255, 255)
			_tb.Text = "TP"
			_tb.ZIndex = 103
			_tb.Parent = _rw

			local _tc = Instance.new("UICorner")
			_tc.CornerRadius = UDim.new(0, 4)
			_tc.Parent = _tb

			local function _go()
				_fn8(_ent._a2, true)
			end

			_ib.MouseButton1Click:Connect(_go)
			_tb.MouseButton1Click:Connect(_go)
		end

		_sc.CanvasSize = UDim2.new(0, 0, 0, _ll.AbsoluteContentSize.Y + 8)
	end

	task.spawn(function()
		while true do
			if _x3.Enabled and not _minimized and #_upds > 0 then
				for _, _f in ipairs(_upds) do
					pcall(_f)
				end
			end
			task.wait(0.35)
		end
	end)

	return _x3
end

local _uiRoot = _fn19()

for _, _o1 in ipairs(_r2p:GetDescendants()) do
	if _fn4(_o1) then
		_fn13(_o1)
	end
end

_r2p.DescendantAdded:Connect(function(_o2)
	if _fn4(_o2) then
		task.defer(function()
			_fn13(_o2)
		end)
	end
end)

_r2p.DescendantRemoving:Connect(function(_o3)
	if _d9m[_o3] then
		_fn12(_o3)
	end
end)

_e7k.InputBegan:Connect(function(_ip, _gp)
	if _gp then
		return
	end
	if _ip.KeyCode == _k3n then
		_uiRoot.Enabled = not _uiRoot.Enabled
	end
end)

_w4m.RenderStepped:Connect(function()
	if not _z1b then
		return
	end

	local _rp = _fn5()
	if not _rp then
		return
	end

	for _k, _e in pairs(_d9m) do
		if not _e._a2 or not _e._a2.Parent then
			_fn12(_k)
		else
			_fn11(_e)
		end
	end
end)

task.spawn(function()
	while true do
		if _z3d then
			local _curQ = _fnGetAutoQ and _fnGetAutoQ() or _s5f
			local _list = _fn18()
			local _matched = false
			for _, _item in ipairs(_list) do
				if not _z3d then
					break
				end
				if (_fnGetAutoQ and _fnGetAutoQ() or _s5f) ~= _curQ then
					break
				end
				if _fn16(_item, _curQ) and _item._a2 and _item._a2.Parent then
					_matched = true
					local _hrp = _fn5()
					local _prevCf = _hrp and _hrp.CFrame or nil
					if _prevCf then
						_vSavedCf = _prevCf
					end

					if _fnB then
						_fnB("Status: TP -> " .. _item._a1)
					end

					_fn8(_item._a2, false)
					task.wait(0.15)
					_fn9(_item._a0, _item._a2)

					if _z4e and _prevCf then
						if _fnB then
							_fnB("Status: Returning...")
						end
						task.wait(0.08)
						_fn7(_prevCf)
					end

					task.wait(_n6g)
				end
			end
			if _z3d and _fnB and not _matched and (_fnGetAutoQ and _fnGetAutoQ() or _s5f) == _curQ then
				_fnB("Status: Scanning...")
			end
		end
		task.wait(0.15)
	end
end)

_G._ToggleInteractESP = function(_st)
	_fn14(_st)
end
