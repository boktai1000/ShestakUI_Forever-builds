local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true or C.skins.allthethings ~= true then return end

----------------------------------------------------------------------------------------
--	AllTheThings skin
----------------------------------------------------------------------------------------
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	if not C_AddOns.IsAddOnLoaded("AllTheThings") then return end

	-- The addon saves the backdrop of its lists with their position, so it's only hidden
	local function SkinWindow(window)
		window:DisableDrawLayer("BACKGROUND")
		window:DisableDrawLayer("BORDER")
		window:CreateBackdrop("Transparent")
		window.backdrop:SetAllPoints()
	end

	local function SetPoints(window)
		window.CloseButton:SetPoint("TOPRIGHT", -3, -3)
		window.ScrollBar:SetPoint("TOP", window.CloseButton, "BOTTOM", 0, -19)
		window.ScrollBar:SetPoint("BOTTOMRIGHT", -4, 41)
	end

	-- Lists, most of them are created when they are opened for the first time
	local function SkinList(window)
		if window.backdrop then return end
		SkinWindow(window)
		T.SkinCloseButton(window.CloseButton)
		T.SkinScrollBar(window.ScrollBar)
		hooksecurefunc(window, "SetScrollBarPoints", SetPoints)
		SetPoints(window)
	end

	AllTheThings.AddEventHandler("OnWindowCreated", SkinList)
	for _, window in next, AllTheThings.Windows do
		SkinList(window)
	end

	-- Tabs next to the auction house and the profession window, created when these are opened
	hooksecurefunc("CreateFrame", function(_, _, _, template)
		if template ~= "AllTheThings_Tab" then return end
		C_Timer.After(0, function() -- the addon saves its tab first
			for _, tab in next, {AllTheThings.AuctionHouseTab or false, AllTheThings.TradeskillTab or false} do
				if tab and not tab.backdrop then
					T.SkinSideTabs(tab)
					tab.Icon:SetAlpha(0) -- cropped like an icon, that cuts off the logo
					local logo = tab:CreateTexture(nil, "ARTWORK")
					logo:SetTexture("Interface\\AddOns\\AllTheThings\\assets\\logo_32x32")
					logo:SetInside(tab.backdrop, 8, 8)
				end
			end
		end)
	end)

	-- Text to copy
	hooksecurefunc(AllTheThings, "ShowPopupDialogWithMultiLineEditBox", function()
		if ATTEditBox.isSkinned then return end
		ATTEditBox:SetTemplate("Transparent")
		ATTEditBoxButton:SkinButton()
		ATTEditBoxButton:SetSize(110, 22)
		T.SkinWidgets(ATTEditBox)
		ATTEditBox.isSkinned = true
	end)

	local function SkinChild(child)
		if child.OnMouseDown and child.OnMouseDown == DropDownMenuButtonMixin.OnMouseDown then -- menu with the presets
			T.SkinNextPrevButton(child, nil, "Down")
		elseif child.Icon and child.CheckBox then -- group that can be folded
			T.SkinExpandTexture(child.Icon)
		elseif (child.Lines or child:IsObjectType("Button")) and child.backdropInfo and not child.hasTemplate then
			-- Cards and previews keep the colors that the addon gives them
			child.hasTemplate = true
			local r, g, b, a = child:GetBackdropColor()
			local br, bg, bb, ba = child:GetBackdropBorderColor()
			child:SetTemplate("Default")
			child:SetBackdropColor(r, g, b, a)
			child:SetBackdropBorderColor(br, bg, bb, ba)
		end
	end

	local function SkinSettings(page)
		T.SkinWidgets(page, SkinChild)
	end

	-- Settings, some pages add their controls when they are shown
	if ATTSettingsWindow then
		SkinWindow(ATTSettingsWindow)
		ATTSettingsWindow:HookScript("OnShow", SkinSettings)
		for _, page in next, {AllTheThings.Settings.PageHost:GetChildren()} do
			page:HookScript("OnShow", SkinSettings)
		end

		-- This page also adds check boxes when a group is unfolded
		local scroll = _G["AllTheThings-Settings-InformationScroll"]
		if scroll then
			hooksecurefunc(scroll:GetScrollChild(), "SetHeight", SkinSettings)
		end
	end
end)
