local T, C, L = unpack(ShestakUI)
if C.skins.blizzard_frames ~= true or C.skins.gargul ~= true then return end

----------------------------------------------------------------------------------------
--	Gargul skin
----------------------------------------------------------------------------------------
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
	if not C_AddOns.IsAddOnLoaded("Gargul") then return end

	local Interface = Gargul.Interface

	local function SkinChild(child)
		if child.normalTexture and child.Left then -- button that only has an icon
			child.Left:SetAlpha(0)
			child.Middle:SetAlpha(0)
			child.Right:SetAlpha(0)
			return true
		elseif child.SetOptions and child.Button then -- its own SetWidth would call itself
			local setWidth = child.SetWidth
			child.SetWidth = nil
			T.SkinDropDownBox(child, child:GetWidth())
			child.SetWidth = setWidth
			return true
		elseif child.backdropInfo and child.backdropInfo == BACKDROP_DARK_DIALOG_32_32 then
			child:SetTemplate("Transparent")
		end
	end

	local function SkinWidgets(window)
		T.SkinWidgets(window, SkinChild)
	end

	-- Windows, the buttons in the corner are close, minimize or restore, move
	local function SkinWindow(window)
		if window.texture then
			window.texture:SetAlpha(0)
		end
		window:SetTemplate("Transparent")

		local x = -3
		if window.CloseButton then
			T.SkinCloseButton(window.CloseButton)
			window.CloseButton.isSkinned = true
			window.CloseButton:SetPoint("TOPRIGHT", x, -3)
			x = x - 20
		end

		local button = window.Minimize or window.Maximize
		if button then
			T.SkinMaxMinFrame(button)
			button.isSkinned = true
			button:ClearAllPoints()
			button:SetPoint("TOPRIGHT", x, -3)
			x = x - 20
		end

		if window.MoveButton then
			window.MoveButton:SetPoint("TOPRIGHT", x, -1)
		end

		SkinWidgets(window)
		window:HookScript("OnShow", SkinWidgets)
	end

	local createWindow = Interface.createWindow
	Interface.createWindow = function(...)
		local window = createWindow(...)
		if window then
			C_Timer.After(0, function() -- the addon has filled it by then
				SkinWindow(window)
				if window.Minimized then
					SkinWindow(window.Minimized)
				end
			end)
		end
		return window
	end

	-- Tables
	local ScrollingTable = LibStub("ScrollingTable")
	local createTable = ScrollingTable.CreateST
	ScrollingTable.CreateST = function(...)
		local object = createTable(...)
		local name = object.frame:GetName()
		object.frame:SetTemplate("Overlay")
		_G[name.."ScrollTrough"]:SetAlpha(0)
		T.SkinScrollBar(_G[name.."ScrollFrameScrollBar"])
		return object
	end

	-- Dialogs, the rest of its AceGUI windows belong to the Ace3 skin
	hooksecurefunc(LibStub("AceGUI-3.0"), "RegisterAsContainer", function(_, widget)
		if widget.type:find("^Gargul") then
			widget.frame:SetTemplate("Transparent")
		end
	end)

	-- Check box in the trade window
	TradeFrame:HookScript("OnShow", function()
		local check = GargulAnnounceTradeDetails
		if check and not check.isSkinned then
			T.SkinCheckBox(check)
			check.isSkinned = true
		end
	end)

	-- Roll window
	hooksecurefunc(Gargul.RollerUI, "draw", function(self)
		local window = self.Window
		if not window or window.isSkinned then return end
		window.isSkinned = true

		window.texture:SetAlpha(0)
		window:CreateBackdrop("Transparent")
		T.SkinWidgets(window)
	end)
end)
