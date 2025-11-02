--属地战役
--by.焚尽铅华  仅供娱乐交流
--逍遥子优化修改
x195002_g_ScriptId = 195002
x195002_QXFSTime0 = 3;				--原是周日,要求换成周三和周六
x195002_QXFSTime1 = 6;				--周六
x195002_QXFSTime2 = 15;				--报名开始时间 15点
x195002_QXFSTime3 = 10;				--报名开始时间 10分
x195002_QXFSTime4 = 15;				--报名结束时间 15点
x195002_QXFSTime5 = 25;				--报名结束时间 25分


x195002_QXFSPingFen = 3500000;		--报名最低评分   六个人评分和
x195002_QXFSLever = 90;				--报名最低等级
x195002_QXFSMenPai = 2;				--限制相同门派,不限把这里改成7即可
x910002_QXFSPingFenId = XYJ_EQUIP_GRADE;		--个人评分ID

x195002_QXFSSceneTab1 = {"432","421","537"};				--属地场景
x195002_QXFSSceneTab2 = {"汗血岭","昆仑福地","圣火宫"}
x195002_QXFSJgTime = 3*60;				--战场情况间隙  三分钟
x195002_QXFSJgTime1 = 10*60;			--战场情况间隙  +七分钟



--报名结束后 过五分钟  核对总评分前八名  并模拟对阵表(不足则轮空)

--对阵表出来后 三分钟后开始进场  每分钟系统提示一次 八进四

--进场时间 三分钟   不够人数 队长不对 超时  等等通通视为弃权  对战双方都没进场 双方弃权 本轮变空   

--进入战场后 可自由离去,但出去后无法再进来 

--对战为七分钟  即加进场三分钟  总用时 十分钟   七分钟后如没分出胜负,按还在战场人数多的一方胜  两方人数一样,评分高一方胜,,人数一样,评分一样,双方淘汰

--对战七分钟内 ,如快速解决对方  即战场还剩一方人员时(切勿擅自离场)  系统会自动判断提前结束胜方并传送出来

--出来后等待其他组结果   如其他组也快速解决对手  则三分钟后 开始四强进场

--规则同八进四

--四进二结果   败组两队争第三名  胜组两队争 一二名   规则同上  弃权则本次争夺领地无选择归属权

--比赛结束后  三分钟后开始第一名选择属地权   限时三分钟 有系统公告  三分钟无选则系统自动随机一块领土

--接着第二名选  规则同上

--第三名无可选权   三块领土  一二名选完  剩下的是第三名

--领土争夺战结束					
function x195002_OnDefaultEvent( sceneId, selfId,targetId )
	x195002_UpdateEventList( sceneId, selfId, targetId )
end


