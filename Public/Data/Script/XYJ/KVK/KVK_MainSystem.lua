--//////////////////////////////////////////
--Õ½ÃËÏµÍ³--&°ï»áÏµÍ³²¹³ä[Î»ÖÃÒÑ¸Ä]
--·Ù¾¡Ç¦»ªÇ°ÆÚÖÆ×÷  åÐÒ£×ÓºóÆÚÖÆ×÷
--QQ857904341
--//////////////////////////////////////////
x990014_g_ScriptId = 990014
--**************************************
--²Ù×÷ÖÐ×ªÕ¾
--**************************************
function x990014_KVK(sceneId,selfId,A, B, C, D, E, F)
	
end
function x990014_FJQH_OPUI(sceneId,selfId,A,B,C)
	if not A or A == nil then return end	
	------
	--Õ½ÃËÏà¹Ø ÔÝ²»¼ÓÅÅ¶ÓÖÆ¹Û²ìÏÂ¹²ÓÃÎÄ±¾»á²»»á³öÎÊÌâ   
	--±àºÅ 55555--55560   
	------
	--¼ÓÈëÕ½ÃË
	if A == 55555 then
		if not B or B == nil or B < 901 or B > 905 then
			x990014_Tip( sceneId,selfId,"Client dæ li®u d¸ thß¶ng! Vui lòng không nên phi pháp sØa ð±i Client" )
			return
		end
		local KVKGUILD_Msg = {"Thiên Thu Ði®n","B¤t Quy Lâm","Vô Nhai Häi","Viêm La Thiên","Ng÷c Hoàng S½n"};		
	    BeginUICommand(sceneId)
			UICommand_AddString(sceneId,"#cfff263Xác nh§n gia nh§p")
			UICommand_AddString(sceneId,"#cfff263BÕn xác nh§n mu¯n gia nh§p chiªn minh:#G"..KVKGUILD_Msg[mod(B,10)].."#cfff263Sao?#r#G mµt khi gia nh§p, lÕi l¥n næa tñ chü r¶i khöi thì c¥n trä r¤t l¾n Bang Hµi tài chính!")
			UICommand_AddInt(sceneId,3008)
			UICommand_AddInt(sceneId,B)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId,201812311)
	end
	if A == 50000 then
		local PlayerGUID = GetHumanGuildID(sceneId, selfId);
		if PlayerGUID == -1 then
			x990014_Tip( sceneId,selfId,"Các hÕ vçn chßa có Bang Hµi, không th¬ gia nh§p chiªn minh!" )
			return
		end
		local GUILD_Pos = GetGuildPos(sceneId, selfId);
		if GUILD_Pos ~= 9 then
			x990014_Tip( sceneId,selfId,"#{SLJC_150811_112}" )
			return
		end
		GUILD_Pos = LuaFnGetKVK_GuildID(sceneId,selfId)
		
		if GUILD_Pos > 0 then
			x990014_Tip( sceneId,selfId,"Các hÕ · ch² ðó Bang Hµi ðã có ðßþc chiªn minh!" )
			return
		end
		if not B or B == nil or B < 901 or B > 905 then
			x990014_Tip( sceneId,selfId,"ERROR" )
			return
		end
		
		local KVK_GUID_Msg = B
		local Text_Data = "Z"..PlayerGUID..","..KVK_GUID_Msg..",\n";
		local handle1 = openfile("./XYD_DataBase/KVK_GUID/KVK_GUID_Msg.txt","a");
		if handle1 ~= nil then
			write(handle1,Text_Data)
		   closefile(handle1)
		end
		GUILD_Pos = mod(KVK_GUID_Msg,10);
		--/////////////////////////////////////////////////////////ÈËÊýÔö¼ÓÏÞÖÆ
		local KVK_Num = x990014_GetKVKGuildNum()
		if tonumber(KVK_Num[GUILD_Pos]) >= 150 then
		    x990014_Tip( sceneId,selfId,"#{SLJC_150811_119}")--µ±Ç°Õ½ÃË°ï»áÊýÁ¿ÒÑ´ïÉÏÏÞ£¬ÎÞ·¨¼ÓÈë¡£
			return
		end
		--/////////////////////////////////////////////////////////
		local KVKGUILD_Msg = {"Thiên Thu Ði®n","B¤t Quy Lâm","Vô Nhai Häi","Viêm La Thiên","Ng÷c Hoàng S½n"};
		local KVKGUILD_Name = KVKGUILD_Msg[GUILD_Pos]
		GUILD_Pos=GUILD_Pos*2-1;
		local ZM_Tab = x990014_FJQH_GetZMCF(sceneId)
		if ZM_Tab[GUILD_Pos] == -1 then
			ZM_Tab[GUILD_Pos] = PlayerGUID
			ZM_Tab[GUILD_Pos+1] = 0
			local fjqhstr = ""
			for i=1,10 do
				fjqhstr=fjqhstr..ZM_Tab[i].."\n";
			end
			local wbtxt = openfile("./XYD_DataBase/KVK_GUID/KVK_GUID_War.txt","wb");
			if wbtxt ~= nil then
				write(wbtxt,fjqhstr)
				closefile(wbtxt)
			end
		end
		Text_Data = "F"..PlayerGUID..",0,\n";
		local fjqhckz = x990014_FJQH_GetZMHZ(sceneId);
		if fjqhckz == nil then
			fjqhckz = Text_Data;
		else
			local aa,bb = strfind(fjqhckz,Text_Data,1);
			if aa ~= nil and bb ~= nil then
				local fjqhjq = strsub(fjqhckz,aa,bb);
				fjqhckz=gsub(fjqhckz,fjqhjq,Text_Data);
			else
				fjqhckz=fjqhckz..Text_Data;
			end
		end
		local wbtxt1 = openfile("./XYD_DataBase/KVK_GUID/KVK_GUID_List.txt","wb");
		if wbtxt1 ~= nil then
			write(wbtxt1,fjqhckz)
		    closefile(wbtxt1)
		end
		x990014_SetKVKGuildNum(sceneId,mod(KVK_GUID_Msg,10),0) --¸ü¸Ä´ÎÊý
		x990014_Tip( sceneId,selfId,"Thành công gia nh§p chiªn minh"..KVKGUILD_Name )
		local strss = "#I#G#%s#IBang Hµi tÕi Bang Chü dçn d¡t hÕ ðã gia nh§p chiªn minh %s, v÷ng minh chúng huynh ð® dçn d¡t tiªn thoái, cùng chiªn c± cänh, là bän minh quân lâm thiên hÕ chiªn ð¤u anh dûng không thôi!"
		strss = format(strss,LuaFnGetGuildName(sceneId, selfId),KVKGUILD_Name)
		BroadMsgByChatPipe( sceneId, selfId, strss, 4 )
		x990014_FJQH_OPUI(sceneId,selfId,55556)
		
		return
	end
	--Õ½ÃË½çÃæ
	if A == 55556 then
		local fjqhstr,fjqhnum;
		local GUILD_Pos = LuaFnGetKVK_GuildID(sceneId,selfId);			--Õ½ÃË
		local fjqhls2 = x990014_FJQH_GetZMHZ(sceneId);
		local fjqhls3 = GetHumanGuildID(sceneId, selfId);
		local Num1 = 0;										--±¾°ï×Ê½ð
		if fjqhls2 ~= nil and fjqhls3 ~= -1 then
			local str = "F"..fjqhls3..",(%d+),"
			local _,_,DataInt1 = strfind(fjqhls2,str,1);
			if DataInt1 ~= nil then
				Num1 = tonumber(DataInt1);
			end
		end
		local KVK_Guild_Tab = x990014_FJQH_GetZMCF(sceneId)			--¸÷ÃËÃËÖ÷°ï×Ê½ð
		local Data1,Data2,Data3 = "","","";
		for i=1,9,2 do
			if KVK_Guild_Tab[i] == nil then
			    Data1 = Data1.."-1,"
			else
				Data1 = Data1..KVK_Guild_Tab[i]..","
			end
			Data1=Data1..KVK_Guild_Tab[i]..","
		end
		for i = 2,10,2 do
			if KVK_Guild_Tab[i] == nil then
			    Data1=Data1.."-1,"
			else
				Data1=Data1..KVK_Guild_Tab[i]..","
			end
			Data2=Data2..KVK_Guild_Tab[i]..","
		end
		--//////////////////////
		local PlayerGUID = GetHumanGuildID(sceneId, selfId);
		local C_GUILD_Pos = GetGuildPos(sceneId, selfId);
		local KVK_Num = x990014_GetKVKGuildNum()
		for i = 1,5 do
		    if i~=5 then
			    Data3 = Data3..tostring(KVK_Num[i])..","
			else
				Data3 = Data3..tostring(KVK_Num[i])
			end
		end
		--//////////////////////
		
		--x990014_Tip( sceneId,selfId,"Data3 "..Data3 )
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,Num1)
			UICommand_AddInt(sceneId,GUILD_Pos)--Õ½ÃËID
			UICommand_AddInt(sceneId,PlayerGUID)--°ï»áID
			UICommand_AddInt(sceneId,C_GUILD_Pos)--Ö°Î»ÐÅÏ¢
			UICommand_AddString(sceneId,Data1)
			UICommand_AddString(sceneId,Data2)
			UICommand_AddString(sceneId,Data3) --°ï»áÊýÁ¿ÐÅÏ¢
			UICommand_AddString(sceneId,"0,0,0,0,0") --×ÜÕ½¶·Á¦ÐÅÏ¢[´Ë´¦ÐèÍêÉÆ×°±¸ÆÀ·ÖÏµÍ³ºóÔÙÐÐÌí¼Ó]
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 20190226)
		return
	end
	--ÍËÃË
	if A == 55557 then
		local PlayerGUID = GetHumanGuildID(sceneId, selfId);
		if PlayerGUID == -1 then
			x990014_Tip( sceneId,selfId,"Các hÕ vçn chßa có Bang Hµi, không th¬ r¶i khöi chiªn minh!" )
			return
		end
		local GUILD_Pos = GetGuildPos(sceneId, selfId);
		if GUILD_Pos ~= 9 then
			x990014_Tip( sceneId,selfId,"Các hÕ không phäi Bang Chü, không có quy«n dçn d¡t r¶i khöi bang hµi chiªn minh!" )
			return
		end
		GUILD_Pos = LuaFnGetKVK_GuildID(sceneId,selfId)
		
		if GUILD_Pos <901 then
			x990014_Tip( sceneId,selfId,"Các hÕ · ch² ðó Bang Hµi ko có chiªn minh!" )
			return
		end
		local KVK_GUID_Msg = GUILD_Pos
		
		local Text_Data = "Z"..PlayerGUID..",%d+,\n";
		local txt = "./XYD_DataBase/KVK_GUID/KVK_GUID_Msg.txt"
		local optxt = openfile(txt,"r");
		local fjqhnewstr
		if optxt ~= nil then
			local fjqhtqstr = read(optxt, "*a");
			closefile(optxt);
			if fjqhtqstr ~= nil then
				local bb = strfind(fjqhtqstr,Text_Data);
				if bb ~= nil then
					fjqhnewstr=gsub(fjqhtqstr,Text_Data,"");
				end
			end
		end
		if fjqhnewstr ~= nil then
			local handle1 = openfile(txt,"wb");
			if handle1 ~= nil then
				write(handle1,fjqhnewstr)
			   closefile(handle1)
			end
		end
		GUILD_Pos = 0
		local ZM_Tab = x990014_FJQH_GetZMCF(sceneId)
		for i=1,9,2 do
			if ZM_Tab[i] == PlayerGUID then
				ZM_Tab[i] = -1;
				ZM_Tab[i+1] = -1;
				GUILD_Pos = 1;
				break
			end
		end
		if GUILD_Pos == 1 then
			fjqhnewstr = "";
			for i=1,10 do
				fjqhnewstr=fjqhnewstr..ZM_Tab[i].."\n";
			end
			local wbtxt = openfile("./XYD_DataBase/KVK_GUID/KVK_GUID_War.txt","wb");
			if wbtxt ~= nil then
				write(wbtxt,fjqhnewstr)
			   closefile(wbtxt)
			end
		end
		fjqhnewstr = x990014_FJQH_GetZMHZ(sceneId);
		if fjqhnewstr ~= nil then
			Text_Data = "F"..PlayerGUID..",%d+,\n";
			local aa = strfind(fjqhnewstr,Text_Data);
			if aa ~= nil then
				fjqhnewstr =gsub(fjqhnewstr,Text_Data,"");
				local wbtxt1 = openfile("./XYD_DataBase/KVK_GUID/KVK_GUID_List.txt","wb");
				if wbtxt1 ~= nil then
					write(wbtxt1,fjqhnewstr)
				   closefile(wbtxt1)
				end
			end
		end
		x990014_SetKVKGuildNum(sceneId,mod(KVK_GUID_Msg,10),1) --¸ü¸Ä´ÎÊý
		x990014_Tip( sceneId,selfId,"r¶i liên minh thành công" )
		x990014_CloseKVKModel(sceneId,selfId)
		x990014_FJQH_OPUI(sceneId,selfId,55556)
	
		return
	end
	--ÃËÖ÷¾º¼Û
	if A == 55558 then
		local PlayerGUID = GetHumanGuildID(sceneId, selfId);
		if PlayerGUID == -1 then
			x990014_Tip( sceneId,selfId,"Các hÕ vçn chßa có Bang Hµi, không th¬ tiªn hành minh chü cÕnh tranh!" )
			return
		end
		local GUILD_Pos = LuaFnGetKVK_GuildID(sceneId,selfId)
		if GUILD_Pos <901 then
			x990014_Tip( sceneId,selfId,"Gia nh§p chiªn minh sau ðó m¾i có th¬ vì b±n Bang Bang Chü cÕnh tranh minh chü" )
			return
		end
		GUILD_Pos = mod(GUILD_Pos,10)
		local KVKGUILD_Msg = {"Thiên Thu Ði®n","B¤t Quy Lâm","Vô Nhai Häi","Viêm La Thiên","Ng÷c Hoàng S½n"};
		local KVKGUILD_Name = KVKGUILD_Msg[GUILD_Pos]
		GUILD_Pos = GUILD_Pos*2
		if not B or B == nil or B < 1 or B > 2000000000 then
			x990014_Tip( sceneId,selfId,"ERROR" )
			return
		end
		local mymoney = LuaFnGetMoney( sceneId, selfId )
		if mymoney < B then
			x990014_Tip( sceneId,selfId,"Trên ngß¶i các hÕ cûng không có ti«n vàng nhi«u nhß v§y!" )
			return
		end
		local delmoney = CostMoney(sceneId, selfId, B)
		if delmoney == 1 then
			local cfstr = x990014_FJQH_GetZMHZ(sceneId)
			if cfstr == nil then x990014_Tip( sceneId,selfId,"ERROR" ) return end
			local _,_,dqcf = strfind(cfstr,"F"..PlayerGUID..",(%d+),",1);
			if dqcf ~= nil then
				dqcf = tonumber(dqcf)+B;
			else
				dqcf = B;
			end
			local newstr = gsub(cfstr,"F"..PlayerGUID..",%d+,\n","F"..PlayerGUID..","..dqcf..",\n");
			local wbtxt1 = openfile("./XYD_DataBase/KVK_GUID/KVK_GUID_List.txt","wb");
			if wbtxt1 ~= nil then
				write(wbtxt1,newstr)
			   closefile(wbtxt1)
			end
			local KVK_Guild_Tab = x990014_FJQH_GetZMCF(sceneId)
			if dqcf > KVK_Guild_Tab[GUILD_Pos] then
				KVK_Guild_Tab[GUILD_Pos-1] = PlayerGUID;
				KVK_Guild_Tab[GUILD_Pos] = dqcf;
				newstr=""
				for i=1,10 do
					newstr=newstr..KVK_Guild_Tab[i].."\n";
				end
				local wbtxt2 = openfile("./XYD_DataBase/KVK_GUID/KVK_GUID_War.txt","wb");
				if wbtxt2 ~= nil then
					write(wbtxt2,newstr)
				   closefile(wbtxt2)
				end
				local strss = "Phø trß½ng! Phø trß½ng!%s minh chü thay ð±i, hi®n do bang phái:%s tiªp quän, chúc m×ng chúc m×ng!";
				strss = format(strss,KVKGUILD_Name,LuaFnGetGuildName(sceneId, selfId))
				BroadMsgByChatPipe( sceneId, selfId, strss, 4 )
			end
			x990014_Tip( sceneId,selfId,"CÕnh tranh thành công, hi®n tÕi bang phái cüa tôi tài chính ðÕt ðªn"..dqcf )
		end
		x990014_FJQH_OPUI(sceneId,selfId,55556)
		return
	end
