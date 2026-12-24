-- file: <unknown>
-- dialect: lua5.1
-- encoding: Shift_JIS
-- decompiled by unluac-rs

-- line 1-187
-- proto#1 params=0 locals=65 upvalues=0 vararg=false
function intermission_OnStart()
    LAYER_BG = 0
    LAYER_CIRCLE = 1
    LAYER_WINDOW = 2
    LAYER_BAR_BLUE = 3
    LAYER_BAR = 4
    LAYER_TITLEBAR = 5
    LAYER_RIGHTSET = 6
    LAYER_TEXT = 7
    LAYER_TITLETEXT = 8
    LAYER_FEED = 9
    LAYER_CHECKTEXT = 10
    for r1_0 = 1, 120 do
        if type(save.ApplicationLV[r1_0]) == "number" and save.ApplicationLV[r1_0] > 3 then
            save.ApplicationLV[r1_0] = 3
        end
    end
    Demoplay = 0
    Scene = 1
    TitleChois = 1
    TitleChoisFormer = 1
    ChoisTime = 0
    AfterChois = 0
    ChoisDeep1 = 1
    ChoisDeep1Former = 1
    ChoisDeep2 = 1
    ChoisDeep2Former = 1
    ChoisDeep3 = 1
    ChoisDeep3Former = 1
    NOSAVE = 0
    local r1_1 = save.Clearstage
    if r1_1 > 17 and save.Cleargame < 2 then
        NOSAVE = 0
    end
    ChoisStage = 1
    TopStage = 0
    if save.Clearstage <= 9 then
        TopStage = 1
    elseif save.Clearstage <= 16 and save.Cleargame == 0 then
        TopStage = 10
    elseif save.Clearstage <= 17 and save.Cleargame == 1 then
        TopStage = 1
    else
        local r1_2 = save.Clearstage
        if r1_2 >= 18 and save.Cleargame == 1 then
            TopStage = 18
        elseif save.Cleargame == 2 then
            TopStage = 1
        end
    end
    StartStage = 1
    NumStage = 0
    OrderStage = {}
    StageScroll = 0
    StageMoveAll = 0
    Stage9Check = 0
    Stage9YesNo = 0
    Stage9message = 0
    MoveBlue = 0
    MoveBlueDeep1 = 0
    MoveBlueDeep2 = 0
    MoveBlueDeep3 = 0
    MoveAllDeep2 = 0
    MoveAllDeep2Num = 0
    BcommandNum = 0
    ScommandNum = 0
    RightAppliNum = {}
    MoveMemo1 = 0
    MoveMemo2 = 360
    MoveMemo3 = 360
    MoveMemo4 = 360
    MoveMemo5 = 360
    MoveMemo6 = 360
    timer = 0
    applitype = { 1, 40, 41, 80, 81, 120, 121, 160, 161, 200, 161, 200 }
    replayfile_A = {}
    replayfile_F = {}
    replaysys = serialize(save)
    saveFile("replay/replaysys", replaysys)
    replaynew = 0
    YESNO = 0
    Feedtime = 0
    A.Bg_Intermission = createActor(G.Bg_Intermission, 320, 240, LAYER_BG)
    A.Circle = createActor(G.Ef_Ring_Circuit.base, -100, 120, 0, 0, LAYER_CIRCLE)
    addMover(A.Circle, -1, 1, MOVER_SETCOLOR, 0, 200, 255)
    A.Bar_Blue_M = createActor(G.In_Bar.Blue_M, 320, 120, LAYER_BAR_BLUE)
    A.Bar_1Left = createActor(G.In_Bar.L_Left[1], 205, 130, LAYER_TITLEBAR)
    A.Bar_1Center = createActor(G.In_Bar.L_Center[1], 235, 130, LAYER_TITLEBAR)
    A.Bar_1Right = createActor(G.In_Bar.L_Right[1], 265, 130, LAYER_TITLEBAR)
    addMover(A.Bar_1Left, -1, 1, MOVER_SETZOOM, 22, 1)
    addMover(A.Bar_1Right, -1, 1, MOVER_SETZOOM, 50, 1)
    A.Stageselect = createActor(G.In_Text.Set[5], 110, 125, LAYER_TITLETEXT)
    A.Bar_2Left = createActor(G.In_Bar.L_Left_Gray, 220, 175, LAYER_TITLEBAR)
    A.Bar_2Center = createActor(G.In_Bar.L_Center_Gray, 250, 175, LAYER_TITLEBAR)
    A.Bar_2Right = createActor(G.In_Bar.L_Right_Gray, 280, 175, LAYER_TITLEBAR)
    addMover(A.Bar_2Left, -1, 1, MOVER_SETZOOM, 25, 1)
    addMover(A.Bar_2Right, -1, 1, MOVER_SETZOOM, 50, 1)
    A.Setting = createActor(G.In_Text.Set[6], 165, 170, LAYER_TITLETEXT)
    A.Bar_3Left = createActor(G.In_Bar.L_Left_Gray, 235, 220, LAYER_TITLEBAR)
    A.Bar_3Center = createActor(G.In_Bar.L_Center_Gray, 265, 220, LAYER_TITLEBAR)
    A.Bar_3Right = createActor(G.In_Bar.L_Right_Gray, 295, 220, LAYER_TITLEBAR)
    addMover(A.Bar_3Left, -1, 1, MOVER_SETZOOM, 28, 1)
    addMover(A.Bar_3Right, -1, 1, MOVER_SETZOOM, 50, 1)
    A.Save = createActor(G.In_Text.Set[7], 225, 215, LAYER_TITLETEXT)
    if NOSAVE == 1 then
        addMover(A.Save, -1, 1, MOVER_SETCOLOR, 255, 0, 0)
    end
    A.Bar_4Left = createActor(G.In_Bar.L_Left_Gray, 250, 265, LAYER_TITLEBAR)
    A.Bar_4Center = createActor(G.In_Bar.L_Center_Gray, 280, 265, LAYER_TITLEBAR)
    A.Bar_4Right = createActor(G.In_Bar.L_Right_Gray, 310, 265, LAYER_TITLEBAR)
    addMover(A.Bar_4Left, -1, 1, MOVER_SETZOOM, 31, 1)
    addMover(A.Bar_4Right, -1, 1, MOVER_SETZOOM, 50, 1)
    A.Load = createActor(G.In_Text.Set[8], 250, 260, LAYER_TITLETEXT)
    A.Bar_5Left = createActor(G.In_Bar.L_Left_Gray, 265, 310, LAYER_TITLEBAR)
    A.Bar_5Center = createActor(G.In_Bar.L_Center_Gray, 295, 310, LAYER_TITLEBAR)
    A.Bar_5Right = createActor(G.In_Bar.L_Right_Gray, 325, 310, LAYER_TITLEBAR)
    addMover(A.Bar_5Left, -1, 1, MOVER_SETZOOM, 34, 1)
    addMover(A.Bar_5Right, -1, 1, MOVER_SETZOOM, 50, 1)
    A.Replay = createActor(G.In_Command.Replay[1], 235, 305, LAYER_TITLETEXT)
    A.Bar_6Left = createActor(G.In_Bar.L_Left_Gray, 280, 355, LAYER_TITLEBAR)
    A.Bar_6Center = createActor(G.In_Bar.L_Center_Gray, 310, 355, LAYER_TITLEBAR)
    A.Bar_6Right = createActor(G.In_Bar.L_Right_Gray, 340, 355, LAYER_TITLEBAR)
    addMover(A.Bar_6Left, -1, 1, MOVER_SETZOOM, 37, 1)
    addMover(A.Bar_6Right, -1, 1, MOVER_SETZOOM, 50, 1)
    A.Title = createActor(G.In_Text.Set[9], 260, 350, LAYER_TITLETEXT)
    A.Stage_Memo = createActor(G.In_Text.Set[33], 400, 120, LAYER_TITLETEXT)
    A.Set_Memo = createActor(G.In_Text.Set[34], 825, 165, LAYER_TITLETEXT)
    A.Save_Memo = createActor(G.In_Text.Set[35], 790, 210, LAYER_TITLETEXT)
    if NOSAVE == 1 then
        addMover(A.Save_Memo, -1, 1, MOVER_SETCOLOR, 255, 0, 0)
    end
    A.Load_Memo = createActor(G.In_Text.Set[36], 805, 255, LAYER_TITLETEXT)
    A.Replay_Memo = createActor(G.In_Command.Replay[2], 820, 300, LAYER_TITLETEXT)
    A.Title_Memo = createActor(G.In_Text.Set[37], 835, 345, LAYER_TITLETEXT)
    G.Apmessage = createBlankGraphic(430, 150)
    playMusicLoop("bgm/test-03頭のみ.ogg", "bgm/test-03ループ.ogg")
    loadsavesys = loadFile("save/savesys")
    savesys = deserialize(loadsavesys)
    debag = 0
end

-- line 189-6540
-- proto#2 params=0 locals=5151 upvalues=0 vararg=false
function intermission_OnStep()
    local r2_0 = _dp
    local r2_1 = tostring(timer)
    r2_0(r2_1 .. "\n")
    keyset()
    save.TotalTime = save.TotalTime + 1
    addMover(A.Circle, -1, 1, MOVER_TURN, 0.1)
    if AfterChois == 0 and (BUTTON_RIGHTtime == 1 or BUTTON_DOWNtime == 1) then
        playSound(S.Titleselect)
        if TitleChois == 6 then
            TitleChois = 1
            MoveBlue = MoveBlue - 225
        else
            TitleChois = TitleChois + 1
            MoveBlue = MoveBlue + 45
        end
    end
    if AfterChois == 0 and (BUTTON_LEFTtime == 1 or BUTTON_UPtime == 1) then
        playSound(S.Titleselect)
        if TitleChois == 1 then
            TitleChois = 6
            MoveBlue = MoveBlue + 225
        else
            TitleChois = TitleChois - 1
            MoveBlue = MoveBlue - 45
        end
    end
    if TitleChois ~= TitleChoisFormer then
        if TitleChoisFormer == 1 then
            local r2_2 = MOVER_SETFACE
            addMover(A.Bar_1Left, -1, 1, r2_2, G.In_Bar.L_Left_Gray)
            local r2_3 = MOVER_SETFACE
            addMover(A.Bar_1Center, -1, 1, r2_3, G.In_Bar.L_Center_Gray)
            local r2_4 = MOVER_SETFACE
            addMover(A.Bar_1Right, -1, 1, r2_4, G.In_Bar.L_Right_Gray)
        elseif TitleChoisFormer == 2 then
            local r2_5 = MOVER_SETFACE
            addMover(A.Bar_2Left, -1, 1, r2_5, G.In_Bar.L_Left_Gray)
            local r2_6 = MOVER_SETFACE
            addMover(A.Bar_2Center, -1, 1, r2_6, G.In_Bar.L_Center_Gray)
            local r2_7 = MOVER_SETFACE
            addMover(A.Bar_2Right, -1, 1, r2_7, G.In_Bar.L_Right_Gray)
        elseif TitleChoisFormer == 3 then
            local r2_8 = MOVER_SETFACE
            addMover(A.Bar_3Left, -1, 1, r2_8, G.In_Bar.L_Left_Gray)
            local r2_9 = MOVER_SETFACE
            addMover(A.Bar_3Center, -1, 1, r2_9, G.In_Bar.L_Center_Gray)
            local r2_10 = MOVER_SETFACE
            addMover(A.Bar_3Right, -1, 1, r2_10, G.In_Bar.L_Right_Gray)
        elseif TitleChoisFormer == 4 then
            local r2_11 = MOVER_SETFACE
            addMover(A.Bar_4Left, -1, 1, r2_11, G.In_Bar.L_Left_Gray)
            local r2_12 = MOVER_SETFACE
            addMover(A.Bar_4Center, -1, 1, r2_12, G.In_Bar.L_Center_Gray)
            local r2_13 = MOVER_SETFACE
            addMover(A.Bar_4Right, -1, 1, r2_13, G.In_Bar.L_Right_Gray)
        elseif TitleChoisFormer == 5 then
            local r2_14 = MOVER_SETFACE
            addMover(A.Bar_5Left, -1, 1, r2_14, G.In_Bar.L_Left_Gray)
            local r2_15 = MOVER_SETFACE
            addMover(A.Bar_5Center, -1, 1, r2_15, G.In_Bar.L_Center_Gray)
            local r2_16 = MOVER_SETFACE
            addMover(A.Bar_5Right, -1, 1, r2_16, G.In_Bar.L_Right_Gray)
        elseif TitleChoisFormer == 6 then
            local r2_17 = MOVER_SETFACE
            addMover(A.Bar_6Left, -1, 1, r2_17, G.In_Bar.L_Left_Gray)
            local r2_18 = MOVER_SETFACE
            addMover(A.Bar_6Center, -1, 1, r2_18, G.In_Bar.L_Center_Gray)
            local r2_19 = MOVER_SETFACE
            addMover(A.Bar_6Right, -1, 1, r2_19, G.In_Bar.L_Right_Gray)
        end
        if TitleChois == 1 then
            local r2_20 = MOVER_SETFACE
            addMover(A.Bar_1Left, -1, 1, r2_20, G.In_Bar.L_Left[1])
            local r2_21 = MOVER_SETFACE
            addMover(A.Bar_1Center, -1, 1, r2_21, G.In_Bar.L_Center[1])
            local r2_22 = MOVER_SETFACE
            addMover(A.Bar_1Right, -1, 1, r2_22, G.In_Bar.L_Right[1])
        elseif TitleChois == 2 then
            local r2_23 = MOVER_SETFACE
            addMover(A.Bar_2Left, -1, 1, r2_23, G.In_Bar.L_Left[1])
            local r2_24 = MOVER_SETFACE
            addMover(A.Bar_2Center, -1, 1, r2_24, G.In_Bar.L_Center[1])
            local r2_25 = MOVER_SETFACE
            addMover(A.Bar_2Right, -1, 1, r2_25, G.In_Bar.L_Right[1])
        elseif TitleChois == 3 then
            local r2_26 = MOVER_SETFACE
            addMover(A.Bar_3Left, -1, 1, r2_26, G.In_Bar.L_Left[1])
            local r2_27 = MOVER_SETFACE
            addMover(A.Bar_3Center, -1, 1, r2_27, G.In_Bar.L_Center[1])
            local r2_28 = MOVER_SETFACE
            addMover(A.Bar_3Right, -1, 1, r2_28, G.In_Bar.L_Right[1])
        elseif TitleChois == 4 then
            local r2_29 = MOVER_SETFACE
            addMover(A.Bar_4Left, -1, 1, r2_29, G.In_Bar.L_Left[1])
            local r2_30 = MOVER_SETFACE
            addMover(A.Bar_4Center, -1, 1, r2_30, G.In_Bar.L_Center[1])
            local r2_31 = MOVER_SETFACE
            addMover(A.Bar_4Right, -1, 1, r2_31, G.In_Bar.L_Right[1])
        elseif TitleChois == 5 then
            local r2_32 = MOVER_SETFACE
            addMover(A.Bar_5Left, -1, 1, r2_32, G.In_Bar.L_Left[1])
            local r2_33 = MOVER_SETFACE
            addMover(A.Bar_5Center, -1, 1, r2_33, G.In_Bar.L_Center[1])
            local r2_34 = MOVER_SETFACE
            addMover(A.Bar_5Right, -1, 1, r2_34, G.In_Bar.L_Right[1])
        elseif TitleChois == 6 then
            local r2_35 = MOVER_SETFACE
            addMover(A.Bar_6Left, -1, 1, r2_35, G.In_Bar.L_Left[1])
            local r2_36 = MOVER_SETFACE
            addMover(A.Bar_6Center, -1, 1, r2_36, G.In_Bar.L_Center[1])
            local r2_37 = MOVER_SETFACE
            addMover(A.Bar_6Right, -1, 1, r2_37, G.In_Bar.L_Right[1])
        end
        TitleChoisFormer = TitleChois
    end
    local r2_38 = MoveBlue
    if r2_38 > 0 then
        y = getY(A.Bar_Blue_M)
        addMover(A.Bar_Blue_M, -1, 1, MOVER_SETPOSITION, 320, y + 5)
        MoveBlue = MoveBlue - 5
    end
    if MoveBlue < 0 then
        y = getY(A.Bar_Blue_M)
        addMover(A.Bar_Blue_M, -1, 1, MOVER_SETPOSITION, 320, y - 5)
        MoveBlue = MoveBlue + 5
    end
    if TitleChois == 1 then
        local r2_39 = MoveMemo1
        if r2_39 > 0 then
            x1 = getX(A.Stage_Memo)
            addMover(A.Stage_Memo, -1, 1, MOVER_SETPOSITION, x1 - 30, 120)
            MoveMemo1 = MoveMemo1 - 30
        end
        if MoveMemo2 < 360 then
            x2 = getX(A.Set_Memo)
            addMover(A.Set_Memo, -1, 1, MOVER_SETPOSITION, x2 + 30, 165)
            MoveMemo2 = MoveMemo2 + 30
        end
        if MoveMemo3 < 360 then
            x3 = getX(A.Save_Memo)
            addMover(A.Save_Memo, -1, 1, MOVER_SETPOSITION, x3 + 30, 210)
            MoveMemo3 = MoveMemo3 + 30
        end
        if MoveMemo4 < 360 then
            x4 = getX(A.Load_Memo)
            addMover(A.Load_Memo, -1, 1, MOVER_SETPOSITION, x4 + 30, 255)
            MoveMemo4 = MoveMemo4 + 30
        end
        if MoveMemo5 < 360 then
            x5 = getX(A.Replay_Memo)
            addMover(A.Replay_Memo, -1, 1, MOVER_SETPOSITION, x5 + 30, 300)
            MoveMemo5 = MoveMemo5 + 30
        end
        if MoveMemo6 < 360 then
            x6 = getX(A.Title_Memo)
            addMover(A.Title_Memo, -1, 1, MOVER_SETPOSITION, x6 + 30, 345)
            MoveMemo6 = MoveMemo6 + 30
        end
    end
    if TitleChois == 2 then
        if MoveMemo1 < 360 then
            x1 = getX(A.Stage_Memo)
            addMover(A.Stage_Memo, -1, 1, MOVER_SETPOSITION, x1 + 30, 120)
            MoveMemo1 = MoveMemo1 + 30
        end
        local r2_40 = MoveMemo2
        if r2_40 > 0 then
            x2 = getX(A.Set_Memo)
            addMover(A.Set_Memo, -1, 1, MOVER_SETPOSITION, x2 - 30, 165)
            MoveMemo2 = MoveMemo2 - 30
        end
        if MoveMemo3 < 360 then
            x3 = getX(A.Save_Memo)
            addMover(A.Save_Memo, -1, 1, MOVER_SETPOSITION, x3 + 30, 210)
            MoveMemo3 = MoveMemo3 + 30
        end
        if MoveMemo4 < 360 then
            x4 = getX(A.Load_Memo)
            addMover(A.Load_Memo, -1, 1, MOVER_SETPOSITION, x4 + 30, 255)
            MoveMemo4 = MoveMemo4 + 30
        end
        if MoveMemo5 < 360 then
            x5 = getX(A.Replay_Memo)
            addMover(A.Replay_Memo, -1, 1, MOVER_SETPOSITION, x5 + 30, 300)
            MoveMemo5 = MoveMemo5 + 30
        end
        if MoveMemo6 < 360 then
            x6 = getX(A.Title_Memo)
            addMover(A.Title_Memo, -1, 1, MOVER_SETPOSITION, x6 + 30, 345)
            MoveMemo6 = MoveMemo6 + 30
        end
    end
    if TitleChois == 3 then
        if MoveMemo1 < 360 then
            x1 = getX(A.Stage_Memo)
            addMover(A.Stage_Memo, -1, 1, MOVER_SETPOSITION, x1 + 30, 120)
            MoveMemo1 = MoveMemo1 + 30
        end
        if MoveMemo2 < 360 then
            x2 = getX(A.Set_Memo)
            addMover(A.Set_Memo, -1, 1, MOVER_SETPOSITION, x2 + 30, 165)
            MoveMemo2 = MoveMemo2 + 30
        end
        local r2_41 = MoveMemo3
        if r2_41 > 0 then
            x3 = getX(A.Save_Memo)
            addMover(A.Save_Memo, -1, 1, MOVER_SETPOSITION, x3 - 30, 210)
            MoveMemo3 = MoveMemo3 - 30
        end
        if MoveMemo4 < 360 then
            x4 = getX(A.Load_Memo)
            addMover(A.Load_Memo, -1, 1, MOVER_SETPOSITION, x4 + 30, 255)
            MoveMemo4 = MoveMemo4 + 30
        end
        if MoveMemo5 < 360 then
            x5 = getX(A.Replay_Memo)
            addMover(A.Replay_Memo, -1, 1, MOVER_SETPOSITION, x5 + 30, 300)
            MoveMemo5 = MoveMemo5 + 30
        end
        if MoveMemo6 < 360 then
            x6 = getX(A.Title_Memo)
            addMover(A.Title_Memo, -1, 1, MOVER_SETPOSITION, x6 + 30, 345)
            MoveMemo6 = MoveMemo6 + 30
        end
    end
    if TitleChois == 4 then
        if MoveMemo1 < 360 then
            x1 = getX(A.Stage_Memo)
            addMover(A.Stage_Memo, -1, 1, MOVER_SETPOSITION, x1 + 30, 120)
            MoveMemo1 = MoveMemo1 + 30
        end
        if MoveMemo2 < 360 then
            x2 = getX(A.Set_Memo)
            addMover(A.Set_Memo, -1, 1, MOVER_SETPOSITION, x2 + 30, 165)
            MoveMemo2 = MoveMemo2 + 30
        end
        if MoveMemo3 < 360 then
            x3 = getX(A.Save_Memo)
            addMover(A.Save_Memo, -1, 1, MOVER_SETPOSITION, x3 + 30, 210)
            MoveMemo3 = MoveMemo3 + 30
        end
        local r2_42 = MoveMemo4
        if r2_42 > 0 then
            x4 = getX(A.Load_Memo)
            addMover(A.Load_Memo, -1, 1, MOVER_SETPOSITION, x4 - 30, 255)
            MoveMemo4 = MoveMemo4 - 30
        end
        if MoveMemo5 < 360 then
            x5 = getX(A.Replay_Memo)
            addMover(A.Replay_Memo, -1, 1, MOVER_SETPOSITION, x5 + 30, 300)
            MoveMemo5 = MoveMemo5 + 30
        end
        if MoveMemo6 < 360 then
            x6 = getX(A.Title_Memo)
            addMover(A.Title_Memo, -1, 1, MOVER_SETPOSITION, x6 + 30, 345)
            MoveMemo6 = MoveMemo6 + 30
        end
    end
    if TitleChois == 5 then
        if MoveMemo1 < 360 then
            x1 = getX(A.Stage_Memo)
            addMover(A.Stage_Memo, -1, 1, MOVER_SETPOSITION, x1 + 30, 120)
            MoveMemo1 = MoveMemo1 + 30
        end
        if MoveMemo2 < 360 then
            x2 = getX(A.Set_Memo)
            addMover(A.Set_Memo, -1, 1, MOVER_SETPOSITION, x2 + 30, 165)
            MoveMemo2 = MoveMemo2 + 30
        end
        if MoveMemo3 < 360 then
            x3 = getX(A.Save_Memo)
            addMover(A.Save_Memo, -1, 1, MOVER_SETPOSITION, x3 + 30, 210)
            MoveMemo3 = MoveMemo3 + 30
        end
        if MoveMemo4 < 360 then
            x4 = getX(A.Load_Memo)
            addMover(A.Load_Memo, -1, 1, MOVER_SETPOSITION, x4 + 30, 255)
            MoveMemo4 = MoveMemo4 + 30
        end
        local r2_43 = MoveMemo5
        if r2_43 > 0 then
            x5 = getX(A.Replay_Memo)
            addMover(A.Replay_Memo, -1, 1, MOVER_SETPOSITION, x5 - 30, 300)
            MoveMemo5 = MoveMemo5 - 30
        end
        if MoveMemo6 < 360 then
            x6 = getX(A.Title_Memo)
            addMover(A.Title_Memo, -1, 1, MOVER_SETPOSITION, x6 + 30, 345)
            MoveMemo6 = MoveMemo6 + 30
        end
    end
    if TitleChois == 6 then
        if MoveMemo1 < 360 then
            x1 = getX(A.Stage_Memo)
            addMover(A.Stage_Memo, -1, 1, MOVER_SETPOSITION, x1 + 30, 120)
            MoveMemo1 = MoveMemo1 + 30
        end
        if MoveMemo2 < 360 then
            x2 = getX(A.Set_Memo)
            addMover(A.Set_Memo, -1, 1, MOVER_SETPOSITION, x2 + 30, 165)
            MoveMemo2 = MoveMemo2 + 30
        end
        if MoveMemo3 < 360 then
            x3 = getX(A.Save_Memo)
            addMover(A.Save_Memo, -1, 1, MOVER_SETPOSITION, x3 + 30, 210)
            MoveMemo3 = MoveMemo3 + 30
        end
        if MoveMemo4 < 360 then
            x4 = getX(A.Load_Memo)
            addMover(A.Load_Memo, -1, 1, MOVER_SETPOSITION, x4 + 30, 255)
            MoveMemo4 = MoveMemo4 + 30
        end
        if MoveMemo5 < 360 then
            x5 = getX(A.Replay_Memo)
            addMover(A.Replay_Memo, -1, 1, MOVER_SETPOSITION, x5 + 30, 300)
            MoveMemo5 = MoveMemo5 + 30
        end
        local r2_44 = MoveMemo6
        if r2_44 > 0 then
            x6 = getX(A.Title_Memo)
            addMover(A.Title_Memo, -1, 1, MOVER_SETPOSITION, x6 - 30, 345)
            MoveMemo6 = MoveMemo6 - 30
        end
    end
    if BUTTON_TRIGAtime == 1 and AfterChois == 0 then
        if NOSAVE == 1 and TitleChois == 3 then
            playSound(S.Beep)
        else
            playSound(S.Diside)
            AfterChois = 1
            BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
            addMover(A.Stage_Memo, -1, 1, MOVER_SETPOSITION, 760, 120)
            addMover(A.Set_Memo, -1, 1, MOVER_SETPOSITION, 825, 165)
            addMover(A.Save_Memo, -1, 1, MOVER_SETPOSITION, 790, 210)
            addMover(A.Load_Memo, -1, 1, MOVER_SETPOSITION, 805, 255)
            addMover(A.Replay_Memo, -1, 1, MOVER_SETPOSITION, 820, 300)
            addMover(A.Title_Memo, -1, 1, MOVER_SETPOSITION, 835, 345)
            MoveMemo1 = 360
            MoveMemo2 = 360
            MoveMemo3 = 360
            MoveMemo4 = 360
            MoveMemo5 = 360
            MoveMemo6 = 360
            if TitleChois == 1 then
                addMover(A.Stage_Memo, -1, 1, MOVER_SETPOSITION, 400, 120)
                MoveMemo1 = 0
            elseif TitleChois == 2 then
                addMover(A.Set_Memo, -1, 1, MOVER_SETPOSITION, 465, 165)
                MoveMemo2 = 0
            elseif TitleChois == 3 then
                addMover(A.Save_Memo, -1, 1, MOVER_SETPOSITION, 430, 210)
                MoveMemo3 = 0
            elseif TitleChois == 4 then
                addMover(A.Load_Memo, -1, 1, MOVER_SETPOSITION, 445, 255)
                MoveMemo4 = 0
            elseif TitleChois == 5 then
                addMover(A.Replay_Memo, -1, 1, MOVER_SETPOSITION, 460, 300)
                MoveMemo5 = 0
            elseif TitleChois == 6 then
                addMover(A.Title_Memo, -1, 1, MOVER_SETPOSITION, 475, 345)
                MoveMemo6 = 0
            end
        end
    end
    if AfterChois == 1 and ChoisTime < 25 then
        ChoisTime = ChoisTime + 1
        if TitleChois == 1 then
            y = getY(A.Bar_Blue_M)
            Lx = getX(A.Bar_1Left)
            Ly = getY(A.Bar_1Left)
            Cx = getX(A.Bar_1Center)
            Cy = getY(A.Bar_1Center)
            Rx = getX(A.Bar_1Right)
            Ry = getY(A.Bar_1Right)
            Sx = getX(A.Stageselect)
            Sy = getY(A.Stageselect)
            Mx = getX(A.Stage_Memo)
            My = getY(A.Stage_Memo)
            addMover(A.Bar_Blue_M, -1, 1, MOVER_SETPOSITION, 320, y - 4)
            addMover(A.Bar_1Left, -1, 1, MOVER_SETPOSITION, Lx, Ly - 4)
            addMover(A.Bar_1Center, -1, 1, MOVER_SETPOSITION, Cx, Cy - 4)
            addMover(A.Bar_1Right, -1, 1, MOVER_SETPOSITION, Rx, Ry - 4)
            addMover(A.Stageselect, -1, 1, MOVER_SETPOSITION, Sx, Sy - 4)
            addMover(A.Stage_Memo, -1, 1, MOVER_SETPOSITION, Mx, My - 4)
            addMover(A.Bar_2Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_2Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_2Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Setting, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_3Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_3Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_3Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Save, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_4Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_4Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_4Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Load, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_5Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_5Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_5Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Replay, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_6Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_6Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_6Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Title, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        end
        if TitleChois == 2 then
            y = getY(A.Bar_Blue_M)
            Lx = getX(A.Bar_2Left)
            Ly = getY(A.Bar_2Left)
            Cx = getX(A.Bar_2Center)
            Cy = getY(A.Bar_2Center)
            Rx = getX(A.Bar_2Right)
            Ry = getY(A.Bar_2Right)
            Sx = getX(A.Setting)
            Sy = getY(A.Setting)
            Mx = getX(A.Set_Memo)
            My = getY(A.Set_Memo)
            addMover(A.Bar_Blue_M, -1, 1, MOVER_SETPOSITION, 320, y - 5.8)
            addMover(A.Bar_2Left, -1, 1, MOVER_SETPOSITION, Lx, Ly - 5.8)
            addMover(A.Bar_2Center, -1, 1, MOVER_SETPOSITION, Cx, Cy - 5.8)
            addMover(A.Bar_2Right, -1, 1, MOVER_SETPOSITION, Rx, Ry - 5.8)
            addMover(A.Setting, -1, 1, MOVER_SETPOSITION, Sx, Sy - 5.8)
            addMover(A.Set_Memo, -1, 1, MOVER_SETPOSITION, Mx, My - 5.8)
            addMover(A.Bar_1Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_1Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_1Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Stageselect, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_3Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_3Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_3Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Save, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_4Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_4Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_4Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Load, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_5Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_5Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_5Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Replay, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_6Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_6Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_6Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Title, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        end
        if TitleChois == 3 and NOSAVE ~= 1 then
            y = getY(A.Bar_Blue_M)
            Lx = getX(A.Bar_3Left)
            Ly = getY(A.Bar_3Left)
            Cx = getX(A.Bar_3Center)
            Cy = getY(A.Bar_3Center)
            Rx = getX(A.Bar_3Right)
            Ry = getY(A.Bar_3Right)
            Sx = getX(A.Save)
            Sy = getY(A.Save)
            Mx = getX(A.Save_Memo)
            My = getY(A.Save_Memo)
            addMover(A.Bar_Blue_M, -1, 1, MOVER_SETPOSITION, 320, y - 7.6)
            addMover(A.Bar_3Left, -1, 1, MOVER_SETPOSITION, Lx, Ly - 7.6)
            addMover(A.Bar_3Center, -1, 1, MOVER_SETPOSITION, Cx, Cy - 7.6)
            addMover(A.Bar_3Right, -1, 1, MOVER_SETPOSITION, Rx, Ry - 7.6)
            addMover(A.Save, -1, 1, MOVER_SETPOSITION, Sx, Sy - 7.6)
            addMover(A.Save_Memo, -1, 1, MOVER_SETPOSITION, Mx, My - 7.6)
            addMover(A.Bar_1Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_1Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_1Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Stageselect, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_2Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_2Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_2Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Setting, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_4Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_4Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_4Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Load, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_5Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_5Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_5Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Replay, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_6Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_6Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_6Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Title, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        end
        if TitleChois == 4 then
            y = getY(A.Bar_Blue_M)
            Lx = getX(A.Bar_4Left)
            Ly = getY(A.Bar_4Left)
            Cx = getX(A.Bar_4Center)
            Cy = getY(A.Bar_4Center)
            Rx = getX(A.Bar_4Right)
            Ry = getY(A.Bar_4Right)
            Sx = getX(A.Load)
            Sy = getY(A.Load)
            Mx = getX(A.Load_Memo)
            My = getY(A.Load_Memo)
            addMover(A.Bar_Blue_M, -1, 1, MOVER_SETPOSITION, 320, y - 9.4)
            addMover(A.Bar_4Left, -1, 1, MOVER_SETPOSITION, Lx, Ly - 9.4)
            addMover(A.Bar_4Center, -1, 1, MOVER_SETPOSITION, Cx, Cy - 9.4)
            addMover(A.Bar_4Right, -1, 1, MOVER_SETPOSITION, Rx, Ry - 9.4)
            addMover(A.Load, -1, 1, MOVER_SETPOSITION, Sx, Sy - 9.4)
            addMover(A.Load_Memo, -1, 1, MOVER_SETPOSITION, Mx, My - 9.4)
            addMover(A.Bar_1Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_1Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_1Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Stageselect, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_2Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_2Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_2Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Setting, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_3Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_3Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_3Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Save, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_5Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_5Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_5Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Replay, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_6Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_6Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_6Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Title, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        end
        if TitleChois == 5 then
            y = getY(A.Bar_Blue_M)
            Lx = getX(A.Bar_5Left)
            Ly = getY(A.Bar_5Left)
            Cx = getX(A.Bar_5Center)
            Cy = getY(A.Bar_5Center)
            Rx = getX(A.Bar_5Right)
            Ry = getY(A.Bar_5Right)
            Sx = getX(A.Replay)
            Sy = getY(A.Replay)
            Mx = getX(A.Replay_Memo)
            My = getY(A.Replay_Memo)
            addMover(A.Bar_Blue_M, -1, 1, MOVER_SETPOSITION, 320, y - 11.2)
            addMover(A.Bar_5Left, -1, 1, MOVER_SETPOSITION, Lx, Ly - 11.2)
            addMover(A.Bar_5Center, -1, 1, MOVER_SETPOSITION, Cx, Cy - 11.2)
            addMover(A.Bar_5Right, -1, 1, MOVER_SETPOSITION, Rx, Ry - 11.2)
            addMover(A.Replay, -1, 1, MOVER_SETPOSITION, Sx, Sy - 11.2)
            addMover(A.Replay_Memo, -1, 1, MOVER_SETPOSITION, Mx, My - 11.2)
            addMover(A.Bar_1Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_1Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_1Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Stageselect, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_2Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_2Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_2Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Setting, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_3Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_3Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_3Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Save, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_4Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_4Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_4Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Load, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_6Left, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_6Center, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Bar_6Right, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
            addMover(A.Title, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        end
        if TitleChois == 6 then
            A.YESNOWindow = createActor(G.In_Window.Set[6], 320, 240, LAYER_CHECKTEXT)
            AfterChois = 2
        end
    end
    if AfterChois == 1 and ChoisTime >= 25 then
        ChoisTime = 0
        AfterChois = 2
    end
    if TitleChois == 1 and AfterChois == 2 then
        A.BackStageselect = createActor(G.Bg_Stageselect, 320, 240, LAYER_BG)
        A.Bar_mission = createActor(G.In_Bar.Mission, 455, 330, LAYER_TITLEBAR)
        A.Bar_Blue_Stage = createActor(G.In_Bar.Blue_M, 320, 80, LAYER_BAR_BLUE)
        A.Rank1 = createActor(G.In_Text.Set[21], 350, 370, LAYER_TEXT)
        A.Rank2 = createActor(G.In_Text.Set[21], 350, 385, LAYER_TEXT)
        A.Rank3 = createActor(G.In_Text.Set[21], 350, 400, LAYER_TEXT)
        A.Rank4 = createActor(G.In_Text.Set[21], 350, 415, LAYER_TEXT)
        A.Rank5 = createActor(G.In_Text.Set[21], 350, 430, LAYER_TEXT)
        A.RankS = createActor(G.In_Text.Set[22], 380, 370, LAYER_TEXT)
        A.RankA = createActor(G.In_Text.Set[23], 380, 385, LAYER_TEXT)
        A.RankB = createActor(G.In_Text.Set[24], 380, 400, LAYER_TEXT)
        A.RankC = createActor(G.In_Text.Set[25], 380, 415, LAYER_TEXT)
        A.RankD = createActor(G.In_Text.Set[26], 380, 430, LAYER_TEXT)
        local r2_45 = 1
        local r2_46 = 0
        if save.RecStageNo ~= nil then
            local r2_47
            r2_45 = save.RecStageNo
        end
        local r2_48
        if save.RecStageScroll == nil then
            r2_48 = r2_46
        else
            r2_48 = save.RecStageScroll
        end
        OrderStage = {}
        local r2_49 = save.Clearstage
        local r2_50, r2_51, r2_52, r2_53, r2_54, r2_55, r2_56, r2_57, r2_58, r2_59, r2_60, r2_61, r2_62, r2_63
        for r2_75 = 1, 25 do
            OrderStage[r2_75] = r2_75
        end
        if r2_49 >= 10 and save.Clearstage <= 16 and save.Cleargame == 0 then
            if r2_45 < 10 or r2_45 > 16 then
                StartStage = 10
            else
                StartStage = r2_45
            end
            r2_62 = StartStage
            r2_63 = 10
            local r2_64 = save.Clearstage
            NumStage = r2_64 - 9
            local r2_65 = 1
            local r2_66 = save.Clearstage
            --[[
            for r2_67 = r2_65, r2_66 - 9 do
                OrderStage[r2_67] = 9 + r2_67
            end
            ]]
        else
            local r2_68 = save.Clearstage

            if not (r2_45 <= 7) and r2_45 ~= 17 and r2_45 < 18 then
                local r2_74 = r2_45 + 1
            end
            StartStage = r2_45
            r2_62 = StartStage
            r2_63 = 1
            NumStage = save.Clearstage
            --[[
            for r2_75 = 1, 25 do
                OrderStage[r2_75] = r2_75
            end
            
            OrderStage[8] = 17
            for r2_76 = 9, 17 do
                OrderStage[r2_76] = r2_76 - 1
            end
            for r2_77 = 18, 25 do
                OrderStage[r2_77] = r2_77
            end 
            ]] 
        end

        r2_62 = r2_62
        r2_63 = r2_63
        local r2_78 = r2_62 - r2_63 + 1
        local r2_79 = NumStage
        local r2_80, r2_81, r2_82
        if r2_79 < r2_78 then
            StartStage = r2_63
            local r2_83 = r2_63
            r2_50 = r2_63
            r2_51 = 0
            r2_80 = r2_83
            r2_81 = r2_51
            r2_82 = r2_50
        else
            r2_80 = r2_45
            r2_81 = r2_48
            r2_82 = r2_62
        end
        if r2_79 < r2_78 then
            r2_81 = r2_51
        else
            r2_81 = r2_48
        end
        if r2_79 < r2_78 then
            r2_82 = r2_50
        else
            r2_82 = r2_62
        end
        local r2_84 = r2_82 - r2_63 + 1
        local r2_85, r2_86, r2_87
        if r2_84 < 1 then
            StartStage = r2_63
            local r2_88 = r2_63
            r2_52 = r2_63
            r2_53 = 0
            r2_85 = r2_88
            r2_86 = r2_53
            r2_87 = r2_52
        else
            r2_85 = r2_80
            r2_86 = r2_81
            r2_87 = r2_82
        end
        r2_86 = r2_84 < 1 and r2_53 or r2_81
        r2_87 = r2_84 < 1 and r2_52 or r2_82
        local r2_89 = save.Clearstage
        local r2_90, r2_91, r2_92
        if r2_89 < r2_85 then
            StartStage = r2_63
            local r2_93 = r2_63
            r2_54 = r2_63
            r2_55 = 0
            r2_90 = r2_93
            r2_91 = r2_55
            r2_92 = r2_54
        else
            r2_90 = r2_85
            r2_91 = r2_86
            r2_92 = r2_87
        end
        if r2_89 < r2_85 then
            r2_91 = r2_55
        else
            r2_91 = r2_86
        end
        if r2_89 < r2_85 then
            r2_92 = r2_54
        else
            r2_92 = r2_87
        end
        local r2_94, r2_95
        if r2_90 < 1 then
            StartStage = r2_63
            r2_56 = r2_63
            r2_94 = 0
            r2_95 = r2_56
        else
            r2_94 = r2_91
            r2_95 = r2_92
        end
        r2_95 = r2_90 < 1 and r2_56 or r2_92
        local r2_96 = r2_95 - r2_63 + 1 - r2_94
        local r2_97, r2_98
        if r2_96 < 1 then
            StartStage = r2_63
            r2_57 = r2_63
            r2_97 = 0
            r2_98 = r2_57
        else
            r2_97 = r2_94
            r2_98 = r2_95
        end
        r2_98 = r2_96 < 1 and r2_57 or r2_95
        local r2_99 = r2_98 - r2_63 + 1 - r2_97
        local r2_100, r2_101
        if r2_99 > 12 then
            StartStage = r2_63
            r2_58 = r2_63
            r2_100 = 0
            r2_101 = r2_58
        else
            r2_100 = r2_97
            r2_101 = r2_98
        end
        r2_101 = r2_99 > 12 and r2_58 or r2_98
        local r2_102 = NumStage
        local r2_103, r2_104
        if r2_102 > 12 then
            r2_59 = r2_100 + 12
            if NumStage < r2_59 then
                StartStage = r2_63
                r2_60 = r2_63
                r2_103 = 0
                r2_104 = r2_60
            else
                r2_103 = r2_100
                r2_104 = r2_101
            end
        else
            r2_103 = r2_100
            r2_104 = r2_101
        end
        if r2_102 > 12 then
            local r2_105
            if NumStage < r2_59 then
                r2_104 = r2_60
            else
                r2_104 = r2_101
            end
        else
            r2_104 = r2_101
        end
        local r2_106 = NumStage
        local r2_107, r2_108
        if r2_106 <= 12 then
            if r2_103 > 0 then
                StartStage = r2_63
                r2_61 = r2_63
                r2_107 = 0
                r2_108 = r2_61
            else
                r2_107 = r2_103
                r2_108 = r2_104
            end
        else
            r2_107 = r2_103
            r2_108 = r2_104
        end
        if r2_106 <= 12 then
            if r2_103 > 0 then
                r2_108 = r2_61
            else
                r2_108 = r2_104
            end
        else
            r2_108 = r2_104
        end
        A.StageWindow = createActor(G.In_Picture_Stage.set[StartStage], 460, 170, LAYER_TITLETEXT)
        A.Missiontext = {}
        A.Clear = {}
        text_mission(StartStage)
        for r2_109 = 1, 5 do
            local r2_110 = save.StageRank[StartStage * 10 + r2_109]
            if r2_110 >= 1 then
                A.Missiontext[r2_109] = createActor(G.Missiontext[r2_109], 520, 355 + 15 * r2_109, LAYER_TEXT)
                local r2_111 = save.StageRank[StartStage * 10 + r2_109]
                if r2_111 >= 2 then
                    A.Clear[r2_109] = createActor(G.In_Text.Set[50], 300, 355 + 15 * r2_109, LAYER_TEXT)
                end
            else
                A.Missiontext[r2_109] = createActor(G.In_Text.Set[48], 520, 355 + 15 * r2_109, LAYER_TEXT)
            end
        end
        num_separate(save.Stagescore[StartStage])
        A.SCORE_1 = {}
        for r2_112 = 1, 8 do
            A.SCORE_1[r2_112] = createActor(G.In_Text.Set[86 + PLACE[r2_112]], 600 - 15 * r2_112, 320, LAYER_TEXT)
        end
        A.Bar_Stage = {}
        A.Stage = {}
        A.StageNum = {}
        A.StageNumTEN = {}
        A.StageNumB = {}
        A.StageName = {}
        --if save.Clearstage <= 9 then
            for r2_113 = 1, save.Clearstage do
                A.Bar_Stage[r2_113] = createActor(G.In_Bar.M_Gray, 90, 55 + 30 * r2_113, LAYER_BAR)
                addMover(A.Bar_Stage[r2_113], -1, 1, MOVER_SETZOOM, 1.4, 1)
                A.Stage[r2_113] = createActor(G.In_Text.Set[10], 27, 50 + 30 * r2_113, LAYER_BAR)
                --A.StageNum[r2_113] = createActor(G.In_Text.Set[11 + r2_113], 50, 48 + 30 * r2_113, LAYER_BAR)
                A.StageName[r2_113] = createActor(G.In_Name.Stage[r2_113], 180, 51 + 30 * r2_113, LAYER_BAR)
                local r2_114 = MOVER_SETFACE
                addMover(A.Bar_Stage[1], -1, 1, r2_114, G.In_Bar.M[1])
                if save.Clearstage == 9 then
                    for r2_115 = 1, 8 do
                        if save.StageRank[5 + 10 * r2_115] ~= 2 then
                            Stage9Check = 1
                        end
                        if save.StageRank[4 + 10 * r2_115] ~= 2 then
                            Stage9Check = 1
                        end
                    end
                end
                if r2_113 == 17 then
                    --A.Bar_Stage[17] = createActor(G.In_Bar.M_Gray, 90, 295, LAYER_BAR)
                    --addMover(A.Bar_Stage[17], -1, 1, MOVER_SETZOOM, 1.4, 1)
                    --A.Stage[17] = createActor(G.In_Text.Set[10], 27, 290, LAYER_BAR)
                    A.StageNum[17] = createActor(G.In_Text.Set[18], 50, 48 + 30 * (r2_113), LAYER_BAR)
                    --A.StageName[17] = createActor(G.In_Name.Stage[17], 180, 291, LAYER_BAR)
                    A.StageNumB[17] = createActor(G.In_Text.Set[24], 63, 48 + 30 * (r2_113), LAYER_BAR)
                elseif r2_113 >= 18 then
                    A.StageNumTEN[r2_113] = createActor(G.In_Text.Set[12], 46, 48 + 30 * (r2_113), LAYER_BAR)
                    A.StageNum[r2_113] = createActor(G.In_Text.Set[11 + r2_113 - 18], 54, 48 + 30 * (r2_113), LAYER_BAR)
                    A.StageNumB[r2_113] = createActor(G.In_Text.Set[24], 63, 48 + 30 * r2_113, LAYER_BAR)
                elseif r2_113 >= 10 then
                    A.StageNumTEN[r2_113] = createActor(G.In_Text.Set[12], 46, 48 + 30 * (r2_113), LAYER_BAR)
                    A.StageNum[r2_113] = createActor(G.In_Text.Set[11 + r2_113 - 10], 54, 48 + 30 * (r2_113), LAYER_BAR)
                    
                else
                    A.StageNum[r2_113] = createActor(G.In_Text.Set[11 + r2_113], 50, 48 + 30 * (r2_113), LAYER_BAR)
                end
            end
            if Stage9Check == 1 then
                addMover(A.Stage[9], -1, 1, MOVER_SETCOLOR, 255, 150, 150)
                addMover(A.StageNum[9], -1, 1, MOVER_SETCOLOR, 255, 150, 150)
                addMover(A.StageName[9], -1, 1, MOVER_SETCOLOR, 255, 150, 150)
            end

            --[[
            for r2_131 = 12, 16 do
                addMover(A.Bar_Stage[r2_131], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.Stage[r2_131], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageNumTEN[r2_131], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageNum[r2_131], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageName[r2_131], -1, 1, MOVER_SETALPHA, 0)
            end
            for r2_132 = 18, 25 do
                addMover(A.Bar_Stage[r2_132], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.Stage[r2_132], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageNumTEN[r2_132], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageNum[r2_132], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageNumB[r2_132], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageName[r2_132], -1, 1, MOVER_SETALPHA, 0)
            end
            ]]
        --[[
        end
        local r2_116 = save.Clearstage
        if r2_116 >= 10 and save.Clearstage <= 16 and save.Cleargame == 0 then
            for r2_117 = 10, save.Clearstage do
                A.Bar_Stage[r2_117] = createActor(G.In_Bar.M_Gray, 90, 55 + 30 * (r2_117 - 9), LAYER_BAR)
                addMover(A.Bar_Stage[r2_117], -1, 1, MOVER_SETZOOM, 1.4, 1)
                A.Stage[r2_117] = createActor(G.In_Text.Set[10], 27, 50 + 30 * (r2_117 - 9), LAYER_BAR)
                A.StageNumTEN[r2_117] = createActor(G.In_Text.Set[12], 46, 48 + 30 * (r2_117 - 9), LAYER_BAR)
                A.StageNum[r2_117] = createActor(G.In_Text.Set[11 + r2_117 - 10], 54, 48 + 30 * (r2_117 - 9), LAYER_BAR)
                A.StageName[r2_117] = createActor(G.In_Name.Stage[r2_117], 180, 51 + 30 * (r2_117 - 9), LAYER_BAR)
            end
            local r2_118 = MOVER_SETFACE
            addMover(A.Bar_Stage[10], -1, 1, r2_118, G.In_Bar.M[1])
        end
        if save.Clearstage <= 16 and save.Cleargame == 1 then
            for r2_119 = 1, save.Clearstage do
                A.Bar_Stage[r2_119] = createActor(G.In_Bar.M_Gray, 90, 55 + 30 * r2_119, LAYER_BAR)
                addMover(A.Bar_Stage[r2_119], -1, 1, MOVER_SETZOOM, 1.4, 1)
                A.Stage[r2_119] = createActor(G.In_Text.Set[10], 27, 50 + 30 * r2_119, LAYER_BAR)
                if r2_119 >= 10 then
                    A.StageNumTEN[r2_119] = createActor(G.In_Text.Set[12], 46, 48 + 30 * r2_119, LAYER_BAR)
                    A.StageNum[r2_119] = createActor(G.In_Text.Set[11 + r2_119 - 10], 54, 48 + 30 * r2_119, LAYER_BAR)
                else
                    A.StageNum[r2_119] = createActor(G.In_Text.Set[11 + r2_119], 50, 48 + 30 * r2_119, LAYER_BAR)
                end
                A.StageName[r2_119] = createActor(G.In_Name.Stage[r2_119], 180, 51 + 30 * r2_119, LAYER_BAR)
            end
            local r2_120 = MOVER_SETFACE
            addMover(A.Bar_Stage[1], -1, 1, r2_120, G.In_Bar.M[1])
            for r2_121 = 14, save.Clearstage do
                addMover(A.Bar_Stage[r2_121], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.Stage[r2_121], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageNumTEN[r2_121], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageNum[r2_121], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageName[r2_121], -1, 1, MOVER_SETALPHA, 0)
            end
        end
        if save.Clearstage == 17 then
            for r2_122 = 1, 7 do
                A.Bar_Stage[r2_122] = createActor(G.In_Bar.M_Gray, 90, 55 + 30 * r2_122, LAYER_BAR)
                addMover(A.Bar_Stage[r2_122], -1, 1, MOVER_SETZOOM, 1.4, 1)
                A.Stage[r2_122] = createActor(G.In_Text.Set[10], 27, 50 + 30 * r2_122, LAYER_BAR)
                A.StageNum[r2_122] = createActor(G.In_Text.Set[11 + r2_122], 50, 48 + 30 * r2_122, LAYER_BAR)
                A.StageName[r2_122] = createActor(G.In_Name.Stage[r2_122], 180, 51 + 30 * r2_122, LAYER_BAR)
            end
            A.Bar_Stage[17] = createActor(G.In_Bar.M_Gray, 90, 295, LAYER_BAR)
            addMover(A.Bar_Stage[17], -1, 1, MOVER_SETZOOM, 1.4, 1)
            A.Stage[17] = createActor(G.In_Text.Set[10], 27, 290, LAYER_BAR)
            A.StageNum[17] = createActor(G.In_Text.Set[18], 50, 288, LAYER_BAR)
            A.StageName[17] = createActor(G.In_Name.Stage[17], 180, 291, LAYER_BAR)
            A.StageNumB[17] = createActor(G.In_Text.Set[24], 63, 288, LAYER_BAR)
            for r2_123 = 8, 16 do
                A.Bar_Stage[r2_123] = createActor(G.In_Bar.M_Gray, 90, 55 + 30 * (r2_123 + 1), LAYER_BAR)
                addMover(A.Bar_Stage[r2_123], -1, 1, MOVER_SETZOOM, 1.4, 1)
                A.Stage[r2_123] = createActor(G.In_Text.Set[10], 27, 50 + 30 * (r2_123 + 1), LAYER_BAR)
                if r2_123 >= 10 then
                    A.StageNumTEN[r2_123] = createActor(G.In_Text.Set[12], 46, 48 + 30 * (r2_123 + 1), LAYER_BAR)
                    A.StageNum[r2_123] = createActor(G.In_Text.Set[11 + r2_123 - 10], 54, 48 + 30 * (r2_123 + 1), LAYER_BAR)
                else
                    A.StageNum[r2_123] = createActor(G.In_Text.Set[11 + r2_123], 50, 48 + 30 * (r2_123 + 1), LAYER_BAR)
                end
                A.StageName[r2_123] = createActor(G.In_Name.Stage[r2_123], 180, 51 + 30 * (r2_123 + 1), LAYER_BAR)
            end
            for r2_124 = 12, 16 do
                addMover(A.Bar_Stage[r2_124], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.Stage[r2_124], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageNumTEN[r2_124], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageNum[r2_124], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageName[r2_124], -1, 1, MOVER_SETALPHA, 0)
            end
        end
        local r2_125 = save.Clearstage
        if r2_125 >= 16 and save.Clearstage <= 25 then
            NumStage = save.Clearstage
            if NumStage > 25 then NumStage = 25 end
            for r2_128 = 1, 7 do
                A.Bar_Stage[r2_128] = createActor(G.In_Bar.M_Gray, 90, 55 + 30 * r2_128, LAYER_BAR)
                addMover(A.Bar_Stage[r2_128], -1, 1, MOVER_SETZOOM, 1.4, 1)
                A.Stage[r2_128] = createActor(G.In_Text.Set[10], 27, 50 + 30 * r2_128, LAYER_BAR)
                A.StageNum[r2_128] = createActor(G.In_Text.Set[11 + r2_128], 50, 48 + 30 * r2_128, LAYER_BAR)
                A.StageName[r2_128] = createActor(G.In_Name.Stage[r2_128], 180, 51 + 30 * r2_128, LAYER_BAR)
            end
            A.Bar_Stage[17] = createActor(G.In_Bar.M_Gray, 90, 295, LAYER_BAR)
            addMover(A.Bar_Stage[17], -1, 1, MOVER_SETZOOM, 1.4, 1)
            A.Stage[17] = createActor(G.In_Text.Set[10], 27, 290, LAYER_BAR)
            A.StageNum[17] = createActor(G.In_Text.Set[18], 50, 288, LAYER_BAR)
            A.StageName[17] = createActor(G.In_Name.Stage[17], 180, 291, LAYER_BAR)
            A.StageNumB[17] = createActor(G.In_Text.Set[24], 63, 288, LAYER_BAR)
            for r2_129 = 8, 16 do
                A.Bar_Stage[r2_129] = createActor(G.In_Bar.M_Gray, 90, 55 + 30 * (r2_129 + 1), LAYER_BAR)
                addMover(A.Bar_Stage[r2_129], -1, 1, MOVER_SETZOOM, 1.4, 1)
                A.Stage[r2_129] = createActor(G.In_Text.Set[10], 27, 50 + 30 * (r2_129 + 1), LAYER_BAR)
                if r2_129 >= 10 then
                    A.StageNumTEN[r2_129] = createActor(G.In_Text.Set[12], 46, 48 + 30 * (r2_129 + 1), LAYER_BAR)
                    A.StageNum[r2_129] = createActor(G.In_Text.Set[11 + r2_129 - 10], 54, 48 + 30 * (r2_129 + 1), LAYER_BAR)
                else
                    A.StageNum[r2_129] = createActor(G.In_Text.Set[11 + r2_129], 50, 48 + 30 * (r2_129 + 1), LAYER_BAR)
                end
                A.StageName[r2_129] = createActor(G.In_Name.Stage[r2_129], 180, 51 + 30 * (r2_129 + 1), LAYER_BAR)
            end
            for r2_130 = 18, 25 do
                A.Bar_Stage[r2_130] = createActor(G.In_Bar.M_Gray, 90, 55 + 30 * r2_130, LAYER_BAR)
                addMover(A.Bar_Stage[r2_130], -1, 1, MOVER_SETZOOM, 1.4, 1)
                A.Stage[r2_130] = createActor(G.In_Text.Set[10], 27, 50 + 30 * r2_130, LAYER_BAR)
                A.StageNumTEN[r2_130] = createActor(G.In_Text.Set[12], 46, 48 + 30 * r2_130, LAYER_BAR)
                A.StageNum[r2_130] = createActor(G.In_Text.Set[11 + r2_130 - 18], 54, 48 + 30 * r2_130, LAYER_BAR)
                A.StageNumB[r2_130] = createActor(G.In_Text.Set[24], 63, 48 + 30 * r2_130, LAYER_BAR)
                A.StageName[r2_130] = createActor(G.In_Name.Stage[r2_130], 180, 51 + 30 * r2_130, LAYER_BAR)
            end
            for r2_131 = 12, 16 do
                addMover(A.Bar_Stage[r2_131], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.Stage[r2_131], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageNumTEN[r2_131], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageNum[r2_131], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageName[r2_131], -1, 1, MOVER_SETALPHA, 0)
            end
            for r2_132 = 18, 25 do
                addMover(A.Bar_Stage[r2_132], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.Stage[r2_132], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageNumTEN[r2_132], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageNum[r2_132], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageNumB[r2_132], -1, 1, MOVER_SETALPHA, 0)
                addMover(A.StageName[r2_132], -1, 1, MOVER_SETALPHA, 0)
            end
        end
        ]]
        if r2_108 ~= r2_63 then
            ChoisDeep1 = r2_108 - r2_63 + 1
            local r2_133 = NumStage
            if r2_133 <= 12 then
                local r2_134 = getY(A.Bar_Blue_Stage)
                addMover(A.Bar_Blue_Stage, -1, 1, MOVER_SETPOSITION, 320, r2_134 + 30 * (ChoisDeep1 - 1))
            else
                StageScroll = r2_107
                local r2_135 = getY(A.Bar_Blue_Stage)
                addMover(A.Bar_Blue_Stage, -1, 1, MOVER_SETPOSITION, 320, r2_135 + 30 * (11 + (ChoisDeep1 - (StageScroll + 12))))
                local r2_136 = -30 * StageScroll
                for r2_137 = 1, r2_133 do
                    local r2_138 = OrderStage[r2_137]
                    local r2_139 = StageScroll
                    if r2_137 <= r2_139 or StageScroll + 12 < r2_137 then
                        addMover(A.Bar_Stage[r2_138], -1, 1, MOVER_SETALPHA, 0)
                        addMover(A.Stage[r2_138], -1, 1, MOVER_SETALPHA, 0)
                        if A.StageNumTEN[r2_138] ~= nil then
                            addMover(A.StageNumTEN[r2_138], -1, 1, MOVER_SETALPHA, 0)
                        end
                        addMover(A.StageNum[r2_138], -1, 1, MOVER_SETALPHA, 0)
                        if A.StageNumB[r2_138] ~= nil then
                            addMover(A.StageNumB[r2_138], -1, 1, MOVER_SETALPHA, 0)
                        end
                        addMover(A.StageName[r2_138], -1, 1, MOVER_SETALPHA, 0)
                    else
                        addMover(A.Bar_Stage[r2_138], -1, 1, MOVER_SETALPHA, 255)
                        addMover(A.Stage[r2_138], -1, 1, MOVER_SETALPHA, 255)
                        if A.StageNumTEN[r2_138] ~= nil then
                            addMover(A.StageNumTEN[r2_138], -1, 1, MOVER_SETALPHA, 255)
                        end
                        addMover(A.StageNum[r2_138], -1, 1, MOVER_SETALPHA, 255)
                        if A.StageNumB[r2_138] ~= nil then
                            addMover(A.StageNumB[r2_138], -1, 1, MOVER_SETALPHA, 255)
                        end
                        addMover(A.StageName[r2_138], -1, 1, MOVER_SETALPHA, 255)
                    end
                    local r2_140 = getY(A.Bar_Stage[r2_138])
                    addMover(A.Bar_Stage[r2_138], -1, 1, MOVER_SETPOSITION, getX(A.Bar_Stage[r2_138]), r2_140 + r2_136)
                    local r2_141 = getY(A.Stage[r2_138])
                    addMover(A.Stage[r2_138], -1, 1, MOVER_SETPOSITION, getX(A.Stage[r2_138]), r2_141 + r2_136)
                    if A.StageNumTEN[r2_138] ~= nil then
                        local r2_142 = getY(A.StageNumTEN[r2_138])
                        addMover(A.StageNumTEN[r2_138], -1, 1, MOVER_SETPOSITION, getX(A.StageNumTEN[r2_138]), r2_142 + r2_136)
                    end
                    local r2_143 = getY(A.StageNum[r2_138])
                    addMover(A.StageNum[r2_138], -1, 1, MOVER_SETPOSITION, getX(A.StageNum[r2_138]), r2_143 + r2_136)
                    if A.StageNumB[r2_138] ~= nil then
                        local r2_144 = getY(A.StageNumB[r2_138])
                        addMover(A.StageNumB[r2_138], -1, 1, MOVER_SETPOSITION, getX(A.StageNumB[r2_138]), r2_144 + r2_136)
                    end
                    local r2_145 = getY(A.StageName[r2_138])
                    addMover(A.StageName[r2_138], -1, 1, MOVER_SETPOSITION, getX(A.StageName[r2_138]), r2_145 + r2_136)
                end
            end
        end
        AfterChois = 3
    end
    if TitleChois == 1 and AfterChois == 3 and timer < 10 then
        addMover(A.BackStageselect, -1, 1, MOVER_SETALPHA, timer * 25.5)
        addMover(A.Bg_Intermission, -1, 1, MOVER_SETALPHA, 250 - timer * 25.5)
        addMover(A.Bar_Blue_Stage, -1, 1, MOVER_SETALPHA, timer * 25.5)
        timer = timer + 1
    end
    if TitleChois == 1 and AfterChois == 3 and timer >= 10 then
        AfterChois = 4
    end
    if TitleChois == 1 and AfterChois == 4 then
        BUTTON_UPtime = getJoyPressCount(BUTTON_UP)
        if BUTTON_UPtime == 1 then
            playSound(S.Titleselect)
            if ChoisDeep1 ~= 1 then
                if StageScroll + 1 >= ChoisDeep1 then
                    ChoisDeep1 = ChoisDeep1 - 1
                    StageScroll = StageScroll - 1
                    StageMoveAll = StageMoveAll - 30
                    addMover(A.Bar_Stage[OrderStage[ChoisDeep1]], -1, 1, MOVER_SETALPHA, 255)
                    addMover(A.Stage[OrderStage[ChoisDeep1]], -1, 1, MOVER_SETALPHA, 255)
                    if isAlive(A.StageNumTEN[OrderStage[ChoisDeep1]]) == true then
                        addMover(A.StageNumTEN[OrderStage[ChoisDeep1]], -1, 1, MOVER_SETALPHA, 255)
                    end
                    if isAlive(A.StageNumB[OrderStage[ChoisDeep1]]) == true then
                        addMover(A.StageNumB[OrderStage[ChoisDeep1]], -1, 1, MOVER_SETALPHA, 255)
                    end
                    addMover(A.StageNum[OrderStage[ChoisDeep1]], -1, 1, MOVER_SETALPHA, 255)
                    addMover(A.StageName[OrderStage[ChoisDeep1]], -1, 1, MOVER_SETALPHA, 255)
                    addMover(A.Bar_Stage[OrderStage[StageScroll + 13]], -1, 1, MOVER_SETALPHA, 0)
                    addMover(A.Stage[OrderStage[StageScroll + 13]], -1, 1, MOVER_SETALPHA, 0)
                    if isAlive(A.StageNumTEN[OrderStage[StageScroll + 13]]) == true then
                        addMover(A.StageNumTEN[OrderStage[StageScroll + 13]], -1, 1, MOVER_SETALPHA, 0)
                    end
                    if isAlive(A.StageNumB[OrderStage[StageScroll + 13]]) == true then
                        addMover(A.StageNumB[OrderStage[StageScroll + 13]], -1, 1, MOVER_SETALPHA, 0)
                    end
                    addMover(A.StageNum[OrderStage[StageScroll + 13]], -1, 1, MOVER_SETALPHA, 0)
                    addMover(A.StageName[OrderStage[StageScroll + 13]], -1, 1, MOVER_SETALPHA, 0)
                else
                    ChoisDeep1 = ChoisDeep1 - 1
                    MoveBlueDeep1 = MoveBlueDeep1 - 30
                end
            end
        end
        BUTTON_DOWNtime = getJoyPressCount(BUTTON_DOWN)
        if BUTTON_DOWNtime == 1 then
            playSound(S.Titleselect)
            if ChoisDeep1 ~= NumStage then
                if 12 + StageScroll <= ChoisDeep1 then
                    ChoisDeep1 = ChoisDeep1 + 1
                    StageScroll = StageScroll + 1
                    StageMoveAll = StageMoveAll + 30
                    addMover(A.Bar_Stage[OrderStage[ChoisDeep1]], -1, 1, MOVER_SETALPHA, 255)
                    addMover(A.Stage[OrderStage[ChoisDeep1]], -1, 1, MOVER_SETALPHA, 255)
                    if isAlive(A.StageNumTEN[OrderStage[ChoisDeep1]]) == true then
                        addMover(A.StageNumTEN[OrderStage[ChoisDeep1]], -1, 1, MOVER_SETALPHA, 255)
                    end
                    if isAlive(A.StageNumB[OrderStage[ChoisDeep1]]) == true then
                        addMover(A.StageNumB[OrderStage[ChoisDeep1]], -1, 1, MOVER_SETALPHA, 255)
                    end
                    addMover(A.StageNum[OrderStage[ChoisDeep1]], -1, 1, MOVER_SETALPHA, 255)
                    addMover(A.StageName[OrderStage[ChoisDeep1]], -1, 1, MOVER_SETALPHA, 255)
                    addMover(A.Bar_Stage[OrderStage[StageScroll]], -1, 1, MOVER_SETALPHA, 0)
                    addMover(A.Stage[OrderStage[StageScroll]], -1, 1, MOVER_SETALPHA, 0)
                    if isAlive(A.StageNumTEN[OrderStage[StageScroll]]) == true then
                        addMover(A.StageNumTEN[OrderStage[StageScroll]], -1, 1, MOVER_SETALPHA, 0)
                    end
                    if isAlive(A.StageNumB[OrderStage[StageScroll]]) == true then
                        addMover(A.StageNumB[OrderStage[StageScroll]], -1, 1, MOVER_SETALPHA, 0)
                    end
                    addMover(A.StageNum[OrderStage[StageScroll]], -1, 1, MOVER_SETALPHA, 0)
                    addMover(A.StageName[OrderStage[StageScroll]], -1, 1, MOVER_SETALPHA, 0)
                else
                    ChoisDeep1 = ChoisDeep1 + 1
                    MoveBlueDeep1 = MoveBlueDeep1 + 30
                end
            end
        end
        local r2_146 = MoveBlueDeep1
        if r2_146 > 0 then
            y = getY(A.Bar_Blue_Stage)
            addMover(A.Bar_Blue_Stage, -1, 1, MOVER_SETPOSITION, 320, y + 10)
            MoveBlueDeep1 = MoveBlueDeep1 - 10
        end
        if MoveBlueDeep1 < 0 then
            y = getY(A.Bar_Blue_Stage)
            addMover(A.Bar_Blue_Stage, -1, 1, MOVER_SETPOSITION, 320, y - 10)
            MoveBlueDeep1 = MoveBlueDeep1 + 10
        end
        local r2_147 = StageMoveAll
        if r2_147 > 0 then
            for r2_148, r2_149 in pairs(iLayerActors(LAYER_BAR)) do
                local r2_150 = MOVER_SETPOSITION
                local r2_151 = getY(r2_149)
                addMover(r2_149, -1, 1, r2_150, getX(r2_149), r2_151 - 10)
            end
            StageMoveAll = StageMoveAll - 10
        end
        if StageMoveAll < 0 then
            for r2_152, r2_153 in pairs(iLayerActors(LAYER_BAR)) do
                local r2_154 = MOVER_SETPOSITION
                local r2_155 = getY(r2_153)
                addMover(r2_153, -1, 1, r2_154, getX(r2_153), r2_155 + 10)
            end
            StageMoveAll = StageMoveAll + 10
        end
        if ChoisDeep1 ~= ChoisDeep1Former then
            local r2_156 = MOVER_SETFACE
            addMover(A.StageWindow, -1, 1, r2_156, G.In_Picture_Stage.set[OrderStage[ChoisDeep1]])
            addMover(A.Bar_Stage[OrderStage[ChoisDeep1]], -1, 1, MOVER_SETFACE, G.In_Bar.M[1])
            text_mission(OrderStage[ChoisDeep1])
            for r2_157 = 1, 5 do
                local r2_158 = save.StageRank[r2_157 + OrderStage[ChoisDeep1] * 10]
                if r2_158 >= 1 then
                    local r2_159 = MOVER_SETFACE
                    addMover(A.Missiontext[r2_157], -1, 1, r2_159, G.Missiontext[r2_157])
                else
                    local r2_160 = MOVER_SETFACE
                    addMover(A.Missiontext[r2_157], -1, 1, r2_160, G.In_Text.Set[48])
                end
                if isAlive(A.Clear[r2_157]) == true then
                    vanish(A.Clear[r2_157])
                end
                local r2_161 = save.StageRank[r2_157 + OrderStage[ChoisDeep1] * 10]
                if r2_161 >= 2 then
                    A.Clear[r2_157] = createActor(G.In_Text.Set[50], 300, 355 + r2_157 * 15, LAYER_TEXT)
                end
            end
            num_separate(save.Stagescore[OrderStage[ChoisDeep1]])
            for r2_162 = 1, 8 do
                local r2_163 = MOVER_SETFACE
                addMover(A.SCORE_1[r2_162], -1, 1, r2_163, G.In_Text.Set[86 + PLACE[r2_162]])
            end
            addMover(A.Bar_Stage[OrderStage[ChoisDeep1Former]], -1, 1, MOVER_SETFACE, G.In_Bar.M_Gray)
            ChoisDeep1Former = ChoisDeep1
        end
        if BUTTON_TRIGAtime == 1 then
            if save.Clearstage == 9 then
                if OrderStage[ChoisDeep1] == 9 and Stage9Check == 1 then
                    playSound(S.Lockon)
                    AfterChois = 7
                elseif OrderStage[ChoisDeep1] == 9 and Stage9Check == 0 then
                    playSound(S.Lockon)
                    AfterChois = 9
                else
                    pre_stagestart()
                end
            elseif save.Setting[5] == 200 or save.Setting[6] == 200 then
                if OrderStage[ChoisDeep1] == 16 then
                    pre_stagestart()
                else
                    playSound(S.Lockon)
                    AfterChois = 13
                end
            elseif save.Clearstage == 17 and OrderStage[ChoisDeep1] == 9 then
                if save.Setting[5] == 198 or save.Setting[6] == 198 then
                    A.Ef_Warning_L = createActor(G.Ef_Warning_L.anime[1], 320, 200, 0, 0, LAYER_CHECKTEXT, "Ef_Warning_L")
                    stopMusic()
                    AfterChois = 14
                else
                    pre_stagestart()
                end
            else
                pre_stagestart()
            end
        end
        if BUTTON_TRIGBtime == 1 then
            playSound(S.Cansel)
            timer = 1
            AfterChois = 6
            for r2_164, r2_165 in pairs(iLayerActors(LAYER_TEXT)) do
                vanish(r2_165)
            end
            for r2_166, r2_167 in pairs(iLayerActors(LAYER_BAR)) do
                vanish(r2_167)
            end
        end
    end
    if TitleChois == 1 and AfterChois == 7 then
        if isAlive(A.CoutionWindow) == false then
            A.CoutionWindow = createActor(G.In_Window.Set[5], 320, 240, LAYER_FEED)
            A.Coution = createActor(G.In_Text.Set[101], 178, 185, LAYER_CHECKTEXT)
            G.Coutiontext = createBlankGraphic(460, 200)
            A.Coutiontext = createActor(G.Coutiontext, 360, 310, LAYER_CHECKTEXT)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 0, "Entering this stage requires clearing", 255, 255, 255, 255, false)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 22, "all D and C ranks on stages 1 - 8.", 255, 255, 255, 255, false)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 44, " ", 255, 255, 255, 255, false)
        end
        if BUTTON_TRIGAtime == 0 then
            AfterChois = 8
        end
    end
    if TitleChois == 1 and AfterChois == 8 and BUTTON_TRIGAtime == 1 then
        vanish(A.Coution)
        fillGraphic(G.Coutiontext, 0, 0, 0, 0)
        vanish(A.Coutiontext)
        vanish(A.CoutionWindow)
        playSound(S.Select)
        AfterChois = 4
    end
    if TitleChois == 1 and AfterChois == 9 then
        if isAlive(A.CoutionWindow) == false then
            A.CoutionWindow = createActor(G.In_Window.Set[5], 320, 240, LAYER_FEED)
            A.Coution = createActor(G.In_Text.Set[101], 178, 185, LAYER_CHECKTEXT)
            G.Coutiontext = createBlankGraphic(460, 200)
            A.Coutiontext = createActor(G.Coutiontext, 360, 310, LAYER_CHECKTEXT)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 0, "If you clear this stage, you will", 255, 255, 255, 255, false)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 22, "temporarily lose access to", 255, 255, 255, 255, false)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 44, "stages 1 - 9.", 255, 255, 255, 255, false)
        end
        if BUTTON_TRIGAtime == 0 then
            AfterChois = 10
        end
    end
    if TitleChois == 1 and AfterChois == 10 and BUTTON_TRIGAtime == 1 then
        AfterChois = 11
    end
    if TitleChois == 1 and AfterChois == 11 then
        if isAlive(A.YesNo) == false then
            fillGraphic(G.Coutiontext, 0, 0, 0, 0)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 0, "　　　　　Are you ready?", 255, 255, 255, 255, false)
            A.YesNo = createActor(G.In_Text.Set[102], 320, 255, LAYER_CHECKTEXT)
        end
        if BUTTON_LEFTtime == 1 or BUTTON_RIGHTtime == 1 then
            if Stage9YesNo == 0 then
                playSound(S.Pi)
                local r2_168 = MOVER_SETFACE
                addMover(A.YesNo, -1, 1, r2_168, G.In_Text.Set[103])
                Stage9YesNo = 1
            else
                playSound(S.Pi)
                local r2_169 = MOVER_SETFACE
                addMover(A.YesNo, -1, 1, r2_169, G.In_Text.Set[102])
                Stage9YesNo = 0
            end
        end
        if BUTTON_TRIGAtime == 0 then
            AfterChois = 12
        end
    end
    if TitleChois == 1 and AfterChois == 12 then
        if BUTTON_LEFTtime == 1 or BUTTON_RIGHTtime == 1 then
            if Stage9YesNo == 0 then
                playSound(S.Pi)
                local r2_170 = MOVER_SETFACE
                addMover(A.YesNo, -1, 1, r2_170, G.In_Text.Set[103])
                Stage9YesNo = 1
            else
                playSound(S.Pi)
                local r2_171 = MOVER_SETFACE
                addMover(A.YesNo, -1, 1, r2_171, G.In_Text.Set[102])
                Stage9YesNo = 0
            end
        end
        if BUTTON_TRIGAtime == 1 then
            if Stage9YesNo == 1 then
                vanish(A.Coution)
                fillGraphic(G.Coutiontext, 0, 0, 0, 0)
                vanish(A.Coutiontext)
                vanish(A.CoutionWindow)
                vanish(A.YesNo)
                playSound(S.Select)
                Stage9YesNo = 0
                AfterChois = 4
            else
                pre_stagestart()
            end
        end
    end
    if TitleChois == 1 and AfterChois == 13 then
        if isAlive(A.CoutionWindow) == false then
            BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
            A.CoutionWindow = createActor(G.In_Window.Set[5], 320, 240, LAYER_FEED)
            A.Coution = createActor(G.In_Text.Set[101], 178, 185, LAYER_CHECKTEXT)
            G.Coutiontext = createBlankGraphic(460, 200)
            A.Coutiontext = createActor(G.Coutiontext, 360, 310, LAYER_CHECKTEXT)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 0, "'A-Applica' can only be used on", 255, 255, 255, 255, false)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 22, "stage 16.", 255, 255, 255, 255, false)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 44, "To play any other stage,", 255, 255, 255, 255, false)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 66, "please unequip A-Applica.", 255, 255, 255, 255, false)
        end
        if BUTTON_TRIGAtime == 1 then
            vanish(A.Coution)
            fillGraphic(G.Coutiontext, 0, 0, 0, 0)
            vanish(A.Coutiontext)
            vanish(A.CoutionWindow)
            playSound(S.Select)
            AfterChois = 4
        end
    end
    if TitleChois == 1 and AfterChois == 14 then
        if isAlive(A.CoutionWindow) == false then
            BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
            A.CoutionWindow = createActor(G.In_Window.Set[5], 320, 240, LAYER_FEED)
            A.Coution = createActor(G.In_Text.Set[101], 178, 185, LAYER_CHECKTEXT)
            G.Coutiontext = createBlankGraphic(460, 200)
            A.Coutiontext = createActor(G.Coutiontext, 360, 310, LAYER_CHECKTEXT)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 0, "If you are successful here, you will be", 255, 255, 255, 255, false)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 22, "unable to play any previous stages,", 255, 255, 255, 255, false)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 44, "nor will you be able to save.", 255, 255, 255, 255, false)
        end
        if BUTTON_TRIGAtime == 1 then
            AfterChois = 15
        end
    end
    if TitleChois == 1 and AfterChois == 15 then
        if Stage9message == 0 then
            BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
            fillGraphic(G.Coutiontext, 0, 0, 0, 0)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 0, "If you die it will be GAME OVER,", 255, 255, 255, 255, false)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 22, "and you will be returned to the title", 255, 255, 255, 255, false)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 44, "screen. There are no continues.", 255, 255, 255, 255, false)
            Stage9message = 1
        end
        if BUTTON_TRIGAtime == 1 then
            AfterChois = 16
        end
    end
    if TitleChois == 1 and AfterChois == 16 then
        Stage9message = Stage9message + 1
        if Stage9message == 20 then
            BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
            fillGraphic(G.Coutiontext, 0, 0, 0, 0)
            drawAATextToGraphic(G.Coutiontext, FONT_TEXT_L, 0, 0, "Even knowing that, are you ready?", 255, 255, 255, 255, false)
            A.YesNo = createActor(G.In_Text.Set[102], 320, 255, LAYER_CHECKTEXT)
        end
        if BUTTON_LEFTtime == 1 or BUTTON_RIGHTtime == 1 then
            if Stage9YesNo == 0 then
                playSound(S.Pi)
                local r2_172 = MOVER_SETFACE
                addMover(A.YesNo, -1, 1, r2_172, G.In_Text.Set[103])
                Stage9YesNo = 1
            else
                playSound(S.Pi)
                local r2_173 = MOVER_SETFACE
                addMover(A.YesNo, -1, 1, r2_173, G.In_Text.Set[102])
                Stage9YesNo = 0
            end
        end
        if BUTTON_TRIGAtime == 1 then
            local r2_174 = Stage9message
            if r2_174 >= 30 then
                if Stage9YesNo == 1 then
                    vanish(A.Coution)
                    fillGraphic(G.Coutiontext, 0, 0, 0, 0)
                    vanish(A.Coutiontext)
                    vanish(A.CoutionWindow)
                    vanish(A.YesNo)
                    playSound(S.Select)
                    Stage9YesNo = 0
                    Stage9message = 0
                    playMusicLoop("bgm/test-03頭のみ.ogg", "bgm/test-03ループ.ogg")
                    AfterChois = 4
                else
                    pre_stagestart()
                end
            end
        end
    end
    if TitleChois == 1 and AfterChois == 5 then
        Feedtime = Feedtime + 1
        addMover(A.Feedblack, -1, 1, MOVER_SETALPHA, Feedtime * 5)
        local r2_175 = Feedtime
        if r2_175 >= 51 then
            save.RecStageNo = GoStage
            save.RecStageScroll = StageScroll
            cls()
            if save.Lastmessage == 1 then
                changeScene("stage4s")
            elseif GoStage == 1 then
                changeScene("stage1")
            elseif GoStage == 2 then
                changeScene("stage2")
            elseif GoStage == 3 then
                changeScene("stage3")
            elseif GoStage == 4 then
                changeScene("stage4")
            elseif GoStage == 5 then
                changeScene("stage5")
            elseif GoStage == 6 then
                changeScene("stage6")
            elseif GoStage == 7 then
                changeScene("stage7")
            elseif GoStage == 8 then
                changeScene("stage8")
            elseif GoStage == 9 then
                changeScene("stage9")
            elseif GoStage == 10 then
                changeScene("stage10")
            elseif GoStage == 11 then
                changeScene("stage11")
            elseif GoStage == 12 then
                changeScene("stage12")
            elseif GoStage == 13 then
                changeScene("stage13")
            elseif GoStage == 14 then
                changeScene("stage14")
            elseif GoStage == 15 then
                changeScene("stage15")
            elseif GoStage == 16 then
                changeScene("stage16")
            elseif GoStage == 17 then
                changeScene("stage17")
            elseif GoStage == 18 then
                changeScene("stage18")
            elseif GoStage == 19 then
                changeScene("stage19")
            elseif GoStage == 20 then
                changeScene("stage20")
            elseif GoStage == 21 then
                changeScene("stage21")
            elseif GoStage == 22 then
                changeScene("stage22")
            elseif GoStage == 23 then
                changeScene("stage23")
            elseif GoStage == 24 then
                changeScene("stage24")
            elseif GoStage == 25 then
                changeScene("stage25")
            end
        end
    end
    if TitleChois == 1 and AfterChois == 6 and ChoisTime < 25 then
        ChoisTime = ChoisTime + 1
        y = getY(A.Bar_Blue_M)
        Lx = getX(A.Bar_1Left)
        Ly = getY(A.Bar_1Left)
        Cx = getX(A.Bar_1Center)
        Cy = getY(A.Bar_1Center)
        Rx = getX(A.Bar_1Right)
        Ry = getY(A.Bar_1Right)
        Sx = getX(A.Stageselect)
        Sy = getY(A.Stageselect)
        Mx = getX(A.Stage_Memo)
        My = getY(A.Stage_Memo)
        addMover(A.Bar_Blue_M, -1, 1, MOVER_SETPOSITION, 320, y + 4)
        addMover(A.Bar_1Left, -1, 1, MOVER_SETPOSITION, Lx, Ly + 4)
        addMover(A.Bar_1Center, -1, 1, MOVER_SETPOSITION, Cx, Cy + 4)
        addMover(A.Bar_1Right, -1, 1, MOVER_SETPOSITION, Rx, Ry + 4)
        addMover(A.Stageselect, -1, 1, MOVER_SETPOSITION, Sx, Sy + 4)
        addMover(A.Stage_Memo, -1, 1, MOVER_SETPOSITION, Mx, My + 4)
        addMover(A.Bar_2Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_2Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_2Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Setting, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_3Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_3Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_3Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Save, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_4Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_4Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_4Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Load, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_5Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_5Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_5Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Replay, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_6Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_6Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_6Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Title, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.StageWindow, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.Bar_mission, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.Bar_Blue_Stage, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.BackStageselect, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.Bg_Intermission, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
    end
    if TitleChois == 1 and AfterChois == 6 and ChoisTime >= 25 then
        save.RecStageNo = OrderStage[ChoisDeep1]
        save.RecStageScroll = StageScroll
        vanish(A.StageWindow)
        vanish(A.Bar_mission)
        vanish(A.Bar_Blue_Stage)
        vanish(A.BackStageselect)
        ChoisDeep1 = 1
        ChoisDeep1Former = 1
        StageScroll = 0
        StageMoveAll = 0
        MoveBlueDeep1 = 0
        AfterChois = 0
        ChoisTime = 0
        timer = 0
    end
    if TitleChois == 2 and AfterChois == 2 then
        A.LeftWindow = createActor(G.In_Window.Set[2], -200, 190, LAYER_WINDOW)
        A.RightWindow = createActor(G.In_Window.Set[3], 840, 190, LAYER_WINDOW)
        A.UnderWindow = createActor(G.In_Window.Set[5], 380, 760, LAYER_WINDOW)
        A.BackSetting = createActor(G.Bg_Setup, 320, 240, LAYER_BG)
        addMover(A.BackSetting, -1, 1, MOVER_SETALPHA, 0)
        MoveBlueDeep1 = 1
        MoveBlueDeep2 = 1
        AfterChois = 3
        A.AddAppPic = {}
    end
    if TitleChois == 2 and AfterChois == 3 and timer < 10 then
        LWx = getX(A.LeftWindow)
        RWx = getX(A.RightWindow)
        UWy = getY(A.UnderWindow)
        addMover(A.LeftWindow, -1, 1, MOVER_SETPOSITION, LWx + 36, 190)
        addMover(A.RightWindow, -1, 1, MOVER_SETPOSITION, RWx - 36, 190)
        addMover(A.UnderWindow, -1, 1, MOVER_SETPOSITION, 408, UWy - 36)
        addMover(A.BackSetting, -1, 1, MOVER_SETALPHA, timer * 25.5)
        addMover(A.Bg_Intermission, -1, 1, MOVER_SETALPHA, 250 - timer * 25.5)
        timer = timer + 1
    end
    if TitleChois == 2 and AfterChois == 3 and timer == 10 then
        AfterChois = 4
        timer = 0
        A.Bar_Blue_L = createActor(G.In_Bar.Blue_Short, 159, 80, LAYER_BAR_BLUE)
        A.Bar_Left1 = createActor(G.In_Bar.M_Hook[1], 154, 85, LAYER_BAR)
        A.Bar_Left2 = createActor(G.In_Bar.M_Hook_Gray, 154, 125, LAYER_BAR)
        A.Bar_Left3 = createActor(G.In_Bar.M_Hook_Gray, 154, 165, LAYER_BAR)
        A.Bar_Left4 = createActor(G.In_Bar.M_Hook_Gray, 154, 205, LAYER_BAR)
        A.Bar_Left5 = createActor(G.In_Bar.M_Gray, 154, 255, LAYER_BAR)
        A.Bar_Left6 = createActor(G.In_Bar.M_Gray, 154, 295, LAYER_BAR)
        A.Blade_R = createActor(G.In_Text.Set[38], 90, 80, LAYER_TEXT)
        A.Assault_R = createActor(G.In_Text.Set[39], 90, 120, LAYER_TEXT)
        A.Shot_R = createActor(G.In_Text.Set[40], 90, 160, LAYER_TEXT)
        A.Charge_R = createActor(G.In_Text.Set[41], 90, 200, LAYER_TEXT)
        A.Custom1_R = createActor(G.In_Text.Set[42], 90, 250, LAYER_TEXT)
        A.Custom2_R = createActor(G.In_Text.Set[43], 90, 290, LAYER_TEXT)
        if save.Setting[5] == 162 or save.Setting[6] == 162 then
            A.Bcommand_Label = createActor(G.In_Command.set[1], 150, 82, LAYER_TEXT)
        else
            A.Blade_L = createActor(G.In_Name.Set[save.Setting[1]], 215, 78, LAYER_TEXT)
            A.Blade_L_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[save.Setting[1]]], 178, 92, LAYER_TEXT)
            A.Blade_L_LV_Bar_Case = createActor(G.In_Text.Set[67], 190, 91, LAYER_BAR)
            A.Blade_L_LV_Bar = createActor(G.In_Text.Set[68], 191, 91, LAYER_BAR)
            local r2_176 = save.ApplicationLV
            local r2_177 = save.Setting
            if r2_176[r2_177[1]] == 1 then
                addMover(A.Blade_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[1]] / ApplicationLv2Exp[save.Setting[1]], 1)
            else
                local r2_178 = save.ApplicationLV
                local r2_179 = save.Setting
                if r2_178[r2_179[1]] == 2 then
                    addMover(A.Blade_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[1]] / ApplicationLv3Exp[save.Setting[1]], 1)
                else
                    addMover(A.Blade_L_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                end
            end
        end
        A.Assault_L = createActor(G.In_Name.Set[save.Setting[2]], 215, 118, LAYER_TEXT)
        A.Assault_L_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[save.Setting[2]]], 178, 132, LAYER_TEXT)
        A.Assault_L_LV_Bar_Case = createActor(G.In_Text.Set[67], 190, 131, LAYER_BAR)
        A.Assault_L_LV_Bar = createActor(G.In_Text.Set[68], 191, 131, LAYER_BAR)
        local r2_180 = save.ApplicationLV
        local r2_181 = save.Setting
        if r2_180[r2_181[2]] == 1 then
            addMover(A.Assault_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[2]] / ApplicationLv2Exp[save.Setting[2]], 1, 1)
        else
            local r2_182 = save.ApplicationLV
            local r2_183 = save.Setting
            if r2_182[r2_183[2]] == 2 then
                addMover(A.Assault_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[2]] / ApplicationLv3Exp[save.Setting[2]], 1, 1)
            else
                addMover(A.Assault_L_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
            end
        end
        if save.Setting[5] == 163 or save.Setting[6] == 163 then
            A.Scommand_Label = createActor(G.In_Command.set[2], 150, 162, LAYER_TEXT)
        else
            A.Shot_L = createActor(G.In_Name.Set[save.Setting[3]], 215, 158, LAYER_TEXT)
            A.Shot_L_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[save.Setting[3]]], 178, 172, LAYER_TEXT)
            A.Shot_L_LV_Bar_Case = createActor(G.In_Text.Set[67], 190, 171, LAYER_BAR)
            A.Shot_L_LV_Bar = createActor(G.In_Text.Set[68], 191, 171, LAYER_BAR)
            local r2_184 = save.ApplicationLV
            local r2_185 = save.Setting
            if r2_184[r2_185[3]] == 1 then
                addMover(A.Shot_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[3]] / ApplicationLv2Exp[save.Setting[3]], 1)
            else
                local r2_186 = save.ApplicationLV
                local r2_187 = save.Setting
                if r2_186[r2_187[3]] == 2 then
                    addMover(A.Shot_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[3]] / ApplicationLv3Exp[save.Setting[3]], 1)
                else
                    addMover(A.Shot_L_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                end
            end
        end
        A.Charge_L = createActor(G.In_Name.Set[save.Setting[4]], 215, 198, LAYER_TEXT)
        A.Charge_L_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[save.Setting[4]]], 178, 212, LAYER_TEXT)
        A.Charge_L_LV_Bar_Case = createActor(G.In_Text.Set[67], 190, 211, LAYER_BAR)
        A.Charge_L_LV_Bar = createActor(G.In_Text.Set[68], 191, 211, LAYER_BAR)
        local r2_188 = save.ApplicationLV
        local r2_189 = save.Setting
        if r2_188[r2_189[4]] == 1 then
            addMover(A.Charge_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[4]] / ApplicationLv2Exp[save.Setting[4]], 1)
        else
            local r2_190 = save.ApplicationLV
            local r2_191 = save.Setting
            if r2_190[r2_191[4]] == 2 then
                addMover(A.Charge_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[4]] / ApplicationLv3Exp[save.Setting[4]], 1)
            else
                addMover(A.Charge_L_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
            end
        end
        local r2_192 = save.Setting[5]
        if r2_192 >= 161 then
            if save.Setting[5] == 161 then
                A.Custom1_L = createActor(G.In_Name.Set[201], 215, 253, LAYER_TEXT)
            else
                A.Custom1_L = createActor(G.In_Name.Set[save.Setting[5]], 215, 253, LAYER_TEXT)
            end
        end
        local r2_193 = save.Setting[6]
        if r2_193 >= 161 then
            if save.Setting[6] == 161 then
                A.Custom2_L = createActor(G.In_Name.Set[201], 215, 293, LAYER_TEXT)
            else
                A.Custom2_L = createActor(G.In_Name.Set[save.Setting[6]], 215, 293, LAYER_TEXT)
            end
        end
        A.Wepon_R = createActor(G.In_Text.Set[38], 403, 70, LAYER_TEXT)
        j = 0
        for r2_194 = applitype[1], applitype[2] do
            if save.Getapplication[r2_194] == 1 then
                RightAppliNum[j + 1] = r2_194
                if j <= 5 then
                    A.Appli_R = createActor(G.In_Name.Set[r2_194], 405, 103 + 40 * j, LAYER_RIGHTSET)
                    if ApplicationLockHoming[r2_194] == 1 then
                        A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 84 + 40 * j, LAYER_RIGHTSET)
                    elseif ApplicationLockHoming[r2_194] == 2 then
                        A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 84 + 40 * j, LAYER_RIGHTSET)
                    elseif ApplicationLockHoming[r2_194] == 3 then
                        A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 84 + 40 * j, LAYER_RIGHTSET)
                        A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 84 + 40 * j, LAYER_RIGHTSET)
                    end
                    A.Bar_R = createActor(G.In_Bar.M_Thunder_Gray, 476, 105 + 40 * j, LAYER_RIGHTSET)
                    A.Appli_R_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[r2_194]], 504, 96 + 40 * j, LAYER_RIGHTSET)
                    A.Appli_R_LV_Bar_Case = createActor(G.In_Text.Set[67], 515, 96 + 40 * j, LAYER_RIGHTSET)
                    A.Appli_R_LV_Bar = createActor(G.In_Text.Set[68], 516, 96 + 40 * j, LAYER_RIGHTSET)
                    if save.ApplicationLV[r2_194] == 1 then
                        local r2_195 = MOVER_SETZOOM
                        addMover(A.Appli_R_LV_Bar, -1, 1, r2_195, save.ApplicationEX[r2_194] / ApplicationLv2Exp[r2_194], 1)
                    elseif save.ApplicationLV[r2_194] == 2 then
                        local r2_196 = MOVER_SETZOOM
                        addMover(A.Appli_R_LV_Bar, -1, 1, r2_196, save.ApplicationEX[r2_194] / ApplicationLv3Exp[r2_194], 1)
                    else
                        addMover(A.Appli_R_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                    end
                    if ChoisDeep1 == 1 and (save.Setting[5] == 162 or save.Setting[6] == 162) then
                        if save.AddSetting_B[1] == r2_194 then
                            A.Icon_Bcommand1 = createActor(G.In_Command.set[3], 331, 98 + 40 * j, LAYER_RIGHTSET)
                        end
                        if save.AddSetting_B[2] == r2_194 then
                            A.Icon_Bcommand2 = createActor(G.In_Command.set[4], 331, 98 + 40 * j, LAYER_RIGHTSET)
                        end
                        if save.AddSetting_B[3] == r2_194 then
                            A.Icon_Bcommand3 = createActor(G.In_Command.set[5], 331, 98 + 40 * j, LAYER_RIGHTSET)
                        end
                        if save.AddSetting_B[4] == r2_194 then
                            A.Icon_Bcommand4 = createActor(G.In_Command.set[6], 331, 98 + 40 * j, LAYER_RIGHTSET)
                        end
                    end
                    A.Appli_R_Enelgy = createActor(G.In_Text.Set[56], 524, 104 + 40 * j, LAYER_RIGHTSET)
                    if r2_194 == 140 then
                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[100], 560, 104 + 40 * j, LAYER_RIGHTSET)
                    else
                        local r2_197 = ApplicationEnergy[r2_194]
                        Enelgy_A = r2_197 % 10
                        local r2_198 = math.floor
                        local r2_199 = ApplicationEnergy[r2_194]
                        Enelgy_B = r2_198(r2_199 / 10) % 10
                        local r2_200 = math.floor
                        local r2_201 = ApplicationEnergy[r2_194]
                        Enelgy_C = r2_200(r2_201 / 100) % 10
                        local r2_202 = math.floor
                        local r2_203 = ApplicationEnergy[r2_194]
                        Enelgy_D = r2_202(r2_203 / 1000) % 10
                        EnelgyDigit = 4
                        if Enelgy_D == 0 then
                            EnelgyDigit = 3
                            if Enelgy_C == 0 then
                                EnelgyDigit = 2
                                if Enelgy_B == 0 then
                                    EnelgyDigit = 1
                                end
                            end
                        end
                        if EnelgyDigit == 1 then
                            A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 550, 104 + 40 * j, LAYER_RIGHTSET)
                        elseif EnelgyDigit == 2 then
                            A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 560, 104 + 40 * j, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 550, 104 + 40 * j, LAYER_RIGHTSET)
                        elseif EnelgyDigit == 3 then
                            A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 570, 104 + 40 * j, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 560, 104 + 40 * j, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 550, 104 + 40 * j, LAYER_RIGHTSET)
                        elseif EnelgyDigit == 4 then
                            A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 580, 104 + 40 * j, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 570, 104 + 40 * j, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 560, 104 + 40 * j, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_D = createActor(G.In_Text.Set[57 + Enelgy_D], 550, 104 + 40 * j, LAYER_RIGHTSET)
                        end
                    end
                end
                j = j + 1
            end
        end
        A.appli_U = createActor(G.In_Name.Set[save.Setting[1]], 265, 343, LAYER_TEXT)
        if save.Setting[5] == 162 or save.Setting[6] == 162 then
            local r2_204 = MOVER_SETFACE
            addMover(A.appli_U, -1, 1, r2_204, G.In_Name.Set[162])
        end
        A.message = createActor(G.Apmessage, 425, 435, LAYER_TEXT)
        if save.Setting[5] == 162 or save.Setting[6] == 162 then
            text_apmessage(162)
        else
            text_apmessage(save.Setting[1])
        end
        message = 0
        if save.Setting[5] == 162 or save.Setting[6] == 162 then
            A.Picture = createActor(G.In_Picture_Setup.set[162], 103, 401, LAYER_TEXT)
        else
            A.Picture = createActor(G.In_Picture_Setup.set[save.Setting[1]], 103, 401, LAYER_TEXT)
        end
        AfterChois = 4
    end
    if TitleChois == 2 and AfterChois == 4 then
        timer = timer + 1
    end
    if TitleChois == 2 and AfterChois == 4 then
        local r2_205 = timer
        if r2_205 >= 5 then
            if BUTTON_UPtime == 1 then
                playSound(S.Titleselect)
                if ChoisDeep1 == 1 then
                    ChoisDeep1 = 6
                    MoveBlueDeep1 = MoveBlueDeep1 + 210
                elseif ChoisDeep1 == 5 then
                    ChoisDeep1 = ChoisDeep1 - 1
                    MoveBlueDeep1 = MoveBlueDeep1 - 50
                else
                    ChoisDeep1 = ChoisDeep1 - 1
                    MoveBlueDeep1 = MoveBlueDeep1 - 40
                end
            end
            BUTTON_DOWNtime = getJoyPressCount(BUTTON_DOWN)
            if BUTTON_DOWNtime == 1 then
                playSound(S.Titleselect)
                if ChoisDeep1 == 6 then
                    ChoisDeep1 = 1
                    MoveBlueDeep1 = MoveBlueDeep1 - 210
                elseif ChoisDeep1 == 4 then
                    ChoisDeep1 = ChoisDeep1 + 1
                    MoveBlueDeep1 = MoveBlueDeep1 + 50
                else
                    ChoisDeep1 = ChoisDeep1 + 1
                    MoveBlueDeep1 = MoveBlueDeep1 + 40
                end
            end
            local r2_206 = MoveBlueDeep1
            if r2_206 > 0 then
                y = getY(A.Bar_Blue_L)
                addMover(A.Bar_Blue_L, -1, 1, MOVER_SETPOSITION, 159, y + 10)
                MoveBlueDeep1 = MoveBlueDeep1 - 10
            end
            if MoveBlueDeep1 < 0 then
                y = getY(A.Bar_Blue_L)
                addMover(A.Bar_Blue_L, -1, 1, MOVER_SETPOSITION, 159, y - 10)
                MoveBlueDeep1 = MoveBlueDeep1 + 10
            end
            if ChoisDeep1 ~= ChoisDeep1Former then
                local r2_207 = MOVER_SETFACE
                addMover(A.appli_U, -1, 1, r2_207, G.In_Name.Set[save.Setting[ChoisDeep1]])
                if ChoisDeep1 == 1 then
                    if save.Setting[5] == 162 or save.Setting[6] == 162 then
                        local r2_208 = MOVER_SETFACE
                        addMover(A.appli_U, -1, 1, r2_208, G.In_Name.Set[162])
                    end
                elseif ChoisDeep1 == 3 and (save.Setting[5] == 163 or save.Setting[6] == 163) then
                    local r2_209 = MOVER_SETFACE
                    addMover(A.appli_U, -1, 1, r2_209, G.In_Name.Set[163])
                end
                text_apmessage(save.Setting[ChoisDeep1])
                if ChoisDeep1 == 1 then
                    if save.Setting[5] == 162 or save.Setting[6] == 162 then
                        text_apmessage(162)
                    end
                elseif ChoisDeep1 == 3 and (save.Setting[5] == 163 or save.Setting[6] == 163) then
                    text_apmessage(163)
                end
                local r2_210 = MOVER_SETFACE
                addMover(A.Picture, -1, 1, r2_210, G.In_Picture_Setup.set[save.Setting[ChoisDeep1]])
                if ChoisDeep1 == 1 then
                    if save.Setting[5] == 162 or save.Setting[6] == 162 then
                        local r2_211 = MOVER_SETFACE
                        addMover(A.Picture, -1, 1, r2_211, G.In_Picture_Setup.set[162])
                    end
                elseif ChoisDeep1 == 3 and (save.Setting[5] == 163 or save.Setting[6] == 163) then
                    local r2_212 = MOVER_SETFACE
                    addMover(A.Picture, -1, 1, r2_212, G.In_Picture_Setup.set[163])
                end
                if ChoisDeep1 == 1 then
                    local r2_213 = MOVER_SETFACE
                    addMover(A.Bar_Left1, -1, 1, r2_213, G.In_Bar.M_Hook[1])
                end
                if ChoisDeep1 == 2 then
                    local r2_214 = MOVER_SETFACE
                    addMover(A.Bar_Left2, -1, 1, r2_214, G.In_Bar.M_Hook[1])
                end
                if ChoisDeep1 == 3 then
                    local r2_215 = MOVER_SETFACE
                    addMover(A.Bar_Left3, -1, 1, r2_215, G.In_Bar.M_Hook[1])
                end
                if ChoisDeep1 == 4 then
                    local r2_216 = MOVER_SETFACE
                    addMover(A.Bar_Left4, -1, 1, r2_216, G.In_Bar.M_Hook[1])
                end
                if ChoisDeep1 == 5 then
                    local r2_217 = MOVER_SETFACE
                    addMover(A.Bar_Left5, -1, 1, r2_217, G.In_Bar.M[1])
                end
                if ChoisDeep1 == 6 then
                    local r2_218 = MOVER_SETFACE
                    addMover(A.Bar_Left6, -1, 1, r2_218, G.In_Bar.M[1])
                end
                if ChoisDeep1Former == 1 then
                    local r2_219 = MOVER_SETFACE
                    addMover(A.Bar_Left1, -1, 1, r2_219, G.In_Bar.M_Hook_Gray)
                end
                if ChoisDeep1Former == 2 then
                    local r2_220 = MOVER_SETFACE
                    addMover(A.Bar_Left2, -1, 1, r2_220, G.In_Bar.M_Hook_Gray)
                end
                if ChoisDeep1Former == 3 then
                    local r2_221 = MOVER_SETFACE
                    addMover(A.Bar_Left3, -1, 1, r2_221, G.In_Bar.M_Hook_Gray)
                end
                if ChoisDeep1Former == 4 then
                    local r2_222 = MOVER_SETFACE
                    addMover(A.Bar_Left4, -1, 1, r2_222, G.In_Bar.M_Hook_Gray)
                end
                if ChoisDeep1Former == 5 then
                    local r2_223 = MOVER_SETFACE
                    addMover(A.Bar_Left5, -1, 1, r2_223, G.In_Bar.M_Gray)
                end
                if ChoisDeep1Former == 6 then
                    local r2_224 = MOVER_SETFACE
                    addMover(A.Bar_Left6, -1, 1, r2_224, G.In_Bar.M_Gray)
                end
                ChoisDeep1Former = ChoisDeep1
                for r2_225, r2_226 in pairs(iLayerActors(LAYER_RIGHTSET)) do
                    vanish(r2_226)
                end
                local r2_227 = MOVER_SETFACE
                addMover(A.Wepon_R, -1, 1, r2_227, G.In_Text.Set[37 + ChoisDeep1])
                RightAppliNum = {}
                j = 0
                local r2_228 = applitype[ChoisDeep1 * 2 - 1]
                for r2_229 = r2_228, applitype[ChoisDeep1 * 2] do
                    if save.Getapplication[r2_229] == 1 then
                        RightAppliNum[j + 1] = r2_229
                        if j <= 5 then
                            A.Appli_R = createActor(G.In_Name.Set[r2_229], 405, 103 + 40 * j, LAYER_RIGHTSET)
                            if ApplicationLockHoming[r2_229] == 1 then
                                A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 84 + 40 * j, LAYER_RIGHTSET)
                            elseif ApplicationLockHoming[r2_229] == 2 then
                                A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 84 + 40 * j, LAYER_RIGHTSET)
                            elseif ApplicationLockHoming[r2_229] == 3 then
                                A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 84 + 40 * j, LAYER_RIGHTSET)
                                A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 84 + 40 * j, LAYER_RIGHTSET)
                            end
                            A.Bar_R = createActor(G.In_Bar.M_Thunder_Gray, 476, 105 + 40 * j, LAYER_RIGHTSET)
                            if ChoisDeep1 <= 4 then
                                A.Appli_R_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[r2_229]], 504, 96 + 40 * j, LAYER_RIGHTSET)
                                A.Appli_R_LV_Bar_Case = createActor(G.In_Text.Set[67], 515, 96 + 40 * j, LAYER_RIGHTSET)
                                A.Blade_R_LV_Bar = createActor(G.In_Text.Set[68], 516, 96 + 40 * j, LAYER_RIGHTSET)
                                if save.ApplicationLV[r2_229] == 1 then
                                    local r2_230 = MOVER_SETZOOM
                                    addMover(A.Blade_R_LV_Bar, -1, 1, r2_230, save.ApplicationEX[r2_229] / ApplicationLv2Exp[r2_229], 1)
                                elseif save.ApplicationLV[r2_229] == 2 then
                                    local r2_231 = MOVER_SETZOOM
                                    addMover(A.Blade_R_LV_Bar, -1, 1, r2_231, save.ApplicationEX[r2_229] / ApplicationLv3Exp[r2_229], 1)
                                else
                                    addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                                end
                                if ChoisDeep1 == 1 and (save.Setting[5] == 162 or save.Setting[6] == 162) then
                                    if save.AddSetting_B[1] == r2_229 then
                                        A.Icon_Bcommand1 = createActor(G.In_Command.set[3], 331, 98 + 40 * j, LAYER_RIGHTSET)
                                    end
                                    if save.AddSetting_B[2] == r2_229 then
                                        A.Icon_Bcommand2 = createActor(G.In_Command.set[4], 331, 98 + 40 * j, LAYER_RIGHTSET)
                                    end
                                    if save.AddSetting_B[3] == r2_229 then
                                        A.Icon_Bcommand3 = createActor(G.In_Command.set[5], 331, 98 + 40 * j, LAYER_RIGHTSET)
                                    end
                                    if save.AddSetting_B[4] == r2_229 then
                                        A.Icon_Bcommand4 = createActor(G.In_Command.set[6], 331, 98 + 40 * j, LAYER_RIGHTSET)
                                    end
                                end
                                if ChoisDeep1 == 3 and (save.Setting[5] == 163 or save.Setting[6] == 163) then
                                    if save.AddSetting_S[1] == r2_229 then
                                        A.Icon_Scommand1 = createActor(G.In_Command.set[7], 331, 98 + 40 * j, LAYER_RIGHTSET)
                                    end
                                    if save.AddSetting_S[2] == r2_229 then
                                        A.Icon_Scommand2 = createActor(G.In_Command.set[8], 331, 98 + 40 * j, LAYER_RIGHTSET)
                                    end
                                    if save.AddSetting_S[3] == r2_229 then
                                        A.Icon_Scommand3 = createActor(G.In_Command.set[9], 331, 98 + 40 * j, LAYER_RIGHTSET)
                                    end
                                    if save.AddSetting_S[4] == r2_229 then
                                        A.Icon_Scommand4 = createActor(G.In_Command.set[10], 331, 98 + 40 * j, LAYER_RIGHTSET)
                                    end
                                end
                                A.Appli_R_Enelgy = createActor(G.In_Text.Set[56], 524, 104 + 40 * j, LAYER_RIGHTSET)
                                if r2_229 == 140 then
                                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[100], 560, 104 + 40 * j, LAYER_RIGHTSET)
                                else
                                    local r2_232 = ApplicationEnergy[r2_229]
                                    Enelgy_A = r2_232 % 10
                                    local r2_233 = math.floor
                                    local r2_234 = ApplicationEnergy[r2_229]
                                    Enelgy_B = r2_233(r2_234 / 10) % 10
                                    local r2_235 = math.floor
                                    local r2_236 = ApplicationEnergy[r2_229]
                                    Enelgy_C = r2_235(r2_236 / 100) % 10
                                    local r2_237 = math.floor
                                    local r2_238 = ApplicationEnergy[r2_229]
                                    Enelgy_D = r2_237(r2_238 / 1000) % 10
                                    EnelgyDigit = 4
                                    if Enelgy_D == 0 then
                                        EnelgyDigit = 3
                                        if Enelgy_C == 0 then
                                            EnelgyDigit = 2
                                            if Enelgy_B == 0 then
                                                EnelgyDigit = 1
                                            end
                                        end
                                    end
                                    if EnelgyDigit == 1 then
                                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 550, 104 + 40 * j, LAYER_RIGHTSET)
                                    elseif EnelgyDigit == 2 then
                                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 560, 104 + 40 * j, LAYER_RIGHTSET)
                                        A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 550, 104 + 40 * j, LAYER_RIGHTSET)
                                    elseif EnelgyDigit == 3 then
                                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 570, 104 + 40 * j, LAYER_RIGHTSET)
                                        A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 560, 104 + 40 * j, LAYER_RIGHTSET)
                                        A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 550, 104 + 40 * j, LAYER_RIGHTSET)
                                    elseif EnelgyDigit == 4 then
                                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 580, 104 + 40 * j, LAYER_RIGHTSET)
                                        A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 570, 104 + 40 * j, LAYER_RIGHTSET)
                                        A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 560, 104 + 40 * j, LAYER_RIGHTSET)
                                        A.Appli_R_Enelgy_D = createActor(G.In_Text.Set[57 + Enelgy_D], 550, 104 + 40 * j, LAYER_RIGHTSET)
                                    end
                                end
                            end
                        end
                        j = j + 1
                    end
                end
            end
            if BUTTON_TRIGAtime == 1 then
                playSound(S.Lockon)
                BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
                if ChoisDeep1 == 1 and (save.Setting[5] == 162 or save.Setting[6] == 162) then
                    AfterChois = 7
                elseif ChoisDeep1 == 3 and (save.Setting[5] == 163 or save.Setting[6] == 163) then
                    AfterChois = 9
                else
                    A.Bar_Blue_R = createActor(G.In_Bar.Blue_Short, 479, 100, LAYER_BAR_BLUE)
                    addMover(A.Bar_Blue_R, -1, 1, MOVER_SETZOOM, 1, 1.2)
                    AfterChois = 5
                end
                local r2_239 = ChoisDeep1 == 1 and 1 or ChoisDeep1 == 2 and 41 or ChoisDeep1 == 3 and 81 or ChoisDeep1 == 4 and 121 or (ChoisDeep1 == 5 or ChoisDeep1 == 6) and 161 or 1
                local r2_240 = MOVER_SETFACE
                addMover(A.appli_U, -1, 1, r2_240, G.In_Name.Set[r2_239])
                text_apmessage(r2_239)
                local r2_241 = MOVER_SETFACE
                addMover(A.Picture, -1, 1, r2_241, G.In_Picture_Setup.set[r2_239])
                for r2_242 = 1, 4 do
                    if isAlive(A.AddAppPic[r2_242]) then
                        vanish(A.AddAppPic[r2_242])
                        A.AddAppPic[r2_242] = nil
                    end
                end
                for r2_243, r2_244 in pairs(iLayerActors(LAYER_RIGHTSET)) do
                    vanish(r2_244)
                end
                local r2_245 = MOVER_SETFACE
                addMover(A.Wepon_R, -1, 1, r2_245, G.In_Text.Set[37 + ChoisDeep1])
                RightAppliNum = {}
                j = 0
                local r2_246 = applitype[ChoisDeep1 * 2 - 1]
                for r2_247 = r2_246, applitype[ChoisDeep1 * 2] do
                    if save.Getapplication[r2_247] == 1 then
                        RightAppliNum[j + 1] = r2_247
                        if j <= 5 then
                            A.Appli_R = createActor(G.In_Name.Set[r2_247], 405, 103 + 40 * j, LAYER_RIGHTSET)
                            if ApplicationLockHoming[r2_247] == 1 then
                                A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 84 + 40 * j, LAYER_RIGHTSET)
                            elseif ApplicationLockHoming[r2_247] == 2 then
                                A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 84 + 40 * j, LAYER_RIGHTSET)
                            elseif ApplicationLockHoming[r2_247] == 3 then
                                A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 84 + 40 * j, LAYER_RIGHTSET)
                                A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 84 + 40 * j, LAYER_RIGHTSET)
                            end
                            A.Bar_R = createActor(G.In_Bar.M_Thunder_Gray, 476, 105 + 40 * j, LAYER_RIGHTSET)
                            if ChoisDeep1 <= 4 then
                                A.Appli_R_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[r2_247]], 504, 96 + 40 * j, LAYER_RIGHTSET)
                                A.Appli_R_LV_Bar_Case = createActor(G.In_Text.Set[67], 515, 96 + 40 * j, LAYER_RIGHTSET)
                                A.Blade_R_LV_Bar = createActor(G.In_Text.Set[68], 516, 96 + 40 * j, LAYER_RIGHTSET)
                                if save.ApplicationLV[r2_247] == 1 then
                                    local r2_248 = MOVER_SETZOOM
                                    addMover(A.Blade_R_LV_Bar, -1, 1, r2_248, save.ApplicationEX[r2_247] / ApplicationLv2Exp[r2_247], 1)
                                elseif save.ApplicationLV[r2_247] == 2 then
                                    local r2_249 = MOVER_SETZOOM
                                    addMover(A.Blade_R_LV_Bar, -1, 1, r2_249, save.ApplicationEX[r2_247] / ApplicationLv3Exp[r2_247], 1)
                                else
                                    addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                                end
                                if ChoisDeep1 == 1 and (save.Setting[5] == 162 or save.Setting[6] == 162) then
                                    if save.AddSetting_B[1] == r2_247 then
                                        A.Icon_Bcommand1 = createActor(G.In_Command.set[3], 331, 98 + 40 * j, LAYER_RIGHTSET)
                                    end
                                    if save.AddSetting_B[2] == r2_247 then
                                        A.Icon_Bcommand2 = createActor(G.In_Command.set[4], 331, 98 + 40 * j, LAYER_RIGHTSET)
                                    end
                                    if save.AddSetting_B[3] == r2_247 then
                                        A.Icon_Bcommand3 = createActor(G.In_Command.set[5], 331, 98 + 40 * j, LAYER_RIGHTSET)
                                    end
                                    if save.AddSetting_B[4] == r2_247 then
                                        A.Icon_Bcommand4 = createActor(G.In_Command.set[6], 331, 98 + 40 * j, LAYER_RIGHTSET)
                                    end
                                end
                                if ChoisDeep1 == 3 and (save.Setting[5] == 163 or save.Setting[6] == 163) then
                                    if save.AddSetting_S[1] == r2_247 then
                                        A.Icon_Scommand1 = createActor(G.In_Command.set[7], 331, 98 + 40 * j, LAYER_RIGHTSET)
                                    end
                                    if save.AddSetting_S[2] == r2_247 then
                                        A.Icon_Scommand2 = createActor(G.In_Command.set[8], 331, 98 + 40 * j, LAYER_RIGHTSET)
                                    end
                                    if save.AddSetting_S[3] == r2_247 then
                                        A.Icon_Scommand3 = createActor(G.In_Command.set[9], 331, 98 + 40 * j, LAYER_RIGHTSET)
                                    end
                                    if save.AddSetting_S[4] == r2_247 then
                                        A.Icon_Scommand4 = createActor(G.In_Command.set[10], 331, 98 + 40 * j, LAYER_RIGHTSET)
                                    end
                                end
                                A.Appli_R_Enelgy = createActor(G.In_Text.Set[56], 524, 104 + 40 * j, LAYER_RIGHTSET)
                                if r2_247 == 140 then
                                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[100], 560, 104 + 40 * j, LAYER_RIGHTSET)
                                else
                                    local r2_250 = ApplicationEnergy[r2_247]
                                    Enelgy_A = r2_250 % 10
                                    local r2_251 = math.floor
                                    local r2_252 = ApplicationEnergy[r2_247]
                                    Enelgy_B = r2_251(r2_252 / 10) % 10
                                    local r2_253 = math.floor
                                    local r2_254 = ApplicationEnergy[r2_247]
                                    Enelgy_C = r2_253(r2_254 / 100) % 10
                                    local r2_255 = math.floor
                                    local r2_256 = ApplicationEnergy[r2_247]
                                    Enelgy_D = r2_255(r2_256 / 1000) % 10
                                    EnelgyDigit = 4
                                    if Enelgy_D == 0 then
                                        EnelgyDigit = 3
                                        if Enelgy_C == 0 then
                                            EnelgyDigit = 2
                                            if Enelgy_B == 0 then
                                                EnelgyDigit = 1
                                            end
                                        end
                                    end
                                    if EnelgyDigit == 1 then
                                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 550, 104 + 40 * j, LAYER_RIGHTSET)
                                    elseif EnelgyDigit == 2 then
                                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 560, 104 + 40 * j, LAYER_RIGHTSET)
                                        A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 550, 104 + 40 * j, LAYER_RIGHTSET)
                                    elseif EnelgyDigit == 3 then
                                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 570, 104 + 40 * j, LAYER_RIGHTSET)
                                        A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 560, 104 + 40 * j, LAYER_RIGHTSET)
                                        A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 550, 104 + 40 * j, LAYER_RIGHTSET)
                                    elseif EnelgyDigit == 4 then
                                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 580, 104 + 40 * j, LAYER_RIGHTSET)
                                        A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 570, 104 + 40 * j, LAYER_RIGHTSET)
                                        A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 560, 104 + 40 * j, LAYER_RIGHTSET)
                                        A.Appli_R_Enelgy_D = createActor(G.In_Text.Set[57 + Enelgy_D], 550, 104 + 40 * j, LAYER_RIGHTSET)
                                    end
                                end
                            end
                        end
                        j = j + 1
                    end
                end
            end
            if BUTTON_TRIGBtime == 1 then
                playSound(S.Cansel)
                timer = 1
                AfterChois = 6
                for r2_257, r2_258 in pairs(iLayerActors(LAYER_TEXT)) do
                    vanish(r2_258)
                end
                for r2_259, r2_260 in pairs(iLayerActors(LAYER_BAR)) do
                    vanish(r2_260)
                end
                for r2_261, r2_262 in pairs(iLayerActors(LAYER_RIGHTSET)) do
                    vanish(r2_262)
                end
            end
            if TitleChois == 2 and AfterChois == 4 then
                if ChoisDeep1 == 1 then
                    local r2_263, r2_264 = nil, nil
                    local r2_265 = r2_263
                    for r2_266 = 2, 4 do
                        local r2_267
                        if r2_266 == 2 then
                            r2_267 = A.Icon_Bcommand2
                        elseif r2_266 == 3 then
                            r2_267 = A.Icon_Bcommand3
                        elseif r2_266 == 4 then
                            r2_267 = A.Icon_Bcommand4
                        else
                            r2_267 = r2_265
                        end
                        if isAlive(r2_267) then
                            for r2_268 = 1, r2_266 - 1 do
                                local r2_269 = save.AddSetting_B[r2_266]
                                local r2_270 = save.AddSetting_B[r2_268]
                                if r2_269 == r2_270 then
                                    local r2_271
                                    if r2_268 == 1 then
                                        r2_271 = A.Icon_Bcommand1
                                    elseif r2_268 == 2 then
                                        r2_271 = A.Icon_Bcommand2
                                    elseif r2_268 == 3 then
                                        r2_271 = A.Icon_Bcommand3
                                    else
                                        r2_271 = r2_271
                                    end
                                    local r2_272 = MOVER_SETPOS
                                    local r2_273 = getX(r2_271) - 3
                                    local r2_274 = getY(r2_271)
                                    addMover(r2_267, -1, 1, r2_272, r2_273, r2_274 - 4)
                                end
                            end
                        end
                    end
                end
                if ChoisDeep1 == 1 then
                    if save.Setting[5] == 162 or save.Setting[6] == 162 then
                        local r2_275, r2_276 = 0.5, 0
                        for r2_277 = 1, 4 do
                            if A.AddAppPic[r2_277] == nil then
                                local r2_278 = save.AddSetting_B[r2_277]
                                if r2_278 > 0 then
                                    A.AddAppPic[r2_277] = createActor(G.In_Picture_Setup.set[save.AddSetting_B[r2_277]], 103, 401, LAYER_TEXT)
                                    addMover(A.AddAppPic[r2_277], -1, 1, MOVER_SETZOOM, r2_275, r2_275)
                                    if r2_277 == 1 then
                                        addMover(A.AddAppPic[r2_277], -1, 1, MOVER_SETPOS, 103 + r2_276 + 80 * r2_275, 401 + r2_276 - 70 * r2_275)
                                    elseif r2_277 == 2 then
                                        addMover(A.AddAppPic[r2_277], -1, 1, MOVER_SETPOS, 103 - r2_276 - 80 * r2_275, 401 - r2_276 + 70 * r2_275)
                                    elseif r2_277 == 3 then
                                        addMover(A.AddAppPic[r2_277], -1, 1, MOVER_SETPOS, 103 + r2_276 - 80 * r2_275, 401 - r2_276 - 70 * r2_275)
                                    elseif r2_277 == 4 then
                                        addMover(A.AddAppPic[r2_277], -1, 1, MOVER_SETPOS, 103 - r2_276 + 80 * r2_275, 401 + r2_276 + 70 * r2_275)
                                    end
                                end
                            end
                        end
                    end
                elseif ChoisDeep1 ~= 3 and (save.Setting[5] == 162 or save.Setting[6] == 162) then
                    for r2_279 = 1, 4 do
                        if isAlive(A.AddAppPic[r2_279]) then
                            vanish(A.AddAppPic[r2_279])
                            A.AddAppPic[r2_279] = nil
                        end
                    end
                end
                if ChoisDeep1 == 3 then
                    local r2_280, r2_281 = nil, nil
                    local r2_282 = r2_280
                    for r2_283 = 2, 4 do
                        local r2_284
                        if r2_283 == 2 then
                            r2_284 = A.Icon_Scommand2
                        elseif r2_283 == 3 then
                            r2_284 = A.Icon_Scommand3
                        elseif r2_283 == 4 then
                            r2_284 = A.Icon_Scommand4
                        else
                            r2_284 = r2_282
                        end
                        if isAlive(r2_284) then
                            for r2_285 = 1, r2_283 - 1 do
                                local r2_286 = save.AddSetting_S[r2_283]
                                local r2_287 = save.AddSetting_S[r2_285]
                                if r2_286 == r2_287 then
                                    local r2_288
                                    if r2_285 == 1 then
                                        r2_288 = A.Icon_Scommand1
                                    elseif r2_285 == 2 then
                                        r2_288 = A.Icon_Scommand2
                                    elseif r2_285 == 3 then
                                        r2_288 = A.Icon_Scommand3
                                    else
                                        r2_288 = r2_288
                                    end
                                    local r2_289 = MOVER_SETPOS
                                    local r2_290 = getX(r2_288) - 3
                                    local r2_291 = getY(r2_288)
                                    addMover(r2_284, -1, 1, r2_289, r2_290, r2_291 - 4)
                                end
                            end
                        end
                    end
                end
                if ChoisDeep1 == 3 then
                    if save.Setting[5] == 163 or save.Setting[6] == 163 then
                        local r2_292, r2_293 = 0.5, 0
                        for r2_294 = 1, 4 do
                            if A.AddAppPic[r2_294] == nil then
                                local r2_295 = save.AddSetting_S[r2_294]
                                if r2_295 > 0 then
                                    A.AddAppPic[r2_294] = createActor(G.In_Picture_Setup.set[save.AddSetting_S[r2_294]], 103, 401, LAYER_TEXT)
                                    addMover(A.AddAppPic[r2_294], -1, 1, MOVER_SETZOOM, r2_292, r2_292)
                                    if r2_294 == 1 then
                                        addMover(A.AddAppPic[r2_294], -1, 1, MOVER_SETPOS, 103 + r2_293 + 80 * r2_292, 401 + r2_293 - 70 * r2_292)
                                    elseif r2_294 == 2 then
                                        addMover(A.AddAppPic[r2_294], -1, 1, MOVER_SETPOS, 103 - r2_293 - 80 * r2_292, 401 - r2_293 + 70 * r2_292)
                                    elseif r2_294 == 3 then
                                        addMover(A.AddAppPic[r2_294], -1, 1, MOVER_SETPOS, 103 + r2_293 - 80 * r2_292, 401 - r2_293 - 70 * r2_292)
                                    elseif r2_294 == 4 then
                                        addMover(A.AddAppPic[r2_294], -1, 1, MOVER_SETPOS, 103 - r2_293 + 80 * r2_292, 401 + r2_293 + 70 * r2_292)
                                    end
                                end
                            end
                        end
                    end
                elseif ChoisDeep1 ~= 1 and (save.Setting[5] == 163 or save.Setting[6] == 163) then
                    for r2_296 = 1, 4 do
                        if isAlive(A.AddAppPic[r2_296]) then
                            vanish(A.AddAppPic[r2_296])
                            A.AddAppPic[r2_296] = nil
                        end
                    end
                end
            end
        end
    end
    if TitleChois == 2 and AfterChois == 5 then
        if BUTTON_UPtime == 1 then
            playSound(S.Titleselect)
            if ChoisDeep2 ~= 1 then
                if ChoisDeep2 == MoveAllDeep2Num + 1 then
                    MoveAllDeep2 = MoveAllDeep2 - 40
                    ChoisDeep2 = ChoisDeep2 - 1
                    MoveAllDeep2Num = MoveAllDeep2Num - 1
                else
                    ChoisDeep2 = ChoisDeep2 - 1
                    MoveBlueDeep2 = MoveBlueDeep2 - 40
                end
            end
        end
        BUTTON_DOWNtime = getJoyPressCount(BUTTON_DOWN)
        if BUTTON_DOWNtime == 1 then
            playSound(S.Titleselect)
            if ChoisDeep2 ~= j then
                local r2_297 = j
                if r2_297 > 5 and ChoisDeep2 == MoveAllDeep2Num + 6 then
                    MoveAllDeep2 = MoveAllDeep2 + 40
                    ChoisDeep2 = ChoisDeep2 + 1
                    MoveAllDeep2Num = MoveAllDeep2Num + 1
                else
                    ChoisDeep2 = ChoisDeep2 + 1
                    MoveBlueDeep2 = MoveBlueDeep2 + 40
                end
            end
        end
        local r2_298 = MoveBlueDeep2
        if r2_298 > 0 then
            y = getY(A.Bar_Blue_R)
            addMover(A.Bar_Blue_R, -1, 1, MOVER_SETPOSITION, 479, y + 10)
            MoveBlueDeep2 = MoveBlueDeep2 - 10
        end
        if MoveBlueDeep2 < 0 then
            y = getY(A.Bar_Blue_R)
            addMover(A.Bar_Blue_R, -1, 1, MOVER_SETPOSITION, 479, y - 10)
            MoveBlueDeep2 = MoveBlueDeep2 + 10
        end
        if MoveAllDeep2 < 0 then
            for r2_299, r2_300 in pairs(iLayerActors(LAYER_RIGHTSET)) do
                y = getY(r2_300)
                x = getX(r2_300)
                addMover(r2_300, -1, 1, MOVER_SETPOSITION, x, y + 10)
                local r2_301 = y
                if r2_301 > 310 then
                    vanish(r2_300)
                end
            end
            MoveAllDeep2 = MoveAllDeep2 + 10
            local r2_302 = MoveAllDeep2
            if r2_302 >= 0 then
                A.Appli_R = createActor(G.In_Name.Set[RightAppliNum[ChoisDeep2]], 405, 103, LAYER_RIGHTSET)
                if ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 1 then
                    A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 84, LAYER_RIGHTSET)
                elseif ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 2 then
                    A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 84, LAYER_RIGHTSET)
                elseif ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 3 then
                    A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 84, LAYER_RIGHTSET)
                    A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 84, LAYER_RIGHTSET)
                end
                A.Bar_R = createActor(G.In_Bar.M_Thunder_Gray, 476, 105, LAYER_RIGHTSET)
                if ChoisDeep1 <= 4 then
                    A.Appli_R_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[RightAppliNum[ChoisDeep2]]], 504, 96, LAYER_RIGHTSET)
                    A.Appli_R_LV_Bar_Case = createActor(G.In_Text.Set[67], 515, 96, LAYER_RIGHTSET)
                    A.Blade_R_LV_Bar = createActor(G.In_Text.Set[68], 516, 96, LAYER_RIGHTSET)
                    if save.ApplicationLV[RightAppliNum[ChoisDeep2]] == 1 then
                        addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[RightAppliNum[ChoisDeep2]] / ApplicationLv2Exp[RightAppliNum[ChoisDeep2]], 1)
                    elseif save.ApplicationLV[RightAppliNum[ChoisDeep2]] == 2 then
                        addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[RightAppliNum[ChoisDeep2]] / ApplicationLv3Exp[RightAppliNum[ChoisDeep2]], 1)
                    else
                        addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                    end
                    A.Appli_R_Enelgy = createActor(G.In_Text.Set[56], 524, 104, LAYER_RIGHTSET)
                    if i == 140 then
                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[100], 560, 104, LAYER_RIGHTSET)
                    else
                        local r2_303 = ApplicationEnergy[RightAppliNum[ChoisDeep2]]
                        Enelgy_A = r2_303 % 10
                        Enelgy_B = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 10) % 10
                        Enelgy_C = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 100) % 10
                        Enelgy_D = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 1000) % 10
                        EnelgyDigit = 4
                        if Enelgy_D == 0 then
                            EnelgyDigit = 3
                            if Enelgy_C == 0 then
                                EnelgyDigit = 2
                                if Enelgy_B == 0 then
                                    EnelgyDigit = 1
                                end
                            end
                        end
                        if EnelgyDigit == 1 then
                            A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 550, 104, LAYER_RIGHTSET)
                        elseif EnelgyDigit == 2 then
                            A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 560, 104, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 550, 104, LAYER_RIGHTSET)
                        elseif EnelgyDigit == 3 then
                            A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 570, 104, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 560, 104, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 550, 104, LAYER_RIGHTSET)
                        elseif EnelgyDigit == 4 then
                            A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 580, 104, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 570, 104, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 560, 104, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_D = createActor(G.In_Text.Set[57 + Enelgy_D], 550, 104, LAYER_RIGHTSET)
                        end
                    end
                end
            end
        end
        local r2_304 = MoveAllDeep2
        if r2_304 > 0 then
            for r2_305, r2_306 in pairs(iLayerActors(LAYER_RIGHTSET)) do
                y = getY(r2_306)
                x = getX(r2_306)
                addMover(r2_306, -1, 1, MOVER_SETPOSITION, x, y - 10)
                if y < 80 then
                    vanish(r2_306)
                end
            end
            MoveAllDeep2 = MoveAllDeep2 - 10
            if MoveAllDeep2 <= 0 then
                A.Appli_R = createActor(G.In_Name.Set[RightAppliNum[ChoisDeep2]], 405, 303, LAYER_RIGHTSET)
                if ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 1 then
                    A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 284, LAYER_RIGHTSET)
                elseif ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 2 then
                    A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 284, LAYER_RIGHTSET)
                elseif ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 3 then
                    A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 284, LAYER_RIGHTSET)
                    A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 284, LAYER_RIGHTSET)
                end
                A.Bar_R = createActor(G.In_Bar.M_Thunder_Gray, 476, 305, LAYER_RIGHTSET)
                if ChoisDeep1 <= 4 then
                    A.Appli_R_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[RightAppliNum[ChoisDeep2]]], 504, 296, LAYER_RIGHTSET)
                    A.Appli_R_LV_Bar_Case = createActor(G.In_Text.Set[67], 515, 296, LAYER_RIGHTSET)
                    A.Blade_R_LV_Bar = createActor(G.In_Text.Set[68], 516, 296, LAYER_RIGHTSET)
                    if save.ApplicationLV[RightAppliNum[ChoisDeep2]] == 1 then
                        addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[RightAppliNum[ChoisDeep2]] / ApplicationLv2Exp[RightAppliNum[ChoisDeep2]], 1)
                    elseif save.ApplicationLV[RightAppliNum[ChoisDeep2]] == 2 then
                        addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[RightAppliNum[ChoisDeep2]] / ApplicationLv3Exp[RightAppliNum[ChoisDeep2]], 1)
                    else
                        addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                    end
                    A.Appli_R_Enelgy = createActor(G.In_Text.Set[56], 524, 304, LAYER_RIGHTSET)
                    if i == 140 then
                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[100], 570, 304, LAYER_RIGHTSET)
                    else
                        local r2_307 = ApplicationEnergy[RightAppliNum[ChoisDeep2]]
                        Enelgy_A = r2_307 % 10
                        Enelgy_B = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 10) % 10
                        Enelgy_C = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 100) % 10
                        Enelgy_D = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 1000) % 10
                        EnelgyDigit = 4
                        if Enelgy_D == 0 then
                            EnelgyDigit = 3
                            if Enelgy_C == 0 then
                                EnelgyDigit = 2
                                if Enelgy_B == 0 then
                                    EnelgyDigit = 1
                                end
                            end
                        end
                        if EnelgyDigit == 1 then
                            A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 550, 304, LAYER_RIGHTSET)
                        elseif EnelgyDigit == 2 then
                            A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 560, 304, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 550, 304, LAYER_RIGHTSET)
                        elseif EnelgyDigit == 3 then
                            A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 570, 304, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 560, 304, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 550, 304, LAYER_RIGHTSET)
                        elseif EnelgyDigit == 4 then
                            A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 580, 304, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 570, 304, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 560, 304, LAYER_RIGHTSET)
                            A.Appli_R_Enelgy_D = createActor(G.In_Text.Set[57 + Enelgy_D], 550, 304, LAYER_RIGHTSET)
                        end
                    end
                end
            end
        end
        if ChoisDeep2 ~= ChoisDeep2Former then
            local r2_308 = MOVER_SETFACE
            addMover(A.appli_U, -1, 1, r2_308, G.In_Name.Set[RightAppliNum[ChoisDeep2]])
            text_apmessage(RightAppliNum[ChoisDeep2])
            local r2_309 = MOVER_SETFACE
            addMover(A.Picture, -1, 1, r2_309, G.In_Picture_Setup.set[RightAppliNum[ChoisDeep2]])
            ChoisDeep2Former = ChoisDeep2
        end
        if BUTTON_TRIGBtime == 1 then
            playSound(S.Cansel)
            vanish(A.Bar_Blue_R)
            MoveBlueDeep2 = 0
            MoveAllDeep2Num = 0
            ChoisDeep2 = 1
            AfterChois = 4
            local r2_310 = MOVER_SETFACE
            addMover(A.appli_U, -1, 1, r2_310, G.In_Name.Set[save.Setting[ChoisDeep1]])
            text_apmessage(save.Setting[ChoisDeep1])
            local r2_311 = MOVER_SETFACE
            addMover(A.Picture, -1, 1, r2_311, G.In_Picture_Setup.set[save.Setting[ChoisDeep1]])
        end
        if BUTTON_TRIGAtime == 1 then
            playSound(S.Lifeget)
            if ChoisDeep1 == 1 then
                save.Setting[1] = RightAppliNum[ChoisDeep2]
                local r2_312 = MOVER_SETFACE
                addMover(A.Blade_L, -1, 1, r2_312, G.In_Name.Set[save.Setting[1]])
                local r2_313 = MOVER_SETFACE
                addMover(A.Blade_L_LV, -1, 1, r2_313, G.In_Text.Set[52 + save.ApplicationLV[save.Setting[1]]])
                local r2_314 = save.ApplicationLV
                local r2_315 = save.Setting
                if r2_314[r2_315[1]] == 1 then
                    addMover(A.Blade_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[1]] / ApplicationLv2Exp[save.Setting[1]], 1)
                else
                    local r2_316 = save.ApplicationLV
                    local r2_317 = save.Setting
                    if r2_316[r2_317[1]] == 2 then
                        addMover(A.Blade_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[1]] / ApplicationLv3Exp[save.Setting[1]], 1)
                    else
                        addMover(A.Blade_L_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                    end
                end
            elseif ChoisDeep1 == 2 then
                save.Setting[2] = RightAppliNum[ChoisDeep2]
                local r2_318 = MOVER_SETFACE
                addMover(A.Assault_L, -1, 1, r2_318, G.In_Name.Set[save.Setting[2]])
                local r2_319 = MOVER_SETFACE
                addMover(A.Assault_L_LV, -1, 1, r2_319, G.In_Text.Set[52 + save.ApplicationLV[save.Setting[2]]])
                local r2_320 = save.ApplicationLV
                local r2_321 = save.Setting
                if r2_320[r2_321[2]] == 1 then
                    addMover(A.Assault_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[2]] / ApplicationLv2Exp[save.Setting[2]], 1)
                else
                    local r2_322 = save.ApplicationLV
                    local r2_323 = save.Setting
                    if r2_322[r2_323[2]] == 2 then
                        addMover(A.Assault_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[2]] / ApplicationLv3Exp[save.Setting[2]], 1)
                    else
                        addMover(A.Assault_L_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                    end
                end
            elseif ChoisDeep1 == 3 then
                save.Setting[3] = RightAppliNum[ChoisDeep2]
                local r2_324 = MOVER_SETFACE
                addMover(A.Shot_L, -1, 1, r2_324, G.In_Name.Set[save.Setting[3]])
                local r2_325 = MOVER_SETFACE
                addMover(A.Shot_L_LV, -1, 1, r2_325, G.In_Text.Set[52 + save.ApplicationLV[save.Setting[3]]])
                local r2_326 = save.ApplicationLV
                local r2_327 = save.Setting
                if r2_326[r2_327[3]] == 1 then
                    addMover(A.Shot_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[3]] / ApplicationLv2Exp[save.Setting[3]], 1)
                else
                    local r2_328 = save.ApplicationLV
                    local r2_329 = save.Setting
                    if r2_328[r2_329[3]] == 2 then
                        addMover(A.Shot_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[3]] / ApplicationLv3Exp[save.Setting[3]], 1)
                    else
                        addMover(A.Shot_L_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                    end
                end
            elseif ChoisDeep1 == 4 then
                save.Setting[4] = RightAppliNum[ChoisDeep2]
                local r2_330 = MOVER_SETFACE
                addMover(A.Charge_L, -1, 1, r2_330, G.In_Name.Set[save.Setting[4]])
                local r2_331 = MOVER_SETFACE
                addMover(A.Charge_L_LV, -1, 1, r2_331, G.In_Text.Set[52 + save.ApplicationLV[save.Setting[4]]])
                local r2_332 = save.ApplicationLV
                local r2_333 = save.Setting
                if r2_332[r2_333[4]] == 1 then
                    addMover(A.Charge_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[4]] / ApplicationLv2Exp[save.Setting[4]], 1)
                else
                    local r2_334 = save.ApplicationLV
                    local r2_335 = save.Setting
                    if r2_334[r2_335[4]] == 2 then
                        addMover(A.Charge_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[4]] / ApplicationLv3Exp[save.Setting[4]], 1)
                    else
                        addMover(A.Charge_L_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                    end
                end
            elseif ChoisDeep1 == 5 then
                save.Setting[5] = RightAppliNum[ChoisDeep2]
                if save.Setting[5] == 161 then
                    local r2_336 = MOVER_SETFACE
                    addMover(A.Custom1_L, -1, 1, r2_336, G.In_Name.Set[201])
                else
                    local r2_337 = save.Setting[6]
                    local r2_338 = save.Setting[5]
                    if r2_337 == r2_338 then
                        save.Setting[6] = 161
                        local r2_339 = MOVER_SETFACE
                        addMover(A.Custom2_L, -1, 1, r2_339, G.In_Name.Set[201])
                        local r2_340 = MOVER_SETFACE
                        addMover(A.Custom1_L, -1, 1, r2_340, G.In_Name.Set[save.Setting[5]])
                    else
                        local r2_341 = MOVER_SETFACE
                        addMover(A.Custom1_L, -1, 1, r2_341, G.In_Name.Set[save.Setting[5]])
                    end
                end
                if save.Setting[5] == 162 then
                    if isAlive(A.Bcommand_Label) == false then
                        vanish(A.Blade_L)
                        vanish(A.Blade_L_LV)
                        vanish(A.Blade_L_LV_Bar_Case)
                        vanish(A.Blade_L_LV_Bar)
                        A.Bcommand_Label = createActor(G.In_Command.set[1], 150, 82, LAYER_TEXT)
                    end
                    AfterChois = 7
                end
                if save.Setting[5] ~= 162 and save.Setting[6] ~= 162 and isAlive(A.Bcommand_Label) == true then
                    vanish(A.Bcommand_Label)
                    A.Blade_L = createActor(G.In_Name.Set[save.Setting[1]], 215, 78, LAYER_TEXT)
                    A.Blade_L_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[save.Setting[1]]], 178, 92, LAYER_TEXT)
                    A.Blade_L_LV_Bar_Case = createActor(G.In_Text.Set[67], 190, 91, LAYER_BAR)
                    A.Blade_L_LV_Bar = createActor(G.In_Text.Set[68], 191, 91, LAYER_BAR)
                    local r2_342 = save.ApplicationLV
                    local r2_343 = save.Setting
                    if r2_342[r2_343[1]] == 1 then
                        addMover(A.Blade_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[1]] / ApplicationLv2Exp[save.Setting[1]], 1)
                    else
                        local r2_344 = save.ApplicationLV
                        local r2_345 = save.Setting
                        if r2_344[r2_345[1]] == 2 then
                            addMover(A.Blade_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[1]] / ApplicationLv3Exp[save.Setting[1]], 1)
                        else
                            addMover(A.Blade_L_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                        end
                    end
                end
                if save.Setting[5] == 163 then
                    if isAlive(A.Scommand_Label) == false then
                        vanish(A.Shot_L)
                        vanish(A.Shot_L_LV)
                        vanish(A.Shot_L_LV_Bar_Case)
                        vanish(A.Shot_L_LV_Bar)
                        A.Scommand_Label = createActor(G.In_Command.set[2], 150, 162, LAYER_TEXT)
                    end
                    AfterChois = 9
                end
                if save.Setting[5] ~= 163 and save.Setting[6] ~= 163 and isAlive(A.Scommand_Label) == true then
                    vanish(A.Scommand_Label)
                    A.Shot_L = createActor(G.In_Name.Set[save.Setting[3]], 215, 158, LAYER_TEXT)
                    A.Shot_L_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[save.Setting[3]]], 178, 172, LAYER_TEXT)
                    A.Shot_L_LV_Bar_Case = createActor(G.In_Text.Set[67], 190, 171, LAYER_BAR)
                    A.Shot_L_LV_Bar = createActor(G.In_Text.Set[68], 191, 171, LAYER_BAR)
                    local r2_346 = save.ApplicationLV
                    local r2_347 = save.Setting
                    if r2_346[r2_347[3]] == 1 then
                        addMover(A.Shot_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[3]] / ApplicationLv2Exp[save.Setting[3]], 1)
                    else
                        local r2_348 = save.ApplicationLV
                        local r2_349 = save.Setting
                        if r2_348[r2_349[3]] == 2 then
                            addMover(A.Shot_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[3]] / ApplicationLv3Exp[save.Setting[3]], 1)
                        else
                            addMover(A.Shot_L_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                        end
                    end
                end
            elseif ChoisDeep1 == 6 then
                save.Setting[6] = RightAppliNum[ChoisDeep2]
                if save.Setting[6] == 161 then
                    local r2_350 = MOVER_SETFACE
                    addMover(A.Custom2_L, -1, 1, r2_350, G.In_Name.Set[201])
                else
                    local r2_351 = save.Setting[5]
                    local r2_352 = save.Setting[6]
                    if r2_351 == r2_352 then
                        save.Setting[5] = 161
                        local r2_353 = MOVER_SETFACE
                        addMover(A.Custom1_L, -1, 1, r2_353, G.In_Name.Set[201])
                        local r2_354 = MOVER_SETFACE
                        addMover(A.Custom2_L, -1, 1, r2_354, G.In_Name.Set[save.Setting[6]])
                    else
                        local r2_355 = MOVER_SETFACE
                        addMover(A.Custom2_L, -1, 1, r2_355, G.In_Name.Set[save.Setting[6]])
                    end
                end
                if save.Setting[6] == 162 then
                    if isAlive(A.Bcommand_Label) == false then
                        vanish(A.Blade_L)
                        vanish(A.Blade_L_LV)
                        vanish(A.Blade_L_LV_Bar_Case)
                        vanish(A.Blade_L_LV_Bar)
                        A.Bcommand_Label = createActor(G.In_Command.set[1], 150, 82, LAYER_TEXT)
                    end
                    AfterChois = 7
                end
                if save.Setting[5] ~= 162 and save.Setting[6] ~= 162 and isAlive(A.Bcommand_Label) == true then
                    vanish(A.Bcommand_Label)
                    A.Blade_L = createActor(G.In_Name.Set[save.Setting[1]], 215, 78, LAYER_TEXT)
                    A.Blade_L_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[save.Setting[1]]], 178, 92, LAYER_TEXT)
                    A.Blade_L_LV_Bar_Case = createActor(G.In_Text.Set[67], 190, 91, LAYER_BAR)
                    A.Blade_L_LV_Bar = createActor(G.In_Text.Set[68], 191, 91, LAYER_BAR)
                    local r2_356 = save.ApplicationLV
                    local r2_357 = save.Setting
                    if r2_356[r2_357[1]] == 1 then
                        addMover(A.Blade_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[1]] / ApplicationLv2Exp[save.Setting[1]], 1)
                    else
                        local r2_358 = save.ApplicationLV
                        local r2_359 = save.Setting
                        if r2_358[r2_359[1]] == 2 then
                            addMover(A.Blade_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[1]] / ApplicationLv3Exp[save.Setting[1]], 1)
                        else
                            addMover(A.Blade_L_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                        end
                    end
                end
                if save.Setting[6] == 163 then
                    if isAlive(A.Scommand_Label) == false then
                        vanish(A.Shot_L)
                        vanish(A.Shot_L_LV)
                        vanish(A.Shot_L_LV_Bar_Case)
                        vanish(A.Shot_L_LV_Bar)
                        A.Scommand_Label = createActor(G.In_Command.set[2], 150, 162, LAYER_TEXT)
                    end
                    AfterChois = 9
                end
                if save.Setting[5] ~= 163 and save.Setting[6] ~= 163 and isAlive(A.Scommand_Label) == true then
                    vanish(A.Scommand_Label)
                    A.Shot_L = createActor(G.In_Name.Set[save.Setting[3]], 215, 158, LAYER_TEXT)
                    A.Shot_L_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[save.Setting[3]]], 178, 172, LAYER_TEXT)
                    A.Shot_L_LV_Bar_Case = createActor(G.In_Text.Set[67], 190, 171, LAYER_BAR)
                    A.Shot_L_LV_Bar = createActor(G.In_Text.Set[68], 191, 171, LAYER_BAR)
                    local r2_360 = save.ApplicationLV
                    local r2_361 = save.Setting
                    if r2_360[r2_361[3]] == 1 then
                        addMover(A.Shot_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[3]] / ApplicationLv2Exp[save.Setting[3]], 1)
                    else
                        local r2_362 = save.ApplicationLV
                        local r2_363 = save.Setting
                        if r2_362[r2_363[3]] == 2 then
                            addMover(A.Shot_L_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[save.Setting[3]] / ApplicationLv3Exp[save.Setting[3]], 1)
                        else
                            addMover(A.Shot_L_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                        end
                    end
                end
            end
            vanish(A.Bar_Blue_R)
            MoveBlueDeep2 = 0
            MoveAllDeep2Num = 0
            ChoisDeep2 = 1
            if AfterChois ~= 7 and AfterChois ~= 9 then
                AfterChois = 4
            end
        end
    end
    if TitleChois == 2 and AfterChois == 7 then
        BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
        for r2_364, r2_365 in pairs(iLayerActors(LAYER_RIGHTSET)) do
            vanish(r2_365)
        end
        local r2_366 = MOVER_SETFACE
        addMover(A.Wepon_R, -1, 1, r2_366, G.In_Text.Set[38])
        j = 0
        for r2_367 = applitype[1], applitype[2] do
            if save.Getapplication[r2_367] == 1 then
                RightAppliNum[j + 1] = r2_367
                if j <= 5 then
                    A.Appli_R = createActor(G.In_Name.Set[r2_367], 405, 103 + 40 * j, LAYER_RIGHTSET)
                    if ApplicationLockHoming[r2_367] == 1 then
                        A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 84 + 40 * j, LAYER_RIGHTSET)
                    elseif ApplicationLockHoming[r2_367] == 2 then
                        A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 84 + 40 * j, LAYER_RIGHTSET)
                    elseif ApplicationLockHoming[r2_367] == 3 then
                        A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 84 + 40 * j, LAYER_RIGHTSET)
                        A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 84 + 40 * j, LAYER_RIGHTSET)
                    end
                    A.Bar_R = createActor(G.In_Bar.M_Thunder_Gray, 476, 105 + 40 * j, LAYER_RIGHTSET)
                    A.Appli_R_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[r2_367]], 504, 96 + 40 * j, LAYER_RIGHTSET)
                    A.Appli_R_LV_Bar_Case = createActor(G.In_Text.Set[67], 515, 96 + 40 * j, LAYER_RIGHTSET)
                    A.Appli_R_LV_Bar = createActor(G.In_Text.Set[68], 516, 96 + 40 * j, LAYER_RIGHTSET)
                    if save.ApplicationLV[r2_367] == 1 then
                        local r2_368 = MOVER_SETZOOM
                        addMover(A.Appli_R_LV_Bar, -1, 1, r2_368, save.ApplicationEX[r2_367] / ApplicationLv2Exp[r2_367], 1)
                    elseif save.ApplicationLV[r2_367] == 2 then
                        local r2_369 = MOVER_SETZOOM
                        addMover(A.Appli_R_LV_Bar, -1, 1, r2_369, save.ApplicationEX[r2_367] / ApplicationLv3Exp[r2_367], 1)
                    else
                        addMover(A.Appli_R_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                    end
                    if save.AddSetting_B[1] == r2_367 then
                        A.Icon_Bcommand1 = createActor(G.In_Command.set[3], 331, 98 + 40 * j, LAYER_RIGHTSET)
                    end
                    if save.AddSetting_B[2] == r2_367 then
                        A.Icon_Bcommand2 = createActor(G.In_Command.set[4], 331, 98 + 40 * j, LAYER_RIGHTSET)
                    end
                    if save.AddSetting_B[3] == r2_367 then
                        A.Icon_Bcommand3 = createActor(G.In_Command.set[5], 331, 98 + 40 * j, LAYER_RIGHTSET)
                    end
                    if save.AddSetting_B[4] == r2_367 then
                        A.Icon_Bcommand4 = createActor(G.In_Command.set[6], 331, 98 + 40 * j, LAYER_RIGHTSET)
                    end
                    A.Appli_R_Enelgy = createActor(G.In_Text.Set[56], 524, 104 + 40 * j, LAYER_RIGHTSET)
                    local r2_370 = ApplicationEnergy[r2_367]
                    Enelgy_A = r2_370 % 10
                    local r2_371 = math.floor
                    local r2_372 = ApplicationEnergy[r2_367]
                    Enelgy_B = r2_371(r2_372 / 10) % 10
                    local r2_373 = math.floor
                    local r2_374 = ApplicationEnergy[r2_367]
                    Enelgy_C = r2_373(r2_374 / 100) % 10
                    local r2_375 = math.floor
                    local r2_376 = ApplicationEnergy[r2_367]
                    Enelgy_D = r2_375(r2_376 / 1000) % 10
                    EnelgyDigit = 4
                    if Enelgy_D == 0 then
                        EnelgyDigit = 3
                        if Enelgy_C == 0 then
                            EnelgyDigit = 2
                            if Enelgy_B == 0 then
                                EnelgyDigit = 1
                            end
                        end
                    end
                    if EnelgyDigit == 1 then
                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 550, 104 + 40 * j, LAYER_RIGHTSET)
                    elseif EnelgyDigit == 2 then
                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 560, 104 + 40 * j, LAYER_RIGHTSET)
                        A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 550, 104 + 40 * j, LAYER_RIGHTSET)
                    elseif EnelgyDigit == 3 then
                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 570, 104 + 40 * j, LAYER_RIGHTSET)
                        A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 560, 104 + 40 * j, LAYER_RIGHTSET)
                        A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 550, 104 + 40 * j, LAYER_RIGHTSET)
                    elseif EnelgyDigit == 4 then
                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 580, 104 + 40 * j, LAYER_RIGHTSET)
                        A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 570, 104 + 40 * j, LAYER_RIGHTSET)
                        A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 560, 104 + 40 * j, LAYER_RIGHTSET)
                        A.Appli_R_Enelgy_D = createActor(G.In_Text.Set[57 + Enelgy_D], 550, 104 + 40 * j, LAYER_RIGHTSET)
                    end
                end
                j = j + 1
            end
        end
        A.Bar_Blue_R = createActor(G.In_Bar.Blue_Short, 479, 100, LAYER_BAR_BLUE)
        addMover(A.Bar_Blue_R, -1, 1, MOVER_SETZOOM, 1, 1.2)
        A.Icon_Bcommand = createActor(G.In_Command.selectB1[1], 331, 91, LAYER_TEXT)
        AfterChois = 8
    end
    if TitleChois == 2 and AfterChois == 8 then
        if BUTTON_UPtime == 1 then
            playSound(S.Titleselect)
            if ChoisDeep2 ~= 1 then
                if ChoisDeep2 == MoveAllDeep2Num + 1 then
                    MoveAllDeep2 = MoveAllDeep2 - 40
                    ChoisDeep2 = ChoisDeep2 - 1
                    MoveAllDeep2Num = MoveAllDeep2Num - 1
                else
                    ChoisDeep2 = ChoisDeep2 - 1
                    MoveBlueDeep2 = MoveBlueDeep2 - 40
                end
            end
        end
        BUTTON_DOWNtime = getJoyPressCount(BUTTON_DOWN)
        if BUTTON_DOWNtime == 1 then
            playSound(S.Titleselect)
            if ChoisDeep2 ~= j then
                local r2_377 = j
                if r2_377 > 5 and ChoisDeep2 == MoveAllDeep2Num + 6 then
                    MoveAllDeep2 = MoveAllDeep2 + 40
                    ChoisDeep2 = ChoisDeep2 + 1
                    MoveAllDeep2Num = MoveAllDeep2Num + 1
                else
                    ChoisDeep2 = ChoisDeep2 + 1
                    MoveBlueDeep2 = MoveBlueDeep2 + 40
                end
            end
        end
        local r2_378 = MoveBlueDeep2
        if r2_378 > 0 then
            y = getY(A.Bar_Blue_R)
            addMover(A.Bar_Blue_R, -1, 1, MOVER_SETPOSITION, 479, y + 10)
            addMover(A.Icon_Bcommand, -1, 1, MOVER_SETPOSITION, 331, y + 5)
            MoveBlueDeep2 = MoveBlueDeep2 - 10
        end
        if MoveBlueDeep2 < 0 then
            y = getY(A.Bar_Blue_R)
            addMover(A.Bar_Blue_R, -1, 1, MOVER_SETPOSITION, 479, y - 10)
            addMover(A.Icon_Bcommand, -1, 1, MOVER_SETPOSITION, 331, y - 15)
            MoveBlueDeep2 = MoveBlueDeep2 + 10
        end
        if MoveAllDeep2 < 0 then
            local r2_379 = 13
            if MoveAllDeep2 <= -40 then
                local r2_380
                r2_379 = -26 - r2_380
            end
            for r2_381, r2_382 in pairs(iLayerActors(LAYER_RIGHTSET)) do
                y = getY(r2_382)
                x = getX(r2_382)
                addMover(r2_382, -1, 1, MOVER_SETPOSITION, x, y + r2_379)
                local r2_383 = y
                if r2_383 > 310 then
                    vanish(r2_382)
                end
            end
            MoveAllDeep2 = MoveAllDeep2 + r2_379
            local r2_384 = MoveAllDeep2
            if r2_384 >= 0 then
                A.Appli_R = createActor(G.In_Name.Set[RightAppliNum[ChoisDeep2]], 405, 103, LAYER_RIGHTSET)
                if ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 1 then
                    A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 84, LAYER_RIGHTSET)
                elseif ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 2 then
                    A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 84, LAYER_RIGHTSET)
                elseif ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 3 then
                    A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 84, LAYER_RIGHTSET)
                    A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 84, LAYER_RIGHTSET)
                end
                A.Bar_R = createActor(G.In_Bar.M_Thunder_Gray, 476, 105, LAYER_RIGHTSET)
                if save.AddSetting_B[1] == RightAppliNum[ChoisDeep2] then
                    A.Icon_Bcommand1 = createActor(G.In_Command.set[3], 331, 98, LAYER_RIGHTSET)
                end
                if save.AddSetting_B[2] == RightAppliNum[ChoisDeep2] then
                    A.Icon_Bcommand2 = createActor(G.In_Command.set[4], 331, 98, LAYER_RIGHTSET)
                end
                if save.AddSetting_B[3] == RightAppliNum[ChoisDeep2] then
                    A.Icon_Bcommand3 = createActor(G.In_Command.set[5], 331, 98, LAYER_RIGHTSET)
                end
                if save.AddSetting_B[4] == RightAppliNum[ChoisDeep2] then
                    A.Icon_Bcommand4 = createActor(G.In_Command.set[6], 331, 98, LAYER_RIGHTSET)
                end
                A.Appli_R_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[RightAppliNum[ChoisDeep2]]], 504, 96, LAYER_RIGHTSET)
                A.Appli_R_LV_Bar_Case = createActor(G.In_Text.Set[67], 515, 96, LAYER_RIGHTSET)
                A.Blade_R_LV_Bar = createActor(G.In_Text.Set[68], 516, 96, LAYER_RIGHTSET)
                if save.ApplicationLV[RightAppliNum[ChoisDeep2]] == 1 then
                    addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[RightAppliNum[ChoisDeep2]] / ApplicationLv2Exp[RightAppliNum[ChoisDeep2]], 1)
                elseif save.ApplicationLV[RightAppliNum[ChoisDeep2]] == 2 then
                    addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[RightAppliNum[ChoisDeep2]] / ApplicationLv3Exp[RightAppliNum[ChoisDeep2]], 1)
                else
                    addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                end
                A.Appli_R_Enelgy = createActor(G.In_Text.Set[56], 524, 104, LAYER_RIGHTSET)
                local r2_385 = ApplicationEnergy[RightAppliNum[ChoisDeep2]]
                Enelgy_A = r2_385 % 10
                Enelgy_B = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 10) % 10
                Enelgy_C = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 100) % 10
                Enelgy_D = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 1000) % 10
                EnelgyDigit = 4
                if Enelgy_D == 0 then
                    EnelgyDigit = 3
                    if Enelgy_C == 0 then
                        EnelgyDigit = 2
                        if Enelgy_B == 0 then
                            EnelgyDigit = 1
                        end
                    end
                end
                if EnelgyDigit == 1 then
                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 550, 104, LAYER_RIGHTSET)
                elseif EnelgyDigit == 2 then
                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 560, 104, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 550, 104, LAYER_RIGHTSET)
                elseif EnelgyDigit == 3 then
                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 570, 104, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 560, 104, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 550, 104, LAYER_RIGHTSET)
                elseif EnelgyDigit == 4 then
                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 580, 104, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 570, 104, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 560, 104, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_D = createActor(G.In_Text.Set[57 + Enelgy_D], 550, 104, LAYER_RIGHTSET)
                end
            end
        end
        local r2_386 = MoveAllDeep2
        if r2_386 > 0 then
            local r2_387 = 13
            local r2_388 = MoveAllDeep2
            if r2_388 >= 40 then
                local r2_389
                r2_387 = r2_389 - 26
            end
            for r2_390, r2_391 in pairs(iLayerActors(LAYER_RIGHTSET)) do
                y = getY(r2_391)
                x = getX(r2_391)
                addMover(r2_391, -1, 1, MOVER_SETPOSITION, x, y - r2_387)
                if y < 80 then
                    vanish(r2_391)
                end
            end
            MoveAllDeep2 = MoveAllDeep2 - r2_387
            if MoveAllDeep2 <= 0 then
                A.Appli_R = createActor(G.In_Name.Set[RightAppliNum[ChoisDeep2]], 405, 303, LAYER_RIGHTSET)
                if ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 1 then
                    A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 284, LAYER_RIGHTSET)
                elseif ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 2 then
                    A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 284, LAYER_RIGHTSET)
                elseif ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 3 then
                    A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 284, LAYER_RIGHTSET)
                    A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 284, LAYER_RIGHTSET)
                end
                A.Bar_R = createActor(G.In_Bar.M_Thunder_Gray, 476, 305, LAYER_RIGHTSET)
                if save.AddSetting_B[1] == RightAppliNum[ChoisDeep2] then
                    A.Icon_Bcommand1 = createActor(G.In_Command.set[3], 331, 298, LAYER_RIGHTSET)
                end
                if save.AddSetting_B[2] == RightAppliNum[ChoisDeep2] then
                    A.Icon_Bcommand2 = createActor(G.In_Command.set[4], 331, 298, LAYER_RIGHTSET)
                end
                if save.AddSetting_B[3] == RightAppliNum[ChoisDeep2] then
                    A.Icon_Bcommand3 = createActor(G.In_Command.set[5], 331, 298, LAYER_RIGHTSET)
                end
                if save.AddSetting_B[4] == RightAppliNum[ChoisDeep2] then
                    A.Icon_Bcommand4 = createActor(G.In_Command.set[6], 331, 298, LAYER_RIGHTSET)
                end
                A.Appli_R_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[RightAppliNum[ChoisDeep2]]], 504, 296, LAYER_RIGHTSET)
                A.Appli_R_LV_Bar_Case = createActor(G.In_Text.Set[67], 515, 296, LAYER_RIGHTSET)
                A.Blade_R_LV_Bar = createActor(G.In_Text.Set[68], 516, 296, LAYER_RIGHTSET)
                if save.ApplicationLV[RightAppliNum[ChoisDeep2]] == 1 then
                    addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[RightAppliNum[ChoisDeep2]] / ApplicationLv2Exp[RightAppliNum[ChoisDeep2]], 1)
                elseif save.ApplicationLV[RightAppliNum[ChoisDeep2]] == 2 then
                    addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[RightAppliNum[ChoisDeep2]] / ApplicationLv3Exp[RightAppliNum[ChoisDeep2]], 1)
                else
                    addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                end
                A.Appli_R_Enelgy = createActor(G.In_Text.Set[56], 524, 304, LAYER_RIGHTSET)
                local r2_392 = ApplicationEnergy[RightAppliNum[ChoisDeep2]]
                Enelgy_A = r2_392 % 10
                Enelgy_B = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 10) % 10
                Enelgy_C = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 100) % 10
                Enelgy_D = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 1000) % 10
                EnelgyDigit = 4
                if Enelgy_D == 0 then
                    EnelgyDigit = 3
                    if Enelgy_C == 0 then
                        EnelgyDigit = 2
                        if Enelgy_B == 0 then
                            EnelgyDigit = 1
                        end
                    end
                end
                if EnelgyDigit == 1 then
                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 550, 304, LAYER_RIGHTSET)
                elseif EnelgyDigit == 2 then
                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 560, 304, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 550, 304, LAYER_RIGHTSET)
                elseif EnelgyDigit == 3 then
                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 570, 304, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 560, 304, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 550, 304, LAYER_RIGHTSET)
                elseif EnelgyDigit == 4 then
                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 580, 304, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 570, 304, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 560, 304, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_D = createActor(G.In_Text.Set[57 + Enelgy_D], 550, 304, LAYER_RIGHTSET)
                end
            end
        end
        if ChoisDeep2 ~= ChoisDeep2Former then
            local r2_393 = MOVER_SETFACE
            addMover(A.appli_U, -1, 1, r2_393, G.In_Name.Set[RightAppliNum[ChoisDeep2]])
            text_apmessage(RightAppliNum[ChoisDeep2])
            local r2_394 = MOVER_SETFACE
            addMover(A.Picture, -1, 1, r2_394, G.In_Picture_Setup.set[RightAppliNum[ChoisDeep2]])
            ChoisDeep2Former = ChoisDeep2
        end
        if BUTTON_TRIGBtime == 1 then
            playSound(S.Cansel)
            vanish(A.Bar_Blue_R)
            MoveBlueDeep2 = 0
            MoveAllDeep2Num = 0
            ChoisDeep2 = 1
            AfterChois = 4
            vanish(A.Icon_Bcommand)
            addMover(A.Bar_Blue_L, -1, 1, MOVER_SETPOSITION, 159, 80)
            ChoisDeep1 = 1
            BcommandNum = 0
            local r2_395 = MOVER_SETFACE
            addMover(A.appli_U, -1, 1, r2_395, G.In_Name.Set[162])
            text_apmessage(162)
            local r2_396 = MOVER_SETFACE
            addMover(A.Picture, -1, 1, r2_396, G.In_Picture_Setup.set[162])
        end
        if BUTTON_TRIGAtime == 1 then
            playSound(S.Lifeget)
            local r2_397 = getY(A.Icon_Bcommand)
            if BcommandNum == 0 then
                if isAlive(A.Icon_Bcommand1) == true then
                    vanish(A.Icon_Bcommand1)
                end
                A.Icon_Bcommand1 = createActor(G.In_Command.set[3], 331, r2_397 + 5, LAYER_RIGHTSET)
                local r2_398 = MOVER_SETFACE
                addMover(A.Icon_Bcommand, -1, 1, r2_398, G.In_Command.selectB2[1])
                save.AddSetting_B[1] = RightAppliNum[ChoisDeep2]
                BcommandNum = 1
            elseif BcommandNum == 1 then
                if isAlive(A.Icon_Bcommand2) == true then
                    vanish(A.Icon_Bcommand2)
                end
                A.Icon_Bcommand2 = createActor(G.In_Command.set[4], 331, r2_397 + 5, LAYER_RIGHTSET)
                local r2_399 = MOVER_SETFACE
                addMover(A.Icon_Bcommand, -1, 1, r2_399, G.In_Command.selectB3[1])
                save.AddSetting_B[2] = RightAppliNum[ChoisDeep2]
                BcommandNum = 2
            elseif BcommandNum == 2 then
                if isAlive(A.Icon_Bcommand3) == true then
                    vanish(A.Icon_Bcommand3)
                end
                A.Icon_Bcommand3 = createActor(G.In_Command.set[5], 331, r2_397 + 5, LAYER_RIGHTSET)
                local r2_400 = MOVER_SETFACE
                addMover(A.Icon_Bcommand, -1, 1, r2_400, G.In_Command.selectB4[1])
                save.AddSetting_B[3] = RightAppliNum[ChoisDeep2]
                BcommandNum = 3
            else
                if isAlive(A.Icon_Bcommand4) == true then
                    vanish(A.Icon_Bcommand4)
                end
                A.Icon_Bcommand4 = createActor(G.In_Command.set[6], 331, r2_397 + 5, LAYER_RIGHTSET)
                save.AddSetting_B[4] = RightAppliNum[ChoisDeep2]
                BcommandNum = 0
                vanish(A.Icon_Bcommand)
                vanish(A.Bar_Blue_R)
                MoveBlueDeep2 = 0
                MoveAllDeep2Num = 0
                ChoisDeep2 = 1
                AfterChois = 4
                addMover(A.Bar_Blue_L, -1, 1, MOVER_SETPOSITION, 159, 80)
                ChoisDeep1 = 1
                local r2_401 = MOVER_SETFACE
                addMover(A.appli_U, -1, 1, r2_401, G.In_Name.Set[162])
                text_apmessage(162)
                local r2_402 = MOVER_SETFACE
                addMover(A.Picture, -1, 1, r2_402, G.In_Picture_Setup.set[162])
            end
        end
        local r2_403, r2_404 = nil, nil
        local r2_405 = r2_403
        for r2_406 = 2, 4 do
            local r2_407
            if r2_406 == 2 then
                r2_407 = A.Icon_Bcommand2
            elseif r2_406 == 3 then
                r2_407 = A.Icon_Bcommand3
            elseif r2_406 == 4 then
                r2_407 = A.Icon_Bcommand4
            else
                r2_407 = r2_405
            end
            if isAlive(r2_407) then
                for r2_408 = 1, r2_406 - 1 do
                    local r2_409 = save.AddSetting_B[r2_406]
                    local r2_410 = save.AddSetting_B[r2_408]
                    if r2_409 == r2_410 then
                        local r2_411
                        if r2_408 == 1 then
                            r2_411 = A.Icon_Bcommand1
                        elseif r2_408 == 2 then
                            r2_411 = A.Icon_Bcommand2
                        elseif r2_408 == 3 then
                            r2_411 = A.Icon_Bcommand3
                        else
                            r2_411 = r2_411
                        end
                        local r2_412 = MOVER_SETPOS
                        local r2_413 = getX(r2_411) - 3
                        local r2_414 = getY(r2_411)
                        addMover(r2_407, -1, 1, r2_412, r2_413, r2_414 - 4)
                    end
                end
            end
        end
    end
    if TitleChois == 2 and AfterChois == 9 then
        BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
        for r2_415, r2_416 in pairs(iLayerActors(LAYER_RIGHTSET)) do
            vanish(r2_416)
        end
        local r2_417 = MOVER_SETFACE
        addMover(A.Wepon_R, -1, 1, r2_417, G.In_Text.Set[40])
        j = 0
        for r2_418 = applitype[5], applitype[6] do
            if save.Getapplication[r2_418] == 1 then
                RightAppliNum[j + 1] = r2_418
                if j <= 5 then
                    A.Appli_R = createActor(G.In_Name.Set[r2_418], 405, 103 + 40 * j, LAYER_RIGHTSET)
                    if ApplicationLockHoming[r2_418] == 1 then
                        A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 84 + 40 * j, LAYER_RIGHTSET)
                    elseif ApplicationLockHoming[r2_418] == 2 then
                        A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 84 + 40 * j, LAYER_RIGHTSET)
                    elseif ApplicationLockHoming[r2_418] == 3 then
                        A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 84 + 40 * j, LAYER_RIGHTSET)
                        A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 84 + 40 * j, LAYER_RIGHTSET)
                    end
                    A.Bar_R = createActor(G.In_Bar.M_Thunder_Gray, 476, 105 + 40 * j, LAYER_RIGHTSET)
                    A.Appli_R_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[r2_418]], 504, 96 + 40 * j, LAYER_RIGHTSET)
                    A.Appli_R_LV_Bar_Case = createActor(G.In_Text.Set[67], 515, 96 + 40 * j, LAYER_RIGHTSET)
                    A.Appli_R_LV_Bar = createActor(G.In_Text.Set[68], 516, 96 + 40 * j, LAYER_RIGHTSET)
                    if save.ApplicationLV[r2_418] == 1 then
                        local r2_419 = MOVER_SETZOOM
                        addMover(A.Appli_R_LV_Bar, -1, 1, r2_419, save.ApplicationEX[r2_418] / ApplicationLv2Exp[r2_418], 1)
                    elseif save.ApplicationLV[r2_418] == 2 then
                        local r2_420 = MOVER_SETZOOM
                        addMover(A.Appli_R_LV_Bar, -1, 1, r2_420, save.ApplicationEX[r2_418] / ApplicationLv3Exp[r2_418], 1)
                    else
                        addMover(A.Appli_R_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                    end
                    if save.AddSetting_S[1] == r2_418 then
                        A.Icon_Scommand1 = createActor(G.In_Command.set[7], 331, 98 + 40 * j, LAYER_RIGHTSET)
                    end
                    if save.AddSetting_S[2] == r2_418 then
                        A.Icon_Scommand2 = createActor(G.In_Command.set[8], 331, 98 + 40 * j, LAYER_RIGHTSET)
                    end
                    if save.AddSetting_S[3] == r2_418 then
                        A.Icon_Scommand3 = createActor(G.In_Command.set[9], 331, 98 + 40 * j, LAYER_RIGHTSET)
                    end
                    if save.AddSetting_S[4] == r2_418 then
                        A.Icon_Scommand4 = createActor(G.In_Command.set[10], 331, 98 + 40 * j, LAYER_RIGHTSET)
                    end
                    A.Appli_R_Enelgy = createActor(G.In_Text.Set[56], 524, 104 + 40 * j, LAYER_RIGHTSET)
                    local r2_421 = ApplicationEnergy[r2_418]
                    Enelgy_A = r2_421 % 10
                    local r2_422 = math.floor
                    local r2_423 = ApplicationEnergy[r2_418]
                    Enelgy_B = r2_422(r2_423 / 10) % 10
                    local r2_424 = math.floor
                    local r2_425 = ApplicationEnergy[r2_418]
                    Enelgy_C = r2_424(r2_425 / 100) % 10
                    local r2_426 = math.floor
                    local r2_427 = ApplicationEnergy[r2_418]
                    Enelgy_D = r2_426(r2_427 / 1000) % 10
                    EnelgyDigit = 4
                    if Enelgy_D == 0 then
                        EnelgyDigit = 3
                        if Enelgy_C == 0 then
                            EnelgyDigit = 2
                            if Enelgy_B == 0 then
                                EnelgyDigit = 1
                            end
                        end
                    end
                    if EnelgyDigit == 1 then
                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 550, 104 + 40 * j, LAYER_RIGHTSET)
                    elseif EnelgyDigit == 2 then
                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 560, 104 + 40 * j, LAYER_RIGHTSET)
                        A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 550, 104 + 40 * j, LAYER_RIGHTSET)
                    elseif EnelgyDigit == 3 then
                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 570, 104 + 40 * j, LAYER_RIGHTSET)
                        A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 560, 104 + 40 * j, LAYER_RIGHTSET)
                        A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 550, 104 + 40 * j, LAYER_RIGHTSET)
                    elseif EnelgyDigit == 4 then
                        A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 580, 104 + 40 * j, LAYER_RIGHTSET)
                        A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 570, 104 + 40 * j, LAYER_RIGHTSET)
                        A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 560, 104 + 40 * j, LAYER_RIGHTSET)
                        A.Appli_R_Enelgy_D = createActor(G.In_Text.Set[57 + Enelgy_D], 550, 104 + 40 * j, LAYER_RIGHTSET)
                    end
                end
                j = j + 1
            end
        end
        A.Bar_Blue_R = createActor(G.In_Bar.Blue_Short, 479, 100, LAYER_BAR_BLUE)
        addMover(A.Bar_Blue_R, -1, 1, MOVER_SETZOOM, 1, 1.2)
        A.Icon_Scommand = createActor(G.In_Command.selectS1[1], 331, 91, LAYER_TEXT)
        AfterChois = 10
    end
    if TitleChois == 2 and AfterChois == 10 then
        if BUTTON_UPtime == 1 then
            playSound(S.Titleselect)
            if ChoisDeep2 ~= 1 then
                if ChoisDeep2 == MoveAllDeep2Num + 1 then
                    MoveAllDeep2 = MoveAllDeep2 - 40
                    ChoisDeep2 = ChoisDeep2 - 1
                    MoveAllDeep2Num = MoveAllDeep2Num - 1
                else
                    ChoisDeep2 = ChoisDeep2 - 1
                    MoveBlueDeep2 = MoveBlueDeep2 - 40
                end
            end
        end
        BUTTON_DOWNtime = getJoyPressCount(BUTTON_DOWN)
        if BUTTON_DOWNtime == 1 then
            playSound(S.Titleselect)
            if ChoisDeep2 ~= j then
                local r2_428 = j
                if r2_428 > 5 and ChoisDeep2 == MoveAllDeep2Num + 6 then
                    MoveAllDeep2 = MoveAllDeep2 + 40
                    ChoisDeep2 = ChoisDeep2 + 1
                    MoveAllDeep2Num = MoveAllDeep2Num + 1
                else
                    ChoisDeep2 = ChoisDeep2 + 1
                    MoveBlueDeep2 = MoveBlueDeep2 + 40
                end
            end
        end
        local r2_429 = MoveBlueDeep2
        if r2_429 > 0 then
            y = getY(A.Bar_Blue_R)
            addMover(A.Bar_Blue_R, -1, 1, MOVER_SETPOSITION, 479, y + 10)
            addMover(A.Icon_Scommand, -1, 1, MOVER_SETPOSITION, 331, y + 5)
            MoveBlueDeep2 = MoveBlueDeep2 - 10
        end
        if MoveBlueDeep2 < 0 then
            y = getY(A.Bar_Blue_R)
            addMover(A.Bar_Blue_R, -1, 1, MOVER_SETPOSITION, 479, y - 10)
            addMover(A.Icon_Scommand, -1, 1, MOVER_SETPOSITION, 331, y - 15)
            MoveBlueDeep2 = MoveBlueDeep2 + 10
        end
        if MoveAllDeep2 < 0 then
            for r2_430, r2_431 in pairs(iLayerActors(LAYER_RIGHTSET)) do
                y = getY(r2_431)
                x = getX(r2_431)
                addMover(r2_431, -1, 1, MOVER_SETPOSITION, x, y + 10)
                local r2_432 = y
                if r2_432 > 310 then
                    vanish(r2_431)
                end
            end
            MoveAllDeep2 = MoveAllDeep2 + 10
            local r2_433 = MoveAllDeep2
            if r2_433 >= 0 then
                A.Appli_R = createActor(G.In_Name.Set[RightAppliNum[ChoisDeep2]], 405, 103, LAYER_RIGHTSET)
                if ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 1 then
                    A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 84, LAYER_RIGHTSET)
                elseif ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 2 then
                    A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 84, LAYER_RIGHTSET)
                elseif ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 3 then
                    A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 84, LAYER_RIGHTSET)
                    A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 84, LAYER_RIGHTSET)
                end
                A.Bar_R = createActor(G.In_Bar.M_Thunder_Gray, 476, 105, LAYER_RIGHTSET)
                if save.AddSetting_S[1] == RightAppliNum[ChoisDeep2] then
                    A.Icon_Scommand1 = createActor(G.In_Command.set[7], 331, 98, LAYER_RIGHTSET)
                end
                if save.AddSetting_S[2] == RightAppliNum[ChoisDeep2] then
                    A.Icon_Scommand2 = createActor(G.In_Command.set[8], 331, 98, LAYER_RIGHTSET)
                end
                if save.AddSetting_S[3] == RightAppliNum[ChoisDeep2] then
                    A.Icon_Scommand3 = createActor(G.In_Command.set[9], 331, 98, LAYER_RIGHTSET)
                end
                if save.AddSetting_S[4] == RightAppliNum[ChoisDeep2] then
                    A.Icon_Scommand4 = createActor(G.In_Command.set[10], 331, 98, LAYER_RIGHTSET)
                end
                A.Appli_R_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[RightAppliNum[ChoisDeep2]]], 504, 96, LAYER_RIGHTSET)
                A.Appli_R_LV_Bar_Case = createActor(G.In_Text.Set[67], 515, 96, LAYER_RIGHTSET)
                A.Blade_R_LV_Bar = createActor(G.In_Text.Set[68], 516, 96, LAYER_RIGHTSET)
                if save.ApplicationLV[RightAppliNum[ChoisDeep2]] == 1 then
                    addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[RightAppliNum[ChoisDeep2]] / ApplicationLv2Exp[RightAppliNum[ChoisDeep2]], 1)
                elseif save.ApplicationLV[RightAppliNum[ChoisDeep2]] == 2 then
                    addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[RightAppliNum[ChoisDeep2]] / ApplicationLv3Exp[RightAppliNum[ChoisDeep2]], 1)
                else
                    addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                end
                A.Appli_R_Enelgy = createActor(G.In_Text.Set[56], 524, 104, LAYER_RIGHTSET)
                local r2_434 = ApplicationEnergy[RightAppliNum[ChoisDeep2]]
                Enelgy_A = r2_434 % 10
                Enelgy_B = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 10) % 10
                Enelgy_C = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 100) % 10
                Enelgy_D = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 1000) % 10
                EnelgyDigit = 4
                if Enelgy_D == 0 then
                    EnelgyDigit = 3
                    if Enelgy_C == 0 then
                        EnelgyDigit = 2
                        if Enelgy_B == 0 then
                            EnelgyDigit = 1
                        end
                    end
                end
                if EnelgyDigit == 1 then
                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 550, 104, LAYER_RIGHTSET)
                elseif EnelgyDigit == 2 then
                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 560, 104, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 550, 104, LAYER_RIGHTSET)
                elseif EnelgyDigit == 3 then
                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 570, 104, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 560, 104, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 550, 104, LAYER_RIGHTSET)
                elseif EnelgyDigit == 4 then
                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 580, 104, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 570, 104, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 560, 104, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_D = createActor(G.In_Text.Set[57 + Enelgy_D], 550, 104, LAYER_RIGHTSET)
                end
            end
        end
        local r2_435 = MoveAllDeep2
        if r2_435 > 0 then
            for r2_436, r2_437 in pairs(iLayerActors(LAYER_RIGHTSET)) do
                y = getY(r2_437)
                x = getX(r2_437)
                addMover(r2_437, -1, 1, MOVER_SETPOSITION, x, y - 10)
                if y < 80 then
                    vanish(r2_437)
                end
            end
            MoveAllDeep2 = MoveAllDeep2 - 10
            if MoveAllDeep2 <= 0 then
                A.Appli_R = createActor(G.In_Name.Set[RightAppliNum[ChoisDeep2]], 405, 303, LAYER_RIGHTSET)
                if ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 1 then
                    A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 284, LAYER_RIGHTSET)
                elseif ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 2 then
                    A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 284, LAYER_RIGHTSET)
                elseif ApplicationLockHoming[RightAppliNum[ChoisDeep2]] == 3 then
                    A.Appli_R_Lockon = createActor(G.In_Text.Set[52], 525, 284, LAYER_RIGHTSET)
                    A.Appli_R_Homing = createActor(G.In_Text.Set[51], 585, 284, LAYER_RIGHTSET)
                end
                A.Bar_R = createActor(G.In_Bar.M_Thunder_Gray, 476, 305, LAYER_RIGHTSET)
                if save.AddSetting_S[1] == RightAppliNum[ChoisDeep2] then
                    A.Icon_Scommand1 = createActor(G.In_Command.set[7], 331, 298, LAYER_RIGHTSET)
                end
                if save.AddSetting_S[2] == RightAppliNum[ChoisDeep2] then
                    A.Icon_Scommand2 = createActor(G.In_Command.set[8], 331, 298, LAYER_RIGHTSET)
                end
                if save.AddSetting_S[3] == RightAppliNum[ChoisDeep2] then
                    A.Icon_Scommand3 = createActor(G.In_Command.set[9], 331, 298, LAYER_RIGHTSET)
                end
                if save.AddSetting_S[4] == RightAppliNum[ChoisDeep2] then
                    A.Icon_Scommand4 = createActor(G.In_Command.set[10], 331, 298, LAYER_RIGHTSET)
                end
                A.Appli_R_LV = createActor(G.In_Text.Set[52 + save.ApplicationLV[RightAppliNum[ChoisDeep2]]], 504, 296, LAYER_RIGHTSET)
                A.Appli_R_LV_Bar_Case = createActor(G.In_Text.Set[67], 515, 296, LAYER_RIGHTSET)
                A.Blade_R_LV_Bar = createActor(G.In_Text.Set[68], 516, 296, LAYER_RIGHTSET)
                if save.ApplicationLV[RightAppliNum[ChoisDeep2]] == 1 then
                    addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[RightAppliNum[ChoisDeep2]] / ApplicationLv2Exp[RightAppliNum[ChoisDeep2]], 1)
                elseif save.ApplicationLV[RightAppliNum[ChoisDeep2]] == 2 then
                    addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, save.ApplicationEX[RightAppliNum[ChoisDeep2]] / ApplicationLv3Exp[RightAppliNum[ChoisDeep2]], 1)
                else
                    addMover(A.Blade_R_LV_Bar, -1, 1, MOVER_SETZOOM, 1, 1)
                end
                A.Appli_R_Enelgy = createActor(G.In_Text.Set[56], 524, 304, LAYER_RIGHTSET)
                local r2_438 = ApplicationEnergy[RightAppliNum[ChoisDeep2]]
                Enelgy_A = r2_438 % 10
                Enelgy_B = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 10) % 10
                Enelgy_C = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 100) % 10
                Enelgy_D = math.floor(ApplicationEnergy[RightAppliNum[ChoisDeep2]] / 1000) % 10
                EnelgyDigit = 4
                if Enelgy_D == 0 then
                    EnelgyDigit = 3
                    if Enelgy_C == 0 then
                        EnelgyDigit = 2
                        if Enelgy_B == 0 then
                            EnelgyDigit = 1
                        end
                    end
                end
                if EnelgyDigit == 1 then
                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 550, 304, LAYER_RIGHTSET)
                elseif EnelgyDigit == 2 then
                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 560, 304, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 550, 304, LAYER_RIGHTSET)
                elseif EnelgyDigit == 3 then
                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 570, 304, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 560, 304, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 550, 304, LAYER_RIGHTSET)
                elseif EnelgyDigit == 4 then
                    A.Appli_R_Enelgy_A = createActor(G.In_Text.Set[57 + Enelgy_A], 580, 304, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_B = createActor(G.In_Text.Set[57 + Enelgy_B], 570, 304, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_C = createActor(G.In_Text.Set[57 + Enelgy_C], 560, 304, LAYER_RIGHTSET)
                    A.Appli_R_Enelgy_D = createActor(G.In_Text.Set[57 + Enelgy_D], 550, 304, LAYER_RIGHTSET)
                end
            end
        end
        if ChoisDeep2 ~= ChoisDeep2Former then
            local r2_439 = MOVER_SETFACE
            addMover(A.appli_U, -1, 1, r2_439, G.In_Name.Set[RightAppliNum[ChoisDeep2]])
            text_apmessage(RightAppliNum[ChoisDeep2])
            local r2_440 = MOVER_SETFACE
            addMover(A.Picture, -1, 1, r2_440, G.In_Picture_Setup.set[RightAppliNum[ChoisDeep2]])
            ChoisDeep2Former = ChoisDeep2
        end
        if BUTTON_TRIGBtime == 1 then
            playSound(S.Cansel)
            vanish(A.Bar_Blue_R)
            MoveBlueDeep2 = 0
            MoveAllDeep2Num = 0
            ChoisDeep2 = 1
            AfterChois = 4
            vanish(A.Icon_Scommand)
            addMover(A.Bar_Blue_L, -1, 1, MOVER_SETPOSITION, 159, 160)
            ChoisDeep1 = 3
            ScommandNum = 0
            local r2_441 = MOVER_SETFACE
            addMover(A.appli_U, -1, 1, r2_441, G.In_Name.Set[163])
            text_apmessage(163)
            local r2_442 = MOVER_SETFACE
            addMover(A.Picture, -1, 1, r2_442, G.In_Picture_Setup.set[163])
        end
        if BUTTON_TRIGAtime == 1 then
            playSound(S.Lifeget)
            local r2_443 = getY(A.Icon_Scommand)
            if ScommandNum == 0 then
                if isAlive(A.Icon_Scommand1) == true then
                    vanish(A.Icon_Scommand1)
                end
                A.Icon_Scommand1 = createActor(G.In_Command.set[7], 331, r2_443 + 5, LAYER_RIGHTSET)
                local r2_444 = MOVER_SETFACE
                addMover(A.Icon_Scommand, -1, 1, r2_444, G.In_Command.selectS2[1])
                save.AddSetting_S[1] = RightAppliNum[ChoisDeep2]
                ScommandNum = 1
            elseif ScommandNum == 1 then
                if isAlive(A.Icon_Scommand2) == true then
                    vanish(A.Icon_Scommand2)
                end
                A.Icon_Scommand2 = createActor(G.In_Command.set[8], 331, r2_443 + 5, LAYER_RIGHTSET)
                local r2_445 = MOVER_SETFACE
                addMover(A.Icon_Scommand, -1, 1, r2_445, G.In_Command.selectS3[1])
                save.AddSetting_S[2] = RightAppliNum[ChoisDeep2]
                ScommandNum = 2
            elseif ScommandNum == 2 then
                if isAlive(A.Icon_Scommand3) == true then
                    vanish(A.Icon_Scommand3)
                end
                A.Icon_Scommand3 = createActor(G.In_Command.set[9], 331, r2_443 + 5, LAYER_RIGHTSET)
                local r2_446 = MOVER_SETFACE
                addMover(A.Icon_Scommand, -1, 1, r2_446, G.In_Command.selectS4[1])
                save.AddSetting_S[3] = RightAppliNum[ChoisDeep2]
                ScommandNum = 3
            else
                if isAlive(A.Icon_Scommand4) == true then
                    vanish(A.Icon_Scommand4)
                end
                A.Icon_Scommand4 = createActor(G.In_Command.set[10], 331, r2_443 + 5, LAYER_RIGHTSET)
                save.AddSetting_S[4] = RightAppliNum[ChoisDeep2]
                ScommandNum = 0
                vanish(A.Icon_Scommand)
                vanish(A.Bar_Blue_R)
                MoveBlueDeep2 = 0
                MoveAllDeep2Num = 0
                ChoisDeep2 = 1
                AfterChois = 4
                addMover(A.Bar_Blue_L, -1, 1, MOVER_SETPOSITION, 159, 160)
                ChoisDeep1 = 3
                local r2_447 = MOVER_SETFACE
                addMover(A.appli_U, -1, 1, r2_447, G.In_Name.Set[163])
                text_apmessage(163)
                local r2_448 = MOVER_SETFACE
                addMover(A.Picture, -1, 1, r2_448, G.In_Picture_Setup.set[163])
            end
        end
        local r2_449, r2_450 = nil, nil
        local r2_451 = r2_449
        for r2_452 = 2, 4 do
            local r2_453
            if r2_452 == 2 then
                r2_453 = A.Icon_Scommand2
            elseif r2_452 == 3 then
                r2_453 = A.Icon_Scommand3
            elseif r2_452 == 4 then
                r2_453 = A.Icon_Scommand4
            else
                r2_453 = r2_451
            end
            if isAlive(r2_453) then
                for r2_454 = 1, r2_452 - 1 do
                    local r2_455 = save.AddSetting_S[r2_452]
                    local r2_456 = save.AddSetting_S[r2_454]
                    if r2_455 == r2_456 then
                        local r2_457
                        if r2_454 == 1 then
                            r2_457 = A.Icon_Scommand1
                        elseif r2_454 == 2 then
                            r2_457 = A.Icon_Scommand2
                        elseif r2_454 == 3 then
                            r2_457 = A.Icon_Scommand3
                        else
                            r2_457 = r2_457
                        end
                        local r2_458 = MOVER_SETPOS
                        local r2_459 = getX(r2_457) - 3
                        local r2_460 = getY(r2_457)
                        addMover(r2_453, -1, 1, r2_458, r2_459, r2_460 - 4)
                    end
                end
            end
        end
    end
    if TitleChois == 2 and AfterChois == 6 and ChoisTime < 25 then
        ChoisTime = ChoisTime + 1
        y = getY(A.Bar_Blue_M)
        Lx = getX(A.Bar_2Left)
        Ly = getY(A.Bar_2Left)
        Cx = getX(A.Bar_2Center)
        Cy = getY(A.Bar_2Center)
        Rx = getX(A.Bar_2Right)
        Ry = getY(A.Bar_2Right)
        Sx = getX(A.Setting)
        Sy = getY(A.Setting)
        Mx = getX(A.Set_Memo)
        My = getY(A.Set_Memo)
        addMover(A.Bar_Blue_M, -1, 1, MOVER_SETPOSITION, 320, y + 5.8)
        addMover(A.Bar_2Left, -1, 1, MOVER_SETPOSITION, Lx, Ly + 5.8)
        addMover(A.Bar_2Center, -1, 1, MOVER_SETPOSITION, Cx, Cy + 5.8)
        addMover(A.Bar_2Right, -1, 1, MOVER_SETPOSITION, Rx, Ry + 5.8)
        addMover(A.Setting, -1, 1, MOVER_SETPOSITION, Sx, Sy + 5.8)
        addMover(A.Set_Memo, -1, 1, MOVER_SETPOSITION, Mx, My + 5.8)
        addMover(A.Bar_1Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_1Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_1Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Stageselect, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_3Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_3Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_3Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Save, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_4Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_4Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_4Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Load, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_5Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_5Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_5Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Replay, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_6Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_6Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_6Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Title, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.LeftWindow, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.RightWindow, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.UnderWindow, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.BackSetting, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.Bar_Blue_L, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.Bg_Intermission, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
    end
    if TitleChois == 2 and AfterChois == 6 and ChoisTime >= 25 then
        vanish(A.LeftWindow)
        vanish(A.RightWindow)
        vanish(A.UnderWindow)
        vanish(A.BackSetting)
        vanish(A.Bar_Blue_L)
        ChoisDeep1 = 1
        ChoisDeep1Former = 1
        AfterChois = 0
        ChoisTime = 0
        timer = 0
    end
    if TitleChois == 3 and AfterChois == 2 then
        ChoisDeep1 = savesys.RecSaveDataNo
        loadsave1 = loadFile("save/save1"..AP_SEED)
        save1 = deserialize(loadsave1)
        loadsave2 = loadFile("save/save2"..AP_SEED)
        save2 = deserialize(loadsave2)
        loadsave3 = loadFile("save/save3"..AP_SEED)
        save3 = deserialize(loadsave3)
        A.SaveWindow1 = createActor(G.In_Window.Set[1], -320, 130, LAYER_WINDOW)
        A.SaveWindow2 = createActor(G.In_Window.Set[1], -448, 270, LAYER_WINDOW)
        A.SaveWindow3 = createActor(G.In_Window.Set[1], -576, 410, LAYER_WINDOW)
        A.Bar_Blue_L = createActor(G.In_Bar.Blue_L, 320, 630 + (ChoisDeep1 - 1) * 140, LAYER_BAR_BLUE)
        A.BackSave = createActor(G.Bg_Save, 320, 240, LAYER_BG)
        AfterChois = 3
    end
    if TitleChois == 3 and AfterChois == 3 and timer < 10 then
        SWx1 = getX(A.SaveWindow1)
        SWx2 = getX(A.SaveWindow2)
        SWx3 = getX(A.SaveWindow3)
        BLy = getY(A.Bar_Blue_L)
        addMover(A.SaveWindow1, -1, 1, MOVER_SETPOSITION, SWx1 + 64, 130)
        addMover(A.SaveWindow2, -1, 1, MOVER_SETPOSITION, SWx2 + 64, 270)
        addMover(A.SaveWindow3, -1, 1, MOVER_SETPOSITION, SWx3 + 64, 410)
        addMover(A.Bar_Blue_L, -1, 1, MOVER_SETPOSITION, 320, BLy - 50)
        addMover(A.BackSave, -1, 1, MOVER_SETALPHA, timer * 25.5)
        addMover(A.Bg_Intermission, -1, 1, MOVER_SETALPHA, 250 - timer * 25.5)
        timer = timer + 1
    elseif TitleChois == 3 and AfterChois == 3 and timer < 12 then
        SWx2 = getX(A.SaveWindow2)
        SWx3 = getX(A.SaveWindow3)
        addMover(A.SaveWindow2, -1, 1, MOVER_SETPOSITION, SWx2 + 64, 270)
        addMover(A.SaveWindow3, -1, 1, MOVER_SETPOSITION, SWx3 + 64, 410)
        timer = timer + 1
    elseif TitleChois == 3 and AfterChois == 3 and timer < 14 then
        SWx3 = getX(A.SaveWindow3)
        addMover(A.SaveWindow3, -1, 1, MOVER_SETPOSITION, SWx3 + 64, 410)
        timer = timer + 1
    elseif TitleChois == 3 and AfterChois == 3 then
        local r2_461 = timer
        if r2_461 >= 14 then
            if save1.Check == 1 then
                A.file01 = createActor(G.In_Text.Set[44], 170, 83, LAYER_TEXT)
                A.text01 = createActor(G.In_Text.Set[85], 300, 140, LAYER_TEXT)
                if save1.Clearstage <= 9 then
                    A.Cla01 = createActor(G.In_Text.Set[98], 450, 120, LAYER_TEXT)
                    addMover(A.Cla01, -1, 1, MOVER_SETZOOM, -1, 1)
                else
                    local r2_462 = save1.Clearstage
                    if r2_462 >= 10 and save1.Cleargame == 0 then
                        A.Cla01 = createActor(G.In_Text.Set[99], 450, 120, LAYER_TEXT)
                        addMover(A.Cla01, -1, 1, MOVER_SETZOOM, -1, 1)
                    else
                        A.Cla01 = createActor(G.In_Text.Set[98], 430, 120, LAYER_TEXT)
                        A.Cla01B = createActor(G.In_Text.Set[99], 490, 120, LAYER_TEXT)
                        addMover(A.Cla01, -1, 1, MOVER_SETZOOM, -1, 1)
                        addMover(A.Cla01B, -1, 1, MOVER_SETZOOM, -1, 1)
                    end
                end
                local r2_463 = save1.Clearstage
                STAGE_1A = r2_463 % 10
                local r2_464 = save1.Clearstage
                STAGE_1B = (r2_464 - STAGE_1A) / 10 % 10
                A.STAGE_1A = createActor(G.In_Text.Set[86 + STAGE_1A], 270, 106, LAYER_TEXT)
                A.STAGE_1B = createActor(G.In_Text.Set[86 + STAGE_1B], 255, 106, LAYER_TEXT)
                if STAGE_1B == 0 then
                    local r2_465 = MOVER_SETFACE
                    addMover(A.STAGE_1B, -1, 1, r2_465, G.In_Text.Set[79])
                    addMover(A.STAGE_1A, -1, 1, MOVER_SETPOSITION, 255, 106)
                end
                local r2_466 = save1.Clearmission
                MISSION_1A = r2_466 % 10
                local r2_467 = save1.Clearmission
                MISSION_1B = (r2_467 - MISSION_1A) / 10 % 10
                local r2_468 = save1.Clearmission
                MISSION_1C = (r2_468 - MISSION_1A - MISSION_1B * 10) / 100 % 10
                A.MISSION_1A = createActor(G.In_Text.Set[86 + MISSION_1A], 285, 129, LAYER_TEXT)
                A.MISSION_1B = createActor(G.In_Text.Set[86 + MISSION_1B], 270, 129, LAYER_TEXT)
                A.MISSION_1C = createActor(G.In_Text.Set[86 + MISSION_1C], 255, 129, LAYER_TEXT)
                if MISSION_1C == 0 then
                    local r2_469 = MOVER_SETFACE
                    addMover(A.MISSION_1C, -1, 1, r2_469, G.In_Text.Set[79])
                    addMover(A.MISSION_1B, -1, 1, MOVER_SETPOSITION, 255, 129)
                    addMover(A.MISSION_1A, -1, 1, MOVER_SETPOSITION, 270, 129)
                    if MISSION_1B == 0 then
                        local r2_470 = MOVER_SETFACE
                        addMover(A.MISSION_1B, -1, 1, r2_470, G.In_Text.Set[79])
                        addMover(A.MISSION_1A, -1, 1, MOVER_SETPOSITION, 255, 129)
                    end
                end
                local r2_471 = save1.TotalTime
                TIME_1CON = r2_471 % 60
                local r2_472 = save1.TotalTime
                TIME_1A = (r2_472 - TIME_1CON) / 60 % 10
                local r2_473 = save1.TotalTime
                TIME_1B = (r2_473 - TIME_1CON - TIME_1A * 60) / 600 % 6
                local r2_474 = save1.TotalTime
                TIME_1C = (r2_474 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600) / 3600 % 10
                local r2_475 = save1.TotalTime
                TIME_1D = (r2_475 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600 - TIME_1C * 3600) / 36000 % 6
                local r2_476 = save1.TotalTime
                TIME_1E = (r2_476 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600 - TIME_1C * 3600 - TIME_1D * 36000) / 216000 % 10
                local r2_477 = save1.TotalTime
                TIME_1F = (r2_477 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600 - TIME_1C * 3600 - TIME_1D * 36000 - TIME_1E * 216000) / 2160000 % 10
                A.TIME_1A = createActor(G.In_Text.Set[86 + TIME_1A], 340, 152, LAYER_TEXT)
                A.TIME_1B = createActor(G.In_Text.Set[86 + TIME_1B], 325, 152, LAYER_TEXT)
                A.TIME_1AMONGa = createActor(G.In_Text.Set[96], 315, 152, LAYER_TEXT)
                A.TIME_1C = createActor(G.In_Text.Set[86 + TIME_1C], 305, 152, LAYER_TEXT)
                A.TIME_1D = createActor(G.In_Text.Set[86 + TIME_1D], 290, 152, LAYER_TEXT)
                A.TIME_1AMONGb = createActor(G.In_Text.Set[96], 280, 152, LAYER_TEXT)
                A.TIME_1E = createActor(G.In_Text.Set[86 + TIME_1E], 270, 152, LAYER_TEXT)
                A.TIME_1F = createActor(G.In_Text.Set[86 + TIME_1F], 255, 152, LAYER_TEXT)
                num_separate(save1.Totalscore)
                A.SCORE_1 = {}
                for r2_478 = 1, 8 do
                    A.SCORE_1[r2_478] = createActor(G.In_Text.Set[86 + PLACE[r2_478]], 390 - 15 * r2_478, 175, LAYER_TEXT)
                end
                num_separate(save1.Tasseiritu)
                A.CLEAR_1 = {}
                for r2_479 = 1, 3 do
                    A.CLEAR_1[r2_479] = createActor(G.In_Text.Set[86 + PLACE[r2_479]], 525 - 15 * r2_479, 175, LAYER_TEXT)
                end
                A.CLEAR_1PA = createActor(G.In_Text.Set[97], 525, 175, LAYER_TEXT)
                if PLACE[3] == 0 then
                    local r2_480 = MOVER_SETFACE
                    addMover(A.CLEAR_1[3], -1, 1, r2_480, G.In_Text.Set[79])
                    addMover(A.CLEAR_1[2], -1, 1, MOVER_SETPOSITION, 480, 175)
                    addMover(A.CLEAR_1[1], -1, 1, MOVER_SETPOSITION, 495, 175)
                    addMover(A.CLEAR_1PA, -1, 1, MOVER_SETPOSITION, 510, 175)
                    if PLACE[2] == 0 then
                        local r2_481 = MOVER_SETFACE
                        addMover(A.CLEAR_1[2], -1, 1, r2_481, G.In_Text.Set[79])
                        addMover(A.CLEAR_1[1], -1, 1, MOVER_SETPOSITION, 480, 175)
                        addMover(A.CLEAR_1PA, -1, 1, MOVER_SETPOSITION, 495, 175)
                    end
                end
            else
                A.Nodata1 = createActor(G.In_Text.Set[47], 320, 130, LAYER_TEXT)
            end
            if save2.Check == 1 then
                A.file02 = createActor(G.In_Text.Set[45], 170, 223, LAYER_TEXT)
                A.text02 = createActor(G.In_Text.Set[85], 300, 280, LAYER_TEXT)
                if save2.Clearstage <= 9 then
                    A.Cla02 = createActor(G.In_Text.Set[98], 450, 260, LAYER_TEXT)
                    addMover(A.Cla02, -1, 1, MOVER_SETZOOM, -1, 1)
                else
                    local r2_482 = save2.Clearstage
                    if r2_482 >= 10 and save2.Cleargame == 0 then
                        A.Cla02 = createActor(G.In_Text.Set[99], 450, 260, LAYER_TEXT)
                        addMover(A.Cla02, -1, 1, MOVER_SETZOOM, -1, 1)
                    else
                        A.Cla02 = createActor(G.In_Text.Set[98], 430, 260, LAYER_TEXT)
                        A.Cla02B = createActor(G.In_Text.Set[99], 490, 260, LAYER_TEXT)
                        addMover(A.Cla02, -1, 1, MOVER_SETZOOM, -1, 1)
                        addMover(A.Cla02B, -1, 1, MOVER_SETZOOM, -1, 1)
                    end
                end
                local r2_483 = save2.Clearstage
                STAGE_2A = r2_483 % 10
                local r2_484 = save2.Clearstage
                STAGE_2B = (r2_484 - STAGE_2A) / 10 % 10
                A.STAGE_2A = createActor(G.In_Text.Set[86 + STAGE_2A], 270, 246, LAYER_TEXT)
                A.STAGE_2B = createActor(G.In_Text.Set[86 + STAGE_2B], 255, 246, LAYER_TEXT)
                if STAGE_2B == 0 then
                    local r2_485 = MOVER_SETFACE
                    addMover(A.STAGE_2B, -1, 1, r2_485, G.In_Text.Set[79])
                    addMover(A.STAGE_2A, -1, 1, MOVER_SETPOSITION, 255, 246)
                end
                local r2_486 = save2.Clearmission
                MISSION_2A = r2_486 % 10
                local r2_487 = save2.Clearmission
                MISSION_2B = (r2_487 - MISSION_2A) / 10 % 10
                local r2_488 = save2.Clearmission
                MISSION_2C = (r2_488 - MISSION_2A - MISSION_2B * 10) / 100 % 10
                A.MISSION_2A = createActor(G.In_Text.Set[86 + MISSION_2A], 285, 269, LAYER_TEXT)
                A.MISSION_2B = createActor(G.In_Text.Set[86 + MISSION_2B], 270, 269, LAYER_TEXT)
                A.MISSION_2C = createActor(G.In_Text.Set[86 + MISSION_2C], 255, 269, LAYER_TEXT)
                if MISSION_2C == 0 then
                    local r2_489 = MOVER_SETFACE
                    addMover(A.MISSION_2C, -1, 1, r2_489, G.In_Text.Set[79])
                    addMover(A.MISSION_2B, -1, 1, MOVER_SETPOSITION, 255, 269)
                    addMover(A.MISSION_2A, -1, 1, MOVER_SETPOSITION, 270, 269)
                    if MISSION_2B == 0 then
                        local r2_490 = MOVER_SETFACE
                        addMover(A.MISSION_2B, -1, 1, r2_490, G.In_Text.Set[79])
                        addMover(A.MISSION_2A, -1, 1, MOVER_SETPOSITION, 255, 269)
                    end
                end
                local r2_491 = save2.TotalTime
                TIME_2CON = r2_491 % 60
                local r2_492 = save2.TotalTime
                TIME_2A = (r2_492 - TIME_2CON) / 60 % 10
                local r2_493 = save2.TotalTime
                TIME_2B = (r2_493 - TIME_2CON - TIME_2A * 60) / 600 % 6
                local r2_494 = save2.TotalTime
                TIME_2C = (r2_494 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600) / 3600 % 10
                local r2_495 = save2.TotalTime
                TIME_2D = (r2_495 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600 - TIME_2C * 3600) / 36000 % 6
                local r2_496 = save2.TotalTime
                TIME_2E = (r2_496 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600 - TIME_2C * 3600 - TIME_2D * 36000) / 216000 % 10
                local r2_497 = save2.TotalTime
                TIME_2F = (r2_497 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600 - TIME_2C * 3600 - TIME_2D * 36000 - TIME_2E * 216000) / 2160000 % 10
                A.TIME_2A = createActor(G.In_Text.Set[86 + TIME_2A], 340, 292, LAYER_TEXT)
                A.TIME_2B = createActor(G.In_Text.Set[86 + TIME_2B], 325, 292, LAYER_TEXT)
                A.TIME_2AMONGa = createActor(G.In_Text.Set[96], 315, 292, LAYER_TEXT)
                A.TIME_2C = createActor(G.In_Text.Set[86 + TIME_2C], 305, 292, LAYER_TEXT)
                A.TIME_2D = createActor(G.In_Text.Set[86 + TIME_2D], 290, 292, LAYER_TEXT)
                A.TIME_2AMONGb = createActor(G.In_Text.Set[96], 280, 292, LAYER_TEXT)
                A.TIME_2E = createActor(G.In_Text.Set[86 + TIME_2E], 270, 292, LAYER_TEXT)
                A.TIME_2F = createActor(G.In_Text.Set[86 + TIME_2F], 255, 292, LAYER_TEXT)
                num_separate(save2.Totalscore)
                A.SCORE_2 = {}
                for r2_498 = 1, 8 do
                    A.SCORE_2[r2_498] = createActor(G.In_Text.Set[86 + PLACE[r2_498]], 390 - 15 * r2_498, 315, LAYER_TEXT)
                end
                num_separate(save2.Tasseiritu)
                A.CLEAR_2 = {}
                for r2_499 = 1, 3 do
                    A.CLEAR_2[r2_499] = createActor(G.In_Text.Set[86 + PLACE[r2_499]], 525 - 15 * r2_499, 315, LAYER_TEXT)
                end
                A.CLEAR_2PA = createActor(G.In_Text.Set[97], 525, 315, LAYER_TEXT)
                if PLACE[3] == 0 then
                    local r2_500 = MOVER_SETFACE
                    addMover(A.CLEAR_2[3], -1, 1, r2_500, G.In_Text.Set[79])
                    addMover(A.CLEAR_2[2], -1, 1, MOVER_SETPOSITION, 480, 315)
                    addMover(A.CLEAR_2[1], -1, 1, MOVER_SETPOSITION, 495, 315)
                    addMover(A.CLEAR_2PA, -1, 1, MOVER_SETPOSITION, 510, 315)
                    if PLACE[2] == 0 then
                        local r2_501 = MOVER_SETFACE
                        addMover(A.CLEAR_2[2], -1, 1, r2_501, G.In_Text.Set[79])
                        addMover(A.CLEAR_2[1], -1, 1, MOVER_SETPOSITION, 480, 315)
                        addMover(A.CLEAR_2PA, -1, 1, MOVER_SETPOSITION, 495, 315)
                    end
                end
            else
                A.Nodata2 = createActor(G.In_Text.Set[47], 320, 270, LAYER_TEXT)
            end
            if save3.Check == 1 then
                A.file03 = createActor(G.In_Text.Set[46], 170, 363, LAYER_TEXT)
                A.text03 = createActor(G.In_Text.Set[85], 300, 420, LAYER_TEXT)
                if save3.Clearstage <= 9 then
                    A.Cla03 = createActor(G.In_Text.Set[98], 450, 400, LAYER_TEXT)
                    addMover(A.Cla03, -1, 1, MOVER_SETZOOM, -1, 1)
                else
                    local r2_502 = save3.Clearstage
                    if r2_502 >= 10 and save3.Cleargame == 0 then
                        A.Cla03 = createActor(G.In_Text.Set[99], 450, 400, LAYER_TEXT)
                        addMover(A.Cla03, -1, 1, MOVER_SETZOOM, -1, 1)
                    else
                        A.Cla03 = createActor(G.In_Text.Set[98], 430, 400, LAYER_TEXT)
                        A.Cla03B = createActor(G.In_Text.Set[99], 490, 400, LAYER_TEXT)
                        addMover(A.Cla03, -1, 1, MOVER_SETZOOM, -1, 1)
                        addMover(A.Cla03B, -1, 1, MOVER_SETZOOM, -1, 1)
                    end
                end
                local r2_503 = save3.Clearstage
                STAGE_3A = r2_503 % 10
                local r2_504 = save3.Clearstage
                STAGE_3B = (r2_504 - STAGE_3A) / 10 % 10
                A.STAGE_3A = createActor(G.In_Text.Set[86 + STAGE_3A], 270, 386, LAYER_TEXT)
                A.STAGE_3B = createActor(G.In_Text.Set[86 + STAGE_3B], 255, 386, LAYER_TEXT)
                if STAGE_3B == 0 then
                    local r2_505 = MOVER_SETFACE
                    addMover(A.STAGE_3B, -1, 1, r2_505, G.In_Text.Set[79])
                    addMover(A.STAGE_3A, -1, 1, MOVER_SETPOSITION, 255, 386)
                end
                local r2_506 = save3.Clearmission
                MISSION_3A = r2_506 % 10
                local r2_507 = save3.Clearmission
                MISSION_3B = (r2_507 - MISSION_3A) / 10 % 10
                local r2_508 = save3.Clearmission
                MISSION_3C = (r2_508 - MISSION_3A - MISSION_3B * 10) / 100 % 10
                A.MISSION_3A = createActor(G.In_Text.Set[86 + MISSION_3A], 285, 409, LAYER_TEXT)
                A.MISSION_3B = createActor(G.In_Text.Set[86 + MISSION_3B], 270, 409, LAYER_TEXT)
                A.MISSION_3C = createActor(G.In_Text.Set[86 + MISSION_3C], 255, 409, LAYER_TEXT)
                if MISSION_3C == 0 then
                    local r2_509 = MOVER_SETFACE
                    addMover(A.MISSION_3C, -1, 1, r2_509, G.In_Text.Set[79])
                    addMover(A.MISSION_3B, -1, 1, MOVER_SETPOSITION, 255, 409)
                    addMover(A.MISSION_3A, -1, 1, MOVER_SETPOSITION, 270, 409)
                    if MISSION_3B == 0 then
                        local r2_510 = MOVER_SETFACE
                        addMover(A.MISSION_3B, -1, 1, r2_510, G.In_Text.Set[79])
                        addMover(A.MISSION_3A, -1, 1, MOVER_SETPOSITION, 255, 409)
                    end
                end
                local r2_511 = save3.TotalTime
                TIME_3CON = r2_511 % 60
                local r2_512 = save3.TotalTime
                TIME_3A = (r2_512 - TIME_3CON) / 60 % 10
                local r2_513 = save3.TotalTime
                TIME_3B = (r2_513 - TIME_3CON - TIME_3A * 60) / 600 % 6
                local r2_514 = save3.TotalTime
                TIME_3C = (r2_514 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600) / 3600 % 10
                local r2_515 = save3.TotalTime
                TIME_3D = (r2_515 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600 - TIME_3C * 3600) / 36000 % 6
                local r2_516 = save3.TotalTime
                TIME_3E = (r2_516 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600 - TIME_3C * 3600 - TIME_3D * 36000) / 216000 % 10
                local r2_517 = save3.TotalTime
                TIME_3F = (r2_517 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600 - TIME_3C * 3600 - TIME_3D * 36000 - TIME_3E * 216000) / 2160000 % 10
                A.TIME_3A = createActor(G.In_Text.Set[86 + TIME_3A], 340, 432, LAYER_TEXT)
                A.TIME_3B = createActor(G.In_Text.Set[86 + TIME_3B], 325, 432, LAYER_TEXT)
                A.TIME_3AMONGa = createActor(G.In_Text.Set[96], 315, 432, LAYER_TEXT)
                A.TIME_3C = createActor(G.In_Text.Set[86 + TIME_3C], 305, 432, LAYER_TEXT)
                A.TIME_3D = createActor(G.In_Text.Set[86 + TIME_3D], 290, 432, LAYER_TEXT)
                A.TIME_3AMONGb = createActor(G.In_Text.Set[96], 280, 432, LAYER_TEXT)
                A.TIME_3E = createActor(G.In_Text.Set[86 + TIME_3E], 270, 432, LAYER_TEXT)
                A.TIME_3F = createActor(G.In_Text.Set[86 + TIME_3F], 255, 432, LAYER_TEXT)
                num_separate(save3.Totalscore)
                A.SCORE_3 = {}
                for r2_518 = 1, 8 do
                    A.SCORE_3[r2_518] = createActor(G.In_Text.Set[86 + PLACE[r2_518]], 390 - 15 * r2_518, 455, LAYER_TEXT)
                end
                num_separate(save3.Tasseiritu)
                A.CLEAR_3 = {}
                for r2_519 = 1, 3 do
                    A.CLEAR_3[r2_519] = createActor(G.In_Text.Set[86 + PLACE[r2_519]], 525 - 15 * r2_519, 455, LAYER_TEXT)
                end
                A.CLEAR_3PA = createActor(G.In_Text.Set[97], 525, 455, LAYER_TEXT)
                if PLACE[3] == 0 then
                    local r2_520 = MOVER_SETFACE
                    addMover(A.CLEAR_3[3], -1, 1, r2_520, G.In_Text.Set[79])
                    addMover(A.CLEAR_3[2], -1, 1, MOVER_SETPOSITION, 480, 455)
                    addMover(A.CLEAR_3[1], -1, 1, MOVER_SETPOSITION, 495, 455)
                    addMover(A.CLEAR_3PA, -1, 1, MOVER_SETPOSITION, 510, 455)
                    if PLACE[2] == 0 then
                        local r2_521 = MOVER_SETFACE
                        addMover(A.CLEAR_3[2], -1, 1, r2_521, G.In_Text.Set[79])
                        addMover(A.CLEAR_3[1], -1, 1, MOVER_SETPOSITION, 480, 455)
                        addMover(A.CLEAR_3PA, -1, 1, MOVER_SETPOSITION, 495, 455)
                    end
                end
            else
                A.Nodata3 = createActor(G.In_Text.Set[47], 320, 410, LAYER_TEXT)
            end
            AfterChois = 4
        end
    end
    if TitleChois == 3 and AfterChois == 4 then
        timer = timer + 1
    end
    if TitleChois == 3 and AfterChois == 4 then
        local r2_522 = timer
        if r2_522 >= 16 then
            BUTTON_UPtime = getJoyPressCount(BUTTON_UP)
            if BUTTON_UPtime == 1 then
                playSound(S.Titleselect)
                if ChoisDeep1 == 1 then
                    ChoisDeep1 = 3
                    MoveBlueDeep1 = MoveBlueDeep1 + 280
                else
                    ChoisDeep1 = ChoisDeep1 - 1
                    MoveBlueDeep1 = MoveBlueDeep1 - 140
                end
            end
            BUTTON_DOWNtime = getJoyPressCount(BUTTON_DOWN)
            if BUTTON_DOWNtime == 1 then
                playSound(S.Titleselect)
                if ChoisDeep1 == 3 then
                    ChoisDeep1 = 1
                    MoveBlueDeep1 = MoveBlueDeep1 - 280
                else
                    ChoisDeep1 = ChoisDeep1 + 1
                    MoveBlueDeep1 = MoveBlueDeep1 + 140
                end
            end
            local r2_523 = MoveBlueDeep1
            if r2_523 > 0 then
                y = getY(A.Bar_Blue_L)
                addMover(A.Bar_Blue_L, -1, 1, MOVER_SETPOSITION, 320, y + 10)
                MoveBlueDeep1 = MoveBlueDeep1 - 10
            end
            if MoveBlueDeep1 < 0 then
                y = getY(A.Bar_Blue_L)
                addMover(A.Bar_Blue_L, -1, 1, MOVER_SETPOSITION, 320, y - 10)
                MoveBlueDeep1 = MoveBlueDeep1 + 10
            end
            if BUTTON_TRIGBtime == 1 then
                playSound(S.Cansel)
                BUTTON_TRIGBtime = BUTTON_TRIGBtime + 1
                AfterChois = 6
                for r2_524, r2_525 in pairs(iLayerActors(LAYER_TEXT)) do
                    vanish(r2_525)
                end
            end
        end
    end
    if TitleChois == 3 and AfterChois == 4 and BUTTON_TRIGAtime == 1 then
        BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
        if ChoisDeep1 == 1 then
            if save1.Check == 1 then
                playSound(S.Lockon)
                A.Blackfilter = createActor(G.Ef_Black, 320, 240, LAYER_CHECKTEXT)
                addMover(A.Blackfilter, -1, 1, MOVER_SETALPHA, 100)
                addMover(A.Blackfilter, -1, 1, MOVER_SETZOOM, 64, 48)
                A.YESNOWindow = createActor(G.In_Window.Set[8], 320, 140, LAYER_CHECKTEXT)
                AfterChois = 5
            else
                playSound(S.Itemget)
                save.Check = 1
                save1 = serialize(save)
                saveFile("save/save1"..AP_SEED, save1)
                if isAlive(A.Nodata1) == true then
                    vanish(A.Nodata1)
                end
                loadsave1 = loadFile("save/save1"..AP_SEED)
                save1 = deserialize(loadsave1)
                if save1.Check == 1 and isAlive(A.file01) == false then
                    A.file01 = createActor(G.In_Text.Set[44], 170, 83, LAYER_TEXT)
                    A.text01 = createActor(G.In_Text.Set[85], 300, 140, LAYER_TEXT)
                    if save1.Clearstage <= 9 then
                        A.Cla01 = createActor(G.In_Text.Set[98], 450, 120, LAYER_TEXT)
                        addMover(A.Cla01, -1, 1, MOVER_SETZOOM, -1, 1)
                    else
                        local r2_526 = save1.Clearstage
                        if r2_526 >= 10 and save1.Cleargame == 0 then
                            A.Cla01 = createActor(G.In_Text.Set[99], 450, 120, LAYER_TEXT)
                            addMover(A.Cla02, -1, 1, MOVER_SETZOOM, -1, 1)
                        else
                            A.Cla01 = createActor(G.In_Text.Set[98], 430, 120, LAYER_TEXT)
                            A.Cla01B = createActor(G.In_Text.Set[99], 490, 120, LAYER_TEXT)
                            addMover(A.Cla01, -1, 1, MOVER_SETZOOM, -1, 1)
                            addMover(A.Cla01B, -1, 1, MOVER_SETZOOM, -1, 1)
                        end
                    end
                    local r2_527 = save1.Clearstage
                    STAGE_1A = r2_527 % 10
                    local r2_528 = save1.Clearstage
                    STAGE_1B = (r2_528 - STAGE_1A) / 10 % 10
                    A.STAGE_1A = createActor(G.In_Text.Set[86 + STAGE_1A], 270, 106, LAYER_TEXT)
                    A.STAGE_1B = createActor(G.In_Text.Set[86 + STAGE_1B], 255, 106, LAYER_TEXT)
                    if STAGE_1B == 0 then
                        local r2_529 = MOVER_SETFACE
                        addMover(A.STAGE_1B, -1, 1, r2_529, G.In_Text.Set[79])
                        addMover(A.STAGE_1A, -1, 1, MOVER_SETPOSITION, 255, 106)
                    end
                    local r2_530 = save1.Clearmission
                    MISSION_1A = r2_530 % 10
                    local r2_531 = save1.Clearmission
                    MISSION_1B = (r2_531 - MISSION_1A) / 10 % 10
                    local r2_532 = save1.Clearmission
                    MISSION_1C = (r2_532 - MISSION_1A - MISSION_1B * 10) / 100 % 10
                    A.MISSION_1A = createActor(G.In_Text.Set[86 + MISSION_1A], 285, 129, LAYER_TEXT)
                    A.MISSION_1B = createActor(G.In_Text.Set[86 + MISSION_1B], 270, 129, LAYER_TEXT)
                    A.MISSION_1C = createActor(G.In_Text.Set[86 + MISSION_1C], 255, 129, LAYER_TEXT)
                    if MISSION_1C == 0 then
                        local r2_533 = MOVER_SETFACE
                        addMover(A.MISSION_1C, -1, 1, r2_533, G.In_Text.Set[79])
                        addMover(A.MISSION_1B, -1, 1, MOVER_SETPOSITION, 255, 129)
                        addMover(A.MISSION_1A, -1, 1, MOVER_SETPOSITION, 270, 129)
                        if MISSION_1B == 0 then
                            local r2_534 = MOVER_SETFACE
                            addMover(A.MISSION_1B, -1, 1, r2_534, G.In_Text.Set[79])
                            addMover(A.MISSION_1A, -1, 1, MOVER_SETPOSITION, 255, 129)
                        end
                    end
                    local r2_535 = save1.TotalTime
                    TIME_1CON = r2_535 % 60
                    local r2_536 = save1.TotalTime
                    TIME_1A = (r2_536 - TIME_1CON) / 60 % 10
                    local r2_537 = save1.TotalTime
                    TIME_1B = (r2_537 - TIME_1CON - TIME_1A * 60) / 600 % 6
                    local r2_538 = save1.TotalTime
                    TIME_1C = (r2_538 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600) / 3600 % 10
                    local r2_539 = save1.TotalTime
                    TIME_1D = (r2_539 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600 - TIME_1C * 3600) / 36000 % 6
                    local r2_540 = save1.TotalTime
                    TIME_1E = (r2_540 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600 - TIME_1C * 3600 - TIME_1D * 36000) / 216000 % 10
                    local r2_541 = save1.TotalTime
                    TIME_1F = (r2_541 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600 - TIME_1C * 3600 - TIME_1D * 36000 - TIME_1E * 216000) / 2160000 % 10
                    A.TIME_1A = createActor(G.In_Text.Set[86 + TIME_1A], 340, 152, LAYER_TEXT)
                    A.TIME_1B = createActor(G.In_Text.Set[86 + TIME_1B], 325, 152, LAYER_TEXT)
                    A.TIME_1AMONGa = createActor(G.In_Text.Set[96], 315, 152, LAYER_TEXT)
                    A.TIME_1C = createActor(G.In_Text.Set[86 + TIME_1C], 305, 152, LAYER_TEXT)
                    A.TIME_1D = createActor(G.In_Text.Set[86 + TIME_1D], 290, 152, LAYER_TEXT)
                    A.TIME_1AMONGb = createActor(G.In_Text.Set[96], 280, 152, LAYER_TEXT)
                    A.TIME_1E = createActor(G.In_Text.Set[86 + TIME_1E], 270, 152, LAYER_TEXT)
                    A.TIME_1F = createActor(G.In_Text.Set[86 + TIME_1F], 255, 152, LAYER_TEXT)
                    num_separate(save1.Totalscore)
                    A.SCORE_1 = {}
                    for r2_542 = 1, 8 do
                        A.SCORE_1[r2_542] = createActor(G.In_Text.Set[86 + PLACE[r2_542]], 390 - 15 * r2_542, 175, LAYER_TEXT)
                    end
                    num_separate(save1.Tasseiritu)
                    A.CLEAR_1 = {}
                    for r2_543 = 1, 3 do
                        A.CLEAR_1[r2_543] = createActor(G.In_Text.Set[86 + PLACE[r2_543]], 525 - 15 * r2_543, 175, LAYER_TEXT)
                    end
                    A.CLEAR_1PA = createActor(G.In_Text.Set[97], 525, 175, LAYER_TEXT)
                    if PLACE[3] == 0 then
                        local r2_544 = MOVER_SETFACE
                        addMover(A.CLEAR_1[3], -1, 1, r2_544, G.In_Text.Set[79])
                        addMover(A.CLEAR_1[2], -1, 1, MOVER_SETPOSITION, 480, 175)
                        addMover(A.CLEAR_1[1], -1, 1, MOVER_SETPOSITION, 495, 175)
                        addMover(A.CLEAR_1PA, -1, 1, MOVER_SETPOSITION, 510, 175)
                        if PLACE[2] == 0 then
                            local r2_545 = MOVER_SETFACE
                            addMover(A.CLEAR_1[2], -1, 1, r2_545, G.In_Text.Set[79])
                            addMover(A.CLEAR_1[1], -1, 1, MOVER_SETPOSITION, 480, 175)
                            addMover(A.CLEAR_1PA, -1, 1, MOVER_SETPOSITION, 495, 175)
                        end
                    end
                end
            end
        end
        if ChoisDeep1 == 2 then
            if save2.Check == 1 then
                playSound(S.Lockon)
                A.Blackfilter = createActor(G.Ef_Black, 320, 240, LAYER_CHECKTEXT)
                addMover(A.Blackfilter, -1, 1, MOVER_SETALPHA, 100)
                addMover(A.Blackfilter, -1, 1, MOVER_SETZOOM, 64, 48)
                A.YESNOWindow = createActor(G.In_Window.Set[8], 320, 280, LAYER_CHECKTEXT)
                AfterChois = 5
            else
                playSound(S.Itemget)
                save.Check = 1
                save2 = serialize(save)
                saveFile("save/save2"..AP_SEED, save2)
                if isAlive(A.Nodata2) == true then
                    vanish(A.Nodata2)
                end
                loadsave2 = loadFile("save/save2"..AP_SEED)
                save2 = deserialize(loadsave2)
                if save2.Check == 1 and isAlive(A.file02) == false then
                    A.file02 = createActor(G.In_Text.Set[45], 170, 223, LAYER_TEXT)
                    A.text02 = createActor(G.In_Text.Set[85], 300, 280, LAYER_TEXT)
                    if save2.Clearstage <= 9 then
                        A.Cla02 = createActor(G.In_Text.Set[98], 450, 260, LAYER_TEXT)
                        addMover(A.Cla02, -1, 1, MOVER_SETZOOM, -1, 1)
                    else
                        local r2_546 = save2.Clearstage
                        if r2_546 >= 10 and save2.Cleargame == 0 then
                            A.Cla02 = createActor(G.In_Text.Set[99], 450, 260, LAYER_TEXT)
                            addMover(A.Cla02, -1, 1, MOVER_SETZOOM, -1, 1)
                        else
                            A.Cla02 = createActor(G.In_Text.Set[98], 430, 260, LAYER_TEXT)
                            A.Cla02B = createActor(G.In_Text.Set[99], 490, 260, LAYER_TEXT)
                            addMover(A.Cla02, -1, 1, MOVER_SETZOOM, -1, 1)
                            addMover(A.Cla02B, -1, 1, MOVER_SETZOOM, -1, 1)
                        end
                    end
                    local r2_547 = save2.Clearstage
                    STAGE_2A = r2_547 % 10
                    local r2_548 = save2.Clearstage
                    STAGE_2B = (r2_548 - STAGE_2A) / 10 % 10
                    A.STAGE_2A = createActor(G.In_Text.Set[86 + STAGE_2A], 270, 246, LAYER_TEXT)
                    A.STAGE_2B = createActor(G.In_Text.Set[86 + STAGE_2B], 255, 246, LAYER_TEXT)
                    if STAGE_2B == 0 then
                        local r2_549 = MOVER_SETFACE
                        addMover(A.STAGE_2B, -1, 1, r2_549, G.In_Text.Set[79])
                        addMover(A.STAGE_2A, -1, 1, MOVER_SETPOSITION, 255, 246)
                    end
                    local r2_550 = save2.Clearmission
                    MISSION_2A = r2_550 % 10
                    local r2_551 = save2.Clearmission
                    MISSION_2B = (r2_551 - MISSION_2A) / 10 % 10
                    local r2_552 = save2.Clearmission
                    MISSION_2C = (r2_552 - MISSION_2A - MISSION_2B * 10) / 100 % 10
                    A.MISSION_2A = createActor(G.In_Text.Set[86 + MISSION_2A], 285, 269, LAYER_TEXT)
                    A.MISSION_2B = createActor(G.In_Text.Set[86 + MISSION_2B], 270, 269, LAYER_TEXT)
                    A.MISSION_2C = createActor(G.In_Text.Set[86 + MISSION_2C], 255, 269, LAYER_TEXT)
                    if MISSION_2C == 0 then
                        local r2_553 = MOVER_SETFACE
                        addMover(A.MISSION_2C, -1, 1, r2_553, G.In_Text.Set[79])
                        addMover(A.MISSION_2B, -1, 1, MOVER_SETPOSITION, 255, 269)
                        addMover(A.MISSION_2A, -1, 1, MOVER_SETPOSITION, 270, 269)
                        if MISSION_2B == 0 then
                            local r2_554 = MOVER_SETFACE
                            addMover(A.MISSION_2B, -1, 1, r2_554, G.In_Text.Set[79])
                            addMover(A.MISSION_2A, -1, 1, MOVER_SETPOSITION, 255, 269)
                        end
                    end
                    local r2_555 = save2.TotalTime
                    TIME_2CON = r2_555 % 60
                    local r2_556 = save2.TotalTime
                    TIME_2A = (r2_556 - TIME_2CON) / 60 % 10
                    local r2_557 = save2.TotalTime
                    TIME_2B = (r2_557 - TIME_2CON - TIME_2A * 60) / 600 % 6
                    local r2_558 = save2.TotalTime
                    TIME_2C = (r2_558 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600) / 3600 % 10
                    local r2_559 = save2.TotalTime
                    TIME_2D = (r2_559 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600 - TIME_2C * 3600) / 36000 % 6
                    local r2_560 = save2.TotalTime
                    TIME_2E = (r2_560 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600 - TIME_2C * 3600 - TIME_2D * 36000) / 216000 % 10
                    local r2_561 = save2.TotalTime
                    TIME_2F = (r2_561 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600 - TIME_2C * 3600 - TIME_2D * 36000 - TIME_2E * 216000) / 2160000 % 10
                    A.TIME_2A = createActor(G.In_Text.Set[86 + TIME_2A], 340, 292, LAYER_TEXT)
                    A.TIME_2B = createActor(G.In_Text.Set[86 + TIME_2B], 325, 292, LAYER_TEXT)
                    A.TIME_2AMONGa = createActor(G.In_Text.Set[96], 315, 292, LAYER_TEXT)
                    A.TIME_2C = createActor(G.In_Text.Set[86 + TIME_2C], 305, 292, LAYER_TEXT)
                    A.TIME_2D = createActor(G.In_Text.Set[86 + TIME_2D], 290, 292, LAYER_TEXT)
                    A.TIME_2AMONGb = createActor(G.In_Text.Set[96], 280, 292, LAYER_TEXT)
                    A.TIME_2E = createActor(G.In_Text.Set[86 + TIME_2E], 270, 292, LAYER_TEXT)
                    A.TIME_2F = createActor(G.In_Text.Set[86 + TIME_2F], 255, 292, LAYER_TEXT)
                    num_separate(save2.Totalscore)
                    A.SCORE_2 = {}
                    for r2_562 = 1, 8 do
                        A.SCORE_2[r2_562] = createActor(G.In_Text.Set[86 + PLACE[r2_562]], 390 - 15 * r2_562, 315, LAYER_TEXT)
                    end
                    num_separate(save2.Tasseiritu)
                    A.CLEAR_2 = {}
                    for r2_563 = 1, 3 do
                        A.CLEAR_2[r2_563] = createActor(G.In_Text.Set[86 + PLACE[r2_563]], 525 - 15 * r2_563, 315, LAYER_TEXT)
                    end
                    A.CLEAR_2PA = createActor(G.In_Text.Set[97], 525, 315, LAYER_TEXT)
                    if PLACE[3] == 0 then
                        local r2_564 = MOVER_SETFACE
                        addMover(A.CLEAR_2[3], -1, 1, r2_564, G.In_Text.Set[79])
                        addMover(A.CLEAR_2[2], -1, 1, MOVER_SETPOSITION, 480, 315)
                        addMover(A.CLEAR_2[1], -1, 1, MOVER_SETPOSITION, 495, 315)
                        addMover(A.CLEAR_2PA, -1, 1, MOVER_SETPOSITION, 510, 315)
                        if PLACE[2] == 0 then
                            local r2_565 = MOVER_SETFACE
                            addMover(A.CLEAR_2[2], -1, 1, r2_565, G.In_Text.Set[79])
                            addMover(A.CLEAR_2[1], -1, 1, MOVER_SETPOSITION, 480, 315)
                            addMover(A.CLEAR_2PA, -1, 1, MOVER_SETPOSITION, 495, 315)
                        end
                    end
                end
            end
        end
        if ChoisDeep1 == 3 then
            if save3.Check == 1 then
                playSound(S.Lockon)
                A.Blackfilter = createActor(G.Ef_Black, 320, 240, LAYER_CHECKTEXT)
                addMover(A.Blackfilter, -1, 1, MOVER_SETALPHA, 100)
                addMover(A.Blackfilter, -1, 1, MOVER_SETZOOM, 64, 48)
                A.YESNOWindow = createActor(G.In_Window.Set[8], 320, 420, LAYER_CHECKTEXT)
                AfterChois = 5
            else
                playSound(S.Itemget)
                save.Check = 1
                save3 = serialize(save)
                saveFile("save/save3"..AP_SEED, save3)
                if isAlive(A.Nodata3) == true then
                    vanish(A.Nodata3)
                end
                loadsave3 = loadFile("save/save3"..AP_SEED)
                save3 = deserialize(loadsave3)
                if save3.Check == 1 and isAlive(A.file03) == false then
                    A.file03 = createActor(G.In_Text.Set[46], 170, 363, LAYER_TEXT)
                    A.text03 = createActor(G.In_Text.Set[85], 300, 420, LAYER_TEXT)
                    if save3.Clearstage <= 9 then
                        A.Cla03 = createActor(G.In_Text.Set[98], 450, 400, LAYER_TEXT)
                        addMover(A.Cla03, -1, 1, MOVER_SETZOOM, -1, 1)
                    else
                        local r2_566 = save3.Clearstage
                        if r2_566 >= 10 and save3.Cleargame == 0 then
                            A.Cla03 = createActor(G.In_Text.Set[99], 450, 400, LAYER_TEXT)
                            addMover(A.Cla03, -1, 1, MOVER_SETZOOM, -1, 1)
                        else
                            A.Cla03 = createActor(G.In_Text.Set[98], 430, 400, LAYER_TEXT)
                            A.Cla03B = createActor(G.In_Text.Set[99], 490, 400, LAYER_TEXT)
                            addMover(A.Cla03, -1, 1, MOVER_SETZOOM, -1, 1)
                            addMover(A.Cla03B, -1, 1, MOVER_SETZOOM, -1, 1)
                        end
                    end
                    local r2_567 = save3.Clearstage
                    STAGE_3A = r2_567 % 10
                    local r2_568 = save3.Clearstage
                    STAGE_3B = (r2_568 - STAGE_3A) / 10 % 10
                    A.STAGE_3A = createActor(G.In_Text.Set[86 + STAGE_3A], 270, 386, LAYER_TEXT)
                    A.STAGE_3B = createActor(G.In_Text.Set[86 + STAGE_3B], 255, 386, LAYER_TEXT)
                    if STAGE_3B == 0 then
                        local r2_569 = MOVER_SETFACE
                        addMover(A.STAGE_3B, -1, 1, r2_569, G.In_Text.Set[79])
                        addMover(A.STAGE_3A, -1, 1, MOVER_SETPOSITION, 255, 386)
                    end
                    local r2_570 = save3.Clearmission
                    MISSION_3A = r2_570 % 10
                    local r2_571 = save3.Clearmission
                    MISSION_3B = (r2_571 - MISSION_3A) / 10 % 10
                    local r2_572 = save3.Clearmission
                    MISSION_3C = (r2_572 - MISSION_3A - MISSION_3B * 10) / 100 % 10
                    A.MISSION_3A = createActor(G.In_Text.Set[86 + MISSION_3A], 285, 409, LAYER_TEXT)
                    A.MISSION_3B = createActor(G.In_Text.Set[86 + MISSION_3B], 270, 409, LAYER_TEXT)
                    A.MISSION_3C = createActor(G.In_Text.Set[86 + MISSION_3C], 255, 409, LAYER_TEXT)
                    if MISSION_3C == 0 then
                        local r2_573 = MOVER_SETFACE
                        addMover(A.MISSION_3C, -1, 1, r2_573, G.In_Text.Set[79])
                        addMover(A.MISSION_3B, -1, 1, MOVER_SETPOSITION, 255, 409)
                        addMover(A.MISSION_3A, -1, 1, MOVER_SETPOSITION, 270, 409)
                        if MISSION_3B == 0 then
                            local r2_574 = MOVER_SETFACE
                            addMover(A.MISSION_3B, -1, 1, r2_574, G.In_Text.Set[79])
                            addMover(A.MISSION_3A, -1, 1, MOVER_SETPOSITION, 255, 409)
                        end
                    end
                    local r2_575 = save3.TotalTime
                    TIME_3CON = r2_575 % 60
                    local r2_576 = save3.TotalTime
                    TIME_3A = (r2_576 - TIME_3CON) / 60 % 10
                    local r2_577 = save3.TotalTime
                    TIME_3B = (r2_577 - TIME_3CON - TIME_3A * 60) / 600 % 6
                    local r2_578 = save3.TotalTime
                    TIME_3C = (r2_578 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600) / 3600 % 10
                    local r2_579 = save3.TotalTime
                    TIME_3D = (r2_579 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600 - TIME_3C * 3600) / 36000 % 6
                    local r2_580 = save3.TotalTime
                    TIME_3E = (r2_580 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600 - TIME_3C * 3600 - TIME_3D * 36000) / 216000 % 10
                    local r2_581 = save3.TotalTime
                    TIME_3F = (r2_581 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600 - TIME_3C * 3600 - TIME_3D * 36000 - TIME_3E * 216000) / 2160000 % 10
                    A.TIME_3A = createActor(G.In_Text.Set[86 + TIME_3A], 340, 432, LAYER_TEXT)
                    A.TIME_3B = createActor(G.In_Text.Set[86 + TIME_3B], 325, 432, LAYER_TEXT)
                    A.TIME_3AMONGa = createActor(G.In_Text.Set[96], 315, 432, LAYER_TEXT)
                    A.TIME_3C = createActor(G.In_Text.Set[86 + TIME_3C], 305, 432, LAYER_TEXT)
                    A.TIME_3D = createActor(G.In_Text.Set[86 + TIME_3D], 290, 432, LAYER_TEXT)
                    A.TIME_3AMONGb = createActor(G.In_Text.Set[96], 280, 432, LAYER_TEXT)
                    A.TIME_3E = createActor(G.In_Text.Set[86 + TIME_3E], 270, 432, LAYER_TEXT)
                    A.TIME_3F = createActor(G.In_Text.Set[86 + TIME_3F], 255, 432, LAYER_TEXT)
                    A.SCORE_3 = {}
                    for r2_582 = 1, 8 do
                        A.SCORE_3[r2_582] = createActor(G.In_Text.Set[86 + PLACE[r2_582]], 390 - 15 * r2_582, 455, LAYER_TEXT)
                    end
                    num_separate(save3.Tasseiritu)
                    A.CLEAR_3 = {}
                    for r2_583 = 1, 3 do
                        A.CLEAR_3[r2_583] = createActor(G.In_Text.Set[86 + PLACE[r2_583]], 525 - 15 * r2_583, 455, LAYER_TEXT)
                    end
                    A.CLEAR_3PA = createActor(G.In_Text.Set[97], 525, 455, LAYER_TEXT)
                    if PLACE[3] == 0 then
                        local r2_584 = MOVER_SETFACE
                        addMover(A.CLEAR_3[3], -1, 1, r2_584, G.In_Text.Set[79])
                        addMover(A.CLEAR_3[2], -1, 1, MOVER_SETPOSITION, 480, 455)
                        addMover(A.CLEAR_3[1], -1, 1, MOVER_SETPOSITION, 495, 455)
                        addMover(A.CLEAR_3PA, -1, 1, MOVER_SETPOSITION, 510, 455)
                        if PLACE[2] == 0 then
                            local r2_585 = MOVER_SETFACE
                            addMover(A.CLEAR_3[2], -1, 1, r2_585, G.In_Text.Set[79])
                            addMover(A.CLEAR_3[1], -1, 1, MOVER_SETPOSITION, 480, 455)
                            addMover(A.CLEAR_3PA, -1, 1, MOVER_SETPOSITION, 495, 455)
                        end
                    end
                end
            end
        end
    end
    if TitleChois == 3 and AfterChois == 5 then
        if BUTTON_RIGHTtime == 1 or BUTTON_LEFTtime == 1 then
            playSound(S.Titleselect)
            if YESNO == 0 then
                YESNO = 1
                local r2_586 = MOVER_SETFACE
                addMover(A.YESNOWindow, -1, 1, r2_586, G.In_Window.Set[9])
            else
                YESNO = 0
                local r2_587 = MOVER_SETFACE
                addMover(A.YESNOWindow, -1, 1, r2_587, G.In_Window.Set[8])
            end
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 0 then
            playSound(S.Lifeget)
            if ChoisDeep1 == 1 then
                playSound(S.Lifeget)
                save.Check = 1
                save1 = serialize(save)
                saveFile("save/save1"..AP_SEED, save1)
                if isAlive(A.Nodata1) == true then
                    vanish(A.Nodata1)
                end
                loadsave1 = loadFile("save/save1"..AP_SEED)
                save1 = deserialize(loadsave1)
                if save1.Check == 1 then
                    if isAlive(A.file01) == false then
                        A.file01 = createActor(G.In_Text.Set[44], 170, 83, LAYER_TEXT)
                    end
                    if isAlive(A.Cla01) == true then
                        vanish(A.Cla01)
                    end
                    if isAlive(A.Cla01B) == true then
                        vanish(A.Cla01B)
                    end
                    if save1.Clearstage <= 9 then
                        A.Cla01 = createActor(G.In_Text.Set[98], 450, 120, LAYER_TEXT)
                        addMover(A.Cla01, -1, 1, MOVER_SETZOOM, -1, 1)
                    else
                        local r2_588 = save1.Clearstage
                        if r2_588 >= 10 and save1.Cleargame == 0 then
                            A.Cla01 = createActor(G.In_Text.Set[99], 450, 120, LAYER_TEXT)
                            addMover(A.Cla01, -1, 1, MOVER_SETZOOM, -1, 1)
                        else
                            A.Cla01 = createActor(G.In_Text.Set[98], 430, 120, LAYER_TEXT)
                            A.Cla01B = createActor(G.In_Text.Set[99], 490, 120, LAYER_TEXT)
                            addMover(A.Cla01, -1, 1, MOVER_SETZOOM, -1, 1)
                            addMover(A.Cla01B, -1, 1, MOVER_SETZOOM, -1, 1)
                        end
                    end
                    local r2_589 = save1.Clearstage
                    STAGE_1A = r2_589 % 10
                    local r2_590 = save1.Clearstage
                    STAGE_1B = (r2_590 - STAGE_1A) / 10 % 10
                    local r2_591 = MOVER_SETFACE
                    addMover(A.STAGE_1A, -1, 1, r2_591, G.In_Text.Set[86 + STAGE_1A])
                    local r2_592 = MOVER_SETFACE
                    addMover(A.STAGE_1B, -1, 1, r2_592, G.In_Text.Set[86 + STAGE_1B])
                    if STAGE_1B == 0 then
                        local r2_593 = MOVER_SETFACE
                        addMover(A.STAGE_1B, -1, 1, r2_593, G.In_Text.Set[79])
                        addMover(A.STAGE_1A, -1, 1, MOVER_SETPOSITION, 255, 106)
                    else
                        addMover(A.STAGE_1B, -1, 1, MOVER_SETPOSITION, 255, 106)
                        addMover(A.STAGE_1A, -1, 1, MOVER_SETPOSITION, 270, 106)
                    end
                    local r2_594 = save1.Clearmission
                    MISSION_1A = r2_594 % 10
                    local r2_595 = save1.Clearmission
                    MISSION_1B = (r2_595 - MISSION_1A) / 10 % 10
                    local r2_596 = save1.Clearmission
                    MISSION_1C = (r2_596 - MISSION_1A - MISSION_1B * 10) / 100 % 10
                    local r2_597 = MOVER_SETFACE
                    addMover(A.MISSION_1A, -1, 1, r2_597, G.In_Text.Set[86 + MISSION_1A])
                    local r2_598 = MOVER_SETFACE
                    addMover(A.MISSION_1B, -1, 1, r2_598, G.In_Text.Set[86 + MISSION_1B])
                    local r2_599 = MOVER_SETFACE
                    addMover(A.MISSION_1C, -1, 1, r2_599, G.In_Text.Set[86 + MISSION_1C])
                    if MISSION_1C == 0 then
                        local r2_600 = MOVER_SETFACE
                        addMover(A.MISSION_1C, -1, 1, r2_600, G.In_Text.Set[79])
                        addMover(A.MISSION_1B, -1, 1, MOVER_SETPOSITION, 255, 129)
                        addMover(A.MISSION_1A, -1, 1, MOVER_SETPOSITION, 270, 129)
                        if MISSION_1B == 0 then
                            local r2_601 = MOVER_SETFACE
                            addMover(A.MISSION_1B, -1, 1, r2_601, G.In_Text.Set[79])
                            addMover(A.MISSION_1A, -1, 1, MOVER_SETPOSITION, 255, 129)
                        end
                    else
                        addMover(A.MISSION_1C, -1, 1, MOVER_SETPOSITION, 255, 129)
                        addMover(A.MISSION_1B, -1, 1, MOVER_SETPOSITION, 270, 129)
                        addMover(A.MISSION_1A, -1, 1, MOVER_SETPOSITION, 285, 129)
                    end
                    local r2_602 = save1.TotalTime
                    TIME_1CON = r2_602 % 60
                    local r2_603 = save1.TotalTime
                    TIME_1A = (r2_603 - TIME_1CON) / 60 % 10
                    local r2_604 = save1.TotalTime
                    TIME_1B = (r2_604 - TIME_1CON - TIME_1A * 60) / 600 % 6
                    local r2_605 = save1.TotalTime
                    TIME_1C = (r2_605 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600) / 3600 % 10
                    local r2_606 = save1.TotalTime
                    TIME_1D = (r2_606 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600 - TIME_1C * 3600) / 36000 % 6
                    local r2_607 = save1.TotalTime
                    TIME_1E = (r2_607 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600 - TIME_1C * 3600 - TIME_1D * 36000) / 216000 % 10
                    local r2_608 = save1.TotalTime
                    TIME_1F = (r2_608 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600 - TIME_1C * 3600 - TIME_1D * 36000 - TIME_1E * 216000) / 2160000 % 10
                    local r2_609 = MOVER_SETFACE
                    addMover(A.TIME_1A, -1, 1, r2_609, G.In_Text.Set[86 + TIME_1A])
                    local r2_610 = MOVER_SETFACE
                    addMover(A.TIME_1B, -1, 1, r2_610, G.In_Text.Set[86 + TIME_1B])
                    local r2_611 = MOVER_SETFACE
                    addMover(A.TIME_1C, -1, 1, r2_611, G.In_Text.Set[86 + TIME_1C])
                    local r2_612 = MOVER_SETFACE
                    addMover(A.TIME_1D, -1, 1, r2_612, G.In_Text.Set[86 + TIME_1D])
                    local r2_613 = MOVER_SETFACE
                    addMover(A.TIME_1E, -1, 1, r2_613, G.In_Text.Set[86 + TIME_1E])
                    local r2_614 = MOVER_SETFACE
                    addMover(A.TIME_1F, -1, 1, r2_614, G.In_Text.Set[86 + TIME_1F])
                    num_separate(save1.Totalscore)
                    for r2_615 = 1, 8 do
                        local r2_616 = MOVER_SETFACE
                        addMover(A.SCORE_1[r2_615], -1, 1, r2_616, G.In_Text.Set[86 + PLACE[r2_615]])
                    end
                    num_separate(save1.Tasseiritu)
                    for r2_617 = 1, 3 do
                        local r2_618 = MOVER_SETFACE
                        addMover(A.CLEAR_1[r2_617], -1, 1, r2_618, G.In_Text.Set[86 + PLACE[r2_617]])
                    end
                    if PLACE[3] == 0 then
                        local r2_619 = MOVER_SETFACE
                        addMover(A.CLEAR_1[3], -1, 1, r2_619, G.In_Text.Set[79])
                        addMover(A.CLEAR_1[2], -1, 1, MOVER_SETPOSITION, 480, 175)
                        addMover(A.CLEAR_1[1], -1, 1, MOVER_SETPOSITION, 495, 175)
                        addMover(A.CLEAR_1PA, -1, 1, MOVER_SETPOSITION, 510, 175)
                        if PLACE[2] == 0 then
                            local r2_620 = MOVER_SETFACE
                            addMover(A.CLEAR_1[2], -1, 1, r2_620, G.In_Text.Set[79])
                            addMover(A.CLEAR_1[1], -1, 1, MOVER_SETPOSITION, 480, 175)
                            addMover(A.CLEAR_1PA, -1, 1, MOVER_SETPOSITION, 495, 175)
                        end
                    else
                        addMover(A.CLEAR_1[3], -1, 1, MOVER_SETPOSITION, 480, 175)
                        addMover(A.CLEAR_1[2], -1, 1, MOVER_SETPOSITION, 495, 175)
                        addMover(A.CLEAR_1[1], -1, 1, MOVER_SETPOSITION, 510, 175)
                        addMover(A.CLEAR_1PA, -1, 1, MOVER_SETPOSITION, 525, 175)
                    end
                end
            end
            if ChoisDeep1 == 2 then
                playSound(S.Lifeget)
                save.Check = 1
                save2 = serialize(save)
                saveFile("save/save2"..AP_SEED, save2)
                if isAlive(A.Nodata2) == true then
                    vanish(A.Nodata2)
                end
                loadsave2 = loadFile("save/save2"..AP_SEED)
                save2 = deserialize(loadsave2)
                if save2.Check == 1 then
                    if isAlive(A.file02) == false then
                        A.file02 = createActor(G.In_Text.Set[45], 170, 223, LAYER_TEXT)
                    end
                    if isAlive(A.Cla02) == true then
                        vanish(A.Cla02)
                    end
                    if isAlive(A.Cla02B) == true then
                        vanish(A.Cla02B)
                    end
                    if save2.Clearstage <= 9 then
                        A.Cla02 = createActor(G.In_Text.Set[98], 450, 260, LAYER_TEXT)
                        addMover(A.Cla02, -1, 1, MOVER_SETZOOM, -1, 1)
                    else
                        local r2_621 = save2.Clearstage
                        if r2_621 >= 10 and save2.Cleargame == 0 then
                            A.Cla02 = createActor(G.In_Text.Set[99], 450, 260, LAYER_TEXT)
                            addMover(A.Cla02, -1, 1, MOVER_SETZOOM, -1, 1)
                        else
                            A.Cla02 = createActor(G.In_Text.Set[98], 430, 260, LAYER_TEXT)
                            A.Cla02B = createActor(G.In_Text.Set[99], 490, 260, LAYER_TEXT)
                            addMover(A.Cla02, -1, 1, MOVER_SETZOOM, -1, 1)
                            addMover(A.Cla02B, -1, 1, MOVER_SETZOOM, -1, 1)
                        end
                    end
                    local r2_622 = save2.Clearstage
                    STAGE_2A = r2_622 % 10
                    local r2_623 = save2.Clearstage
                    STAGE_2B = (r2_623 - STAGE_2A) / 10 % 10
                    local r2_624 = MOVER_SETFACE
                    addMover(A.STAGE_2A, -1, 1, r2_624, G.In_Text.Set[86 + STAGE_2A])
                    local r2_625 = MOVER_SETFACE
                    addMover(A.STAGE_2B, -1, 1, r2_625, G.In_Text.Set[86 + STAGE_2B])
                    if STAGE_2B == 0 then
                        local r2_626 = MOVER_SETFACE
                        addMover(A.STAGE_2B, -1, 1, r2_626, G.In_Text.Set[79])
                        addMover(A.STAGE_2A, -1, 1, MOVER_SETPOSITION, 255, 246)
                    else
                        addMover(A.STAGE_2B, -1, 1, MOVER_SETPOSITION, 255, 246)
                        addMover(A.STAGE_2A, -1, 1, MOVER_SETPOSITION, 270, 246)
                    end
                    local r2_627 = save2.Clearmission
                    MISSION_2A = r2_627 % 10
                    local r2_628 = save2.Clearmission
                    MISSION_2B = (r2_628 - MISSION_2A) / 10 % 10
                    local r2_629 = save2.Clearmission
                    MISSION_2C = (r2_629 - MISSION_2A - MISSION_2B * 10) / 100 % 10
                    local r2_630 = MOVER_SETFACE
                    addMover(A.MISSION_2A, -1, 1, r2_630, G.In_Text.Set[86 + MISSION_2A])
                    local r2_631 = MOVER_SETFACE
                    addMover(A.MISSION_2B, -1, 1, r2_631, G.In_Text.Set[86 + MISSION_2B])
                    local r2_632 = MOVER_SETFACE
                    addMover(A.MISSION_2C, -1, 1, r2_632, G.In_Text.Set[86 + MISSION_2C])
                    if MISSION_2C == 0 then
                        local r2_633 = MOVER_SETFACE
                        addMover(A.MISSION_2C, -1, 1, r2_633, G.In_Text.Set[79])
                        addMover(A.MISSION_2B, -1, 1, MOVER_SETPOSITION, 255, 269)
                        addMover(A.MISSION_2A, -1, 1, MOVER_SETPOSITION, 270, 269)
                        if MISSION_2B == 0 then
                            local r2_634 = MOVER_SETFACE
                            addMover(A.MISSION_2B, -1, 1, r2_634, G.In_Text.Set[79])
                            addMover(A.MISSION_2A, -1, 1, MOVER_SETPOSITION, 255, 269)
                        end
                    else
                        addMover(A.MISSION_2C, -1, 1, MOVER_SETPOSITION, 255, 269)
                        addMover(A.MISSION_2B, -1, 1, MOVER_SETPOSITION, 270, 269)
                        addMover(A.MISSION_2A, -1, 1, MOVER_SETPOSITION, 285, 269)
                    end
                    local r2_635 = save2.TotalTime
                    TIME_2CON = r2_635 % 60
                    local r2_636 = save2.TotalTime
                    TIME_2A = (r2_636 - TIME_2CON) / 60 % 10
                    local r2_637 = save2.TotalTime
                    TIME_2B = (r2_637 - TIME_2CON - TIME_2A * 60) / 600 % 6
                    local r2_638 = save2.TotalTime
                    TIME_2C = (r2_638 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600) / 3600 % 10
                    local r2_639 = save2.TotalTime
                    TIME_2D = (r2_639 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600 - TIME_2C * 3600) / 36000 % 6
                    local r2_640 = save2.TotalTime
                    TIME_2E = (r2_640 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600 - TIME_2C * 3600 - TIME_2D * 36000) / 216000 % 10
                    local r2_641 = save2.TotalTime
                    TIME_2F = (r2_641 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600 - TIME_2C * 3600 - TIME_2D * 36000 - TIME_2E * 216000) / 2160000 % 10
                    local r2_642 = MOVER_SETFACE
                    addMover(A.TIME_2A, -1, 1, r2_642, G.In_Text.Set[86 + TIME_2A])
                    local r2_643 = MOVER_SETFACE
                    addMover(A.TIME_2B, -1, 1, r2_643, G.In_Text.Set[86 + TIME_2B])
                    local r2_644 = MOVER_SETFACE
                    addMover(A.TIME_2C, -1, 1, r2_644, G.In_Text.Set[86 + TIME_2C])
                    local r2_645 = MOVER_SETFACE
                    addMover(A.TIME_2D, -1, 1, r2_645, G.In_Text.Set[86 + TIME_2D])
                    local r2_646 = MOVER_SETFACE
                    addMover(A.TIME_2E, -1, 1, r2_646, G.In_Text.Set[86 + TIME_2E])
                    local r2_647 = MOVER_SETFACE
                    addMover(A.TIME_2F, -1, 1, r2_647, G.In_Text.Set[86 + TIME_2F])
                    num_separate(save2.Totalscore)
                    for r2_648 = 1, 8 do
                        local r2_649 = MOVER_SETFACE
                        addMover(A.SCORE_2[r2_648], -1, 1, r2_649, G.In_Text.Set[86 + PLACE[r2_648]])
                    end
                    num_separate(save2.Tasseiritu)
                    for r2_650 = 1, 3 do
                        local r2_651 = MOVER_SETFACE
                        addMover(A.CLEAR_2[r2_650], -1, 1, r2_651, G.In_Text.Set[86 + PLACE[r2_650]])
                    end
                    if PLACE[3] == 0 then
                        local r2_652 = MOVER_SETFACE
                        addMover(A.CLEAR_2[3], -1, 1, r2_652, G.In_Text.Set[79])
                        addMover(A.CLEAR_2[2], -1, 1, MOVER_SETPOSITION, 480, 315)
                        addMover(A.CLEAR_2[1], -1, 1, MOVER_SETPOSITION, 495, 315)
                        addMover(A.CLEAR_2PA, -1, 1, MOVER_SETPOSITION, 510, 315)
                        if PLACE[2] == 0 then
                            local r2_653 = MOVER_SETFACE
                            addMover(A.CLEAR_2[2], -1, 1, r2_653, G.In_Text.Set[79])
                            addMover(A.CLEAR_2[1], -1, 1, MOVER_SETPOSITION, 480, 315)
                            addMover(A.CLEAR_2PA, -1, 1, MOVER_SETPOSITION, 495, 315)
                        end
                    else
                        addMover(A.CLEAR_2[3], -1, 1, MOVER_SETPOSITION, 480, 315)
                        addMover(A.CLEAR_2[2], -1, 1, MOVER_SETPOSITION, 495, 315)
                        addMover(A.CLEAR_2[1], -1, 1, MOVER_SETPOSITION, 510, 315)
                        addMover(A.CLEAR_2PA, -1, 1, MOVER_SETPOSITION, 525, 315)
                    end
                end
            end
            if ChoisDeep1 == 3 then
                save.Check = 1
                save3 = serialize(save)
                saveFile("save/save3"..AP_SEED, save3)
                if isAlive(A.Nodata3) == true then
                    vanish(A.Nodata3)
                end
                loadsave3 = loadFile("save/save3"..AP_SEED)
                save3 = deserialize(loadsave3)
                if save3.Check == 1 then
                    if isAlive(A.file03) == false then
                        A.file03 = createActor(G.In_Text.Set[46], 170, 363, LAYER_TEXT)
                    end
                    if isAlive(A.Cla03) == true then
                        vanish(A.Cla03)
                    end
                    if isAlive(A.Cla03B) == true then
                        vanish(A.Cla03B)
                    end
                    if save3.Clearstage <= 9 then
                        A.Cla03 = createActor(G.In_Text.Set[98], 450, 400, LAYER_TEXT)
                        addMover(A.Cla03, -1, 1, MOVER_SETZOOM, -1, 1)
                    else
                        local r2_654 = save3.Clearstage
                        if r2_654 >= 10 and save3.Cleargame == 0 then
                            A.Cla03 = createActor(G.In_Text.Set[99], 450, 400, LAYER_TEXT)
                            addMover(A.Cla03, -1, 1, MOVER_SETZOOM, -1, 1)
                        else
                            A.Cla03 = createActor(G.In_Text.Set[98], 430, 400, LAYER_TEXT)
                            A.Cla03B = createActor(G.In_Text.Set[99], 490, 400, LAYER_TEXT)
                            addMover(A.Cla03, -1, 1, MOVER_SETZOOM, -1, 1)
                            addMover(A.Cla03B, -1, 1, MOVER_SETZOOM, -1, 1)
                        end
                    end
                    local r2_655 = save3.Clearstage
                    STAGE_3A = r2_655 % 10
                    local r2_656 = save3.Clearstage
                    STAGE_3B = (r2_656 - STAGE_3A) / 10 % 10
                    local r2_657 = MOVER_SETFACE
                    addMover(A.STAGE_3A, -1, 1, r2_657, G.In_Text.Set[86 + STAGE_3A])
                    local r2_658 = MOVER_SETFACE
                    addMover(A.STAGE_3B, -1, 1, r2_658, G.In_Text.Set[86 + STAGE_3B])
                    if STAGE_3B == 0 then
                        local r2_659 = MOVER_SETFACE
                        addMover(A.STAGE_3B, -1, 1, r2_659, G.In_Text.Set[79])
                        addMover(A.STAGE_3A, -1, 1, MOVER_SETPOSITION, 255, 386)
                    else
                        addMover(A.STAGE_3B, -1, 1, MOVER_SETPOSITION, 255, 386)
                        addMover(A.STAGE_3A, -1, 1, MOVER_SETPOSITION, 270, 386)
                    end
                    local r2_660 = save3.Clearmission
                    MISSION_3A = r2_660 % 10
                    local r2_661 = save3.Clearmission
                    MISSION_3B = (r2_661 - MISSION_3A) / 10 % 10
                    local r2_662 = save3.Clearmission
                    MISSION_3C = (r2_662 - MISSION_3A - MISSION_3B * 10) / 100 % 10
                    local r2_663 = MOVER_SETFACE
                    addMover(A.MISSION_3A, -1, 1, r2_663, G.In_Text.Set[86 + MISSION_3A])
                    local r2_664 = MOVER_SETFACE
                    addMover(A.MISSION_3B, -1, 1, r2_664, G.In_Text.Set[86 + MISSION_3B])
                    local r2_665 = MOVER_SETFACE
                    addMover(A.MISSION_3C, -1, 1, r2_665, G.In_Text.Set[86 + MISSION_3C])
                    if MISSION_3C == 0 then
                        local r2_666 = MOVER_SETFACE
                        addMover(A.MISSION_3C, -1, 1, r2_666, G.In_Text.Set[79])
                        addMover(A.MISSION_3B, -1, 1, MOVER_SETPOSITION, 255, 409)
                        addMover(A.MISSION_3A, -1, 1, MOVER_SETPOSITION, 270, 409)
                        if MISSION_3B == 0 then
                            local r2_667 = MOVER_SETFACE
                            addMover(A.MISSION_3B, -1, 1, r2_667, G.In_Text.Set[79])
                            addMover(A.MISSION_3A, -1, 1, MOVER_SETPOSITION, 255, 409)
                        end
                    else
                        addMover(A.MISSION_3C, -1, 1, MOVER_SETPOSITION, 255, 409)
                        addMover(A.MISSION_3B, -1, 1, MOVER_SETPOSITION, 270, 409)
                        addMover(A.MISSION_3A, -1, 1, MOVER_SETPOSITION, 285, 409)
                    end
                    local r2_668 = save3.TotalTime
                    TIME_3CON = r2_668 % 60
                    local r2_669 = save3.TotalTime
                    TIME_3A = (r2_669 - TIME_3CON) / 60 % 10
                    local r2_670 = save3.TotalTime
                    TIME_3B = (r2_670 - TIME_3CON - TIME_3A * 60) / 600 % 6
                    local r2_671 = save3.TotalTime
                    TIME_3C = (r2_671 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600) / 3600 % 10
                    local r2_672 = save3.TotalTime
                    TIME_3D = (r2_672 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600 - TIME_3C * 3600) / 36000 % 6
                    local r2_673 = save3.TotalTime
                    TIME_3E = (r2_673 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600 - TIME_3C * 3600 - TIME_3D * 36000) / 216000 % 10
                    local r2_674 = save3.TotalTime
                    TIME_3F = (r2_674 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600 - TIME_3C * 3600 - TIME_3D * 36000 - TIME_3E * 216000) / 2160000 % 10
                    local r2_675 = MOVER_SETFACE
                    addMover(A.TIME_3A, -1, 1, r2_675, G.In_Text.Set[86 + TIME_3A])
                    local r2_676 = MOVER_SETFACE
                    addMover(A.TIME_3B, -1, 1, r2_676, G.In_Text.Set[86 + TIME_3B])
                    local r2_677 = MOVER_SETFACE
                    addMover(A.TIME_3C, -1, 1, r2_677, G.In_Text.Set[86 + TIME_3C])
                    local r2_678 = MOVER_SETFACE
                    addMover(A.TIME_3D, -1, 1, r2_678, G.In_Text.Set[86 + TIME_3D])
                    local r2_679 = MOVER_SETFACE
                    addMover(A.TIME_3E, -1, 1, r2_679, G.In_Text.Set[86 + TIME_3E])
                    local r2_680 = MOVER_SETFACE
                    addMover(A.TIME_3F, -1, 1, r2_680, G.In_Text.Set[86 + TIME_3F])
                    num_separate(save3.Totalscore)
                    for r2_681 = 1, 8 do
                        local r2_682 = MOVER_SETFACE
                        addMover(A.SCORE_3[r2_681], -1, 1, r2_682, G.In_Text.Set[86 + PLACE[r2_681]])
                    end
                    num_separate(save3.Tasseiritu)
                    for r2_683 = 1, 3 do
                        local r2_684 = MOVER_SETFACE
                        addMover(A.CLEAR_3[r2_683], -1, 1, r2_684, G.In_Text.Set[86 + PLACE[r2_683]])
                    end
                    if PLACE[3] == 0 then
                        local r2_685 = MOVER_SETFACE
                        addMover(A.CLEAR_3[3], -1, 1, r2_685, G.In_Text.Set[79])
                        addMover(A.CLEAR_3[2], -1, 1, MOVER_SETPOSITION, 480, 455)
                        addMover(A.CLEAR_3[1], -1, 1, MOVER_SETPOSITION, 495, 455)
                        addMover(A.CLEAR_3PA, -1, 1, MOVER_SETPOSITION, 510, 455)
                        if PLACE[2] == 0 then
                            local r2_686 = MOVER_SETFACE
                            addMover(A.CLEAR_3[2], -1, 1, r2_686, G.In_Text.Set[79])
                            addMover(A.CLEAR_3[1], -1, 1, MOVER_SETPOSITION, 480, 455)
                            addMover(A.CLEAR_3PA, -1, 1, MOVER_SETPOSITION, 495, 455)
                        end
                    else
                        addMover(A.CLEAR_3[3], -1, 1, MOVER_SETPOSITION, 480, 455)
                        addMover(A.CLEAR_3[2], -1, 1, MOVER_SETPOSITION, 495, 455)
                        addMover(A.CLEAR_3[1], -1, 1, MOVER_SETPOSITION, 510, 455)
                        addMover(A.CLEAR_3PA, -1, 1, MOVER_SETPOSITION, 525, 455)
                    end
                end
            end
            savesys.RecSaveDataNo = ChoisDeep1
            local r2_687 = serialize(savesys)
            saveFile("save/savesys", r2_687)
            vanish(A.YESNOWindow)
            vanish(A.Blackfilter)
            YESNO = 0
            AfterChois = 4
        end
        if BUTTON_TRIGBtime == 1 then
            vanish(A.YESNOWindow)
            vanish(A.Blackfilter)
            playSound(S.Cansel)
            YESNO = 0
            AfterChois = 4
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 1 then
            BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
            vanish(A.YESNOWindow)
            vanish(A.Blackfilter)
            playSound(S.Cansel)
            YESNO = 0
            AfterChois = 4
        end
    end
    if TitleChois == 3 and AfterChois == 6 and ChoisTime < 25 then
        ChoisTime = ChoisTime + 1
        y = getY(A.Bar_Blue_M)
        Lx = getX(A.Bar_3Left)
        Ly = getY(A.Bar_3Left)
        Cx = getX(A.Bar_3Center)
        Cy = getY(A.Bar_3Center)
        Rx = getX(A.Bar_3Right)
        Ry = getY(A.Bar_3Right)
        Sx = getX(A.Save)
        Sy = getY(A.Save)
        Mx = getX(A.Save_Memo)
        My = getY(A.Save_Memo)
        addMover(A.Bar_Blue_M, -1, 1, MOVER_SETPOSITION, 320, y + 7.6)
        addMover(A.Bar_3Left, -1, 1, MOVER_SETPOSITION, Lx, Ly + 7.6)
        addMover(A.Bar_3Center, -1, 1, MOVER_SETPOSITION, Cx, Cy + 7.6)
        addMover(A.Bar_3Right, -1, 1, MOVER_SETPOSITION, Rx, Ry + 7.6)
        addMover(A.Save, -1, 1, MOVER_SETPOSITION, Sx, Sy + 7.6)
        addMover(A.Save_Memo, -1, 1, MOVER_SETPOSITION, Mx, My + 7.6)
        addMover(A.Bar_1Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_1Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_1Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Stageselect, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_2Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_2Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_2Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Setting, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_4Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_4Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_4Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Load, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_5Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_5Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_5Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Replay, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_6Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_6Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_6Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Title, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.SaveWindow1, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.SaveWindow2, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.SaveWindow3, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.Bar_Blue_L, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.BackSave, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.Bg_Intermission, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
    end
    if TitleChois == 3 and AfterChois == 6 and ChoisTime >= 25 then
        vanish(A.SaveWindow1)
        vanish(A.SaveWindow2)
        vanish(A.SaveWindow3)
        vanish(A.Bar_Blue_L)
        vanish(A.BackSave)
        ChoisDeep1 = 1
        AfterChois = 0
        MoveBlueDeep1 = 0
        ChoisTime = 0
        timer = 0
    end
    if TitleChois == 4 and AfterChois == 2 then
        ChoisDeep1 = savesys.RecSaveDataNo
        loadsave1 = loadFile("save/save1"..AP_SEED)
        save1 = deserialize(loadsave1)
        loadsave2 = loadFile("save/save2"..AP_SEED)
        save2 = deserialize(loadsave2)
        loadsave3 = loadFile("save/save3"..AP_SEED)
        save3 = deserialize(loadsave3)
        A.LoadWindow1 = createActor(G.In_Window.Set[1], 960, 130, LAYER_WINDOW)
        A.LoadWindow2 = createActor(G.In_Window.Set[1], 1088, 270, LAYER_WINDOW)
        A.LoadWindow3 = createActor(G.In_Window.Set[1], 1216, 410, LAYER_WINDOW)
        A.Bar_Blue_L = createActor(G.In_Bar.Blue_L, 320, 630 + (ChoisDeep1 - 1) * 140, LAYER_BAR_BLUE)
        A.BackLoad = createActor(G.Bg_Load, 320, 240, LAYER_BG)
        AfterChois = 3
    end
    if TitleChois == 4 and AfterChois == 3 and timer < 10 then
        LWx1 = getX(A.LoadWindow1)
        LWx2 = getX(A.LoadWindow2)
        LWx3 = getX(A.LoadWindow3)
        BLy = getY(A.Bar_Blue_L)
        addMover(A.LoadWindow1, -1, 1, MOVER_SETPOSITION, LWx1 - 64, 130)
        addMover(A.LoadWindow2, -1, 1, MOVER_SETPOSITION, LWx2 - 64, 270)
        addMover(A.LoadWindow3, -1, 1, MOVER_SETPOSITION, LWx3 - 64, 410)
        addMover(A.Bar_Blue_L, -1, 1, MOVER_SETPOSITION, 320, BLy - 50)
        addMover(A.BackLoad, -1, 1, MOVER_SETALPHA, timer * 25.5)
        addMover(A.Bg_Intermission, -1, 1, MOVER_SETALPHA, 250 - timer * 25.5)
        timer = timer + 1
    elseif TitleChois == 4 and AfterChois == 3 and timer < 12 then
        LWx2 = getX(A.LoadWindow2)
        LWx3 = getX(A.LoadWindow3)
        addMover(A.LoadWindow2, -1, 1, MOVER_SETPOSITION, LWx2 - 64, 270)
        addMover(A.LoadWindow3, -1, 1, MOVER_SETPOSITION, LWx3 - 64, 410)
        timer = timer + 1
    elseif TitleChois == 4 and AfterChois == 3 and timer < 14 then
        LWx3 = getX(A.LoadWindow3)
        addMover(A.LoadWindow3, -1, 1, MOVER_SETPOSITION, LWx3 - 64, 410)
        timer = timer + 1
    elseif TitleChois == 4 and AfterChois == 3 then
        local r2_688 = timer
        if r2_688 >= 14 then
            if save1.Check == 1 then
                A.file01 = createActor(G.In_Text.Set[44], 170, 83, LAYER_TEXT)
                A.text01 = createActor(G.In_Text.Set[85], 300, 140, LAYER_TEXT)
                if save1.Clearstage <= 9 then
                    A.Cla01 = createActor(G.In_Text.Set[98], 450, 120, LAYER_TEXT)
                    addMover(A.Cla01, -1, 1, MOVER_SETZOOM, -1, 1)
                else
                    local r2_689 = save1.Clearstage
                    if r2_689 >= 10 and save1.Cleargame == 0 then
                        A.Cla01 = createActor(G.In_Text.Set[99], 450, 120, LAYER_TEXT)
                        addMover(A.Cla01, -1, 1, MOVER_SETZOOM, -1, 1)
                    else
                        A.Cla01 = createActor(G.In_Text.Set[98], 430, 120, LAYER_TEXT)
                        A.Cla01B = createActor(G.In_Text.Set[99], 490, 120, LAYER_TEXT)
                        addMover(A.Cla01, -1, 1, MOVER_SETZOOM, -1, 1)
                        addMover(A.Cla01B, -1, 1, MOVER_SETZOOM, -1, 1)
                    end
                end
                local r2_690 = save1.Clearstage
                STAGE_1A = r2_690 % 10
                local r2_691 = save1.Clearstage
                STAGE_1B = (r2_691 - STAGE_1A) / 10 % 10
                A.STAGE_1A = createActor(G.In_Text.Set[86 + STAGE_1A], 270, 106, LAYER_TEXT)
                A.STAGE_1B = createActor(G.In_Text.Set[86 + STAGE_1B], 255, 106, LAYER_TEXT)
                if STAGE_1B == 0 then
                    local r2_692 = MOVER_SETFACE
                    addMover(A.STAGE_1B, -1, 1, r2_692, G.In_Text.Set[79])
                    addMover(A.STAGE_1A, -1, 1, MOVER_SETPOSITION, 255, 106)
                end
                local r2_693 = save1.Clearmission
                MISSION_1A = r2_693 % 10
                local r2_694 = save1.Clearmission
                MISSION_1B = (r2_694 - MISSION_1A) / 10 % 10
                local r2_695 = save1.Clearmission
                MISSION_1C = (r2_695 - MISSION_1A - MISSION_1B * 10) / 100 % 10
                A.MISSION_1A = createActor(G.In_Text.Set[86 + MISSION_1A], 285, 129, LAYER_TEXT)
                A.MISSION_1B = createActor(G.In_Text.Set[86 + MISSION_1B], 270, 129, LAYER_TEXT)
                A.MISSION_1C = createActor(G.In_Text.Set[86 + MISSION_1C], 255, 129, LAYER_TEXT)
                if MISSION_1C == 0 then
                    local r2_696 = MOVER_SETFACE
                    addMover(A.MISSION_1C, -1, 1, r2_696, G.In_Text.Set[79])
                    addMover(A.MISSION_1B, -1, 1, MOVER_SETPOSITION, 255, 129)
                    addMover(A.MISSION_1A, -1, 1, MOVER_SETPOSITION, 270, 129)
                    if MISSION_1B == 0 then
                        local r2_697 = MOVER_SETFACE
                        addMover(A.MISSION_1B, -1, 1, r2_697, G.In_Text.Set[79])
                        addMover(A.MISSION_1A, -1, 1, MOVER_SETPOSITION, 255, 129)
                    end
                end
                local r2_698 = save1.TotalTime
                TIME_1CON = r2_698 % 60
                local r2_699 = save1.TotalTime
                TIME_1A = (r2_699 - TIME_1CON) / 60 % 10
                local r2_700 = save1.TotalTime
                TIME_1B = (r2_700 - TIME_1CON - TIME_1A * 60) / 600 % 6
                local r2_701 = save1.TotalTime
                TIME_1C = (r2_701 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600) / 3600 % 10
                local r2_702 = save1.TotalTime
                TIME_1D = (r2_702 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600 - TIME_1C * 3600) / 36000 % 6
                local r2_703 = save1.TotalTime
                TIME_1E = (r2_703 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600 - TIME_1C * 3600 - TIME_1D * 36000) / 216000 % 10
                local r2_704 = save1.TotalTime
                TIME_1F = (r2_704 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600 - TIME_1C * 3600 - TIME_1D * 36000 - TIME_1E * 216000) / 2160000 % 10
                A.TIME_1A = createActor(G.In_Text.Set[86 + TIME_1A], 340, 152, LAYER_TEXT)
                A.TIME_1B = createActor(G.In_Text.Set[86 + TIME_1B], 325, 152, LAYER_TEXT)
                A.TIME_1AMONGa = createActor(G.In_Text.Set[96], 315, 152, LAYER_TEXT)
                A.TIME_1C = createActor(G.In_Text.Set[86 + TIME_1C], 305, 152, LAYER_TEXT)
                A.TIME_1D = createActor(G.In_Text.Set[86 + TIME_1D], 290, 152, LAYER_TEXT)
                A.TIME_1AMONGb = createActor(G.In_Text.Set[96], 280, 152, LAYER_TEXT)
                A.TIME_1E = createActor(G.In_Text.Set[86 + TIME_1E], 270, 152, LAYER_TEXT)
                A.TIME_1F = createActor(G.In_Text.Set[86 + TIME_1F], 255, 152, LAYER_TEXT)
                num_separate(save1.Totalscore)
                A.SCORE_1 = {}
                for r2_705 = 1, 8 do
                    A.SCORE_1[1] = createActor(G.In_Text.Set[86 + PLACE[r2_705]], 390 - 15 * r2_705, 175, LAYER_TEXT)
                end
                num_separate(save1.Tasseiritu)
                A.CLEAR_1 = {}
                for r2_706 = 1, 3 do
                    A.CLEAR_1[r2_706] = createActor(G.In_Text.Set[86 + PLACE[r2_706]], 525 - 15 * r2_706, 175, LAYER_TEXT)
                end
                A.CLEAR_1PA = createActor(G.In_Text.Set[97], 525, 175, LAYER_TEXT)
                if PLACE[3] == 0 then
                    local r2_707 = MOVER_SETFACE
                    addMover(A.CLEAR_1[3], -1, 1, r2_707, G.In_Text.Set[79])
                    addMover(A.CLEAR_1[2], -1, 1, MOVER_SETPOSITION, 480, 175)
                    addMover(A.CLEAR_1[1], -1, 1, MOVER_SETPOSITION, 495, 175)
                    addMover(A.CLEAR_1PA, -1, 1, MOVER_SETPOSITION, 510, 175)
                    if PLACE[2] == 0 then
                        local r2_708 = MOVER_SETFACE
                        addMover(A.CLEAR_1[2], -1, 1, r2_708, G.In_Text.Set[79])
                        addMover(A.CLEAR_1[1], -1, 1, MOVER_SETPOSITION, 480, 175)
                        addMover(A.CLEAR_1PA, -1, 1, MOVER_SETPOSITION, 495, 175)
                    end
                end
            else
                A.Nodata1 = createActor(G.In_Text.Set[47], 320, 130, LAYER_TEXT)
            end
            if save2.Check == 1 then
                A.file02 = createActor(G.In_Text.Set[45], 170, 223, LAYER_TEXT)
                A.text02 = createActor(G.In_Text.Set[85], 300, 280, LAYER_TEXT)
                if save2.Clearstage <= 9 then
                    A.Cla02 = createActor(G.In_Text.Set[98], 450, 260, LAYER_TEXT)
                    addMover(A.Cla02, -1, 1, MOVER_SETZOOM, -1, 1)
                else
                    local r2_709 = save2.Clearstage
                    if r2_709 >= 10 and save2.Cleargame == 0 then
                        A.Cla02 = createActor(G.In_Text.Set[99], 450, 260, LAYER_TEXT)
                        addMover(A.Cla02, -1, 1, MOVER_SETZOOM, -1, 1)
                    else
                        A.Cla02 = createActor(G.In_Text.Set[98], 430, 260, LAYER_TEXT)
                        A.Cla02B = createActor(G.In_Text.Set[99], 490, 260, LAYER_TEXT)
                        addMover(A.Cla02, -1, 1, MOVER_SETZOOM, -1, 1)
                        addMover(A.Cla02B, -1, 1, MOVER_SETZOOM, -1, 1)
                    end
                end
                local r2_710 = save2.Clearstage
                STAGE_2A = r2_710 % 10
                local r2_711 = save2.Clearstage
                STAGE_2B = (r2_711 - STAGE_2A) / 10 % 10
                A.STAGE_2A = createActor(G.In_Text.Set[86 + STAGE_2A], 270, 246, LAYER_TEXT)
                A.STAGE_2B = createActor(G.In_Text.Set[86 + STAGE_2B], 255, 246, LAYER_TEXT)
                if STAGE_2B == 0 then
                    local r2_712 = MOVER_SETFACE
                    addMover(A.STAGE_2B, -1, 1, r2_712, G.In_Text.Set[79])
                    addMover(A.STAGE_2A, -1, 1, MOVER_SETPOSITION, 255, 246)
                end
                local r2_713 = save2.Clearmission
                MISSION_2A = r2_713 % 10
                local r2_714 = save2.Clearmission
                MISSION_2B = (r2_714 - MISSION_2A) / 10 % 10
                local r2_715 = save2.Clearmission
                MISSION_2C = (r2_715 - MISSION_2A - MISSION_2B * 10) / 100 % 10
                A.MISSION_2A = createActor(G.In_Text.Set[86 + MISSION_2A], 285, 269, LAYER_TEXT)
                A.MISSION_2B = createActor(G.In_Text.Set[86 + MISSION_2B], 270, 269, LAYER_TEXT)
                A.MISSION_2C = createActor(G.In_Text.Set[86 + MISSION_2C], 255, 269, LAYER_TEXT)
                if MISSION_2C == 0 then
                    local r2_716 = MOVER_SETFACE
                    addMover(A.MISSION_2C, -1, 1, r2_716, G.In_Text.Set[79])
                    addMover(A.MISSION_2B, -1, 1, MOVER_SETPOSITION, 255, 269)
                    addMover(A.MISSION_2A, -1, 1, MOVER_SETPOSITION, 270, 269)
                    if MISSION_2B == 0 then
                        local r2_717 = MOVER_SETFACE
                        addMover(A.MISSION_2B, -1, 1, r2_717, G.In_Text.Set[79])
                        addMover(A.MISSION_2A, -1, 1, MOVER_SETPOSITION, 255, 269)
                    end
                end
                local r2_718 = save2.TotalTime
                TIME_2CON = r2_718 % 60
                local r2_719 = save2.TotalTime
                TIME_2A = (r2_719 - TIME_2CON) / 60 % 10
                local r2_720 = save2.TotalTime
                TIME_2B = (r2_720 - TIME_2CON - TIME_2A * 60) / 600 % 6
                local r2_721 = save2.TotalTime
                TIME_2C = (r2_721 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600) / 3600 % 10
                local r2_722 = save2.TotalTime
                TIME_2D = (r2_722 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600 - TIME_2C * 3600) / 36000 % 6
                local r2_723 = save2.TotalTime
                TIME_2E = (r2_723 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600 - TIME_2C * 3600 - TIME_2D * 36000) / 216000 % 10
                local r2_724 = save2.TotalTime
                TIME_2F = (r2_724 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600 - TIME_2C * 3600 - TIME_2D * 36000 - TIME_2E * 216000) / 2160000 % 10
                A.TIME_2A = createActor(G.In_Text.Set[86 + TIME_2A], 340, 292, LAYER_TEXT)
                A.TIME_2B = createActor(G.In_Text.Set[86 + TIME_2B], 325, 292, LAYER_TEXT)
                A.TIME_2AMONGa = createActor(G.In_Text.Set[96], 315, 292, LAYER_TEXT)
                A.TIME_2C = createActor(G.In_Text.Set[86 + TIME_2C], 305, 292, LAYER_TEXT)
                A.TIME_2D = createActor(G.In_Text.Set[86 + TIME_2D], 290, 292, LAYER_TEXT)
                A.TIME_2AMONGb = createActor(G.In_Text.Set[96], 280, 292, LAYER_TEXT)
                A.TIME_2E = createActor(G.In_Text.Set[86 + TIME_2E], 270, 292, LAYER_TEXT)
                A.TIME_2F = createActor(G.In_Text.Set[86 + TIME_2F], 255, 292, LAYER_TEXT)
                num_separate(save2.Totalscore)
                A.SCORE_2 = {}
                for r2_725 = 1, 8 do
                    A.SCORE_2[r2_725] = createActor(G.In_Text.Set[86 + PLACE[r2_725]], 390 - 15 * r2_725, 315, LAYER_TEXT)
                end
                num_separate(save2.Tasseiritu)
                A.CLEAR_2 = {}
                for r2_726 = 1, 3 do
                    A.CLEAR_2[r2_726] = createActor(G.In_Text.Set[86 + PLACE[r2_726]], 525 - 15 * r2_726, 315, LAYER_TEXT)
                end
                A.CLEAR_2PA = createActor(G.In_Text.Set[97], 525, 315, LAYER_TEXT)
                if PLACE[3] == 0 then
                    local r2_727 = MOVER_SETFACE
                    addMover(A.CLEAR_2[3], -1, 1, r2_727, G.In_Text.Set[79])
                    addMover(A.CLEAR_2[2], -1, 1, MOVER_SETPOSITION, 480, 315)
                    addMover(A.CLEAR_2[1], -1, 1, MOVER_SETPOSITION, 495, 315)
                    addMover(A.CLEAR_2PA, -1, 1, MOVER_SETPOSITION, 510, 315)
                    if PLACE[2] == 0 then
                        local r2_728 = MOVER_SETFACE
                        addMover(A.CLEAR_2[2], -1, 1, r2_728, G.In_Text.Set[79])
                        addMover(A.CLEAR_2[1], -1, 1, MOVER_SETPOSITION, 480, 315)
                        addMover(A.CLEAR_2PA, -1, 1, MOVER_SETPOSITION, 495, 315)
                    end
                end
            else
                A.Nodata2 = createActor(G.In_Text.Set[47], 320, 270, LAYER_TEXT)
            end
            if save3.Check == 1 then
                A.file03 = createActor(G.In_Text.Set[46], 170, 363, LAYER_TEXT)
                A.text03 = createActor(G.In_Text.Set[85], 300, 420, LAYER_TEXT)
                if save3.Clearstage <= 9 then
                    A.Cla03 = createActor(G.In_Text.Set[98], 450, 400, LAYER_TEXT)
                    addMover(A.Cla03, -1, 1, MOVER_SETZOOM, -1, 1)
                else
                    local r2_729 = save3.Clearstage
                    if r2_729 >= 10 and save3.Cleargame == 0 then
                        A.Cla03 = createActor(G.In_Text.Set[99], 450, 400, LAYER_TEXT)
                        addMover(A.Cla03, -1, 1, MOVER_SETZOOM, -1, 1)
                    else
                        A.Cla03 = createActor(G.In_Text.Set[98], 430, 400, LAYER_TEXT)
                        A.Cla03B = createActor(G.In_Text.Set[99], 490, 400, LAYER_TEXT)
                        addMover(A.Cla03, -1, 1, MOVER_SETZOOM, -1, 1)
                        addMover(A.Cla03B, -1, 1, MOVER_SETZOOM, -1, 1)
                    end
                end
                local r2_730 = save3.Clearstage
                STAGE_3A = r2_730 % 10
                local r2_731 = save3.Clearstage
                STAGE_3B = (r2_731 - STAGE_3A) / 10 % 10
                A.STAGE_3A = createActor(G.In_Text.Set[86 + STAGE_3A], 270, 386, LAYER_TEXT)
                A.STAGE_3B = createActor(G.In_Text.Set[86 + STAGE_3B], 255, 386, LAYER_TEXT)
                if STAGE_3B == 0 then
                    local r2_732 = MOVER_SETFACE
                    addMover(A.STAGE_3B, -1, 1, r2_732, G.In_Text.Set[79])
                    addMover(A.STAGE_3A, -1, 1, MOVER_SETPOSITION, 255, 386)
                end
                local r2_733 = save3.Clearmission
                MISSION_3A = r2_733 % 10
                local r2_734 = save3.Clearmission
                MISSION_3B = (r2_734 - MISSION_3A) / 10 % 10
                local r2_735 = save3.Clearmission
                MISSION_3C = (r2_735 - MISSION_3A - MISSION_3B * 10) / 100 % 10
                A.MISSION_3A = createActor(G.In_Text.Set[86 + MISSION_3A], 285, 409, LAYER_TEXT)
                A.MISSION_3B = createActor(G.In_Text.Set[86 + MISSION_3B], 270, 409, LAYER_TEXT)
                A.MISSION_3C = createActor(G.In_Text.Set[86 + MISSION_3C], 255, 409, LAYER_TEXT)
                if MISSION_3C == 0 then
                    local r2_736 = MOVER_SETFACE
                    addMover(A.MISSION_3C, -1, 1, r2_736, G.In_Text.Set[79])
                    addMover(A.MISSION_3B, -1, 1, MOVER_SETPOSITION, 255, 409)
                    addMover(A.MISSION_3A, -1, 1, MOVER_SETPOSITION, 270, 409)
                    if MISSION_3B == 0 then
                        local r2_737 = MOVER_SETFACE
                        addMover(A.MISSION_3B, -1, 1, r2_737, G.In_Text.Set[79])
                        addMover(A.MISSION_3A, -1, 1, MOVER_SETPOSITION, 255, 409)
                    end
                end
                local r2_738 = save3.TotalTime
                TIME_3CON = r2_738 % 60
                local r2_739 = save3.TotalTime
                TIME_3A = (r2_739 - TIME_3CON) / 60 % 10
                local r2_740 = save3.TotalTime
                TIME_3B = (r2_740 - TIME_3CON - TIME_3A * 60) / 600 % 6
                local r2_741 = save3.TotalTime
                TIME_3C = (r2_741 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600) / 3600 % 10
                local r2_742 = save3.TotalTime
                TIME_3D = (r2_742 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600 - TIME_3C * 3600) / 36000 % 6
                local r2_743 = save3.TotalTime
                TIME_3E = (r2_743 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600 - TIME_3C * 3600 - TIME_3D * 36000) / 216000 % 10
                local r2_744 = save3.TotalTime
                TIME_3F = (r2_744 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600 - TIME_3C * 3600 - TIME_3D * 36000 - TIME_3E * 216000) / 2160000 % 10
                A.TIME_3A = createActor(G.In_Text.Set[86 + TIME_3A], 340, 432, LAYER_TEXT)
                A.TIME_3B = createActor(G.In_Text.Set[86 + TIME_3B], 325, 432, LAYER_TEXT)
                A.TIME_3AMONGa = createActor(G.In_Text.Set[96], 315, 432, LAYER_TEXT)
                A.TIME_3C = createActor(G.In_Text.Set[86 + TIME_3C], 305, 432, LAYER_TEXT)
                A.TIME_3D = createActor(G.In_Text.Set[86 + TIME_3D], 290, 432, LAYER_TEXT)
                A.TIME_3AMONGb = createActor(G.In_Text.Set[96], 280, 432, LAYER_TEXT)
                A.TIME_3E = createActor(G.In_Text.Set[86 + TIME_3E], 270, 432, LAYER_TEXT)
                A.TIME_3F = createActor(G.In_Text.Set[86 + TIME_3F], 255, 432, LAYER_TEXT)
                num_separate(save3.Totalscore)
                A.SCORE_3 = {}
                for r2_745 = 1, 8 do
                    A.SCORE_3[r2_745] = createActor(G.In_Text.Set[86 + PLACE[r2_745]], 390 - 15 * r2_745, 455, LAYER_TEXT)
                end
                num_separate(save3.Tasseiritu)
                A.CLEAR_3 = {}
                for r2_746 = 1, 3 do
                    A.CLEAR_3[r2_746] = createActor(G.In_Text.Set[86 + PLACE[r2_746]], 525 - 15 * r2_746, 455, LAYER_TEXT)
                end
                A.CLEAR_3PA = createActor(G.In_Text.Set[97], 525, 455, LAYER_TEXT)
                if PLACE[3] == 0 then
                    local r2_747 = MOVER_SETFACE
                    addMover(A.CLEAR_3[3], -1, 1, r2_747, G.In_Text.Set[79])
                    addMover(A.CLEAR_3[2], -1, 1, MOVER_SETPOSITION, 480, 455)
                    addMover(A.CLEAR_3[1], -1, 1, MOVER_SETPOSITION, 495, 455)
                    addMover(A.CLEAR_3PA, -1, 1, MOVER_SETPOSITION, 510, 455)
                    if PLACE[2] == 0 then
                        local r2_748 = MOVER_SETFACE
                        addMover(A.CLEAR_3[2], -1, 1, r2_748, G.In_Text.Set[79])
                        addMover(A.CLEAR_3[1], -1, 1, MOVER_SETPOSITION, 480, 455)
                        addMover(A.CLEAR_3PA, -1, 1, MOVER_SETPOSITION, 495, 455)
                    end
                end
            else
                A.Nodata3 = createActor(G.In_Text.Set[47], 320, 410, LAYER_TEXT)
            end
            AfterChois = 4
        end
    end
    if TitleChois == 4 and AfterChois == 4 then
        timer = timer + 1
    end
    if TitleChois == 4 and AfterChois == 4 then
        local r2_749 = timer
        if r2_749 >= 16 then
            BUTTON_UPtime = getJoyPressCount(BUTTON_UP)
            if BUTTON_UPtime == 1 then
                playSound(S.Titleselect)
                if ChoisDeep1 == 1 then
                    ChoisDeep1 = 3
                    MoveBlueDeep1 = MoveBlueDeep1 + 280
                else
                    ChoisDeep1 = ChoisDeep1 - 1
                    MoveBlueDeep1 = MoveBlueDeep1 - 140
                end
            end
            BUTTON_DOWNtime = getJoyPressCount(BUTTON_DOWN)
            if BUTTON_DOWNtime == 1 then
                playSound(S.Titleselect)
                if ChoisDeep1 == 3 then
                    ChoisDeep1 = 1
                    MoveBlueDeep1 = MoveBlueDeep1 - 280
                else
                    ChoisDeep1 = ChoisDeep1 + 1
                    MoveBlueDeep1 = MoveBlueDeep1 + 140
                end
            end
            local r2_750 = MoveBlueDeep1
            if r2_750 > 0 then
                y = getY(A.Bar_Blue_L)
                addMover(A.Bar_Blue_L, -1, 1, MOVER_SETPOSITION, 320, y + 10)
                MoveBlueDeep1 = MoveBlueDeep1 - 10
            end
            if MoveBlueDeep1 < 0 then
                y = getY(A.Bar_Blue_L)
                addMover(A.Bar_Blue_L, -1, 1, MOVER_SETPOSITION, 320, y - 10)
                MoveBlueDeep1 = MoveBlueDeep1 + 10
            end
            if BUTTON_TRIGBtime == 1 then
                playSound(S.Cansel)
                BUTTON_TRIGBtime = BUTTON_TRIGBtime + 1
                AfterChois = 6
                for r2_751, r2_752 in pairs(iLayerActors(LAYER_TEXT)) do
                    vanish(r2_752)
                end
            end
        end
    end
    if TitleChois == 4 and AfterChois == 4 and BUTTON_TRIGAtime == 1 then
        BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
        if ChoisDeep1 == 1 then
            if save1.Check == 1 then
                playSound(S.Lockon)
                A.Blackfilter = createActor(G.Ef_Black, 320, 240, LAYER_CHECKTEXT)
                addMover(A.Blackfilter, -1, 1, MOVER_SETALPHA, 100)
                addMover(A.Blackfilter, -1, 1, MOVER_SETZOOM, 64, 48)
                A.YESNOWindow = createActor(G.In_Window.Set[10], 320, 140, LAYER_CHECKTEXT)
                AfterChois = 5
            else
                playSound(S.Beep)
            end
        end
        if ChoisDeep1 == 2 then
            if save2.Check == 1 then
                playSound(S.Lockon)
                A.Blackfilter = createActor(G.Ef_Black, 320, 240, LAYER_CHECKTEXT)
                addMover(A.Blackfilter, -1, 1, MOVER_SETALPHA, 100)
                addMover(A.Blackfilter, -1, 1, MOVER_SETZOOM, 64, 48)
                A.YESNOWindow = createActor(G.In_Window.Set[10], 320, 280, LAYER_CHECKTEXT)
                AfterChois = 5
            else
                playSound(S.Beep)
            end
        end
        if ChoisDeep1 == 3 then
            if save3.Check == 1 then
                playSound(S.Lockon)
                A.Blackfilter = createActor(G.Ef_Black, 320, 240, LAYER_CHECKTEXT)
                addMover(A.Blackfilter, -1, 1, MOVER_SETALPHA, 100)
                addMover(A.Blackfilter, -1, 1, MOVER_SETZOOM, 64, 48)
                A.YESNOWindow = createActor(G.In_Window.Set[10], 320, 420, LAYER_CHECKTEXT)
                AfterChois = 5
            else
                playSound(S.Beep)
            end
        end
    end
    if TitleChois == 4 and AfterChois == 5 then
        if BUTTON_RIGHTtime == 1 or BUTTON_LEFTtime == 1 then
            playSound(S.Titleselect)
            if YESNO == 0 then
                YESNO = 1
                local r2_753 = MOVER_SETFACE
                addMover(A.YESNOWindow, -1, 1, r2_753, G.In_Window.Set[11])
            else
                YESNO = 0
                local r2_754 = MOVER_SETFACE
                addMover(A.YESNOWindow, -1, 1, r2_754, G.In_Window.Set[10])
            end
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 0 then
            playSound(S.Lifeget)
            if ChoisDeep1 == 1 then
                playSound(S.Itemget)
                loadsave1 = loadFile("save/save1"..AP_SEED)
                save = deserialize(loadsave1)
            end
            if ChoisDeep1 == 2 then
                playSound(S.Itemget)
                loadsave2 = loadFile("save/save2"..AP_SEED)
                save = deserialize(loadsave2)
            end
            if ChoisDeep1 == 3 then
                playSound(S.Itemget)
                loadsave3 = loadFile("save/save3"..AP_SEED)
                save = deserialize(loadsave3)
            end
            vanish(A.YESNOWindow)
            vanish(A.Blackfilter)
            YESNO = 0
            AfterChois = 7
        end
        if BUTTON_TRIGBtime == 1 then
            vanish(A.YESNOWindow)
            vanish(A.Blackfilter)
            playSound(S.Cansel)
            YESNO = 0
            AfterChois = 4
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 1 then
            BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
            vanish(A.YESNOWindow)
            vanish(A.Blackfilter)
            playSound(S.Cansel)
            YESNO = 0
            AfterChois = 4
        end
        if BUTTON_TRIGBtime == 1 then
            vanish(A.YESNOWindow)
            vanish(A.Blackfilter)
            playSound(S.Cansel)
            YESNO = 0
            AfterChois = 4
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 1 then
            BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
            vanish(A.YESNOWindow)
            vanish(A.Blackfilter)
            playSound(S.Cansel)
            YESNO = 0
            AfterChois = 4
        end
    end
    if TitleChois == 4 and AfterChois == 7 and ChoisTime < 25 then
        if ChoisTime == 0 then
            A.Feedblack = createActor(G.Ef_Black, 320, 240, LAYER_FEED)
            addMover(A.Feedblack, -1, 1, MOVER_SETALPHA, 10)
            addMover(A.Feedblack, -1, 1, MOVER_SETZOOM, 64, 48)
        end
        ChoisTime = ChoisTime + 1
        addMover(A.LoadWindow1, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.LoadWindow2, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.LoadWindow3, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.Bar_Blue_L, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.Feedblack, -1, 1, MOVER_SETALPHA, 10 * ChoisTime)
    end
    if TitleChois == 4 and AfterChois == 7 and ChoisTime >= 25 then
        savesys.RecSaveDataNo = ChoisDeep1
        local r2_755 = serialize(savesys)
        saveFile("save/savesys", r2_755)
        ChoisDeep1 = 1
        AfterChois = 0
        ChoisTime = 0
        timer = 0
        cls()
        changeScene("intermission")
    end
    if TitleChois == 4 and AfterChois == 6 and ChoisTime < 25 then
        ChoisTime = ChoisTime + 1
        y = getY(A.Bar_Blue_M)
        Lx = getX(A.Bar_4Left)
        Ly = getY(A.Bar_4Left)
        Cx = getX(A.Bar_4Center)
        Cy = getY(A.Bar_4Center)
        Rx = getX(A.Bar_4Right)
        Ry = getY(A.Bar_4Right)
        Sx = getX(A.Load)
        Sy = getY(A.Load)
        Mx = getX(A.Load_Memo)
        My = getY(A.Load_Memo)
        addMover(A.Bar_Blue_M, -1, 1, MOVER_SETPOSITION, 320, y + 9.4)
        addMover(A.Bar_4Left, -1, 1, MOVER_SETPOSITION, Lx, Ly + 9.4)
        addMover(A.Bar_4Center, -1, 1, MOVER_SETPOSITION, Cx, Cy + 9.4)
        addMover(A.Bar_4Right, -1, 1, MOVER_SETPOSITION, Rx, Ry + 9.4)
        addMover(A.Load, -1, 1, MOVER_SETPOSITION, Sx, Sy + 9.4)
        addMover(A.Load_Memo, -1, 1, MOVER_SETPOSITION, Mx, My + 9.4)
        addMover(A.Bar_1Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_1Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_1Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Stageselect, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_2Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_2Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_2Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Setting, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_3Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_3Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_3Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Save, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_5Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_5Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_5Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Replay, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_6Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_6Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_6Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Title, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.LoadWindow1, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.LoadWindow2, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.LoadWindow3, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.Bar_Blue_L, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.BackLoad, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.Bg_Intermission, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
    end
    if TitleChois == 4 and AfterChois == 6 and ChoisTime >= 25 then
        vanish(A.LoadWindow1)
        vanish(A.LoadWindow2)
        vanish(A.LoadWindow3)
        vanish(A.Bar_Blue_L)
        vanish(A.BackLoad)
        ChoisDeep1 = 1
        AfterChois = 0
        MoveBlueDeep1 = 0
        ChoisTime = 0
        timer = 0
    end
    if TitleChois == 5 and AfterChois == 2 then
        A.LeftWindow = createActor(G.In_Command.Replay[7], -195, 240, LAYER_WINDOW)
        A.RightWindow = createActor(G.In_Command.Replay[6], 845, 240, LAYER_WINDOW)
        A.BackReplay = createActor(G.Bg_Replay, 320, 240, LAYER_BG)
        addMover(A.BackReplay, -1, 1, MOVER_SETALPHA, 0)
        MoveBlueDeep1 = 1
        MoveBlueDeep2 = 1
        AfterChois = 3
    end
    if TitleChois == 5 and AfterChois == 3 and timer == 1 then
        loadauto1 = loadFile("replay/auto1")
        replayfile_A[1] = deserialize(loadauto1)
        loadauto2 = loadFile("replay/auto2")
        replayfile_A[2] = deserialize(loadauto2)
        loadauto3 = loadFile("replay/auto3")
        replayfile_A[3] = deserialize(loadauto3)
        loadauto4 = loadFile("replay/auto4")
        replayfile_A[4] = deserialize(loadauto4)
        loadauto5 = loadFile("replay/auto5")
        replayfile_A[5] = deserialize(loadauto5)
        loadauto6 = loadFile("replay/auto6")
        replayfile_A[6] = deserialize(loadauto6)
        loadauto7 = loadFile("replay/auto7")
        replayfile_A[7] = deserialize(loadauto7)
        loadauto8 = loadFile("replay/auto8")
        replayfile_A[8] = deserialize(loadauto8)
        loadauto9 = loadFile("replay/auto9")
        replayfile_A[9] = deserialize(loadauto9)
        loadauto10 = loadFile("replay/auto10")
        replayfile_A[10] = deserialize(loadauto10)
        loadauto11 = loadFile("replay/auto11")
        replayfile_A[11] = deserialize(loadauto11)
        loadauto12 = loadFile("replay/auto12")
        replayfile_A[12] = deserialize(loadauto12)
        loadauto13 = loadFile("replay/auto13")
        replayfile_A[13] = deserialize(loadauto13)
        loadauto14 = loadFile("replay/auto14")
        replayfile_A[14] = deserialize(loadauto14)
        loadfavorite1 = loadFile("replay/favorite1")
        replayfile_F[1] = deserialize(loadfavorite1)
        loadfavorite2 = loadFile("replay/favorite2")
        replayfile_F[2] = deserialize(loadfavorite2)
        loadfavorite3 = loadFile("replay/favorite3")
        replayfile_F[3] = deserialize(loadfavorite3)
        loadfavorite4 = loadFile("replay/favorite4")
        replayfile_F[4] = deserialize(loadfavorite4)
        loadfavorite5 = loadFile("replay/favorite5")
        replayfile_F[5] = deserialize(loadfavorite5)
        loadfavorite6 = loadFile("replay/favorite6")
        replayfile_F[6] = deserialize(loadfavorite6)
        loadfavorite7 = loadFile("replay/favorite7")
        replayfile_F[7] = deserialize(loadfavorite7)
        loadfavorite8 = loadFile("replay/favorite8")
        replayfile_F[8] = deserialize(loadfavorite8)
        loadfavorite9 = loadFile("replay/favorite9")
        replayfile_F[9] = deserialize(loadfavorite9)
        loadfavorite10 = loadFile("replay/favorite10")
        replayfile_F[10] = deserialize(loadfavorite10)
        loadfavorite11 = loadFile("replay/favorite11")
        replayfile_F[11] = deserialize(loadfavorite11)
        loadfavorite12 = loadFile("replay/favorite12")
        replayfile_F[12] = deserialize(loadfavorite12)
        loadfavorite13 = loadFile("replay/favorite13")
        replayfile_F[13] = deserialize(loadfavorite13)
        loadfavorite14 = loadFile("replay/favorite14")
        replayfile_F[14] = deserialize(loadfavorite14)
    end
    if TitleChois == 5 and AfterChois == 3 and timer < 10 then
        LWx = getX(A.LeftWindow)
        RWx = getX(A.RightWindow)
        addMover(A.LeftWindow, -1, 1, MOVER_SETPOSITION, LWx + 36, 240)
        addMover(A.RightWindow, -1, 1, MOVER_SETPOSITION, RWx - 36, 240)
        addMover(A.BackReplay, -1, 1, MOVER_SETALPHA, timer * 25.5)
        addMover(A.Bg_Intermission, -1, 1, MOVER_SETALPHA, 250 - timer * 25.5)
        timer = timer + 1
    end
    if TitleChois == 5 and AfterChois == 3 and timer == 10 then
        timer = 0
        A.Bar_Blue = createActor(G.In_Command.Replay[5], 167, 78, LAYER_BAR_BLUE)
        A.Bar_Left1 = createActor(G.In_Command.Replay[13], 164, 85, LAYER_BAR)
        A.Bar_Left2 = createActor(G.In_Command.Replay[13], 163, 110, LAYER_BAR)
        A.Bar_Left3 = createActor(G.In_Command.Replay[13], 163, 135, LAYER_BAR)
        A.Bar_Left4 = createActor(G.In_Command.Replay[13], 163, 160, LAYER_BAR)
        A.Bar_Left5 = createActor(G.In_Command.Replay[13], 163, 185, LAYER_BAR)
        A.Bar_Left6 = createActor(G.In_Command.Replay[13], 163, 210, LAYER_BAR)
        A.Bar_Left7 = createActor(G.In_Command.Replay[13], 163, 235, LAYER_BAR)
        A.Bar_Left8 = createActor(G.In_Command.Replay[13], 163, 260, LAYER_BAR)
        A.Bar_Left9 = createActor(G.In_Command.Replay[13], 163, 285, LAYER_BAR)
        A.Bar_Left10 = createActor(G.In_Command.Replay[13], 163, 310, LAYER_BAR)
        A.Bar_Left11 = createActor(G.In_Command.Replay[13], 163, 335, LAYER_BAR)
        A.Bar_Left12 = createActor(G.In_Command.Replay[13], 163, 360, LAYER_BAR)
        A.Bar_Left13 = createActor(G.In_Command.Replay[13], 163, 385, LAYER_BAR)
        A.Bar_Left14 = createActor(G.In_Command.Replay[13], 163, 410, LAYER_BAR)
        A.Bar_Right1 = createActor(G.In_Command.Replay[13], 483, 85, LAYER_BAR)
        A.Bar_Right2 = createActor(G.In_Command.Replay[13], 483, 110, LAYER_BAR)
        A.Bar_Right3 = createActor(G.In_Command.Replay[13], 483, 135, LAYER_BAR)
        A.Bar_Right4 = createActor(G.In_Command.Replay[13], 483, 160, LAYER_BAR)
        A.Bar_Right5 = createActor(G.In_Command.Replay[13], 483, 185, LAYER_BAR)
        A.Bar_Right6 = createActor(G.In_Command.Replay[13], 483, 210, LAYER_BAR)
        A.Bar_Right7 = createActor(G.In_Command.Replay[13], 483, 235, LAYER_BAR)
        A.Bar_Right8 = createActor(G.In_Command.Replay[13], 483, 260, LAYER_BAR)
        A.Bar_Right9 = createActor(G.In_Command.Replay[13], 483, 285, LAYER_BAR)
        A.Bar_Right10 = createActor(G.In_Command.Replay[13], 483, 310, LAYER_BAR)
        A.Bar_Right11 = createActor(G.In_Command.Replay[13], 483, 335, LAYER_BAR)
        A.Bar_Right12 = createActor(G.In_Command.Replay[13], 483, 360, LAYER_BAR)
        A.Bar_Right13 = createActor(G.In_Command.Replay[13], 483, 385, LAYER_BAR)
        A.Bar_Right14 = createActor(G.In_Command.Replay[13], 483, 410, LAYER_BAR)
        G.replaytime = {}
        for r2_756 = 1, 28 do
            local r2_757 = G.replaytime
            r2_757[r2_756] = createBlankGraphic(120, 20)
            fillGraphic(G.replaytime[r2_756], 0, 0, 0, 0)
        end
        A.LeftNo_A = {}
        A.LeftNo_B = {}
        A.LeftStage = {}
        A.LeftStage_A = {}
        A.LeftStage_B = {}
        A.LeftStage_C = {}
        A.LeftTime = {}
        A.RightNo_A = {}
        A.RightNo_B = {}
        A.RightStage = {}
        A.RightStage_A = {}
        A.RightStage_B = {}
        A.RightStage_C = {}
        A.RightTime = {}
        for r2_758 = 1, 14 do
            local r2_759 = replayfile_A[r2_758]
            if r2_759.Check == 1 then
                num_separate(r2_758)
                A.LeftNo_A[r2_758] = createActor(G.In_Text.Set[11 + PLACE[2]], 35, 80 + 25 * (r2_758 - 1), LAYER_TEXT)
                A.LeftNo_B[r2_758] = createActor(G.In_Text.Set[11 + PLACE[1]], 45, 80 + 25 * (r2_758 - 1), LAYER_TEXT)
                A.LeftStage[r2_758] = createActor(G.In_Text.Set[10], 100, 81 + 25 * (r2_758 - 1), LAYER_TEXT)
                stage_separate(replayfile_A[r2_758].Demo_Stage)
                A.LeftStage_A[r2_758] = createActor(G.In_Text.Set[11 + PLACE[2]], 122, 80 + 25 * (r2_758 - 1), LAYER_TEXT)
                A.LeftStage_B[r2_758] = createActor(G.In_Text.Set[11 + PLACE[1]], 132, 80 + 25 * (r2_758 - 1), LAYER_TEXT)
                local r2_760 = replayfile_A[r2_758]
                local r2_761 = r2_760.Demo_Stage
                if r2_761 >= 17 then
                    A.LeftStage_C[r2_758] = createActor(G.In_Text.Set[24], 142, 80 + 25 * (r2_758 - 1), LAYER_TEXT)
                end
                drawAATextToGraphic(G.replaytime[r2_758], FONT_TEXT, 0, 0, replayfile_A[r2_758].time, 255, 255, 255, 255, false)
                A.LeftTime[r2_758] = createActor(G.replaytime[r2_758], 240, 85 + 25 * (r2_758 - 1), LAYER_TEXT)
            end
            local r2_762 = replayfile_F[r2_758]
            if r2_762.Check == 1 then
                num_separate(r2_758)
                A.RightNo_A[r2_758] = createActor(G.In_Text.Set[11 + PLACE[2]], 355, 80 + 25 * (r2_758 - 1), LAYER_TEXT)
                A.RightNo_B[r2_758] = createActor(G.In_Text.Set[11 + PLACE[1]], 365, 80 + 25 * (r2_758 - 1), LAYER_TEXT)
                A.RightStage[r2_758] = createActor(G.In_Text.Set[10], 420, 81 + 25 * (r2_758 - 1), LAYER_TEXT)
                stage_separate(replayfile_F[r2_758].Demo_Stage)
                A.RightStage_A[r2_758] = createActor(G.In_Text.Set[11 + PLACE[2]], 442, 80 + 25 * (r2_758 - 1), LAYER_TEXT)
                A.RightStage_B[r2_758] = createActor(G.In_Text.Set[11 + PLACE[1]], 452, 80 + 25 * (r2_758 - 1), LAYER_TEXT)
                local r2_763 = replayfile_F[r2_758]
                local r2_764 = r2_763.Demo_Stage
                if r2_764 >= 17 then
                    A.RightStage_C[r2_758] = createActor(G.In_Text.Set[24], 462, 80 + 25 * (r2_758 - 1), LAYER_TEXT)
                end
                drawAATextToGraphic(G.replaytime[r2_758 + 14], FONT_TEXT, 0, 0, replayfile_F[r2_758].time, 255, 255, 255, 255, false)
                A.RightTime[r2_758] = createActor(G.replaytime[r2_758 + 14], 560, 85 + 25 * (r2_758 - 1), LAYER_TEXT)
            end
        end
        if savesys.autoNext == 1 then
            local r2_765 = replayfile_A[14]
            if r2_765.Check == 1 then
                A.New = createActor(G.In_Command.Replay[4], 32, 397, LAYER_TEXT)
                replaynew = 14
            end
        else
            local r2_766 = replayfile_A[savesys.autoNext - 1]
            if r2_766.Check == 1 then
                A.New = createActor(G.In_Command.Replay[4], 32, 47 + 25 * (savesys.autoNext - 1), LAYER_TEXT)
                local r2_767 = savesys.autoNext
                replaynew = r2_767 - 1
            end
        end
        AfterChois = 4
    end
    if TitleChois == 5 and AfterChois == 4 then
        timer = timer + 1
    end
    if TitleChois == 5 and AfterChois == 4 then
        local r2_768 = timer
        if r2_768 >= 5 then
            BUTTON_UPtime = getJoyPressCount(BUTTON_UP)
            if BUTTON_UPtime == 1 then
                playSound(S.Titleselect)
                if ChoisDeep1 == 1 then
                    ChoisDeep1 = 14
                    MoveBlueDeep1 = MoveBlueDeep1 + 325
                else
                    ChoisDeep1 = ChoisDeep1 - 1
                    MoveBlueDeep1 = MoveBlueDeep1 - 25
                end
            end
            BUTTON_DOWNtime = getJoyPressCount(BUTTON_DOWN)
            if BUTTON_DOWNtime == 1 then
                playSound(S.Titleselect)
                if ChoisDeep1 == 14 then
                    ChoisDeep1 = 1
                    MoveBlueDeep1 = MoveBlueDeep1 - 325
                else
                    ChoisDeep1 = ChoisDeep1 + 1
                    MoveBlueDeep1 = MoveBlueDeep1 + 25
                end
            end
            local r2_769 = _dp
            local r2_770 = tostring(MoveBlueDeep2)
            r2_769(r2_770 .. "\n")
            if BUTTON_RIGHTtime == 1 or BUTTON_LEFTtime == 1 then
                playSound(S.Titleselect)
                x = getX(A.Bar_Blue)
                y = getY(A.Bar_Blue)
                if MoveBlueDeep2 == 1 then
                    MoveBlueDeep2 = 2
                    addMover(A.Bar_Blue, -1, 1, MOVER_SETPOSITION, x + 320, y)
                else
                    addMover(A.Bar_Blue, -1, 1, MOVER_SETPOSITION, x - 320, y)
                    MoveBlueDeep2 = 1
                end
            end
            local r2_771 = MoveBlueDeep1
            if r2_771 > 0 then
                x = getX(A.Bar_Blue)
                y = getY(A.Bar_Blue)
                addMover(A.Bar_Blue, -1, 1, MOVER_SETPOSITION, x, y + 12.5)
                MoveBlueDeep1 = MoveBlueDeep1 - 12.5
            end
            if MoveBlueDeep1 < 0 then
                x = getX(A.Bar_Blue)
                y = getY(A.Bar_Blue)
                addMover(A.Bar_Blue, -1, 1, MOVER_SETPOSITION, x, y - 12.5)
                MoveBlueDeep1 = MoveBlueDeep1 + 12.5
            end
            if BUTTON_TRIGAtime == 1 then
                if MoveBlueDeep2 == 1 and replayfile_A[ChoisDeep1].Check == 1 then
                    playSound(S.Diside)
                    A.Check = createActor(G.In_Command.Replay[8], 320, 240, LAYER_CHECKTEXT)
                    BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
                    AfterChois = 7
                end
                if MoveBlueDeep2 == 2 and replayfile_F[ChoisDeep1].Check == 1 then
                    playSound(S.Diside)
                    A.Check = createActor(G.In_Command.Replay[11], 320, 240, LAYER_CHECKTEXT)
                    BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
                    AfterChois = 13
                end
            end
            if BUTTON_TRIGBtime == 1 then
                playSound(S.Cansel)
                BUTTON_TRIGBtime = BUTTON_TRIGBtime + 1
                AfterChois = 6
                for r2_772, r2_773 in pairs(iLayerActors(LAYER_TEXT)) do
                    vanish(r2_773)
                end
                for r2_774, r2_775 in pairs(iLayerActors(LAYER_BAR)) do
                    vanish(r2_775)
                end
            end
        end
    end
    if TitleChois == 5 and AfterChois == 7 then
        BUTTON_UPtime = getJoyPressCount(BUTTON_UP)
        if BUTTON_UPtime == 1 then
            playSound(S.Titleselect)
            if YESNO == 0 then
                YESNO = 2
                local r2_776 = MOVER_SETFACE
                addMover(A.Check, -1, 1, r2_776, G.In_Command.Replay[10])
            elseif YESNO == 1 then
                YESNO = 0
                local r2_777 = MOVER_SETFACE
                addMover(A.Check, -1, 1, r2_777, G.In_Command.Replay[8])
            else
                YESNO = 1
                local r2_778 = MOVER_SETFACE
                addMover(A.Check, -1, 1, r2_778, G.In_Command.Replay[9])
            end
        end
        BUTTON_DOWNtime = getJoyPressCount(BUTTON_DOWN)
        if BUTTON_DOWNtime == 1 then
            playSound(S.Titleselect)
            if YESNO == 0 then
                YESNO = 1
                local r2_779 = MOVER_SETFACE
                addMover(A.Check, -1, 1, r2_779, G.In_Command.Replay[9])
            elseif YESNO == 1 then
                YESNO = 2
                local r2_780 = MOVER_SETFACE
                addMover(A.Check, -1, 1, r2_780, G.In_Command.Replay[10])
            else
                YESNO = 0
                local r2_781 = MOVER_SETFACE
                addMover(A.Check, -1, 1, r2_781, G.In_Command.Replay[8])
            end
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 0 then
            Demoplay = 1
            replay = replayfile_A[ChoisDeep1]
            save = replay.Savedata
            GoStage = replay.Demo_Stage
            A.Feedblack = createActor(G.Ef_Black, 320, 240, LAYER_FEED)
            addMover(A.Feedblack, -1, 1, MOVER_SETALPHA, 0)
            addMover(A.Feedblack, -1, 1, MOVER_SETZOOM, 64, 48)
            playSound(S.Diside)
            AfterChois = 9
            Feedtime = 1
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 1 then
            playSound(S.Diside)
            vanish(A.Check)
            YESNO = 0
            A.Bar_Blue2 = createActor(G.In_Command.Replay[5], 487, 78, LAYER_BAR_BLUE)
            AfterChois = 10
            BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 2 then
            playSound(S.Diside)
            vanish(A.Check)
            A.YESNOWindow = createActor(G.In_Window.Set[12], 320, 240, LAYER_CHECKTEXT)
            YESNO = 0
            AfterChois = 14
            BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
        end
        if BUTTON_TRIGBtime == 1 then
            vanish(A.Check)
            playSound(S.Cansel)
            YESNO = 0
            AfterChois = 4
        end
    end
    if TitleChois == 5 and AfterChois == 9 then
        Feedtime = Feedtime + 1
        addMover(A.Feedblack, -1, 1, MOVER_SETALPHA, Feedtime * 5)
        local r2_782 = Feedtime
        if r2_782 >= 51 then
            cls()
            if save.Lastmessage == 1 then
                changeScene("stage4s")
            elseif GoStage == 1 then
                changeScene("stage1")
            elseif GoStage == 2 then
                changeScene("stage2")
            elseif GoStage == 3 then
                changeScene("stage3")
            elseif GoStage == 4 then
                changeScene("stage4")
            elseif GoStage == 5 then
                changeScene("stage5")
            elseif GoStage == 6 then
                changeScene("stage6")
            elseif GoStage == 7 then
                changeScene("stage7")
            elseif GoStage == 8 then
                changeScene("stage8")
            elseif GoStage == 9 then
                changeScene("stage9")
            elseif GoStage == 10 then
                changeScene("stage10")
            elseif GoStage == 11 then
                changeScene("stage11")
            elseif GoStage == 12 then
                changeScene("stage12")
            elseif GoStage == 13 then
                changeScene("stage13")
            elseif GoStage == 14 then
                changeScene("stage14")
            elseif GoStage == 15 then
                changeScene("stage15")
            elseif GoStage == 16 then
                changeScene("stage16")
            elseif GoStage == 17 then
                changeScene("stage17")
            elseif GoStage == 18 then
                changeScene("stage18")
            elseif GoStage == 19 then
                changeScene("stage19")
            elseif GoStage == 20 then
                changeScene("stage20")
            elseif GoStage == 21 then
                changeScene("stage21")
            elseif GoStage == 22 then
                changeScene("stage22")
            elseif GoStage == 23 then
                changeScene("stage23")
            elseif GoStage == 24 then
                changeScene("stage24")
            elseif GoStage == 25 then
                changeScene("stage25")
            end
        end
    end
    if TitleChois == 5 and AfterChois == 10 then
        BUTTON_UPtime = getJoyPressCount(BUTTON_UP)
        if BUTTON_UPtime == 1 then
            playSound(S.Titleselect)
            if ChoisDeep3 == 1 then
                ChoisDeep3 = 14
                MoveBlueDeep3 = MoveBlueDeep3 + 325
            else
                ChoisDeep3 = ChoisDeep3 - 1
                MoveBlueDeep3 = MoveBlueDeep3 - 25
            end
        end
        BUTTON_DOWNtime = getJoyPressCount(BUTTON_DOWN)
        if BUTTON_DOWNtime == 1 then
            playSound(S.Titleselect)
            if ChoisDeep3 == 14 then
                ChoisDeep3 = 1
                MoveBlueDeep3 = MoveBlueDeep3 - 325
            else
                ChoisDeep3 = ChoisDeep3 + 1
                MoveBlueDeep3 = MoveBlueDeep3 + 25
            end
        end
        local r2_783 = MoveBlueDeep3
        if r2_783 > 0 then
            x = getX(A.Bar_Blue2)
            y = getY(A.Bar_Blue2)
            addMover(A.Bar_Blue2, -1, 1, MOVER_SETPOSITION, x, y + 12.5)
            MoveBlueDeep3 = MoveBlueDeep3 - 12.5
        end
        if MoveBlueDeep3 < 0 then
            x = getX(A.Bar_Blue2)
            y = getY(A.Bar_Blue2)
            addMover(A.Bar_Blue2, -1, 1, MOVER_SETPOSITION, x, y - 12.5)
            MoveBlueDeep3 = MoveBlueDeep3 + 12.5
        end
        if BUTTON_TRIGAtime == 1 then
            playSound(S.Diside)
            local r2_784 = replayfile_F[ChoisDeep3]
            if r2_784.Check == 1 then
                A.YESNOWindow = createActor(G.In_Window.Set[8], 320, 240, LAYER_CHECKTEXT)
                BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
                AfterChois = 11
            else
                AfterChois = 12
            end
        end
    end
    if TitleChois == 5 and AfterChois == 11 then
        if BUTTON_RIGHTtime == 1 or BUTTON_LEFTtime == 1 then
            playSound(S.Titleselect)
            if YESNO == 0 then
                YESNO = 1
                local r2_785 = MOVER_SETFACE
                addMover(A.YESNOWindow, -1, 1, r2_785, G.In_Window.Set[9])
            else
                YESNO = 0
                local r2_786 = MOVER_SETFACE
                addMover(A.YESNOWindow, -1, 1, r2_786, G.In_Window.Set[8])
            end
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 0 then
            playSound(S.Diside)
            vanish(A.YESNOWindow)
            AfterChois = 12
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 1 then
            vanish(A.YESNOWindow)
            playSound(S.Cansel)
            YESNO = 0
            ChoisDeep3 = 1
            MoveBlueDeep3 = 0
            vanish(A.Bar_Blue2)
            AfterChois = 4
        end
        if BUTTON_TRIGBtime == 1 then
            vanish(A.YESNOWindow)
            playSound(S.Cansel)
            YESNO = 0
            ChoisDeep3 = 1
            MoveBlueDeep3 = 0
            vanish(A.Bar_Blue2)
            AfterChois = 4
        end
    end
    if TitleChois == 5 and AfterChois == 12 then
        replayfile_F[ChoisDeep3] = replayfile_A[ChoisDeep1]
        replay = replayfile_A[ChoisDeep1]
        favorite = serialize(replay)
        if ChoisDeep3 == 1 then
            saveFile("replay/favorite1", favorite)
        elseif ChoisDeep3 == 2 then
            saveFile("replay/favorite2", favorite)
        elseif ChoisDeep3 == 3 then
            saveFile("replay/favorite3", favorite)
        elseif ChoisDeep3 == 4 then
            saveFile("replay/favorite4", favorite)
        elseif ChoisDeep3 == 5 then
            saveFile("replay/favorite5", favorite)
        elseif ChoisDeep3 == 6 then
            saveFile("replay/favorite6", favorite)
        elseif ChoisDeep3 == 7 then
            saveFile("replay/favorite7", favorite)
        elseif ChoisDeep3 == 8 then
            saveFile("replay/favorite8", favorite)
        elseif ChoisDeep3 == 9 then
            saveFile("replay/favorite9", favorite)
        elseif ChoisDeep3 == 10 then
            saveFile("replay/favorite10", favorite)
        elseif ChoisDeep3 == 11 then
            saveFile("replay/favorite11", favorite)
        elseif ChoisDeep3 == 12 then
            saveFile("replay/favorite12", favorite)
        elseif ChoisDeep3 == 13 then
            saveFile("replay/favorite13", favorite)
        elseif ChoisDeep3 == 14 then
            saveFile("replay/favorite14", favorite)
        end
        if isAlive(A.RightNo_A[ChoisDeep3]) == true then
            vanish(A.RightNo_A[ChoisDeep3])
            vanish(A.RightNo_B[ChoisDeep3])
            vanish(A.RightStage[ChoisDeep3])
            vanish(A.RightStage_A[ChoisDeep3])
            vanish(A.RightStage_B[ChoisDeep3])
            if isAlive(A.RightStage_C[ChoisDeep3]) == true then
                vanish(A.RightStage_C[ChoisDeep3])
            end
            vanish(A.RightTime[ChoisDeep3])
        end
        num_separate(ChoisDeep3)
        A.RightNo_A[ChoisDeep3] = createActor(G.In_Text.Set[11 + PLACE[2]], 355, 80 + 25 * (ChoisDeep3 - 1), LAYER_TEXT)
        A.RightNo_B[ChoisDeep3] = createActor(G.In_Text.Set[11 + PLACE[1]], 365, 80 + 25 * (ChoisDeep3 - 1), LAYER_TEXT)
        A.RightStage[ChoisDeep3] = createActor(G.In_Text.Set[10], 420, 81 + 25 * (ChoisDeep3 - 1), LAYER_TEXT)
        stage_separate(replay.Demo_Stage)
        A.RightStage_A[ChoisDeep3] = createActor(G.In_Text.Set[11 + PLACE[2]], 442, 80 + 25 * (ChoisDeep3 - 1), LAYER_TEXT)
        A.RightStage_B[ChoisDeep3] = createActor(G.In_Text.Set[11 + PLACE[1]], 452, 80 + 25 * (ChoisDeep3 - 1), LAYER_TEXT)
        local r2_787 = replay.Demo_Stage
        if r2_787 >= 17 then
            A.RightStage_C[ChoisDeep3] = createActor(G.In_Text.Set[24], 462, 80 + 25 * (ChoisDeep3 - 1), LAYER_TEXT)
        end
        drawAATextToGraphic(G.replaytime[ChoisDeep3 + 14], FONT_TEXT, 0, 0, replay.time, 255, 255, 255, 255, false)
        A.RightTime[ChoisDeep3] = createActor(G.replaytime[ChoisDeep3 + 14], 560, 85 + 25 * (ChoisDeep3 - 1), LAYER_TEXT)
        YESNO = 0
        ChoisDeep3 = 1
        MoveBlueDeep3 = 0
        vanish(A.Bar_Blue2)
        AfterChois = 4
    end
    if TitleChois == 5 and AfterChois == 13 then
        if BUTTON_UPtime == 1 or BUTTON_DOWNtime == 1 then
            playSound(S.Titleselect)
            if YESNO == 0 then
                YESNO = 1
                local r2_788 = MOVER_SETFACE
                addMover(A.Check, -1, 1, r2_788, G.In_Command.Replay[12])
            else
                YESNO = 0
                local r2_789 = MOVER_SETFACE
                addMover(A.Check, -1, 1, r2_789, G.In_Command.Replay[11])
            end
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 0 then
            Demoplay = 1
            replay = replayfile_F[ChoisDeep1]
            save = replay.Savedata
            GoStage = replay.Demo_Stage
            A.Feedblack = createActor(G.Ef_Black, 320, 240, LAYER_FEED)
            addMover(A.Feedblack, -1, 1, MOVER_SETALPHA, 0)
            addMover(A.Feedblack, -1, 1, MOVER_SETZOOM, 64, 48)
            playSound(S.Diside)
            AfterChois = 9
            Feedtime = 1
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 1 then
            playSound(S.Diside)
            vanish(A.Check)
            A.YESNOWindow = createActor(G.In_Window.Set[12], 320, 240, LAYER_CHECKTEXT)
            YESNO = 0
            AfterChois = 16
            BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
        end
        if BUTTON_TRIGBtime == 1 then
            vanish(A.Check)
            playSound(S.Cansel)
            YESNO = 0
            AfterChois = 4
        end
    end
    if TitleChois == 5 and AfterChois == 14 then
        if BUTTON_RIGHTtime == 1 or BUTTON_LEFTtime == 1 then
            playSound(S.Titleselect)
            if YESNO == 0 then
                YESNO = 1
                local r2_790 = MOVER_SETFACE
                addMover(A.YESNOWindow, -1, 1, r2_790, G.In_Window.Set[13])
            else
                YESNO = 0
                local r2_791 = MOVER_SETFACE
                addMover(A.YESNOWindow, -1, 1, r2_791, G.In_Window.Set[12])
            end
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 0 then
            playSound(S.Damage)
            vanish(A.YESNOWindow)
            YESNO = 0
            AfterChois = 15
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 1 then
            vanish(A.YESNOWindow)
            playSound(S.Cansel)
            YESNO = 0
            AfterChois = 4
        end
        if BUTTON_TRIGBtime == 1 then
            vanish(A.YESNOWindow)
            playSound(S.Cansel)
            YESNO = 0
            AfterChois = 4
        end
    end
    if TitleChois == 5 and AfterChois == 15 then
        replay = {}
        auto = serialize(replay)
        local r2_792 = replayfile_A[ChoisDeep1]
        r2_792.Check = 0
        if ChoisDeep1 == 1 then
            saveFile("replay/auto1", auto)
        elseif ChoisDeep1 == 2 then
            saveFile("replay/auto2", auto)
        elseif ChoisDeep1 == 3 then
            saveFile("replay/auto3", auto)
        elseif ChoisDeep1 == 4 then
            saveFile("replay/auto4", auto)
        elseif ChoisDeep1 == 5 then
            saveFile("replay/auto5", auto)
        elseif ChoisDeep1 == 6 then
            saveFile("replay/auto6", auto)
        elseif ChoisDeep1 == 7 then
            saveFile("replay/auto7", auto)
        elseif ChoisDeep1 == 8 then
            saveFile("replay/auto8", auto)
        elseif ChoisDeep1 == 9 then
            saveFile("replay/auto9", auto)
        elseif ChoisDeep1 == 10 then
            saveFile("replay/auto10", auto)
        elseif ChoisDeep1 == 11 then
            saveFile("replay/auto11", auto)
        elseif ChoisDeep1 == 12 then
            saveFile("replay/auto12", auto)
        elseif ChoisDeep1 == 13 then
            saveFile("replay/auto13", auto)
        elseif ChoisDeep1 == 14 then
            saveFile("replay/auto14", auto)
        end
        if isAlive(A.LeftNo_A[ChoisDeep1]) == true then
            vanish(A.LeftNo_A[ChoisDeep1])
            vanish(A.LeftNo_B[ChoisDeep1])
            vanish(A.LeftStage[ChoisDeep1])
            vanish(A.LeftStage_A[ChoisDeep1])
            vanish(A.LeftStage_B[ChoisDeep1])
            if isAlive(A.LeftStage_C[ChoisDeep1]) == true then
                vanish(A.LeftStage_C[ChoisDeep1])
            end
            vanish(A.LeftTime[ChoisDeep1])
        end
        if ChoisDeep1 == replaynew then
            vanish(A.New)
        end
        AfterChois = 4
    end
    if TitleChois == 5 and AfterChois == 16 then
        if BUTTON_RIGHTtime == 1 or BUTTON_LEFTtime == 1 then
            playSound(S.Titleselect)
            if YESNO == 0 then
                YESNO = 1
                local r2_793 = MOVER_SETFACE
                addMover(A.YESNOWindow, -1, 1, r2_793, G.In_Window.Set[13])
            else
                YESNO = 0
                local r2_794 = MOVER_SETFACE
                addMover(A.YESNOWindow, -1, 1, r2_794, G.In_Window.Set[12])
            end
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 0 then
            playSound(S.Damage)
            vanish(A.YESNOWindow)
            YESNO = 0
            AfterChois = 17
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 1 then
            vanish(A.YESNOWindow)
            playSound(S.Cansel)
            YESNO = 0
            AfterChois = 4
        end
        if BUTTON_TRIGBtime == 1 then
            vanish(A.YESNOWindow)
            playSound(S.Cansel)
            YESNO = 0
            AfterChois = 4
        end
    end
    if TitleChois == 5 and AfterChois == 17 then
        replay = {}
        favorite = serialize(replay)
        local r2_795 = replayfile_F[ChoisDeep1]
        r2_795.Check = 0
        if ChoisDeep1 == 1 then
            saveFile("replay/favorite1", favorite)
        elseif ChoisDeep1 == 2 then
            saveFile("replay/favorite2", favorite)
        elseif ChoisDeep1 == 3 then
            saveFile("replay/favorite3", favorite)
        elseif ChoisDeep1 == 4 then
            saveFile("replay/favorite4", favorite)
        elseif ChoisDeep1 == 5 then
            saveFile("replay/favorite5", favorite)
        elseif ChoisDeep1 == 6 then
            saveFile("replay/favorite6", favorite)
        elseif ChoisDeep1 == 7 then
            saveFile("replay/favorite7", favorite)
        elseif ChoisDeep1 == 8 then
            saveFile("replay/favorite8", favorite)
        elseif ChoisDeep1 == 9 then
            saveFile("replay/favorite9", favorite)
        elseif ChoisDeep1 == 10 then
            saveFile("replay/favorite10", favorite)
        elseif ChoisDeep1 == 11 then
            saveFile("replay/favorite11", favorite)
        elseif ChoisDeep1 == 12 then
            saveFile("replay/favorite12", favorite)
        elseif ChoisDeep1 == 13 then
            saveFile("replay/favorite13", favorite)
        elseif ChoisDeep1 == 14 then
            saveFile("replay/favorite14", favorite)
        end
        if isAlive(A.RightNo_A[ChoisDeep1]) == true then
            vanish(A.RightNo_A[ChoisDeep1])
            vanish(A.RightNo_B[ChoisDeep1])
            vanish(A.RightStage[ChoisDeep1])
            vanish(A.RightStage_A[ChoisDeep1])
            vanish(A.RightStage_B[ChoisDeep1])
            if isAlive(A.RightStage_C[ChoisDeep1]) == true then
                vanish(A.RightStage_C[ChoisDeep1])
            end
            vanish(A.RightTime[ChoisDeep1])
        end
        AfterChois = 4
    end
    if TitleChois == 5 and AfterChois == 6 and ChoisTime < 25 then
        ChoisTime = ChoisTime + 1
        y = getY(A.Bar_Blue_M)
        Lx = getX(A.Bar_5Left)
        Ly = getY(A.Bar_5Left)
        Cx = getX(A.Bar_5Center)
        Cy = getY(A.Bar_5Center)
        Rx = getX(A.Bar_5Right)
        Ry = getY(A.Bar_5Right)
        Sx = getX(A.Replay)
        Sy = getY(A.Replay)
        Mx = getX(A.Replay_Memo)
        My = getY(A.Replay_Memo)
        addMover(A.Bar_Blue_M, -1, 1, MOVER_SETPOSITION, 320, y + 11.2)
        addMover(A.Bar_5Left, -1, 1, MOVER_SETPOSITION, Lx, Ly + 11.2)
        addMover(A.Bar_5Center, -1, 1, MOVER_SETPOSITION, Cx, Cy + 11.2)
        addMover(A.Bar_5Right, -1, 1, MOVER_SETPOSITION, Rx, Ry + 11.2)
        addMover(A.Replay, -1, 1, MOVER_SETPOSITION, Sx, Sy + 11.2)
        addMover(A.Replay_Memo, -1, 1, MOVER_SETPOSITION, Mx, My + 11.2)
        addMover(A.Bar_1Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_1Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_1Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Stageselect, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_2Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_2Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_2Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Setting, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_3Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_3Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_3Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Save, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_4Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_4Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_4Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Load, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_6Left, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_6Center, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Bar_6Right, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.Title, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
        addMover(A.LeftWindow, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.RightWindow, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.BackReplay, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.Bar_Blue, -1, 1, MOVER_SETALPHA, 255 - ChoisTime * 10)
        addMover(A.Bg_Intermission, -1, 1, MOVER_SETALPHA, ChoisTime * 10)
    end
    if TitleChois == 5 and AfterChois == 6 and ChoisTime >= 25 then
        vanish(A.LeftWindow)
        vanish(A.RightWindow)
        vanish(A.BackReplay)
        vanish(A.Bar_Blue)
        ChoisDeep1 = 1
        ChoisDeep1Former = 1
        AfterChois = 0
        MoveBlueDeep1 = 0
        ChoisTime = 0
        timer = 0
    end
    if TitleChois == 6 and AfterChois == 2 then
        BUTTON_RIGHTtime = getJoyPressCount(BUTTON_RIGHT)
        BUTTON_LEFTtime = getJoyPressCount(BUTTON_LEFT)
        if (BUTTON_RIGHTtime == 1 or BUTTON_LEFTtime == 1) and Feedtime == 0 then
            playSound(S.Titleselect)
            if YESNO == 0 then
                YESNO = 1
                local r2_796 = MOVER_SETFACE
                addMover(A.YESNOWindow, -1, 1, r2_796, G.In_Window.Set[7])
            else
                YESNO = 0
                local r2_797 = MOVER_SETFACE
                addMover(A.YESNOWindow, -1, 1, r2_797, G.In_Window.Set[6])
            end
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 0 and Feedtime == 0 then
            playSound(S.Diside)
            Feedtime = 1
            A.Feedblack = createActor(G.Ef_Black, 320, 240, LAYER_FEED)
            addMover(A.Feedblack, -1, 1, MOVER_SETALPHA, 0)
            addMover(A.Feedblack, -1, 1, MOVER_SETZOOM, 64, 48)
        end
        local r2_798 = Feedtime
        if r2_798 >= 1 then
            Feedtime = Feedtime + 1
            addMover(A.Feedblack, -1, 1, MOVER_SETALPHA, Feedtime * 5)
        end
        local r2_799 = Feedtime
        if r2_799 >= 51 then
            cls()
            Clarino_DEAD = 0
            StageClear = 0
            GoStage = 0
            changeScene("startpara")
        end
        if BUTTON_TRIGBtime == 1 and Feedtime == 0 then
            vanish(A.YESNOWindow)
            playSound(S.Cansel)
            AfterChois = 0
            YESNO = 0
            ChoisDeep1 = 1
            ChoisDeep1Former = 1
            AfterChois = 0
            MoveBlueDeep1 = 0
            ChoisTime = 0
            timer = 0
        end
        if BUTTON_TRIGAtime == 1 and YESNO == 1 and Feedtime == 0 then
            BUTTON_TRIGAtime = BUTTON_TRIGAtime + 1
            vanish(A.YESNOWindow)
            playSound(S.Cansel)
            AfterChois = 0
            YESNO = 0
        end
    end
end

-- line 6542-6544
-- proto#3 params=0 locals=0 upvalues=0 vararg=false
function intermission_OnClose()

end
