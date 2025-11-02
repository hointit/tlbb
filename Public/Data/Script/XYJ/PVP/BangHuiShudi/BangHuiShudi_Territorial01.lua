--==================================
--群雄封赏
--by.焚尽铅华  仅供娱乐交流
--逍遥子后期优化处理
--==================================
x195001_g_ScriptId = 195001

--此四个场景要把定位,传送之类都禁了,虽然内部有检测 但最好是禁止定位与传送进去
--八进四 四进二 二进一 用1号场
--八进四 四进二 争第三名 用2号场
--八进四 用3号场
--八进四 用4号场
x195001_QXFSSceneTab = {"449","450","451","452"};
x195001_QXFSSceneTabs = {449,450,451,452}
x195001_QXFSSceneTab1 = {"432","421","537"};				--属地场景
x195001_QXFSSceneTab2 = {"汗血岭","昆仑福地","圣火宫"}
x195001_QXFSJgTime = 3*60;				--战场情况间隙  三分钟
x195001_QXFSJgTime1 = 10*60;			--战场情况间隙  +七分钟
x195001_QXFSJgTime2 = 60;				--对战表生成后无队进场 十分钟结束后延迟一分钟 自动执行弃权处理
x195001_Ty = 3;					--周三
x195001_Tz = 6;					--周六
----------------------以上为  清空之前记录的时间  有记录则清空一次,无记录则返回,这个时间设长点无妨
x195001_T1 = 0;					--周三,周六零晨
x195001_T2 = 0;					--周三,周六零晨
x195001_T3 = 14;					--周三,周六15点整
x195001_T4 = 58;					--周三,周六15点整
----------------------以上为  清空之前记录的时间  有记录则清空一次,无记录则返回,这个时间设长点无妨
x195001_T5 = 15;					--周三,周六15点
x195001_T6 = 0;					--周三,周六15点5分至8分
x195001_T7 = 3;					--周三,周六15点5分至8分
----------------------以上时间 为报名提示 三分钟  每分钟一次  提示三至四次
x195001_T8 = 15;					--周三,周六15点
x195001_T9 = 10;					--周三,周六15点10分
----------------------以上为报名正式开始公告  
x195001_Ta = 15;					--周三,周六15点
x195001_Tb = 26;					--周三,周六15点26分
----------------------以上为报名截止公告  
x195001_Tc = 15;					--周三,周六15点
x195001_Td = 30;					--周三,周六15点30分
x195001_Te = 16;					--周三,周六15点
x195001_Tf = 30;					--周三,周六15点30分
----------------------以上为比赛时间范围  即包含 八进四,四进二,二进一 领取属地等等 设置的时间范围
--实际结束时间以场况快慢为标准   

function x195001_OnDefaultEvent(sceneId,selfId)

end
function x195001_OnCharacterTimer( sceneId, objId, dataId, uTime )
	if sceneId == 1 then
		local QXFSLs1 = GetTodayWeek();
		if QXFSLs1 ~= x195001_Ty and QXFSLs1 ~= x195001_Tz then
			return
		end
		local QXFSHour	 = GetHour();--小时
		local QXFSMinute = GetMinute();--分钟
		local QXFSLs2 = x195001_QXFSGetActivityTime(sceneId,x195001_T1,x195001_T2,x195001_T3,x195001_T4,QXFSHour,QXFSMinute);
		if QXFSLs2 == 1 then
			x195001_QXFSGuiLing(sceneId);
			return
		end
		QXFSLs2 = x195001_QXFSGetActivityTime(sceneId,x195001_T5,x195001_T6,x195001_T5,x195001_T7,QXFSHour,QXFSMinute);
		if QXFSLs2 == 1 then
			AddGlobalCountNews(sceneId,"属地争夺赛将在15:10~15:25开启报名,有意的群雄请在该时间内由帮主或副帮主带代表队进行报名");
			return
		end
		QXFSLs2 = x195001_QXFSGetActivityTime(sceneId,x195001_T8,x195001_T9,x195001_T8,x195001_T9,QXFSHour,QXFSMinute);
		if QXFSLs2 == 1 then
			AddGlobalCountNews(sceneId,"属地争夺赛代表队报名进行中...");
			return
		end
		QXFSLs2 = x195001_QXFSGetActivityTime(sceneId,x195001_Ta,x195001_Tb,x195001_Ta,x195001_Tb,QXFSHour,QXFSMinute);
		if QXFSLs2 == 1 then
			AddGlobalCountNews(sceneId,"属地争夺报名截止,四分钟后开始八强进四强的对战表");
			return
		end
		QXFSLs2 = x195001_QXFSGetActivityTime(sceneId,x195001_Tc,x195001_Td,x195001_Te,x195001_Tf,QXFSHour,QXFSMinute);
		if QXFSLs2 == 1 then
			x195001_QXFSVsIng( sceneId );
			return
		end
		return
	end
