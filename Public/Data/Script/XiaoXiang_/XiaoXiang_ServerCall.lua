--äìÏæÖÆ×÷qq1400003003
x920310_g_ScriptId = 920310
--**********************************
--ÌáÊ¾º¯Êý
--**********************************
function x920310_tips(sceneId, selfId, Tip)
	BeginEvent(sceneId)
		AddText(sceneId, Tip)
	EndEvent(sceneId)
	DispatchMissionTips(sceneId, selfId)
end

function x920310_XiaoXiang_ServerCall( sceneId, selfId,arg0,arg1,arg2,arg3,arg4)
	if arg0 == 2022 then
		CallScriptFunction(917146, "Cloth_Split", sceneId, selfId,arg1)
	end
	if arg0 == 2023 then
		CallScriptFunction(917146, "Cloth_Enchase", sceneId, selfId,arg1,arg2)
	end
	if arg0 == 2024 then
		CallScriptFunction(917146, "Cloth_SplitGem", sceneId, selfId,arg1,arg2,arg3,arg4)
	end
	if arg0 == 3000 then
		CallScriptFunction(920310, "XiaoXiang_WuZiPuOpen", sceneId, selfId,arg1)
	end
	if arg0 == 3001 then
		CallScriptFunction(920310, "XiaoXiang_WuZiPuOpen2", sceneId, selfId, arg1)
	end
	if arg0 == 3002 then	--È¡³ö
		CallScriptFunction(920310, "XiaoXiang_WuZiPuQu", sceneId, selfId, arg1,arg2,arg3,arg4)
	end
	if arg0 == 3003 then	--´÷ÉÏ
		CallScriptFunction(920310, "XiaoXiang_WuZiPuChuan", sceneId, selfId, arg1,arg2,arg3,arg4)
	end
	if arg0 == 3004 then
		CallScriptFunction(920310, "XiaoXiang_WuZiPuOpenXJ", sceneId, selfId,arg1,arg2)
	end
	if arg0 == 3005 then
		CallScriptFunction(920310, "XiaoXiang_WuZiPuXJUp", sceneId, selfId,arg1,arg2,arg3)
	end
	if arg0 == 3006 then
		CallScriptFunction(920310, "XiaoXiang_WuZiPuOpenXJCP", sceneId, selfId,arg1,arg2,arg3)
	end
	if arg0 == 3007 then
		CallScriptFunction(920310, "XiaoXiang_WuZiPuOpenXJCPLW", sceneId, selfId,arg1,arg2,arg3)
	end
	if arg0 == 3008 then
		CallScriptFunction(920310, "XiaoXiang_WuZiPuOpenMJ", sceneId, selfId,arg1,arg2,arg3)
	end
	if arg0 == 3009 then
		CallScriptFunction(920310, "XiaoXiang_WuZiPuMJUp", sceneId, selfId,arg1,arg2,arg3)
	end
end

function x920310_OnEventRequest( sceneId, selfId, targetId, eventId)
	local xiaoxiang_Num=GetNumText()
	if xiaoxiang_Num==1 then
	end
end

function x920310_IsSkillLikeScript( sceneId, selfId)
	return 0
end

function x920310_MsgBox( sceneId, selfId, targetId, msg )
	BeginEvent( sceneId )
	AddText( sceneId,  msg )
	EndEvent( sceneId )
	DispatchEventList( sceneId, selfId, -1 )
end

