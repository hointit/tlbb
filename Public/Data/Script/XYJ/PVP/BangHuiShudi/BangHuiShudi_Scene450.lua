--属地战役
--by.焚尽铅华  仅供娱乐交流
x195005_g_ScriptId = 195005
x195005_QXFSBuff = {112,42};		--无敌,禁传,禁技能
function x195005_OnCharacterTimer( sceneId, objId, dataId, uTime )
	if sceneId == 450 then
		local QXFSLs1 = GetTodayWeek();
		if QXFSLs1 ~= 3 and QXFSLs1 ~= 6 then
			return
		end
		x195005_QXFSOnTimeScene( sceneId )
	end
		
		
		
end

function x195005_QXFSOnTimeScene( sceneId )
	local QXFSJSFag = LuaFnGetCopySceneData_Param( sceneId, 4 );
	if QXFSJSFag > 0 then
		return
	end
	local QXFSSelfId = {};
	local QXFSGuId = {};
	local QXFSSceneNum = LuaFnGetCopyScene_HumanCount( sceneId )
	if QXFSSceneNum > 0 then
		QXFSSceneNum = QXFSSceneNum-1;
		for i=0,QXFSSceneNum do
			local QXFSLs1 = LuaFnGetCopyScene_HumanObjId( sceneId, i )
			if QXFSLs1 ~= -1 then
				tinsert(QXFSSelfId,QXFSLs1);
				local QXFSLs2 = LuaFnGetGUID( sceneId, QXFSLs1);
				if QXFSLs2 then
					tinsert(QXFSGuId,QXFSLs2);
				end
			end
		end
	end
	local QXFSMaxSelf = getn(QXFSSelfId);
	local QXFSMaxGuid = getn(QXFSGuId);
	if QXFSMaxSelf ~= QXFSMaxGuid then					--不会出现这种情况,写上也无妨,场景闹鬼,缺ID或缺身份证 直接返回  八秒后再次获取
		return
	end
	----------内部检测,混进来的通通送机票
	local QXFSTeamAB = {};
	for i=11,22 do
		local lsid = LuaFnGetCopySceneData_Param( sceneId, i );
		tinsert(QXFSTeamAB,lsid);
	end
	if QXFSMaxGuid > 0 then
		for i=1,QXFSMaxGuid do
			local lsid = QXFSGuId[i];
			local lsbj = 0;
			for j = 1,12 do
				lsid1 = QXFSTeamAB[j];
				if lsid1 == lsid then
					lsbj =1;
					break
				end
			end
			if lsbj == 0 then
				LuaFnGmKillObj( sceneId, QXFSSelfId[i], QXFSSelfId[i]);
			end
		end
	end
	----------内部检测,混进来的通通送机票
	local QXFSFag1 = LuaFnGetCopySceneData_Param( sceneId, 2 );
	if QXFSFag1 == 0 then
		if QXFSMaxSelf > 0 then
			for _,QXFSKill in QXFSSelfId do
				LuaFnGmKillObj( sceneId, QXFSKill, QXFSKill);
			end
		end
		return
	end
	local QXFSOnSceneMaxTime = LuaFnGetCopySceneData_Param( sceneId, 6 );
	if QXFSOnSceneMaxTime == 0 then
		return
	end
	local QXFSDqTime = LuaFnGetCurrentTime();
	--把这步写上吧,避免定位类物品没禁这几个场景  加的进场记录   定位类全写好禁止,这步可写到进场前 会方便好多!!!
	local QXFSFag2 = LuaFnGetCopySceneData_Param( sceneId, 8 );
	if QXFSFag2 < 4 then
		local QXFSDqTime2 = QXFSOnSceneMaxTime-QXFSDqTime;
		if QXFSDqTime2 < 0 then
			LuaFnSetCopySceneData_Param( sceneId, 8,4 )
			return
		end
		if QXFSMaxGuid > 3 then
			local QXFSTab1 = {};
			local QXFSTab2 = {};
			for i=11,16 do
				local QXFSLs3 = LuaFnGetCopySceneData_Param( sceneId, i );
				tinsert(QXFSTab1,QXFSLs3);
			end
			for i=17,22 do
				local QXFSLs3 = LuaFnGetCopySceneData_Param( sceneId, i );
				tinsert(QXFSTab2,QXFSLs3);
			end
			local QXFSWbStr = "";
			if QXFSFag2 == 0 then
				LuaFnSetCopySceneData_Param( sceneId, 8,QXFSFag2+1 );
				local QXFSTS = "#H战场提示#W:第一支队伍已进场,开始信息初始化";
				MonsterTalk(sceneId, -1, "", QXFSTS );
				return
			end
			if QXFSFag2 == 1 then
				local OneGuid = QXFSGuId[1];
				local LsMin,LsMax,QXFSFags,QXFSCamp = 1,6,1,333;
				for i=1,12 do
					local lsid = QXFSTeamAB[i]
					if lsid == OneGuid then
						if i > 6 then
							LsMin = 7;
							LsMax = 12;
							QXFSFags = 2;
							QXFSCamp = 444;
						end
						for j = LsMin,LsMax do
							local QXFSGuls = QXFSTeamAB[j];
							local QXFSSelf = LuaFnGuid2ObjId(sceneId,QXFSGuls);
							if QXFSSelf and QXFSSelf ~= -1 then
								SetUnitCampID(sceneId, QXFSSelf, QXFSSelf, QXFSCamp);
							end
							QXFSWbStr=QXFSWbStr..QXFSGuls.."\n";
						end
						break
					end
				end
				if QXFSWbStr ~= "" then
					local QXFSWb1 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_Scene.txt","a");
					if QXFSWb1 then
						write(QXFSWb1,QXFSWbStr);
						closefile(QXFSWb1);
						LuaFnSetCopySceneData_Param( sceneId, 8,QXFSFag2+1 )
						LuaFnSetCopySceneData_Param( sceneId, 27,QXFSFags );
					end
					local QXFSTS = "#H战场提示#W:第一支队伍信息初始化完成,即将检测执行第二支队伍信息";
					MonsterTalk(sceneId, -1, "", QXFSTS );
					return
				end
				return
			end
			if QXFSFag2 == 2 then
				if QXFSMaxGuid > 7 then
					LuaFnSetCopySceneData_Param( sceneId, 8,QXFSFag2+1 );
					local QXFSTS = "#H战场提示#W:准备执行第二支队伍信息初始化";
					MonsterTalk(sceneId, -1, "", QXFSTS );
					return
				end
				local QXFSTS = "#H战场提示#W:第二支队伍还未进场,距离最后进场时间还剩#H"..QXFSDqTime2.."#W秒,逾期则作弃权处理";
				MonsterTalk(sceneId, -1, "", QXFSTS );
				return
			end
			if QXFSFag2 == 3 then
				local QXFSLs3 = LuaFnGetCopySceneData_Param( sceneId, 27 );
				local LsMin,LsMax,QXFSCamp = 7,12,444;
				local QXFSFagt = 0;
				if QXFSLs3 == 2 then
					LsMin = 1;
					LsMax = 6
					QXFSCamp = 333;
				end
				for _,QXFS in QXFSGuId do
					if QXFS == QXFSTeamAB[LsMin] then
						for i = LsMin,LsMax do
							local lsid = QXFSTeamAB[i]
							local QXFSSelf = LuaFnGuid2ObjId(sceneId,lsid);
							if QXFSSelf and QXFSSelf ~= -1 then
								SetUnitCampID(sceneId, QXFSSelf, QXFSSelf, QXFSCamp);
							end
							QXFSWbStr=QXFSWbStr..lsid.."\n";
						end
						break
					end
				end
				if QXFSWbStr ~= "" then
					local QXFSWb1 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_Scene.txt","a");
					if QXFSWb1 then
						write(QXFSWb1,QXFSWbStr);
						closefile(QXFSWb1);
						LuaFnSetCopySceneData_Param( sceneId, 8,QXFSFag2+1 )
					end
					local QXFSTS = "#H战场提示#W:比赛即将开始,请做好战斗准备!!";
					MonsterTalk(sceneId, -1, "", QXFSTS );
					return
				end
				local QXFSTS = "#H战场提示#W:第二支队伍信息初始化失败,即将重试!!";
				MonsterTalk(sceneId, -1, "", QXFSTS );
				return
			end
		end
		return
	end
	local QXFSCC = LuaFnGetCopySceneData_Param( sceneId, 3 );
	local QXFSFag3 = LuaFnGetCopySceneData_Param( sceneId, 9 );
	if QXFSFag3 == 0 then
		local QXFSDqTime2 = QXFSOnSceneMaxTime-QXFSDqTime;
		if QXFSDqTime2 < 0 or QXFSMaxSelf > 7 then
			LuaFnSetCopySceneData_Param( sceneId, 9,1 )
			if QXFSMaxSelf > 0 then
				local QXFSTS = "#H战场提示#W:#H准备#W进入战斗状态,请双方做好准备!!!";
				MonsterTalk(sceneId, -1, "", QXFSTS );
			end
			return
		else
			if QXFSMaxSelf > 0 then
				local QXFSTS = "#H战场提示#W:对手未进场,距离最后进场时间还剩#H%d秒#W,逾期则作弃权处理,战场人员切勿擅自离场,否则作弃权处理";
				QXFSTS = format(QXFSTS,QXFSDqTime2);
				MonsterTalk(sceneId, -1, "", QXFSTS );
			end
			return
		end
		return
	end
	if QXFSFag3 == 1 then
		LuaFnSetCopySceneData_Param( sceneId, 9,2 )
		if QXFSMaxSelf > 0 then
			for _,Myself in QXFSSelfId do
				if Myself then
					x195005_QXFSQKBuff( sceneId,Myself );
				end
			end
			local QXFSDqTime1 = LuaFnGetCopySceneData_Param( sceneId, 7 );
			local QXFSDqTime2 = QXFSDqTime1-QXFSDqTime;
			local QXFSTS = "#H战场提示#W:比赛正式开始,距离战斗结束时间还剩#H%d秒#W,如果仅剩一方人员,则提前结束,如时间到未分胜负,则以人数多一方胜,人数一样,则以评分高一分胜,评分也一样,系统随机一方胜!系统未判定胜负前离场,均视为弃权处理!";
			QXFSTS = format(QXFSTS,QXFSDqTime2);
			MonsterTalk(sceneId, -1, "", QXFSTS );
		end
		return
	end
	if QXFSFag3 == 2 then
		local QXFSDqTime1 = LuaFnGetCopySceneData_Param( sceneId, 7 );
		local QXFSDqTime2 = QXFSDqTime1-QXFSDqTime;
		local QXFSAzuselfid,QXFSBzuselfif;
		local QXFSAANum,QXFSBBNum = 0,0;
		if QXFSMaxGuid > 0 then
			for i=1,12 do
				lsid = QXFSTeamAB[i];
				if lsid and lsid > 0 then
					local QXFSSelf = LuaFnGuid2ObjId(sceneId,lsid);
					if QXFSSelf and QXFSSelf ~= -1 then
						local QXFSVal = LuaFnIsObjValid( sceneId, QXFSSelf );
						local QXFSScr = LuaFnIsCanDoScriptLogic( sceneId, QXFSSelf );
						if QXFSVal == 1 and QXFSScr == 1 then
							if i < 7 then
								QXFSAANum=QXFSAANum+1;
							else
								QXFSBBNum=QXFSBBNum+1;
							end
						end
					end
				end
			end
		end
		if QXFSDqTime2 >= 0 then
			local QXFSParamNum;
			if QXFSAANum > 0 and QXFSBBNum == 0 then
				QXFSParamNum = 23;
			elseif QXFSAANum == 0 and QXFSBBNum > 0 then
				QXFSParamNum = 25;
			elseif QXFSAANum == 0 and QXFSBBNum == 0 then
				QXFSParamNum = 9999;
			end
			if QXFSParamNum then
				for _,QXFS in QXFSSelfId do
					if QXFS then
						x195005_QXFSSetBuff( sceneId,QXFS );
					end
				end
				if QXFSCC == 1 then
					x195005_QXFSJieSuan11( sceneId,QXFSParamNum )
					return
				elseif QXFSCC == 2 then
					x195005_QXFSJieSuan22( sceneId,QXFSParamNum )
					return
				elseif QXFSCC == 4 then
					x195005_QXFSJieSuan44( sceneId,QXFSParamNum )
					return
				elseif QXFSCC == 8 then
					x195005_QXFSJieSuan88( sceneId,QXFSParamNum )
					return
				else
					return
				end
			else
				local QXFSTS = "#H战场提示#W:距离战斗结束时间还剩#H%d秒#W,如果仅剩一方人员,则提前结束,如时间到未分胜负,则以人数多一方胜,人数一样,则以评分高一分胜,评分也一样,系统随机一方胜!系统未判定胜负前离场,均视为弃权处理!";
				QXFSTS = format(QXFSTS,QXFSDqTime2);
				MonsterTalk(sceneId, -1, "", QXFSTS );
				return
			end
		else
			local QXFSParamNum;
			if QXFSAANum > QXFSBBNum then
				QXFSParamNum = 23;
			elseif QXFSAANum < QXFSBBNum then
				QXFSParamNum = 25;
			elseif QXFSAANum == QXFSBBNum then
				local QXFSZf1 = LuaFnGetCopySceneData_Param( sceneId, 24 );
				local QXFSZf2 = LuaFnGetCopySceneData_Param( sceneId, 26 );
				if QXFSZf1 > QXFSZf2 then
					QXFSParamNum = 23;
				elseif QXFSZf1 < QXFSZf2 then
					QXFSParamNum = 25;
				elseif QXFSZf1 == QXFSZf2 then
					local QXFSRandom = random(2);
					if QXFSRandom == 1 then
						QXFSParamNum = 23;
					else
						QXFSParamNum = 25;
					end
				end
			end
			if not QXFSParamNum then
				QXFSParamNum = 9999;
			end
			for _,QXFS in QXFSSelfId do
				if QXFS then
					x195005_QXFSSetBuff( sceneId,QXFS );
				end
			end
			if QXFSCC == 1 then
				x195005_QXFSJieSuan11( sceneId,QXFSParamNum )
				return
			elseif QXFSCC == 2 then
				x195005_QXFSJieSuan22( sceneId,QXFSParamNum )
				return
			elseif QXFSCC == 4 then
				x195005_QXFSJieSuan44( sceneId,QXFSParamNum )
				return
			elseif QXFSCC == 8 then
				x195005_QXFSJieSuan88( sceneId,QXFSParamNum )
				return
			else
				return
			end
		end
		return
	end

	if QXFSFag3 == 3 then
		for i = 2,27 do
			LuaFnSetCopySceneData_Param( sceneId, i,0 );
		end
		if QXFSMaxSelf > 0 then
			for _,CS in QXFSSelfId do
				if CS then
					x195005_QXFSOnSceneQuit( sceneId,CS );
				end
			end
		end
		return
	end
