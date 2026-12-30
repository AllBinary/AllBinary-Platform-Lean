-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSPlayerGameInput

def jfields (this : JV) : JM JV := do
    JR.setField this "inputProcessorArray" (<- JR.newArray "L" 1 #[(<- JR.getField (<- JR.callStatic "InputFactory" "getInstance_0" #[]) "MAX")])
    JR.setField this "removeInputProcessorArray" (<- JR.newArray "L" 1 #[(<- JR.getField (<- JR.callStatic "InputFactory" "getInstance_0" #[]) "MAX")])
    JR.setField this "isSingleKeyProcessing" (<- JR.cor (<- JR.call (<- JR.callStatic "Features" "getInstance_0" #[]) "isFeature_1" #[(<- JR.getField (<- JR.callStatic "InputFeatureFactory" "getInstance_0" #[]) "SINGLE_KEY_REPEAT_PRESS")]) (do pure (<- JR.call (<- JR.callStatic "Features" "getInstance_0" #[]) "isFeature_1" #[(<- JR.getField (<- JR.callStatic "InputFeatureFactory" "getInstance_0" #[]) "SINGLE_KEY_PRESS")])))
    JR.setField this "motionGestureInputList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "selectedRtsFormInput" (<- JR.callStatic "NullRTSFormInputFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setAllBinaryGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "selectedRTSLayerPlayerGameInput") "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
    if JR.truth (<- JR.ne (<- JR.getField this "selectedRtsFormInput") (<- JR.callStatic "NullRTSFormInputFactory" "getInstance_0" #[])) then
        let _ := (<- JR.call (<- JR.getField this "selectedRtsFormInput") "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
        pure ()
    pure JV.null


def m_onDisplayChangeEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_displayChangeEvent : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getInherited this "RTSPlayerGameInput" "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "RTSPlayerGameInput" "commonStrings") "START"), this, (JV.str "onDisplayChangeEvent")])
        let _ := (<- JR.call (<- JR.call this "getRTSLayerInfoPaintable_0" #[]) "update_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getInherited this "RTSPlayerGameInput" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "RTSPlayerGameInput" "commonStrings") "EXCEPTION"), this, (JV.str "onDisplayChangeEvent"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_left_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "rtsPlayerLayerInterface") "getCurrentScrollSelectionForm_0" #[]) "processInputKey_1" #[(<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "LEFT")])
    pure JV.null


def m_right_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "rtsPlayerLayerInterface") "getCurrentScrollSelectionForm_0" #[]) "processInputKey_1" #[(<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "RIGHT")])
    pure JV.null


def m_initInputProcessors_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.aset (<- JR.getField this "inputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "LEFT") (<- JR.new "RTSPlayerLeftGameInputProcessor" #[this])
    JR.aset (<- JR.getField this "inputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM0") (<- JR.aget (<- JR.getField this "inputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "LEFT"))
    JR.aset (<- JR.getField this "inputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "RIGHT") (<- JR.new "RTSPlayerRightGameInputProcessor" #[this])
    JR.aset (<- JR.getField this "inputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_POUND") (<- JR.aget (<- JR.getField this "inputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "RIGHT"))
    JR.aset (<- JR.getField this "removeInputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM1") (<- JR.new "RTSPlayerFireGameInputProcessor" #[this])
    JR.aset (<- JR.getField this "removeInputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM3") (<- JR.aget (<- JR.getField this "removeInputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM1"))
    JR.aset (<- JR.getField this "removeInputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM3") (<- JR.aget (<- JR.getField this "removeInputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM1"))
    JR.aset (<- JR.getField this "removeInputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "LEFT") (<- JR.aget (<- JR.getField this "removeInputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM1"))
    JR.aset (<- JR.getField this "removeInputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "RIGHT") (<- JR.aget (<- JR.getField this "removeInputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM1"))
    JR.aset (<- JR.getField this "removeInputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM0") (<- JR.aget (<- JR.getField this "removeInputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM1"))
    JR.aset (<- JR.getField this "removeInputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_POUND") (<- JR.aget (<- JR.getField this "removeInputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM1"))
    let _ := (<- JR.callStatic "GameInputProcessorUtil" "init_1" #[(<- JR.getField this "inputProcessorArray")])
    let _ := (<- JR.callStatic "GameInputProcessorUtil" "init_1" #[(<- JR.getField this "removeInputProcessorArray")])
    pure JV.null


def m_processInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call this "processMotionInput_1" #[l_layerManager])
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "inputList") "size_0" #[]))
        let mut l_key : JV := (JR.asI (JV.int 0))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_gameKeyEvent : JV := (<- JR.call (<- JR.getField this "inputList") "get_1" #[l_index])
                l_key := (JR.asI (<- JR.call l_gameKeyEvent "getKey_0" #[]))
                let _ := (<- JR.call (<- JR.call this "getScrollPlayerGameInput_0" #[]) "processInputKey_1" #[l_key])
                let _ := (<- JR.call (<- JR.call this "getSelectedBuildingPlayerGameInput_0" #[]) "processInputKey_1" #[l_key])
                let _ := (<- JR.call (<- JR.aget (<- JR.getField this "inputProcessorArray") l_key) "processEvent_2" #[l_layerManager, l_gameKeyEvent])
                let _ := (<- JR.call (<- JR.aget (<- JR.getField this "removeInputProcessorArray") l_key) "processEvent_2" #[l_layerManager, l_gameKeyEvent])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        if JR.truth (<- JR.call this "isIsSingleKeyProcessing_0" #[]) then
            let _ := (<- JR.callInherited this "RTSPlayerGameInput" "clear_0" #[])
            pure ()
        else
            let _ := (<- JR.callInherited this "RTSPlayerGameInput" "update_0" #[])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getInherited this "RTSPlayerGameInput" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "RTSPlayerGameInput" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "RTSPlayerGameInput" "gameInputStrings") "PROCESS_INPUT"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_processMotionInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    pure JV.null


def m_select_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_point : JV := (<- JR.call l_motionGestureEvent "getCurrentPoint_0" #[])
    let mut l_geographicMapCompositeInterface : JV := (<- JR.call (<- JR.getField this "gameCanvas") "getLayerManager_0" #[])
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let mut l_allBinaryTiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
    let mut l_x : JV := (JR.asI (<- JR.add (<- JR.call l_point "getX_0" #[]) (<- JR.call l_allBinaryTiledLayer "getXP_0" #[])))
    let mut l_y : JV := (JR.asI (<- JR.add (<- JR.call l_point "getY_0" #[]) (<- JR.call l_allBinaryTiledLayer "getYP_0" #[])))
    let mut l_geographicMapCellPosition : JV := (<- JR.call l_geographicMapInterface "getCellPositionAtXYNoThrow_2" #[l_x, l_y])
    if JR.truth (<- JR.ne l_geographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) then
        let _ := (<- JR.call (<- JR.callStatic "SecondaryPlayerQueueFactory" "getInstance_0" #[]) "add_1" #[(<- JR.callStatic "SelectSound" "getInstance_0" #[])])
        let mut l_layer : JV := (<- JR.call (<- JR.getField this "layerPositionFinderInterface") "getLayerInterface_1" #[l_geographicMapCellPosition])
        if JR.truth (<- JR.eq l_layer (<- JR.getStatic "AllBinaryLayer" "NULL_ALLBINARY_LAYER")) then
            l_layer := (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])
            pure ()
        else
            l_geographicMapCellPosition := (<- JR.call l_geographicMapInterface "getCellPositionAtXY_2" #[(<- JR.call l_layer "getXP_0" #[]), (<- JR.call l_layer "getYP_0" #[])])
            pure ()
        let mut l_foundRTSLayer : JV := l_layer
        let _ := (<- JR.call this "setSelectedRTSLayer_2" #[l_foundRTSLayer, l_geographicMapCellPosition])
        pure ()
    else
        let mut l_commonLabels : JV := (<- JR.callStatic "CommonLabels" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getInherited this "RTSPlayerGameInput" "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Off Of Map -")]) "append_1" #[(<- JR.getField l_commonLabels "WIDTH_LABEL")]) "appendint_1" #[(<- JR.call l_allBinaryTiledLayer "getWidth_0" #[])]) "append_1" #[(<- JR.getField l_commonLabels "HEIGHT_LABEL")]) "appendint_1" #[(<- JR.call l_allBinaryTiledLayer "getHeight_0" #[])]) "toString_0" #[]), this, (JV.str "select")])
        pure ()
    pure JV.null


def m_setSelectedRTSLayer_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.call this "getSelectedBuildingPlayerGameInput_0" #[]) "setSelectedRTSLayer_1" #[l_rtsLayer])
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPosition : JV := (<- JR.call (<- JR.call this "getSelectedRtsFormInput_0" #[]) "getSelectedGeographicCellPosition_0" #[])
    let mut l_geographicMapCompositeInterface : JV := (<- JR.call (<- JR.getField this "gameCanvas") "getLayerManager_0" #[])
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let mut l_allBinaryTiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
    let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "GREEN") "intValue_0" #[])])
    let mut l_list : JV := (<- JR.call (<- JR.call this "getSelectedBuildingPlayerGameInput_0" #[]) "getPaintSelectedRTSLayersList_0" #[])
    let mut l_width : JV := (JR.asI (JV.int 0))
    let mut l_height : JV := (JR.asI (JV.int 0))
    if JR.truth (<- JR.gt (<- JR.call l_list "size_0" #[]) (JV.int 0)) then
        if true then
            let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_list "size_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                let mut l_rtsLayer : JV := (<- JR.call l_list "get_1" #[l_index])
                l_width := (JR.asI (<- JR.call l_rtsLayer "getWidth_0" #[]))
                l_height := (JR.asI (<- JR.call l_rtsLayer "getHeight_0" #[]))
                let _ := (<- JR.call l_graphics "drawRect_4" #[(<- JR.sub (<- JR.call l_rtsLayer "getXP_0" #[]) (<- JR.call l_allBinaryTiledLayer "getXP_0" #[])), (<- JR.sub (<- JR.call l_rtsLayer "getYP_0" #[]) (<- JR.call l_allBinaryTiledLayer "getYP_0" #[])), l_width, l_height])
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        pure ()
    else
        if JR.truth (<- JR.ne l_geographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) then
            let mut l_point : JV := (<- JR.call l_geographicMapCellPosition "getPoint_0" #[])
            l_width := (JR.asI (<- JR.call l_allBinaryTiledLayer "getCellWidth_0" #[]))
            l_height := (JR.asI (<- JR.call l_allBinaryTiledLayer "getCellHeight_0" #[]))
            let _ := (<- JR.call l_graphics "drawRect_4" #[(<- JR.sub (<- JR.call l_point "getX_0" #[]) (<- JR.call l_allBinaryTiledLayer "getXP_0" #[])), (<- JR.sub (<- JR.call l_point "getY_0" #[]) (<- JR.call l_allBinaryTiledLayer "getYP_0" #[])), l_width, l_height])
            pure ()
    pure JV.null


def m_updatePaintable_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_getSelectedBuildingPlayerGameInput_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "selectedRTSLayerPlayerGameInput")


def m_getSelectedRtsFormInput_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "selectedRtsFormInput")


def m_setSelectedRtsFormInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selectedRtsFormInput : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getInherited this "RTSPlayerGameInput" "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "RTSFormInput: ")]) "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[l_selectedRtsFormInput])]) "toString_0" #[]), this, (JV.str "setSelectedRtsFormInput")])
    JR.setField this "selectedRtsFormInput" l_selectedRtsFormInput
    pure JV.null


def m_getRtsPlayerLayerInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "rtsPlayerLayerInterface")


def m_getRTSLayerInfoPaintable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "towerInfoPaintable")


def m_getMotionGestureInputList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "motionGestureInputList")


def m_getGameCanvas_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "gameCanvas")


def m_isIsSingleKeyProcessing_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "isSingleKeyProcessing")


def m_getScrollPlayerGameInput_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "scrollPlayerGameInput")


def jinit_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameCanvas : JV := (JR.arg jargs 0)
    let mut l_inputList : JV := (JR.arg jargs 1)
    let mut l_playerInputId : JV := (JR.asI (JR.arg jargs 2))
    let mut l_towerInfoPaintable : JV := (JR.arg jargs 3)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 4)
    let mut l_layerPositionFinderInterface : JV := (JR.arg jargs 5)
    let mut l_selectRTSLayerVisitorFactoryInterface : JV := (JR.arg jargs 6)
    let _ <- JR.superInit "PlayerGameInput" this #[l_inputList, (<- JR.new "BasicArrayListD" #[]), l_playerInputId]
    let _ <- jfields this
    let _ := (<- JR.call this "initInputProcessors_0" #[])
    JR.setField this "gameCanvas" l_gameCanvas
    JR.setField this "inputList" l_inputList
    JR.setField this "towerInfoPaintable" l_towerInfoPaintable
    JR.setField this "rtsPlayerLayerInterface" l_rtsPlayerLayerInterface
    JR.setField this "selectedRTSLayerPlayerGameInput" (<- JR.new "SelectedRTSLayersPlayerGameInput" #[(<- JR.call this "getRTSLayerInfoPaintable_0" #[]), (<- JR.call this "getRtsPlayerLayerInterface_0" #[]), (<- JR.getField this "inputList"), l_playerInputId, l_selectRTSLayerVisitorFactoryInterface])
    if JR.truth (<- JR.ne (<- JR.getField this "rtsPlayerLayerInterface") (<- JR.getStatic "NullRTSLayer" "NULL_RTS_LAYER")) then
        let _ := (<- JR.call this "setSelectedRtsFormInput_1" #[(<- JR.call (<- JR.getField this "rtsPlayerLayerInterface") "getRTSFormInput_0" #[])])
        pure ()
    let mut l_geographicMapCompositeInterface : JV := (<- JR.call (<- JR.getField this "gameCanvas") "getLayerManager_0" #[])
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    JR.setField this "scrollPlayerGameInput" (<- JR.new "ScrollMapPlayerGameInput" #[l_geographicMapInterface, (<- JR.getField this "inputList"), l_playerInputId])
    JR.setField this "layerPositionFinderInterface" l_layerPositionFinderInterface
    pure this

initialize JR.registerClass {
    name := "RTSPlayerGameInput",
    javaName := "org.allbinary.game.input.RTSPlayerGameInput",
    super := "PlayerGameInput",
    interfaces := #[],
    isInterface := false,
    fields := #[("inputProcessorArray", JV.null), ("removeInputProcessorArray", JV.null), ("inputList", JV.null), ("isSingleKeyProcessing", (JV.bool false)), ("gameCanvas", JV.null), ("motionGestureInputList", JV.null), ("scrollPlayerGameInput", JV.null), ("selectedRTSLayerPlayerGameInput", JV.null), ("towerInfoPaintable", JV.null), ("rtsPlayerLayerInterface", JV.null), ("layerPositionFinderInterface", JV.null), ("selectedRtsFormInput", JV.null)],
    statics := #[],
    methods := #[
        ("setAllBinaryGameLayerManager_1", #["AllBinaryGameLayerManager"], false, m_setAllBinaryGameLayerManager_1), 
        ("onDisplayChangeEvent_1", #["DisplayChangeEvent"], false, m_onDisplayChangeEvent_1), 
        ("left_0", #[], false, m_left_0), 
        ("right_0", #[], false, m_right_0), 
        ("initInputProcessors_0", #[], false, m_initInputProcessors_0), 
        ("processInput_1", #["AllBinaryLayerManager"], false, m_processInput_1), 
        ("processMotionInput_1", #["AllBinaryLayerManager"], false, m_processMotionInput_1), 
        ("select_1", #["MotionGestureEvent"], false, m_select_1), 
        ("setSelectedRTSLayer_2", #["CollidableDestroyableDamageableLayer", "GeographicMapCellPosition"], false, m_setSelectedRTSLayer_2), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("updatePaintable_0", #[], false, m_updatePaintable_0), 
        ("getSelectedBuildingPlayerGameInput_0", #[], false, m_getSelectedBuildingPlayerGameInput_0), 
        ("getSelectedRtsFormInput_0", #[], false, m_getSelectedRtsFormInput_0), 
        ("setSelectedRtsFormInput_1", #["RTSFormInput"], false, m_setSelectedRtsFormInput_1), 
        ("getRtsPlayerLayerInterface_0", #[], false, m_getRtsPlayerLayerInterface_0), 
        ("getRTSLayerInfoPaintable_0", #[], false, m_getRTSLayerInfoPaintable_0), 
        ("getMotionGestureInputList_0", #[], false, m_getMotionGestureInputList_0), 
        ("getGameCanvas_0", #[], false, m_getGameCanvas_0), 
        ("isIsSingleKeyProcessing_0", #[], false, m_isIsSingleKeyProcessing_0), 
        ("getScrollPlayerGameInput_0", #[], false, m_getScrollPlayerGameInput_0), 
        ("jinit_7", #["AllBinaryGameCanvas", "BasicArrayList", "int", "RTSLayerInfoPaintable", "RTSPlayerLayerInterface", "LayerPositionFinderInterface", "SelectRTSLayerVisitorFactoryInterface"], false, jinit_7)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSPlayerGameInput


