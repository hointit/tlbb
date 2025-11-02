---===================================================
--XYJ
--UICommand_FromClient
--QQ 857904341
---===================================================
x999998_g_scriptId = 999998
x999998_Item = {--°´¸ñÊ½Ìí¼Ó£¬Ç°ÃæÎªÎïÆ·IDºóÃæÎª»ØÊÕµ¥¼Û
				{20501007,100},{20502007,200},{10553120,500}
				}
x999998_ItemYuanBao = {--±¦Ê¯µÈ¼¶¼Û¸ñÔÚÕâÀïĞŞ¸Ä[1-7]Îª±¦Ê¯µÈ¼¶,ºóÃæÎª¼Û¸ñ
						[1] = 10,
						[2] = 70,
						[3] = 200,
						[4] = 1000,
						[5] = 5000,
						}
function x999998_HuiShou(sceneId,selfId,index,tyep,num)--µäµ±Çø±ğ´¦Àí
	if index == 1 then
		BeginUICommand(sceneId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 20191218)
		
	end
	if index == 2 then
		local id = LuaFnGetItemTableIndexByIndex( sceneId, selfId, tyep )
		local num = LuaFnGetAvailableItemCount(sceneId, selfId,id )
		BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,num)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 201912181)
	end

	if index == 3 then
		x999998_KaiShiHuiShou(sceneId,selfId,tyep,num)
	end

	if index == 4 then
		local Aata,Bata,Cata,Data = x999998_ShuHuiGetText(sceneId,selfId)
		BeginUICommand(sceneId)
			for i = 1,12 do
				if Aata[i] ~= "" then	
					UICommand_AddString(sceneId,tostring("#{_ITEM"..Aata[i].."}")..","..tostring(Bata[i])..","..tostring(Cata[i])..","..tostring(Data[i]))
				end
			end
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 201912182)
	end
	if index == 5 then
		local Aata,Bata,Cata,Data = x999998_ShuHuiGetText(sceneId,selfId)--Êı¾İ¶ÁÈ¡´¦Àí£¬ÎïÆ·£¬ÊıÁ¿£¬µ¥¼Û£¬×Ü¼Û tyep + 1
		local str = ""
		for i = 1,12 do
			if i ~= tonumber(tyep) + 1 and Aata[i] ~= "" then --¹ıÂËÑ¡ÖĞÏî£¬ÖØ¹¹Êı¾İ
				str = str..tostring(Aata[i]).."\t"..tostring(Bata[i]).."\t"..tostring(Cata[i]).."\t"..tostring(Data[i]).."\n"
			end
		end
		--Ôö¼ÓÒ»Cái±³°ü¼ì²â±ÜÃâ´íÎó
		if LuaFnGetPropertyBagSpace(sceneId,selfId) < tonumber(Bata[tyep + 1]) or  LuaFnGetMaterialBagSpace(sceneId,selfId) < tonumber(Bata[tyep + 1]) then
			x999998_NotifyTip( sceneId, selfId,"cµt ğÕo cø cüa bÕn cùng v¾i cµt nguyên li®u thiªu ch² tr¯ng" )
			return
		end
		local HaveYuanbao = YuanBao(sceneId,selfId,-1,3)
		--ĞèÒª¸øµÄÎïÆ·ÒÔ¼°ÊıÁ¿
		if HaveYuanbao < tonumber(Data[tyep + 1]) then
			x999998_NotifyTip( sceneId, selfId, "Các hÕ cûng không ğü kim nguyên bäo " )
			return
		end
		--ĞèÒªÖ§¸¶µÄ¼Û¸ñ
		--¿ªÊ¼¿Û³ıKim nguyên bäo
		YuanBao(sceneId,selfId,-1,2,tonumber(Data[tyep + 1]))

		--¿ªÊ¼´¦Àí¸øµÀ¾ß
		for i = 1,tonumber(Bata[tyep + 1]) do
			local Item = TryRecieveItem(sceneId,selfId,tonumber(Aata[tyep + 1]),1)
			LuaFnItemBind( sceneId, selfId, Item )
		end
		x999998_SetText(sceneId,selfId,str)--Ğ´ÈëÎÄ±¾Êı¾İ
		x999998_HuiShou(sceneId,selfId,4,tyep,num)
		x999998_NotifyTip( sceneId, selfId, "Thành công tiêu phí"..Data[tyep + 1].."Kim nguyên bäo, chuµc ğ°"..Bata[tyep + 1].."Cái".."#{_ITEM"..Aata[tyep + 1].."}" )
	end
end

