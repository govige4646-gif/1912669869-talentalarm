local Windows = GameMain:GetMod("Windows")
local TalentAlarm_Window_Filter_Joiner = Windows:CreateWindow("TalentAlarm_Window_Filter_Joiner")
local Features = {"命运之子", "纯阴之体", "纯阳之体", "龙血者", "魔血者", "觉悟", "智障", "读书人", "手艺人", "艺术家", "战士", "麻木", "坚强", "心如止水", "勤快", "天人合一"}
local Plan = {}
local PlanID = -1
local AddNewPlan = false

function TalentAlarm_Window_Filter_Joiner:OnInit()
    self.window.contentPane =  UIPackage.CreateObject("TalentAlarm_Window", "Filter_Joiner")
	self.window.closeButton = self:GetChild("frame"):GetChild("n5")
	self:GetChild("frame"):GetChild("title").text = "拜师者过滤"
    self.list = self:GetChild("List")
    self.list:RemoveChildrenToPool()
    for _, Feature_Text in pairs(Features) do
        local Item = self.list:AddItemFromPool()
        local CheckBox = Item:GetChild("CheckBox")
        CheckBox.title = Feature_Text
    end
    self.Btn_Confirm = self:GetChild("Btn_Confirm")
    self.Btn_Confirm.onClick:Add(function()
        AddNewPlan = true
        self:Hide()
    end)
	self.window:Center()
end

function TalentAlarm_Window_Filter_Joiner:ConfirmPlan()
    Plan = {}
    local FrameData = self:GetFrameData()
    local FiveBase = {}
    FiveBase.Age = FrameData.FiveBase.Age.text
    FiveBase.Perception = FrameData.FiveBase.Perception.text
    FiveBase.Physique = FrameData.FiveBase.Physique.text
    FiveBase.Charisma = FrameData.FiveBase.Charisma.text
    FiveBase.Intelligence = FrameData.FiveBase.Intelligence.text
    FiveBase.Luck = FrameData.FiveBase.Luck.text
    local Skill = {}
    Skill.Mining = FrameData.Skill.Mining.text
    Skill.SocialContact = FrameData.Skill.SocialContact.text
    Skill.Fight = FrameData.Skill.Fight.text
    Skill.Farming = FrameData.Skill.Farming.text
    Skill.Art = FrameData.Skill.Art.text
    Skill.Qi = FrameData.Skill.Qi.text
    Skill.Building = FrameData.Skill.Building.text
    Skill.Cooking = FrameData.Skill.Cooking.text
    Skill.DouFa = FrameData.Skill.DouFa.text
    Skill.Manual = FrameData.Skill.Manual.text
    Skill.Medicine = FrameData.Skill.Medicine.text
    Skill.DanQi = FrameData.Skill.DanQi.text
    local List = {}
    for i = 0, FrameData.List.Length -1 do
        local Item = FrameData.List[i]:GetChild("CheckBox")
        if Item.selected then
            local temp = {}
            List[Item.title] = Item.title
        end
    end
    Plan.PlanName = FrameData.PlanName.text
    Plan.FiveBase = FiveBase
    Plan.Skill = Skill
    Plan.List = List
    Plan.Type = "Joiner"
    local TalentAlarm_Window = GameMain:GetMod("Windows"):GetWindow("TalentAlarm_Window")
    TalentAlarm_Window:AddPlan(Plan, PlanID)
end