function x920310_NotifyTips(sceneId, selfId, msg)
	BeginEvent( sceneId )
	AddText( sceneId, msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end





function x920310_XiaoXiang_WuZiPuMJUp(sceneId, selfId, msg,msg2,msg3,msg4)
	if msg==0 then
		return
	end
	local XiaoXiang_nXxcr=x920310_XiaoXiang_GetData(sceneId, selfId,2,msg)
	if XiaoXiang_nXxcr[1]~=1 then
		return x920310_NotifyTips(sceneId, selfId, "Chßa h÷c bí kÛ này")
	end
	if XiaoXiang_nXxcr[2]==5 then
		return x920310_NotifyTips(sceneId, selfId, "Bí kÛ ðã ð¥y c¤p")
	end
	local id,num=XiaoXiang_GetwzpData6(msg,XiaoXiang_nXxcr[2])
	local XiaoXiang_zbsitem,XiaoXiang_itemnum=id,num
	if LuaFnGetAvailableItemCount(sceneId,selfId,XiaoXiang_zbsitem) <XiaoXiang_itemnum then
		return BroadMsgByChatPipe(sceneId,selfId,"@*;SrvMsg;DBD:Th§t xin l²i, ["..GetItemName(sceneId,XiaoXiang_zbsitem).."] thiªu ["..XiaoXiang_itemnum.."] cái",0)
	end
	if LuaFnDelAvailableItem(sceneId,selfId,XiaoXiang_zbsitem,XiaoXiang_itemnum)~=1 then
		return BroadMsgByChatPipe(sceneId,selfId,"@*;SrvMsg;DBD:Th§t xin l²i, ["..GetItemName(sceneId,XiaoXiang_zbsitem).."] thiªu ["..XiaoXiang_itemnum.."] cái",0)
	end
	x920310_XiaoXiang_SetData(sceneId, selfId,2,msg,3,XiaoXiang_nXxcr[2]+1)
	x920310_NotifyTips(sceneId, selfId, "Tång c¤p bí kÛ thành công")
	x920310_XiaoXiang_WuZiPuOpenMJ(sceneId, selfId,msg2,msg3)
end


function x920310_XiaoXiang_WuZiPuXJUp(sceneId, selfId, msg,msg2,msg3,msg4)
	if msg==0 then
		return
	end
	local XiaoXiang_nXxcr=x920310_XiaoXiang_GetData(sceneId, selfId,1,msg)
	if XiaoXiang_nXxcr[1]~=1 then
		return x920310_NotifyTips(sceneId, selfId, "Còn chßa lînh ngµ tâm quyªt này")
	end
	local j,l=floor(XiaoXiang_nXxcr[2]/100),mod(XiaoXiang_nXxcr[2],100)
	if j==5 then
		return x920310_NotifyTips(sceneId, selfId, "Tâm quyªt ðã ð¥y c¤p")
	end
	local XiaoXiang_nGkvq=GetMissionData(sceneId,selfId,XiaoXiang_XJTW)
	local tw,mn=XiaoXiang_GetwzpData5(msg,j,l)
	if XiaoXiang_nGkvq<tw then
		return x920310_NotifyTips(sceneId, selfId, "Thiªu tâm quyªt th¬ ngµ ")
	end
	if GetMoney(sceneId,selfId)+GetMoneyJZ(sceneId,selfId)<mn then
		return x920310_NotifyTips(sceneId, selfId, "Thiªu ti«n vàng")
	end
	local nMoneyJZ,nMoneyJB = LuaFnCostMoneyWithPriority(sceneId,selfId,mn)
	SetMissionData(sceneId,selfId,XiaoXiang_XJTW,XiaoXiang_nGkvq-tw)
	local XiaoXiang_nDkpc=j*100+l+1
	if l==10 then
		XiaoXiang_nDkpc=(j+1)*100+0
	end
	x920310_NotifyTips(sceneId, selfId, "Thång c¤p thành công")
	x920310_XiaoXiang_SetData(sceneId, selfId, 1,msg,3,XiaoXiang_nDkpc)
	x920310_XiaoXiang_WuZiPuOpenXJ(sceneId, selfId, msg2,msg3)
	
end


function x920310_XiaoXiang_WuZiPuQu(sceneId, selfId, msg,msg2,msg3,msg4)
	if msg==0 then
		return
	end
	if msg2~=1 and msg2~=2 then
		return
	end
	local XiaoXiang_nXxcr=x920310_XiaoXiang_GetData(sceneId, selfId,msg2,msg)
	if XiaoXiang_nXxcr[3]~=1 then
		return
	end
	x920310_XiaoXiang_SetData(sceneId, selfId, msg2,msg,4,0)
	if msg4==1 then
		x920310_XiaoXiang_WuZiPuOpen(sceneId, selfId, msg3)
	end
	if msg4==2 then
		x920310_XiaoXiang_WuZiPuOpen2(sceneId, selfId, msg3)
	end
		--´¢´æÊý¾Ý
	local WZP_XSX	=	0
	local WZP_GB	=	0
	local WZP_GH	=	0
	local WZP_GX	=	0
	local WZP_GD	=	0
	local WZP_FB	=	0
	local WZP_FH	=	0
	local WZP_FX	=	0
	local WZP_FD	=	0
	local WZP_JKB	=	0
	local WZP_JKH	=	0
	local WZP_JKX	=	0
	local WZP_JKD	=	0
	local WZP_MZ	=	0
	local WZP_SB	=	0
	local WZP_TL	=	0
	local WZP_SF	=	0
	local WZP_HX	=	0
	local WZP_HF	=	0					
	local WZP_XXB	=	0
	local WZP_XXH	=	0
	local WZP_XXX	=	0
	local WZP_XXD	=	0
	local XiaoXiang_nFbtb,str=XiaoXiang_WZPGetAtt1(sceneId, selfId)		--»ñÈ¡¼Ó³É								
	local XiaoXiang_nFbtb2,str2=XiaoXiang_WZPGetAtt2(sceneId, selfId)	--»ñÈ¡¼Ó³É	
	WZP_XSX	=	XiaoXiang_nFbtb[1]+XiaoXiang_nFbtb2[1]--ÑªÉÏÏÞ	
	WZP_GB	=	XiaoXiang_nFbtb[2]+XiaoXiang_nFbtb2[2]--±ù¹¥»÷
	WZP_GH	=	XiaoXiang_nFbtb[3]+XiaoXiang_nFbtb2[3]--»ð¹¥»÷
	WZP_GX	=	XiaoXiang_nFbtb[4]+XiaoXiang_nFbtb2[4]	--Ðþ¹¥»÷
	WZP_GD	=	XiaoXiang_nFbtb[5]+XiaoXiang_nFbtb2[5]	--¶¾¹¥»÷
	WZP_FB	=	XiaoXiang_nFbtb[6]+XiaoXiang_nFbtb2[6]	--±ù·ÀÓù
	WZP_FH	=	XiaoXiang_nFbtb[7]+XiaoXiang_nFbtb2[7]	--»ð·ÀÓù
	WZP_FX	=	XiaoXiang_nFbtb[8]+XiaoXiang_nFbtb2[8]	--Ðþ·ÀÓù
	WZP_FD	=	XiaoXiang_nFbtb[9]+XiaoXiang_nFbtb2[9]	--¶¾·ÀÓù
	WZP_JKB	=	XiaoXiang_nFbtb[10]+XiaoXiang_nFbtb2[10]	--±ù¼õ¿¹ÐÔ
	WZP_JKH	=	XiaoXiang_nFbtb[11]+XiaoXiang_nFbtb2[11]	--»ð¼õ¿¹ÐÔ
	WZP_JKX	=	XiaoXiang_nFbtb[12]+XiaoXiang_nFbtb2[12]	--Ðþ¼õ¿¹ÐÔ
	WZP_JKD	=	XiaoXiang_nFbtb[13]+XiaoXiang_nFbtb2[13]	--¶¾¼õ¿¹ÐÔ
	WZP_MZ	=	XiaoXiang_nFbtb[14]+XiaoXiang_nFbtb2[14]--ÃüÖÐ	
	WZP_SB	=	XiaoXiang_nFbtb[15]+XiaoXiang_nFbtb2[15]--ÉÁ±Ü	
	WZP_TL	=	XiaoXiang_nFbtb[16]+XiaoXiang_nFbtb2[16]--ÌåÁ¦	
	WZP_SF	=	XiaoXiang_nFbtb[17]+XiaoXiang_nFbtb2[17]--Éí·¨	
	WZP_HX	=	XiaoXiang_nFbtb[18]+XiaoXiang_nFbtb2[18]--»áÐÄ¹¥»÷
	WZP_HF	=	XiaoXiang_nFbtb[19]+XiaoXiang_nFbtb2[19]--»áÐÄ·ÀÓù							
	WZP_XXB	=	 XiaoXiang_nFbtb[20]+XiaoXiang_nFbtb2[20]			--±ù¼õ¿¹ÏÂÏÞ
	WZP_XXH	=	 XiaoXiang_nFbtb[21]+XiaoXiang_nFbtb2[21]			--»ð¼õ¿¹ÏÂÏÞ
	WZP_XXX	=	 XiaoXiang_nFbtb[22]+XiaoXiang_nFbtb2[22]			--Ðþ¼õ¿¹ÏÂÏÞ
	WZP_XXD	=	 XiaoXiang_nFbtb[23]+XiaoXiang_nFbtb2[23]			--¶¾¼õ¿¹ÏÂÏÞ
	SetMissionData(sceneId,selfId,MF_WZP_XSX,WZP_XSX)
	SetMissionData(sceneId,selfId,MF_WZP_GB,WZP_GB)
	SetMissionData(sceneId,selfId,MF_WZP_GH,WZP_GH)
	SetMissionData(sceneId,selfId,MF_WZP_GX,WZP_GX)
	SetMissionData(sceneId,selfId,MF_WZP_GD,WZP_GD)
	SetMissionData(sceneId,selfId,MF_WZP_FB,WZP_FB)
	SetMissionData(sceneId,selfId,MF_WZP_FH,WZP_FH)
	SetMissionData(sceneId,selfId,MF_WZP_FX,WZP_FX)
	SetMissionData(sceneId,selfId,MF_WZP_FD,WZP_FD)
	SetMissionData(sceneId,selfId,MF_WZP_JKB,WZP_JKB)
	SetMissionData(sceneId,selfId,MF_WZP_JKH,WZP_JKH)
	SetMissionData(sceneId,selfId,MF_WZP_JKX,WZP_JKX)
	SetMissionData(sceneId,selfId,MF_WZP_JKD,WZP_JKD)
	SetMissionData(sceneId,selfId,MF_WZP_MZ,WZP_MZ)
	SetMissionData(sceneId,selfId,MF_WZP_SB,WZP_SB)
	SetMissionData(sceneId,selfId,MF_WZP_TL,WZP_TL)
	SetMissionData(sceneId,selfId,MF_WZP_SF,WZP_SF)
	SetMissionData(sceneId,selfId,MF_WZP_HX,WZP_HX)
	SetMissionData(sceneId,selfId,MF_WZP_HF,WZP_HF)
	SetMissionData(sceneId,selfId,MF_WZP_XXB,WZP_XXB)
	SetMissionData(sceneId,selfId,MF_WZP_XXH,WZP_XXH)
	SetMissionData(sceneId,selfId,MF_WZP_XXX,WZP_XXX)
	SetMissionData(sceneId,selfId,MF_WZP_XXD,WZP_XXD)
end

function x920310_XiaoXiang_WuZiPuChuan(sceneId, selfId, msg,msg2,msg3,msg4)
	if msg==0 then
		return
	end
	if msg2~=1 and msg2~=2 then
		return
	end
	local XiaoXiang_nXxcr=x920310_XiaoXiang_GetData(sceneId, selfId,msg2,msg)
	if XiaoXiang_nXxcr[3]==1 then
		return
	end
	if XiaoXiang_nXxcr[1]~=1 then
		x920310_NotifyTips(sceneId, selfId, "Chßa kích hoÕt")
		return
	end
	if msg4==1 then
		local _,XiaoXiang_nYsrh=x920310_XiaoXiang_WuZiPuGetXJBR(sceneId, selfId, msg)
		if XiaoXiang_nYsrh==4 then
			x920310_NotifyTips(sceneId, selfId, "Tâm quyªt s¡p xªp ðã ð¥y")
			return
		end
	end
	if msg4==2 then
		local _,XiaoXiang_nYsrh=x920310_XiaoXiang_WuZiPuGetMJBR(sceneId, selfId, msg)
		if XiaoXiang_nYsrh==4 then
			x920310_NotifyTips(sceneId, selfId, "Bí kÛ s¡p xªp ðã ð¥y")
			return
		end
	end
	x920310_XiaoXiang_SetData(sceneId, selfId,msg2,msg,4,1)
	if msg4==1 then
		x920310_XiaoXiang_WuZiPuOpen(sceneId, selfId, msg3)
	end
	if msg4==2 then
		x920310_XiaoXiang_WuZiPuOpen2(sceneId, selfId, msg3)
	end
	--´¢´æÊý¾Ý
	local WZP_XSX	=	0
	local WZP_GB	=	0
	local WZP_GH	=	0
	local WZP_GX	=	0
	local WZP_GD	=	0
	local WZP_FB	=	0
	local WZP_FH	=	0
	local WZP_FX	=	0
	local WZP_FD	=	0
	local WZP_JKB	=	0
	local WZP_JKH	=	0
	local WZP_JKX	=	0
	local WZP_JKD	=	0
	local WZP_MZ	=	0
	local WZP_SB	=	0
	local WZP_TL	=	0
	local WZP_SF	=	0
	local WZP_HX	=	0
	local WZP_HF	=	0					
	local WZP_XXB	=	0
	local WZP_XXH	=	0
	local WZP_XXX	=	0
	local WZP_XXD	=	0
	local XiaoXiang_nFbtb,str=XiaoXiang_WZPGetAtt1(sceneId, selfId)		--»ñÈ¡¼Ó³É								
	local XiaoXiang_nFbtb2,str2=XiaoXiang_WZPGetAtt2(sceneId, selfId)	--»ñÈ¡¼Ó³É	
	WZP_XSX	=	XiaoXiang_nFbtb[1]+XiaoXiang_nFbtb2[1]--ÑªÉÏÏÞ	
	WZP_GB	=	XiaoXiang_nFbtb[2]+XiaoXiang_nFbtb2[2]--±ù¹¥»÷
	WZP_GH	=	XiaoXiang_nFbtb[3]+XiaoXiang_nFbtb2[3]--»ð¹¥»÷
	WZP_GX	=	XiaoXiang_nFbtb[4]+XiaoXiang_nFbtb2[4]	--Ðþ¹¥»÷
	WZP_GD	=	XiaoXiang_nFbtb[5]+XiaoXiang_nFbtb2[5]	--¶¾¹¥»÷
	WZP_FB	=	XiaoXiang_nFbtb[6]+XiaoXiang_nFbtb2[6]	--±ù·ÀÓù
	WZP_FH	=	XiaoXiang_nFbtb[7]+XiaoXiang_nFbtb2[7]	--»ð·ÀÓù
	WZP_FX	=	XiaoXiang_nFbtb[8]+XiaoXiang_nFbtb2[8]	--Ðþ·ÀÓù
	WZP_FD	=	XiaoXiang_nFbtb[9]+XiaoXiang_nFbtb2[9]	--¶¾·ÀÓù
	WZP_JKB	=	XiaoXiang_nFbtb[10]+XiaoXiang_nFbtb2[10]	--±ù¼õ¿¹ÐÔ
	WZP_JKH	=	XiaoXiang_nFbtb[11]+XiaoXiang_nFbtb2[11]	--»ð¼õ¿¹ÐÔ
	WZP_JKX	=	XiaoXiang_nFbtb[12]+XiaoXiang_nFbtb2[12]	--Ðþ¼õ¿¹ÐÔ
	WZP_JKD	=	XiaoXiang_nFbtb[13]+XiaoXiang_nFbtb2[13]	--¶¾¼õ¿¹ÐÔ
	WZP_MZ	=	XiaoXiang_nFbtb[14]+XiaoXiang_nFbtb2[14]--ÃüÖÐ	
	WZP_SB	=	XiaoXiang_nFbtb[15]+XiaoXiang_nFbtb2[15]--ÉÁ±Ü	
	WZP_TL	=	XiaoXiang_nFbtb[16]+XiaoXiang_nFbtb2[16]--ÌåÁ¦	
	WZP_SF	=	XiaoXiang_nFbtb[17]+XiaoXiang_nFbtb2[17]--Éí·¨	
	WZP_HX	=	XiaoXiang_nFbtb[18]+XiaoXiang_nFbtb2[18]--»áÐÄ¹¥»÷
	WZP_HF	=	XiaoXiang_nFbtb[19]+XiaoXiang_nFbtb2[19]--»áÐÄ·ÀÓù							
	WZP_XXB	=	 XiaoXiang_nFbtb[20]+XiaoXiang_nFbtb2[20]			--±ù¼õ¿¹ÏÂÏÞ
	WZP_XXH	=	 XiaoXiang_nFbtb[21]+XiaoXiang_nFbtb2[21]			--»ð¼õ¿¹ÏÂÏÞ
	WZP_XXX	=	 XiaoXiang_nFbtb[22]+XiaoXiang_nFbtb2[22]			--Ðþ¼õ¿¹ÏÂÏÞ
	WZP_XXD	=	 XiaoXiang_nFbtb[23]+XiaoXiang_nFbtb2[23]			--¶¾¼õ¿¹ÏÂÏÞ
	SetMissionData(sceneId,selfId,MF_WZP_XSX,WZP_XSX)
	SetMissionData(sceneId,selfId,MF_WZP_GB,WZP_GB)
	SetMissionData(sceneId,selfId,MF_WZP_GH,WZP_GH)
	SetMissionData(sceneId,selfId,MF_WZP_GX,WZP_GX)
	SetMissionData(sceneId,selfId,MF_WZP_GD,WZP_GD)
	SetMissionData(sceneId,selfId,MF_WZP_FB,WZP_FB)
	SetMissionData(sceneId,selfId,MF_WZP_FH,WZP_FH)
	SetMissionData(sceneId,selfId,MF_WZP_FX,WZP_FX)
	SetMissionData(sceneId,selfId,MF_WZP_FD,WZP_FD)
	SetMissionData(sceneId,selfId,MF_WZP_JKB,WZP_JKB)
	SetMissionData(sceneId,selfId,MF_WZP_JKH,WZP_JKH)
	SetMissionData(sceneId,selfId,MF_WZP_JKX,WZP_JKX)
	SetMissionData(sceneId,selfId,MF_WZP_JKD,WZP_JKD)
	SetMissionData(sceneId,selfId,MF_WZP_MZ,WZP_MZ)
	SetMissionData(sceneId,selfId,MF_WZP_SB,WZP_SB)
	SetMissionData(sceneId,selfId,MF_WZP_TL,WZP_TL)
	SetMissionData(sceneId,selfId,MF_WZP_SF,WZP_SF)
	SetMissionData(sceneId,selfId,MF_WZP_HX,WZP_HX)
	SetMissionData(sceneId,selfId,MF_WZP_HF,WZP_HF)
	SetMissionData(sceneId,selfId,MF_WZP_XXB,WZP_XXB)
	SetMissionData(sceneId,selfId,MF_WZP_XXH,WZP_XXH)
	SetMissionData(sceneId,selfId,MF_WZP_XXX,WZP_XXX)
	SetMissionData(sceneId,selfId,MF_WZP_XXD,WZP_XXD)
end

function x920310_XiaoXiang_WuZiPuOpenMJ(sceneId, selfId, msg,msg2)
	if msg==2 then
		return
	end
	if msg==0 then
		return
	end
	local XiaoXiang_nJpuv=GetMissionData(sceneId,selfId,XiaoXiang_WUZIPUDATA)
	if XiaoXiang_nJpuv<1 then
		return
	end
	local XiaoXiang_file=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_MJ.txt","r")
	local XiaoXiang_filetxt=read(XiaoXiang_file,"*a") closefile(XiaoXiang_file)
	local XiaoXiang_nVswy=lua_string_split(XiaoXiang_filetxt, "\r\n")
	local XiaoXiang_nQqvj={}
	for i=1,4 do
		XiaoXiang_nQqvj[i]=lua_string_split(XiaoXiang_nVswy[i], "\t")
	end
	local XiaoXiang_nIxdl=""
	local XiaoXiang_nGonb=""
	local XiaoXiang_nFxdz=""
	local XiaoXiang_nEypr=""
	local XiaoXiang_nExbq=1
	local XiaoXiang_nYjvj=0
	for i=1,10 do
		if XiaoXiang_nYjvj>=15 then
			break
		end
		if XiaoXiang_nQqvj[2][i]=="1" then
			if XiaoXiang_nExbq>(msg-1)*15 then
				XiaoXiang_nIxdl=XiaoXiang_nIxdl..XiaoXiang_nQqvj[1][i]..","
				XiaoXiang_nGonb=XiaoXiang_nGonb.."1"..","
				XiaoXiang_nFxdz=XiaoXiang_nFxdz..XiaoXiang_nQqvj[3][i]..","
				XiaoXiang_nEypr=XiaoXiang_nEypr..XiaoXiang_nQqvj[4][i]..","
				XiaoXiang_nYjvj=XiaoXiang_nYjvj+1
			end
			XiaoXiang_nExbq=XiaoXiang_nExbq+1
		end
	end
	for i=1,10 do
		if XiaoXiang_nYjvj>=15 then
			break
		end
		if XiaoXiang_nQqvj[2][i]=="0" then
			if XiaoXiang_nExbq>(msg-1)*15 then
				XiaoXiang_nIxdl=XiaoXiang_nIxdl..XiaoXiang_nQqvj[1][i]..","
				XiaoXiang_nGonb=XiaoXiang_nGonb.."0"..","
				XiaoXiang_nFxdz=XiaoXiang_nFxdz..XiaoXiang_nQqvj[3][i]..","
				XiaoXiang_nEypr=XiaoXiang_nEypr..XiaoXiang_nQqvj[4][i]..","
				XiaoXiang_nYjvj=XiaoXiang_nYjvj+1
			end
			XiaoXiang_nExbq=XiaoXiang_nExbq+1
		end
	end
	BeginUICommand(sceneId)
	UICommand_AddInt(sceneId,msg)
	if msg2~=nil and msg2>0 then
		UICommand_AddInt(sceneId,msg2)
	end
	UICommand_AddString(sceneId,XiaoXiang_nIxdl)
	UICommand_AddString(sceneId,XiaoXiang_nGonb)
	UICommand_AddString(sceneId,XiaoXiang_nFxdz)
	UICommand_AddString(sceneId,XiaoXiang_nEypr)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,2020123109)