function x999998_KaiShiHuiShou(sceneId,selfId,tyep,num)--ÎïÆ·»ØÊÕ·ÖÀà£¬±¦Ê¯µÄ»°Áí×ö´¦Àí
	local itemid = LuaFnGetItemTableIndexByIndex( sceneId, selfId, tyep )
	if itemid >= 50000000 then
		x999998_BaoShi (sceneId, selfId, tyep,num)
		return
	end
	local jiage = 0
	for i = 1,getn(x999998_Item) do--ÕÒ³ö¸ÃÎïÆ·µÄ¼Û¸ñ
		if x999998_Item[i][1] == itemid then
			jiage = x999998_Item[i][2]
		end
	end
	if jiage == 0 then
		x999998_NotifyTip( sceneId, selfId, "Hi®n tÕi v§t ph¦m không h² trş thu h°i, vui lòng liên h® quän lı" )
		return
	end
	if LuaFnGetAvailableItemCount(sceneId, selfId, itemid) < num then
		x999998_NotifyTip( sceneId, selfId, "BÕn cûng không ğü s¯ lßşng có th¬ thu h°i" )
		return
	end
	if LuaFnDelAvailableItem(sceneId,selfId,itemid, num) ~= 1 then
		x999998_NotifyTip( sceneId, selfId, "V§t ph¦m thu h°i th¤t bÕi, ki¬m tra có hay không ğã khóa 1" )
		return
	end
	YuanBao(sceneId,selfId,-1,1,jiage*num)
	x999998_NotifyTip( sceneId, selfId, "Chúc m×ng bÕn thành công thu h°i[#{_ITEM"..itemid.."}]"..num.."Cái, ğã ğÕt ğßşc"..jiage*num.."Kim nguyên bäo." )
	local DataStr = x999998_GetText(sceneId,selfId)
	local NewStr =  itemid.."\t"..num.."\t"..jiage.."\t"..num*jiage.."\n"..DataStr
	x999998_SetText(sceneId,selfId,NewStr)

	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,LuaFnGetAvailableItemCount(sceneId, selfId, LuaFnGetItemTableIndexByIndex( sceneId, selfId, tyep )))
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 201912181)
end

function x999998_BaoShi (sceneId, selfId, tyep,num)
	local itemid = LuaFnGetItemTableIndexByIndex( sceneId, selfId, tyep )--µÃµ½±¦Ê¯ID
	if itemid >= 59000001 and itemid <= 59000033 then
		x999998_NotifyTip( sceneId, selfId, "Không nên sØ døng tô ği¬m Bäo ThÕch ğªn l×a d¯i ta" )
		return
	end
	local GemLevel = mod(floor(itemid/100000),10)--µÃµ½±¦Ê¯µÈ¼¶
	if x999998_ItemYuanBao[GemLevel] == nil then
		x999998_NotifyTip( sceneId, selfId, "Chßa ğßşc h² trş Bäo ThÕch thu h°i, vui lòng liên h® quän lı" )
		return
	end
	if LuaFnGetAvailableItemCount(sceneId, selfId, itemid) < num then
		x999998_NotifyTip( sceneId, selfId, "BÕn cûng không ğü s¯ lßşng có th¬ thu h°i" )
		return
	end
	if LuaFnDelAvailableItem(sceneId,selfId,itemid, num) ~= 1 then
		x999998_NotifyTip( sceneId, selfId, "V§t ph¦m thu h°i th¤t bÕi, ki¬m tra có hay không ğã khóa 2" )
		return
	end
	YuanBao(sceneId,selfId,-1,1,x999998_ItemYuanBao[GemLevel]*num)
	x999998_NotifyTip( sceneId, selfId, "Chúc m×ng bÕn thành công thu h°i[#{_ITEM"..itemid.."}]"..num.."Cái, ğã ğÕt ğßşc"..x999998_ItemYuanBao[GemLevel]*num.."Kim nguyên bäo." )
	local DataStr = x999998_GetText(sceneId,selfId)
	local NewStr =  itemid.."\t"..num.."\t"..x999998_ItemYuanBao[GemLevel].."\t"..x999998_ItemYuanBao[GemLevel]*num.."\n"..DataStr
	x999998_SetText(sceneId,selfId,NewStr)

	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,LuaFnGetAvailableItemCount(sceneId, selfId, LuaFnGetItemTableIndexByIndex( sceneId, selfId, tyep )))
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId, 201912181)
end

function x999998_SetText(sceneId,selfId,tyep)--Ğ´ÈëÎÄ±¾Êı¾İ
	local FileData = tostring(tyep)
	local Guid = LuaFnGetGUID(sceneId,selfId)
	local handle = openfile("./Config/HuiShou/"..tostring(Guid)..".txt", "wb+")
	if handle ~= nil then
		write(handle, FileData)
		closefile(handle)
	end
end

function x999998_GetText(sceneId,selfId)--µÃµ½µ±Ç°ÎÄ±¾Êı¾İ
	local myGuid = LuaFnGetGUID(sceneId, selfId)
	local DataStr = ""
	local handle = openfile("./Config/HuiShou/"..tostring(myGuid)..".txt", "r+")
	if handle ~= nil then
			local Data_Line = read(handle, "*a")			
			if Data_Line == nil then
				return
			end
		DataStr = DataStr..tostring(Data_Line)	
		closefile(handle)
	end
