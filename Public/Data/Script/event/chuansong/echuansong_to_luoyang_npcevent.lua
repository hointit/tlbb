--ÊÂ¼ş
--´«ËÍµ½ÂåÑô

--½Å±¾ºÅ
x400919_g_ScriptId = 400919

--ÈÎÎñÎÄ±¾ÃèÊö
x400919_g_MissionName="Chuy¬n ta v« LÕc Dß½ng nào"
x400919_g_MissionInfo="Ta môn lan lång qu§n là liêu qu¯c v§n chuy¬n lß½ng thäo t¤t kinh chi ğ¸a, hi®n tÕi trên ğß¶ng nhi«u ra thi®t nhi«u Thäo Nguyên Lang, có nhân sát ği¬m Lang ta môn m¾i dám ği ra ngoài v§n cö khô."  --ÈÎÎñÃèÊö
x400919_g_MissionTarget="Giªt 5 con Thäo Nguyên Lang"		--ÈÎÎñÄ¿±ê
x400919_g_ContinueInfo="Các hÕ ğã giªt 5 con Thäo Nguyên Lang sao? Chúng nó g£p tÕi thôn phía nam, ği mµt chút g£p th¤y . C¦n th§n mµt chút A, b¸ mµt ğám Lang vây công v§y ngß½i g£p bÕch mù¡£"		--Î´Íê³ÉÈÎÎñµÄnpc¶Ô»°
x400919_g_MissionComplete="Cám ½n A, ta môn r¯t cøc cäm xu¤t môn"					--Íê³ÉÈÎÎñnpcËµ»°µÄ»°

--**********************************
--Èë¿Úº¯Êı
--**********************************
function x400919_OnDefaultEvent( sceneId, selfId, targetId )	--µã»÷¸ÃÈÎÎñºóÖ´ĞĞ´Ë½Å±¾
	CallScriptFunction((400900), "TransferFunc",sceneId, selfId, 0, 159, 240)
end

--**********************************
--ÁĞ¾ÙÊÂ¼ş
--**********************************
function x400919_OnEnumerate( sceneId, selfId, targetId )
		AddNumText(sceneId,x400919_g_ScriptId,x400919_g_MissionName)
end
