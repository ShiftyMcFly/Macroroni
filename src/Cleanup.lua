local addonName, smb = ...

-- Keeps the addon's general macros from piling up in every character's General tab: while playing, it records
-- the macros on each spec's action bars, and a fresh login (not a /reload) that finds the General tab full
-- clears them all and puts this character's back (Macros.lua). After a spec swap it puts back that spec's.
-- Also owns the "macros full" popup.

-- The popup: built on first use, a plain dialog so it can carry a "Don't show this again" box.
local popup

local function hidesPopup()
    return MacroroniDB ~= nil and MacroroniDB.hideMacrosFullPopup == true
end

local function buildPopup()
    local frame = CreateFrame("Frame", "MacroroniMacrosFullPopup", UIParent, "BackdropTemplate")
    frame:SetSize(340, 145)
    frame:SetPoint("TOP", 0, -135)
    frame:SetFrameStrata("DIALOG")
    frame:SetToplevel(true)
    frame:EnableMouse(true)
    frame:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true, tileSize = 32, edgeSize = 32,
        insets = {left = 11, right = 12, top = 12, bottom = 11},
    })
    tinsert(UISpecialFrames, frame:GetName()) -- Escape closes it

    frame.text = frame:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    frame.text:SetPoint("TOP", 0, -20)
    frame.text:SetWidth(300)

    local check = CreateFrame("CheckButton", nil, frame, "UICheckButtonTemplate")
    check:SetSize(24, 24)
    check:SetPoint("BOTTOMLEFT", 20, 44)
    check:SetScript("OnClick", function(self)
        MacroroniDB = MacroroniDB or {}
        MacroroniDB.hideMacrosFullPopup = self:GetChecked() or nil
    end)
    local label = frame:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
    label:SetPoint("LEFT", check, "RIGHT", 2, 0)
    label:SetText("Don't show this again")
    frame.check = check

    local okay = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
    okay:SetSize(110, 22)
    okay:SetPoint("BOTTOM", 0, 16)
    okay:SetText(OKAY)
    okay:SetScript("OnClick", function() frame:Hide() end)
    return frame
end

-- Shows the popup telling the player there is no free macro slot, unless they ticked "Don't show this again".
function smb.showMacrosFull()
    if hidesPopup() then return end
    popup = popup or buildPopup()
    popup.text:SetText(addonName .. ": both macro tabs are full. Delete some macros, or use Clean Up Macros"
        .. " in the page's settings, to make room.")
    popup.check:SetChecked(false)
    popup:Show()
end

local frame = CreateFrame("Frame")

-- Re-records the bars once per burst of changes (placing a macro fires several events).
local recording, recordPending = false, false
local function scheduleRecord()
    if recordPending then return end
    recordPending = true
    C_Timer.After(0, function()
        recordPending = false
        if recording then smb.recordBars() end
    end)
end

-- Starts keeping the record up to date. Only after the login reset: before it, the bars still hold the
-- last session's macros (or none yet), and recording them would overwrite the record the reset restores from.
local function startRecording()
    recording = true
    frame:RegisterEvent("ACTIONBAR_SLOT_CHANGED")
    frame:RegisterEvent("UPDATE_MACROS")
    scheduleRecord()
end

local function stopRecording()
    recording = false
    frame:UnregisterEvent("ACTIONBAR_SLOT_CHANGED")
    frame:UnregisterEvent("UPDATE_MACROS")
end

local RESTORE_DELAY = 1 -- seconds; a just created macro may not be ready to pick up at once
local RESTORE_TRIES = 5

-- Macros can't be deleted, created or placed in combat, so a step that finds combat waits for it to end.
local afterCombat
local function outOfCombat(step)
    if InCombatLockdown() then
        afterCombat = step
        frame:RegisterEvent("PLAYER_REGEN_ENABLED")
        return false
    end
    return true
end

-- Puts the recreated macros back on the bars, retrying until every slot holds its macro.
local tries = 0
local function restore()
    if not outOfCombat(restore) then return end
    tries = tries + 1
    if smb.restoreGeneralMacroSlots() or tries >= RESTORE_TRIES then
        MacroroniCharDB.restorePending = nil
        startRecording() -- the bars are this session's now
    else
        C_Timer.After(RESTORE_DELAY, restore)
    end
end

local function reset()
    if not outOfCombat(reset) then return end
    smb.resetGeneralMacros()
    C_Timer.After(RESTORE_DELAY, restore)
end

local SWAP_DELAY = 1 -- seconds for the swapped-in spec's action bars to load

-- A spec swap: undoes a record that may have caught the new bars under the old spec, then puts back the
-- swapped-in spec's General macros that a login cleanup made again, and records its bars.
local function specSwapped()
    if not recording then return end -- still in the login cleanup, which records once done
    stopRecording()
    smb.undoRecordBeforeSpecSwap()
    C_Timer.After(SWAP_DELAY, function()
        tries = 0
        restore()
    end)
end

frame:RegisterEvent("PLAYER_ENTERING_WORLD")
pcall(frame.RegisterEvent, frame, "ACTIVE_TALENT_GROUP_CHANGED") -- missing without dual spec
frame:SetScript("OnEvent", function(self, event, isInitialLogin, isReloadingUi)
    if event == "ACTIONBAR_SLOT_CHANGED" or event == "UPDATE_MACROS" then
        scheduleRecord()
    elseif event == "ACTIVE_TALENT_GROUP_CHANGED" then
        specSwapped()
    elseif event == "PLAYER_REGEN_ENABLED" then
        self:UnregisterEvent("PLAYER_REGEN_ENABLED")
        local step = afterCombat
        afterCombat = nil
        if step then step() end
    else
        self:UnregisterEvent("PLAYER_ENTERING_WORLD")
        -- the flag stays saved until the macros are back on the bars, so a /reload before then (in combat, or
        -- during the retries) runs the cleanup again instead of recording the bars without them. It is not
        -- checked for a full tab again: the cleanup's deletes have already freed slots.
        MacroroniCharDB = MacroroniCharDB or {}
        if MacroroniCharDB.restorePending then
            C_Timer.After(0, reset)
        elseif isInitialLogin and not isReloadingUi then
            C_Timer.After(0, function() -- once the macros and action bars have loaded
                if smb.isGeneralFull() then
                    MacroroniCharDB.restorePending = true
                    reset()
                else
                    startRecording() -- room left: nothing to clean
                end
            end)
        else
            startRecording() -- a /reload: nothing to clean, the bars are this session's
        end
    end
end)