function x195002_UpdateEventList( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText(sceneId,"#{BHSDZ_150310_6}")
		AddNumText( sceneId, x195002_g_ScriptId, "#{BHSDZ_150310_7}", 6, 1000 )
		AddNumText( sceneId, x195002_g_ScriptId, "#{BHSDZ_150310_8}", 6, 2000 )
		AddNumText( sceneId, x195002_g_ScriptId, "#{BHSD_150205_11}", 6, 3000 )
		AddNumText( sceneId, x195002_g_ScriptId, "#{BHSD_150205_12}", 6, 4000 )
		AddNumText( sceneId, x195002_g_ScriptId, "#{BHSDZ_150310_9}", 10, 5000 )
		AddNumText( sceneId, x195002_g_ScriptId, "#{BHSDZ_150310_10}", 11, 6000 )
		AddNumText( sceneId, x195002_g_ScriptId, "#{BHSDZ_150310_11}", 11, 7000 )
		AddNumText( sceneId, x195002_g_ScriptId, "#{BHSD_150205_103}", 11, 8000 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
function x195002_QXFSJianCe( sceneId, selfId, targetId )
		local QXFSLs1 = GetTodayWeek();
		if QXFSLs1 ~= x195002_QXFSTime0 and QXFSLs1 ~= x195002_QXFSTime1 then
			local str = format("    当前并非报名时间，请于#G每日%d:%d~~%d:%d#W前来报名！",x195002_QXFSTime2,x195002_QXFSTime3,x195002_QXFSTime4,x195002_QXFSTime5);
			x195002_Box( sceneId, selfId, targetId, str )
			x195002_Tip(sceneId,selfId,str)
			return 0
		end
		QXFSLs1 = x195002_QXFSGetActivityTime(sceneId,x195002_QXFSTime2,x195002_QXFSTime3,x195002_QXFSTime4,x195002_QXFSTime5);
		if QXFSLs1 ~= 1 then
			local str = format("    当前并非报名时间，请于#G每日%d:%d~~%d:%d#W前来报名！",x195002_QXFSTime2,x195002_QXFSTime3,x195002_QXFSTime4,x195002_QXFSTime5);
			x195002_Box( sceneId, selfId, targetId, str )
			x195002_Tip(sceneId,selfId,str)
			return 0
		end
		QXFSLs1 = GetHumanGuildID(sceneId, selfId);
		if QXFSLs1 == -1 then
			x195002_Box( sceneId, selfId, targetId, "你没有帮派哦" )
			return 0
		end
		local QXFSLs2 = tostring(QXFSLs1)
		QXFSLs1 = GetGuildPos(sceneId,selfId);
		if QXFSLs1 ~= 9 and QXFSLs1 ~= 8 then
			x195002_Box( sceneId, selfId, targetId, "#{BHSDZ_150310_23}" )
			x195002_Tip(sceneId,selfId,"#{BHSDZ_150310_22}")
			return 0
		end
		QXFSLs1 = GetTeamId( sceneId, selfId);
		if QXFSLs1 < 0 then
			x195002_Box( sceneId, selfId, targetId, "#{BHSDZ_150310_23}" )
			x195002_Tip(sceneId,selfId,"#{BHSDZ_150310_22}")
			return 0
		end
		local QXFSOp = openfile("./XYD_DataBase/QunXiongFengShang/ApplyRecord.txt","r");
		if QXFSOp then
			local QXFSLine = read(QXFSOp,"*a");
			closefile(QXFSOp);
			if QXFSLine and QXFSLine ~= "" then
				local QXFSLs3 = strfind(QXFSLine,QXFSLs2);
				if QXFSLs3 then
					x195002_Box( sceneId, selfId, targetId, "帮会代表队已经报过名,不要重复报名" )
					return 0
				end
			end
		end
		local QXFSGuildName = LuaFnGetGuildName(sceneId, selfId);
		if QXFSGuildName == "" then
			x195002_Box( sceneId, selfId, targetId, "你没有帮派哦" )
			return 0
		end
		QXFSLs1 = GetNearTeamCount( sceneId, selfId) 
		if QXFSLs1 < 6 then
			x195002_Box( sceneId, selfId, targetId, "#{BHSDZ_150310_17}" )
			x195002_Tip(sceneId,selfId,"#{BHSDZ_150310_16}")
			return 0
		end
		QXFSLs1 = QXFSLs1-1;
		local QXFSGuid = {};
		QXFSGuid[1] = LuaFnGetGUID( sceneId, selfId);
		local QXFSName = {};
		QXFSName[1] = LuaFnGetName( sceneId, selfId);
		local QXFSMp = {};
		QXFSMp[1] = GetMenPai( sceneId, selfId);
		local QXFSLv = {};
		QXFSLv[1] = GetLevel( sceneId, selfId);
		local QXFSZongFen = GetMissionData(sceneId,selfId,x910002_QXFSPingFenId);
		local QXFSLsId = -1;
		local QXFSLsFag;
		for i=0,QXFSLs1 do
			QXFSLsId = GetNearTeamMember(sceneId, selfId, i);
			if QXFSLsId == -1 then
				BroadMsgByChatPipe(sceneId, selfId, "#cFF0000通告:Error001", 1);
				return 0
			end
			if QXFSLsId ~= selfId then
				QXFSLsFag = LuaFnGetGuildName(sceneId, QXFSLsId);
				if QXFSLsFag ~= QXFSGuildName then
					QXFSLsFag = format("    您当前队伍中#G%s#W尚未加入帮会，无法报名参战！",LuaFnGetName( sceneId, QXFSLsId ))
					BroadMsgByChatPipe(sceneId, selfId, QXFSLsFag, 1);
					return 0
				end
				QXFSLsFag = LuaFnGetGUID( sceneId, QXFSLsId);
				tinsert(QXFSGuid,QXFSLsFag);
				QXFSLsFag = LuaFnGetName( sceneId, QXFSLsId );
				tinsert(QXFSName,QXFSLsFag);
				QXFSLsFag = GetMenPai( sceneId,QXFSLsId);
				tinsert(QXFSMp,QXFSLsFag);
				QXFSLsFag = GetLevel(sceneId, QXFSLsId);
				tinsert(QXFSLv,QXFSLsFag);
				QXFSLsFag = GetMissionData(sceneId,QXFSLsId,x910002_QXFSPingFenId);
				QXFSZongFen=QXFSZongFen+QXFSLsFag;
			end
		end
		if getn(QXFSGuid) ~= 6 or getn(QXFSName) ~= 6 or getn(QXFSMp) ~= 6 or getn(QXFSLv) ~= 6 then
			BroadMsgByChatPipe(sceneId, selfId, "#cFF0000通告:Error002", 1);
			return 0
		end
		if QXFSZongFen < x195002_QXFSPingFen then
			x195002_Box( sceneId, selfId, targetId, "报名队最低总分需:"..x195002_QXFSPingFen )
			return 0
		end
		for i=1,6 do
			if not QXFSLv[i] then
				BroadMsgByChatPipe(sceneId, selfId, "#cFF0000通告:Error004", 1);
				return 0
			end
			if QXFSLv[i] < x195002_QXFSLever then
				if QXFSName[i] then
					x195002_Box( sceneId, selfId, targetId,"    您所在的队伍中，#G"..QXFSName[i].."#W等级不足#G"..x195002_QXFSLever.."#W级，无法报名参战！")
					return 0
				else
					x195002_Box( sceneId, selfId, targetId,"    您所在的队伍中，有人等级不足"..x195002_QXFSLever.."级，无法报名参战！")
					return 0
				end
			end
		end
-----------------------------不限相同门派可把这段删除或把脚本开头的判断值改为7
		for i=1,6 do
			local QXFSZuFag = 1;
			if not QXFSMp[i] then
				BroadMsgByChatPipe(sceneId, selfId, "#cFF0000通告:Error005", 1);
				return 0
			end
			for j = 1,6 do
				if j ~= i then
					if not QXFSMp[j] then
						BroadMsgByChatPipe(sceneId, selfId, "#cFF0000通告:Error005", 1);
						return 0
					end
					if QXFSMp[j] == QXFSMp[i] then
						QXFSZuFag = QXFSZuFag+1;
					end
				end
				if QXFSZuFag > x195002_QXFSMenPai then
					x195002_Box( sceneId, selfId, targetId,"您所在的队伍中，同一门派人数超过"..x195002_QXFSMenPai.."人，无法报名参战！")
					return 0
				end
			end
		end
-----------------------------不限相同门派可把这段删除或把脚本开头的判断值改为7
		--帮ID,帮名,总分,队伍,
		local QXFSOp1 = openfile("./XYD_DataBase/QunXiongFengShang/ApplyRecord.txt","a");
		if QXFSOp1 then
			write(QXFSOp1,QXFSLs2.."\n");
			closefile(QXFSOp1)
		end
		local QXFSTxtJl1 = {};
		local QXFSTxtJl2 = {};
		local QXFSOp2 = openfile("./XYD_DataBase/QunXiongFengShang/QunXiongFengShang_Grade.txt","r");
		if QXFSOp2 then
			local QXFSLine1;
			for i=1,8 do
				QXFSLine1 = read(QXFSOp2,"*l");
				QXFSTxtJl1[i],QXFSTxtJl2[i] = x195002_QXFSFgStr( sceneId, QXFSLine1 )
			end
			closefile(QXFSOp2);
		else
			for i=1,8 do
				QXFSTxtJl1[i],QXFSTxtJl2[i] = x195002_QXFSFgStr( sceneId )
			end
		end
		for _,QXFSDD in QXFSTxtJl1 do
			if QXFSDD[1] == QXFSLs2 then
				x195002_Box( sceneId, selfId, targetId,"非法操作,失去本次比赛资格" );		---有这步出现可以增加相对严重的处罚,逻辑上走不进这步的,加上也无妨
				return 0
			end
		end
		local MyTeamTopFag = 0;
		for QXFSDD0,QXFSDD1 in QXFSTxtJl1 do
			if QXFSZongFen > QXFSDD1[3] then
				local MyTeamTop = QXFSLs2..","..QXFSGuildName..","..QXFSZongFen..","..QXFSGuid[1]..",";
				tinsert(QXFSTxtJl2,QXFSDD0,MyTeamTop);
				MyTeamTopFag = 1;
				break
			end
		end
		if MyTeamTopFag == 1 then
			local QXFSNewTopStr = "";
			for i=1,6 do
				if not QXFSGuid[i] or not QXFSName[i] or not QXFSMp[i] or not QXFSLv[i] then
					BroadMsgByChatPipe(sceneId, selfId, "非法操作,失去本次比赛资格", 1);
					--x195002_Box( sceneId, selfId, targetId,"非法操作,失去本次比赛资格" );		---有这步出现可以增加相对严重的处罚,逻辑上走不进这步的,加上也无妨
					return 0
				end
				QXFSNewTopStr=QXFSNewTopStr..QXFSGuid[i]..","..QXFSName[i]..","..QXFSMp[i]..","..QXFSLv[i]..",\n";
			end
			local QXFSWb0 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo/"..QXFSGuid[1]..".txt","wb")
			if QXFSWb0 then
				write(QXFSWb0,QXFSNewTopStr)
				closefile(QXFSWb0)
			end
			QXFSNewTopStr = "";
			for i=1,8 do
				QXFSNewTopStr=QXFSNewTopStr..QXFSTxtJl2[i].."\n";
			end
			local QXFSWb = openfile("./XYD_DataBase/QunXiongFengShang/QunXiongFengShang_Grade.txt","wb")
			if QXFSWb then
				write(QXFSWb,QXFSNewTopStr)
				closefile(QXFSWb)
			end
		end
		local GongGao = format("%s帮派出代表队成功报名本次属地争夺赛,三块宝地最后归属让我们拭目以待!!",QXFSGuildName)
		BroadMsgByChatPipe(sceneId, selfId, GongGao, 4);
	return 1
end
		
		

function x195002_QXFSFgStr( sceneId, Str )
	local QXFSFalse = {"-1","##",-1,"-1"};
	local QXFSFalseStr = "-1,##,-1,-1,";
	if not Str or Str == "" then
		return QXFSFalse,QXFSFalseStr
	end
	local QXFSMin,QXFSMax = 1,1;
	local QXFSFag = ",";
	local QXFSNew;
	local QXFSTrue = {};
	for i=1,4 do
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
		QXFSTrue[3] = tonumber(QXFSTrue[3]);
		return QXFSTrue,Str
	else
		return QXFSFalse,QXFSFalseStr
	end
end
	
	
function x195002_QXFSGetTeamGuid( sceneId,QXFSGuid )
	local QXFSTab1 = {};
	local QXFSTab2 = {};
	local QXFSOp = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo/"..QXFSGuid..".txt","r");
	if QXFSOp then
		for i=1,6 do
			local QXFSLine = read(QXFSOp,"*l");
			if QXFSLine and QXFSLine ~= "" then
				local _,_,QXFSLs = strfind(QXFSLine,"(%d+),",1)
				QXFSLs = tonumber(QXFSLs);
				if QXFSLs then
					tinsert(QXFSTab1,QXFSLs);
				end
			end
		end
		closefile(QXFSOp);
	end
	local QXFSMax = getn(QXFSTab1);
	if QXFSMax == 6 then
		for _,QXFSLs in QXFSTab1 do
			if QXFSLs then
				local QXFSLs1 = LuaFnGuid2ObjId(sceneId,QXFSLs);
				if QXFSLs1 and QXFSLs1 ~= -1 then
					tinsert(QXFSTab2,QXFSLs1);
				end
			end
		end
	end
	local QXFSMax1 = getn(QXFSTab2);
	return QXFSMax,QXFSMax1,QXFSTab1,QXFSTab2
end
function x195002_QXFSGotoZhanC( sceneId,selfId,targetId )
	local QXFSWeek = GetTodayWeek();
	local QXFSTeam = GetTeamId( sceneId, selfId);
	local QXFSIdCard = LuaFnGetGUID( sceneId, selfId);
	local QXFSGulid = GetHumanGuildID(sceneId, selfId);
	local QXFSGulidLs = tostring(QXFSGulid)
	local QXFSGuildName = LuaFnGetGuildName( sceneId, selfId);
	local QXFSTeamNum = GetNearTeamCount( sceneId, selfId);
	if QXFSWeek ~= x195002_QXFSTime0 and QXFSWeek ~= x195002_QXFSTime1 then
		x195002_Box( sceneId, selfId, targetId, "    群雄之战仅在#G周三与周六#W期间进行！" );
		return
	end
	if QXFSTeam < 0 then
		x195002_Box( sceneId, selfId, targetId, "#{BHSDZ_150310_100}" );
		x195002_Tip(sceneId,selfId,"#{BHSDZ_150310_99}")
		return
	end
	if QXFSGulid == -1 or QXFSGuildName == "" then
		x195002_Box( sceneId, selfId, targetId, "#{BHSDZ_150310_98}" );
		x195002_Tip(sceneId,selfId,"#{BHSDZ_150310_97}")
		return
	end
	if QXFSTeamNum < 4 then
		x195002_Box( sceneId, selfId, targetId, "#{BHSDZ_150310_100}" );
		x195002_Tip(sceneId,selfId,"#{BHSDZ_150310_99}")
		return
	end
	local jc = x195002_QXFSOnSceneJianCe( sceneId,tonumber(QXFSIdCard) )
	if jc then
		x195002_Box( sceneId, selfId, targetId, "#{BHSDZ_150310_94}" );
		x195002_Tip(sceneId,selfId,"#{BHSDZ_150310_93}")
		return
	end
	local QXFSLs1,QXFSLs2 = x195002_QXFSGetInfo( sceneId,"ZhanChangInfo",4 )
	if QXFSLs1 ~= 4 then
		x195002_Box( sceneId, selfId, targetId, "    群雄之战仅在#G周三与周六#W期间进行！" );
		return
	end
	local QXFSJLGuid,QXFSScene = -1,-1;
	local QXFSCC;
	if QXFSLs2[1] == "eight" then
		QXFSCC = 8;
		local QXFSLs3,QXFSLs4 = x195002_QXFSGetInfo( sceneId,"TeamInfo_5",32 );
		if QXFSLs3 > 0 then
			local QXFSPd1 = mod(QXFSLs3,4);
			if QXFSPd1 ~= 0 then
				x195002_Box( sceneId, selfId, targetId, "    群雄之战仅在#G周三与周六#W期间进行！" );
				return
			end
			if QXFSLs3 ~= 8 and QXFSLs3 ~= 16 and QXFSLs3 ~= 24 and QXFSLs3 ~= 32 then
				x195002_Box( sceneId, selfId, targetId, "    群雄之战仅在#G周三与周六#W期间进行！" );
				return
			end
			for i = 1,QXFSLs3,4 do
				if QXFSLs4[i] == QXFSGulidLs then
					QXFSJLGuid = tonumber(QXFSLs4[i+2]);
					QXFSScene = tonumber(QXFSLs4[i+3]);
					break
				end
			end
		else
			x195002_Box( sceneId, selfId, targetId, "轮空晋级!" );
			return
		end
	elseif QXFSLs2[1] == "four" then
		QXFSCC = 4;
		local QXFSLs3,QXFSLs4 = x195002_QXFSGetInfo( sceneId,"TeamInfo_4",16 );
		if QXFSLs3 > 0 then
			local QXFSPd1 = mod(QXFSLs3,4)
			if QXFSPd1 ~= 0 then
				x195002_Box( sceneId, selfId, targetId, "    群雄之战仅在#G周三与周六#W期间进行！" );
				return
			end
			if QXFSLs3 ~= 8 and QXFSLs3 ~= 16 then
				x195002_Box( sceneId, selfId, targetId, "    群雄之战仅在#G周三与周六#W期间进行！" );
				return
			end
			for i = 1,QXFSLs3,4 do
				if QXFSLs4[i] == QXFSGulidLs then
					QXFSJLGuid = tonumber(QXFSLs4[i+2]);
					QXFSScene = tonumber(QXFSLs4[i+3]);
					break
				end
			end
		else
			x195002_Box( sceneId, selfId, targetId, "轮空晋级!" );
			return
		end
	elseif QXFSLs2[1] == "two" then
		local QXFSLs3,QXFSLs4 = x195002_QXFSGetInfo( sceneId,"TeamInfo_2",8 );
		if QXFSLs3 > 0 then
			local QXFSPd = mod(QXFSLs3,4);
			if QXFSPd ~= 0 then
				x195002_Box( sceneId, selfId, targetId, "    群雄之战仅在#G周三与周六#W期间进行！" );
				return
			end
			if QXFSLs3 ~= 8 then
				x195002_Box( sceneId, selfId, targetId, "    群雄之战仅在#G周三与周六#W期间进行！" );
				return
			end
			for i = 1,QXFSLs3,4 do
				if QXFSLs4[i] == QXFSGulidLs then
					QXFSCC = 1;
					QXFSJLGuid = tonumber(QXFSLs4[i+2]);
					QXFSScene = tonumber(QXFSLs4[i+3]);
					break
				end
			end
		end
		if QXFSJLGuid == -1 then
			local QXFSLs5,QXFSLs6 = x195002_QXFSGetInfo( sceneId,"TeamInfo_3",8 );
			if QXFSLs5 > 0 then
				local QXFSPd = mod(QXFSLs5,4);
				if QXFSPd ~= 0 then
					x195002_Box( sceneId, selfId, targetId, "    群雄之战仅在#G周三与周六#W期间进行！" );
					return
				end
				if QXFSLs5 ~= 8 then
					x195002_Box( sceneId, selfId, targetId, "    群雄之战仅在#G周三与周六#W期间进行！" );
					return
				end
				for i = 1,QXFSLs6,4 do
					if QXFSLs6[i] == QXFSGulidLs then
						QXFSCC = 2;
						QXFSJLGuid = tonumber(QXFSLs6[i+2]);
						QXFSScene = tonumber(QXFSLs6[i+3]);
						break
					end
				end
			else
				x195002_Box( sceneId, selfId, targetId, "轮空晋级!" );
				return
			end
		end
	end
	if QXFSJLGuid < 0 or QXFSScene < 0 then
		x195002_Box( sceneId, selfId, targetId, "不符合进场条件!" );
		return
	end
	if QXFSJLGuid ~= QXFSIdCard then
		x195002_Box( sceneId, selfId, targetId, "#{BHSDZ_150310_102}" );
		x195002_Tip(sceneId,selfId,"#{BHSDZ_150310_101}")
		return
	elseif QXFSScene < 449 or QXFSScene > 452 then
		x195002_Box( sceneId, selfId, targetId, "战表未出,请留意公告" );
		return
	end
	local QXFSMinTime = tonumber(QXFSLs2[2]);
	local QXFSMaxTime = tonumber(QXFSLs2[3]);
	local QXFSDqTime = LuaFnGetCurrentTime();
	if QXFSDqTime < QXFSMinTime or QXFSDqTime > QXFSMaxTime then
		x195002_Box( sceneId, selfId, targetId, "战表公告出来后三分钟内不进场,逾期不候,已作弃权处理!" );
		return
	end
		local aa,bb,cc,dd = x195002_QXFSGetTeamGuid( sceneId,tostring(QXFSIdCard) );
		if aa ~= 6 then
			x195002_Box( sceneId, selfId, targetId, "非法数据" );
			return
		elseif bb < 4 then
			x195002_Box( sceneId, selfId, targetId, "#{BHSDZ_150310_100}" );
			x195002_Tip(sceneId,selfId,"#{BHSDZ_150310_99}")
			return
		end
		local QXFSPf = x195002_QXFSTeamPF( sceneId, tostring(QXFSIdCard) )
		if QXFSCC then
			LuaFnSetCopySceneData_Param( QXFSScene, 3,QXFSCC );
		end
		local QXFSParam = LuaFnGetCopySceneData_Param( QXFSScene, 11 );
		if QXFSParam == 0 then
			for i = 1,6 do
				LuaFnSetCopySceneData_Param( QXFSScene, 10+i,cc[i] );
			end
			LuaFnSetCopySceneData_Param( QXFSScene, 23,QXFSIdCard );
			LuaFnSetCopySceneData_Param( QXFSScene, 24,QXFSPf );
		else
			for i = 1,6 do
				LuaFnSetCopySceneData_Param( QXFSScene, 16+i,cc[i] );
			end
			LuaFnSetCopySceneData_Param( QXFSScene, 25,QXFSIdCard );
			LuaFnSetCopySceneData_Param( QXFSScene, 26,QXFSPf );
		end
		for i = 1,getn(dd) do
			local QXFSCs = dd[i];
			if QXFSCs then
				local QXFSLsX = random(88,105)
				local QXFSLsZ = random(88,105)
				NewWorld(sceneId,QXFSCs,QXFSScene,QXFSLsX,QXFSLsZ);
			end
		end
end
function x195002_QXFSOnSceneJianCe( sceneId,QXFSStr )
	local QXFSOp = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_Scene.txt","r");
	local QXFSFag;
	local QXFSQA;
	if QXFSOp then
		QXFSQA = read(QXFSOp,"*a");
		closefile(QXFSOp);
	end
	if QXFSQA and QXFSQA ~= "" then
		QXFSFag = strfind(QXFSQA,QXFSStr);
	end
	return QXFSFag
end


function x195002_QXFSTeamPF( sceneId, QXFSGuId )
	local QXFSStr0 = "(%d+),"..QXFSGuId;
	local QXFSOp = openfile("./XYD_DataBase/QunXiongFengShang/QunXiongFengShang_Grade.txt","r");
	local QXFSStr;
	if QXFSOp then
		QXFSStr = read(QXFSOp,"*a");
		closefile(QXFSOp);
	end
	if not QXFSStr then
		return 0
	end
	local _,_,QXFSLs = strfind(QXFSStr,QXFSStr0);
	QXFSLs = tonumber(QXFSLs)
	if not QXFSLs then
		return 0
	end
	return QXFSLs
end


function x195002_QXFSGetInfo( sceneId,QXFSPar1,QXFSPar2 )
	local QXFSTab = {};
	local QXFSOp = openfile("./XYD_DataBase/QunXiongFengShang/"..QXFSPar1..".txt","r")
	if QXFSOp then
		for i = 1,QXFSPar2 do
			local QXFSLine = read(QXFSOp,"*l");
			if QXFSLine and QXFSLine ~= "" then
				tinsert(QXFSTab,QXFSLine);
			else
				break
			end
		end
		closefile(QXFSOp);
	end
	local QXFSMaxTab = getn(QXFSTab);
	return QXFSMaxTab,QXFSTab
end
function x195002_GetTopShuDi( sceneId, selfId, targetId )
		local QXFSWeek = GetTodayWeek();
		if QXFSWeek ~= x195002_QXFSTime0 and QXFSWeek ~= x195002_QXFSTime1 then
			x195002_Box( sceneId, selfId, targetId, "周三与周六比赛结束时才是领取时间!" );
			return 0
		end
		local QXFSIdCard = LuaFnGetGUID( sceneId, selfId);
		if not QXFSIdCard then
			x195002_Box( sceneId, selfId, targetId, "Error001!" );
			return 0 
		end
		QXFSIdCard = tostring(QXFSIdCard);
		local QXFSGuild = GetHumanGuildID(sceneId, selfId);
		if QXFSGuild < 0 then
			x195002_Box( sceneId, selfId, targetId, "    仅帮会的#G帮主#W、#G副帮主#W可选择属地！" );
			return 0 
		end
		QXFSGuild = tostring(QXFSGuild);
		local QXFSGuildName = LuaFnGetGuildName(sceneId, selfId);
		if QXFSGuildName == "" then
			x195002_Box( sceneId, selfId, targetId, "    仅帮会的#G帮主#W、#G副帮主#W可选择属地！" );
			return 0 
		end
		local QXFSDqTime = LuaFnGetCurrentTime();
		local QXFSLs1,QXFSLs2 = x195002_QXFSGetInfo( sceneId,"ZhanChangInfo",4 );
		if QXFSLs1 ~= 4 then
			x195002_Box( sceneId, selfId, targetId, "非领取时间!" );
			return 0
		end
		for i=2,4 do
			QXFSLs2[i] = tonumber(QXFSLs2[i]);
		end
		if QXFSLs2[1] == "top1" then
			local QXFSLs3,QXFSLs4 = x195002_QXFSGetInfo( sceneId,"TeamInfo_1",9 );
			if QXFSLs3 ~= 9 or not QXFSLs4 then
				x195002_Box( sceneId, selfId, targetId, "Error002!" );
				return 0
			end
			if QXFSLs4[1] == "-2" or QXFSLs4[4] == "-2" or QXFSLs4[7] == "-2" then
				x195002_Box( sceneId, selfId, targetId, "三甲尚未出结果,请在结果出来之后再来!" );
				return 0
			end
			local QXFSFag;
			for QXFSLs5,QXFSLs6 in x195002_QXFSSceneTab1 do
				if QXFSLs6 == QXFSLs4[3] then
					QXFSFag = QXFSLs5
					break
				end
			end
			if QXFSFag then
				x195002_Box( sceneId, selfId, targetId, "属地选取过就不要再选了" );
				return 0
			end
			if QXFSGuild ~= QXFSLs4[1] then
				x195002_Box( sceneId, selfId, targetId, "属地争夺战第一名帮派才能选择" );
				return 0
			elseif QXFSGuildName ~= QXFSLs4[2] then
				x195002_Box( sceneId, selfId, targetId, "属地争夺战第一名帮派才能选择" );
				return 0
			elseif QXFSIdCard ~= QXFSLs4[3] then
				x195002_Box( sceneId, selfId, targetId, "属地已领取或你不是冠军" );
				return 0
			end
			if QXFSDqTime < QXFSLs2[2] and QXFSDqTime > QXFSLs2[3] then
				x195002_Box( sceneId, selfId, targetId, "选取限制时间只有三分钟,超出有效期了,不按时系统会自动随机属地出来,请稍后" );
				return 0
			end
			return 1,QXFSLs4
		end
		if QXFSLs2[1] == "top2" then
			local QXFSLs3,QXFSLs4 = x195002_QXFSGetInfo( sceneId,"TeamInfo_1",9 );
			if QXFSLs3 ~= 9 or not QXFSLs4 then
				x195002_Box( sceneId, selfId, targetId, "非领取时间!" );
				return 0
			end
			local QXFSFag;
			for QXFSLs5,QXFSLs6 in x195002_QXFSSceneTab1 do
				if QXFSLs6 == QXFSLs4[6] then
					QXFSFag = QXFSLs5
					break
				end
			end
			if QXFSFag then
				x195002_Box( sceneId, selfId, targetId, "属地选取过就不要再选了" );
				return 0
			end
			if QXFSGuild ~= QXFSLs4[4] then
				x195002_Box( sceneId, selfId, targetId, "属地争夺战第二名帮派才能选择" );
				return 0
			elseif QXFSGuildName ~= QXFSLs4[5] then
				x195002_Box( sceneId, selfId, targetId, "属地争夺战第二名帮派才能选择" );
				return 0
			elseif QXFSIdCard ~= QXFSLs4[6] then
				x195002_Box( sceneId, selfId, targetId, "属地已领取或你不是亚军" );
				return 0
			end
			if QXFSDqTime < QXFSLs2[2] and QXFSDqTime > QXFSLs2[3] then
				x195002_Box( sceneId, selfId, targetId, "选取限制时间只有三分钟,超出有效期了,不按时系统会自动随机属地出来,请稍后" );
				return 0
			end
			return 2,QXFSLs4
		end
	x195002_Box( sceneId, selfId, targetId, "非领取时间timer" );
	return 0
end

function x195002_OnEventRequest( sceneId, selfId, targetId, eventId )
	local QXFSLs = GetNumText();
	if QXFSLs == 1000 then
		local QXFSLs1 = x195002_QXFSJianCe( sceneId, selfId, targetId )
		if QXFSLs1 == 1 then
			x195002_Tip( sceneId,selfId,"报名成功" );
		end
		return
	end
	if QXFSLs == 2000 then
		local QXFSLs1 = GetTodayWeek();
		if QXFSLs1 == x195002_QXFSTime0 or QXFSLs1 == x195002_QXFSTime1 then
			local QXFSLs2 = x195002_QXFSGetActivityTime(sceneId,x195002_QXFSTime2,x195002_QXFSTime3,x195002_QXFSTime4,x195002_QXFSTime5);
			if QXFSLs2 == 1 then
				x195002_Box( sceneId, selfId, targetId, "目前正处于报名时间,报名截取后方可查看" );
				return
			end
		end
		x195002_QXFSBmUI( sceneId, selfId )
		return
	end
	if QXFSLs == 3000 then
		local QXFSLs1,QXFSLs3 = x195002_GetTopShuDi( sceneId, selfId, targetId );
		if QXFSLs1 == 0 or not QXFSLs3 then
			return
		end
		local QXFSLs2 = 100;
		BeginEvent(sceneId)
			AddText(sceneId,"请选择一块属地")
			for i =1,3 do
				local QXFSFag = 0;
				for j =3,9,3 do
					if QXFSLs3[j] == x195002_QXFSSceneTab1[i] then
						QXFSFag = 1;
						break
					end
				end
				if QXFSFag == 0 then
					AddNumText(sceneId,x195002_g_scriptId,x195002_QXFSSceneTab2[i],6,QXFSLs2+i);
				end
			end
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	if QXFSLs == 4000 then
		x195002_QXFSSdUI( sceneId, selfId );
		return
	end
	if QXFSLs == 5000 then
		x195002_QXFSGotoZhanC( sceneId,selfId,targetId )
		return
	end

	if QXFSLs == 6000 then
		BeginEvent(sceneId)
		AddText(sceneId,"#{BHSDZ_150310_217}")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	if QXFSLs == 7000 then
		BeginEvent(sceneId)
		AddText(sceneId,"#{BHSDZ_150310_218}")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	if QXFSLs == 8000 then
		BeginEvent(sceneId)
		AddText(sceneId,"#{BHSD_150205_104}")
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	QXFSLs = GetNumText();
	if QXFSLs >= 101 and QXFSLs <= 103 then
		local QXFSLs1 = mod(QXFSLs,10);
		local QXFSSceneId = x195002_QXFSSceneTab1[QXFSLs1];
		local QXFSSceneName = x195002_QXFSSceneTab2[QXFSLs1];
		local QXFSLs2,QXFSLs3 = x195002_GetTopShuDi( sceneId, selfId, targetId );
		if QXFSLs2 == 0 or not QXFSLs3 then return end
		local QXFSFag = 0;
		for i=3,9,3 do
			if QXFSLs3[i] == QXFSSceneId then
				QXFSFag =1;
				break
			end
		end
		if QXFSFag == 0 then
			local TongGao = "";
			local QXFSNewStr,QXFSNewStr1 = "","";
			if QXFSLs2 == 1 then
				QXFSLs3[3] = QXFSSceneId;
				for i=1,9 do
					QXFSNewStr=QXFSNewStr..QXFSLs3[i].."\n";
				end
				local QXFSDqTime = LuaFnGetCurrentTime();
				local QXFSDqTime1 = QXFSDqTime + x195002_QXFSJgTime;
				local QXFSDqTime2 = QXFSDqTime + x195002_QXFSJgTime;
				QXFSNewStr1 = "top2\n"..QXFSDqTime.."\n"..QXFSDqTime1.."\n"..QXFSDqTime2.."\n";
				TongGao = "冠军队经过再三考虑,觉得"..QXFSSceneName.."最适合他们,果断选了下来,一分钟后开始亚军选择属地,限时三分钟,逾期未选则系统随机选取!"
			elseif QXFSLs2 == 2 then
				local QXFSSceneId1,QXFSSceneName1;
				QXFSLs3[6] = QXFSSceneId;
				for i=1,3 do
					local QXFSFag1 = 0;
					for j = 3,6,3 do
						if QXFSLs3[j] == x195002_QXFSSceneTab1[i] then
							QXFSFag1 = 1;
							break
						end
					end
					if QXFSFag1 == 0 then
						QXFSSceneId1 = x195002_QXFSSceneTab1[i];
						QXFSSceneName1 = x195002_QXFSSceneTab2[i];
						break
					end
				end
				if QXFSSceneId1 and QXFSSceneName1 then
					QXFSLs3[9] = QXFSSceneId1;
					for i = 1,9 do
						QXFSNewStr=QXFSNewStr..QXFSLs3[i].."\n";
					end
				end
				QXFSNewStr1 = "over\n";
				TongGao="亚军队经过再三考虑,觉得"..QXFSSceneName.."最适合他们,"..QXFSSceneName1.."为季军所有,本次领地争夺到此圆满结束!!"
			end
			if QXFSNewStr ~= nil and QXFSNewStr1 ~= nil then
				local QXFSWb1 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_1.txt","wb")
				if QXFSWb1 then
					write(QXFSWb1,QXFSNewStr);
					closefile(QXFSWb1)
				end
				local QXFSWb2 = openfile("./XYD_DataBase/QunXiongFengShang/ZhanChangInfo.txt","wb")
				if QXFSWb2 then
					write(QXFSWb2,QXFSNewStr1);
					closefile(QXFSWb2);
				end
				x195002_Box( sceneId, selfId, targetId, "领取成功!" );
				AddGlobalCountNews(sceneId,TongGao);
			end
			return
		else
			x195002_Box( sceneId, selfId, targetId, "作弊可不好啊!" );
			return
		end
		return
	end

	
	
end
function x195002_QXFSGetActivityTime(sceneId,Hour01,Minute01,Hour02,Minute02)
	local QXFSHour = GetHour();
	local QXFSMinute = GetMinute();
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
function x195002_QXFSBmUI( sceneId, selfId )
	local QXFSLs1,QXFSLs2,QXFSLs3 = -1,"","";
	local QXFSGulid = GetHumanGuildID(sceneId, selfId);
	local QXFSLs4 = tostring(QXFSGulid);
	local QXFSTab = {};
	local QXFSOp1 = openfile("./XYD_DataBase/QunXiongFengShang/QunXiongFengShang_Grade.txt","r")
	if QXFSOp1 then
		for i =1,8 do
			local QXFSLine = read(QXFSOp1,"*l");
			QXFSTab[i],_ = x195002_QXFSFgStr( sceneId, QXFSLine )
		end
		closefile(QXFSOp1);
	else
		for i=1,8 do
			QXFSTab[i],_ = x195002_QXFSFgStr( sceneId )
		end
	end
	for _,QXFS in QXFSTab do
		if QXFS then
			if QXFS[1] ~= "-1" and QXFS[1] == QXFSLs4 then
				QXFSLs1 = QXFS[3];
				break
			end
		end
	end
	if QXFSLs1 == -1 then
		if QXFSGulid ~= -1 then
			QXFSLs1 = -2;
		end
	end
	for _,QXFS in QXFSTab do
		QXFSLs2 = QXFSLs2..QXFS[2]..",";
		QXFSLs3 = QXFSLs3..QXFS[3]..",";
	end
	if QXFSLs2 ~= "" and QXFSLs3 ~= "" then
		BeginUICommand( sceneId )
		UICommand_AddInt(sceneId,QXFSLs1);
		UICommand_AddString(sceneId,QXFSLs2);
		UICommand_AddString(sceneId,QXFSLs3);
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,2019042401)
		return
	end

end
function x195002_QXFSDwUI( sceneId, selfId,num)
	--所属帮  评分  人名 门派 等级
	if not num or num <0 or num > 7 then return end
	local QXFSTab = {};
	local QXFSOp1 = openfile("./XYD_DataBase/QunXiongFengShang/QunXiongFengShang_Grade.txt","r")
	if QXFSOp1 then
		for i =1,8 do
			local QXFSLine = read(QXFSOp1,"*l");
			QXFSTab[i],_ = x195002_QXFSFgStr( sceneId, QXFSLine )
		end
		closefile(QXFSOp1);
	end
	local QXFSLs1 = num+1;
	local QXFSMax = getn(QXFSTab);
	if QXFSLs1 > QXFSMax then
		x195002_Tip( sceneId,selfId,"参数出错" );
		return
	end
	local QXFSTeamId = QXFSTab[QXFSLs1][4]
	if QXFSTeamId == "-1" then
		x195002_Tip( sceneId,selfId,"请选择一支成功进榜的队伍查看!" );
		return
	end
	local bhstr = QXFSTab[QXFSLs1][2]
	local pfstr = tostring(QXFSTab[QXFSLs1][3]);
	local QXFSOp2 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo/"..QXFSTeamId..".txt","r")
	if not QXFSOp2 then
		x195002_Tip( sceneId,selfId,"无此队伍信息!" );
		return
	end
	-----这里是六人的,测试只用了一人   备忘!
	local NameStr,MpStr,LvStr = "","","";
	local QXFSLine;
	local QXFSTab = {};
	if QXFSOp2 then
		for i=1,6 do
			QXFSLine = read(QXFSOp2,"*l");
			if not QXFSLine or QXFSLine == "" then
					x195002_Tip( sceneId,selfId,"无此队伍信息1!" );
					return
			end
			tinsert(QXFSTab,QXFSLine);
		end
		closefile(QXFSOp2);
	end
	local TabMax = getn(QXFSTab);
	if TabMax ~= 6 then
			x195002_Tip( sceneId,selfId,"队伍信息出错!" );
			return
	end
		local QXFSMin,QXFSMax,QXFSFag0 = 1,1,0;
		local QXFSFag1,QXFSFag2 = ",","";
	for s = 1,6 do
		QXFSFag0 = 0;
		QXFSLine = QXFSTab(s);
		for i=1,4 do
			_,QXFSMax = strfind(QXFSLine,QXFSFag1,QXFSMin);
			if not QXFSMax then
				x195002_Tip( sceneId,selfId,"无此队伍信息2!" );
				return
			end
			QXFSMax=QXFSMax-1;
			QXFSFag2 = strsub(QXFSLine,QXFSMin,QXFSMax)
			if QXFSFag2 == "" then
				x195002_Tip( sceneId,selfId,"无此队伍信息3!" );
				return
			end
			QXFSFag0=QXFSFag0+1;
			if QXFSFag0 == 2 then
				NameStr=NameStr..QXFSFag2..",";
			elseif QXFSFag0 == 3 then
				MpStr=MpStr..QXFSFag2..",";
			elseif QXFSFag0 == 4 then
				LvStr=LvStr..QXFSFag2..",";
			end
			QXFSMin=QXFSMax+2
		end
	end
	if NameStr ~= "" and MpStr ~= "" and LvStr ~= "" then
		BeginUICommand( sceneId )
		UICommand_AddString(sceneId,bhstr);
		UICommand_AddString(sceneId,pfstr);
		UICommand_AddString(sceneId,NameStr);
		UICommand_AddString(sceneId,MpStr);
		UICommand_AddString(sceneId,LvStr);
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,2019042402)
		return
	end
