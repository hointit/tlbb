--ÖÐÇï»î¶¯-Ç§Àï¹²æ¿¾ê
--2019-9-4 07:56:58 åÐÒ£×Ó
x892904_g_ScriptId = 892904
--½±ÀøÁÐ±í
x892904_g_ZhongQiuRabbit_AwardPool = {
	{ nindex = 01, itemId = 20310168, num = 3},
	{ nindex = 02, itemId = 20502003, num = 1},
	{ nindex = 03, itemId = 38000571, num = 1},
	{ nindex = 04, itemId = 38002323, num = 1}, --ÀñºÐ ¹Ì¶¨²»Ëæ»ú
	{ nindex = 05, itemId = 38000379, num = 1},
	{ nindex = 06, itemId = 20800033, num = 10},
	{ nindex = 07, itemId = 38000807, num = 1},--38000807
	{ nindex = 08, itemId = 38002324, num = 1}, --ÀñºÐ ¹Ì¶¨²»Ëæ»ú
	{ nindex = 09, itemId = 20700062, num = 10},
	{ nindex = 10, itemId = 30008117, num = 1},
	{ nindex = 11, itemId = 38002196, num = 1},
	{ nindex = 12, itemId = 38002323, num = 1}, --ÀñºÐ ¹Ì¶¨²»Ëæ»ú
	{ nindex = 13, itemId = 38001595, num = 1},
	{ nindex = 14, itemId = 20501003, num = 1},
	{ nindex = 15, itemId = 20700055, num = 5},
	{ nindex = 16, itemId = 38002324, num = 1}, --ÀñºÐ ¹Ì¶¨²»Ëæ»ú
	--°ëÔÂ¡¢ÂúÔÂ½±Àø------------------------------------------------
	{ nindex = 17, itemId = 38002409, num = 1},
	{ nindex = 18, itemId = 38002410, num = 1},
}
x892904_g_ZhongQiuRabbit_ExState = {
	{ ntype = 2,data = 300}, --Ñ°ÐÇ
	{ ntype = 3,data = 300}, --ÖðÔÂ
	{ ntype = 1,data = 38001595}, --×ºÃÎÁéÊ¯
	{ ntype = 2,data = 150}, --Ñ°ÐÇ
	{ ntype = 3,data = 150}, --ÖðÔÂ
	{ ntype = 1,data = 38001595}, --×ºÃÎÁéÊ¯
	{ ntype = 4,data = 0}, --²»ÏûºÄÐÐ¶¯Á¦
	{ ntype = 2,data = 0}, --Ñ°ÐÇ
	{ ntype = 3,data = 0}, --ÖðÔÂ
}
--============================================
--ÁìÈ¡ÂúÔÂ½±Àø
--============================================
function x892904_OnGetManyueNumGift(sceneId,selfId,nType)
	if GetLevel(sceneId,selfId) < 30 then
		x892904_Msg(sceneId,selfId,"#{QLGCJ_180810_6}");
		return
	end
	if nType == nil then
		return
	end
	if nType ~= 1 and nType ~= 2 then
		return
	end
	--±³°ü×´Ì¬¼ì²é
	if LuaFnGetMaterialBagSpace( sceneId, selfId) < 1 or LuaFnGetPropertyBagSpace( sceneId, selfId ) < 1 then
		x892904_Msg( sceneId, selfId,"#{QLGCJ_180810_56}" )
		return 		 
	end
	--ÔÂÏà¶È¼ì²é
	local nNeedYueXiang = 4
	if nType == 2 then
		nNeedYueXiang = 8
	end
	local nYueXiang = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_YUEXIANG)
	if nYueXiang < nNeedYueXiang then
		x892904_Msg(sceneId,selfId,"ðµ DÕng trång chßa ðÕt t¾i"..nNeedYueXiang.."Không th¬ lînh ph¥n thß·ng.");
		return
	end
	--¼ì²éÁìÈ¡×´Ì¬
	local nSepcialPrize = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_SEPCIAL_PRIZE);
	local nData_Group_nSepcialPrize = MathCilCompute_1_In(nSepcialPrize);
	if nData_Group_nSepcialPrize[nType] == 1 then
		x892904_Msg(sceneId,selfId,"#{QLGCJ_180810_54}");
		return
	end
	nData_Group_nSepcialPrize[nType] = 1
	SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_SEPCIAL_PRIZE,MathCilCompute_1_Out(nData_Group_nSepcialPrize));
	--½±Àø¸øÓè
	if nType == 1 then
		TryRecieveItem( sceneId, selfId,x892904_g_ZhongQiuRabbit_AwardPool[17].itemId, 1)
		x892904_Msg(sceneId,selfId,"#{QLGCJ_180810_57}");
	else
		TryRecieveItem( sceneId, selfId,x892904_g_ZhongQiuRabbit_AwardPool[18].itemId, 1)
		x892904_Msg(sceneId,selfId,"#{QLGCJ_180810_58}");
	end
