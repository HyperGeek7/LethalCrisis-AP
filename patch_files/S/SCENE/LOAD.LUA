-- file: <unknown>
-- dialect: lua5.1
-- encoding: Shift_JIS
-- decompiled by unluac-rs

-- line 1-38
-- proto#1 params=0 locals=14 upvalues=0 vararg=false
function load_OnStart()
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
    TitleChois = 4
    AfterChois = 2
    timer = 0
    ChoisDeep1 = savesys.RecSaveDataNo
    MoveBlueDeep1 = 0
    ChoisTime = 0
    YESNO = 0
    A.Bg_Keyconfig = createActor(G.Bg_Load, 320, 240, LAYER_BG)
    A.Bar_Blue_M = createActor(G.In_Bar.Blue_M, 320, 20, LAYER_BAR_BLUE)
    A.Circle = createActor(G.Ef_Ring_Circuit.base, -100, 120, 0, 0, LAYER_CIRCLE)
    addMover(A.Circle, -1, 1, MOVER_SETCOLOR, 0, 200, 255)
    A.Bar_4Left = createActor(G.In_Bar.L_Left_Gray, 250, 30, LAYER_TITLEBAR)
    A.Bar_4Center = createActor(G.In_Bar.L_Center_Gray, 280, 30, LAYER_TITLEBAR)
    A.Bar_4Right = createActor(G.In_Bar.L_Right_Gray, 310, 30, LAYER_TITLEBAR)
    addMover(A.Bar_4Left, -1, 1, MOVER_SETZOOM, 31, 1)
    addMover(A.Bar_4Right, -1, 1, MOVER_SETZOOM, 50, 1)
    A.Load = createActor(G.In_Text.Set[8], 250, 25, LAYER_TITLETEXT)
    A.Load_Memo = createActor(G.In_Text.Set[36], 445, 20, LAYER_TITLETEXT)
    ON_LOAD = true
end

