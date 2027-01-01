local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true or C.skins.zmap ~= true then return end

----------------------------------------------------------------------------------------
--	Zmap skin
----------------------------------------------------------------------------------------
-- Options in the game's settings, the page is built at login
hooksecurefunc(Settings, "RegisterCanvasLayoutCategory", function(page, name)
	if name == "Zmap" then
		page:HookScript("OnShow", function() T.SkinWidgets(page) end)
	end
end)

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	if not C_AddOns.IsAddOnLoaded("Zmap") then return end

	-- The addon colors its panels, how much you can see through them is one of its options
	local function SkinPanel(panel)
		local r, g, b, a = panel:GetBackdropColor()
		panel:SetTemplate("Transparent")
		panel:SetBackdropColor(r, g, b, a)
	end

	local canvas, questList
	local function SkinChild(child)
		local parent = child:GetParent()
		if parent == ZmapFrame.questsPanel and child:DoesClipChildren() then
			questList = child:GetChildren()
		elseif child.fold and child.fold:IsObjectType("Texture") then
			T.SkinExpandTexture(child.fold)
		elseif child.check and child.check.box then -- quest, the box is below the symbol of its zone
			local check = child.check
			check:CreateBackdrop("Overlay")
			check.backdrop:ClearAllPoints()
			check.backdrop:SetPoint("TOPLEFT", 6, -3)
			check.backdrop:SetSize(13, 13)
			check.box:SetTexture(nil)
			check.mark:SetColorTexture(1, 0.82, 0, 0.8)
			check.mark:SetInside(check.backdrop)
		end

		local edge = child.backdropInfo and child.backdropInfo.edgeFile
		if child == canvas then -- the icons on the map
			return true
		elseif child == parent.foldButton then
			T.SkinNextPrevButton(child, parent == ZmapFrame.layersPanel)
			return true
		elseif edge == "Interface\\Buttons\\WHITE8X8" then
			child:SetTemplate("Overlay")
			child:HookScript("OnEnter", T.SetModifiedBackdrop)
			child:HookScript("OnLeave", T.SetOriginalBackdrop)
			return true
		elseif edge == "Interface\\Tooltips\\UI-Tooltip-Border" then
			SkinPanel(child)
		end
	end

	local function SkinWindow(window)
		if window.isSkinned then return end
		window.isSkinned = true
		SkinPanel(window)
		T.SkinWidgets(window)
	end

	local skins = {
		ZmapFrame = function(window)
			SkinPanel(window)
			canvas = window.viewport:GetChildren()
		end,
		ZmapFlightBar = function(bar)
			bar:SetBackdrop(nil)
			bar:CreateBackdrop("Overlay")
			bar:SetStatusBarTexture(C.media.texture)
		end,
		ZmapDiag = SkinWindow,
		ZmapFlightAdvice = SkinWindow,
		ZmapHardcoreAsk = SkinWindow,
		ZmapPrompt = SkinWindow
	}

	-- Right-click menus, their boxes look like the ones in the menus of the game
	local function SkinMenuRow(row)
		local box = CreateFrame("Frame", nil, row)
		box:SetPoint("CENTER", row.mark)
		box:SetTemplate("Overlay")
		box.fill = box:CreateTexture(nil, "OVERLAY")
		box.fill:SetInside()
		row.mark:SetAlpha(0)
		row.on:SetAlpha(0)

		local function Update()
			local isRadio = row.mark:GetAtlas() == "common-dropdown-tickradial"
			box:SetSize(isRadio and 10 or 13, isRadio and 10 or 13)
			box:SetShown(row.mark:IsShown())
			box.fill:SetColorTexture(1, 0.82, isRadio and 1 or 0, 0.8)
			box.fill:SetShown(row.on:IsShown())
		end
		hooksecurefunc(row.mark, "SetAtlas", Update)
		hooksecurefunc(row.mark, "SetShown", Update)
		hooksecurefunc(row.on, "SetShown", Update)
		Update()
	end

	local menus, isQueued = {}
	local function SkinMenu(menu)
		if not menus[menu] then
			menus[menu] = true
			SkinPanel(menu)
		end
		for _, row in next, menu.rows do
			if not row.isSkinned then
				row.isSkinned = true
				SkinMenuRow(row)
			end
		end
	end

	hooksecurefunc("CreateFrame", function(_, name, parent)
		if isQueued or name ~= "ZmapMenu" and not (parent and menus[parent]) then return end
		isQueued = true
		C_Timer.After(0, function()
			isQueued = nil
			SkinMenu(ZmapMenu)
			for _, child in next, {ZmapMenu:GetChildren()} do
				if child.rows then -- submenu
					SkinMenu(child)
				end
			end
		end)
	end)

	-- Everything is created when it's needed, the panels of the map have no names
	local queued
	hooksecurefunc("CreateFrame", function(_, name, parent, template)
		if queued or template ~= "BackdropTemplate" and (not questList or parent ~= questList) then return end
		if name and skins[name] or ZmapFrame and ZmapFrame:IsShown() then
			queued = true
			C_Timer.After(0, function()
				queued = nil
				for name, skin in next, skins do
					if _G[name] then
						skin(_G[name])
						skins[name] = nil
					end
				end
				if canvas then
					T.SkinWidgets(ZmapFrame, SkinChild)
				end
			end)
		end
	end)
end)