end
--============================================
--°ïÖúÎÄ¼þ
--============================================
function x892904_OnOpenZhQiuRabbitHelp(sceneId,selfId)
	
end
--============================================
--Ö´ÐÐÌøÔ¾
--============================================
function x892904_OnExcuteJump(sceneId,selfId,nType,nCheck)
	if GetLevel(sceneId,selfId) < 30 then
		x892904_Msg(sceneId,selfId,"#{QLGCJ_180810_39}");
		return
	end
	if nType == nil or nCheck == nil then
		return
	end
	if nType < 1 or nType > 3 then
		x892904_Msg(sceneId,selfId,"Vui lòng lña ch÷n thö ng÷c toát ra phß½ng thÑc");
		return
	end
	--ÅÐ¶ÏºúÂÜ²·
	local nYueHua = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_YUEHUA);
	local nCarrotNum = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_CARROT)
	local nCostCarrot = 0
	if nType ~= 1 then
		nCostCarrot = 4500
		--ÔÂ»ªµÖÏû
		if nYueHua >= 1 then
			if x892904_g_ZhongQiuRabbit_ExState[nYueHua].ntype == 2 or x892904_g_ZhongQiuRabbit_ExState[nYueHua].ntype == 3 then
				nCostCarrot = x892904_g_ZhongQiuRabbit_ExState[nYueHua].data
			end
		end
	end	
	if nCarrotNum < nCostCarrot then
		x892904_Msg(sceneId,selfId,"#{QLGCJ_180810_47}");
		return
	end
	--ÅÐ¶ÏÐÐ¶¯Á¦
	local nRabbitXD = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_XINGDONG)
	if nYueHua ~= 7 then
		if nRabbitXD < 1 then
			x892904_Msg(sceneId,selfId,"#{QLGCJ_180810_41}");
			return
		end
	end
	--¿´¿´½ñÈÕÊÇ·ñµ½´ïÉÏÏÞ
	local nJumpNum = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_JUMPNUM);
	if nJumpNum > 4 then
		x892904_Msg(sceneId,selfId,"#{QLGCJ_180810_40}");
		return
	end
	--¼ÆËãÌøÔ¾²½Êý
	local nRabbitPos = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_RABBIT_POS)
	if nRabbitPos == 16 then
		--ÖØÖÃÓñÍÃ×´Ì¬
		nRabbitPos = 0
		SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_PRIZE_1,0);
		SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_PRIZE_2,0);
		SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_RABBIT_POS,0);
		x892904_Msg(sceneId,selfId,"#{QLGCJ_180810_62}");
	end
	local nJump = 0
	if nJump ~= 3 then
		nJump = random(1,4);
		if nJump == 4 then
			nJump = random(1,4);
			if nJump == 4 then
				nJump = random(1,4);
			end
		end
	else
		--¼ÆËãÓëµ±Ç°ÓñÍÃ×î½üµÄÀñ°ü
		if nRabbitPos < 4 then
			nJump = 4 - nRabbitPos
		elseif nRabbitPos >= 4 and nRabbitPos < 8 then
			nJump = 8 - nRabbitPos
		elseif nRabbitPos >= 8 and nRabbitPos < 12 then
			nJump = 12 - nRabbitPos
		elseif nRabbitPos >= 12 and nRabbitPos < 16 then
			nJump = 16 - nRabbitPos
		end
	end
	--ÎïÆ·Ìí¼Ó
	local nFinalPos = nRabbitPos + nJump
	--·ÀÖ¹Òç³ö
	if nFinalPos > 16 then
		nFinalPos = 16
	end
	local nPrizeItem = x892904_g_ZhongQiuRabbit_AwardPool[nFinalPos].itemId
	local nPrizeNum = x892904_g_ZhongQiuRabbit_AwardPool[nFinalPos].num
	--Ñ°ÐÇÌØÐ´
	if nType == 2 then
		nPrizeNum = nPrizeNum * 2
	end
	--Ìí¼ÓÎïÆ·
	local nExterItem = 0;
	
