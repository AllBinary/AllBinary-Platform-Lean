-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HumanRTSPlayerGameInput

def jfields (this : JV) : JM JV := do
    JR.setField this "isDragging" (JV.bool false)
    JR.setField this "gameStateFactory" (<- JR.callStatic "GameStateFactory" "getInstance_0" #[])
    JR.setField this "rectangleCollisionUtil" (<- JR.callStatic "RectangleCollisionUtil" "getInstance_0" #[])
    JR.setField this "touchMotionGestureFactory" (<- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    JR.setField this "PRESSED" (<- JR.getField (<- JR.getField this "touchMotionGestureFactory") "PRESSED")
    JR.setField this "RELEASED" (<- JR.getField (<- JR.getField this "touchMotionGestureFactory") "RELEASED")
    JR.setField this "selectedRtsLayer" (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])
    JR.setField this "startPoint" (<- JR.getField (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "ZERO_ZERO")
    JR.setField this "endPoint" (<- JR.getField (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "ZERO_ZERO")
    JR.setField this "POSSIBLE" (JV.str "Possible: ")
    JR.setField this "AT" (JV.str "At: ")
    JR.setField this "METHOD" (JV.str "makeSelection")
    JR.setField this "ADDING" (JV.str "Adding: ")
    JR.setField this "SPACE" (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")
    JR.setField this "multiSelectPaintable" (<- JR.new "MultiSelectPaintable" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setAllBinaryGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let mut l_geographicMapCompositeInterface : JV := l_allBinaryGameLayerManager
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let _ := (<- JR.call (<- JR.getField this "notYoursGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    pure JV.null


def m_processDraggingMotionInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    let mut l_motionGestureEvent : JV := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getMotionGestureInputList_0" #[]) "get_1" #[(<- JR.sub (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getMotionGestureInputList_0" #[]) "size_0" #[]) (JV.int 1))])
    let mut l_motionGestureInput : JV := (<- JR.call l_motionGestureEvent "getMotionGesture_0" #[])
    let mut l_rtsFormInput : JV := (<- JR.callInherited this "HumanRTSPlayerGameInput" "getSelectedRtsFormInput_0" #[])
    if JR.truth (<- JR.eq l_motionGestureInput (<- JR.getField this "PRESSED")) then
        let mut l_point : JV := (<- JR.call l_motionGestureEvent "getCurrentPoint_0" #[])
        if JR.truth (<- JR.call (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]) "getCurrentScrollSelectionForm_0" #[]) "isInForm_1" #[l_point]) then
            JR.setField this "isDragging" (<- JR.call l_rtsFormInput "processSticky_4" #[(<- JR.call this "getSelectedRtsLayer_0" #[]), (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]), l_layerManager, l_point])
            pure ()
        pure ()
    else
        if JR.truth (<- JR.eq l_motionGestureInput (<- JR.getField this "RELEASED")) then
            let mut l_point : JV := (<- JR.call l_motionGestureEvent "getCurrentPoint_0" #[])
            if JR.truth (<- JR.call (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]) "getCurrentScrollSelectionForm_0" #[]) "isInForm_1" #[l_point]) then
                let _ := (<- JR.call l_rtsFormInput "processAtPoint_4" #[(<- JR.call this "getSelectedRtsLayer_0" #[]), (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]), l_layerManager, l_point])
                pure ()
            else
                if JR.truth (<- JR.call l_rtsFormInput "isStickyItemSelected_0" #[]) then
                    let mut l_previousRtsFormInput : JV := l_rtsFormInput
                    let _ := (<- JR.callInherited this "HumanRTSPlayerGameInput" "select_1" #[l_motionGestureEvent])
                    let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getSelectedBuildingPlayerGameInput_0" #[]) "selectAllPreselected_0" #[])
                    let _ := (<- JR.call l_previousRtsFormInput "processAtPoint_4" #[(<- JR.call this "getSelectedRtsLayer_0" #[]), (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]), l_layerManager, l_point])
                    let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getSelectedBuildingPlayerGameInput_0" #[]) "deselectAllPreselected_0" #[])
                    pure ()
                else
                    let _ := (<- JR.callInherited this "HumanRTSPlayerGameInput" "select_1" #[l_motionGestureEvent])
                    pure ()
            let _ := (<- JR.call l_rtsFormInput "setStickyItemSelected_1" #[(JV.bool false)])
            let _ := (<- JR.call l_rtsFormInput "setSelectedStickyItem_1" #[(<- JR.callStatic "ABCustomItem" "getNullInstance_0" #[])])
            let _ := (<- JR.call l_rtsFormInput "setSelectedStickyItemIndex_1" #[(JV.int (-1))])
            return (JV.bool true)
    return (JV.bool false)


def m_makeSelection_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayerList : JV := (<- JR.getField (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]) "getPlayerOwnedRTSLayers_0" #[]) "rtsLayerList")
    let mut l_rectX1 : JV := (JR.asI (<- JR.call (<- JR.getField this "startPoint") "getX_0" #[]))
    let mut l_rectY1 : JV := (JR.asI (<- JR.call (<- JR.getField this "startPoint") "getY_0" #[]))
    let mut l_rectX2 : JV := (JR.asI (<- JR.call (<- JR.getField this "endPoint") "getX_0" #[]))
    let mut l_rectY2 : JV := (JR.asI (<- JR.call (<- JR.getField this "endPoint") "getY_0" #[]))
    if JR.truth (<- JR.gt l_rectX1 l_rectX2) then
        l_rectX2 := (JR.asI l_rectX1)
        l_rectX1 := (JR.asI (<- JR.call (<- JR.getField this "endPoint") "getX_0" #[]))
        pure ()
    if JR.truth (<- JR.gt l_rectY1 l_rectY2) then
        l_rectY2 := (JR.asI l_rectY1)
        l_rectY1 := (JR.asI (<- JR.call (<- JR.getField this "endPoint") "getY_0" #[]))
        pure ()
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "AT")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_rectX1])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "SPACE")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_rectY1])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "SPACE")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_rectX2])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "SPACE")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_rectY2])
    let _ := (<- JR.call (<- JR.getInherited this "HumanRTSPlayerGameInput" "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField this "METHOD")])
    let mut l_rtsLayer : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_rtsLayerList "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            l_rtsLayer := (<- JR.call l_rtsLayerList "get_1" #[l_index])
            let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
            let mut l_viewPosition : JV := (<- JR.call l_rtsLayer "getViewPosition_0" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "POSSIBLE")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_rtsLayer "getName_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "SPACE")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "AT")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[((<- JR.add (<- JR.call l_viewPosition "getX_0" #[]) (<- JR.call l_rtsLayer "getHalfWidth_0" #[])))])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "SPACE")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[((<- JR.add (<- JR.call l_viewPosition "getY_0" #[]) (<- JR.call l_rtsLayer "getHalfHeight_0" #[])))])
            let _ := (<- JR.call (<- JR.getInherited this "HumanRTSPlayerGameInput" "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField this "METHOD")])
            if JR.truth (<- JR.call (<- JR.getField this "rectangleCollisionUtil") "isInside_6" #[l_rectX1, l_rectY1, l_rectX2, l_rectY2, (<- JR.add (<- JR.call l_viewPosition "getX_0" #[]) (<- JR.call l_rtsLayer "getHalfWidth_0" #[])), (<- JR.add (<- JR.call l_viewPosition "getY_0" #[]) (<- JR.call l_rtsLayer "getHalfHeight_0" #[]))]) then
                let _ := (<- JR.call (<- JR.getInherited this "HumanRTSPlayerGameInput" "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "ADDING")]) "append_1" #[(<- JR.call l_rtsLayer "getName_0" #[])]) "toString_0" #[]), this, (<- JR.getField this "METHOD")])
                let _ := (<- JR.call l_rtsLayer "select_0" #[])
                let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getSelectedBuildingPlayerGameInput_0" #[]) "addSelectedRTSLayer_1" #[l_rtsLayer])
                pure ()
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    let mut l_gameLayer : JV := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getSelectedBuildingPlayerGameInput_0" #[]) "getLastSelectedRtsLayer_0" #[])
    if JR.truth (<- JR.ne l_gameLayer (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) then
        let mut l_lastRTSLayer : JV := l_gameLayer
        if JR.truth (<- JR.ne (<- JR.call l_lastRTSLayer "getScrollSelectionForm_0" #[]) (<- JR.callStatic "ScrollSelectionForm" "getNullScrollSelectionForm_0" #[])) then
            let _ := (<- JR.call this "updateForm_2" #[(<- JR.call l_lastRTSLayer "getScrollSelectionForm_0" #[]), (<- JR.call l_lastRTSLayer "getRTSFormInput_0" #[])])
            let _ := (<- JR.call this "setSelectedRtsLayer_1" #[l_lastRTSLayer])
            pure ()
        pure ()
    let _ := (<- JR.call this "updatePaintable_0" #[])
    pure JV.null


def m_processSelectionBoxMotionInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getMotionGestureInputList_0" #[]) "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_motionGestureEvent : JV := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getMotionGestureInputList_0" #[]) "get_1" #[l_index])
            let mut l_motionGestureInput : JV := (<- JR.call l_motionGestureEvent "getMotionGesture_0" #[])
            let mut l_point : JV := (<- JR.call l_motionGestureEvent "getCurrentPoint_0" #[])
            if JR.truth (<- JR.eq l_motionGestureInput (<- JR.getField (<- JR.getField this "touchMotionGestureFactory") "PRESSED")) then
                JR.setField this "startPoint" l_point
                JR.setField this "endPoint" l_point
                pure ()
            else
                if JR.truth (<- JR.eq l_motionGestureInput (<- JR.getField (<- JR.getField this "touchMotionGestureFactory") "RELEASED")) then
                    JR.setField this "endPoint" l_point
                    let _ := (<- JR.call this "makeSelection_0" #[])
                    JR.setField this "startPoint" (<- JR.getField (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "ZERO_ZERO")
                    JR.setField this "endPoint" (<- JR.getField (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "ZERO_ZERO")
                    pure ()
                else
                    JR.setField this "endPoint" l_point
                    pure ()
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    pure JV.null


def m_processMotionInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.gt (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getMotionGestureInputList_0" #[]) "size_0" #[]) (JV.int 0)) then
        let mut l_endDrag : JV := (<- JR.call this "processDraggingMotionInput_1" #[l_layerManager])
        if JR.truth (JR.not (<- JR.getField this "isDragging")) then
            let _ := (<- JR.call this "processSelectionBoxMotionInput_1" #[l_layerManager])
            pure ()
        if JR.truth l_endDrag then
            JR.setField this "isDragging" (JV.bool false)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getMotionGestureInputList_0" #[]) "clear_0" #[])
    pure JV.null


def m_setSelectedRtsFormInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selectedRtsFormInput : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let _ := (<- JR.call (<- JR.getInherited this "HumanRTSPlayerGameInput" "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START")]) "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[l_selectedRtsFormInput])]) "toString_0" #[]), this, (JV.str "setSelectedRtsFormInput")])
    let _ := (<- JR.callSuper "RTSPlayerGameInput" this "setSelectedRtsFormInput_1" #[l_selectedRtsFormInput])
    let _ := (<- JR.call this "setSelectedRtsLayer_1" #[(<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])])
    pure JV.null


def m_updateFormForLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    let mut l_scrollSelectionForm : JV := (<- JR.call l_rtsLayer "getScrollSelectionForm_0" #[])
    if JR.truth (<- JR.cand (<- JR.ne l_scrollSelectionForm (<- JR.callStatic "ScrollSelectionForm" "getNullScrollSelectionForm_0" #[])) (do pure (<- JR.eq (<- JR.aget (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]) "getGroupInterface_0" #[]) (JV.int 0)) (<- JR.aget (<- JR.call l_rtsLayer "getGroupInterface_0" #[]) (JV.int 0))))) then
        let _ := (<- JR.call this "updateForm_2" #[l_scrollSelectionForm, (<- JR.call l_rtsLayer "getRTSFormInput_0" #[])])
        let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getSelectedBuildingPlayerGameInput_0" #[]) "setSelectedRTSLayer_1" #[(<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])])
        let _ := (<- JR.call this "setSelectedRtsLayer_1" #[l_rtsLayer])
        pure ()
    else
        let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]) "setCurrentScrollSelectionForm_1" #[(<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]) "getBuildingScrollSelectionForm_0" #[])])
        let _ := (<- JR.call this "setSelectedRtsFormInput_1" #[(<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]) "getRTSFormInput_0" #[])])
        let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getSelectedBuildingPlayerGameInput_0" #[]) "setSelectedRTSLayer_1" #[(<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])])
        pure ()
    pure JV.null


def m_updateForm_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scrollSelectionForm : JV := (JR.arg jargs 0)
    let mut l_rtfFormInput : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]) "setCurrentScrollSelectionForm_1" #[l_scrollSelectionForm])
    let _ := (<- JR.call this "setSelectedRtsFormInput_1" #[l_rtfFormInput])
    pure JV.null


def m_setSelectedRTSLayer_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtSLayer : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cand (<- JR.ne l_rtSLayer (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) (do pure (<- JR.ne (<- JR.aget (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]) "getGroupInterface_0" #[]) (JV.int 0)) (<- JR.aget (<- JR.call l_rtSLayer "getGroupInterface_0" #[]) (JV.int 0))))) then
        let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]) "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
        let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "notYoursGameNotificationEvent")])
        return JV.null
    let mut l_gameCanvas : JV := (<- JR.callInherited this "HumanRTSPlayerGameInput" "getGameCanvas_0" #[])
    if JR.truth (<- JR.ne l_rtSLayer (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) then
        let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]) "add_1" #[(<- JR.callStatic "SelectBuildingSound" "getInstance_0" #[])])
        let mut l_rtsLayer : JV := l_rtSLayer
        let _ := (<- JR.call l_rtsLayer "select_0" #[])
        let _ := (<- JR.call this "updateFormForLayer_1" #[l_rtsLayer])
        if JR.truth (<- JR.eq (<- JR.call l_gameCanvas "getGameState_0" #[]) (<- JR.getField (<- JR.getField this "gameStateFactory") "PLAYING_GAME_STATE")) then
            if JR.truth (<- JR.call l_rtsLayer "isSelfUpgradeable_0" #[]) then
                let _ := (<- JR.call l_gameCanvas "updateCurrentTouchInputFactory_1" #[(<- JR.new "RTSTouchButtonsBuilder" #[])])
                pure ()
            else
                let _ := (<- JR.call l_gameCanvas "updateCurrentTouchInputFactory_1" #[(<- JR.new "NoBuildingSelectedTouchButtonsBuilder" #[])])
                pure ()
            pure ()
        else
            let mut l_endLevelTouchButtonsBuilder : JV := (<- JR.new "EndLevelTouchButtonsBuilder" #[])
            if JR.truth (<- JR.ne (<- JR.getField this "touchButtonsBuilderFactory") JV.null) then
                let _ := (<- JR.call l_endLevelTouchButtonsBuilder "add_1" #[(<- JR.call (<- JR.getField this "touchButtonsBuilderFactory") "getInstance_0" #[])])
                pure ()
            let _ := (<- JR.call l_gameCanvas "updateCurrentTouchInputFactory_1" #[l_endLevelTouchButtonsBuilder])
            pure ()
        pure ()
    else
        let _ := (<- JR.call (<- JR.getInherited this "HumanRTSPlayerGameInput" "logUtil") "putF_3" #[(JV.str "Set Player Default Form"), this, (JV.str "setSelectedRTSLayer")])
        let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]) "setCurrentScrollSelectionForm_1" #[(<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]) "getBuildingScrollSelectionForm_0" #[])])
        let _ := (<- JR.call this "setSelectedRtsFormInput_1" #[(<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRtsPlayerLayerInterface_0" #[]) "getRTSFormInput_0" #[])])
        let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getSelectedBuildingPlayerGameInput_0" #[]) "setSelectedRTSLayer_1" #[(<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])])
        if JR.truth (<- JR.eq (<- JR.call l_gameCanvas "getGameState_0" #[]) (<- JR.getField (<- JR.getField this "gameStateFactory") "PLAYING_GAME_STATE")) then
            let _ := (<- JR.call l_gameCanvas "updateCurrentTouchInputFactory_1" #[(<- JR.new "NoBuildingSelectedTouchButtonsBuilder" #[])])
            pure ()
        else
            let mut l_endLevelNoBuildingSelectedTouchButtonsBuilder : JV := (<- JR.new "EndLevelNoBuildingSelectedTouchButtonsBuilder" #[])
            if JR.truth (<- JR.ne (<- JR.getField this "touchButtonsBuilderFactory") JV.null) then
                let _ := (<- JR.call l_endLevelNoBuildingSelectedTouchButtonsBuilder "add_1" #[(<- JR.call (<- JR.getField this "touchButtonsBuilderFactory") "getInstance_0" #[])])
                pure ()
            let _ := (<- JR.call l_gameCanvas "updateCurrentTouchInputFactory_1" #[l_endLevelNoBuildingSelectedTouchButtonsBuilder])
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getSelectedRtsFormInput_0" #[]) "setSelectedGeographicCellPosition_1" #[l_geographicMapCellPosition])
    let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getSelectedBuildingPlayerGameInput_0" #[]) "setSelectedRTSLayer_1" #[l_rtSLayer])
    let _ := (<- JR.call this "updatePaintable_0" #[])
    pure JV.null


def m_updatePaintable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getSelectedBuildingPlayerGameInput_0" #[]) "getSelectedBasicArrayList_0" #[])
    if JR.truth (<- JR.gt (<- JR.call l_list "size_0" #[]) (JV.int 1)) then
        let mut l_geographicMapCompositeInterface : JV := (<- JR.callInherited this "HumanRTSPlayerGameInput" "getGameCanvas_0" #[])
        let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
        let _ := (<- JR.call (<- JR.getField this "multiSelectPaintable") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "multiSelectPaintable") "update_1" #[l_list])
        let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRTSLayerInfoPaintable_0" #[]) "updateRTSLayerInfoSelection_1" #[(<- JR.getField this "multiSelectPaintable")])
        pure ()
    else
        if JR.truth (<- JR.eq (<- JR.call l_list "size_0" #[]) (JV.int 1)) then
            let mut l_rtsLayer : JV := (<- JR.call l_list "get_1" #[(JV.int 0)])
            let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRTSLayerInfoPaintable_0" #[]) "updateRTSLayerInfoSelection_1" #[(<- JR.call l_rtsLayer "createHudPaintable_0" #[])])
            pure ()
        else
            let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getRTSLayerInfoPaintable_0" #[]) "updateRTSLayerInfoInit_1" #[(<- JR.callStatic "NullInitUpdatePaintable" "getInstance_0" #[])])
            pure ()
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "RTSPlayerGameInput" this "paint_1" #[l_graphics])
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "startPoint") (<- JR.getField (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "ZERO_ZERO")) (do pure (<- JR.ne (<- JR.getField this "endPoint") (<- JR.getField (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "ZERO_ZERO")))) then
        let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED") "intValue_0" #[])])
        let mut l_rectX1 : JV := (JR.asI (<- JR.call (<- JR.getField this "startPoint") "getX_0" #[]))
        let mut l_rectY1 : JV := (JR.asI (<- JR.call (<- JR.getField this "startPoint") "getY_0" #[]))
        let mut l_rectX2 : JV := (JR.asI (<- JR.call (<- JR.getField this "endPoint") "getX_0" #[]))
        let mut l_rectY2 : JV := (JR.asI (<- JR.call (<- JR.getField this "endPoint") "getY_0" #[]))
        if JR.truth (<- JR.gt l_rectX1 l_rectX2) then
            l_rectX2 := (JR.asI l_rectX1)
            l_rectX1 := (JR.asI (<- JR.call (<- JR.getField this "endPoint") "getX_0" #[]))
            pure ()
        if JR.truth (<- JR.gt l_rectY1 l_rectY2) then
            l_rectY2 := (JR.asI l_rectY1)
            l_rectY1 := (JR.asI (<- JR.call (<- JR.getField this "endPoint") "getY_0" #[]))
            pure ()
        let _ := (<- JR.call l_graphics "drawRect_4" #[l_rectX1, l_rectY1, (<- JR.sub l_rectX2 l_rectX1), (<- JR.sub l_rectY2 l_rectY1)])
        pure ()
    pure JV.null


def m_onMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callInherited this "HumanRTSPlayerGameInput" "getMotionGestureInputList_0" #[]) "add_1" #[l_motionGestureEvent])
    pure JV.null


def m_onScrolledMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_getSelectedRtsLayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "selectedRtsLayer")


def m_setSelectedRtsLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selectedRtsLayer : JV := (JR.arg jargs 0)
    JR.setField this "selectedRtsLayer" l_selectedRtsLayer
    pure JV.null


def jinit_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameCanvas : JV := (JR.arg jargs 0)
    let mut l_inputList : JV := (JR.arg jargs 1)
    let mut l_playerInputId : JV := (JR.asI (JR.arg jargs 2))
    let mut l_towerInfoPaintable : JV := (JR.arg jargs 3)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 4)
    let mut l_layerPositionFinderInterface : JV := (JR.arg jargs 5)
    let mut l_selectRTSLayerVisitorFactoryInterface : JV := (JR.arg jargs 6)
    let mut l_touchButtonsBuilderFactory : JV := (JR.arg jargs 7)
    let _ <- JR.superInit "RTSPlayerGameInput" this #[l_gameCanvas, l_inputList, l_playerInputId, l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_layerPositionFinderInterface, l_selectRTSLayerVisitorFactoryInterface]
    let _ <- jfields this
    JR.setField this "touchButtonsBuilderFactory" l_touchButtonsBuilderFactory
    let mut l_basicColorFactory : JV := (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[])
    JR.setField this "notYoursGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "NOT_YOURS"), (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "PINK"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    let _ := (<- JR.call (<- JR.callStatic "BasicMotionGesturesHandler" "getInstance_0" #[]) "addListenerInterface_1" #[this])
    pure this

initialize JR.registerClass {
    name := "HumanRTSPlayerGameInput",
    javaName := "org.allbinary.game.input.HumanRTSPlayerGameInput",
    super := "RTSPlayerGameInput",
    interfaces := #["BaseMotionGestureEventListener"],
    isInterface := false,
    fields := #[("isDragging", (JV.bool false)), ("gameStateFactory", JV.null), ("rectangleCollisionUtil", JV.null), ("touchMotionGestureFactory", JV.null), ("PRESSED", JV.null), ("RELEASED", JV.null), ("touchButtonsBuilderFactory", JV.null), ("notYoursGameNotificationEvent", JV.null), ("selectedRtsLayer", JV.null), ("startPoint", JV.null), ("endPoint", JV.null), ("POSSIBLE", JV.null), ("AT", JV.null), ("METHOD", JV.null), ("ADDING", JV.null), ("SPACE", JV.null), ("multiSelectPaintable", JV.null)],
    statics := #[],
    methods := #[
        ("setAllBinaryGameLayerManager_1", #["AllBinaryGameLayerManager"], false, m_setAllBinaryGameLayerManager_1), 
        ("processDraggingMotionInput_1", #["AllBinaryLayerManager"], false, m_processDraggingMotionInput_1), 
        ("makeSelection_0", #[], false, m_makeSelection_0), 
        ("processSelectionBoxMotionInput_1", #["AllBinaryLayerManager"], false, m_processSelectionBoxMotionInput_1), 
        ("processMotionInput_1", #["AllBinaryLayerManager"], false, m_processMotionInput_1), 
        ("setSelectedRtsFormInput_1", #["RTSFormInput"], false, m_setSelectedRtsFormInput_1), 
        ("updateFormForLayer_1", #["RTSLayer"], false, m_updateFormForLayer_1), 
        ("updateForm_2", #["ScrollSelectionForm", "RTSFormInput"], false, m_updateForm_2), 
        ("setSelectedRTSLayer_2", #["CollidableDestroyableDamageableLayer", "GeographicMapCellPosition"], false, m_setSelectedRTSLayer_2), 
        ("updatePaintable_0", #[], false, m_updatePaintable_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("onMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onMotionGestureEvent_1), 
        ("onScrolledMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onScrolledMotionGestureEvent_1), 
        ("getSelectedRtsLayer_0", #[], false, m_getSelectedRtsLayer_0), 
        ("setSelectedRtsLayer_1", #["CollidableDestroyableDamageableLayer"], false, m_setSelectedRtsLayer_1), 
        ("jinit_8", #["AllBinaryGameCanvas", "BasicArrayList", "int", "RTSLayerInfoPaintable", "RTSPlayerLayerInterface", "LayerPositionFinderInterface", "SelectRTSLayerVisitorFactoryInterface", "TouchButtonsBuilderFactory"], false, jinit_8)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HumanRTSPlayerGameInput