end
function x195001_QXFSEightVs( sceneId,MaxTime)
	local QXFSTab3 = {};
	local QXFSOp = openfile("./XYD_DataBase/QunXiongFengShang/QunXiongFengShang_Grade.txt","r");
	if QXFSOp then
		local QXFSLine;
		for i=1,8 do
			QXFSLine = read(QXFSOp,"*l");
			QXFSTab3[i]=x195001_QXFSFgStr( sceneId, QXFSLine );
		end
		closefile(QXFSOp);
	end
	local QXFSTeamTab = {};
	local QXFSKongTab = {};
	for QXFSLs1,QXFSLs2 in QXFSTab3 do
		if QXFSLs2 then
			if QXFSLs2[1] ~= "-1" then
				tinsert(QXFSTeamTab,QXFSLs1);
			else
				tinsert(QXFSKongTab,QXFSLs1);
			end
		else
			x195001_QXFSError( sceneId,5555);
			return
		end
	end
	local QXFSMax01 = getn(QXFSTeamTab);
	local QXFSMax02 = getn(QXFSKongTab);
	if QXFSMax01 == 0 then
		x195001_QXFSError( sceneId,9999);
		AddGlobalCountNews(sceneId,"属地争夺战因没代表队报名,提前结束,特此通告!!");
		return
	end
	local EightStr,FourStr = "","";
	local QXFSTab5 = {};
	if QXFSMax02 == 0 then
		local QXFSLs3,QXFSLs4 = 1,2
		for i=1,4 do
			local QXFSFag1 = QXFSTab3[QXFSLs3];
			local QXFSFag2 = QXFSTab3[QXFSLs4];
			if QXFSFag1[1] ~= "-1" and QXFSFag2[1] ~= "-1" then
				EightStr = EightStr..QXFSFag1[1].."\n"..QXFSFag1[2].."\n"..QXFSFag1[4].."\n"..x195001_QXFSSceneTab[i].."\n"..QXFSFag2[1].."\n"..QXFSFag2[2].."\n"..QXFSFag2[4].."\n"..x195001_QXFSSceneTab[i].."\n";
				tinsert(QXFSTab5,QXFSFag1[2]);
				tinsert(QXFSTab5,QXFSFag2[2]);
			elseif QXFSFag1[1] == "-1" and QXFSFag2[1] == "-1" then
				FourStr = FourStr.."-1\n##\n-1\n";
			elseif QXFSFag1[1] ~= "-1" and QXFSFag2[1] == "-1" then
				FourStr = FourStr..QXFSFag1[1].."\n"..QXFSFag1[2].."\n"..QXFSFag1[4].."\n";
			elseif QXFSFag1[1] == "-1" and QXFSFag2[1] ~= "-1" then
				FourStr = FourStr..QXFSFag2[1].."\n"..QXFSFag2[2].."\n"..QXFSFag2[4].."\n";
			end
			QXFSLs3 =QXFSLs3+2;
			QXFSLs4 =QXFSLs4+2;
		end
	else
		local QXFSLK = 1;
		local QXFSLKTab = {};
		if QXFSMax01 > QXFSMax02 then
			QXFSLK = QXFSMax02;
			QXFSLKTab = QXFSTeamTab;
		else
			QXFSLK = QXFSMax01;
			QXFSLKTab = QXFSKongTab;
		end
		for i = 1,QXFSLK do
			local QXFSLs3 = QXFSTeamTab[i];
			local QXFSLs4 = QXFSKongTab[i];
			local QXFSFag1 = QXFSTab3[QXFSLs3];
			local QXFSFag2 = QXFSTab3[QXFSLs4];
			if QXFSFag1[1] ~= "-1" and QXFSFag2[1] ~= "-1" then
				EightStr = EightStr..QXFSFag1[1].."\n"..QXFSFag1[2].."\n"..QXFSFag1[4].."\n"..x195001_QXFSSceneTab[i].."\n"..QXFSFag2[1].."\n"..QXFSFag2[2].."\n"..QXFSFag2[4].."\n"..x195001_QXFSSceneTab[i].."\n";
				tinsert(QXFSTab5,QXFSFag1[2]);
				tinsert(QXFSTab5,QXFSFag2[2]);
			elseif QXFSFag1[1] == "-1" and QXFSFag2[1] == "-1" then
				FourStr = FourStr.."-1\n##\n-1\n";
			elseif QXFSFag1[1] ~= "-1" and QXFSFag2[1] == "-1" then
				FourStr = FourStr..QXFSFag1[1].."\n"..QXFSFag1[2].."\n"..QXFSFag1[4].."\n";
			elseif QXFSFag1[1] == "-1" and QXFSFag2[1] ~= "-1" then
				FourStr = FourStr..QXFSFag2[1].."\n"..QXFSFag2[2].."\n"..QXFSFag2[4].."\n";
			end
		end
		if QXFSLK < 4 then
			local QXFSLK0 = QXFSLK+1;
			local QXFSLK1 = QXFSLK+1;
			local QXFSLK2 = QXFSLK1+1;
			for i = QXFSLK0,4 do
				local QXFSLs3 = QXFSLKTab[QXFSLK1];
				local QXFSLs4 = QXFSLKTab[QXFSLK2];
				local QXFSFag1 = QXFSTab3[QXFSLs3];
				local QXFSFag2 = QXFSTab3[QXFSLs4];
				if QXFSFag1[1] ~= "-1" and QXFSFag2[1] ~= "-1" then
					EightStr = EightStr..QXFSFag1[1].."\n"..QXFSFag1[2].."\n"..QXFSFag1[4].."\n"..x195001_QXFSSceneTab[i].."\n"..QXFSFag2[1].."\n"..QXFSFag2[2].."\n"..QXFSFag2[4].."\n"..x195001_QXFSSceneTab[i].."\n";
					tinsert(QXFSTab5,QXFSFag1[2]);
					tinsert(QXFSTab5,QXFSFag2[2]);
				elseif QXFSFag1[1] == "-1" and QXFSFag2[1] == "-1" then
					FourStr = FourStr.."-1\n##\n-1\n";
				elseif QXFSFag1[1] ~= "-1" and QXFSFag2[1] == "-1" then
					FourStr = FourStr..QXFSFag1[1].."\n"..QXFSFag1[2].."\n"..QXFSFag1[4].."\n";
				elseif QXFSFag1[1] == "-1" and QXFSFag2[1] ~= "-1" then
					FourStr = FourStr..QXFSFag2[1].."\n"..QXFSFag2[2].."\n"..QXFSFag2[4].."\n";
				end
				QXFSLK1 =QXFSLK1+2;
				QXFSLK2 =QXFSLK2+2;
			end
		end
	end
	local QXFSDqTime = LuaFnGetCurrentTime();
	local QXFSMaxTab = getn(QXFSTab5);
	if QXFSMaxTab == 0 then
		if FourStr ~= "" then
			local QXFSWb2 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_4.txt","wb");
			if QXFSWb2 then
				write(QXFSWb2,FourStr);
				closefile(QXFSWb2);
			end
		else
			x195001_QXFSError( sceneId,1006);
			return
		end
		local QXFSNewStr="eight\n"..QXFSDqTime.."\n"..QXFSDqTime.."\n"..QXFSDqTime.."\n";
		local QXFSWb3 = openfile("./XYD_DataBase/QunXiongFengShang/ZhanChangInfo.txt","wb");
		if QXFSWb3 then
			write(QXFSWb3,QXFSNewStr);
			closefile(QXFSWb3);
		end
		AddGlobalCountNews(sceneId,"八进四中的队伍全部轮空,系统即将进入四强配战表");
		return
	end
	if FourStr ~= "" then
		local QXFSWb4 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_4.txt","wb");
		if QXFSWb4 then
			write(QXFSWb4,FourStr);
			closefile(QXFSWb4);
		end
	end
	if EightStr ~= "" then
		local QXFSWb5 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_5.txt","wb");
		if QXFSWb5 then
			write(QXFSWb5,EightStr);
			closefile(QXFSWb5);
		end
	else
		x195001_QXFSError( sceneId,1007);
		return
	end
	local QXFSDqTime1 = QXFSDqTime + x195001_QXFSJgTime;
	local QXFSDqTime2 = QXFSDqTime + x195001_QXFSJgTime1;
	local QXFSNewStr="eight\n"..QXFSDqTime.."\n"..QXFSDqTime1.."\n"..QXFSDqTime2.."\n";
	local QXFSWb6 = openfile("./XYD_DataBase/QunXiongFengShang/ZhanChangInfo.txt","wb");
	if QXFSWb6 then
		write(QXFSWb6,QXFSNewStr);
		closefile(QXFSWb6);
	end
	local QXFSWb7 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_Scene.txt","wb");
	if QXFSWb7 then
		closefile(QXFSWb7);
	end
	QXFSNewStr = "";
	for i = 1,QXFSMaxTab do
		local QXFSScene = x195001_QXFSSceneTabs[i]
		if QXFSScene then
			LuaFnSetCopySceneData_Param( QXFSScene, 5,QXFSDqTime );
			LuaFnSetCopySceneData_Param( QXFSScene, 6,QXFSDqTime1 );
			LuaFnSetCopySceneData_Param( QXFSScene, 7,QXFSDqTime2 );
			LuaFnSetCopySceneData_Param( QXFSScene, 2,1 )
		end
		QXFSNewStr=QXFSNewStr..QXFSTab5[i]..",,";
	end
	AddGlobalCountNews(sceneId,"请以下帮派:#r"..QXFSNewStr.."三分钟内进场,逾期或进去再出来判定为弃权处理,其他八强队轮空自动进入四强候选,等待八强战果!!");
