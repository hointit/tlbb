-- 210243
-- Òø°¨Ñ©Ô­¶Ò»»Ê±×°

x210243_g_ScriptId = 210243

x210243_g_ItemId = {
										{mp=0,Item=10124009,mpname="phái Thiªu Lâm"},
										{mp=1,Item=10124010,mpname="phái Minh Giáo"},
										{mp=2,Item=10124011,mpname="phái Cái Bang"},
										{mp=4,Item=10124012,mpname="phái Nga Mi"},
										{mp=3,Item=10124013,mpname="phái Võ Ðang"},
										{mp=5,Item=10124014,mpname="phái Tinh Túc"},
										{mp=7,Item=10124015,mpname="phái Thiên S½n"},
										{mp=8,Item=10124016,mpname="phái Tiêu Dao"},
										{mp=6,Item=10124017,mpname="phái Thiên Long"},
										{mp=10,Item=10124341,mpname="phái Mµ Dung"},
										{mp=11,Item=10124382,mpname="phái Ðß¶ng Môn"},
										{mp=12,Item=10124386,mpname="phái QuÖ C¯c"},
										{mp=9,Item=0},
}

x210243_g_Stone = {id=30505122, num=20} --°ó¶¨µÄ
x210243_g_Stone2 = {id=30505135, num=20} --Ã»°ó¶¨µÄ