end
function x195005_QXFSGetOne( sceneId )
	local QXFSTab = {};
	local NilStr = "-2\n##\n-2\n";
	local QXFSOp = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_1.txt","r");
	if QXFSOp then
		for i=1,9 do
			local Line = read(QXFSOp,"*l");
			if not Line or Line == "" then
				break
			end
			tinsert(QXFSTab,Line);
		end
		closefile(QXFSOp);
	else
		for i = 1,9 do
			if i == 2 and i == 5 and i == 8 then
				QXFSTab[i] = "##";
			else
				QXFSTab[i] = "-2";
			end
		end
	end
	local QXFSMax = getn(QXFSTab);
	if QXFSMax ~= 9 then
		for i = 1,9 do
			if i == 2 and i == 5 and i == 8 then
				QXFSTab[i] = "##";
			else
				QXFSTab[i] = "-2";
			end
		end
	end
	return QXFSTab
end
function x195005_QXFSJieSuan11( sceneId,QXFSNum )
	LuaFnSetCopySceneData_Param( sceneId, 4,1 )
	local QXFSNew = "";
	local QXFSFag = 0;
	local QXFSTab = {};
	local QXFSWin,QXFSLose = "","";
	if QXFSNum == 9999 then
		QXFSFag=1;
	else
		local TeamGuid1,TeamGuid2 = 0,0;
		if QXFSNum == 23 then
			TeamGuid1 = LuaFnGetCopySceneData_Param( sceneId, 23 );
			TeamGuid2 = LuaFnGetCopySceneData_Param( sceneId, 25 );
		elseif QXFSNum == 25 then
			TeamGuid1 = LuaFnGetCopySceneData_Param( sceneId, 25 );
			TeamGuid2 = LuaFnGetCopySceneData_Param( sceneId, 23 );
		end
		local QXFSOp = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_2.txt","r");
		if QXFSOp then
			for i=1,8 do
				local Line = read(QXFSOp,"*l");
				if not Line or Line == "" then
					break
				end
				tinsert(QXFSTab,Line);
			end
			closefile(QXFSOp)
		else
			QXFSFag=1;
		end
		local QXFSMax = getn(QXFSTab);
		if QXFSMax == 8 then
			if QXFSTab[3] == tostring(TeamGuid1) then
				for i=1,3 do
					QXFSNew=QXFSNew..QXFSTab[i].."\n";
				end
				QXFSWin = QXFSTab[2];
			elseif QXFSTab[7] == tostring(TeamGuid1) then
				for i=5,7 do
					QXFSNew=QXFSNew..QXFSTab[i].."\n";
				end
				QXFSWin = QXFSTab[6];
			else
				QXFSNew = "-1\n##\n-1\n";
			end
			if QXFSTab[3] == tostring(TeamGuid2) then
				for i=1,3 do
					QXFSNew=QXFSNew..QXFSTab[i].."\n";
				end
				QXFSLose = QXFSTab[2];
			elseif QXFSTab[7] == tostring(TeamGuid2) then
				for i=5,7 do
					QXFSNew=QXFSNew..QXFSTab[i].."\n";
				end
				QXFSLose = QXFSTab[6];
			else
				QXFSNew = QXFSNew.."-1\n##\n-1\n";
			end
		else
			QXFSFag =1;
		end
	end
	if QXFSFag == 1 then
		QXFSNew = "-1\n##\n-1\n-1\n##\n-1\n";
	end
	local QXFSTab1 = x195005_QXFSGetOne( sceneId )
	for i =7,9 do
		QXFSNew=QXFSNew..QXFSTab1[i].."\n";
	end
	local QXFSWb = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_1.txt","wb")
	if QXFSWb then
		write(QXFSWb,QXFSNew);
		closefile(QXFSWb)
	end
	LuaFnSetCopySceneData_Param( sceneId, 9,3 )
	LuaFnSetCopySceneData_Param( sceneId, 4,0 )
	if QXFSWin ~= "" and QXFSWin ~= "" then
		local DSTR = format("恭喜%s帮会的代表队获得了冠军,%s帮会略输一筹获得亚军!",QXFSWin,QXFSLose)
		AddGlobalCountNews(sceneId,DSTR);
	end
