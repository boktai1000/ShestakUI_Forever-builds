local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true or C.skins.zmap ~= true then return end

----------------------------------------------------------------------------------------
--	Zmap skin
----------------------------------------------------------------------------------------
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
		ZmapPrompt = SkinWindow
	}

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
