--Æó¶ìÍõBOSSË¢ĞÂ¹«¸æ

--½Å±¾±àºÅ
x502003_g_ScriptId	= 502003

--**********************************
--Monster Timer
--**********************************
function x502003_OnCharacterTimer( sceneId, objId, dataId, uTime )
	--È«Çò¹«¸æ
	local	nam_mob	= GetName( sceneId, objId )
	if nam_mob ~= nil then
		str	= format( "#GNgân ngai Tuyªt Nguyên #P chü nhân chân chính, vî ğÕi  #{_BOSS42}#P, ğã vung quy«n trßşng xu¤t hi®n tÕi lãnh th±!", nam_mob )
		AddGlobalCountNews( sceneId, str )
	end

	--È¡ÏûÊ±ÖÓ
	SetCharacterTimer( sceneId, objId, 0 )
end

--**********************************
--ËÀÍöÊÂ¼ş
--**********************************
function x502003_OnDie( sceneId, objId, killerId )
	--È«Çò¹«¸æ
	--local	nam_mob	= GetName( sceneId, objId )
	--local	nam_ply	= GetName( sceneId, killerId )
	--if nam_mob ~= nil and nam_ply ~= nil then
		--str	= format( "#P¾­¹ı#W#{_INFOUSR%s}#PºÍÆä¶ÓÎéµÄÒ»·¬¿àÕ½£¬#G%s#PÖÕÓÚ±»´ò°ÜÁË¡£", nam_ply, nam_mob )
		--AddGlobalCountNews( sceneId, str )
	--end
end
