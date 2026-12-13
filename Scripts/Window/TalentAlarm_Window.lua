local Windows = GameMain:GetMod("Windows")
local TalentAlarm_Window = Windows:CreateWindow("TalentAlarm_Window")
local Plans = {}
local CheckComeNpc = true
local CheckedNpcList = {}

function TalentAlarm_Window:OnInit()
	self.window.contentPane =  UIPackage.CreateObject("TalentAlarm_Window", "MainWindow")
	self.window.closeButton = self:GetChild("frame"):GetChild("n5")
	self:GetChild("frame"):GetChild("title").text = "人才警报"
	self:GetChild("Explain").tooltips = "面板【快捷键】：\r\nSHIFT + P\r\n每个方案中的条件全部满足，才会触发报警。\r\n建议起好方案名，这样在报警时可以第一时间得知是什么类型的人才。\r\n方案名在方案详情面板上直接改写就可以。\r\nBUG反馈可以加\r\nQQ群【439628969】\r\n或每天上午9点到下午3点间到【斗鱼6570476】找懒惰夫斯基。"
	self.list = self:GetChild("List")
	self.list:RemoveChildrenToPool()
	self.Btn_Joiner = self:GetChild("Btn_Joiner")
	self.Btn_Joiner.onClick:Add(function(context)
		local Filter_Joiner = GameMain:GetMod("Windows"):GetWindow("TalentAlarm_Window_Filter_Joiner")
		Filter_Joiner:SetPlan(nil, -1)
		Filter_Joiner:Show()
		self:Hide()
	end)
	self.Btn_Enemy = self:GetChild("Btn_Enemy")
	self.Btn_Enemy.onClick:Add(function(context)
		local Filter_Enemy = GameMain:GetMod("Windows"):GetWindow("TalentAlarm_Window_Filter_Enemy")
		Filter_Enemy:SetPlan(nil, -1)
		Filter_Enemy:Show()
		self:Hide()
	end)
	self.window:Center()
end

function TalentAlarm_Window:CheckTalent()
	local NpcList = Map.Things:GetActiveNpcs()
	for _, Npc in pairs(NpcList) do
		if CheckedNpcList[Npc.ID] ~= nil then
		
		else
			if not Npc.IsPlayerThing then
				if CheckComeNpc and Npc.ComeNpc then
					CS.XiaWorld.MainManager.Instance:Pause(true)
					CS.Wnd_Message.Show(nil, 2, function (btn) 
						if btn == "1" then
							CS.MapCamera.Instance:LookKey(Npc.Key)
							CS.XiaWorld.UILogicMode_Select.Instance:SelectThing(Npc)
						end
						CS.XiaWorld.MainManager.Instance:Play(0,true)
					end, true, "发现人才", 0, 0, "发现轮回者【"..Npc:GetName().."】，是否跳转到此人处？")
				end
				for _, Plan in pairs(Plans) do
					if self:CompareNpcData(Npc, Plan) == true then
						CS.XiaWorld.MainManager.Instance:Pause(true)
						CS.Wnd_Message.Show(nil, 2, function (btn) 
							if btn == "1" then
								CS.MapCamera.Instance:LookKey(Npc.Key)
								CS.XiaWorld.UILogicMode_Select.Instance:SelectThing(Npc)
							end
							CS.XiaWorld.MainManager.Instance:Play(0,true)
						end, true, "发现人才", 0, 0, "发现人才【"..Npc:GetName().."】符合【"..Plan.PlanName.."】设定的条件，是否跳转到此人处？")
						break
					end
				end
			end
			CheckedNpcList[Npc.ID] = Npc.ID
		end
	end
end

function TalentAlarm_Window:CheckedNpcValid()
	local i = 1
	for _, NpcID in pairs(CheckedNpcList) do
		local Npc = ThingMgr:FindThingByID(NpcID)
		if not Npc then
			CheckedNpcList[NpcID] = nil
		end
		i = i + 1
	end
end