-- line 40-600
-- proto#2 params=0 locals=323 upvalues=0 vararg=false
function load_OnStep()
    keyset()
    addMover(A.Circle, -1, 1, MOVER_TURN, 0.1)
    if TitleChois == 4 and AfterChois == 2 then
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
        local r2_0 = timer
        if r2_0 >= 14 then
            if save1.Check == 1 then
                A.file01 = createActor(G.In_Text.Set[44], 170, 83, LAYER_TEXT)
                A.text01 = createActor(G.In_Text.Set[85], 300, 140, LAYER_TEXT)
                if save1.Clearstage <= 9 then
                    A.Cla01 = createActor(G.In_Text.Set[98], 450, 120, LAYER_TEXT)
                    addMover(A.Cla01, -1, 1, MOVER_SETZOOM, -1, 1)
                else
                    local r2_1 = save1.Clearstage
                    if r2_1 >= 10 and save1.Cleargame == 0 then
                        A.Cla01 = createActor(G.In_Text.Set[99], 450, 120, LAYER_TEXT)
                        addMover(A.Cla01, -1, 1, MOVER_SETZOOM, -1, 1)
                    else
                        A.Cla01 = createActor(G.In_Text.Set[98], 430, 120, LAYER_TEXT)
                        A.Cla01B = createActor(G.In_Text.Set[99], 490, 120, LAYER_TEXT)
                        addMover(A.Cla01, -1, 1, MOVER_SETZOOM, -1, 1)
                        addMover(A.Cla01B, -1, 1, MOVER_SETZOOM, -1, 1)
                    end
                end
                local r2_2 = save1.Clearstage
                STAGE_1A = r2_2 % 10
                local r2_3 = save1.Clearstage
                STAGE_1B = (r2_3 - STAGE_1A) / 10 % 10
                A.STAGE_1A = createActor(G.In_Text.Set[86 + STAGE_1A], 270, 106, LAYER_TEXT)
                A.STAGE_1B = createActor(G.In_Text.Set[86 + STAGE_1B], 255, 106, LAYER_TEXT)
                if STAGE_1B == 0 then
                    local r2_4 = MOVER_SETFACE
                    addMover(A.STAGE_1B, -1, 1, r2_4, G.In_Text.Set[79])
                    addMover(A.STAGE_1A, -1, 1, MOVER_SETPOSITION, 255, 106)
                end
                local r2_5 = save1.Clearmission
                MISSION_1A = r2_5 % 10
                local r2_6 = save1.Clearmission
                MISSION_1B = (r2_6 - MISSION_1A) / 10 % 10
                local r2_7 = save1.Clearmission
                MISSION_1C = (r2_7 - MISSION_1A - MISSION_1B * 10) / 100 % 10
                A.MISSION_1A = createActor(G.In_Text.Set[86 + MISSION_1A], 285, 129, LAYER_TEXT)
                A.MISSION_1B = createActor(G.In_Text.Set[86 + MISSION_1B], 270, 129, LAYER_TEXT)
                A.MISSION_1C = createActor(G.In_Text.Set[86 + MISSION_1C], 255, 129, LAYER_TEXT)
                if MISSION_1C == 0 then
                    local r2_8 = MOVER_SETFACE
                    addMover(A.MISSION_1C, -1, 1, r2_8, G.In_Text.Set[79])
                    addMover(A.MISSION_1B, -1, 1, MOVER_SETPOSITION, 255, 129)
                    addMover(A.MISSION_1A, -1, 1, MOVER_SETPOSITION, 270, 129)
                    if MISSION_1B == 0 then
                        local r2_9 = MOVER_SETFACE
                        addMover(A.MISSION_1B, -1, 1, r2_9, G.In_Text.Set[79])
                        addMover(A.MISSION_1A, -1, 1, MOVER_SETPOSITION, 255, 129)
                    end
                end
                local r2_10 = save1.TotalTime
                TIME_1CON = r2_10 % 60
                local r2_11 = save1.TotalTime
                TIME_1A = (r2_11 - TIME_1CON) / 60 % 10
                local r2_12 = save1.TotalTime
                TIME_1B = (r2_12 - TIME_1CON - TIME_1A * 60) / 600 % 6
                local r2_13 = save1.TotalTime
                TIME_1C = (r2_13 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600) / 3600 % 10
                local r2_14 = save1.TotalTime
                TIME_1D = (r2_14 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600 - TIME_1C * 3600) / 36000 % 6
                local r2_15 = save1.TotalTime
                TIME_1E = (r2_15 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600 - TIME_1C * 3600 - TIME_1D * 36000) / 216000 % 10
                local r2_16 = save1.TotalTime
                TIME_1F = (r2_16 - TIME_1CON - TIME_1A * 60 - TIME_1B * 600 - TIME_1C * 3600 - TIME_1D * 36000 - TIME_1E * 216000) / 2160000 % 10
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
                for r2_17 = 1, 8 do
                    A.SCORE_1[1] = createActor(G.In_Text.Set[86 + PLACE[r2_17]], 390 - 15 * r2_17, 175, LAYER_TEXT)
                end
                num_separate(save1.Tasseiritu)
                A.CLEAR_1 = {}
                for r2_18 = 1, 3 do
                    A.CLEAR_1[r2_18] = createActor(G.In_Text.Set[86 + PLACE[r2_18]], 525 - 15 * r2_18, 175, LAYER_TEXT)
                end
                A.CLEAR_1PA = createActor(G.In_Text.Set[97], 525, 175, LAYER_TEXT)
                if PLACE[3] == 0 then
                    local r2_19 = MOVER_SETFACE
                    addMover(A.CLEAR_1[3], -1, 1, r2_19, G.In_Text.Set[79])
                    addMover(A.CLEAR_1[2], -1, 1, MOVER_SETPOSITION, 480, 175)
                    addMover(A.CLEAR_1[1], -1, 1, MOVER_SETPOSITION, 495, 175)
                    addMover(A.CLEAR_1PA, -1, 1, MOVER_SETPOSITION, 510, 175)
                    if PLACE[2] == 0 then
                        local r2_20 = MOVER_SETFACE
                        addMover(A.CLEAR_1[2], -1, 1, r2_20, G.In_Text.Set[79])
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
                    local r2_21 = save2.Clearstage
                    if r2_21 >= 10 and save2.Cleargame == 0 then
                        A.Cla02 = createActor(G.In_Text.Set[99], 450, 260, LAYER_TEXT)
                        addMover(A.Cla02, -1, 1, MOVER_SETZOOM, -1, 1)
                    else
                        A.Cla02 = createActor(G.In_Text.Set[98], 430, 260, LAYER_TEXT)
                        A.Cla02B = createActor(G.In_Text.Set[99], 490, 260, LAYER_TEXT)
                        addMover(A.Cla02, -1, 1, MOVER_SETZOOM, -1, 1)
                        addMover(A.Cla02B, -1, 1, MOVER_SETZOOM, -1, 1)
                    end
                end
                local r2_22 = save2.Clearstage
                STAGE_2A = r2_22 % 10
                local r2_23 = save2.Clearstage
                STAGE_2B = (r2_23 - STAGE_2A) / 10 % 10
                A.STAGE_2A = createActor(G.In_Text.Set[86 + STAGE_2A], 270, 246, LAYER_TEXT)
                A.STAGE_2B = createActor(G.In_Text.Set[86 + STAGE_2B], 255, 246, LAYER_TEXT)
                if STAGE_2B == 0 then
                    local r2_24 = MOVER_SETFACE
                    addMover(A.STAGE_2B, -1, 1, r2_24, G.In_Text.Set[79])
                    addMover(A.STAGE_2A, -1, 1, MOVER_SETPOSITION, 255, 246)
                end
                local r2_25 = save2.Clearmission
                MISSION_2A = r2_25 % 10
                local r2_26 = save2.Clearmission
                MISSION_2B = (r2_26 - MISSION_2A) / 10 % 10
                local r2_27 = save2.Clearmission
                MISSION_2C = (r2_27 - MISSION_2A - MISSION_2B * 10) / 100 % 10
                A.MISSION_2A = createActor(G.In_Text.Set[86 + MISSION_2A], 285, 269, LAYER_TEXT)
                A.MISSION_2B = createActor(G.In_Text.Set[86 + MISSION_2B], 270, 269, LAYER_TEXT)
                A.MISSION_2C = createActor(G.In_Text.Set[86 + MISSION_2C], 255, 269, LAYER_TEXT)
                if MISSION_2C == 0 then
                    local r2_28 = MOVER_SETFACE
                    addMover(A.MISSION_2C, -1, 1, r2_28, G.In_Text.Set[79])
                    addMover(A.MISSION_2B, -1, 1, MOVER_SETPOSITION, 255, 269)
                    addMover(A.MISSION_2A, -1, 1, MOVER_SETPOSITION, 270, 269)
                    if MISSION_2B == 0 then
                        local r2_29 = MOVER_SETFACE
                        addMover(A.MISSION_2B, -1, 1, r2_29, G.In_Text.Set[79])
                        addMover(A.MISSION_2A, -1, 1, MOVER_SETPOSITION, 255, 269)
                    end
                end
                local r2_30 = save2.TotalTime
                TIME_2CON = r2_30 % 60
                local r2_31 = save2.TotalTime
                TIME_2A = (r2_31 - TIME_2CON) / 60 % 10
                local r2_32 = save2.TotalTime
                TIME_2B = (r2_32 - TIME_2CON - TIME_2A * 60) / 600 % 6
                local r2_33 = save2.TotalTime
                TIME_2C = (r2_33 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600) / 3600 % 10
                local r2_34 = save2.TotalTime
                TIME_2D = (r2_34 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600 - TIME_2C * 3600) / 36000 % 6
                local r2_35 = save2.TotalTime
                TIME_2E = (r2_35 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600 - TIME_2C * 3600 - TIME_2D * 36000) / 216000 % 10
                local r2_36 = save2.TotalTime
                TIME_2F = (r2_36 - TIME_2CON - TIME_2A * 60 - TIME_2B * 600 - TIME_2C * 3600 - TIME_2D * 36000 - TIME_2E * 216000) / 2160000 % 10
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
                for r2_37 = 1, 8 do
                    A.SCORE_2[r2_37] = createActor(G.In_Text.Set[86 + PLACE[r2_37]], 390 - 15 * r2_37, 315, LAYER_TEXT)
                end
                num_separate(save2.Tasseiritu)
                A.CLEAR_2 = {}
                for r2_38 = 1, 3 do
                    A.CLEAR_2[r2_38] = createActor(G.In_Text.Set[86 + PLACE[r2_38]], 525 - 15 * r2_38, 315, LAYER_TEXT)
                end
                A.CLEAR_2PA = createActor(G.In_Text.Set[97], 525, 315, LAYER_TEXT)
                if PLACE[3] == 0 then
                    local r2_39 = MOVER_SETFACE
                    addMover(A.CLEAR_2[3], -1, 1, r2_39, G.In_Text.Set[79])
                    addMover(A.CLEAR_2[2], -1, 1, MOVER_SETPOSITION, 480, 315)
                    addMover(A.CLEAR_2[1], -1, 1, MOVER_SETPOSITION, 495, 315)
                    addMover(A.CLEAR_2PA, -1, 1, MOVER_SETPOSITION, 510, 315)
                    if PLACE[2] == 0 then
                        local r2_40 = MOVER_SETFACE
                        addMover(A.CLEAR_2[2], -1, 1, r2_40, G.In_Text.Set[79])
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
                    local r2_41 = save3.Clearstage
                    if r2_41 >= 10 and save3.Cleargame == 0 then
                        A.Cla03 = createActor(G.In_Text.Set[99], 450, 400, LAYER_TEXT)
                        addMover(A.Cla03, -1, 1, MOVER_SETZOOM, -1, 1)
                    else
                        A.Cla03 = createActor(G.In_Text.Set[98], 430, 400, LAYER_TEXT)
                        A.Cla03B = createActor(G.In_Text.Set[99], 490, 400, LAYER_TEXT)
                        addMover(A.Cla03, -1, 1, MOVER_SETZOOM, -1, 1)
                        addMover(A.Cla03B, -1, 1, MOVER_SETZOOM, -1, 1)
                    end
                end
                local r2_42 = save3.Clearstage
                STAGE_3A = r2_42 % 10
                local r2_43 = save3.Clearstage
                STAGE_3B = (r2_43 - STAGE_3A) / 10 % 10
                A.STAGE_3A = createActor(G.In_Text.Set[86 + STAGE_3A], 270, 386, LAYER_TEXT)
                A.STAGE_3B = createActor(G.In_Text.Set[86 + STAGE_3B], 255, 386, LAYER_TEXT)
                if STAGE_3B == 0 then
                    local r2_44 = MOVER_SETFACE
                    addMover(A.STAGE_3B, -1, 1, r2_44, G.In_Text.Set[79])
                    addMover(A.STAGE_3A, -1, 1, MOVER_SETPOSITION, 255, 386)
                end
                local r2_45 = save3.Clearmission
                MISSION_3A = r2_45 % 10
                local r2_46 = save3.Clearmission
                MISSION_3B = (r2_46 - MISSION_3A) / 10 % 10
                local r2_47 = save3.Clearmission
                MISSION_3C = (r2_47 - MISSION_3A - MISSION_3B * 10) / 100 % 10
                A.MISSION_3A = createActor(G.In_Text.Set[86 + MISSION_3A], 285, 409, LAYER_TEXT)
                A.MISSION_3B = createActor(G.In_Text.Set[86 + MISSION_3B], 270, 409, LAYER_TEXT)
                A.MISSION_3C = createActor(G.In_Text.Set[86 + MISSION_3C], 255, 409, LAYER_TEXT)
                if MISSION_3C == 0 then
                    local r2_48 = MOVER_SETFACE
                    addMover(A.MISSION_3C, -1, 1, r2_48, G.In_Text.Set[79])
                    addMover(A.MISSION_3B, -1, 1, MOVER_SETPOSITION, 255, 409)
                    addMover(A.MISSION_3A, -1, 1, MOVER_SETPOSITION, 270, 409)
                    if MISSION_3B == 0 then
                        local r2_49 = MOVER_SETFACE
                        addMover(A.MISSION_3B, -1, 1, r2_49, G.In_Text.Set[79])
                        addMover(A.MISSION_3A, -1, 1, MOVER_SETPOSITION, 255, 409)
                    end
                end
                local r2_50 = save3.TotalTime
                TIME_3CON = r2_50 % 60
                local r2_51 = save3.TotalTime
                TIME_3A = (r2_51 - TIME_3CON) / 60 % 10
                local r2_52 = save3.TotalTime
                TIME_3B = (r2_52 - TIME_3CON - TIME_3A * 60) / 600 % 6
                local r2_53 = save3.TotalTime
                TIME_3C = (r2_53 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600) / 3600 % 10
                local r2_54 = save3.TotalTime
                TIME_3D = (r2_54 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600 - TIME_3C * 3600) / 36000 % 6
                local r2_55 = save3.TotalTime
                TIME_3E = (r2_55 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600 - TIME_3C * 3600 - TIME_3D * 36000) / 216000 % 10
                local r2_56 = save3.TotalTime
                TIME_3F = (r2_56 - TIME_3CON - TIME_3A * 60 - TIME_3B * 600 - TIME_3C * 3600 - TIME_3D * 36000 - TIME_3E * 216000) / 2160000 % 10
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
                for r2_57 = 1, 8 do
                    A.SCORE_3[r2_57] = createActor(G.In_Text.Set[86 + PLACE[r2_57]], 390 - 15 * r2_57, 455, LAYER_TEXT)
                end
                num_separate(save3.Tasseiritu)
                A.CLEAR_3 = {}
                for r2_58 = 1, 3 do
                    A.CLEAR_3[r2_58] = createActor(G.In_Text.Set[86 + PLACE[r2_58]], 525 - 15 * r2_58, 455, LAYER_TEXT)
                end
                A.CLEAR_3PA = createActor(G.In_Text.Set[97], 525, 455, LAYER_TEXT)
                if PLACE[3] == 0 then
                    local r2_59 = MOVER_SETFACE
                    addMover(A.CLEAR_3[3], -1, 1, r2_59, G.In_Text.Set[79])
                    addMover(A.CLEAR_3[2], -1, 1, MOVER_SETPOSITION, 480, 455)
                    addMover(A.CLEAR_3[1], -1, 1, MOVER_SETPOSITION, 495, 455)
                    addMover(A.CLEAR_3PA, -1, 1, MOVER_SETPOSITION, 510, 455)
                    if PLACE[2] == 0 then
                        local r2_60 = MOVER_SETFACE
                        addMover(A.CLEAR_3[2], -1, 1, r2_60, G.In_Text.Set[79])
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
        local r2_61 = MoveBlueDeep1
        if r2_61 > 0 then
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
            for r2_62, r2_63 in pairs(iLayerActors(LAYER_TEXT)) do
                vanish(r2_63)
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
                local r2_64 = MOVER_SETFACE
                addMover(A.YESNOWindow, -1, 1, r2_64, G.In_Window.Set[11])
            else
                YESNO = 0
                local r2_65 = MOVER_SETFACE
                addMover(A.YESNOWindow, -1, 1, r2_65, G.In_Window.Set[10])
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
        local r2_66 = serialize(savesys)
        saveFile("save/savesys", r2_66)
        ChoisDeep1 = 1
        AfterChois = 0
        ChoisTime = 0
        timer = 0
        cls()
        changeScene("intermission")
    end
    if TitleChois == 4 and AfterChois == 6 and ChoisTime < 25 then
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
    if TitleChois == 4 and AfterChois == 6 and ChoisTime >= 25 then
        ChoisDeep1 = 1
        AfterChois = 0
        ChoisTime = 0
        timer = 0
        cls()
        changeScene("title")
    end
end

-- line 602-605
-- proto#3 params=0 locals=0 upvalues=0 vararg=false
function load_OnClose()
    cls()
    ON_LOAD = false
end