end
--**************************************
--¹Ø±ÕÕ½ÃË»ìÕ½
--**************************************
function x990014_CloseKVKModel(sceneId,selfId)
	SetMissionFlag(sceneId, selfId, MF_ISIN_KVK_GUILD, 0)
	SetUnitCampID(sceneId, selfId, selfId,-1)
	SetPlayerPvpMode(sceneId,selfId,0);
	DispatchUICommand( sceneId, selfId,201902278)
end
--**************************************
--¿ªÆôÕ½ÃË»ìÕ½
--**************************************
function x990014_OpenKVKModel(sceneId,selfId)
	local sceneType = LuaFnGetSceneType(sceneId) ;
	if sceneType == 1 then 
		x990014_CloseKVKModel(sceneId,selfId)
		x990014_Tip( sceneId,selfId,"Trong phó bän không th¬ m· chiªn minh h²n chiªn" )
		return
	end
	local nKVKGuid = LuaFnGetKVK_GuildID(sceneId,selfId)
	if nKVKGuid < 901 then
		x990014_CloseKVKModel(sceneId,selfId)
		x990014_Tip( sceneId,selfId,"Bang Hµi chßa gia nh§p chiªn minh" )
		return
	end
	SetMissionFlag(sceneId, selfId, MF_ISIN_KVK_GUILD, 1);
	SetUnitCampID(sceneId, selfId, selfId,nKVKGuid);
	SetPlayerPvpMode(sceneId,selfId,1);
	DispatchUICommand( sceneId, selfId,201902279)