function TalentAlarm_Window_Filter_Joiner:OnShown()
    AddNewPlan = false
    local FrameData = self:GetFrameData()
    if next(Plan) == nil then
        local PlanCount = self:GetMainWindow():GetPlanCount()
        FrameData.PlanName.text = "方案"..tostring(PlanCount + 1)
        FrameData.FiveBase.Age.text, 
        FrameData.FiveBase.Perception.text, 
        FrameData.FiveBase.Physique.text, 
        FrameData.FiveBase.Charisma.text, 
        FrameData.FiveBase.Intelligence.text, 
        FrameData.FiveBase.Luck.text = "0", "0", "0", "0", "0", "0"
        FrameData.Skill.Mining.text, 
        FrameData.Skill.SocialContact.text, 
        FrameData.Skill.Fight.text, 
        FrameData.Skill.Farming.text, 
        FrameData.Skill.Art.text, 
        FrameData.Skill.Qi.text, 
        FrameData.Skill.Building.text, 
        FrameData.Skill.Cooking.text, 
        FrameData.Skill.DouFa.text, 
        FrameData.Skill.Manual.text, 
        FrameData.Skill.Medicine.text, 
        FrameData.Skill.DanQi.text = "0", "0", "0", "0", "0", "0", "0", "0", "0", "0", "0", "0"
        for i = 0, FrameData.List.Length -1 do
            local Item = FrameData.List[i]:GetChild("CheckBox")
            Item.selected = false
        end
    else
        FrameData.PlanName.text = Plan.PlanName
        FrameData.FiveBase.Age.text = Plan.FiveBase.Age
        FrameData.FiveBase.Perception.text = Plan.FiveBase.Perception
        FrameData.FiveBase.Physique.text = Plan.FiveBase.Physique
        FrameData.FiveBase.Charisma.text = Plan.FiveBase.Charisma
        FrameData.FiveBase.Intelligence.text = Plan.FiveBase.Intelligence
        FrameData.FiveBase.Luck.text = Plan.FiveBase.Luck
        FrameData.Skill.Mining.text = Plan.Skill.Mining
        FrameData.Skill.SocialContact.text = Plan.Skill.SocialContact
        FrameData.Skill.Fight.text = Plan.Skill.Fight
        FrameData.Skill.Farming.text = Plan.Skill.Farming
        FrameData.Skill.Art.text = Plan.Skill.Art
        FrameData.Skill.Qi.text = Plan.Skill.Qi
        FrameData.Skill.Building.text = Plan.Skill.Building
        FrameData.Skill.Cooking.text = Plan.Skill.Cooking
        FrameData.Skill.DouFa.text = Plan.Skill.DouFa
        FrameData.Skill.Manual.text = Plan.Skill.Manual
        FrameData.Skill.Medicine.text = Plan.Skill.Medicine
        FrameData.Skill.DanQi.text = Plan.Skill.DanQi
        for i = 0, FrameData.List.Length -1 do
            local Item = FrameData.List[i]:GetChild("CheckBox")
            Item.selected = Plan.List[Item.title] ~= nil
        end
    end
end

function TalentAlarm_Window_Filter_Joiner:GetFrameData()
    local PlanName = self:GetChild("PlanName")
    local FiveBase = {} -- 五维
    FiveBase.Age = self:GetChild("FiveBase"):GetChild("Age")  -- 神识
    FiveBase.Perception = self:GetChild("FiveBase"):GetChild("Perception")  -- 神识
    FiveBase.Physique = self:GetChild("FiveBase"):GetChild("Physique")  -- 根骨
    FiveBase.Charisma = self:GetChild("FiveBase"):GetChild("Charisma")  -- 魅力
    FiveBase.Intelligence = self:GetChild("FiveBase"):GetChild("Intelligence")  -- 悟性
    FiveBase.Luck = self:GetChild("FiveBase"):GetChild("Luck")  -- 机缘
    local Skill = {}    -- 技能
    Skill.Mining = self:GetChild("Skill"):GetChild("Mining")  -- 金石
    Skill.SocialContact = self:GetChild("Skill"):GetChild("SocialContact")  -- 处世
    Skill.Fight = self:GetChild("Skill"):GetChild("Fight")  -- 战斗
    Skill.Farming = self:GetChild("Skill"):GetChild("Farming")  -- 农耕
    Skill.Art = self:GetChild("Skill"):GetChild("Art")  -- 雅艺
    Skill.Qi = self:GetChild("Skill"):GetChild("Qi")  -- 气感
    Skill.Building = self:GetChild("Skill"):GetChild("Building")  -- 版筑
    Skill.Cooking = self:GetChild("Skill"):GetChild("Cooking")  -- 烹饪
    Skill.DouFa = self:GetChild("Skill"):GetChild("DouFa")  -- 斗法
    Skill.Manual = self:GetChild("Skill"):GetChild("Manual")  -- 巧匠
    Skill.Medicine = self:GetChild("Skill"):GetChild("Medicine")  -- 岐黄
    Skill.DanQi = self:GetChild("Skill"):GetChild("DanQi")  -- 丹器
    local List = self.list:GetChildren()
    local FrameData = {}
    FrameData.PlanName = PlanName
    FrameData.FiveBase = FiveBase
    FrameData.Skill = Skill
    FrameData.List = List
    return FrameData
end

function TalentAlarm_Window_Filter_Joiner:SetPlan(tbPlan, iPlanID)
    Plan = tbPlan or {}
    PlanID = iPlanID
end

function TalentAlarm_Window_Filter_Joiner:OnHide()
    if AddNewPlan then self:ConfirmPlan() end
	local TalentAlarm_Window = GameMain:GetMod("Windows"):GetWindow("TalentAlarm_Window")
    TalentAlarm_Window:Show()
end

function TalentAlarm_Window_Filter_Joiner:GetMainWindow()
	return GameMain:GetMod("Windows"):GetWindow("TalentAlarm_Window")
end