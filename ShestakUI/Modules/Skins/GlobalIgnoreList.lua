local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true or C.skins.global_ignore_list ~= true then return end

----------------------------------------------------------------------------------------
--	Global Ignore List skin
----------------------------------------------------------------------------------------
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	if not C_AddOns.IsAddOnLoaded("GlobalIgnoreList") then return end

	-- Dialogs and the right-click menu are created when they are needed
	local function SkinPopups()
		for i = 1, 5 do
			local dialog = _G["GIL_Dialog"..i]
			if dialog and not dialog.isSkinned then
				dialog:SetTemplate("Transparent")
				T.SkinWidgets(dialog)
				dialog.isSkinned = true
			end
		end

		if GIL_ContextMenu then
			if not GIL_ContextMenu.isSkinned then
				GIL_ContextMenu:SetTemplate("Transparent")
				GIL_ContextMenu.isSkinned = true
			end
			for _, button in next, GIL_ContextMenu.buttons do
				if not button.isSkinned then
					button:HookScript("OnClick", SkinPopups)
					button.isSkinned = true
				end
			end
		end
	end

	-- It asks for a note when somebody is ignored
	hooksecurefunc(C_FriendList, "AddIgnore", SkinPopups)
	hooksecurefunc(C_FriendList, "AddOrDelIgnore", SkinPopups)

	local function SkinChild(child)
		local name = child:GetName()
		if child:IsObjectType("CheckButton") then
			T.SkinCheckBox(child, 26)
			return true
		elseif name and name:find("Header") then
			child:StripTextures()
			child:CreateBackdrop("Overlay")
			child.backdrop:SetPoint("TOPLEFT", 2, 0)
			child.backdrop:SetPoint("BOTTOMRIGHT", -2, 0)
			return true
		elseif child:IsObjectType("Button") then
			child:HookScript("OnClick", SkinPopups)

			local point, anchor, relativePoint, x, y = child:GetPoint()
			if child.Left and x == 0 and (point == "LEFT" or point == "RIGHT") then -- buttons in a row
				child:SetPoint(point, anchor, relativePoint, point == "LEFT" and 3 or -3, y)
			end
		elseif child.EditBox and not child.backdrop then -- text box with more than one line
			child:StripTextures()
			child:CreateBackdrop("Overlay")
		end
	end

	-- The window is created when it is opened for the first time
	hooksecurefunc("PanelTemplates_SetNumTabs", function(self)
		if not GIL or self ~= GIL or GIL.isSkinned then return end
		GIL.isSkinned = true

		T.SkinFrame(GIL)
		for i = 1, 5 do
			local tab = _G["GILTab"..i]
			T.SkinTab(tab)
			if i > 1 then
				tab:ClearAllPoints()
				tab:SetPoint("LEFT", _G["GILTab"..i - 1], "RIGHT", 1, 0)
			end
		end

		for _, page in next, {GILFrame1, GILFrame2, GILFrame2Edit, GILFrame2Block, GILFrame3, GILFrameNotes, GILFrameNotesEdit, GILFrameGuild} do
			page:StripTextures()
			page:SetFrameLevel(page:GetFrameLevel() + 1)
			page:CreateBackdrop("Overlay")
			page.backdrop:SetAllPoints()
			T.SkinWidgets(page, SkinChild)
		end
		GILFrameNotesFilterPanel:SetTemplate("Overlay")
	end)

	-- Button in the group finder
	if LFGBrowseSearchEntry_Update then
		hooksecurefunc("LFGBrowseSearchEntry_Update", function()
			if GILLFGButton and not GILLFGButton.isSkinned then
				GILLFGButton:SkinButton()
				GILLFGButton:HookScript("OnClick", SkinPopups)
				GILLFGButton.isSkinned = true
			end
		end)
	end
end)
