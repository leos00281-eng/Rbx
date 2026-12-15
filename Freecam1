local _k1p = game:GetService("Players")
local _k2r = game:GetService("RunService")
local _k3u = game:GetService("UserInputService")
local _k4w = game:GetService("Workspace")

local _p1m = _k1p.LocalPlayer

local _bActive = false
local _nMinSpeed = 8
local _nMaxSpeed = 180
local _nFlySpeed = 52
local _nRotSpeed = 0.0045
local _vCamCf = nil
local _nYaw = 0
local _nPitch = 0
local _bLooking = false
local _bAnchored = false
local _fnSyncIcon
local _fnSyncSpeed
local _fnCleanupAll

local _tHeld = {
	up = false,
	down = false,
	left = false,
	right = false,
}

local function _fnGetCam()
	return _k4w.CurrentCamera
end

local function _fnGetHrp()
	local _ch = _p1m.Character
	return _ch and _ch:FindFirstChild("HumanoidRootPart") or nil
end

local function _fnGetHum()
	local _ch = _p1m.Character
	return _ch and _ch:FindFirstChildOfClass("Humanoid") or nil
end

local function _fnSetCharFreeze(_freeze)
	local _ch = _p1m.Character
	local _hrp = _fnGetHrp()
	local _hum = _fnGetHum()
	if _ch then
		for _, _p in ipairs(_ch:GetDescendants()) do
			if _p:IsA("BasePart") then
				pcall(function()
					if _freeze then
						_p.Anchored = true
						_p.AssemblyLinearVelocity = Vector3.zero
						_p.AssemblyAngularVelocity = Vector3.zero
					elseif _p.Name == "HumanoidRootPart" then
						_p.Anchored = false
					end
				end)
			end
		end
	end
	if _hrp and not _freeze then
		pcall(function()
			_hrp.Anchored = false
		end)
	end
	if _hum then
		pcall(function()
			if _freeze then
				_hum.WalkSpeed = 0
				_hum.JumpPower = 0
				_hum.JumpHeight = 0
				_hum:Move(Vector3.zero, false)
			else
				_hum.WalkSpeed = 16
				_hum.JumpPower = 50
				_hum.JumpHeight = 7.2
			end
		end)
	end
	_bAnchored = _freeze
end

local function _fnClearHeld()
	_tHeld.up = false
	_tHeld.down = false
	_tHeld.left = false
	_tHeld.right = false
end

local function _fnEnableFreeView()
	local _cam = _fnGetCam()
	if not _cam then
		return
	end
	_vCamCf = _cam.CFrame
	local _, _y, _x = _vCamCf:ToEulerAnglesYXZ()
	_nYaw = _y
	_nPitch = _x

	_cam.CameraType = Enum.CameraType.Scriptable
	_cam.CFrame = _vCamCf
	_fnSetCharFreeze(true)
	_bActive = true
	if _fnSyncIcon then
		_fnSyncIcon()
	end
end

local function _fnDisableFreeView()
	_bActive = false
	_bLooking = false
	_fnClearHeld()
	_k3u.MouseBehavior = Enum.MouseBehavior.Default
	_fnSetCharFreeze(false)

	local _cam = _fnGetCam()
	local _hum = _fnGetHum()
	if _cam then
		_cam.CameraType = Enum.CameraType.Custom
		if _hum then
			_cam.CameraSubject = _hum
		end
	end
	if _fnSyncIcon then
		_fnSyncIcon()
	end
end

local function _fnToggleFreeView()
	if _bActive then
		_fnDisableFreeView()
	else
		_fnEnableFreeView()
	end
end