end
--eight
function x195001_QXFSFourVs( sceneId,MaxTime)
	local QXFSTab = {};
	local QXFSOp1 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_4.txt","r");
	if QXFSOp1 then
		for i=1,12 do
			local QXFSLine = read(QXFSOp1,"*l");
			if not QXFSLine or QXFSLine == "" then
				break
			end
			tinsert(QXFSTab,QXFSLine);
		end
		closefile(QXFSOp1);
	end
	local QXFSDqTime = LuaFnGetCurrentTime();
	local QXFSMaxTab = getn(QXFSTab);
	if QXFSMaxTab ~= 12 then
		if QXFSDqTime <= MaxTime then
			return
		else
			for i = QXFSMaxTab+1,12 do
				local tinserttab = mod(i,3);
				if tinserttab == 1 or tinserttab == 2 then
					QXFSTab[i]="-1";
				elseif tinserttab == 0 then
					QXFSTab[i]="##";
				end
			end
		end
	end
	local QXFSTeamTab = {};
	local QXFSKongTab = {};
	for i=1,12,3 do
		if QXFSTab[i] ~= "-1" then
			tinsert(QXFSTeamTab,i);
		else
			tinsert(QXFSKongTab,i);
		end
	end
	local QXFSMax01 = getn(QXFSTeamTab);
	local QXFSMax02 = getn(QXFSKongTab);
	local FourStr,TwoStrWin,TwoStrLose = "","","";
	local QXFSTab2 = {};
	if QXFSMax02 == 2 then
		for i=1,2 do
			local QXFSA = QXFSTeamTab[i];
			local QXFSB = QXFSKongTab[i];
			TwoStrWin = TwoStrWin..QXFSTab[QXFSA].."\n"..QXFSTab[QXFSA+1].."\n"..QXFSTab[QXFSA+2].."\n";
			TwoStrLose = TwoStrLose.."-1\n##\n-1\n";
		end
	else
		local QXFSA = 1;
		local QXFSB = 4
		for i=1,2 do
			if QXFSTab[QXFSA] ~= "-1" and QXFSTab[QXFSB] ~= "-1" then
				FourStr = FourStr..QXFSTab[QXFSA].."\n"..QXFSTab[QXFSA+1].."\n"..QXFSTab[QXFSA+2].."\n"..x195001_QXFSSceneTab[i].."\n"..QXFSTab[QXFSB].."\n"..QXFSTab[QXFSB+1].."\n"..QXFSTab[QXFSB+2].."\n"..x195001_QXFSSceneTab[i].."\n";
				tinsert(QXFSTab2,QXFSTab[QXFSA+1]);
				tinsert(QXFSTab2,QXFSTab[QXFSB+1]);
			elseif QXFSTab[QXFSA] == "-1" and QXFSTab[QXFSB] == "-1" then
				TwoStrWin = TwoStrWin.."-1\n##\n-1\n";
				TwoStrLose = TwoStrLose.."-1\n##\n-1\n";
			elseif QXFSTab[QXFSA] ~= "-1" and QXFSTab[QXFSB] == "-1" then
				TwoStrWin = TwoStrWin..QXFSTab[QXFSA].."\n"..QXFSTab[QXFSA+1].."\n"..QXFSTab[QXFSA+2].."\n";
				TwoStrLose = TwoStrLose.."-1\n##\n-1\n";
			elseif QXFSTab[QXFSA] == "-1" and QXFSTab[QXFSB] ~= "-1" then
				TwoStrWin = TwoStrWin..QXFSTab[QXFSB].."\n"..QXFSTab[QXFSB+1].."\n"..QXFSTab[QXFSB+2].."\n";
				TwoStrLose = TwoStrLose.."-1\n##\n-1\n";
			end
			QXFSA = QXFSA+6;
			QXFSB = QXFSB+6;
		end
	end
	QXFSMaxTab = getn(QXFSTab2);
	if QXFSMaxTab == 0 then
		if TwoStrWin ~= "" then
			local QXFSWb1 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_2.txt","wb");
			if QXFSWb1 then
				write(QXFSWb1,TwoStrWin);
				closefile(QXFSWb1);
			end
		else
			x195001_QXFSError( sceneId,1001);
			return
		end
		if TwoStrLose ~= "" then
			local QXFSWb2 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_3.txt","wb");
			if QXFSWb2 then
				write(QXFSWb2,TwoStrLose);
				closefile(QXFSWb2);
			end
		else
			x195001_QXFSError( sceneId,1002);
			return
		end
		local QXFSNewStr = "four\n"..QXFSDqTime.."\n"..QXFSDqTime.."\n"..QXFSDqTime.."\n";
		local QXFSWb3 = openfile("./XYD_DataBase/QunXiongFengShang/ZhanChangInfo.txt","wb");
		if QXFSWb3 then
			write(QXFSWb3,QXFSNewStr);
			closefile(QXFSWb3);
		end
		AddGlobalCountNews(sceneId,"四进二中的队伍全部轮空,系统即将进入冠亚季军配战表");
		return
	end
	if TwoStrWin ~= "" then
		local QXFSWb4 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_2.txt","wb");
		if QXFSWb4 then
			write(QXFSWb4,TwoStrWin);
			closefile(QXFSWb4);
		end
	end
	if TwoStrLose ~= "" then
		local QXFSWb5 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_3.txt","wb");
		if QXFSWb5 then
			write(QXFSWb5,TwoStrLose);
			closefile(QXFSWb5);
		end
	end
	if FourStr ~= "" then
		local QXFSWb6 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_4.txt","wb");
		if QXFSWb6 then
			write(QXFSWb6,FourStr);
			closefile(QXFSWb6);
		end
	else
		x195001_QXFSError( sceneId,1003);
		return
	end
	local QXFSDqTime1 = QXFSDqTime + x195001_QXFSJgTime;
	local QXFSDqTime2 = QXFSDqTime + x195001_QXFSJgTime1;
	local QXFSNewStr="four\n"..QXFSDqTime.."\n"..QXFSDqTime1.."\n"..QXFSDqTime2.."\n";
	local QXFSWb8 = openfile("./XYD_DataBase/QunXiongFengShang/ZhanChangInfo.txt","wb");
	if QXFSWb8 then
		write(QXFSWb8,QXFSNewStr);
		closefile(QXFSWb8);
	end
	local QXFSWb7 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_Scene.txt","wb");
	if QXFSWb7 then
		closefile(QXFSWb7);
	end
	QXFSNewStr = "";
	for i = 1,QXFSMaxTab do
		local QXFSScene = x195001_QXFSSceneTabs[i]
		if QXFSScene then
			LuaFnSetCopySceneData_Param( QXFSScene, 5,QXFSDqTime );
			LuaFnSetCopySceneData_Param( QXFSScene, 6,QXFSDqTime1 );
			LuaFnSetCopySceneData_Param( QXFSScene, 7,QXFSDqTime2 );
			LuaFnSetCopySceneData_Param( QXFSScene, 2,1 )
		end
		QXFSNewStr=QXFSNewStr..QXFSTab2[i]..",,";
	end
	AddGlobalCountNews(sceneId,"请以下帮派:#r"..QXFSNewStr.."三分钟内进场,逾期或进去再出来判定为弃权处理,其他四强队轮空自动进入冠亚季军候选,等待四强战果!!");