end
function x195002_QXFSSdUI( sceneId, selfId )
	local QXFSTab1 = {};
	local QXFSTab2 = {};
	local QXFSOp1 = openfile("./XYD_DataBase/QunXiongFengShang/TeamInfo_1.txt","r");
	if not QXFSOp1 then return end
	if QXFSOp1 then
		for i=1,9 do
			local QXFSLine = read(QXFSOp1,"*l");
			if not QXFSLine or QXFSLine == "" then
				break
			end
			tinsert(QXFSTab1,QXFSLine);
		end
		closefile(QXFSOp1);
	else
		for i=1,6,2 do
			QXFSTab2[i] = "##";
			QXFSTab2[i+1] = "-1";
		end
	end
	local QXFSMax = getn(QXFSTab1);
	if QXFSMax ~= 9 then
		for i=1,6,2 do
			QXFSTab2[i] = "##";
			QXFSTab2[i+1] = "-1";
		end
	elseif QXFSMax == 9 then
		QXFSTab2[1] = QXFSTab1[2];
		QXFSTab2[2] = QXFSTab1[3];
		QXFSTab2[3] = QXFSTab1[5];
		QXFSTab2[4] = QXFSTab1[6];
		QXFSTab2[5] = QXFSTab1[8];
		QXFSTab2[6] = QXFSTab1[9];
	end
	QXFSMax = getn(QXFSTab2);
	if QXFSMax == 6 then
		BeginUICommand( sceneId )
		for i=1,6 do
		UICommand_AddString(sceneId,QXFSTab2[i]);
		end
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,2019042403)
		return
	end
end


function x195002_Box( sceneId, selfId, targetId, txt )
	if not targetId then
		targetId = -1
	end
	BeginEvent( sceneId )
		AddText( sceneId, txt )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end
function x195002_Tip( sceneId,selfId,txt )
	BeginEvent( sceneId )
	AddText( sceneId, txt )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