return DataStr
end


function x999998_ShuHuiGetText(sceneId,selfId)--Êê»ØÊı¾İÎÄ±¾
	local myGuid = LuaFnGetGUID(sceneId, selfId)
	local Data,Bata,Aata,Cata = {"","","","","","","","","","","",""},{"","","","","","","","","","","",""},{"","","","","","","","","","","",""},{"","","","","","","","","","","",""}
	local handle = openfile("./Config/HuiShou/"..tostring(myGuid)..".txt", "r+")
	if handle ~= nil then
		for i=1,12 do
			local Data_Line = read(handle, "*l")			
			if Data_Line == nil then
				break
			end
			if Data_Line == "" then
				break
			end			
		local x,y,Date,Bate,Aate,Cate = strfind(Data_Line,"(.*)\t(.*)\t(.*)\t(.*)")
		if Date ~= "" or Date ~= nil then
		Data[i],Bata[i],Aata[i],Cata[i] = Date,Bate,Aate,Cate 
		end
		end
		closefile(handle)
	end
return Data,Bata,Aata,Cata
end

--´ò¿ª±³°üËæÉíÒøĞĞ
function x999998_OpenPacketBank(sceneId,selfId)
	--¼ì²éÔÂ¿¨ÊÇ²»ÊÇÓĞ ¼ì²évipÈ¨ÏŞ
	local VIPPOINT = GetMissionData(sceneId,selfId,VIP_POINT)
	local nVipLevel = CallScriptFunction( 999995, "GetVIPMsg_NEW",sceneId, selfId ,VIPPOINT) --[BUG 112] ĞŞ¸´VIPµÈ¼¶»ñÈ¡ BY Ò×Çà
	--if GetMissionDataEx(sceneId,selfId,MD_WEEK_CARD) == 0 and LuaFnGetAccoutVipLevel(sceneId,selfId) < 1 then
	if GetMissionDataEx(sceneId,selfId,MD_WEEK_CARD) == 0 and nVipLevel < 1 then
		x999998_NotifyTip( sceneId, selfId, "BÕn thßşng không th¬ m· ngân kh¯ trên ngß¶i, vui lòng kích hoÕt thë du long ho£c là quy«n hÕn vip ğ¯i v¾i")
		return
	end
	BankBegin(sceneId, selfId, selfId);
end
function x999998_UICommand( sceneId, selfId, ItemID, UICODE)
	if UICODE > 100 and 201812032 ~= UICODE then --ÕâÀï¼´ÎªË¢ĞÂ×°±¸ÊôĞÔµÄº¯Êı
	    x999998_RefreshServerAttr(sceneId, selfId, UICODE)
	    return
	end
	--ÊıÁ¿ÌØĞ´ 2019-10-29 09:33:14 åĞÒ£×Ó
	local count = 0
	if ItemID == 20502001 then
		count = LuaFnMtl_GetCostNum(sceneId,selfId,20502001,20502006)
	elseif ItemID == 20502002 then
		count = LuaFnMtl_GetCostNum(sceneId,selfId,20502002,20502007)
	elseif ItemID == 20502003 then
		count = LuaFnMtl_GetCostNum(sceneId,selfId,20502003,20502008)
	end
	BeginUICommand( sceneId )
	    UICommand_AddInt( sceneId, count)
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 201812032 )--ĞÂ½çÃæ
	return
end
function x999998_RefreshServerAttr(sceneId, selfId, Code)
	if Code == 102 then --Ë¢ĞÂbuffĞÅÏ¢
	    CallScriptFunction(999996, "RefreshSepcialBuffMsg", sceneId, selfId)
		return
	end
end
--===================================
--ÎäÁÖÍ¼¼øÌáÊ¾
--===================================
function x999998_PlayerGuide(sceneId,selfId,nLevel)
    --×¢Òâ£¬´Ëº¯Êı½öÏŞÔÚÉı¼¶µÄÊ±ºòµ÷ÓÃ
	local nIndex = -1
	if nLevel <= 10 then
	    nIndex = 0
	elseif nLevel == 30 then
		nIndex = 1
	elseif nLevel == 35 then
		nIndex = 2
	elseif nLevel == 40 then
		nIndex = 3
	elseif nLevel == 45 then
		nIndex = 4
	elseif nLevel == 50 then
		nIndex = 5
	elseif nLevel == 55 then
		nIndex = 6
	elseif nLevel == 60 then
		nIndex = 7
	elseif nLevel == 65 then
		nIndex = 8
	elseif nLevel == 70 then
		nIndex = 9
	elseif nLevel == 75 then
		nIndex = 10
	elseif nLevel == 80 then
		nIndex = 11
	elseif nLevel == 89 then
		nIndex = 12
	end
	if nIndex ~= -1 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, nIndex)
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 201901141)
	end
end
--**********************************
--ĞÑÄ¿ÌáÊ¾
--**********************************
function x999998_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end