local function _fnBuildCameraGlyph(_parent)
	local _glyph = Instance.new("Frame")
	_glyph.Name = "_CAM_GLYPH"
	_glyph.Size = UDim2.new(0, 22, 0, 16)
	_glyph.Position = UDim2.new(0.5, -11, 0.5, -8)
	_glyph.BackgroundTransparency = 1
	_glyph.ZIndex = 202
	_glyph.Parent = _parent

	local _topTab = Instance.new("Frame")
	_topTab.Size = UDim2.new(0, 8, 0, 4)
	_topTab.Position = UDim2.new(0, 3, 0, 0)
	_topTab.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	_topTab.BorderSizePixel = 0
	_topTab.ZIndex = 202
	_topTab.Parent = _glyph

	local _topC = Instance.new("UICorner")
	_topC.CornerRadius = UDim.new(0, 2)
	_topC.Parent = _topTab

	local _body = Instance.new("Frame")
	_body.Size = UDim2.new(1, 0, 0, 13)
	_body.Position = UDim2.new(0, 0, 0, 3)
	_body.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	_body.BorderSizePixel = 0
	_body.ZIndex = 202
	_body.Parent = _glyph

	local _bodyC = Instance.new("UICorner")
	_bodyC.CornerRadius = UDim.new(0, 4)
	_bodyC.Parent = _body

	local _lensRing = Instance.new("Frame")
	_lensRing.AnchorPoint = Vector2.new(0.5, 0.5)
	_lensRing.Size = UDim2.new(0, 8, 0, 8)
	_lensRing.Position = UDim2.new(0.5, 0, 0.5, 0)
	_lensRing.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	_lensRing.BorderSizePixel = 0
	_lensRing.ZIndex = 203
	_lensRing.Parent = _body

	local _ringC = Instance.new("UICorner")
	_ringC.CornerRadius = UDim.new(1, 0)
	_ringC.Parent = _lensRing

	local _lensCore = Instance.new("Frame")
	_lensCore.AnchorPoint = Vector2.new(0.5, 0.5)
	_lensCore.Size = UDim2.new(0, 4, 0, 4)
	_lensCore.Position = UDim2.new(0.5, 0, 0.5, 0)
	_lensCore.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	_lensCore.BorderSizePixel = 0
	_lensCore.ZIndex = 204
	_lensCore.Parent = _lensRing

	local _coreC = Instance.new("UICorner")
	_coreC.CornerRadius = UDim.new(1, 0)
	_coreC.Parent = _lensCore

	return _glyph, _lensRing
end

local function _fnBuildCarvedArrow(_parent, _rotation)
	local _holder = Instance.new("Frame")
	_holder.Name = "_CARVE_ARROW"
	_holder.AnchorPoint = Vector2.new(0.5, 0.5)
	_holder.Size = UDim2.new(0, 18, 0, 18)
	_holder.Position = UDim2.new(0.5, 0, 0.5, 0)
	_holder.BackgroundTransparency = 1
	_holder.Rotation = _rotation or 0
	_holder.ZIndex = 203
	_holder.Parent = _parent

	local _leftLeg = Instance.new("Frame")
	_leftLeg.AnchorPoint = Vector2.new(0.5, 0.5)
	_leftLeg.Size = UDim2.new(0, 3, 0, 10)
	_leftLeg.Position = UDim2.new(0.5, -3, 0.5, 0)
	_leftLeg.Rotation = 45
	_leftLeg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	_leftLeg.BorderSizePixel = 0
	_leftLeg.ZIndex = 203
	_leftLeg.Parent = _holder

	local _lc = Instance.new("UICorner")
	_lc.CornerRadius = UDim.new(1, 0)
	_lc.Parent = _leftLeg

	local _rightLeg = Instance.new("Frame")
	_rightLeg.AnchorPoint = Vector2.new(0.5, 0.5)
	_rightLeg.Size = UDim2.new(0, 3, 0, 10)
	_rightLeg.Position = UDim2.new(0.5, 3, 0.5, 0)
	_rightLeg.Rotation = -45
	_rightLeg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	_rightLeg.BorderSizePixel = 0
	_rightLeg.ZIndex = 203
	_rightLeg.Parent = _holder

	local _rc = Instance.new("UICorner")
	_rc.CornerRadius = UDim.new(1, 0)
	_rc.Parent = _rightLeg

	return _holder
end

-- Invisible swipe-blocker border around joystick / HUD so swiping does not trigger character run/move
local function _fnMakeSwipeBlock(_parent, _name, _pos, _size, _z)
	local _blk = Instance.new("TextButton")
	_blk.Name = _name
	_blk.Size = _size
	_blk.Position = _pos
	_blk.BackgroundTransparency = 1
	_blk.BorderSizePixel = 0
	_blk.Text = ""
	_blk.AutoButtonColor = false
	_blk.Active = true
	_blk.ZIndex = _z or 195
	_blk.Parent = _parent

	_blk.InputBegan:Connect(function(_ip)
		if _ip.UserInputType == Enum.UserInputType.Touch or _ip.UserInputType == Enum.UserInputType.MouseButton1 then
			local _hum = _fnGetHum()
			if _hum then
				pcall(function()
					_hum:Move(Vector3.zero, false)
				end)
			end
		end
	end)

	return _blk
end