end
function x195005_QXFSJieSuan22( sceneId,QXFSNum )
	LuaFnSetCopySceneData_Param( sceneId, 4,1 )
	local QXFSNew = "";
	local QXFSFag = 0;
	local QXFSTab = {};
	local QXFSWin = "";
	if QXFSNum == 9999 then
		QXFSFag=1;
	else
		local TeamGuid1 = 0;
		if QXFSNum == 23 then
			TeamGuid1 = LuaFnGetCopySceneData_Param( sceneId, 23 );
		elseif QXFSNum == 25 then
			TeamGuid1 = LuaFnGetCopySceneData_Param( sceneId, 25 );
		end
		local QXFSOp = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_3.txt","r");
		if QXFSOp then
			for i=1,8 do
				local Line = read(QXFSOp,"*l");
				if not Line or Line == "" then
					break
				end
				tinsert(QXFSTab,Line);
			end
			closefile(QXFSOp)
		else
			QXFSFag=1;
		end
		local QXFSMax = getn(QXFSTab);
		if QXFSMax == 8 then
			if QXFSTab[3] == tostring(TeamGuid1) then
				for i=1,3 do
					QXFSNew=QXFSNew..QXFSTab[i].."\n";
				end
				QXFSWin = QXFSTab[2];
			elseif QXFSTab[7] == tostring(TeamGuid1) then
				for i=5,7 do
					QXFSNew=QXFSNew..QXFSTab[i].."\n";
				end
				QXFSWin = QXFSTab[6];
			else
				QXFSNew = "-1\n##\n-1\n";
			end
		else
			QXFSFag =1;
		end
	end
	if QXFSFag == 1 then
		QXFSNew = "-1\n##\n-1\n";
	end
	local QXFSTab1 = x195005_QXFSGetOne( sceneId )
	local QXFSNew1 = "";
	for i =1,6 do
		QXFSNew1=QXFSNew1..QXFSTab1[i].."\n";
	end
	QXFSNew1=QXFSNew1..QXFSNew;
	local QXFSWb = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_1.txt","wb")
	if QXFSWb then
		write(QXFSWb,QXFSNew1);
		closefile(QXFSWb)
	end
	LuaFnSetCopySceneData_Param( sceneId, 9,3 )
	LuaFnSetCopySceneData_Param( sceneId, 4,0 )
	if QXFSWin ~= "" then
		local DSTR = format("恭喜%s帮会的代表队获得了季军!",QXFSWin)
		AddGlobalCountNews(sceneId,DSTR);
	end
