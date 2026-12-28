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

	-- Text to copy
	hooksecurefunc(AllTheThings, "ShowPopupDialogWithMultiLineEditBox", function()
		if ATTEditBox.isSkinned then return end
		ATTEditBox:SetTemplate("Transparent")
		ATTEditBoxButton:SkinButton()
		ATTEditBoxButton:SetSize(110, 22)
		T.SkinWidgets(ATTEditBox)
		ATTEditBox.isSkinned = true
	end)

	-- Cards and previews keep the colors that the addon gives them
	local function SkinPanel(child)
		if (child.Lines or child:IsObjectType("Button")) and child.backdropInfo and not child.hasTemplate then
			child.hasTemplate = true
			local r, g, b, a = child:GetBackdropColor()
			local br, bg, bb, ba = child:GetBackdropBorderColor()
			child:SetTemplate("Default")
			child:SetBackdropColor(r, g, b, a)
			child:SetBackdropBorderColor(br, bg, bb, ba)
		end
	end

	local function SkinSettings(page)
		T.SkinWidgets(page, SkinPanel)
	end

	-- Settings, some pages add their controls when they are shown
	if ATTSettingsWindow then
		SkinWindow(ATTSettingsWindow)
		ATTSettingsWindow:HookScript("OnShow", SkinSettings)
		for _, page in next, {AllTheThings.Settings.PageHost:GetChildren()} do
			page:HookScript("OnShow", SkinSettings)
		end
	end
end)