function TalentAlarm_Window:CompareNpcData(tNpc, tPlan)
	local Npc = tNpc
	local Plan = tPlan
	if CheckedNpcList[Npc.ID] ~= nil then return false end
	if Npc.EnemyType == CS.XiaWorld.Fight.g_emEnemyType.Joiner or Npc.EnemyType == CS.XiaWorld.Fight.g_emEnemyType.None then
		if Plan.Type ~= "Joiner" then return false end
		if tonumber(Plan.FiveBase.Age) ~= 0 then
			if Npc.Age > tonumber(Plan.FiveBase.Age) then return false end
		end
		if tonumber(Plan.FiveBase.Perception) ~= 0 then
			if Npc.PropertyMgr.Perception < tonumber(Plan.FiveBase.Perception) then return false end
		end
		if tonumber(Plan.FiveBase.Physique) ~= 0 then
			if Npc.PropertyMgr.Physique < tonumber(Plan.FiveBase.Physique) then return false end
		end
		if tonumber(Plan.FiveBase.Charisma) ~= 0 then
			if Npc.PropertyMgr.Charisma < tonumber(Plan.FiveBase.Charisma) then return false end
		end
		if tonumber(Plan.FiveBase.Intelligence) ~= 0 then
			if Npc.PropertyMgr.Intelligence < tonumber(Plan.FiveBase.Intelligence) then return false end
		end
		if tonumber(Plan.FiveBase.Luck) ~= 0 then
			if Npc.PropertyMgr.Luck < tonumber(Plan.FiveBase.Luck) then return false end
		end
		local SkillType = CS.XiaWorld.g_emNpcSkillType
		if tonumber(Plan.Skill.Mining) ~= 0 then
			if Npc.PropertyMgr.SkillData:GetSkillLevel(SkillType.Mining) < tonumber(Plan.Skill.Mining) then return false end
		end
		if tonumber(Plan.Skill.SocialContact) ~= 0 then
			if Npc.PropertyMgr.SkillData:GetSkillLevel(SkillType.SocialContact) < tonumber(Plan.Skill.SocialContact) then return false end
		end
		if tonumber(Plan.Skill.Fight) ~= 0 then
			if Npc.PropertyMgr.SkillData:GetSkillLevel(SkillType.Fight) < tonumber(Plan.Skill.Fight) then return false end
		end
		if tonumber(Plan.Skill.Farming) ~= 0 then
			if Npc.PropertyMgr.SkillData:GetSkillLevel(SkillType.Farming) < tonumber(Plan.Skill.Farming) then return false end
		end
		if tonumber(Plan.Skill.Art) ~= 0 then
			if Npc.PropertyMgr.SkillData:GetSkillLevel(SkillType.Art) < tonumber(Plan.Skill.Art) then return false end
		end
		if tonumber(Plan.Skill.Qi) ~= 0 then
			if Npc.PropertyMgr.SkillData:GetSkillLevel(SkillType.Qi) < tonumber(Plan.Skill.Qi) then return false end
		end
		if tonumber(Plan.Skill.Building) ~= 0 then
			if Npc.PropertyMgr.SkillData:GetSkillLevel(SkillType.Building) < tonumber(Plan.Skill.Building) then return false end
		end
		if tonumber(Plan.Skill.Cooking) ~= 0 then
			if Npc.PropertyMgr.SkillData:GetSkillLevel(SkillType.Cooking) < tonumber(Plan.Skill.Cooking) then return false end
		end
		if tonumber(Plan.Skill.DouFa) ~= 0 then
			if Npc.PropertyMgr.SkillData:GetSkillLevel(SkillType.DouFa) < tonumber(Plan.Skill.DouFa) then return false end
		end
		if tonumber(Plan.Skill.Manual) ~= 0 then
			if Npc.PropertyMgr.SkillData:GetSkillLevel(SkillType.Manual) < tonumber(Plan.Skill.Manual) then return false end
		end
		if tonumber(Plan.Skill.Medicine) ~= 0 then
			if Npc.PropertyMgr.SkillData:GetSkillLevel(SkillType.Medicine) < tonumber(Plan.Skill.Medicine) then return false end
		end
		if tonumber(Plan.Skill.DanQi) ~= 0 then
			if Npc.PropertyMgr.SkillData:GetSkillLevel(SkillType.DanQi) < tonumber(Plan.Skill.DanQi) then return false end
		end
		local FeatureList = Npc.PropertyMgr.FeatureList
		for _, PlanFeature in pairs(Plan.List) do
			local HaveFeature = false
			for _, Feature in pairs(FeatureList) do
				if PlanFeature == Feature.DisplayName then HaveFeature = true end
			end
			if not HaveFeature then return false end
		end
		return true
	elseif Npc.EnemyType == CS.XiaWorld.Fight.g_emEnemyType.Attacker then
		if Plan.Type ~= "Enemy" then return false end
		if Npc.PropertyMgr.Practice.Gong.DisplayName ~= Plan.Gong_text then return false end
		if tonumber(Plan.Stage_Index) == 4 then
			if Npc.PropertyMgr.Practice.CurStage.Level ~= 12 then return false end
		elseif tonumber(Plan.Stage_Index) >= 0 and tonumber(Plan.Stage_Index) <= 3 then
			local GongStateLevel = Npc.PropertyMgr.Practice.GongStateLevel
			if GongStateLevel == CS.XiaWorld.g_emGongStageLevel.Qi then
				if tonumber(Plan.Stage_Index) > 0 then return false end
			end
			if GongStateLevel == CS.XiaWorld.g_emGongStageLevel.Dan1 then
				if tonumber(Plan.Stage_Index) > 1 then return false end
			end
			if GongStateLevel == CS.XiaWorld.g_emGongStageLevel.Dan2 then
				if tonumber(Plan.Stage_Index) > 2 then return false end
			end
			if GongStateLevel == CS.XiaWorld.g_emGongStageLevel.God then
				if tonumber(Plan.Stage_Index) > 3 then return false end
			end
		else
			return false
		end
		if Npc.MaxLing < tonumber(Plan.Ling) then return false end
		return true
	end
	return false