end
function x195005_QXFSJieSuan44( sceneId,QXFSNum )
	LuaFnSetCopySceneData_Param( sceneId, 4,1 )
	local QXFSNew,QXFSNew1 = "","";
	local QXFSFag1,QXFSFag2 = 0,0;
	local QXFSTab = {};
	local QXFSWin,QXFSLose = "","";
	if QXFSNum == 9999 then
		QXFSFag1 = 1;
		QXFSFag2 = 1;
	else
		local TeamGuid1,TeamGuid2 = 0,0;
		if QXFSNum == 23 then
			TeamGuid1 = LuaFnGetCopySceneData_Param( sceneId, 23 );
			TeamGuid2 = LuaFnGetCopySceneData_Param( sceneId, 25 );
		elseif QXFSNum == 25 then
			TeamGuid1 = LuaFnGetCopySceneData_Param( sceneId, 25 );
			TeamGuid2 = LuaFnGetCopySceneData_Param( sceneId, 23 );
		end
		local QXFSOp = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_4.txt","r");
		if QXFSOp then
			while QXFSTab do
				local Line = read(QXFSOp,"*l");
				if not Line or Line == "" then
					break
				end
				tinsert(QXFSTab,Line);
			end
			closefile(QXFSOp);
		else
			QXFSFag1 = 1;
			QXFSFag2 = 1;
		end
		local QXFSMax = getn(QXFSTab);
		if QXFSMax >= 3 then
			local bj = 0;
			for i=3,QXFSMax,4 do
				if QXFSTab[i] == tostring(TeamGuid1) then
					bj = i;
					break
				end
			end
			if bj > 0 then
				QXFSNew=QXFSTab[bj-2].."\n"..QXFSTab[bj-1].."\n"..QXFSTab[bj].."\n";
				QXFSWin=QXFSTab[bj-1];
			else
				QXFSFag1 = 1;
			end
			bj = 0;
			for i=3,QXFSMax,4 do
				if QXFSTab[i] == tostring(TeamGuid2) then
					bj = i;
					break
				end
			end
			if bj > 0 then
				QXFSNew1=QXFSTab[bj-2].."\n"..QXFSTab[bj-1].."\n"..QXFSTab[bj].."\n";
				QXFSLose=QXFSTab[bj-1];
			else
				QXFSFag2 =1;
			end
		else
			QXFSFag1 = 1;
			QXFSFag2 =1;
		end
	end
	if QXFSFag1 == 1 then
		QXFSNew="-1\n##\n-1\n";
	end
	if QXFSFag2 == 1 then
		QXFSNew1="-1\n##\n-1\n";
	end
	local QXFSWb1 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_2.txt","a");
	if QXFSWb1 then
		write(QXFSWb1,QXFSNew);
		closefile(QXFSWb1);
	end
	local QXFSWb2 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_3.txt","a");
	if QXFSWb2 then
		write(QXFSWb2,QXFSNew1);
		closefile(QXFSWb2);
	end
	LuaFnSetCopySceneData_Param( sceneId, 9,3 )
	LuaFnSetCopySceneData_Param( sceneId, 4,0 )
	if QXFSWin ~= "" and QXFSLose ~= "" then
		local str = format("恭喜%s帮会的代表队获得胜利,进入冠亚军之争,%s#W帮派代表队略输一筹,进入竞争季军列!!",QXFSWin,QXFSLose)
		AddGlobalCountNews(sceneId,str);
	end
