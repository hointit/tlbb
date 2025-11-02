x999999_g_scriptId = 999999
--**********************************
--ÊÂ¼þ½»»¥Èë¿Ú
--**********************************
function x999999_OnDefaultEvent( sceneId, selfId,targetId )
	BeginEvent(sceneId)
        AddText(sceneId,"#{CFKYH_120723_82}")
	   	AddNumText( sceneId, x999999_g_scriptId, "Kích hoÕt Thë Tài Phú", 2, 11 )
	   	AddNumText( sceneId, x999999_g_scriptId, "Kích hoÕt Thë Tiêu Dao Kim", 2, 13 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end
--**********************************
--ÊÂ¼þÁÐ±íÑ¡ÖÐÒ»Ïî
--**********************************
function x999999_OnEventRequest( sceneId, selfId, targetId, eventId )

   if GetNumText() == 11 then
	BeginEvent(sceneId)
          AddText(sceneId,"    Thë Tài Phú Tiêu Dao giang h° là ðáp tÕ quäng ðÕi ngß¶i ch½i, ð£c bi®t khai thông cdkey ð±i t£ng ph¦m hoÕt ðµng, ngß¶i ch½i thông qua nh§p cdk có th¬ ðÕt ðßþc tß½ng Ñng ph¥n thß·ng.")
	   	AddNumText( sceneId, x999999_g_scriptId, "Kích hoÕt thë tài phú", 2, 101 )
	   	AddNumText( sceneId, x999999_g_scriptId, "V« Thë Tài Phú", 11, 201 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
   end

   if GetNumText() == 13 then
	BeginEvent(sceneId)
          AddText(sceneId,"    Thë Tiêu Dao Kim Tiêu Dao là ðáp tÕ ð£c thù c¯ng hiªn ngß¶i sØ døng mà khai thông cdkey ð±i t£ng ph¦m hoÕt ðµng!")
	   	AddNumText( sceneId, x999999_g_scriptId, "Thë Tiêu Dao Kim ð±i", 2, 103 )
	   	AddNumText( sceneId, x999999_g_scriptId, "V« Thë Tiêu Dao Kim", 11, 203 )
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
   end

   if GetNumText() == 101 then
      BeginUICommand( sceneId )
        UICommand_AddInt( sceneId, targetId )
        EndUICommand( sceneId )
      DispatchUICommand( sceneId, selfId, 20170430 )
   end

   if GetNumText() == 102 then
      BeginUICommand( sceneId )
        UICommand_AddInt( sceneId, targetId )
        EndUICommand( sceneId )
      DispatchUICommand( sceneId, selfId, 20170431 )
   end

   if GetNumText() == 103 then
      BeginUICommand( sceneId )
        UICommand_AddInt( sceneId, targetId )
        EndUICommand( sceneId )
      DispatchUICommand( sceneId, selfId, 20170432 )
   end

   if GetNumText() == 201 then
	BeginEvent(sceneId)
          AddText(sceneId,"    Thë Tài Phú Tiêu Dao giang h° là ðáp tÕ quäng ðÕi ngß¶i ch½i, ð¦y d¶i ði hß thë ð±i t£ng ph¦m hoÕt ðµng, chúng ta s¨ · Tiêu Dao không ð¸nh kÏ  ð¦y d¶i ði rút thåm l­ v§t hoÕt ðµng. Phàm là tr×u ðªn cdk ngß¶i ch½i, có th¬ b¢ng cdk tÕi ÐÕi Lý #GÐô ÐÕi Säng #W ð¬ ð±i quà t£ng, thë này làm mµt l¥n tính tiêu hao tam giác, ð±i thành công sau khi cdk tñ ðµng m¤t ði hi®u lñc. Nhi«u h½n hoÕt ðµng vui lòng chú ý Tiêu Dao giang h° trang chü trÕm")
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
   end

   if GetNumText() == 202 then
	BeginEvent(sceneId)
          AddText(sceneId,"    Chßa ðßþc m·")
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
   end

   if GetNumText() == 203 then
	BeginEvent(sceneId)
          AddText(sceneId,"    Thë Tiêu Dao Kim Tiêu Dao là ðáp tÕ ð£c thù c¯ng hiªn ngß¶i sØ døng mà ð¦y d¶i ði hß thë ð±i t£ng ph¦m hoÕt ðµng. Có th¬ b¢ng cdk tÕi ÐÕi Lý #GÐô ÐÕi Säng #Wð¬ ð±i chí tôn ðÕi l­ bao mµt ph¥n. Cäm tÕ m÷i ngß¶i ð¯i v¾i Tiêu Dao giang h° h² trþ.")
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
   end
end

--**********************************
--ÆÁÄ»ÖÐ¼äÌáÊ¾
--**********************************
function x999999_tips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

