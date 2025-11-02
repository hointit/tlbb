--h÷c kÛ nång
--Ê®Èý´óÃÅÅÉ¼¼ÄÜ´«ÊÚ
--2019-9-20 21:48:36 åÐÒ£×Ó Ô¤ÁôÐÂÃÅÅÉÎ»

--MisDescBegin
--½Å±¾ºÅ
x210209_g_ScriptId = 210209

--ÈÎÎñºÅ
x210209_g_MissionId = 449

--ÈÎÎñ¹éÀà
x210209_g_MissionKind = 13

--ÈÎÎñµÀ¾ß±àºÅ
x210209_g_ItemId = 40002108

--ÈÎÎñµÈ¼¶
x210209_g_MissionLevel = 1

--ÊÇ·ñÊÇ¾«Ó¢ÈÎÎñ
x210209_g_IfMissionElite = 0

--ÈÎÎñÃû
x210209_g_MissionName="H÷c kÛ nång"
x210209_g_MissionInfo="  ði tìm mß¶i ba ð® tØ môn Phái h÷c hÕng nh¤t kÛ nång"
x210209_g_MissionTarget="H÷c kÛ nång."
x210209_g_MissionComplete="  ngß½i ðã c¥m ðªn ðây thß tiªn cØ, ta ðây s¨ dÕy cho ngß½i hÕng nh¤t tân thü kÛ nång, c¥n h÷c t§p t¯t, m¾i có th¬ luy®n t§p nhi«u h½n."
x210209_g_Name_0="Tri®u Thiên Sß"

x210209_g_XinShouJiNeng = {
{name="Tu® D¸ch",			skill="H÷c NgoÕi Công Hµ Th¬"},
{name="ThÕch Bäo",			skill="H÷c Ra SÑc Ðä Kích"},
{name="Giän Ninh",			skill="H÷c Yªu HÕi T¤n Công"},
{name="Trß½ng HoÕch",			skill="H÷c Nµi Kình T¤n Công"},
{name="Lµ Tam Nß½ng",		        skill="H÷c S½ C¤p Tr¸ Li®u"},
{name="Häi Phong TØ",		        skill="H÷c Nµi Công Hµ Th¬"},
{name="Phá Tham",			skill="H÷c Phá Tri«n T¤n Công"},
{name="Trình Thanh Sß½ng",		        skill="H÷c S½ C¤p †n Ðµn"},
{name="ÐÕm Thai TØ Vû",	        skill="H÷c CÕm Bçy Thiêu Ð¯t"},
{name="Mµ Dung Truy®n",	                skill="H÷c Tinh Tuy«n Phän Kích"},
{name="Ðß¶ng Døc",	                skill="H÷c Thß½ng ¿ng Kì T§p"},
{name="Dß½ng Ti®m",	                skill="H÷c Khí Huyªt Tß½ng Sinh"},
{name="Hoàng Th¶i Vû",	                skill="#{THDRZ_190613_08}"},
}
-->>end
--MisDescEnd
--**********************************
--ÈÎÎñÈë¿Úº¯Êý
--**********************************
function x210209_OnDefaultEvent( sceneId, selfId, targetId )
	if GetName(sceneId,targetId) ~= x210209_g_Name_0 then
		x210209_OnContinue( sceneId, selfId, targetId )
	end
end

