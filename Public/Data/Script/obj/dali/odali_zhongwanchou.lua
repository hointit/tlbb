--大理NPC
--钟万仇
--普通

--**********************************
--事件交互入口
--**********************************
function x002086_OnDefaultEvent(sceneId,selfId,targetId)
	BeginEvent(sceneId)
		AddText(sceneId,"  我夫人骂得好。段正淳这恶徒自逞风流，多造冤孽，到头来自己的亲生儿女相恋成奸，当真是卑鄙无耻之极了。")
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)
end

--**********************************
--屏幕中间提示
--**********************************
function x002086_tips( sceneId, selfId, Tip )
	BeginEvent( sceneId )
		AddText( sceneId, Tip )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end

--**********************************
--快捷传送事件
--**********************************
function x002086_TransPort(sceneId,selfId,Type,Index)

    if sceneId ~= 1 then
      --  x002086_tips(sceneId,selfId,"类别"..Type.."标识"..Index)--Type是大类 Index小类
      -- x002086_tips(sceneId,selfId,"此功能只允许在主城使用。")
      --return
    end

    if Type == 1 then  --快捷功能
       if Index == 1 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 0, 187, 328, 1 )--0, 231, 129  0场景ID 231x坐标 129Y坐标 洛阳商会
          return
       end
       if Index == 4 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 0, 280, 319, 1 )--宝石打造
          return
       end
       if Index == 9 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 1, 349, 246, 1 )--神器打造
          return
       end
       if Index == 6 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 2, 160, 160, 1 )--大理
          return
       end
        if Index == 14 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 580, 196, 217, 1 )--神器进阶
          return
       end
        if Index == 19 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 2, 240, 31, 1 )--修炼进阶
          return
       end
       if Index == 11 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 1, 205, 257, 1 )--苏州主城
          return
       end
       if Index == 16 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 1, 333, 230, 1 )--苏州铁匠
          return
       end
       if Index == 24 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 580, 157, 69, 1 )--龙纹打造
          return
       end
       if Index == 29 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 580, 144, 198, 1 )--天道进阶
          return
       end
        if Index == 34 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 0, 320, 317, 1 )--雕文打造
          return
       end       
	   if Index == 39 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 1, 352, 235, 1 )--穿刺强化
          return
       end
       if Index == 21 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 186, 288, 136, 1 )--楼兰古城
          return
       end

       if Index == 26 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 420, 200, 201, 1 )--束河古镇
          return
       end
       if Index == 44 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 1, 349, 231, 1 )--真元凝聚
          return
       end
       if Index == 49 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 0, 210, 342, 1 )--暗器打造
          return
       end
       if Index == 54 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 1, 352, 270, 1 )--珍兽装备
          return
       end
       if Index == 59 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 0, 343, 273, 1 )--时尚美容
          return
       end
       if Index == 31 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 580, 158, 120, 1 )--凤鸣镇
          return
       end
       if Index == 8 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 421, 95, 36, 1 )--昆仑福地
          return
       end

       if Index == 3 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 432, 90, 86, 1 )--汗血陵
          return
       end

       if Index == 13 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 537, 27, 70, 1 )--圣火宫
          return
       end	   