end


function x920310_XiaoXiang_WuZiPuOpenXJ(sceneId, selfId, msg,msg2)
	if msg==8 then
		return
	end
	if msg==0 then
		return
	end
	local XiaoXiang_nJpuv=GetMissionData(sceneId,selfId,XiaoXiang_WUZIPUDATA)
	if XiaoXiang_nJpuv<1 then
		return
	end
	local XiaoXiang_file=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_XJ.txt","r")
	local XiaoXiang_filetxt=read(XiaoXiang_file,"*a") closefile(XiaoXiang_file)
	local XiaoXiang_nVswy=lua_string_split(XiaoXiang_filetxt, "\r\n")
	local XiaoXiang_nQqvj={}
	for i=1,4 do
		XiaoXiang_nQqvj[i]=lua_string_split(XiaoXiang_nVswy[i], "\t")
	end
	local XiaoXiang_nIxdl=""
	local XiaoXiang_nGonb=""
	local XiaoXiang_nFxdz=""
	local XiaoXiang_nEypr=""
	local XiaoXiang_nExbq=1
	local XiaoXiang_nYjvj=0
	for i=1,98 do
		if XiaoXiang_nYjvj>=15 then
			break
		end
		if XiaoXiang_nQqvj[2][i]=="1" then
			if XiaoXiang_nExbq>(msg-1)*15 then
				XiaoXiang_nIxdl=XiaoXiang_nIxdl..XiaoXiang_nQqvj[1][i]..","
				XiaoXiang_nGonb=XiaoXiang_nGonb.."1"..","
				XiaoXiang_nFxdz=XiaoXiang_nFxdz..XiaoXiang_nQqvj[3][i]..","
				XiaoXiang_nEypr=XiaoXiang_nEypr..XiaoXiang_nQqvj[4][i]..","
				XiaoXiang_nYjvj=XiaoXiang_nYjvj+1
			end
			XiaoXiang_nExbq=XiaoXiang_nExbq+1
		end
	end
	for i=1,98 do
		if XiaoXiang_nYjvj>=15 then
			break
		end
		if XiaoXiang_nQqvj[2][i]=="0" then
			if XiaoXiang_nExbq>(msg-1)*15 then
				XiaoXiang_nIxdl=XiaoXiang_nIxdl..XiaoXiang_nQqvj[1][i]..","
				XiaoXiang_nGonb=XiaoXiang_nGonb.."0"..","
				XiaoXiang_nFxdz=XiaoXiang_nFxdz..XiaoXiang_nQqvj[3][i]..","
				XiaoXiang_nEypr=XiaoXiang_nEypr..XiaoXiang_nQqvj[4][i]..","
				XiaoXiang_nYjvj=XiaoXiang_nYjvj+1
			end
			XiaoXiang_nExbq=XiaoXiang_nExbq+1
		end
	end
	BeginUICommand(sceneId)
	UICommand_AddInt(sceneId,msg)
	UICommand_AddInt(sceneId,GetMissionData(sceneId,selfId,XiaoXiang_XJTW))
	if msg2~=nil and msg2>0 then
		UICommand_AddInt(sceneId,msg2)
	end
	UICommand_AddString(sceneId,XiaoXiang_nIxdl)
	UICommand_AddString(sceneId,XiaoXiang_nGonb)
	UICommand_AddString(sceneId,XiaoXiang_nFxdz)
	UICommand_AddString(sceneId,XiaoXiang_nEypr)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,2020123103)