end

function TalentAlarm_Window:AddPlan(tbPlan, iPlanID)
	if iPlanID == -1 then
		local Item = self.list:AddItemFromPool()
		Item:GetChild("PlanName").text = tbPlan.PlanName
		table.insert(Plans, tbPlan)
	else
		Plans[iPlanID] = tbPlan
	end
	self:OnShowUpdate()
end

function TalentAlarm_Window:OnShown()
	self.list:RemoveChildrenToPool()
	local i = 1
	for i = 1, #Plans do
		local Item = self.list:AddItemFromPool()
		Item:GetChild("PlanName").text = Plans[i].PlanName
		local Btn_Edit = Item:GetChild("Btn_Edit")
		Btn_Edit.data = i
		Btn_Edit.onClick:Clear()
		Btn_Edit.onClick:Add(function(context)
			self:EditPlan(context)
		end)
		local Btn_Delete = Item:GetChild("Btn_Delete")
		Btn_Delete.data = i
		Btn_Delete.onClick:Clear()
		Btn_Delete.onClick:Add(function(context)
			self:RemovePlan(context)
		end)
		i = i + 1
	end
	local LunHui = self:GetChild("LunHui")
	LunHui.selected = CheckComeNpc
end

function TalentAlarm_Window:EditPlan(context)
	local Index = context.sender.data
	if Plans[Index].Type == "Joiner" then
		local Filter_Joiner = GameMain:GetMod("Windows"):GetWindow("TalentAlarm_Window_Filter_Joiner")
		Filter_Joiner:SetPlan(Plans[Index], Index)
		Filter_Joiner:Show()
		self:Hide()
	else
		local Filter_Enemy = GameMain:GetMod("Windows"):GetWindow("TalentAlarm_Window_Filter_Enemy")
		Filter_Enemy:SetPlan(Plans[Index], Index)
		Filter_Enemy:Show()
		self:Hide()
	end
end

function TalentAlarm_Window:RemovePlan(context)
	table.remove(Plans, context.sender.data)
	self:OnShown()
end

function TalentAlarm_Window:GetPlanCount()
	local Count = 0
	for _, v in pairs(Plans) do
		Count = Count + 1
	end
	return Count
end

function TalentAlarm_Window:GetData()
	return Plans, CheckComeNpc
end

function TalentAlarm_Window:SetData(tbData, bCheckComeNpc)
	Plans = tbData or {}
	CheckComeNpc = bCheckComeNpc
end

function TalentAlarm_Window:OnHide()
	local LunHui = self:GetChild("LunHui")
	CheckComeNpc = LunHui.selected
end