---------------------------------------------------------------------------------------
       if Index == 2 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 16, 96, 152, 1 )--星宿
          return
       end
       if Index == 7 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 14, 67, 145, 1 )--逍遥
          return
       end
       if Index == 12 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 9, 96, 127, 1 )--少林
          return
       end
       if Index == 17 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 17, 95, 120, 1 )--天山
          return
       end
       if Index == 22 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 13, 96, 120, 1 )--天龙
          return
       end
       if Index == 27 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 15, 89, 139, 1 )--峨眉
          return
       end
       if Index == 32 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 12, 103, 140, 1 )--武当
          return
       end
       if Index == 37 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 11, 98, 167, 1 )--明教
          return
       end
       if Index == 42 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 10, 91, 116, 1 )--丐帮
          return
       end
       if Index == 47 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 435, 29, 135, 1 )--慕容
          return
       end
       if Index == 52 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 495, 129, 71, 1 )--唐门
          return
       end
       if Index == 57 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 197, 87, 151, 1 )--鬼谷
          return
       end
   end

   if Type == 2 then--雁南，雁北，草原，辽西，黄龙府，洱海，苍山，长白山，石林，玉溪，南召，苗疆
   local toscene = {
                   [1] = {18,264,285},[6] = {19,228,274},[11] = {20,230,254},[16] = {21,63,283},
				   [21] = {23,41,271},[26] = {24,273,42},[31] = {25,271,52},[36] = {22,40,269},
				   [41] = {26,233,119},[46] = {27,40,49},[51] = {28,270,45},[56] = {29,68,33},
				   [2] = {30,40,52},[7] = {31,33,273},[12] = {33,270,45},[17] = {34,51,40},[22] = {35,267,269},
				   }
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, toscene[Index][1], toscene[Index][2], toscene[Index][3], 90 )--古墓1   
    return
  end


    if Type == 3 then  --快速练级

       if Index == 1 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 159, 68, 95, 1 )--古墓1
          return
       end
       if Index == 6 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 160, 87, 89, 1 )--古墓2
          return
       end
       if Index == 11 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 161, 13, 25, 1 )--古墓3
          return
       end
       if Index == 16 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 162, 102, 18, 1 )--古墓4
          return
       end
       if Index == 21 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 163, 24, 24, 1 )--古墓5
          return
       end
       if Index == 26 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 164, 65, 108, 1 )--古墓6
          return
       end
       if Index == 31 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 165, 28, 107, 1 )--古墓7
          return
       end
       if Index == 36 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 166, 14, 14, 1 )--古墓8
          return
       end
       if Index == 41 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 167, 20, 18, 1 )--古墓9
          return
       end
       if Index == 2 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 400, 227, 226, 1 )--地宫1
          return
       end
       if Index == 7 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 401, 223, 225, 1 )--地宫2
          return
       end
       if Index == 12 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 402, 231, 218, 1 )--地宫3
          return
       end
       if Index == 17 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 538, 31, 33, 1 )--地宫4
          return
       end

       if Index == 3 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 519, 72, 29, 1 )--火焰谷
          return
       end

       if Index == 8 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 520, 100, 99, 1 )--迷宫
          return
       end

       if Index == 13 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 427, 38, 24, 1 )--塔克
          return
       end

       if Index == 18 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 421, 95, 36, 1 )--昆仑福地
          return
       end

       if Index == 23 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 432, 90, 86, 1 )--汗血陵
          return
       end

       if Index == 28 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 537, 27, 70, 1 )--圣火宫
          return
       end
    end

    if Type == 4 then  --副本活动
        if Index == 59 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 2, 293, 90, 1 )--楼兰古城
          return
       end
        if Index == 5 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 580, 287, 75, 1 )--楼兰古城
          return
       end	   
        if Index == 10 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 580, 287, 75, 1 )--楼兰古城
          return
       end	   
       if Index == 1 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 6, 150, 150, 1 ) --无量刷反
          return
       end
       if Index == 6 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 7, 150, 150, 1 ) --剑阁刷反
          return
       end
       if Index == 11 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 8, 150, 150, 1 ) --敦煌刷反
          return
       end
       if Index == 16 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 3, 150, 150, 1 ) --嵩山刷反
          return
       end
       if Index == 21 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 4, 150, 150, 1 ) --太湖刷反
          return
       end
       if Index == 26 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 5, 150, 150, 1 ) --镜湖刷反
          return
       end

       if Index == 2 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 573, 150, 150, 1 ) --漠南
          return
       end
       if Index == 7 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 574, 150, 150, 1 ) --忘川
          return
       end
       if Index == 12 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 575, 150, 150, 1 ) --天歧
          return
       end
       if Index == 17 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 710, 77, 77, 1 ) --云浮
          return
       end
       if Index == 22 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 708, 150, 150, 1 ) --崖余
          return
       end
       if Index == 27 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 709, 150, 150, 1 ) --苍梧
          return
       end

       if Index == 3 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 191, 150, 150, 1 ) --凤凰
          return
       end
       if Index == 8 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 5, 150, 150, 1 ) --镜湖
          return
       end
	   if Index == 13 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 582, 255, 370, 1 ) --地宫
          return
       end
       if Index == 18 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 158, 137, 135, 1 ) --山顶
          return
       end

       if Index == 4 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 186, 190, 223, 1 ) --小票
          return
       end
       if Index == 9 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 1, 195, 216, 1 ) --四绝
          return
       end
       if Index == 14 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 186, 205, 176, 1 ) --兵圣
          return
       end
       if Index == 19 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 2, 130, 78, 1 ) --杀星
          return
       end
       if Index == 24 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 186, 294, 69, 1 ) --楼兰新三环
          return
       end
       if Index == 29 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 1, 128, 259, 1 ) --苏州老三环
          return
       end
       if Index == 34 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 580, 101, 127, 1 ) --天荒
          return
       end
       if Index == 39 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 4, 63, 76, 1 ) --天荒
          return
       end	   
       if Index == 44 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 186, 161, 78, 1 ) --天荒
          return
		  end
       if Index == 49 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 2, 71, 61, 1 ) --少室山
          return
       end	   
       if Index == 54 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 2, 52, 177, 1 ) --天荒
          return
       end	   
    end


    if Type == 5 then  --野外boss


       if Index == 2 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 7, 57, 256, 1 ) --古墓boss三
          return
       end
       if Index == 7 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 30, 46, 53, 1 ) --古墓boss五
          return
       end
       if Index == 12 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 24, 197, 51, 1 ) --古墓boss7
          return
       end
       if Index == 17 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 25, 153, 191, 1 ) --古墓boss9
          return
       end

       if Index == 27 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 20, 131, 251, 1 ) --企鹅王
          return
       end
       if Index == 32 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 18, 237, 157, 1 ) --木桶伯
          return
       end
       if Index == 37 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 19, 115, 145, 1 ) --工魂
          return
       end
        if Index == 42 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 8, 184, 224, 1 ) --工魂
          return
       end
        if Index == 47 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 26, 255, 234, 1 ) --工魂
          return
       end
        if Index == 52 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 415, 141, 129, 1 ) --工魂
          return
       end
        if Index == 57 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 4, 246, 232, 1 ) --工魂
          return
       end
       if Index == 1 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 32, 77, 141, 1 ) --冰妖
          return
       end
       if Index == 6 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 39, 180, 53, 1 ) --蛤蟆
          return
       end
       if Index == 11 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 25, 67, 249, 1 ) --金刚
          return
       end
       if Index == 16 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 20, 77, 122, 1 ) --小白
          return
       end
       if Index == 26 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 161, 106, 99, 1 ) --小龙
          return
       end
       if Index == 31 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 163, 103, 23, 1 ) --小龙	
          return
       end
       if Index == 36 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 165, 101, 81, 1 ) --小龙	
          return
       end
       if Index == 41 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 167, 71, 70, 1 ) --小龙	
          return
       end
       if Index == 51 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 188, 82, 40, 1 ) --小龙	
          return
       end
       if Index == 56 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 170, 217, 179, 1 ) --小龙	
          return
       end
       if Index == 46 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 402, 129, 89, 1 ) --小龙	
          return
       end

       if Index == 21 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 158, 164, 47, 1 ) --龙龟
          return
       end
       if Index == 22 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 517, 58, 71, 1 ) --地宫
          return
       end
       if Index == 3 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 170, 65, 153, 1 ) --双影
          return
       end

       if Index == 8 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 31, 233, 190, 1 ) --玄海
          return
       end
       if Index == 13 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 28, 253, 231, 1 ) --水月
          return
       end
        if Index == 23 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 27, 253, 231, 1 ) --水月
          return
       end
        if Index == 28 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 3, 237, 225, 1 ) --水月
          return
       end
         if Index == 33 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 5, 65, 105, 1 ) --水月
          return
       end
          if Index == 43 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 159, 67, 83, 1 ) --水月
          return
       end
         if Index == 53 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 420, 168, 257, 1 ) --水月
          return
       end
         if Index == 58 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 175, 123, 159, 1 ) --水月
          return
       end
           if Index == 48 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 188, 82, 40, 1 ) --水月
          return
       end
          if Index == 38 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 175, 215, 36, 1 ) --水月
          return
       end
       if Index == 18 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 29, 253, 245, 1 ) --水月
          return
       end
       if Index == 4 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 158, 138, 123, 1 ) --寒冰
          return
       end
       if Index == 9 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 6, 169, 149, 1 ) --火
          return
       end
       if Index == 14 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 8, 110, 106, 1 ) --灵
          return
       end
       if Index == 19 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 159, 78, 58, 1 ) --凤凰
          return
       end
       if Index == 24 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 188, 150, 202, 1 ) --凤凰
          return
       end
       if Index == 29 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 420, 167, 151, 1 ) --凤凰
          return
       end
       if Index == 34 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 175, 126, 177, 1 ) --凤凰
          return
       end
       if Index == 39 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 150, 127, 126, 1 ) --凤凰
          return
       end
       if Index == 39 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 150, 127, 126, 1 ) --凤凰
          return
       end
       if Index == 44 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 177, 220, 117, 1 ) --凤凰
          return
       end
       if Index == 49 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 423, 78, 44, 1 ) --凤凰
          return
       end
       if Index == 5 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 5, 78, 44, 1 ) --凤凰
          return
       end
       if Index == 10 then
          CallScriptFunction( (400900), "TransferFunc", sceneId, selfId, 424, 180, 79, 1 ) --凤凰
          return
       end

     end

end



