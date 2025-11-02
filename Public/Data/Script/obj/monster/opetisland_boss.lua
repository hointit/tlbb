--ĞşÎäµºBOSS°ó¶¨

--½Å±¾±àºÅ
x501999_g_ScriptId	= 501999

--**********************************
--Monster Timer
--**********************************
function x501999_OnCharacterTimer( sceneId, objId, dataId, uTime )
	--È«Çò¹«¸æ

	str	= format( "#GHuy«n Vû Ğäo #P mãnh thú #{_BOSS49}#P ğã xu¤t hi®n, vui lòng các v¸ ğÕi hi®p t¯c hß¾ng t¾i Huy«n Vû Ğäo thu phøc, ğ¬ ng×a kì nguy hÕi dân chúng." )
	AddGlobalCountNews( sceneId, str )

	--È¡ÏûÊ±ÖÓ
	SetCharacterTimer( sceneId, objId, 0 )
end

--**********************************
--ËÀÍöÊÂ¼ş
--**********************************
function x501999_OnDie( sceneId, objId, killerId )

	--È«Çò¹«¸æ
	local	nam_ply	= GetName( sceneId, killerId )
	
	--É±ËÀ¹ÖÎïµÄÊÇ³èÎïÔò»ñÈ¡ÆäÖ÷ÈËµÄÃû×Ö....
	local playerID = killerId
	local objType = GetCharacterType( sceneId, killerId )
	if objType == 3 then
		playerID = GetPetCreator( sceneId, killerId )
		nam_ply = GetName( sceneId, playerID )
	end
	
	--Èç¹ûÍæ¼Ò×é¶ÓÁËÔò»ñÈ¡¶Ó³¤µÄÃû×Ö....
	local leaderID = GetTeamLeader( sceneId, playerID )
	if leaderID ~= -1 then
		nam_ply = GetName( sceneId, leaderID )
	end
	
	if nam_ply ~= nil then
		str	= format( "#PTräi qua #W#{_INFOUSR%s}#P cùng v¾i kì ğµi ngû mµt phen kh± chiªn,#{_BOSS49}#P cu¯i cùng b¸ ğánh bÕi.", nam_ply )
		AddGlobalCountNews( sceneId, str )
	end
	
end