--	AddItem( sceneId,nPrizeItem,nPrizeNum)
	if nYueHua == 3 then
		BeginAddItem(sceneId)
		AddItem( sceneId,38001595,1)
		if EndAddItem(sceneId,selfId) <= 0 then
			x892904_Msg(sceneId,selfId,"#{QLGCJ_180810_43}")
			return
		end
		AddItemListToHuman(sceneId,selfId)
	elseif nYueHua == 6 then
		BeginAddItem(sceneId)
		AddItem( sceneId,38001595,2)
		if EndAddItem(sceneId,selfId) <= 0 then
			x892904_Msg(sceneId,selfId,"#{QLGCJ_180810_43}")
			return
		end
		AddItemListToHuman(sceneId,selfId)
	end
	
	--ÔÂÏà´¦Àí
	local nYueXiang = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_YUEXIANG)
	if nJumpNum == 0 then
		nYueXiang = nYueXiang + 1
	end
	--ºúÂÜ²·´¦Àí
	nCarrotNum = nCarrotNum - nCostCarrot
	nJumpNum = nJumpNum + 1
	if nYueHua ~= 7 then
		nRabbitXD = nRabbitXD - 1
	end
	--ÔÂ»ª
	nYueHua = nYueHua + 1
	--ÎïÆ·»ñÈ¡¼ÇÂ¼
	local nPrize_1 = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_PRIZE_1);
	local nPrize_2 = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_PRIZE_2);
	local nData_Group_1 = MathCilCompute_1_In(nPrize_1);
	local nData_Group_2 = MathCilCompute_1_In(nPrize_2);
	if nFinalPos > 8 then
		nData_Group_2[nFinalPos - 8] = 1
		SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_PRIZE_2,MathCilCompute_1_Out(nData_Group_2));
	else
		nData_Group_1[nFinalPos] = 1
		SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_PRIZE_1,MathCilCompute_1_Out(nData_Group_1));
	end
	SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_CARROT,nCarrotNum)
	SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_RABBIT_POS,nFinalPos)
	SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_YUEXIANG,nYueXiang)
	SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_JUMPNUM,nJumpNum)
	if nYueHua ~= 7 then
		SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_XINGDONG,nRabbitXD)
	end
	SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_YUEHUA,nYueHua);
	--Ôö¼ÓÁ¼³½ÝÍ
	CallScriptFunction(990028,"LCCOperation",sceneId,selfId,0,2)
--	SetMissionData(sceneId,selfId,XYJ_LIANGCHENCUI,GetMissionData(sceneId,selfId,XYJ_LIANGCHENCUI) + 2);
	--¸øÍæ¼ÒÎïÆ·
	for i = 1, nPrizeNum do
		local pos = TryRecieveItem(sceneId,selfId,nPrizeItem,1)
		if LuaFnGetItemBindStatus(sceneId,selfId,pos) ~= 1 then
			LuaFnItemBind(sceneId,selfId,pos)
		end
	end
	