end


function x990014_KVK_OPT_XYJ(sceneId,selfId,A,B)
    if A == 1 then--Ë¢ÐÂinfo2ÐÅÏ¢
	    if B == nil or B < 0 then
		    return
		end
	    local GUILD_Pos = LuaFnGetKVK_GuildID_Client(sceneId,B)
		--x990014_Tip( sceneId,selfId,"GUILD_Pos "..(mod(GUILD_Pos,10)-1))
		BeginUICommand(sceneId)
			UICommand_AddInt(sceneId,(mod(GUILD_Pos,10)-1))--Õ½ÃËID
			UICommand_AddInt(sceneId,0)--×ÜÕ½¶·Á¦
			UICommand_AddInt(sceneId,0)--¾«ÈñÕ½¶·Á¦
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId, 2019030501)
		return
	end
end
function x990014_GetKVKGuildNum()
    --1-5  Server
	--0-4  Client
    --//////////////////////////////
	local DataCatalog = "./XYD_DataBase/KVK_GUID/KVK_GUID_NewData.txt" 
	local DataStr = "0\n0\n0\n0\n0\n"
	--//////////////////////////////
	local savetxt = openfile(DataCatalog, "r")
	local KVK_GUID = {0,0,0,0,0}
	if savetxt and nil ~= savetxt then
		for i=1,5 do
			local line1=read(savetxt, "*l")  --R
			if line1 == nil then
				break
			end
			KVK_GUID[i] = tonumber(line1)
		end
		closefile(savetxt)
	else
		local handle = openfile(DataCatalog, "wb")
		if nil ~= handle  then
			write(handle,DataStr)
			closefile(handle)
		end
		for i = 1,5 do
		    KVK_GUID[i] = 0
		end
	end	
	return KVK_GUID