end


function x920310_XiaoXiang_WuZiPuOpenXJCPLW(sceneId, selfId, msg,msg2,msg3,msg4)
	if msg==0 then
		return
	end
	local XiaoXiang_nWzrj=x920310_XiaoXiang_GetData(sceneId, selfId, 1,msg+261)
	if XiaoXiang_nWzrj[1]==1 then
		return x920310_NotifyTips(sceneId, selfId, "Tâm quyªt này ðã lînh ngµ")
	end
	local XiaoXiang_nWzrj=x920310_XiaoXiang_GetData(sceneId, selfId, 3,msg)
	if XiaoXiang_nWzrj[1]<50 then
		return x920310_NotifyTips(sceneId, selfId, "Tâm quyªt tàn phiªn thiªu 50")
	end
	x920310_XiaoXiang_SetData(sceneId, selfId, 3,msg,2,XiaoXiang_nWzrj[1]-50)
	x920310_XiaoXiang_SetData(sceneId, selfId, 1,msg+261,2,1)
	x920310_XiaoXiang_SetData(sceneId, selfId, 1,msg+261,3,1)
	x920310_NotifyTips(sceneId, selfId, "Lînh ngµ tâm quyªt thành công")
	x920310_XiaoXiang_WuZiPuOpenXJCP(sceneId, selfId, msg2,msg3)