--	x892904_Msg(sceneId,selfId,"ÓñÍÃÎªÉÙÏÀ´øÀ´ÁË"..nPrizeNum.."¸ö"..GetItemName(sceneId,nPrizeItem).."¡£");
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,nType) --jump type nType
		UICommand_AddInt( sceneId,nJump) --²½Êý
		UICommand_AddInt( sceneId,nFinalPos) --Ä¿±ê
		--
		UICommand_AddInt( sceneId,nPrizeItem) --»ñµÃµÄ½±ÀøÎïÆ·
		--
		UICommand_AddInt( sceneId,nYueXiang) --ÔÂÏà¶È
		UICommand_AddInt( sceneId,nCarrotNum) --ºúÂÜ²·
		UICommand_AddInt( sceneId,nJumpNum) --½ñÈÕÇ°½øÊýÁ¿
		UICommand_AddInt( sceneId,nYueHua) --½ñÈÕÔÂ»ª
		UICommand_AddInt( sceneId,0)
		
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 89290405)
end
--============================================
--´ò¿ª»î¶¯Ö÷½çÃæ
--============================================
function x892904_OnOpenZhQiuRabbit(sceneId,selfId)
	--89290404
--	for i = 210,215 do
--		SetMissionDataEx(sceneId,selfId,i)
--	end
--	SetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_JUMPNUM,0)
	local nYueXiang = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_YUEXIANG)
	local nCarrotNum = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_CARROT)
	local nRabbitPos = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_RABBIT_POS)
	local nRabbitXD = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_XINGDONG)
	local nYueHua = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_YUEHUA);
	BeginUICommand(sceneId)
		UICommand_AddInt( sceneId,1) --0 1 OPEN×´Ì¬
		
		UICommand_AddInt( sceneId,1) --1 3 
		UICommand_AddInt( sceneId,nRabbitXD) --1 9 ½ñÈÕÊ£ÓàÇ°½ø´ÎÊý
		--
		local nSepcialPrize = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_SEPCIAL_PRIZE);
		local nData_Group_nSepcialPrize = MathCilCompute_1_In(nSepcialPrize);
		UICommand_AddInt( sceneId,nData_Group_nSepcialPrize[1]) --ÏÒÔÂ½±Àø¡¾ÁìÈ¡¡¿
		UICommand_AddInt( sceneId,nData_Group_nSepcialPrize[2]) --ÂúÔÂ½±Àø
		--
		UICommand_AddInt( sceneId,nYueXiang)--ÔÂÏò¶È
		UICommand_AddInt( sceneId,nCarrotNum)--ºúÂÜ²·ÊýÁ¿
		--
		UICommand_AddInt( sceneId,nRabbitPos)--ÓñÍÃÎ»ÖÃ
		UICommand_AddInt( sceneId,0)--ÔÚÏßÊ±¼ä
		--
		UICommand_AddInt( sceneId,nYueHua)--ØÔÏó ÔÂ»ª
		UICommand_AddInt( sceneId,nData_Group_nSepcialPrize[3])--¶îÍâÔöÒæ×´Ì¬
		--°´Å¥×´Ì¬
		local nPrize_1 = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_PRIZE_1);
		local nPrize_2 = GetMissionDataEx(sceneId,selfId,MD_HUODONG_MIDAUTUMN_PRIZE_2);
		local nData_Group_1 = MathCilCompute_1_In(nPrize_1);
		local nData_Group_2 = MathCilCompute_1_In(nPrize_2);
		local nFinalData = ""
		for i = 1,16 do
			if i <= 8 then
				nFinalData = nFinalData..nData_Group_1[i]..","
			else
				nFinalData = nFinalData..nData_Group_2[i - 8]..","
			end
		end
		UICommand_AddString( sceneId,nFinalData)
	EndUICommand( sceneId )
	DispatchUICommand( sceneId, selfId, 89290404)
end
--============================================
--ÆÁÄ»ÖÐ¼äÌáÊ¾
--============================================
function x892904_Msg( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end