end
function x990014_SetKVKGuildNum(sceneId,ID,Type)
    --1-5  Server
	--0-4  Client
	--//////////////////////////////
	local DataCatalog = "./XYD_DataBase/KVK_GUID/KVK_GUID_NewData.txt" 
	local DataStr = "0\n0\n0\n0\n0\n"
	--//////////////////////////////
	local savetxt = openfile(DataCatalog, "r")
	local KVK_GUID = {0,0,0,0,0} --ÏÈ°ÑÊý¾Ý¸éÔÚÕâ
	if savetxt and nil ~= savetxt then
		for i=1,5 do
			local line1=read(savetxt, "*l")  --R
			if line1==nil then
				break
			end
			KVK_GUID[i] = tonumber(line1)
		end
		closefile(savetxt)
	else
		local handle = openfile(DataCatalog, "wb")
		if nil ~= handle  then
			write(handle,DataStr)
			closefile(handle)
		end
		for i = 1,5 do
		    KVK_GUID[i] = 0
		end
	end
	if Type == 0 then --¼ÓÃË
	    KVK_GUID[ID] = KVK_GUID[ID] + 1
	end
	if Type == 1 then --ÍËÃË
	    KVK_GUID[ID] = KVK_GUID[ID] - 1
	end
	local FinalData = ""
	for i = 1,5 do
		FinalData = FinalData..KVK_GUID[i].."\n"
	end
	local 	Coldfile = openfile(DataCatalog, "w")
	if Coldfile and nil ~= Coldfile then
		if FinalData == nil or FinalData == "" then
			x990014_Tip(sceneId,selfId,"ERROR::ReadSQL Fail !!!  XYJ-KVK-02")
			return
		end
		write(Coldfile, FinalData)
		closefile(Coldfile)
	else
		x990014_Tip(sceneId,selfId,"ERROR::ReadSQL Fail !!!  XYJ-KVK-03")
		return
	end
