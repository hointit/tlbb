-- Ìì¹¤¿ªÎïÁìÈ¡ÈËÃñ±Ò²ÄÁÏ
-- ´´½¨ÈË[ QUFEI 2007-09-21 15:07 UPDATE BugID 24677 ]

x210244_g_ScriptId = 210244

x210244_g_Update = {

    ["id01"] = 50,
    ["id02"] = 60,
    ["id03"] = 70,
    ["id04"] = 80,
    ["id05"] = 90,
    ["id06"] = 100,
    ["id07"] = 130,
    ["id08"] = 140,

}

--ÌáÊ¾ÐÅÏ¢
x210244_g_msg = {

    ["jl30"]	= "#c33ffcclînh #cFF0000c¤p 30 #G(Bäo ThÕch c¤p 4)#Yph¥n thß·ng", 
    ["jl40"]	= "#c33ffcclînh #cFF0000c¤p 40 #G(Bäo ThÕch c¤p 4)#Yph¥n thß·ng", 
    ["jl50"]	= "#c33ffcclînh #cFF0000c¤p 50 #G(Bäo ThÕch c¤p 5)#Yph¥n thß·ng", 
    ["jl60"]	= "#c33ffcclînh #cFF0000c¤p 60 #G(Bäo ThÕch c¤p 5)#Yph¥n thß·ng", 
    ["jl70"]	= "#c33ffcclînh #cFF0000c¤p 70 #G(Bäo ThÕch c¤p 6)#Yph¥n thß·ng", 
    ["jl80"]	= "#c33ffcclînh #cFF0000c¤p 80 #G(Bäo ThÕch c¤p 6)#Yph¥n thß·ng", 
    ["jl90"]	= "#c33ffcclînh #cFF0000c¤p 90 #G(Bäo ThÕch c¤p 7)#Yph¥n thß·ng", 
    ["jl100"]	= "#c33ffcclînh #cFF0000c¤p 100 #G(Bäo ThÕch c¤p 7)#Yph¥n thß·ng", 

}

--½±Àø±ê¼Ç
x210244_g_flag = {

    [30]	= MF_LINGQUYUANBAOVIP,
    [40]	= MF_TianGongJiangli60,
    [50]	= MF_TianGongJiangli70,
    [60]	= MF_TianGongJiangli80,
    [70]	= MF_BUCHANG_MONEY,
    [80]	= MF_BUCHANG_STONE,
    [90]	= MF_BUCHANG_EQUIP,
    [100]	= MF_ActiveJuCard,
}

--²ÄÁÏ½±Àø
-- 60 ÃÞ²¼ËéÆ¬
-- 70 ¾«ÌúËéÆ¬
-- 80 ÃØÒøËéÆ¬
x210244_g_CaiLiaoJiangLi = {

    [30]	= { NG = 50413004, WG = 39910002 },
    [40]	= { NG = 50413004, WG = 39910002 },
    [50]	= { NG = 50513004, WG = 39910003 },
    [60]	= { NG = 50513004, WG = 39910003 },
    [70]	= { NG = 50613004, WG = 39910004 },
    [80]	= { NG = 50613004, WG = 39910004 },
    [90]	= { NG = 50713004, WG = 39910005 },
    [100]	= { NG = 50713004, WG = 39910005 },

}

x210244_g_PlayerLevel = 0

--**********************************
--ÁÐ¾ÙÊÂ¼þ
--**********************************
function x210244_OnEnumerate( sceneId, selfId, targetId )	
		
	BeginEvent(sceneId)
	
		if GetLevel( sceneId, selfId ) >= 10 then
			AddNumText( sceneId, x210244_g_ScriptId,"#e0e8de5#Ylînh #Gcao c¤p Bäo ThÕch #Wph¥n thß·ng", 6, 105 )
			--AddNumText( sceneId, x210244_g_ScriptId, "#{TGKW_20070918_004}", 11, 106 )
		end	
			
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
		
end

function x210244_OnDefaultEvent( sceneId, selfId, targetId )
	
	local	key	= GetNumText()
	x210244_g_PlayerLevel = GetNumText()
			
	if key == 105 then
		BeginEvent(sceneId)
		
		AddText(sceneId,"  #e0e8de5#Yvînh cØu Thiên Long Chào m×ng bÕn......")				
		AddNumText( sceneId, x210244_g_ScriptId, x210244_g_msg["jl50"], 6, x210244_g_Update["id01"] )	
		AddNumText( sceneId, x210244_g_ScriptId, x210244_g_msg["jl60"], 6, x210244_g_Update["id02"] )	
		AddNumText( sceneId, x210244_g_ScriptId, x210244_g_msg["jl70"], 6, x210244_g_Update["id03"] )	
		AddNumText( sceneId, x210244_g_ScriptId, x210244_g_msg["jl80"], 6, x210244_g_Update["id04"] )	
		AddNumText( sceneId, x210244_g_ScriptId, x210244_g_msg["jl90"], 6, x210244_g_Update["id05"] )	
		AddNumText( sceneId, x210244_g_ScriptId, x210244_g_msg["jl100"], 6, x210244_g_Update["id06"] )	
		AddNumText( sceneId, x210244_g_ScriptId, x210244_g_msg["jl130"], 6, x210244_g_Update["id07"] )	
		AddNumText( sceneId, x210244_g_ScriptId, x210244_g_msg["jl140"], 6, x210244_g_Update["id08"] )	
		
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
	
	elseif key == 106 then
		BeginEvent(sceneId)	
			AddText( sceneId, "#{TGKW_20070918_002}" )
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
		return
	elseif key == x210244_g_Update["id01"] or key == x210244_g_Update["id02"] or key == x210244_g_Update["id03"] or key == x210244_g_Update["id04"] or key == x210244_g_Update["id05"] or key == x210244_g_Update["id06"] or key == x210244_g_Update["id07"] or key == x210244_g_Update["id08"] then
		x210244_OnTianGongKaiWu( sceneId, selfId, targetId )
		return
	end	
	
