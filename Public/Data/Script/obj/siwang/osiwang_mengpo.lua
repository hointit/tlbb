--ËÀÍö³¡¾°NPC
--ÃÏÆÅ
--ÆÕÍ¨

x077001_g_scriptId=077001

--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x077001_OnDefaultEvent( sceneId, selfId,targetId )
	
	BeginEvent(sceneId)
		AddText(sceneId,"Ngß¶i trë tu±i, tái kiªn! Tái kiªn chính là không th¤y, sau khi tr· v« hªt thäy c¦n th§n. Các hÕ mu¯n ði ðâu ")
		
		if  GetLevel( sceneId, selfId)<10	then			
			AddNumText(sceneId,x077001_g_scriptId,"ÐÕi Lý",9,2)
		end
		
		if	GetLevel( sceneId, selfId)>=10	then			
			AddNumText(sceneId,x077001_g_scriptId,"LÕc Dß½ng",9,0)
			AddNumText(sceneId,x077001_g_scriptId,"Tô Châu",9,1)
			AddNumText(sceneId,x077001_g_scriptId,"ÐÕi Lý",9,2)		
		end
		
		if	GetLevel( sceneId, selfId)>=20	then
			AddNumText(sceneId,x077001_g_scriptId,"Thúc Hà C± Tr¤n",9,4)
		end
		
		if	GetLevel( sceneId, selfId)>=75	then
			AddNumText(sceneId,x077001_g_scriptId,"Lâu Lan",9,5)
		end

		if	GetLevel( sceneId, selfId)>=85	then
			AddNumText(sceneId,x077001_g_scriptId,"#GPhøng Minh Tr¤n",9,6)
		end

		
		AddNumText(sceneId,x077001_g_scriptId,"#{DFBZ_081016_01}",11,3)
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x077001_OnEventRequest( sceneId, selfId, targetId, eventId )

	-- ÂåÑô
	if	GetNumText()==0	then
		CallScriptFunction((400900), "TransferFunc", sceneId, selfId, 0,185,328, 10)
			
	-- ËÕÖÝ
	elseif	GetNumText()==1	then
		CallScriptFunction((400900), "TransferFunc", sceneId, selfId, 1,202,257, 10)
	
	-- ´óÀí
	elseif	GetNumText()==2	then
		CallScriptFunction((400900), "TransferFunc", sceneId, selfId, 2,159,125,1)

	-- Â¥À¼
	elseif	GetNumText()==5	then
		CallScriptFunction((400900), "TransferFunc", sceneId, selfId, 186, 288, 136, 75 )

	-- ·ïÃù
	elseif	GetNumText()==6	then
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 580, 158, 120, 85 )
	end
	
	if	GetNumText()==3	then
		BeginEvent(sceneId)
			AddText( sceneId, "#{DFBZ_081016_02}" )
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return	
	end
	
	-- ÊøºÓ¹ÅÕò
	if	GetNumText()==4	then		--ÊøºÓ¹ÅÕò
		CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 420, 202, 208 )
		return
	end
	
end

--**********************************
--´«ËÍÖÁÊøºÓ¹ÅÕò
--**********************************
function x077001_GotoShuHeGuZhen( sceneId, selfId, targetId )
	CallScriptFunction((400900), "TransferFuncFromNpc", sceneId, selfId, 420, 200, 211, 20 );
	return
end