end
--four
function x195001_QXFSTwoVs( sceneId,MaxTime)
	local QXFSTab = {};
	local QXFSOp1 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_2.txt","r");
	if QXFSOp1 then
		for i=1,6 do
			local QXFSLine = read(QXFSOp1,"*l");
			if not QXFSLine or QXFSLine == "" then
				break
			end
			tinsert(QXFSTab,QXFSLine);
		end
		closefile(QXFSOp1);
	end
	local QXFSTab1 = {};
	local QXFSOp2 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_3.txt","r");
	if QXFSOp2 then
		for i=1,6 do
			local QXFSLine = read(QXFSOp2,"*l");
			if not QXFSLine or QXFSLine == "" then
				break
			end
			tinsert(QXFSTab1,QXFSLine);
		end
		closefile(QXFSOp2);
	end
	local QXFSDqTime = LuaFnGetCurrentTime();
	local QXFSMaxWin = getn(QXFSTab);
	if QXFSMaxWin ~= 6 then
		if QXFSDqTime <= MaxTime then
			return
		else
			for i = QXFSMaxWin+1,6 do
				local tinserttab = mod(i,3);
				if tinserttab == 1 or tinserttab == 2 then
					QXFSTab[i] = "-1";
				elseif tinserttab == 0 then
					QXFSTab[i] = "##";
				end
			end
		end
	end
	local QXFSMaxLose = getn(QXFSTab1);
	if QXFSMaxLose ~= 6 then
		if QXFSDqTime <= MaxTime then
			return
		else
			for i = QXFSMaxLose+1,6 do
				local tinserttab = mod(i,3);
				if tinserttab == 1 or tinserttab == 2 then
					QXFSTab1[i] = "-1";
				elseif tinserttab == 0 then
					QXFSTab1[i] = "##";
				end
			end
		end
	end
	local TwoWinStr,TopStr,TwoLoseStr = "","","";
	local FjthTab3 = {};
	local QXFSTab4 = {};
	if QXFSTab[1] ~= "-1" and QXFSTab[4] ~= "-1" then
		TwoWinStr = TwoWinStr..QXFSTab[1].."\n"..QXFSTab[2].."\n"..QXFSTab[3].."\n"..x195001_QXFSSceneTab[1].."\n"..QXFSTab[4].."\n"..QXFSTab[5].."\n"..QXFSTab[6].."\n"..x195001_QXFSSceneTab[1].."\n";
		tinsert(FjthTab3,QXFSTab[2]);
		tinsert(FjthTab3,QXFSTab[5]);
		TopStr = "-2\n##\n-2\n-2\n##\n-2\n";
	elseif QXFSTab[1] == "-1" and QXFSTab[4] == "-1" then
		TopStr = "-1\n##\n-1\n-1\n##\n-1\n";
	elseif QXFSTab[1] ~= "-1" and QXFSTab[4] == "-1" then
		TopStr = QXFSTab[1].."\n"..QXFSTab[2].."\n"..QXFSTab[3].."\n-1\n##\n-1\n";
	elseif QXFSTab[1] == "-1" and QXFSTab[4] ~= "-1" then
		TopStr = QXFSTab[4].."\n"..QXFSTab[5].."\n"..QXFSTab[6].."\n-1\n##\n-1\n";
	end
	if QXFSTab1[1] ~= "-1" and QXFSTab1[4] ~= "-1" then
		TwoLoseStr = TwoLoseStr..QXFSTab1[1].."\n"..QXFSTab1[2].."\n"..QXFSTab1[3].."\n"..x195001_QXFSSceneTab[2].."\n"..QXFSTab1[4].."\n"..QXFSTab1[5].."\n"..QXFSTab1[6].."\n"..x195001_QXFSSceneTab[2].."\n";
		tinsert(QXFSTab4,QXFSTab1[2]);
		tinsert(QXFSTab4,QXFSTab1[5]);
		TopStr = TopStr.."-2\n##\n-2\n"
	elseif QXFSTab1[1] == "-1" and QXFSTab1[4] == "-1" then
		TopStr = TopStr.."-1\n##\n-1\n"
	elseif QXFSTab1[1] ~= "-1" and QXFSTab1[4] == "-1" then
		TopStr = TopStr..QXFSTab1[1].."\n"..QXFSTab1[2].."\n"..QXFSTab1[3].."\n";
	elseif QXFSTab1[1] == "-1" and QXFSTab1[4] ~= "-1" then
		TopStr = TopStr..QXFSTab1[4].."\n"..QXFSTab1[5].."\n"..QXFSTab1[6].."\n";
	end
	if TopStr ~= "" then
		local QXFSWb1 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_1.txt","wb");
		if QXFSWb1 then
			write(QXFSWb1,TopStr);
			closefile(QXFSWb1);
		end
	else
		x195001_QXFSError( sceneId,1008);
		return
	end
	local QXFSMaxTab3 = getn(FjthTab3);
	local QXFSMaxTab4 = getn(QXFSTab4);
	if QXFSMaxTab3 == 0 and QXFSMaxTab4 == 0 then
		local QXFSNewStr = "top1\n"..QXFSDqTime.."\n"..QXFSDqTime.."\n"..QXFSDqTime.."\n";
		local QXFSWb2 = openfile("./XYD_DataBase/QunXiongFengShang/ZhanChangInfo.txt","wb");
		if QXFSWb2 then
			write(QXFSWb2,QXFSNewStr);
			closefile(QXFSWb2);
		end
		AddGlobalCountNews(sceneId,"冠亚季军中的队伍全部轮空,系统即将进入前三甲选择属地权");
		return
	end
	local QXFSDqTime1 = QXFSDqTime + x195001_QXFSJgTime;
	local QXFSDqTime2 = QXFSDqTime + x195001_QXFSJgTime1;
	if QXFSMaxTab3 > 0 then
		if TwoWinStr ~= "" then
			local QXFSWb3 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_2.txt","wb");
			if QXFSWb3 then
				write(QXFSWb3,TwoWinStr);
				closefile(QXFSWb3);
			end
			LuaFnSetCopySceneData_Param( 449, 5,QXFSDqTime );
			LuaFnSetCopySceneData_Param( 449, 6,QXFSDqTime1 );
			LuaFnSetCopySceneData_Param( 449, 7,QXFSDqTime2 );
			LuaFnSetCopySceneData_Param( 449, 2,1 )
			local QXFSTongGao = "";
			for i=1,QXFSMaxTab3 do
				QXFSTongGao=QXFSTongGao..FjthTab3[i];
			end
			AddGlobalCountNews(sceneId,"请以下帮派代表队:#r"..QXFSTongGao.."三分钟内进场进行冠亚军之争,逾期或进去再出来判定为弃权处理");
		else
			x195001_QXFSError( sceneId,1009);
		end
	end
	if QXFSMaxTab4 > 0 then
		if TwoLoseStr ~= "" then
			local QXFSWb4 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_3.txt","wb");
			if QXFSWb4 then
				write(QXFSWb4,TwoLoseStr);
				closefile(QXFSWb4);
			end
			LuaFnSetCopySceneData_Param( 450, 5,QXFSDqTime );
			LuaFnSetCopySceneData_Param( 450, 6,QXFSDqTime1 );
			LuaFnSetCopySceneData_Param( 450, 7,QXFSDqTime2 );
			LuaFnSetCopySceneData_Param( 450, 2,1 )
			local QXFSTongGao = "";
			for i=1,QXFSMaxTab4 do
				QXFSTongGao=QXFSTongGao..FjthTab4[i];
			end
			AddGlobalCountNews(sceneId,"请以下帮派代表队:#r"..QXFSTongGao.."三分钟内进场进行季军之争,逾期或进去再出来判定为弃权处理");
		else
			x195001_QXFSError( sceneId,1010);
		end
	end
	local QXFSNewStr="two\n"..QXFSDqTime.."\n"..QXFSDqTime1.."\n"..QXFSDqTime2.."\n";
	local QXFSWb5 = openfile("./XYD_DataBase/QunXiongFengShang/ZhanChangInfo.txt","wb");
	if QXFSWb5 then
		write(QXFSWb5,QXFSNewStr);
		closefile(QXFSWb5);
	end
	local QXFSWb6 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_Scene.txt","wb");
	if QXFSWb6 then
		closefile(QXFSWb6);
	end