end


function x920310_XiaoXiang_WuZiPuOpenXJCP(sceneId, selfId, msg,msg2)
	if msg==8 then
		return
	end
	if msg==0 then
		return
	end
	local XiaoXiang_nJpuv=GetMissionData(sceneId,selfId,XiaoXiang_WUZIPUDATA)
	if XiaoXiang_nJpuv<1 then
		return
	end
	local XiaoXiang_file=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_XJCP.txt","r")
	local XiaoXiang_filetxt=read(XiaoXiang_file,"*a") closefile(XiaoXiang_file)
	local XiaoXiang_nVswy=lua_string_split(XiaoXiang_filetxt, "\r\n")
	local XiaoXiang_nQqvj={}
	for i=1,2 do
		XiaoXiang_nQqvj[i]=lua_string_split(XiaoXiang_nVswy[i], "\t")
	end
	local XiaoXiang_nIxdl=""
	local XiaoXiang_nGonb=""
	local XiaoXiang_nFxdz=""
	local XiaoXiang_nExbq=1
	local XiaoXiang_nYjvj=0
	for i=1,98 do
		if XiaoXiang_nYjvj>=15 then
			break
		end
		local XiaoXiang_nWzrj=x920310_XiaoXiang_GetData(sceneId, selfId, 1,tonumber(XiaoXiang_nQqvj[1][i])+261)
		if XiaoXiang_nWzrj[1]==0 and tonumber(XiaoXiang_nQqvj[2][i])>=50 then
			if XiaoXiang_nExbq>(msg-1)*15 then
				XiaoXiang_nIxdl=XiaoXiang_nIxdl..XiaoXiang_nQqvj[1][i]..","
				XiaoXiang_nGonb=XiaoXiang_nGonb.."0"..","
				XiaoXiang_nFxdz=XiaoXiang_nFxdz..XiaoXiang_nQqvj[2][i]..","
				XiaoXiang_nYjvj=XiaoXiang_nYjvj+1
			end
			XiaoXiang_nExbq=XiaoXiang_nExbq+1
		end
	end
	for i=1,98 do
		if XiaoXiang_nYjvj>=15 then
			break
		end
		local XiaoXiang_nWzrj=x920310_XiaoXiang_GetData(sceneId, selfId, 1,tonumber(XiaoXiang_nQqvj[1][i])+261)
		if XiaoXiang_nWzrj[1]==0 and tonumber(XiaoXiang_nQqvj[2][i])>=50 then
		else
			if XiaoXiang_nExbq>(msg-1)*15 then
				XiaoXiang_nIxdl=XiaoXiang_nIxdl..XiaoXiang_nQqvj[1][i]..","
				XiaoXiang_nGonb=XiaoXiang_nGonb..XiaoXiang_nWzrj[1]..","
				XiaoXiang_nFxdz=XiaoXiang_nFxdz..XiaoXiang_nQqvj[2][i]..","
				XiaoXiang_nYjvj=XiaoXiang_nYjvj+1
			end
			XiaoXiang_nExbq=XiaoXiang_nExbq+1
		end
	end
	BeginUICommand(sceneId)
	UICommand_AddInt(sceneId,msg)
	UICommand_AddInt(sceneId,GetMissionData(sceneId,selfId,XiaoXiang_XJTW))
	if msg2~=nil and msg2>0 then
		UICommand_AddInt(sceneId,msg2)
	end
	UICommand_AddString(sceneId,XiaoXiang_nIxdl)
	UICommand_AddString(sceneId,XiaoXiang_nGonb)
	UICommand_AddString(sceneId,XiaoXiang_nFxdz)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,2020123104)
