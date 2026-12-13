local Windows = GameMain:GetMod("Windows")
local TalentAlarm_Window_Filter_Enemy = Windows:CreateWindow("TalentAlarm_Window_Filter_Enemy")
local Plan = {}
local PlanID = -1
local AddNewPlan = false

function TalentAlarm_Window_Filter_Enemy:OnInit()
    self.window.contentPane =  UIPackage.CreateObject("TalentAlarm_Window", "Filter_Enemy")
	self.window.closeButton = self:GetChild("frame"):GetChild("n5")
    self:GetChild("frame"):GetChild("title").text = "入侵者过滤"
    self.Btn_Confirm = self:GetChild("Btn_Confirm")
    self.Btn_Confirm.onClick:Add(function()
		AddNewPlan = true
        self:Hide()
    end)
	self.window:Center()
end

function TalentAlarm_Window_Filter_Enemy:ConfirmPlan()
	Plan = {}
	local FrameData = self:GetFrameData()
	Plan.PlanName = FrameData.PlanName.text
	Plan.Gong_text = FrameData.Gong.text
	Plan.Gong_Index = FrameData.Gong.selectedIndex
	Plan.Stage_text = FrameData.Stage.text
	Plan.Stage_Index = FrameData.Stage.selectedIndex
	Plan.Ling = FrameData.Ling.text
	Plan.Type = "Enemy"
	local TalentAlarm_Window = GameMain:GetMod("Windows"):GetWindow("TalentAlarm_Window")
    TalentAlarm_Window:AddPlan(Plan, PlanID)
end

function TalentAlarm_Window_Filter_Enemy:OnShown()
	AddNewPlan = false
	local FrameData = self:GetFrameData()
	if next(Plan) == nil then
		local PlanCount = self:GetMainWindow():GetPlanCount()
        FrameData.PlanName.text = "方案"..tostring(PlanCount + 1)
		FrameData.Gong.selectedIndex = 0
		FrameData.Stage.selectedIndex = 0
		FrameData.Ling.text = "0"
    else
        FrameData.PlanName.text = Plan.PlanName
		FrameData.Gong.selectedIndex = Plan.Gong_Index
		FrameData.Stage.selectedIndex = Plan.Stage_Index
		FrameData.Ling.text = Plan.Ling
    end
end

function TalentAlarm_Window_Filter_Enemy:GetFrameData()
	local PlanName = self:GetChild("PlanName")
	local Gong = self:GetChild("Gong")
	local Stage = self:GetChild("Stage")
	local Ling = self:GetChild("Ling")
	local FrameData = {}
	FrameData.PlanName = PlanName
	FrameData.Gong = Gong
	FrameData.Stage = Stage
	FrameData.Ling = Ling
	return FrameData
end

function TalentAlarm_Window_Filter_Enemy:SetPlan(tbPlan, iPlanID)
	Plan = tbPlan or {}
	PlanID = iPlanID
end

function TalentAlarm_Window_Filter_Enemy:OnHide()
	if AddNewPlan then self:ConfirmPlan() end
	local TalentAlarm_Window = GameMain:GetMod("Windows"):GetWindow("TalentAlarm_Window")
    TalentAlarm_Window:Show()
end

function TalentAlarm_Window_Filter_Enemy:GetMainWindow()
	return GameMain:GetMod("Windows"):GetWindow("TalentAlarm_Window")
end