end
--two
function x195001_QXFSTop1( sceneId,MaxTime)
	local QXFSTab = {};
	local QXFSOp = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_1.txt","r")
	if QXFSOp then
		for i=1,9 do
			local QXFSLine = read(QXFSOp,"*l");
			if not QXFSLine or QXFSLine == "" then
				break
			end
			tinsert(QXFSTab,QXFSLine);
		end
		closefile(QXFSOp);
	end
	local QXFSMaxTab = getn(QXFSTab);
	if QXFSMaxTab ~= 9 then
		x195001_QXFSError( sceneId,1013);
		return
	end
	local QXFSFag;
	local QXFSNewTab = {};
	for i=1,9 do
		if QXFSTab[i] == "-2" then
			QXFSNewTab[i] = "-1";
			QXFSFag = 1;
		else
			QXFSNewTab[i] = QXFSTab[i];
		end
	end
	local QXFSDqTime = LuaFnGetCurrentTime();
	if QXFSFag and QXFSDqTime <= MaxTime then
		return
	end
	local QXFSNewStrss = "";
	for i=1,9 do
		QXFSNewStrss=QXFSNewStrss..QXFSNewTab[i].."\n";
	end
	local QXFSWb = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_1.txt","wb")
	if QXFSWb then
		write(QXFSWb,QXFSNewStrss)
		closefile(QXFSWb);
	end
	local QXFSNewStr = "top1\n";
	local QXFSDqTime1 = QXFSDqTime + x195001_QXFSJgTime;
	local QXFSDqTime2 = QXFSDqTime + x195001_QXFSJgTime;
	QXFSNewStr=QXFSNewStr..QXFSDqTime.."\n"..QXFSDqTime1.."\n"..QXFSDqTime2.."\n";
	local QXFSWb1 = openfile("./XYD_DataBase/QunXiongFengShang/ZhanChangInfo.txt","wb")
	if QXFSWb1 then
		write(QXFSWb1,QXFSNewStr);
		closefile(QXFSWb1);
	end
	AddGlobalCountNews(sceneId,"领土争夺赛结束,一分钟后开始冠军选择属地,限时三分钟,如代表队队长逾期不选择,则系统随机属地!");