local function _fnBuildGui()
	local _pg = _p1m:WaitForChild("PlayerGui")
	local _old = _pg:FindFirstChild("_FV_CAM_UI")
	if _old then
		_old:Destroy()
	end
	pcall(function()
		local _cg = game:GetService("CoreGui"):FindFirstChild("_FV_CAM_UI")
		if _cg then
			_cg:Destroy()
		end
	end)

	local _sg = Instance.new("ScreenGui")
	_sg.Name = "_FV_CAM_UI"
	_sg.ResetOnSpawn = false
	_sg.DisplayOrder = 2147483647
	_sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	local _cgOk = pcall(function()
		_sg.Parent = game:GetService("CoreGui")
	end)
	if not _cgOk or not _sg.Parent then
		_sg.Parent = _pg
	end

	-- Transparent swipe-blocker border over the bottom-left joystick & run-swipe zone
	local _joyBlock = _fnMakeSwipeBlock(
		_sg,
		"_JOY_SWIPE_BLOCK",
		UDim2.new(0, 0, 1, -230),
		UDim2.new(0, 230, 0, 230),
		195
	)

	-- Draggable main camera bar
	local _bar = Instance.new("Frame")
	_bar.Name = "_FV_BAR"
	_bar.AnchorPoint = Vector2.new(0, 0)
	_bar.Size = UDim2.new(0, 176, 0, 40)
	_bar.Position = UDim2.new(0.5, -88, 0, 12)
	_bar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	_bar.BorderSizePixel = 0
	_bar.Active = true
	_bar.Draggable = true
	_bar.ZIndex = 200
	_bar.Parent = _sg

	local _barC = Instance.new("UICorner")
	_barC.CornerRadius = UDim.new(0, 8)
	_barC.Parent = _bar

	local _st = Instance.new("UIStroke")
	_st.Color = Color3.fromRGB(48, 48, 48)
	_st.Thickness = 1
	_st.Parent = _bar

	local _btn = Instance.new("TextButton")
	_btn.Name = "_CAM_ICON"
	_btn.Size = UDim2.new(0, 32, 0, 32)
	_btn.Position = UDim2.new(0, 4, 0, 4)
	_btn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	_btn.BorderSizePixel = 0
	_btn.Text = ""
	_btn.ZIndex = 201
	_btn.Parent = _bar

	local _cr = Instance.new("UICorner")
	_cr.CornerRadius = UDim.new(0, 6)
	_cr.Parent = _btn

	local _, _lensRing = _fnBuildCameraGlyph(_btn)

	local _spdBox = Instance.new("Frame")
	_spdBox.Name = "_SPD_BOX"
	_spdBox.Size = UDim2.new(0, 104, 0, 32)
	_spdBox.Position = UDim2.new(0, 40, 0, 4)
	_spdBox.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
	_spdBox.BorderSizePixel = 0
	_spdBox.ZIndex = 201
	_spdBox.Parent = _bar

	local _spdBoxC = Instance.new("UICorner")
	_spdBoxC.CornerRadius = UDim.new(0, 6)
	_spdBoxC.Parent = _spdBox

	local _spdLbl = Instance.new("TextLabel")
	_spdLbl.Size = UDim2.new(1, -8, 0, 14)
	_spdLbl.Position = UDim2.new(0, 4, 0, 1)
	_spdLbl.BackgroundTransparency = 1
	_spdLbl.TextXAlignment = Enum.TextXAlignment.Left
	_spdLbl.Font = Enum.Font.GothamBold
	_spdLbl.TextSize = 9
	_spdLbl.TextColor3 = Color3.fromRGB(220, 220, 220)
	_spdLbl.Text = "SPD: " .. tostring(math.floor(_nFlySpeed))
	_spdLbl.ZIndex = 202
	_spdLbl.Parent = _spdBox

	local _track = Instance.new("TextButton")
	_track.Name = "_SPD_TRACK"
	_track.Size = UDim2.new(1, -10, 0, 10)
	_track.Position = UDim2.new(0, 5, 0, 17)
	_track.BackgroundColor3 = Color3.fromRGB(36, 36, 36)
	_track.BorderSizePixel = 0
	_track.Text = ""
	_track.AutoButtonColor = false
	_track.ZIndex = 202
	_track.Parent = _spdBox

	local _trackC = Instance.new("UICorner")
	_trackC.CornerRadius = UDim.new(1, 0)
	_trackC.Parent = _track

	local _fill = Instance.new("Frame")
	_fill.Size = UDim2.new(0.25, 0, 1, 0)
	_fill.Position = UDim2.new(0, 0, 0, 0)
	_fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	_fill.BorderSizePixel = 0
	_fill.ZIndex = 203
	_fill.Parent = _track

	local _fillC = Instance.new("UICorner")
	_fillC.CornerRadius = UDim.new(1, 0)
	_fillC.Parent = _fill

	local _knob = Instance.new("Frame")
	_knob.AnchorPoint = Vector2.new(0.5, 0.5)
	_knob.Size = UDim2.new(0, 12, 0, 12)
	_knob.Position = UDim2.new(0.25, 0, 0.5, 0)
	_knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	_knob.BorderSizePixel = 0
	_knob.ZIndex = 204
	_knob.Parent = _track

	local _knobC = Instance.new("UICorner")
	_knobC.CornerRadius = UDim.new(1, 0)
	_knobC.Parent = _knob

	_fnSyncSpeed = function()
		local _alpha = math.clamp((_nFlySpeed - _nMinSpeed) / (_nMaxSpeed - _nMinSpeed), 0, 1)
		_fill.Size = UDim2.new(_alpha, 0, 1, 0)
		_knob.Position = UDim2.new(_alpha, 0, 0.5, 0)
		_spdLbl.Text = "SPD: " .. tostring(math.floor(_nFlySpeed))
	end
	_fnSyncSpeed()

	local _draggingSpeed = false
	local function _updateSpeedFromX(_px)
		local _absPos = _track.AbsolutePosition.X
		local _absSize = _track.AbsoluteSize.X
		if _absSize <= 0 then
			return
		end
		local _alpha = math.clamp((_px - _absPos) / _absSize, 0, 1)
		_nFlySpeed = math.floor(_nMinSpeed + (_nMaxSpeed - _nMinSpeed) * _alpha + 0.5)
		_fnSyncSpeed()
	end

	_track.InputBegan:Connect(function(_ip)
		if _ip.UserInputType == Enum.UserInputType.MouseButton1 or _ip.UserInputType == Enum.UserInputType.Touch then
			_draggingSpeed = true
			_bar.Draggable = false
			_updateSpeedFromX(_ip.Position.X)
		end
	end)

	_k3u.InputChanged:Connect(function(_ip)
		if _draggingSpeed and (_ip.UserInputType == Enum.UserInputType.MouseMovement or _ip.UserInputType == Enum.UserInputType.Touch) then
			_updateSpeedFromX(_ip.Position.X)
		end
	end)

	_k3u.InputEnded:Connect(function(_ip)
		if _ip.UserInputType == Enum.UserInputType.MouseButton1 or _ip.UserInputType == Enum.UserInputType.Touch then
			if _draggingSpeed then
				_draggingSpeed = false
				_bar.Draggable = true
			end
		end
	end)

	local _exitBtn = Instance.new("TextButton")
	_exitBtn.Name = "_EXIT_BTN"
	_exitBtn.Size = UDim2.new(0, 22, 0, 22)
	_exitBtn.Position = UDim2.new(1, -26, 0.5, -11)
	_exitBtn.BackgroundColor3 = Color3.fromRGB(165, 35, 42)
	_exitBtn.BorderSizePixel = 0
	_exitBtn.Font = Enum.Font.GothamBold
	_exitBtn.TextSize = 11
	_exitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	_exitBtn.Text = "X"
	_exitBtn.ZIndex = 201
	_exitBtn.Parent = _bar

	local _exitC = Instance.new("UICorner")
	_exitC.CornerRadius = UDim.new(0, 6)
	_exitC.Parent = _exitBtn

	-- Non-draggable Walk / Cam Joystick Pad (Up, Left, Right, Down)
	local _pad = Instance.new("Frame")
	_pad.Name = "_FV_PAD"
	_pad.Size = UDim2.new(0, 126, 0, 126)
	_pad.Position = UDim2.new(0, 18, 1, -144)
	_pad.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	_pad.BackgroundTransparency = 0.2
	_pad.BorderSizePixel = 0
	_pad.Active = true
	_pad.Draggable = false
	_pad.Visible = false
	_pad.ZIndex = 200
	_pad.Parent = _sg

	local _padC = Instance.new("UICorner")
	_padC.CornerRadius = UDim.new(0, 10)
	_padC.Parent = _pad

	local _padS = Instance.new("UIStroke")
	_padS.Color = Color3.fromRGB(48, 48, 48)
	_padS.Thickness = 1
	_padS.Parent = _pad

	-- Transparent swipe-blocker border around the non-draggable joystick pad
	local _padBorderBlock = _fnMakeSwipeBlock(
		_sg,
		"_PAD_SWIPE_BLOCK",
		UDim2.new(0, 4, 1, -158),
		UDim2.new(0, 154, 0, 154),
		197
	)

	local function _makeArrowBtn(_key, _rotation, _pos, _size)
		local _b = Instance.new("TextButton")
		_b.Size = _size
		_b.Position = _pos
		_b.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
		_b.BorderSizePixel = 0
		_b.Text = ""
		_b.AutoButtonColor = false
		_b.ZIndex = 202
		_b.Parent = _pad

		local _bc = Instance.new("UICorner")
		_bc.CornerRadius = UDim.new(0, 6)
		_bc.Parent = _b

		_fnBuildCarvedArrow(_b, _rotation)

		local function _setHold(_down)
			_tHeld[_key] = _down
			_b.BackgroundColor3 = _down and Color3.fromRGB(26, 130, 92) or Color3.fromRGB(24, 24, 24)
		end

		_b.MouseButton1Down:Connect(function()
			_setHold(true)
		end)
		_b.MouseButton1Up:Connect(function()
			_setHold(false)
		end)
		_b.MouseLeave:Connect(function()
			_setHold(false)
		end)

		return _b
	end

	_makeArrowBtn("up", 0, UDim2.new(0.5, -19, 0, 6), UDim2.new(0, 38, 0, 36))
	_makeArrowBtn("left", -90, UDim2.new(0, 6, 0.5, -18), UDim2.new(0, 38, 0, 36))
	_makeArrowBtn("right", 90, UDim2.new(1, -44, 0.5, -18), UDim2.new(0, 38, 0, 36))
	_makeArrowBtn("down", 180, UDim2.new(0.5, -19, 1, -42), UDim2.new(0, 38, 0, 36))

	_fnSyncIcon = function()
		_pad.Visible = _bActive
		_padBorderBlock.Visible = _bActive
		_joyBlock.Visible = _bActive
		if _bActive then
			_btn.BackgroundColor3 = Color3.fromRGB(26, 130, 92)
			_lensRing.BackgroundColor3 = Color3.fromRGB(26, 130, 92)
			_st.Color = Color3.fromRGB(90, 220, 165)
		else
			_btn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			_lensRing.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			_st.Color = Color3.fromRGB(48, 48, 48)
		end
	end
	_fnSyncIcon()

	_btn.MouseButton1Click:Connect(function()
		_fnToggleFreeView()
	end)

	_fnCleanupAll = function()
		_fnDisableFreeView()
		pcall(function()
			_sg:Destroy()
		end)
	end

	_exitBtn.MouseButton1Click:Connect(function()
		_fnCleanupAll()
	end)

	return _sg
