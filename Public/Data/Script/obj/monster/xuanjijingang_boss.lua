--Ðþ»÷½ð¸Õ

--½Å±¾±àºÅ
x502001_g_ScriptId	= 502001

--**********************************
--Monster Timer
--**********************************
function x502001_OnCharacterTimer( sceneId, objId, dataId, uTime )
	--È«Çò¹«¸æ
	local str = "#P#{_BOSS7}LÕi hi®n thân ! Thß½ng S½n  ðÕi ð¸a lÕi lâm vào huy«n lôi khüng b¯ bên trong!"
	AddGlobalCountNews( sceneId, str )
	--È¡ÏûÊ±ÖÓ
	SetCharacterTimer( sceneId, objId, 0 )
end

--**********************************
--ËÀÍöÊÂ¼þ
--**********************************
function x502001_OnDie( sceneId, objId, killerId )

end