end
-- ÎÞ×ÖÆ×³õÊ¼»¯ by ÐÄÓïÄÑËß 2021-1-4 23:42:14
function x920310_WuZiPuInit(sceneId, selfId)
	local XiaoXiang_nJpuv=GetMissionData(sceneId,selfId,XiaoXiang_WUZIPUDATA)
	
	if XiaoXiang_nJpuv<1 then
		return
	end
	local XiaoXiang_nUtye={38004517,38004518,38004519,38004520,38004521,38004522,38004523,38004524,38004525,38004526,38004527,38004528,38004529,38004530,38004531,38004532,38004533,38004534,38004535,38004536,38004537,38004538,38004539,38004540,38004541,38004542,38004543,38004544,38004545,38004546,38004547,38004548,38004549,38004550,38004551,38004552,38004553,38004554,38004555,38004556,38004557,38004558,38004559,38004560,38004561,38004562,38004563,38004564,38004565,38004566,38004567,38004568,38004569,38004570,38004571,38004572,38004573,38004574,38004575,38004576,38004577,38004578,38004579,38004580,38004581,38004582,38004583,38004584,38004585,38004586,38004587,38004588,38004589,38004590,38004591,38004592,38004593,38004594,38004595,38004596,38004597,38004598,38004599,38004600,38004601,38004602,38004603,38004604,38004605,38004606,38004607,38004608,38004609,38004610,38004611,38004612,38004613,38004614,}
	local XiaoXiang_nUxoy={
	38004221,38004222,38004223,38004224,38004225,38004238,38004239,38004240,38004247,38004620,
	--	38004226,38004227,38004228,38004229,38004230,38004231,38004232,38004233,38004234,38004235,38004241,38004248,38004249,38004250,38004621,38004622,38004623,
	--	38004242,38004243,38004244,38004245,38004246,38004251,38004252,38004253,38004254,38004255,38004624,38004625,
	--	38004236,38004237,38004626,38004627,38004628,38004629,38004630,
	}
	local XiaoXiang_nRycl={
	38004256,38004257,38004258,38004259,38004260,38004261,38004262,38004263,38004264,38004265,38004266,38004267,38004268,38004269,38004270,38004271,38004272,38004273,
	38004274,38004275,38004276,38004277,38004278,38004279,38004280,38004281,38004282,38004283,38004284,38004285,38004286,38004287,38004288,38004289,38004290,38004291,
	38004292,38004293,38004294,38004295,38004296,38004297,38004298,38004299,38004300,38004301,38004302,38004303,38004304,38004305,38004306,38004307,38004308,38004309,38004310,38004311,38004312,38004313,38004314,38004315,38004316,38004317,38004318,38004319,
	38004320,38004321,38004322,38004323,38004324,38004325,38004326,38004327,38004328,38004329,38004330,38004331,38004332,38004333,38004334,38004335,38004336,38004337,38004338,38004339,38004340,38004341,38004342,38004343,38004344,38004345,38004346,38004347,38004348,38004349,38004350,38004351,38004352,38004353,
	}
	local XiaoXiang_file=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_XJ.txt","r")
	local XiaoXiang_file2=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_MJ.txt","r")
	local XiaoXiang_file3=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_XJCP.txt","r")
	if XiaoXiang_file==nil then
		XiaoXiang_file=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_XJ.txt","w")
		local XiaoXiang_nVmkm=""
		for i=1,98 do
			XiaoXiang_nVmkm=XiaoXiang_nVmkm..XiaoXiang_nUtye[i].."\t"
		end
		local XiaoXiang_nVmkm2=""
		for i=1,98 do
			XiaoXiang_nVmkm2=XiaoXiang_nVmkm2.."0\t"
		end
		local XiaoXiang_nVmkm3=""
		for i=1,98 do
			XiaoXiang_nVmkm3=XiaoXiang_nVmkm3.."0\t"
		end
		local XiaoXiang_nVmkm4=""
		for i=1,98 do
			XiaoXiang_nVmkm4=XiaoXiang_nVmkm4.."0\t"
		end
		write(XiaoXiang_file,XiaoXiang_nVmkm.."\r\n"..XiaoXiang_nVmkm2.."\r\n"..XiaoXiang_nVmkm3.."\r\n"..XiaoXiang_nVmkm4)
		closefile(XiaoXiang_file)
		XiaoXiang_file=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_XJ.txt","r")
		XiaoXiang_file2=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_MJ.txt","w")
		local XiaoXiang_nVmkm=""
		for i=1,10 do
			XiaoXiang_nVmkm=XiaoXiang_nVmkm..XiaoXiang_nUxoy[i].."\t"
		end
		local XiaoXiang_nVmkm2=""
		for i=1,10 do
			XiaoXiang_nVmkm2=XiaoXiang_nVmkm2.."0\t"
		end
		local XiaoXiang_nVmkm3=""
		for i=1,10 do
			XiaoXiang_nVmkm3=XiaoXiang_nVmkm3.."0\t"
		end
		local XiaoXiang_nVmkm4=""
		for i=1,10 do
			XiaoXiang_nVmkm4=XiaoXiang_nVmkm4.."0\t"
		end
		write(XiaoXiang_file2,XiaoXiang_nVmkm.."\r\n"..XiaoXiang_nVmkm2.."\r\n"..XiaoXiang_nVmkm3.."\r\n"..XiaoXiang_nVmkm4)
		closefile(XiaoXiang_file2)
		XiaoXiang_file3=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_XJCP.txt","w")
		local XiaoXiang_nVmkm=""
		for i=1,98 do
			XiaoXiang_nVmkm=XiaoXiang_nVmkm..XiaoXiang_nRycl[i].."\t"
		end
		local XiaoXiang_nVmkm2=""
		for i=1,98 do
			XiaoXiang_nVmkm2=XiaoXiang_nVmkm2.."0\t"
		end
		XiaoXiang_nVmkm2=XiaoXiang_nVmkm2.."\r\n"..XiaoXiang_nVmkm2.."\r\n"..XiaoXiang_nVmkm2
		write(XiaoXiang_file3,XiaoXiang_nVmkm.."\r\n"..XiaoXiang_nVmkm2)
		closefile(XiaoXiang_file3)
	end	
end

