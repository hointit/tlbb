--//////////////////////////
--ÃÛÓï½ðË¿
--20190520
--åÐÒ£×Ó
--//////////////////////////
--½Å±¾ºÅ
x889933_g_scriptId = 889933
x889933_g_Miyu_zhizuo_Miyujinsi_ItemID = 
{
	38000402, 
	38000403, 
	38000404, 
	38000405, 
	38000406, 
	38000430, 
	38000431, 
	38000432, 
	38000433, 
	38000434, 
	38001165, 
	38001166, 
	38001337, 
	38001338,
}
--**********************************
--ÃÛÓï½ðË¿²ð³ý
--**********************************
function x889933_OnEraseDrawedSweetWords(sceneId,selfId,nClothPos)
	local nClothID = GetItemTableIndexByIndex(sceneId, selfId, nClothPos)
	local EquipPoint = GetItemEquipPoint( nClothID )
	if EquipPoint ~= 2 then
		x889933_Tips( sceneId, selfId, "#{MYJS_120723_23}" )
		return
	end
	local _,Data = LuaFnGetItemCreator( sceneId, selfId,nClothPos)
	local nFinalData = ""
	if Data == nil or Data == "" then
		x889933_Tips( sceneId, selfId, "#{MYJS_120723_23}" )
		return
	else
		local nPos1,nPos2 = strfind(Data,"&MY")
		if nPos1 ~= nil and nPos2 ~= nil then
			nFinalData = strsub(Data,1,nPos1-1)
		else
			x889933_Tips( sceneId, selfId, "#{MYJS_120723_23}" )
			return
		end
	end
--	if nFinalData ~= "" then
		LuaFnSetItemCreator( sceneId, selfId,nClothPos,nFinalData)
		x889933_Tips( sceneId, selfId, "#{MYJS_120723_24}" )
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
--	else
--		x889933_Tips( sceneId, selfId, "#{MYJS_120723_23}" )
--		return
--	end
end
--**********************************
--ÃÛÓï½ðË¿»æÖÆ
--**********************************
function x889933_OnDrawSweetWords(sceneId,selfId,nClothPos,nMaterPos)
	if LuaFnIsItemLocked(sceneId, selfId, nMaterPos) ~= 0 then
		x889933_Tips( sceneId, selfId, "M§t ngæ kim ty ðã b¸ thêm khóa, không th¬ may!" )
		return
	end
	local nClothID = GetItemTableIndexByIndex(sceneId, selfId, nClothPos)
	local EquipPoint = GetItemEquipPoint( nClothID )
	if EquipPoint ~= 2 then
		x889933_Tips( sceneId, selfId, "#{MYJS_120723_09}" )
		return
	end
	--==============================
	--ÃÛÓï½ðË¿²¿·Ö
	local _,Data_MY = LuaFnGetItemCreator( sceneId, selfId,nMaterPos)
	if Data_MY == nil or Data_MY == "" then
		x889933_Tips( sceneId, selfId, "#{MYJS_120723_11}" )
		return
	end
	if Data_MY == GetName(sceneId,selfId) then --ÊÇ×Ô¼ºµÄ
		x889933_Tips( sceneId, selfId, "#{MYJS_120723_17}" )
		return
	end
	--- µ±Ç°ÃÜÓï½ðË¿¼ÇÂ¼µÄ½ÇÉ«Ãû³ÆÊÇ·ñº¬ÓÐ*ºÅ
	local sPos, ePos = strfind( Data_MY, "*" )
	if sPos ~= nil and ePos ~= nil then
		x889933_Tips( sceneId, selfId, "#{MYJS_120723_32}" )
		return 
	end
	local nHave = 0
	for i = 1,getn(x889933_g_Miyu_zhizuo_Miyujinsi_ItemID) do
		if x889933_g_Miyu_zhizuo_Miyujinsi_ItemID[i] == GetItemTableIndexByIndex(sceneId, selfId, nMaterPos) then
			nHave = i
		end
	end
	if nHave == 0 then
		x889933_Tips( sceneId, selfId, "Phøc vø dæ li®u d¸ thß¶ng, vui lòng liên h® ðßa vào hoÕt ðµng ðoàn ðµi giäi quyªt v¤n ð«!" )
		return 
	end
	--==============================
	local _,Data = LuaFnGetItemCreator( sceneId, selfId,nClothPos)
	local nFinalData = ""
	if Data == nil or Data == "" then
		--Ö±½Ó·ìÖÆ
		nFinalData = x889933_ComputeCharInData(sceneId,selfId,Data,Data_MY,nHave)
	else
		local nPos1,nPos2 = strfind(Data,"&MY")
		if nPos1 == nil and nPos2 == nil then
			nFinalData = x889933_ComputeCharInData(sceneId,selfId,Data,Data_MY,nHave)
		else
			x889933_Tips( sceneId, selfId, "#{MYJS_120723_10}" )
			return
		end
	end
	--Ð´Èë
	--ÏÈ°ÑÃÛÓï½ðË¿É¾³ý
	LuaFnEraseItem( sceneId, selfId, nMaterPos )
	LuaFnSetItemCreator( sceneId, selfId,nClothPos,nFinalData)
	x889933_Tips( sceneId, selfId, "#{MYJS_120723_18}" )
	LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 49, 0);
	local message = format("#{_INFOUSR%s}#HTiªp nh§n#{_INFOUSR%s}#HTrong tay tràn ng§p yêu say ð¡m  #Ym§t ngæ kim ty #H, vui lòng #GLÕc Dß½ng (273,242)#RKhâu Bích Ð£c #Hðem nh¤t châm mµt ðß¶ng phùng hµi tÕi %s thßþng, châm tuyªn bên trong lµ ra n°ng ð§m tình ý, không c¥n nhi«u l¶i, ð«u · trong lòng.",
					GetName(sceneId,selfId),
					Data_MY,
					GetItemName(sceneId,nClothID));
	if (message ~= nil) then
		BroadMsgByChatPipe( sceneId, selfId, message, 4 )
	end
end
--**********************************
--ÃÛÓï½ðË¿ÎÄ±¾´¦Àí
--**********************************
function x889933_ComputeCharInData(sceneId,selfId,nCharData,nData,nCode)
	--×¢Òâ£¬ÕâÀïµÄ×Ö·û²»ºÃ²ð½â£¬ËùÒÔÒ»¸Å·ÅÖÃµ½×îºó´¦Àí
	--nCharDataÊ±×°µÄ¼ÇÂ¼ÐÅÏ¢
	--nDataÃÛÓï½ðË¿¼ÇÂ¼µÄÈË
	--nCodeÃÛÓï½ðË¿µÄ´úÂë 01-99
	local nEchoCode = ""
	if nCharData == nil then
		nEchoCode = "&MY"
	else
		nEchoCode = nCharData.."&MY"
	end
	local nCodeStr = ""
	if nCode < 10 then
		nCodeStr = "0"..nCode
	else
		nCodeStr = tostring(nCode)
	end
	nEchoCode = nEchoCode..nCodeStr..nData
	return nEchoCode
end
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x889933_Tips( sceneId, selfId, str )
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end