--姜家集村民
--普通
x007007_g_XinFaData = {
	[0] = {1,2,3,4,5,6,55,72},
	[1] = {7,8,9,10,11,12,56,73},
	[2] = {13,14,15,16,17,18,57,74},
	[3] = {19,20,21,22,23,24,58,75},
	[4] = {25,26,27,28,29,30,59,76},
	[5] = {31,32,33,34,35,36,60,77},
	[6] = {37,38,39,40,41,42,61,78},
	[7] = {43,44,45,46,47,48,62,79},
	[8] = {49,50,51,52,53,54,63,80},
	[9] = {0,0,0,0,0,0,0,0},
	[10] = {64,65,66,67,68,69,70,71},
	[11] = {81,82,83,84,85,86,87,88},
	[12] = {89,90,91,92,93,94,95,96},--新增鬼谷
}
--**********************************
--事件交互入口
--**********************************
function x007007_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"  姜家集在闹盗贼呢！")
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
	--峨眉技能异常修复 2019-11-21 20:50:14 逍遥子
	--旧心法数据
	local nOldMenpai = GetMenPai(sceneId,selfId)
	local XinFaLevel = {}
	for i = 1,8 do
        if HaveXinFa(sceneId,selfId,x007007_g_XinFaData[nOldMenpai][i]) > 0 then
            XinFaLevel[i] = LuaFnGetXinFaLevel(sceneId,selfId,x007007_g_XinFaData[nOldMenpai][i])
		else
			if i < 7 then
                XinFaLevel[i] = 1
            else
                XinFaLevel[i] = 0
            end
        end
    end
	local nHave286 = HaveSkill(sceneId,selfId,286)
	local nHave287 = HaveSkill(sceneId,selfId,287)
	local nHave288 = HaveSkill(sceneId,selfId,288)
	local nHave289 = HaveSkill(sceneId,selfId,289)
	local nHave290 = HaveSkill(sceneId,selfId,290)
	
	LuaFnJoinMenpai(sceneId, selfId, selfId, nOldMenpai)
--	新心法数据
	LuaFnSetXinFaLevel(sceneId,selfId,x007007_g_XinFaData[nOldMenpai][1],XinFaLevel[1])
	LuaFnSetXinFaLevel(sceneId,selfId,x007007_g_XinFaData[nOldMenpai][2],XinFaLevel[2])
	LuaFnSetXinFaLevel(sceneId,selfId,x007007_g_XinFaData[nOldMenpai][3],XinFaLevel[3])
	LuaFnSetXinFaLevel(sceneId,selfId,x007007_g_XinFaData[nOldMenpai][4],XinFaLevel[4])
	LuaFnSetXinFaLevel(sceneId,selfId,x007007_g_XinFaData[nOldMenpai][5],XinFaLevel[5])
	LuaFnSetXinFaLevel(sceneId,selfId,x007007_g_XinFaData[nOldMenpai][6],XinFaLevel[6])
    if XinFaLevel[7] >= 1 then
	    LuaFnSetXinFaLevel(sceneId,selfId,x007007_g_XinFaData[nOldMenpai][7],XinFaLevel[7])
    end
    if XinFaLevel[8] >= 1 then
	    LuaFnSetXinFaLevel(sceneId,selfId,x007007_g_XinFaData[nOldMenpai][8],XinFaLevel[8])
    end
	if nHave286 > 0 then
		AddSkill(sceneId,selfId,286)
	end
	if nHave287 > 0 then
		AddSkill(sceneId,selfId,287)
	end
	if nHave288 > 0 then
		AddSkill(sceneId,selfId,288)
	end
	if nHave289 > 0 then
		AddSkill(sceneId,selfId,289)
	end
	if nHave290 > 0 then
		AddSkill(sceneId,selfId,290)
	end
end
