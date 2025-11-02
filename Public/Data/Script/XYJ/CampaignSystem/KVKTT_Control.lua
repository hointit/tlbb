--[BUILD 2019-6-27 21:23:10 XYZ QQ857904341]
--通天塔控制
x889432_g_ScriptId = 889432
--以下是字典内容
--23651	KVKTTT_110712_01	#P#G通天塔#P即将于#Y20：30#P开放，请各位大侠做好准备，前往#G天荒古境之林海溪谷（216，21）#P，勇闯通天塔！
--23652	KVKTTT_110712_02	#P天空一声巨响，#G通天塔#P的大门缓缓打开！通天塔位于#G天荒古境之林海溪谷（216，21）#P，开放时间有限，各位大侠千万不要错失良机#P！
--23653	KVKTTT_110712_03	#P#G通天塔#P将会在15分钟后关闭，请各位英雄注意时间，速速撤离。
--23654	KVKTTT_110712_04	#P#G通天塔#P将会在1分钟后关闭，请各位英雄注意时间，速速撤离。
--23655	KVKTTT_110712_05	#P#G通天塔#P的大门正在缓缓关闭，请各位英雄明日再来闯塔。
--23656	KVKTTT_110712_06	    这通天塔本为有巢先祖为推崇佛学慈悲之心而建的参天巨塔。塔内金碧辉煌，沿墙绘满伽蓝力士、罗汉菩提。又于塔内每层放入《易青网单：醉江山》众金身塑像。本该是一方清净之地，谁言天机难测，历经千年更迭，这塔内诸般幻象凝结天地灵气却也修成了精魅。自此，我有巢后人便常驻于此，护卫通天宝塔，保得世外平安。
--23657	KVKTTT_110712_07	进入通天塔
--23658	KVKTTT_110712_08	关于通天塔
--23659	KVKTTT_110712_09	    通天塔每周的#G周一#W、#G周三#W、#G周五#W的#G20：30～22：30#W期间开放，共有#G五#W层，为#G不加杀气#W场景。#r    在通天塔内可以获得高额收益，但是也需要相应的实力，同时由于塔内不加杀气，也可能会遭到其他玩家的袭击，请注意保护好自身安全。
--23660	KVKTTT_110712_10	    现在不是通天塔的开放时间，无法进入。#r#g    小提示：通天塔的开放时间是每周的#G周一#W、#G周三#W、#G周五#W的#G20：30～22：30#W。
--23661	KVKTTT_110712_11	    #cfff263通天塔为#G允许宣战#cfff263、#G不加杀气#cfff263场景，在此场景可能会发生玩家的PK行为，请注意安全。#r    在此场景击败其他玩家将不会受到杀气惩罚。#r    你确认要进入么？
--23662	KVKTTT_110712_12	    来自仙界的灵玉，具有神秘的恢复效果，在附近可以#G随机#W让#G6个#W玩家逐渐#G回复血量#W。
--23663	KVKTTT_110712_13	八部天帝
--23664	KVKTTT_110712_14	降龙罗汉
--23665	KVKTTT_110712_15	大鹏天魔
--23666	KVKTTT_110712_16	六道魔神
--23667	KVKTTT_110712_17	梵天乐神
--23668	KVKTTT_110712_18	#{_BOSS139}#P于通天塔顶，布下九阴幽冥大阵，聚合通天塔地脉之力，妄图震垮通天塔，图突破封印，称霸天荒古境，谁料被偷偷潜入塔顶的#{_INFOUSR%s}#P打碎祭坛，受阵法之力反噬，心脉破碎而死。
--23669	KVKTTT_110712_19	#{_BOSS135}#P正在潜心钻研降龙十八铲，以求早日突破通天塔地宫的封印。练到酣处，一不小心踩到了#{_INFOUSR%s}#P设下的九天十地封魔阵中，一身功力去了九成，最终倒在了血泊中。
--23670	KVKTTT_110712_20	#P通天塔二层中，#{_BOSS137}#P在经过六百回合的大战之后，终于把阿修罗王赶出了领地，想不到#{_INFOUSR%s}#P突施冷箭，一声未出即被当场击败。
--23671	KVKTTT_110712_21	#P“我纵横六道，未尝一败，想不到今日竟为汝等蝼蚁所乘！”，通天塔三层中，#{_BOSS138}#P发出一声惊天怒吼，不甘的倒在了#{_INFOUSR%s}#P脚下。
--23672	KVKTTT_110712_22	#P随着#{_INFOUSR%s}#P最后一式绝招的发出，#{_BOSS136}#P缓缓倒下，嘴角边带着一抹解脱的笑容，身躯化作一团灵光渐渐消散，融入通天塔一层的天地灵气中。
--23673	KVKTTT_130719_1	#H传送失败！通天塔暂未开放。
--23674	KVKTTT_130724_1	#H传送失败！通天塔暂未开放。
--**********************************
--通天塔传送
--**********************************
function x889432_EnterKVKTTT(sceneId,selfId,targetId)
	if x889432_CheckInTime(sceneId,selfId) ~= 1 then
		BeginEvent(sceneId)
	       AddText(sceneId,"#{KVKTTT_110712_10}")
	    EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	CallScriptFunction(400900,"TransferFunc",sceneId,selfId,581,252,359,85);
end
--**********************************
--通天塔关闭清场
--**********************************
function x889432_CloseKVKTTT(sceneId,selfId)
	--闭塔公告
	AddGlobalCountNews( sceneId,"#{KVKTTT_110712_05}");
	--场景清理
	x889432_CheckKVKTTT(sceneId,selfId)
end
--**********************************
--通天塔场景检测
--**********************************
function x889432_CheckKVKTTT(sceneId,selfId)
	if x889432_CheckInTime(sceneId,selfId) == 1 then
		return
	end
	local nHumanCount = LuaFnGetCopyScene_HumanCount(sceneId)
	for i=0, nHumanCount-1 do
		local nHumanId = LuaFnGetCopyScene_HumanObjId(sceneId, i);
		x889432_MoveOutAllPlayer(sceneId,nHumanId);
	end
end
--**********************************
--通天塔角色清理
--**********************************
function x889432_MoveOutAllPlayer(sceneId,selfId)
	x889432_NotifyTip( sceneId, selfId, "#{KVKTTT_130719_1}" );
	CallScriptFunction((400900),"TransferFunc",sceneId,selfId,498,random(215,230),random(40,55))
end
--**********************************
--时间检测
--**********************************
function x889432_CheckInTime(sceneId,selfId)
	local nWeek = GetTodayWeek();
	if nWeek == 1 or nWeek == 3 or nWeek == 5 then
		local nTime = GetHour() * 100 + GetMinute()
		if nTime >= 2030 and nTime<= 2230 then
			return 1;
		end
	end
	return 0;
end
--**********************************
--醒目提示
--**********************************
function x889432_NotifyTip( sceneId, selfId, Msg )
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end