function x920310_XiaoXiang_WuZiPuOpen(sceneId, selfId, msg)
	
	if msg==8 then
		return
	end
	if msg==0 then
		return
	end
	local XiaoXiang_nUtye={38004517,38004518,38004519,38004520,38004521,38004522,38004523,38004524,38004525,38004526,38004527,38004528,38004529,38004530,38004531,38004532,38004533,38004534,38004535,38004536,38004537,38004538,38004539,38004540,38004541,38004542,38004543,38004544,38004545,38004546,38004547,38004548,38004549,38004550,38004551,38004552,38004553,38004554,38004555,38004556,38004557,38004558,38004559,38004560,38004561,38004562,38004563,38004564,38004565,38004566,38004567,38004568,38004569,38004570,38004571,38004572,38004573,38004574,38004575,38004576,38004577,38004578,38004579,38004580,38004581,38004582,38004583,38004584,38004585,38004586,38004587,38004588,38004589,38004590,38004591,38004592,38004593,38004594,38004595,38004596,38004597,38004598,38004599,38004600,38004601,38004602,38004603,38004604,38004605,38004606,38004607,38004608,38004609,38004610,38004611,38004612,38004613,38004614,}
	local XiaoXiang_nUxoy={
	38004221,38004222,38004223,38004224,38004225,38004238,38004239,38004240,38004247,38004620,
	--	38004226,38004227,38004228,38004229,38004230,38004231,38004232,38004233,38004234,38004235,38004241,38004248,38004249,38004250,38004621,38004622,38004623,
	--	38004242,38004243,38004244,38004245,38004246,38004251,38004252,38004253,38004254,38004255,38004624,38004625,
	--	38004236,38004237,38004626,38004627,38004628,38004629,38004630,
	}
	local XiaoXiang_nRycl={
	38004256,38004257,38004258,38004259,38004260,38004261,38004262,38004263,38004264,38004265,38004266,38004267,38004268,38004269,38004270,38004271,38004272,38004273,
	38004274,38004275,38004276,38004277,38004278,38004279,38004280,38004281,38004282,38004283,38004284,38004285,38004286,38004287,38004288,38004289,38004290,38004291,
	38004292,38004293,38004294,38004295,38004296,38004297,38004298,38004299,38004300,38004301,38004302,38004303,38004304,38004305,38004306,38004307,38004308,38004309,38004310,38004311,38004312,38004313,38004314,38004315,38004316,38004317,38004318,38004319,
	38004320,38004321,38004322,38004323,38004324,38004325,38004326,38004327,38004328,38004329,38004330,38004331,38004332,38004333,38004334,38004335,38004336,38004337,38004338,38004339,38004340,38004341,38004342,38004343,38004344,38004345,38004346,38004347,38004348,38004349,38004350,38004351,38004352,38004353,
	}
	local XiaoXiang_nJpuv=GetMissionData(sceneId,selfId,XiaoXiang_WUZIPUDATA)
	
	if XiaoXiang_nJpuv<1 then
		return
	end
	
	local XiaoXiang_file=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_XJ.txt","r")
	local XiaoXiang_file2=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_MJ.txt","r")
	local XiaoXiang_file3=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_XJCP.txt","r")
	if XiaoXiang_file==nil then
		XiaoXiang_file=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_XJ.txt","w")
		local XiaoXiang_nVmkm=""
		for i=1,98 do
			XiaoXiang_nVmkm=XiaoXiang_nVmkm..XiaoXiang_nUtye[i].."\t"
		end
		local XiaoXiang_nVmkm2=""
		for i=1,98 do
			XiaoXiang_nVmkm2=XiaoXiang_nVmkm2.."0\t"
		end
		local XiaoXiang_nVmkm3=""
		for i=1,98 do
			XiaoXiang_nVmkm3=XiaoXiang_nVmkm3.."0\t"
		end
		local XiaoXiang_nVmkm4=""
		for i=1,98 do
			XiaoXiang_nVmkm4=XiaoXiang_nVmkm4.."0\t"
		end
		write(XiaoXiang_file,XiaoXiang_nVmkm.."\r\n"..XiaoXiang_nVmkm2.."\r\n"..XiaoXiang_nVmkm3.."\r\n"..XiaoXiang_nVmkm4)
		closefile(XiaoXiang_file)
		XiaoXiang_file=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_XJ.txt","r")
		XiaoXiang_file2=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_MJ.txt","w")
		local XiaoXiang_nVmkm=""
		for i=1,10 do
			XiaoXiang_nVmkm=XiaoXiang_nVmkm..XiaoXiang_nUxoy[i].."\t"
		end
		local XiaoXiang_nVmkm2=""
		for i=1,10 do
			XiaoXiang_nVmkm2=XiaoXiang_nVmkm2.."0\t"
		end
		local XiaoXiang_nVmkm3=""
		for i=1,10 do
			XiaoXiang_nVmkm3=XiaoXiang_nVmkm3.."0\t"
		end
		local XiaoXiang_nVmkm4=""
		for i=1,10 do
			XiaoXiang_nVmkm4=XiaoXiang_nVmkm4.."0\t"
		end
		write(XiaoXiang_file2,XiaoXiang_nVmkm.."\r\n"..XiaoXiang_nVmkm2.."\r\n"..XiaoXiang_nVmkm3.."\r\n"..XiaoXiang_nVmkm4)
		closefile(XiaoXiang_file2)
		XiaoXiang_file3=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_XJCP.txt","w")
		local XiaoXiang_nVmkm=""
		for i=1,98 do
			XiaoXiang_nVmkm=XiaoXiang_nVmkm..XiaoXiang_nRycl[i].."\t"
		end
		local XiaoXiang_nVmkm2=""
		for i=1,98 do
			XiaoXiang_nVmkm2=XiaoXiang_nVmkm2.."0\t"
		end
		XiaoXiang_nVmkm2=XiaoXiang_nVmkm2.."\r\n"..XiaoXiang_nVmkm2.."\r\n"..XiaoXiang_nVmkm2
		write(XiaoXiang_file3,XiaoXiang_nVmkm.."\r\n"..XiaoXiang_nVmkm2)
		closefile(XiaoXiang_file3)
	end
	
	local XiaoXiang_filetxt=read(XiaoXiang_file,"*a") closefile(XiaoXiang_file)
	local XiaoXiang_nVswy=lua_string_split(XiaoXiang_filetxt, "\r\n")
	local XiaoXiang_nQqvj={}
	for i=1,4 do
		XiaoXiang_nQqvj[i]=lua_string_split(XiaoXiang_nVswy[i], "\t")
	end
	local XiaoXiang_nIxdl=""
	local XiaoXiang_nGonb=""
	local XiaoXiang_nFxdz=""
	local XiaoXiang_nEypr=""
	local XiaoXiang_nExbq=1
	local XiaoXiang_nYjvj=0
	for i=1,98 do
		if XiaoXiang_nYjvj>=15 then
			break
		end
		if XiaoXiang_nQqvj[2][i]=="1" then
			if XiaoXiang_nExbq>(msg-1)*15 then
				XiaoXiang_nIxdl=XiaoXiang_nIxdl..strsub(format("%#x",XiaoXiang_nQqvj[1][i]),3)..","
				XiaoXiang_nGonb=XiaoXiang_nGonb.."1"..","
				XiaoXiang_nFxdz=XiaoXiang_nFxdz..XiaoXiang_nQqvj[3][i]..","
				XiaoXiang_nEypr=XiaoXiang_nEypr..XiaoXiang_nQqvj[4][i]..","
				XiaoXiang_nYjvj=XiaoXiang_nYjvj+1
			end
			XiaoXiang_nExbq=XiaoXiang_nExbq+1
		end
	end
	for i=1,98 do
		if XiaoXiang_nYjvj>=15 then
			break
		end
		
		if XiaoXiang_nQqvj[2][i]=="0" then
			if XiaoXiang_nExbq>(msg-1)*15 then
				XiaoXiang_nIxdl=XiaoXiang_nIxdl..strsub(format("%#x",XiaoXiang_nQqvj[1][i]),3)..","
				XiaoXiang_nGonb=XiaoXiang_nGonb.."0"..","
				XiaoXiang_nFxdz=XiaoXiang_nFxdz..XiaoXiang_nQqvj[3][i]..","
				XiaoXiang_nEypr=XiaoXiang_nEypr..XiaoXiang_nQqvj[4][i]..","
				XiaoXiang_nYjvj=XiaoXiang_nYjvj+1
			end
			XiaoXiang_nExbq=XiaoXiang_nExbq+1
		end
	end
	
	local XiaoXiang_nTbsi=x920310_XiaoXiang_WuZiPuGetXJBR(sceneId, selfId, msg)
	local XiaoXiang_nYfrt=x920310_XiaoXiang_WuZiPuGetMJBR(sceneId, selfId, msg)
	local XiaoXiang_nFbtb,str=XiaoXiang_WZPGetAtt1(sceneId, selfId)
	local XiaoXiang_nFbtb2,str2=XiaoXiang_WZPGetAtt2(sceneId, selfId)
	
	BeginUICommand(sceneId)
	UICommand_AddInt(sceneId,msg)
	UICommand_AddString(sceneId,XiaoXiang_nIxdl)
	UICommand_AddString(sceneId,XiaoXiang_nGonb)
	UICommand_AddString(sceneId,XiaoXiang_nFxdz)
	UICommand_AddString(sceneId,XiaoXiang_nEypr)
	UICommand_AddString(sceneId,XiaoXiang_nTbsi)
	UICommand_AddString(sceneId,XiaoXiang_nYfrt)
	UICommand_AddString(sceneId,str)
	UICommand_AddString(sceneId,str2)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,2020123101)