end
function x195001_QXFSTop2( sceneId,MaxTime)
	local QXFSTab = {};
	local QXFSOp = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_1.txt","r");
	if QXFSOp then
		for i=1,9 do
			local QXFSLine = read(QXFSOp,"*l");
			if not QXFSLine or QXFSLine == "" then
				break
			end
			tinsert(QXFSTab,QXFSLine);
		end
		closefile(QXFSOp);
	end
	local QXFSDqTime = LuaFnGetCurrentTime();
	local QXFSMaxTab = getn(QXFSTab);
	if QXFSMaxTab ~= 9 then
		x195001_QXFSError( sceneId,1014);
		return
	end
	local QXFSFag = QXFSTab[3];
	local QXFSFag1;
	for QXFSLs0,QXFSLs1 in x195001_QXFSSceneTab1 do
		if QXFSLs1 == QXFSFag then
			QXFSFag1 = QXFSLs0;
			break
		end
	end
	local QXFSscenename = "";
	local QXFSNewStr = "top2\n"
	if not QXFSFag1 then
		if QXFSDqTime <= MaxTime then
			return
		else
			local QXFSLs2 = random(3);
			QXFSTab[3] = x195001_QXFSSceneTab1[QXFSLs2];
			QXFSscenename = x195001_QXFSSceneTab2[QXFSLs2];
			local QXFSNewStr1 = "";
			for i=1,9 do
				QXFSNewStr1 = QXFSNewStr1..QXFSTab[i].."\n";
			end
			local QXFSWb1 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_1.txt","wb");
			if QXFSWb1 then
				write(QXFSWb1,QXFSNewStr1);
				closefile(QXFSWb1);
			end
		end
	else
		QXFSscenename = x195001_QXFSSceneTab2[QXFSFag1];
	end
	
	local QXFSDqTime1 = QXFSDqTime + x195001_QXFSJgTime;
	local QXFSDqTime2 = QXFSDqTime + x195001_QXFSJgTime;
	QXFSNewStr=QXFSNewStr..QXFSDqTime.."\n"..QXFSDqTime1.."\n"..QXFSDqTime2.."\n";
	local QXFSWb2 = openfile("./XYD_DataBase/QunXiongFengShang/ZhanChangInfo.txt","wb")
	if QXFSWb2 then
		write(QXFSWb2,QXFSNewStr);
		closefile(QXFSWb2);
	end
	AddGlobalCountNews(sceneId,"逾期未领属地,系统随机亚军的属地为:"..QXFSscenename..",即将开始亚军与季军属地分配!");