end
function x195005_QXFSJieSuan88( sceneId,QXFSNum )
	LuaFnSetCopySceneData_Param( sceneId, 4,1 )
	local QXFSNew = "";
	local QXFSFag1 = 0;
	local QXFSTab = {};
	local QXFSWin = "";
	if QXFSNum == 9999 then
		QXFSFag1 = 1;
	else
		local TeamGuid1 = 0;
		if QXFSNum == 23 then
			TeamGuid1 = LuaFnGetCopySceneData_Param( sceneId, 23 );
		elseif QXFSNum == 25 then
		elseif QXFSNum == 25 then
			TeamGuid1 = LuaFnGetCopySceneData_Param( sceneId, 25 );
		end
		local QXFSOp = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_5.txt","r");
		if QXFSOp then
			while QXFSTab do
				local Line = read(QXFSOp,"*l");
				if not Line or Line == "" then
					break
				end
				tinsert(QXFSTab,Line);
			end
			closefile(QXFSOp);
		else
			QXFSFag1 = 1;
		end
		local QXFSMax = getn(QXFSTab);
		if QXFSMax >= 3 then
			local bj = 0;
			for i=3,QXFSMax,4 do
				if QXFSTab[i] == tostring(TeamGuid1) then
					bj = i;
					break
				end
			end
			if bj > 0 then
				QXFSNew=QXFSTab[bj-2].."\n"..QXFSTab[bj-1].."\n"..QXFSTab[bj].."\n";
				QXFSWin=QXFSTab[bj-1];
			else
				QXFSFag1 = 1;
			end
		else
			QXFSFag1 =1;
		end
	end
	if QXFSFag1 == 1 then
		QXFSNew="-1\n##\n-1\n";
	end
	local QXFSWb1 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_4.txt","a");
	if QXFSWb1 then
		write(QXFSWb1,QXFSNew);
		closefile(QXFSWb1);
	end
	LuaFnSetCopySceneData_Param( sceneId, 9,3 )
	LuaFnSetCopySceneData_Param( sceneId, 4,0 )
	if QXFSWin ~= "" then
		local str = format("恭喜%s帮会的代表队获得胜利,进入四强",QXFSWin)
		AddGlobalCountNews(sceneId,str);
	end
end
function x195005_QXFSSetBuff( sceneId,selfId )
	for _,QXFSBuff in x195005_QXFSBuff do
		local QXFSLs1 = LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, QXFSBuff);
		if QXFSLs1 ~= 1 then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, QXFSBuff, 0 );
		end
	end
end
function x195005_QXFSQKBuff( sceneId,selfId )
	for _,QXFSBuff in x195005_QXFSBuff do
		local QXFSLs1 = LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, QXFSBuff);
		if QXFSLs1 == 1 then
			LuaFnCancelSpecificImpact(sceneId,selfId,QXFSBuff)
		end
	end
end
function x195005_QXFSOnSceneQuit( sceneId,selfId )
	for _,QXFSBuff in x195005_QXFSBuff do
		local QXFSLs1 = LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, QXFSBuff);
		if QXFSLs1 == 1 then
			LuaFnCancelSpecificImpact(sceneId,selfId,QXFSBuff)
		end
	end
	local QXFSLsX = random(266,288);
	local QXFSLsZ = random(227,240);
	NewWorld(sceneId,selfId,1,QXFSLsX,QXFSLsZ)
end