end


function x920310_XiaoXiang_WuZiPuOpen2(sceneId, selfId, msg)
	if msg==2 then
		return
	end
	if msg==0 then
		return
	end
	local XiaoXiang_nJpuv=GetMissionData(sceneId,selfId,XiaoXiang_WUZIPUDATA)
	if XiaoXiang_nJpuv<1 then
		return
	end
	local XiaoXiang_file=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_MJ.txt","r")
	local XiaoXiang_filetxt=read(XiaoXiang_file,"*a") closefile(XiaoXiang_file)
	local XiaoXiang_nVswy=lua_string_split(XiaoXiang_filetxt, "\r\n")
	local XiaoXiang_nQqvj={}
	for i=1,4 do
		XiaoXiang_nQqvj[i]=lua_string_split(XiaoXiang_nVswy[i], "\t")
	end
	local XiaoXiang_nIxdl=""
	local XiaoXiang_nGonb=""
	local XiaoXiang_nFxdz=""
	local XiaoXiang_nEypr=""
	local XiaoXiang_nExbq=1
	local XiaoXiang_nYjvj=0
	for i=1,10 do
		if XiaoXiang_nYjvj>=15 then
			break
		end
		if XiaoXiang_nQqvj[2][i]=="1" then
			if XiaoXiang_nExbq>(msg-1)*15 then
				XiaoXiang_nIxdl=XiaoXiang_nIxdl..XiaoXiang_nQqvj[1][i]..","
				XiaoXiang_nGonb=XiaoXiang_nGonb.."1"..","
				XiaoXiang_nFxdz=XiaoXiang_nFxdz..XiaoXiang_nQqvj[3][i]..","
				XiaoXiang_nEypr=XiaoXiang_nEypr..XiaoXiang_nQqvj[4][i]..","
				XiaoXiang_nYjvj=XiaoXiang_nYjvj+1
			end
			XiaoXiang_nExbq=XiaoXiang_nExbq+1
		end
	end
	for i=1,10 do
		if XiaoXiang_nYjvj>=15 then
			break
		end
		if XiaoXiang_nQqvj[2][i]=="0" then
			if XiaoXiang_nExbq>(msg-1)*15 then
				XiaoXiang_nIxdl=XiaoXiang_nIxdl..XiaoXiang_nQqvj[1][i]..","
				XiaoXiang_nGonb=XiaoXiang_nGonb.."0"..","
				XiaoXiang_nFxdz=XiaoXiang_nFxdz..XiaoXiang_nQqvj[3][i]..","
				XiaoXiang_nEypr=XiaoXiang_nEypr..XiaoXiang_nQqvj[4][i]..","
				XiaoXiang_nYjvj=XiaoXiang_nYjvj+1
			end
			XiaoXiang_nExbq=XiaoXiang_nExbq+1
		end
	end
	local XiaoXiang_nTbsi=x920310_XiaoXiang_WuZiPuGetXJBR(sceneId, selfId, msg)
	local XiaoXiang_nYfrt=x920310_XiaoXiang_WuZiPuGetMJBR(sceneId, selfId, msg)
	local XiaoXiang_nFbtb,str=XiaoXiang_WZPGetAtt1(sceneId, selfId)
	local XiaoXiang_nFbtb2,str2=XiaoXiang_WZPGetAtt2(sceneId, selfId)
	BeginUICommand(sceneId)
	UICommand_AddInt(sceneId,msg)
	UICommand_AddString(sceneId,XiaoXiang_nIxdl)
	UICommand_AddString(sceneId,XiaoXiang_nGonb)
	UICommand_AddString(sceneId,XiaoXiang_nFxdz)
	UICommand_AddString(sceneId,XiaoXiang_nEypr)
	UICommand_AddString(sceneId,XiaoXiang_nTbsi)
	UICommand_AddString(sceneId,XiaoXiang_nYfrt)
	UICommand_AddString(sceneId,str)
	UICommand_AddString(sceneId,str2)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId,selfId,2020123102)
end

function x920310_XiaoXiang_WuZiPuGetXJBR(sceneId, selfId, msg)
	
	local XiaoXiang_nJpuv=GetMissionData(sceneId,selfId,XiaoXiang_WUZIPUDATA)
	local XiaoXiang_file=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_XJ.txt","r")
	local XiaoXiang_filetxt=read(XiaoXiang_file,"*a")
	closefile(XiaoXiang_file)
	local XiaoXiang_nVswy=lua_string_split(XiaoXiang_filetxt, "\r\n")
	local XiaoXiang_nQqvj={}
	for i=1,4 do
		XiaoXiang_nQqvj[i]=lua_string_split(XiaoXiang_nVswy[i], "\t")
	end
	local XiaoXiang_nIxdl=""
	local XiaoXiang_nYjvj=0
	for i=1,98 do
		if XiaoXiang_nQqvj[4][i]=="1" then
			XiaoXiang_nIxdl=XiaoXiang_nIxdl..XiaoXiang_nQqvj[1][i].."/"..XiaoXiang_nQqvj[3][i]..","
			XiaoXiang_nYjvj=XiaoXiang_nYjvj+1
		end
	end
	return XiaoXiang_nIxdl,XiaoXiang_nYjvj
	
end

function x920310_XiaoXiang_WuZiPuGetMJBR(sceneId, selfId, msg)
	local XiaoXiang_nJpuv=GetMissionData(sceneId,selfId,XiaoXiang_WUZIPUDATA)
	local XiaoXiang_file=openfile("./XiaoXiang_/XiaoXiang_"..XiaoXiang_nJpuv.."_MJ.txt","r")
	local XiaoXiang_filetxt=read(XiaoXiang_file,"*a") closefile(XiaoXiang_file)
	local XiaoXiang_nVswy=lua_string_split(XiaoXiang_filetxt, "\r\n")
	local XiaoXiang_nQqvj={}
	for i=1,4 do
		XiaoXiang_nQqvj[i]=lua_string_split(XiaoXiang_nVswy[i], "\t")
	end
	local XiaoXiang_nIxdl=""
	local XiaoXiang_nYjvj=0
	for i=1,45 do
		if XiaoXiang_nQqvj[4][i]=="1" then
			XiaoXiang_nIxdl=XiaoXiang_nIxdl..XiaoXiang_nQqvj[1][i].."/"..XiaoXiang_nQqvj[3][i]..","
			XiaoXiang_nYjvj=XiaoXiang_nYjvj+1
		end
	end
	return XiaoXiang_nIxdl,XiaoXiang_nYjvj
end