--**********************************
--ÈÎÎñÈë¿Úº¯Êý
--**********************************
function x210243_OnDefaultEvent( sceneId, selfId, targetId )
	
	if GetNumText() == 1   then
		BeginEvent(sceneId)
			AddText(sceneId, "#Ylînh Th¶i Trang môn phái cao c¤p" );
			AddText(sceneId, "  có mµt v¸ læ hành gia ðã t×ng ngÕc nhiên phát hi®n, ngân ngai Tuyªt Nguyên mµt ít quái v§t trên ngß¶i khä nång mang theo hæu th¥n bí #Yquái v§t nh§t kí b±n #W. Nªu các hÕ nång giúp h¡n tìm ðªn 20 b±n #Yquái v§t nh§t kí b±n #W, là có th¬ ðÕt ðßþc h¡n t£ng cho nh¤t ki®n Th¶i Trang môn phái cao c¤p.#r thª nào, các hÕ tính trao ð±i sao!" );
			AddNumText(sceneId, x210243_g_ScriptId,"thay ð±i", 8, 3);
			AddNumText(sceneId, x210243_g_ScriptId,"hüy bö", 8, 4);
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end

	if GetNumText() == 4   then
		BeginUICommand(sceneId)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 1000)
		return
	end
	
	if GetNumText() == 3   then
		-- 0£¬¿´Íæ¼ÒÊÇ²»ÊÇÓÐÕýÈ·µÄÃÅÅÉ
		local nMenpai = GetMenPai(sceneId,selfId)
		if nMenpai == 9 then
			BeginEvent(sceneId)
				AddText(sceneId, "  các hÕ vçn chßa có gia nh§p mµt cái môn phái, chï có Th§p Nh¸ ðÕi môn phái ð® tØ m¾i có th¬ ð±i Th¶i Trang môn phái cao c¤p.");
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end
		
		-- 1£¬¼ì²âÍæ¼ÒÉíÉÏÊÇ²»ÊÇÓÐ×ã¹»µÄÊ¯Í·
		local HaveAllItem = 1
		if (GetItemCount(sceneId, selfId, x210243_g_Stone.id) + GetItemCount(sceneId, selfId, x210243_g_Stone2.id)) < x210243_g_Stone.num   then
			HaveAllItem = 0
		end
	
		
		if HaveAllItem == 0  then
			BeginEvent(sceneId)
				AddText(sceneId, "  các hÕ c¥n c¥m 20 cái quái v§t nh§t kí b±n m¾i có th¬ ð±i Th¶i Trang môn phái cao c¤p." );
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end
		
		-- 2£¬¼ì²âÍæ¼ÒµÄÕâÌ×ËéÆ¬ÊÇ²»ÊÇ¶¼ÄÜ¹»É¾³ý
		local AllItemCanDelete = 1
		local Stone1_Num = LuaFnGetAvailableItemCount(sceneId, selfId, x210243_g_Stone.id)
		local Stone2_Num = LuaFnGetAvailableItemCount(sceneId, selfId, x210243_g_Stone2.id)

		if Stone1_Num+Stone2_Num < x210243_g_Stone.num   then
			AllItemCanDelete = 0
		end
		
		if AllItemCanDelete == 0  then
			BeginEvent(sceneId)
				AddText(sceneId, "    kh¤u tr× v§t ph¦m trên ngß¶i các hÕ th¤t bÕi, vui lòng ki¬m tra ngß½i là không ðúng ð¯i v¾i v§t ph¦m khóa, ho£c là v§t ph¦m thuµc vào giao d¸ch trÕng thái." );
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
			return
		end
		
		--¿Û³ýÎïÆ·Ç°»ñµÃÎïÆ·
		local	bagpos = -1
		if Stone1_Num > 0 then
		  bagpos = GetBagPosByItemSn(sceneId, selfId, x210243_g_Stone.id)
		elseif Stone1_Num == 0 and Stone2_Num > 0 then
		  bagpos = GetBagPosByItemSn(sceneId, selfId, x210243_g_Stone2.id)
		end
		
		local GemItemInfo
		if bagpos ~= -1 then
		  GemItemInfo = GetBagItemTransfer( sceneId, selfId, bagpos )
		end

		
		-- 3£¬¼ì²âÍæ¼ÒÉíÉÏÊÇ²»ÊÇÓÐ¿Õ¼ä·Å½±Àø
		local nItemId = 0
		local nMenpaiName = ""
		for i=1, 10  do
			if nMenpai == x210243_g_ItemId[i].mp  then
				nItemId = x210243_g_ItemId[i].Item
				nMenpaiName = x210243_g_ItemId[i].mpname
			end
		end
		
		if nItemId==0  then
			return
		end

	 	BeginAddItem(sceneId)
			AddItem( sceneId, nItemId, 1 )
		local ret = EndAddItem(sceneId,selfId)
		
		local delret = 1
		if ret == 1  then
		--¿ªÊ¼¿Û³ýÎïÆ·
			local DeleteNum = LuaFnGetAvailableItemCount(sceneId, selfId, x210243_g_Stone.id);
			if(DeleteNum >= x210243_g_Stone.num) then
			--¿Û³ý°ó¶¨µÄ
				if LuaFnDelAvailableItem(sceneId, selfId, x210243_g_Stone.id, x210243_g_Stone.num) == 0   then
					delret = 0
				end
			elseif(DeleteNum == 0) then
			--¿Û³ýÃ»ÓÐ°ó¶¨µÄ
				if LuaFnDelAvailableItem(sceneId, selfId, x210243_g_Stone2.id, x210243_g_Stone.num) == 0   then
					delret = 0
				end
			else
			--ÏÈ¿Û³ýÃ»°ó¶¨µÄÔÙ¿Û³ý°ó¶¨µÄ
				if LuaFnDelAvailableItem(sceneId, selfId, x210243_g_Stone.id, DeleteNum) == 0   then
					delret = 0
				end
				
				DeleteNum = x210243_g_Stone.num - DeleteNum;  --»¹ÒªÉ¾³ýµÄ
				if LuaFnDelAvailableItem(sceneId, selfId, x210243_g_Stone2.id, DeleteNum) == 0   then
					delret = 0
				end
				
			end
			
			if delret == 1  then
				AddItemListToHuman(sceneId,selfId)
				LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,18,1000)
				
				-- ÌáÊ¾Íæ¼Ò
				BeginEvent(sceneId)
					AddText(sceneId, "bÕn ðã ðÕt ðßþc" .. nMenpaiName .. "cao c¤p môn phái trang phøc nh¤t ki®n." );
				EndEvent(sceneId)
				DispatchMissionTips(sceneId,selfId)
				
				-- ·¢ÊÀ½ç¹«¸æ
				local str = ""
				local rand = random(3)
				
				if rand == 1  then
					str = format("#Pðµt nhiên! Thiên hôn ð¸a ám, m÷i ngß¶i ð«u không biªt làm sao, nguyên lai là #{_INFOUSR%s} sØ døng #G20 b±n #{_INFOMSG%s}#P ð±i l¤y ðªn ko có xu¤t kì hæu ghen t¸ ngß¶i bên ngoài  #G %s cao c¤p môn phái Th¶i Trang#P!", GetName(sceneId,selfId), GemItemInfo, nMenpaiName)
				elseif rand == 2  then
					str = format("#Poa nha!#{_INFOUSR%s} sØ døng #G20 b±n #{_INFOMSG%s}#P hoán ðªn #G %s cao c¤p môn phái Th¶i Trang #p, m£c vào sau khi th§t sñ là kinh ngß¶i chói m¡t!", GetName(sceneId,selfId), GemItemInfo, nMenpaiName)
				else
					str = format("#P#{_INFOUSR%s}sØ døng #G20 b±n #{_INFOMSG%s}#P hoán ðªn #G %s cao c¤p môn phái Th¶i Trang #P! Chúc m×ng! Chúc m×ng! Tái chúc m×ng!", GetName(sceneId,selfId), GemItemInfo, nMenpaiName)
				end
				
				BroadMsgByChatPipe(sceneId, selfId, str, 4)
				
				-- ¹Ø±Õ´°¿Ú
				BeginUICommand(sceneId)
				EndUICommand(sceneId)
				DispatchUICommand(sceneId,selfId, 1000)
				return
			end
		end
		return

	end
	
	if GetNumText() == 2   then
		BeginEvent(sceneId)
			AddText(sceneId, "#{function_help_094}" );
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
end

--**********************************
--ÁÐ¾ÙÊÂ¼þ
--**********************************
function x210243_OnEnumerate( sceneId, selfId, targetId )
	
	AddNumText(sceneId, x210243_g_ScriptId,"lînh Th¶i Trang môn phái cao c¤p", 6, 1);
	AddNumText(sceneId, x210243_g_ScriptId,"lînh Th¶i Trang cao c¤p môn phái gi¾i thi®u", 0, 2);

end

--**********************************
--¼ì²â½ÓÊÜÌõ¼þ
--**********************************
function x210243_CheckAccept( sceneId, selfId )
end

--**********************************
--½ÓÊÜ
--**********************************
function x210243_OnAccept( sceneId, selfId, targetId )
end

--**********************************
--·ÅÆú
--**********************************
function x210243_OnAbandon( sceneId, selfId )
end


--**********************************
--¼ì²âÊÇ·ñ¿ÉÒÔÌá½»
--**********************************
function x210243_CheckSubmit( sceneId, selfId )
end

--**********************************
--Ìá½»
--**********************************
function x210243_OnSubmit( sceneId, selfId, targetId, selectRadioId )
end

--**********************************
--½øÈëÇøÓòÊÂ¼þ
--**********************************
function x210243_OnEnterZone( sceneId, selfId, zoneId )
end