end
function x195001_QXFSTop3( sceneId,MaxTime)
	local QXFSTab = {};
	local QXFSOp = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_1.txt","r");
	if QXFSOp then
		for i=1,9 do
			local QXFSLine = read(QXFSOp,"*l");
			if not QXFSLine or QXFSLine == "" then
				break
			end
			tinsert(QXFSTab,QXFSLine);
		end
		closefile(QXFSOp);
	end
	local QXFSDqTime = LuaFnGetCurrentTime();
	local QXFSMaxTab = getn(QXFSTab);
	if QXFSMaxTab ~= 9 then
		x195001_QXFSError( sceneId,1015);
		return
	end
	local QXFSFag = QXFSTab[6];
	local QXFSFag1;
	for QXFSLs0,QXFSLs1 in x195001_QXFSSceneTab1 do
		if QXFSLs1 == QXFSFag then
			QXFSFag1 = QXFSLs0;
			break
		end
	end
	local QXFSscenename1,QXFSscenename2 = "","";
	if not QXFSFag1 then
		if QXFSDqTime <= MaxTime then
			return
		else
			local QXFSTab1 = {};
			local QXFSTab2 = {};
			for QXFS0,QXFS in x195001_QXFSSceneTab1 do
				if QXFS ~= QXFSTab[3] then
					tinsert(QXFSTab1,QXFS);
					tinsert(QXFSTab2,x195001_QXFSSceneTab2[QXFS0]);
				end
			end
			if getn(QXFSTab1) == 0 or getn(QXFSTab1) == 3 then
				x195001_QXFSError( sceneId,1016);
				return
			end
			local QXFSLs2 = random(2);
			local QXFSLs3;
			if QXFSLs2 == 1 then
				QXFSLs3 = 2;
			else
				QXFSLs3 = 1;
			end
			QXFSTab[6] = QXFSTab1[QXFSLs2];
			QXFSTab[9] = QXFSTab1[QXFSLs3];
			QXFSscenename1 = QXFSTab2[QXFSLs2];
			QXFSscenename2 = QXFSTab2[QXFSLs3];
			local QXFSNewStr1 = "";
			for i=1,9 do
				QXFSNewStr1 = QXFSNewStr1..QXFSTab[i].."\n";
			end
			local QXFSWb1 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_1.txt","wb");
			if QXFSWb1 then
				write(QXFSWb1,QXFSNewStr1);
				closefile(QXFSWb1);
			end
		end
	else
		QXFSscenename1 = x195001_QXFSSceneTab2[QXFSFag1];
		for aa,bb in x195001_QXFSSceneTab1 do
			if bb == QXFSTab[9] then
				QXFSscenename2 = x195001_QXFSSceneTab2[aa];
				break
			end
		end
	end
	local QXFSNewStr = "over\n"
	local QXFSWb2 = openfile("./XYD_DataBase/QunXiongFengShang/ZhanChangInfo.txt","wb")
	if QXFSWb2 then
		write(QXFSWb2,QXFSNewStr);
		closefile(QXFSWb2);
	end
	local QXFSTongGao = "";
	if QXFSTab[4] ~= "-1" and QXFSTab[7] ~= "-1" then
		QXFSTongGao = "逾期未领属地,系统随机亚军的属地为:"..QXFSscenename1..",季军的属地为:"..QXFSscenename2..",本次领地争夺到此圆满结束!!";
	elseif QXFSTab[4] == "-1" and QXFSTab[7] == "-1" then
		QXFSTongGao = "逾期未领属地,亚军与季军因队伍不足或做了逃兵弃权,虚位以待,余下两块领土属于无主之地,本次领地争夺到此圆满结束!!";
	elseif QXFSTab[4] ~= "-1" and QXFSTab[7] == "-1" then
		QXFSTongGao = "逾期未领属地,统随机亚军的属地为:"..QXFSscenename1..",季军因队伍不足或做了逃兵弃权,本次领地争夺到此圆满结束!!";
	elseif QXFSTab[4] == "-1" and QXFSTab[7] ~= "-1" then
		QXFSTongGao = "逾期未领属地,亚军因队伍不足或做了逃兵弃权,季军的属地为:"..QXFSscenename2..",本次领地争夺到此圆满结束!!";
	end
	AddGlobalCountNews(sceneId,QXFSTongGao);