end

local _gui = _fnBuildGui()

_k3u.InputBegan:Connect(function(_ip, _gp)
	if not _bActive then
		return
	end
	if _ip.UserInputType == Enum.UserInputType.MouseButton2 or _ip.UserInputType == Enum.UserInputType.Touch then
		if not _gp then
			_bLooking = true
		end
	end
end)

_k3u.InputEnded:Connect(function(_ip)
	if _ip.UserInputType == Enum.UserInputType.MouseButton2 or _ip.UserInputType == Enum.UserInputType.Touch then
		_bLooking = false
	end
end)

_k3u.InputChanged:Connect(function(_ip)
	if not _bActive then
		return
	end
	if _ip.UserInputType == Enum.UserInputType.MouseMovement or _ip.UserInputType == Enum.UserInputType.Touch then
		if _bLooking or _k3u:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
			local _dl = _ip.Delta
			_nYaw -= _dl.X * _nRotSpeed
			_nPitch = math.clamp(_nPitch - _dl.Y * _nRotSpeed, math.rad(-89), math.rad(89))
		end
	end
end)

_k2r:BindToRenderStep("_FV_CAM_STEP", Enum.RenderPriority.Camera.Value + 1, function(_dt)
	if not _bActive then
		if _bAnchored then
			_fnSetCharFreeze(false)
		end
		return
	end

	local _cam = _fnGetCam()
	if not _cam then
		return
	end
	_cam.CameraType = Enum.CameraType.Scriptable

	if not _vCamCf then
		_vCamCf = _cam.CFrame
	end

	local _rot = CFrame.fromEulerAnglesYXZ(_nPitch, _nYaw, 0)
	local _moveVec = Vector3.zero

	if _tHeld.up then
		_moveVec += _rot.LookVector
	end
	if _tHeld.down then
		_moveVec -= _rot.LookVector
	end
	if _tHeld.left then
		_moveVec -= _rot.RightVector
	end
	if _tHeld.right then
		_moveVec += _rot.RightVector
	end

	local _pos = _vCamCf.Position
	if _moveVec.Magnitude > 0 then
		_pos += _moveVec.Unit * _nFlySpeed * _dt
	end

	_vCamCf = CFrame.new(_pos) * _rot
	_cam.CFrame = _vCamCf

	_fnSetCharFreeze(true)
end)

_p1m.CharacterAdded:Connect(function()
	if _bActive then
		task.defer(function()
			_fnDisableFreeView()
		end)
	end
end)
