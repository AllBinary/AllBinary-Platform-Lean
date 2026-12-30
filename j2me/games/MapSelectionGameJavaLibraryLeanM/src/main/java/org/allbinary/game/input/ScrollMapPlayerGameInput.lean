-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ScrollMapPlayerGameInput

def jfields (this : JV) : JM JV := do
    JR.setField this "inputProcessorArray" (<- JR.newArray "L" 1 #[(<- JR.getField (<- JR.callStatic "InputFactory" "getInstance_0" #[]) "MAX")])
    JR.setField this "border" (JR.asI (JV.int 150))
    JR.setField this "isSingleKeyProcessing" (<- JR.cor (<- JR.call (<- JR.callStatic "Features" "getInstance_0" #[]) "isFeature_1" #[(<- JR.getField (<- JR.callStatic "InputFeatureFactory" "getInstance_0" #[]) "SINGLE_KEY_REPEAT_PRESS")]) (do pure (<- JR.call (<- JR.callStatic "Features" "getInstance_0" #[]) "isFeature_1" #[(<- JR.getField (<- JR.callStatic "InputFeatureFactory" "getInstance_0" #[]) "SINGLE_KEY_PRESS")])))
    JR.setField this "scrollMapEvent" (<- JR.new "ScrollMapEvent" #[this])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_move_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dx : JV := (JR.asI (JR.arg jargs 0))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 1))
    let mut l_terrainTiledLayer : JV := (<- JR.call (<- JR.getField this "geographicMapInterface") "getAllBinaryTiledLayer_0" #[])
    let _ := (<- JR.call l_terrainTiledLayer "moveDXY_2" #[(JR.neg l_dx), (JR.neg l_dy)])
    let _ := (<- JR.call (<- JR.getField this "scrollMapEvent") "setDxDy_2" #[(JR.neg l_dx), (JR.neg l_dy)])
    let _ := (<- JR.call (<- JR.callStatic "ScrollMapEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "scrollMapEvent")])
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "maxBottom" (JR.asI (<- JR.call this "getSpecialHeight_0" #[]))
    JR.setField this "maxRight" (JR.asI (<- JR.call this "getSpecialWidth_0" #[]))
    pure JV.null


def m_scrollMiddleX_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_terrainTiledLayer : JV := (<- JR.call (<- JR.getField this "geographicMapInterface") "getAllBinaryTiledLayer_0" #[])
    let mut l_displayInfo : JV := (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[])
    let _ := (<- JR.call this "move_2" #[(JR.neg (<- JR.call l_terrainTiledLayer "getXP_0" #[])), (JV.int 0)])
    if JR.truth (<- JR.lt (<- JR.call l_terrainTiledLayer "getWidth_0" #[]) (<- JR.call l_displayInfo "getLastWidth_0" #[])) then
        let mut l_diffX : JV := (JR.asI ((<- JR.shr ((<- JR.sub (<- JR.call l_displayInfo "getLastWidth_0" #[]) (<- JR.call l_terrainTiledLayer "getWidth_0" #[]))) (JV.int 1))))
        let _ := (<- JR.call this "move_2" #[(JR.neg l_diffX), (JV.int 0)])
        pure ()
    else
        let mut l_diffX : JV := (JR.asI ((<- JR.shr ((<- JR.sub (<- JR.call l_terrainTiledLayer "getWidth_0" #[]) (<- JR.call l_displayInfo "getLastWidth_0" #[]))) (JV.int 1))))
        let _ := (<- JR.call this "move_2" #[l_diffX, (JV.int 0)])
        pure ()
    pure JV.null


def m_scrollY_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anchor : JV := (JR.asI (JR.arg jargs 0))
    let mut l_terrainTiledLayer : JV := (<- JR.call (<- JR.getField this "geographicMapInterface") "getAllBinaryTiledLayer_0" #[])
    let mut l_displayInfo : JV := (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[])
    if JR.truth (<- JR.eq l_anchor (<- JR.getStatic "Graphics" "TOP")) then
        let _ := (<- JR.call (<- JR.getInherited this "ScrollMapPlayerGameInput" "logUtil") "putF_3" #[(JV.str "Top"), this, (JV.str "scrollY")])
        pure ()
    else
        if JR.truth (<- JR.eq l_anchor (<- JR.getStatic "Graphics" "BOTTOM")) then
            let _ := (<- JR.call (<- JR.getInherited this "ScrollMapPlayerGameInput" "logUtil") "putF_3" #[(JV.str "Bottom"), this, (JV.str "scrollY")])
            let mut l_diffY : JV := (JR.asI ((<- JR.sub (<- JR.call l_terrainTiledLayer "getHeight_0" #[]) (<- JR.call l_displayInfo "getLastHeight_0" #[]))))
            let _ := (<- JR.call this "move_2" #[(JV.int 0), l_diffY])
            pure ()
        else
            if JR.truth (<- JR.eq l_anchor (<- JR.getStatic "Graphics" "VCENTER")) then
                let _ := (<- JR.call (<- JR.getInherited this "ScrollMapPlayerGameInput" "logUtil") "putF_3" #[(JV.str "Center"), this, (JV.str "scrollY")])
                let mut l_diffY : JV := (JR.asI (<- JR.div ((<- JR.sub (<- JR.call l_terrainTiledLayer "getHeight_0" #[]) (<- JR.call l_displayInfo "getLastHeight_0" #[]))) (JV.int 2)))
                let _ := (<- JR.call this "move_2" #[(JV.int 0), l_diffY])
                pure ()
            else
                throw (<- JR.new "Exception" #[(JV.str "No Such Anchor Supported")])
    pure JV.null


def m_up_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_y : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.call (<- JR.getField this "geographicMapInterface") "getAllBinaryTiledLayer_0" #[]) "getYP_0" #[]) (JV.int 10)))
    if JR.truth (<- JR.call this "keepOnMapMinY_1" #[l_y]) then
        let _ := (<- JR.call this "move_2" #[(JV.int 0), (JV.int (-10))])
        pure ()
    pure JV.null


def m_down_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_y : JV := (JR.asI (<- JR.add (JR.neg (<- JR.call (<- JR.call (<- JR.getField this "geographicMapInterface") "getAllBinaryTiledLayer_0" #[]) "getYP_0" #[])) (JV.int 10)))
    if JR.truth (<- JR.call this "keepOnMapMaxY_1" #[l_y]) then
        let _ := (<- JR.call this "move_2" #[(JV.int 0), (JV.int 10)])
        pure ()
    pure JV.null


def m_right_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (<- JR.add (<- JR.call (<- JR.call (<- JR.getField this "geographicMapInterface") "getAllBinaryTiledLayer_0" #[]) "getYP_0" #[]) (JV.int 10)))
    if JR.truth (<- JR.call this "keepOnMapMinX_1" #[l_x]) then
        let _ := (<- JR.call this "move_2" #[(JV.int 10), (JV.int 0)])
        pure ()
    pure JV.null


def m_left_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (<- JR.sub (JR.neg (<- JR.call (<- JR.call (<- JR.getField this "geographicMapInterface") "getAllBinaryTiledLayer_0" #[]) "getYP_0" #[])) (JV.int 10)))
    if JR.truth (<- JR.call this "keepOnMapMaxX_1" #[l_x]) then
        let _ := (<- JR.call this "move_2" #[(JV.int (-10)), (JV.int 0)])
        pure ()
    pure JV.null


def m_initInputProcessors_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.aset (<- JR.getField this "inputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "UP") (<- JR.new "ScrollMapUpGameInputProcessor" #[this])
    JR.aset (<- JR.getField this "inputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "DOWN") (<- JR.new "ScrollMapDownGameInputProcessor" #[this])
    JR.aset (<- JR.getField this "inputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM9") (<- JR.new "ScrollMapRightGameInputProcessor" #[this])
    JR.aset (<- JR.getField this "inputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM7") (<- JR.new "ScrollMapLeftGameInputProcessor" #[this])
    let _ := (<- JR.callStatic "GameInputProcessorUtil" "init_1" #[(<- JR.getField this "inputProcessorArray")])
    pure JV.null


def m_processInputKey_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.aget (<- JR.getField this "inputProcessorArray") l_key) "processEvent_2" #[(<- JR.callStatic "AllBinaryGameLayerManager" "getNullInstance_0" #[]), (<- JR.getStatic "GameKeyEvent" "NONE")])
    pure JV.null


def m_processInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    try
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "inputList") "size_0" #[]))
        let mut l_key : JV := (JR.asI (JV.int 0))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_gameKeyEvent : JV := (<- JR.call (<- JR.getField this "inputList") "get_1" #[l_index])
                l_key := (JR.asI (<- JR.call l_gameKeyEvent "getKey_0" #[]))
                let _ := (<- JR.call this "processInputKey_1" #[l_key])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        if JR.truth (<- JR.getField this "isSingleKeyProcessing") then
            let _ := (<- JR.callInherited this "ScrollMapPlayerGameInput" "clear_0" #[])
            pure ()
        else
            let _ := (<- JR.callInherited this "ScrollMapPlayerGameInput" "update_0" #[])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getInherited this "ScrollMapPlayerGameInput" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "ScrollMapPlayerGameInput" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "ScrollMapPlayerGameInput" "gameInputStrings") "PROCESS_INPUT"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_getSpecialHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_terrainTiledLayer : JV := (<- JR.call (<- JR.getField this "geographicMapInterface") "getAllBinaryTiledLayer_0" #[])
    let mut l_displayInfo : JV := (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[])
    if JR.truth (<- JR.gt (<- JR.call l_terrainTiledLayer "getHeight_0" #[]) (<- JR.call l_displayInfo "getLastHeight_0" #[])) then
        return (JR.asI (<- JR.sub (<- JR.call l_terrainTiledLayer "getHeight_0" #[]) (<- JR.call l_displayInfo "getLastHeight_0" #[])))
    else
        return (JR.asI (<- JR.add (<- JR.sub (<- JR.call l_displayInfo "getLastHeight_0" #[]) (<- JR.call l_terrainTiledLayer "getHeight_0" #[])) (<- JR.call l_terrainTiledLayer "getCellHeight_0" #[])))
    pure JV.null


def m_getSpecialWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_terrainTiledLayer : JV := (<- JR.call (<- JR.getField this "geographicMapInterface") "getAllBinaryTiledLayer_0" #[])
    let mut l_displayInfo : JV := (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[])
    if JR.truth (<- JR.gt (<- JR.call l_terrainTiledLayer "getWidth_0" #[]) (<- JR.call l_displayInfo "getLastWidth_0" #[])) then
        return (JR.asI (<- JR.sub (<- JR.call l_terrainTiledLayer "getWidth_0" #[]) (<- JR.call l_displayInfo "getLastWidth_0" #[])))
    else
        return (JR.asI (<- JR.add (<- JR.sub (<- JR.call l_displayInfo "getLastWidth_0" #[]) (<- JR.call l_terrainTiledLayer "getWidth_0" #[])) (<- JR.call l_terrainTiledLayer "getCellWidth_0" #[])))
    pure JV.null


def m_keepOnMapMaxY_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_newY : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (<- JR.call (<- JR.call (<- JR.getField this "geographicMapInterface") "getAllBinaryTiledLayer_0" #[]) "getYP_0" #[]))
    if JR.truth (<- JR.gt l_y (<- JR.add (<- JR.getField this "maxBottom") (<- JR.getField this "border"))) then
        return (JV.bool false)
    else
        return (JV.bool true)
    pure JV.null


def m_keepOnMapMinY_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_newY : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (<- JR.call (<- JR.call (<- JR.getField this "geographicMapInterface") "getAllBinaryTiledLayer_0" #[]) "getYP_0" #[]))
    if JR.truth (<- JR.lt l_y (JR.neg (<- JR.getField this "border"))) then
        return (JV.bool false)
    else
        return (JV.bool true)
    pure JV.null


def m_keepOnMapMaxX_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_newX : JV := (JR.asI (JR.arg jargs 0))
    let mut l_x : JV := (JR.asI (<- JR.call (<- JR.call (<- JR.getField this "geographicMapInterface") "getAllBinaryTiledLayer_0" #[]) "getXP_0" #[]))
    if JR.truth (<- JR.lt l_x (<- JR.sub (JR.neg (<- JR.getField this "maxRight")) (<- JR.getField this "border"))) then
        return (JV.bool false)
    else
        return (JV.bool true)
    pure JV.null


def m_keepOnMapMinX_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_newX : JV := (JR.asI (JR.arg jargs 0))
    let mut l_x : JV := (JR.asI (<- JR.call (<- JR.call (<- JR.getField this "geographicMapInterface") "getAllBinaryTiledLayer_0" #[]) "getXP_0" #[]))
    if JR.truth (<- JR.gt l_x (<- JR.getField this "border")) then
        return (JV.bool false)
    else
        return (JV.bool true)
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_list : JV := (JR.arg jargs 1)
    let mut l_playerInputId : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "PlayerGameInput" this #[l_list, (<- JR.new "BasicArrayListD" #[]), l_playerInputId]
    let _ <- jfields this
    let _ := (<- JR.call this "initInputProcessors_0" #[])
    JR.setField this "geographicMapInterface" l_geographicMapInterface
    JR.setField this "inputList" l_list
    let _ := (<- JR.call this "init_0" #[])
    pure this

initialize JR.registerClass {
    name := "ScrollMapPlayerGameInput",
    javaName := "org.allbinary.game.input.ScrollMapPlayerGameInput",
    super := "PlayerGameInput",
    interfaces := #[],
    isInterface := false,
    fields := #[("inputProcessorArray", JV.null), ("border", (JV.int 0)), ("inputList", JV.null), ("isSingleKeyProcessing", (JV.bool false)), ("geographicMapInterface", JV.null), ("maxBottom", (JV.int 0)), ("maxRight", (JV.int 0)), ("scrollMapEvent", JV.null)],
    statics := #[],
    methods := #[
        ("move_2", #["int", "int"], false, m_move_2), 
        ("init_0", #[], false, m_init_0), 
        ("scrollMiddleX_0", #[], false, m_scrollMiddleX_0), 
        ("scrollY_1", #["int"], false, m_scrollY_1), 
        ("up_0", #[], false, m_up_0), 
        ("down_0", #[], false, m_down_0), 
        ("right_0", #[], false, m_right_0), 
        ("left_0", #[], false, m_left_0), 
        ("initInputProcessors_0", #[], false, m_initInputProcessors_0), 
        ("processInputKey_1", #["int"], false, m_processInputKey_1), 
        ("processInput_1", #["AllBinaryLayerManager"], false, m_processInput_1), 
        ("getSpecialHeight_0", #[], false, m_getSpecialHeight_0), 
        ("getSpecialWidth_0", #[], false, m_getSpecialWidth_0), 
        ("keepOnMapMaxY_1", #["int"], false, m_keepOnMapMaxY_1), 
        ("keepOnMapMinY_1", #["int"], false, m_keepOnMapMinY_1), 
        ("keepOnMapMaxX_1", #["int"], false, m_keepOnMapMaxX_1), 
        ("keepOnMapMinX_1", #["int"], false, m_keepOnMapMinX_1), 
        ("jinit_3", #["BasicGeographicMap", "BasicArrayList", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ScrollMapPlayerGameInput