end
function x195001_QXFSVsIng( sceneId )
	local QXFSOver;
	local QXFSTab = {};
	local QXFSOp1 = openfile("./XYD_DataBase/QunXiongFengShang/ZhanChangInfo.txt","r")
	if QXFSOp1 then
		for i=1,4 do
			QXFSOver = read(QXFSOp1,"*l");
			if not QXFSOver or QXFSOver == "" then
				break
			end
			tinsert(QXFSTab,QXFSOver);
		end
		closefile(QXFSOp1);
	end
	local QXFSMaxTab = getn(QXFSTab);
	if QXFSMaxTab == 0 then
		x195001_QXFSEightVs( sceneId);
		return
	end
	local QXFSLs1 = QXFSTab[1];
	if QXFSLs1 == "over" then
		return
	end
	local MaxTime = tonumber(QXFSTab[4]);
	if not MaxTime then
		x195001_QXFSError( sceneId,1011);
		return
	end
	MaxTime=MaxTime+x195001_QXFSJgTime2;
	if QXFSLs1 == "eight" then
		x195001_QXFSFourVs( sceneId,MaxTime);
		return
	elseif QXFSLs1 == "four" then
		x195001_QXFSTwoVs( sceneId,MaxTime);
		return
	elseif QXFSLs1 == "two" then
		x195001_QXFSTop1( sceneId,MaxTime);
		return
	elseif QXFSLs1 == "one" then
		x195001_QXFSTop1( sceneId,MaxTime);
	return
	elseif QXFSLs1 == "top1" then
		x195001_QXFSTop2( sceneId,MaxTime);
		return
	elseif QXFSLs1 == "top2" then
		x195001_QXFSTop3( sceneId,MaxTime);
		return
	else
		x195001_QXFSError( sceneId,1012);
		return
	end
end
function x195001_QXFSGuiLing(sceneId)
	local QXFSFag = 0;
	local QXFSOp0 = openfile("./XYD_DataBase/QunXiongFengShang/ApplyRecord.txt","r");
	if QXFSOp0 then
		local QXFSLs1 = read(QXFSOp0,"*l");
		closefile(QXFSOp0);
		if QXFSLs1 and QXFSLs1 ~= "" then
			QXFSFag = 1;
		end
	else
		QXFSFag = 1;
	end
	if QXFSFag == 0 then
		local QXFSOp1 = openfile("./XYD_DataBase/QunXiongFengShang/ZhanChangInfo.txt","r");
		if QXFSOp1 then
			local QXFSLs1 = read(QXFSOp1,"*l");
			closefile(QXFSOp1);
			if QXFSLs1 and QXFSLs1 ~= "" then
				QXFSFag = 1;
			end
		else
			QXFSFag = 1;
		end
	end
	if QXFSFag == 1 then
	for _,scenenum in x195001_QXFSSceneTab do
		scenenum = tonumber(scenenum);
		if scenenum then
			for i = 2,27 do
				LuaFnSetCopySceneData_Param( scenenum, i,0 );
			end
		end
	end

		local QXFSTab = {
							"./XYD_DataBase/QunXiongFengShang/QunXiongFengShang_Grade.txt",
							"./XYD_DataBase/QunXiongFengShang/TeamInfo_5.txt",
							"./XYD_DataBase/QunXiongFengShang/TeamInfo_4.txt",
							"./XYD_DataBase/QunXiongFengShang/TeamInfo_2.txt",
							"./XYD_DataBase/QunXiongFengShang/TeamInfo_3.txt",
							"./XYD_DataBase/QunXiongFengShang/TeamInfo_1.txt",
							"./XYD_DataBase/QunXiongFengShang/ZhanChangInfo.txt",
							"./XYD_DataBase/QunXiongFengShang/TeamInfo_Scene.txt",
							"./XYD_DataBase/QunXiongFengShang/ApplyRecord.txt",
						};
		for _,QXFSQk in QXFSTab do
			local QXFSWb = openfile(QXFSQk,"wb");
			if QXFSWb then
				closefile(QXFSWb);
			end
		end
		return
	end
end
function x195001_QXFSGetActivityTime(sceneId,Hour01,Minute01,Hour02,Minute02,QXFSHour,QXFSMinute)
	local QXFSActivityTimeFag = 0;
	if Hour01 == Hour02 then
		if (QXFSHour == Hour01) and (QXFSMinute>=Minute01 and QXFSMinute<=Minute02) then
			QXFSActivityTimeFag = 1;
		end
	else
		if QXFSHour == Hour01 then
			if QXFSMinute >= Minute01 then
				QXFSActivityTimeFag = 1;
			end
		elseif QXFSHour == Hour02 then
			if QXFSMinute <= Minute02 then
				QXFSActivityTimeFag = 1;
			end
		elseif QXFSHour > Hour01 and QXFSHour < Hour02 then
			QXFSActivityTimeFag = 1;
		end
	end
	return QXFSActivityTimeFag
end

function x195001_QXFSError( sceneId,errornum)
	local QXFSNewStr = "over\n";
	local QXFSWb1 = openfile("./XYD_DataBase/QunXiongFengShang/ZhanChangInfo.txt","wb");
	if QXFSWb1 then
		write(QXFSWb1,QXFSNewStr);
		closefile(QXFSWb1);
	end
	if errornum ~= 9999 then
		AddGlobalCountNews(sceneId,"错误事项,本次争夺赛执行结束!错误编号:"..tostring(errornum));
	end
end
function x195001_QXFSFgStr( sceneId, Str )
	local QXFSFalse = {"-1","##","-1","-1"};
	if not Str or Str == "" then
		return QXFSFalse
	end
	local QXFSMin,QXFSMax = 1,1;
	local QXFSFag = ",";
	local QXFSNew;
	local QXFSTrue = {};
	for i =1,4 do
		_,QXFSMax = strfind(Str,QXFSFag,QXFSMin)
		if QXFSMax then
			QXFSMax = QXFSMax-1;
			QXFSNew = strsub(Str,QXFSMin,QXFSMax);
			if QXFSNew ~= "" then
				tinsert(QXFSTrue,QXFSNew);
			end
			QXFSMin = QXFSMax+2;
		else
			break
		end
	end
	if getn(QXFSTrue) == 4 then
		return QXFSTrue
	else
		return QXFSFalse
	end
end





