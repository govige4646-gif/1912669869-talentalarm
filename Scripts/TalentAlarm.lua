local TalentAlarm = GameMain:NewMod("TalentAlarm")
local count = 0

function TalentAlarm:OnInit()
	
end

function TalentAlarm:OnEnter()
	
end

function TalentAlarm:OnSetHotKey()
	local tbHotKeys = {
		{ ID = "TalentAlarm", Name = "人才警报", Type = "Mod", InitialKey1 = "LeftShift + P", InitialKey2 = "RightShift + P" },
	}
	return tbHotKeys
end

function TalentAlarm:OnHotKey(ID,State)
	if ID == "TalentAlarm" and State == "down" then 
		local TalentAlarmWindow = self:GetTalentAlarmWindow()
		if TalentAlarmWindow.window.isShowing then
			TalentAlarmWindow:Hide()
		else
			TalentAlarmWindow:Show()
		end
    end
end

function TalentAlarm:OnStep(dt)
	count = count + 1
	if count > 200 then
		local TalentAlarmWindow = self:GetTalentAlarmWindow()
		TalentAlarmWindow:CheckTalent()
		TalentAlarmWindow:CheckedNpcValid()
		count = 0
	end
end

function TalentAlarm:OnSave()
	local SaveData = {}
	local TalentAlarmWindow = self:GetTalentAlarmWindow()
	SaveData.Plans, SaveData.CheckComeNpc = TalentAlarmWindow:GetData()
	return SaveData
end

function TalentAlarm:OnLoad(tbLoad)
	local SaveData = tbLoad or {}
	local TalentAlarmWindow = self:GetTalentAlarmWindow()
	TalentAlarmWindow:SetData(SaveData.Plans, SaveData.CheckComeNpc)
end

function TalentAlarm:GetTalentAlarmWindow()
	return GameMain:GetMod("Windows"):GetWindow("TalentAlarm_Window")
end