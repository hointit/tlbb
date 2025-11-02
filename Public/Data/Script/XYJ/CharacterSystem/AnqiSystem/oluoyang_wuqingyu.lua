--ÂåÑô
--Î×ÇçÓê
--Author£ºSunyan
x000156_g_ScriptId = 000156

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x000156_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
		AddText( sceneId, "  #{AQJJ_160127_166}" )
--		AddNumText( sceneId, x000156_g_ScriptId, "#Gdæ li®u ki¬m tra", 6, 999 )
		AddNumText( sceneId, x000156_g_ScriptId, "Ám Khí tiªn c¤p", 6, 100 )
		AddNumText( sceneId, x000156_g_ScriptId, "H÷c Ám Khí liên kích thü pháp", 6, 101 )
		AddNumText( sceneId, x000156_g_ScriptId, "Kim Sí Linh Vû tôi ðµc", 6, 102 )
		AddNumText( sceneId, x000156_g_ScriptId, "Kim Sí Linh Vû luy®n ðµc", 6, 103 )
		AddNumText( sceneId, x000156_g_ScriptId, "Tång c¤p sao Ám Khí", 6, 104 )
		AddNumText( sceneId, x000156_g_ScriptId, "T¦y lÕi Ám Khí kÛ nång Liên Kích", 6, 105 )
		AddNumText( sceneId, x000156_g_ScriptId, "v« Kim Sí Linh Vû", 11, 106 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x000156_OnEventRequest( sceneId, selfId, targetId, eventId)
	if GetNumText() == 999 then		
--		BeginAddItem(sceneId)
--			AddItem( sceneId,20800045, 50 )
--			AddItem( sceneId,20800041, 50 )
--			AddItem( sceneId,20800041, 50 )
			
--		EndAddItem(sceneId,selfId)
--		AddItemListToHuman(sceneId,selfId)
--		SetMissionData(sceneId,selfId,337,12344)
	end
    if GetNumText() == 100 then
		BeginUICommand(sceneId)
			UICommand_AddInt( sceneId, 10 )
			UICommand_AddInt( sceneId, targetId )
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 800034)
		return
	elseif GetNumText() == 101 then
	   	BeginEvent(sceneId)
			AddText( sceneId, "  #{AQJJ_160127_30}" )
			AddNumText( sceneId, x000156_g_ScriptId, "xác nh§n", 6, 107 )
			AddNumText( sceneId, x000156_g_ScriptId, "hüy bö", 8, 108 )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	elseif GetNumText() == 102 then
	   BeginUICommand(sceneId)
		UICommand_AddInt( sceneId, 12 )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 800034)
		return
	elseif GetNumText() == 103 then
		BeginUICommand(sceneId)
		UICommand_AddInt( sceneId, 13 )
		UICommand_AddInt( sceneId, targetId )
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 800034)
		return
	elseif GetNumText() == 104 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, 14)
			UICommand_AddInt( sceneId, targetId)
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,  800034)
	elseif GetNumText() == 105 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, 11)
			UICommand_AddInt( sceneId, targetId)
		EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId,  800034)
	end
	if GetNumText() == 106 then
		BeginEvent( sceneId )
		      AddText( sceneId, "#{AQJJ_160127_165}" )
		EndEvent( sceneId )
		DispatchEventList( sceneId, selfId, targetId )
    end
	if GetNumText() == 107 then--Ñ§Ï°°µÆ÷Á¬»÷
	    if GetLevel(sceneId,selfId) < 90 then
			x000156_NotifyFailBox( sceneId, selfId, targetId, "#{AQJJ_160127_31}")
			return
		end
	    local nHaveMoney = GetMoney(sceneId, selfId) + GetMoneyJZ(sceneId, selfId);
	    if (nHaveMoney < 1000000) then  --100½ð
			x900015_NotifyTip(sceneId, selfId, "Thñc xin l²i, trên ngß¶i các hÕ ti«n vàng thiªu, không th¬ tiªp tøc tiªn hành.");
			return 
		end
        local ItemID = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 117)
        if ItemID == 10155008 or ItemID >= 10155100 and ItemID <= 10155139 then
            if HaveSkill( sceneId, selfId, 120 ) < 1 then
				LuaFnCostMoneyWithPriority(sceneId, selfId, 1000000);
                AddSkill(sceneId, selfId, 120)
				x000156_NotifyFailBox( sceneId, selfId, targetId, "#{AQJJ_160127_33}")
			else
				x000156_NotifyFailBox( sceneId, selfId, targetId, "#{AQJJ_160127_32}")
				return
            end
            for i = 756,760 do --°µÆ÷Á¬»÷¡¤²ÔäéÊ½
                if HaveSkill( sceneId, selfId, i ) < 1 then
                    AddSkill(sceneId, selfId, i)
                end
            end
        else
			x000156_NotifyFailBox( sceneId, selfId, targetId, "#{AQJJ_160127_35}")
			return
        end
    end
	if GetNumText() == 108 then--·µ»Ø
	    x000156_OnDefaultEvent( sceneId, selfId,targetId )
	end

end

--**********************************
-- ¶Ô»°´°¿ÚÐÅÏ¢ÌáÊ¾
--**********************************
function x000156_NotifyFailBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
		AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, targetId )
end

--**********************************
-- ÆÁÄ»ÖÐ¼äÐÅÏ¢ÌáÊ¾
--**********************************
function x000156_NotifyFailTips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end