end

function x210244_OnTianGongKaiWu( sceneId, selfId, targetId )
		
	local mylevel = GetLevel( sceneId, selfId )
		
	if mylevel < x210244_g_PlayerLevel then
		local strText = format("c¤p cüa bÕn không ðü, ðþi c¤p ðÕt t¾i %d c¤p lÕi ðªn tìm ta nào.", x210244_g_PlayerLevel )
		x210244_TalkMsg( sceneId, selfId, targetId, strText )	
		return
	end
		
	local index =	GetMissionFlag( sceneId, selfId, x210244_g_flag[x210244_g_PlayerLevel] )
		
	if index == 1 then
		x210244_TalkMsg( sceneId, selfId, targetId, "bÕn ðã lînh quá hÕn ph¥n thß·ng, không th¬ tái lînh." )	
		return
	end
	
	if LuaFnGetMaterialBagSpace( sceneId, selfId ) < 2 then
		x210244_TalkMsg( sceneId, selfId, targetId, "  túi ð° cüa ngß½i túi ð° cµt nguyên li®u không ðü , sØa sang lÕi sau ðó lÕi ðªn tìm ta." )
		return
	end
	-- ½±Àø²ÄÁÏ
	local bagpos01 = TryRecieveItem( sceneId, selfId, x210244_g_CaiLiaoJiangLi[x210244_g_PlayerLevel].NG, QUALITY_MUST_BE_CHANGE )	-- ·Å²»ÏÂ¾ÍÃ»ÓÐÁË
	local bagpos02 = TryRecieveItem( sceneId, selfId, x210244_g_CaiLiaoJiangLi[x210244_g_PlayerLevel].WG, QUALITY_MUST_BE_CHANGE )	-- ·Å²»ÏÂ¾ÍÃ»ÓÐÁË
	--local bagpos03 = TryRecieveItem( sceneId, selfId, x210244_g_CaiLiaoJiangLi[x210244_g_PlayerLevel], QUALITY_MUST_BE_CHANGE )	-- ·Å²»ÏÂ¾ÍÃ»ÓÐÁË
	--local bagpos04 = TryRecieveItem( sceneId, selfId, x210244_g_CaiLiaoJiangLi[x210244_g_PlayerLevel], QUALITY_MUST_BE_CHANGE )	-- ·Å²»ÏÂ¾ÍÃ»ÓÐÁË
	
	local itemInfo = GetBagItemTransfer( sceneId, selfId, bagpos01 )
	local itemName = GetBagItemTransfer( sceneId, selfId, bagpos02 )
		
	-- Ç¿ÖÆ°ó¶¨										
	local	bindidx01	=	LuaFnItemBind( sceneId, selfId, bagpos01 )
	local	bindidx02	=	LuaFnItemBind( sceneId, selfId, bagpos02 )
	--local	bindidx03	=	LuaFnItemBind( sceneId, selfId, bagpos03 )
	--local	bindidx04	=	LuaFnItemBind( sceneId, selfId, bagpos04 )
	
	if bindidx01 ~= 1 or bindidx02 ~= 1 then
		local bindmsg = "c¯ ð¸nh th¤t bÕi"													
		BeginEvent( sceneId )
			AddText( sceneId, bindmsg )
		EndEvent( sceneId )
		DispatchMissionTips( sceneId, selfId )
		return
	end
		
	SetMissionFlag( sceneId, selfId, x210244_g_flag[x210244_g_PlayerLevel], 1 )
	
	LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,18,1000)
	local retmsg = format("#Y%s#Wcùng v¾i #G%s#Wv§t ph¦m lînh thành công", GetItemName(sceneId,x210244_g_CaiLiaoJiangLi[x210244_g_PlayerLevel].NG), GetItemName(sceneId,x210244_g_CaiLiaoJiangLi[x210244_g_PlayerLevel].WG) )
	x210244_TalkMsg( sceneId, selfId, targetId, retmsg )	

	-- ·¢ËÍÏµÍ³¹«¸æ										
	local playername = GetName(sceneId, selfId)
	local strText = format("#gffff00#{_INFOUSR%s}#{TGKW_20070918_005}#Y%d#{TGKW_20070918_006}#e0e8de5#G#{_INFOMSG%s}#Wcùng v¾i #e0e8de5#G#{_INFOMSG%s}#Wcác #G1 cái.", playername, x210244_g_PlayerLevel, itemInfo, itemName)										
	BroadMsgByChatPipe(sceneId, selfId, strText, 4)
end

--**********************************
--ÏûÏ¢ÌáÊ¾
--**********************************
function x210244_MsgBox( sceneId, selfId, str )	
	BeginEvent( sceneId )
		AddText( sceneId, str )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

--**********************************
--¶Ô»°ÌáÊ¾
--**********************************
function x210244_TalkMsg( sceneId, selfId, targetId, str )	
	BeginEvent(sceneId)
      AddText(sceneId, str)      
  EndEvent(sceneId)
  DispatchEventList(sceneId,selfId,targetId)    
end