--**********************************
--ÁÐ¾ÙÊÂ¼þ
--**********************************
function x210209_OnEnumerate( sceneId, selfId, targetId )
	
	if x210209_CheckAccept(sceneId,selfId) > 0 then
		if GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[1].name then
			if	HaveSkill(  sceneId, selfId, 104)<0	then
				AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[1].skill,6,-1);
			end
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[2].name	 then
			if	HaveSkill(  sceneId, selfId, 105)<0	then
				AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[2].skill,6,-1);
			end
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[3].name	 then
			if	HaveSkill(  sceneId, selfId, 106)<0	then
				AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[3].skill,6,-1);
			end
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[4].name	then
			if	HaveSkill(  sceneId, selfId, 107)<0	then
				AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[4].skill,6,-1);
			end
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[5].name then
			if	HaveSkill(  sceneId, selfId, 108)<0	then
				AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[5].skill,6,-1);
			end
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[6].name then
			if	HaveSkill(  sceneId, selfId, 109)<0	then
				AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[6].skill,6,-1);
			end
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[7].name then
			if	HaveSkill(  sceneId, selfId, 110)<0	then
				AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[7].skill,6,-1);
			end
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[8].name then
			if	HaveSkill(  sceneId, selfId, 111)<0	then
				AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[8].skill,6,-1);
			end
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[9].name then
			if	HaveSkill(  sceneId, selfId, 112)<0	then
				AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[9].skill,6,-1);
			end
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[10].name then
			if	HaveSkill(  sceneId, selfId, 113)<0	then
				AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[10].skill,6,-1);
			end
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[11].name then
			if	HaveSkill(  sceneId, selfId, 114)<0	then
				AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[11].skill,6,-1);
			end
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[12].name then
			if	HaveSkill(  sceneId, selfId, 115)<0	then
				AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[12].skill,6,-1);
			end
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[13].name then
			if	HaveSkill(  sceneId, selfId, 116)<0	then
				AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[13].skill,6,-1);
			end
		end
	end
	
	if GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[1].name then
		--Ìí¼ÓÃÅÅÉ½éÉÜ
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Thiªu Lâm cån nguyên",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Thiªu Lâm chiªn ð¤u ð£c thù",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Thiªu Lâm cuµc s¯ng ð£c thù",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Thiªu Lâm c± tháp",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[2].name	 then
		--Ìí¼ÓÃÅÅÉ½éÉÜ
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Minh Giáo cån nguyên",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Minh Giáo chiªn ð¤u ð£c thù",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Minh Giáo cuµc s¯ng ð£c thù",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"ðÕi Quang Minh Ði®n",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[3].name	 then
		--Ìí¼ÓÃÅÅÉ½éÉÜ
		AddNumText(sceneId, x210209_g_ScriptId,"Cái Bang cån nguyên",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Cái Bang chiªn ð¤u ð£c thù",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Cái Bang cuµc s¯ng ð£c thù",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Cái Bang t±ng ðà",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[4].name	then
		--Ìí¼ÓÃÅÅÉ½éÉÜ
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Võ Ðang cån nguyên",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Võ Ðang chiªn ð¤u ð£c thù",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Võ Ðang cuµc s¯ng ð£c thù",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Võ Ðang tiên phong",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[5].name then
		--Ìí¼ÓÃÅÅÉ½éÉÜ
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Nga Mi cån nguyên",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Nga Mi chiªn ð¤u ð£c thù",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Nga Mi cuµc s¯ng ð£c thù",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Nga Mi thiên hÕ tú",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[6].name then
		--Ìí¼ÓÃÅÅÉ½éÉÜ
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Tinh Túc cån nguyên",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Tinh Túc chiªn ð¤u ð£c thù",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Tinh Túc cuµc s¯ng hoÕt ð£c thù",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Tinh Túc xuân thu",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[7].name then
		--Ìí¼ÓÃÅÅÉ½éÉÜ
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Thiên Long cån nguyên",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Thiên Long chiªn ð¤u ð£c thù",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Thiên Long cuµc s¯ng hoÕt ð£c thù",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Thiên Long phong tình",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[8].name then
		--Ìí¼ÓÃÅÅÉ½éÉÜ
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Thiên S½n cån nguyên",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Thiên S½n chiªn ð¤u ð£c thù",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Thiên S½n cuµc s¯ng ð£c thù",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"m¶ m¸t Thiên S½n",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[9].name then
		--Ìí¼ÓÃÅÅÉ½éÉÜ
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Tiêu Dao cån nguyên",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Tiêu Dao chiªn ð¤u ð£c thù",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Tiêu Dao cuµc s¯ng ð£c thù",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Lång ba Tiêu Dao",11,13);

	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[10].name then
		--Ìí¼ÓÃÅÅÉ½éÉÜ
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Mµ Dung Phái cån nguyên",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Mµ Dung Phái chiªn ð¤u ð£c thù",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Mµ Dung cuµc s¯ng ð£c thù",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Cô Tô Mµ Dung",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[11].name then
		--Ìí¼ÓÃÅÅÉ½éÉÜ
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Ðß¶ng Môn cån nguyên",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Ðß¶ng Môn chiªn ð¤u ð£c thù",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái Ðß¶ng Môn cuµc s¯ng ð£c thù",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Thøc trung Ðß¶ng Môn",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[12].name then
		--Ìí¼ÓÃÅÅÉ½éÉÜ
		AddNumText(sceneId, x210209_g_ScriptId,"Phái QuÖ C¯c cån nguyên",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái QuÖ C¯c chiªn ð¤u ð£c thù",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Phái QuÖ C¯c cuµc s¯ng ð£c thù",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Thiên môn QuÖ C¯c",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[13].name then
		--Ìí¼ÓÃÅÅÉ½éÉÜ
		AddNumText(sceneId, x210209_g_ScriptId,"#{THDRZ_190613_11}",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"#{THDRZ_190613_12}",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"#{THDRZ_190613_13}",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"#{THDRZ_190613_14}",11,13);
	end

end

--**********************************
--¼ì²â½ÓÊÜÌõ¼þ
--**********************************
function x210209_CheckAccept( sceneId, selfId )
	--ÐèÒªÓÐµÀ¾ß²ÅÄÜ½Ó
	if	HaveItemInBag ( sceneId, selfId, x210209_g_ItemId)>0	then
		return 1
	else
		--return 0
		return 1
	end
end

--**********************************
--½ÓÊÜ
--**********************************
function x210209_OnAccept( sceneId, selfId )
	--¼ÓÈëÈÎÎñµ½Íæ¼ÒÁÐ±í
	AddMission( sceneId,selfId, x210209_g_MissionId, x210209_g_ScriptId, 0, 0, 0 )
	Msg2Player(  sceneId, selfId,"#Ynh§n nhi®m vø: H÷c kÛ nång",MSG2PLAYER_PARA )
end

--**********************************
--·ÅÆú
--**********************************
function x210209_OnAbandon( sceneId, selfId )
	--É¾³ýÍæ¼ÒÈÎÎñÁÐ±íÖÐ¶ÔÓ¦µÄÈÎÎñ
    DelMission( sceneId, selfId, x210209_g_MissionId )
--	CallScriptFunction( SCENE_SCRIPT_ID, "DelSignpost", sceneId, selfId, sceneId, g_SignPost.tip )
end

--**********************************
--¼ÌÐø
--**********************************
function x210209_OnContinue( sceneId, selfId, targetId )
    --Ìá½»ÈÎÎñÊ±µÄËµÃ÷ÐÅÏ¢
    BeginEvent(sceneId)
		AddText(sceneId,x210209_g_MissionName)
		AddText(sceneId,x210209_g_MissionComplete)
		AddText(sceneId,"các hÕ ðem h÷c ðßþc hÕng nh¤t kÛ nång m¾i")
    EndEvent( )
    DispatchMissionContinueInfo(sceneId,selfId,targetId,x210209_g_ScriptId,x210209_g_MissionId)
end

--**********************************
--¼ì²âÊÇ·ñ¿ÉÒÔÌá½»
--**********************************
function x210209_CheckSubmit( sceneId, selfId, selectRadioId )
	if	HaveItemInBag (  sceneId, selfId, x210209_g_ItemId)==1	then
		return 1
	else
		--return 0
		return 1
	end
end

--**********************************
--Ìá½»
--**********************************
function x210209_OnSubmit( sceneId, selfId, targetId, selectRadioId )
	if x210209_CheckSubmit( sceneId, selfId, selectRadioId ) == 1 then
		--Ìí¼ÓÈÎÎñ½±Àø
		DelMission( sceneId, selfId, x210209_g_MissionId )
		MissionCom( sceneId, selfId, x210209_g_MissionId )
		if  GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[1].name	then
			--ÅÐ¶¨Íæ¼ÒÊÇ²»ÊÇÒÑ¾­Ñ§»áÁËÕâ¸ö¼¼ÄÜ£¬»áÁË¾Í²»ÈÃÔÚÑ§Ï°ÁË
			if  HaveSkill(sceneId, selfId, 104) > 0  then
				return
			end
			AddSkill(  sceneId, selfId, 104)
			BeginEvent(sceneId)
				strText = "các hÕ h÷c ðßþc kÛ nång m¾i: Thiªu Lâm tân thü kÛ nång: NgoÕi công hµ th¬"
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[2].name	then
			--ÅÐ¶¨Íæ¼ÒÊÇ²»ÊÇÒÑ¾­Ñ§»áÁËÕâ¸ö¼¼ÄÜ£¬»áÁË¾Í²»ÈÃÔÚÑ§Ï°ÁË
			if  HaveSkill(sceneId, selfId, 105) > 0  then
				return
			end
			AddSkill(  sceneId, selfId, 105)
			BeginEvent(sceneId)
				strText = "các hÕ h÷c ðßþc kÛ nång m¾i: Minh Giáo tân thü kÛ nång: Ra sÑc ðä kích"
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[3].name	then
			--ÅÐ¶¨Íæ¼ÒÊÇ²»ÊÇÒÑ¾­Ñ§»áÁËÕâ¸ö¼¼ÄÜ£¬»áÁË¾Í²»ÈÃÔÚÑ§Ï°ÁË
			if  HaveSkill(sceneId, selfId, 106) > 0  then
				return
			end
			AddSkill(  sceneId, selfId, 106)
			BeginEvent(sceneId)
				strText = "các hÕ h÷c ðßþc kÛ nång m¾i: Cái Bang tân thü kÛ nång: Yªu hÕi t¤n công"
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[4].name	then
			--ÅÐ¶¨Íæ¼ÒÊÇ²»ÊÇÒÑ¾­Ñ§»áÁËÕâ¸ö¼¼ÄÜ£¬»áÁË¾Í²»ÈÃÔÚÑ§Ï°ÁË
			if  HaveSkill(sceneId, selfId, 107) > 0  then
				return
			end
			AddSkill(  sceneId, selfId, 107)
			BeginEvent(sceneId)
				strText = "các hÕ h÷c ðßþc kÛ nång m¾i: Võ Ðang tân thü kÛ nång: Nµi kình t¤n công"
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[5].name	then
			--ÅÐ¶¨Íæ¼ÒÊÇ²»ÊÇÒÑ¾­Ñ§»áÁËÕâ¸ö¼¼ÄÜ£¬»áÁË¾Í²»ÈÃÔÚÑ§Ï°ÁË
			if  HaveSkill(sceneId, selfId, 108) > 0  then
				return
			end
			AddSkill(  sceneId, selfId, 108)
			BeginEvent(sceneId)
				strText = "các hÕ h÷c ðßþc kÛ nång m¾i: Nga Mi tân thü kÛ nång: S½ c¤p tr¸ li®u"
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[6].name	then
			--ÅÐ¶¨Íæ¼ÒÊÇ²»ÊÇÒÑ¾­Ñ§»áÁËÕâ¸ö¼¼ÄÜ£¬»áÁË¾Í²»ÈÃÔÚÑ§Ï°ÁË
			if  HaveSkill(sceneId, selfId, 109) > 0  then
				return
			end
			AddSkill(  sceneId, selfId, 109)
			BeginEvent(sceneId)
				strText = "các hÕ h÷c ðßþc kÛ nång m¾i: Tinh Túc tân thü kÛ nång: Nµi công hµ th¬"
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[7].name	then
			--ÅÐ¶¨Íæ¼ÒÊÇ²»ÊÇÒÑ¾­Ñ§»áÁËÕâ¸ö¼¼ÄÜ£¬»áÁË¾Í²»ÈÃÔÚÑ§Ï°ÁË
			if  HaveSkill(sceneId, selfId, 110) > 0  then
				return
			end
			AddSkill(  sceneId, selfId, 110)
			BeginEvent(sceneId)
				strText = "các hÕ h÷c ðßþc kÛ nång m¾i: Thiên Long Phái tân thü kÛ nång: Phá tri«n t¤n công"
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[8].name	then
			--ÅÐ¶¨Íæ¼ÒÊÇ²»ÊÇÒÑ¾­Ñ§»áÁËÕâ¸ö¼¼ÄÜ£¬»áÁË¾Í²»ÈÃÔÚÑ§Ï°ÁË
			if  HaveSkill(sceneId, selfId, 111) > 0  then
				return
			end
			AddSkill(  sceneId, selfId, 111)
			BeginEvent(sceneId)
				strText = "các hÕ h÷c ðßþc kÛ nång m¾i: Thiên S½n tân thü kÛ nång: S½ c¤p ¦n ðµn"
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[9].name	then
			--ÅÐ¶¨Íæ¼ÒÊÇ²»ÊÇÒÑ¾­Ñ§»áÁËÕâ¸ö¼¼ÄÜ£¬»áÁË¾Í²»ÈÃÔÚÑ§Ï°ÁË
			if  HaveSkill(sceneId, selfId, 112) > 0  then
				return
			end
			AddSkill(  sceneId, selfId, 112)
			BeginEvent(sceneId)
				strText = "các hÕ h÷c ðßþc kÛ nång m¾i: Tiêu Dao tân thü kÛ nång: cÕm bçy thiêu ð¯t"
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[10].name	then
			--ÅÐ¶¨Íæ¼ÒÊÇ²»ÊÇÒÑ¾­Ñ§»áÁËÕâ¸ö¼¼ÄÜ£¬»áÁË¾Í²»ÈÃÔÚÑ§Ï°ÁË
			if  HaveSkill(sceneId, selfId, 113) > 0  then
				return
			end
			AddSkill(  sceneId, selfId, 113)
			BeginEvent(sceneId)
				strText = "các hÕ h÷c ðßþc kÛ nång m¾i: Mµ Dung tân thü kÛ nång: Tinh tuy«n phän kích"
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[11].name	then
			--ÅÐ¶¨Íæ¼ÒÊÇ²»ÊÇÒÑ¾­Ñ§»áÁËÕâ¸ö¼¼ÄÜ£¬»áÁË¾Í²»ÈÃÔÚÑ§Ï°ÁË
			if  HaveSkill(sceneId, selfId, 114) > 0  then
				return
			end
			AddSkill(  sceneId, selfId, 114)
			BeginEvent(sceneId)
				strText = "các hÕ h÷c ðßþc kÛ nång m¾i: Ðß¶ng Môn tân thü kÛ nång: Thß½ng ¿ng kì t§p"
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[12].name	then
			--ÅÐ¶¨Íæ¼ÒÊÇ²»ÊÇÒÑ¾­Ñ§»áÁËÕâ¸ö¼¼ÄÜ£¬»áÁË¾Í²»ÈÃÔÚÑ§Ï°ÁË
			if  HaveSkill(sceneId, selfId, 115) > 0  then
				return
			end
			AddSkill(  sceneId, selfId, 115)
			BeginEvent(sceneId)
				strText = "các hÕ h÷c ðßþc kÛ nång m¾i: QuÖ C¯c tân thü kÛ nång: Khí huyªt tß½ng sinh"
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
		elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[13].name	then
			--ÅÐ¶¨Íæ¼ÒÊÇ²»ÊÇÒÑ¾­Ñ§»áÁËÕâ¸ö¼¼ÄÜ£¬»áÁË¾Í²»ÈÃÔÚÑ§Ï°ÁË
			if  HaveSkill(sceneId, selfId, 116) > 0  then
				return
			end
			AddSkill(  sceneId, selfId, 116)
			BeginEvent(sceneId)
				strText = "#{THDRZ_190613_44}"
				AddText(sceneId,strText);
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
		end
		--¿Û³ýÈÎÎñÎïÆ·
		DelItem( sceneId, selfId, x210209_g_ItemId, 1 )
		--Ñ§Ï°³É¹¦²¥·ÅÌØÐ§
		LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,18,0)
	end
	Msg2Player(  sceneId, selfId,"#Yhoàn thành nhi®m vø: H÷c kÛ nång",MSG2PLAYER_PARA )
end

--**********************************
--É±ËÀ¹ÖÎï»òÍæ¼Ò
--**********************************
function x210209_OnKillObject( sceneId, selfId, objdataId )
end

--**********************************
--½øÈëÇøÓòÊÂ¼þ
--**********************************
function x210209_OnEnterZone( sceneId, selfId, zoneId )
end

--**********************************
--µÀ¾ß¸Ä±ä
--**********************************
function x210209_OnItemChanged( sceneId, selfId, itemdataId )
end
