--属地战役
--by.焚尽铅华  仅供娱乐交流

x195003_QXFSBuff = {112,42};		--无敌,禁传,禁技能

function x195003_QXFSOnSceneEnter( sceneId,selfId )
	local QXFSFag1 = LuaFnGetCopySceneData_Param( sceneId, 2 );
	if QXFSFag1 == 0 then
		LuaFnGmKillObj( sceneId, selfId, selfId);
		return
	end
	QXFSFag1 = GetTodayWeek();
	if QXFSFag1 ~= 3 and QXFSFag1 ~= 6 then
		LuaFnGmKillObj( sceneId, selfId, selfId);
		return
	end
	QXFSFag1 = LuaFnGetCurrentTime();
	local QXFSFag2 = LuaFnGetCopySceneData_Param( sceneId, 5 );
	local QXFSFag3 = LuaFnGetCopySceneData_Param( sceneId, 6 );
	if QXFSFag1 < QXFSFag2 or QXFSFag1 > QXFSFag3 then
		LuaFnGmKillObj( sceneId, selfId, selfId);
		return
	end
	QXFSFag1 = GetTeamId( sceneId, selfId);
	if QXFSFag1 < 0 then
		LuaFnGmKillObj( sceneId, selfId, selfId);
		return
	end
	QXFSFag1 = GetHumanGuildID(sceneId, selfId);
	if QXFSFag1 < 0 then
		LuaFnGmKillObj( sceneId, selfId, selfId);
		return
	end
	QXFSFag1 = LuaFnGetGuildName( sceneId, selfId);
	if QXFSFag1 == "" then
		LuaFnGmKillObj( sceneId, selfId, selfId);
		return
	end
	local IdCard = LuaFnGetGUID( sceneId, selfId);
	local QXFSFag = x195003_QXFSOnSceneJianCe( sceneId,tostring(IdCard) );
	if QXFSFag then
		LuaFnGmKillObj( sceneId, selfId, selfId);
		return
	end
	local QXFSTab = {};
	for i=11,22 do
		local QXFSLss = LuaFnGetCopySceneData_Param( sceneId, i );
		tinsert(QXFSTab,QXFSLss);
	end
	local QXFSOk;
	local TabNum =  getn(QXFSTab);
	if TabNum > 0 then
		for _,FH in QXFSTab do
			if FH and FH == IdCard then
				QXFSOk = 1;
				break
			end
		end
	end
	if not QXFSOk then
		LuaFnGmKillObj( sceneId, selfId, selfId);
		return
	end
	for _,QXFSBuff in x195003_QXFSBuff do
		local QXFSLs1 = LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, QXFSBuff);
		if QXFSLs1 ~= 1 then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, QXFSBuff, 0 );
		end
	end
end


function x195003_QXFSOnSceneJianCe( sceneId,QXFSStr )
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