end
--Õ½ÃËÏà¹Ø
function x990014_FJQH_GetZMCF(sceneId)
	local txt = "./XYD_DataBase/KVK_GUID/KVK_GUID_War.txt";
	local optxt = openfile(txt,"r");
	local KVK_Guild_Tab = {};
	if optxt ~= nil then
		local line
		for i=1,10 do
			line = read(optxt, "*l");
			if line == nil then 
				KVK_Guild_Tab[i] = -1;
			end
			KVK_Guild_Tab[i] = tonumber(line);
		end
		closefile(optxt);
	else
		local str = ""
		for i = 1,10 do
			KVK_Guild_Tab[i] = -1
			str=str.."-1\n";
		end
		local wbtxt = openfile(txt,"wb");
		if wbtxt ~= nil then
			write(wbtxt,str)
		   closefile(wbtxt)
		end
	end
	return KVK_Guild_Tab
end
function x990014_FJQH_GetZMHZ(sceneId)
	local fjqhtqstr;
	local optxt = openfile("./XYD_DataBase/KVK_GUID/KVK_GUID_List.txt","r");
	if optxt ~= nil then
		fjqhtqstr = read(optxt, "*a");
		closefile(optxt);
	end
	return fjqhtqstr
end
function x990014_Tip( sceneId,selfId,Tip )
	BeginEvent( sceneId )
	AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end
