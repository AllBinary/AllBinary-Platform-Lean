-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SelectedRTSLayersPlayerGameInput

def jfields (this : JV) : JM JV := do
    JR.setField this "inputProcessorArray" (<- JR.newArray "L" 1 #[(<- JR.getField (<- JR.callStatic "InputFactory" "getInstance_0" #[]) "MAX")])
    JR.setField this "isSingleKeyProcessing" (<- JR.cor (<- JR.call (<- JR.callStatic "Features" "getInstance_0" #[]) "isFeature_1" #[(<- JR.getField (<- JR.callStatic "InputFeatureFactory" "getInstance_0" #[]) "SINGLE_KEY_REPEAT_PRESS")]) (do pure (<- JR.call (<- JR.callStatic "Features" "getInstance_0" #[]) "isFeature_1" #[(<- JR.getField (<- JR.callStatic "InputFeatureFactory" "getInstance_0" #[]) "SINGLE_KEY_PRESS")])))
    JR.setField this "selectedRTSLayersList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "preSelectedRTSLayersList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "paintSelectedRTSLayersList" (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setAllBinaryGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let mut l_geographicMapCompositeInterface : JV := l_allBinaryGameLayerManager
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let _ := (<- JR.call (<- JR.getField this "upgradeGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "noMoneyGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "downgradeGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    pure JV.null


def m_isSelected_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getField this "selectedRTSLayersList") "contains_1" #[l_rtsLayer]) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_upgrade_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyChanged : JV := (JV.bool false)
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "selectedRTSLayersList") "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_rtsLayer : JV := (<- JR.call (<- JR.getField this "selectedRTSLayersList") "get_1" #[l_index])
            if JR.truth (<- JR.call l_rtsLayer "isUpgradeable_0" #[]) then
                let mut l_capital : JV := (<- JR.call (<- JR.getField this "rtsPlayerLayerInterface") "getCapital_0" #[])
                let mut l_upgradeCost : JV := (JR.asI (<- JR.call l_rtsLayer "getUpgradeCost_0" #[]))
                if JR.truth (<- JR.le l_upgradeCost (<- JR.call l_capital "getTotalMoney_0" #[])) then
                    l_anyChanged := (JV.bool true)
                    let _ := (<- JR.call (<- JR.getField this "rtsPlayerLayerInterface") "add_1" #[(<- JR.callStatic "UpgradeSound" "getInstance_0" #[])])
                    let _ := (<- JR.call l_rtsLayer "upgrade_0" #[])
                    let _ := (<- JR.call l_capital "removeMoney_1" #[l_upgradeCost])
                    if JR.truth (JR.not (<- JR.call (<- JR.getField this "rtsPlayerLayerInterface") "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
                        let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "upgradeGameNotificationEvent")])
                        pure ()
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getField this "rtsPlayerLayerInterface") "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
                    if JR.truth (JR.not (<- JR.call (<- JR.getField this "rtsPlayerLayerInterface") "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
                        let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "noMoneyGameNotificationEvent")])
                        pure ()
                    pure ()
                pure ()
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    if JR.truth l_anyChanged then
        let mut l_rtsPlayerGameInput : JV := ((<- JR.call (<- JR.getField this "rtsPlayerLayerInterface") "getPlayerGameInput_0" #[]))
        let _ := (<- JR.call l_rtsPlayerGameInput "updatePaintable_0" #[])
        pure ()
    pure JV.null


def m_downgrade_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyChanged : JV := (JV.bool false)
    if true then
        let mut l_index : JV := (JR.asI (<- JR.call (<- JR.getField this "selectedRTSLayersList") "size_0" #[]))
        repeat
            let jtemp16 : JV := (JR.dec l_index)
            l_index := jtemp16
            
            if !(JR.truth (<- JR.ge jtemp16 (JV.int 0))) then break
            let mut l_rtsLayer : JV := (<- JR.call (<- JR.getField this "selectedRTSLayersList") "get_1" #[l_index])
            if JR.truth (<- JR.call l_rtsLayer "isDowngradeable_0" #[]) then
                l_anyChanged := (JV.bool true)
                let _ := (<- JR.call (<- JR.getField this "rtsPlayerLayerInterface") "add_1" #[(<- JR.callStatic "DowngradeSound" "getInstance_0" #[])])
                let mut l_downgradeCost : JV := (JR.asI (<- JR.call l_rtsLayer "getDowngradeCost_0" #[]))
                let _ := (<- JR.call l_rtsLayer "downgrade_0" #[])
                let mut l_capital : JV := (<- JR.call (<- JR.getField this "rtsPlayerLayerInterface") "getCapital_0" #[])
                let _ := (<- JR.call l_capital "addMoney_1" #[l_downgradeCost])
                if JR.truth (JR.not (<- JR.call (<- JR.getField this "rtsPlayerLayerInterface") "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
                    let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "downgradeGameNotificationEvent")])
                    pure ()
                pure ()
            pure ()
        pure ()
    if JR.truth l_anyChanged then
        let mut l_rtsPlayerGameInput : JV := ((<- JR.call (<- JR.getField this "rtsPlayerLayerInterface") "getPlayerGameInput_0" #[]))
        let _ := (<- JR.call l_rtsPlayerGameInput "updatePaintable_0" #[])
        pure ()
    pure JV.null


def m_initInputProcessors_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.aset (<- JR.getField this "inputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM1") (<- JR.new "SelectedRTSLayersPlayerUpgradeGameInputProcessor" #[this])
    JR.aset (<- JR.getField this "inputProcessorArray") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM3") (<- JR.new "SelectedRTSLayersPlayerDowngradeGameInputProcessor" #[this])
    let _ := (<- JR.callStatic "GameInputProcessorUtil" "init_1" #[(<- JR.getField this "inputProcessorArray")])
    pure JV.null


def m_processInputKey_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.ne (<- JR.getField this "selectedRTSLayersList") JV.null) then
        let _ := (<- JR.call (<- JR.aget (<- JR.getField this "inputProcessorArray") l_key) "processEvent_2" #[(<- JR.callStatic "AllBinaryGameLayerManager" "getNullInstance_0" #[]), (<- JR.getStatic "GameKeyEvent" "NONE")])
        pure ()
    pure JV.null


def m_processInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    try
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "list") "size_0" #[]))
        let mut l_key : JV := (JR.asI (JV.int 0))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_gameKeyEvent : JV := (<- JR.call (<- JR.getField this "list") "get_1" #[l_index])
                l_key := (JR.asI (<- JR.call l_gameKeyEvent "getKey_0" #[]))
                let _ := (<- JR.call this "processInputKey_1" #[l_key])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        if JR.truth (<- JR.getField this "isSingleKeyProcessing") then
            let _ := (<- JR.callInherited this "SelectedRTSLayersPlayerGameInput" "clear_0" #[])
            pure ()
        else
            let _ := (<- JR.callInherited this "SelectedRTSLayersPlayerGameInput" "update_0" #[])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getInherited this "SelectedRTSLayersPlayerGameInput" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "SelectedRTSLayersPlayerGameInput" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "SelectedRTSLayersPlayerGameInput" "gameInputStrings") "PROCESS_INPUT"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_getSelectedBasicArrayList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "selectedRTSLayersList")


def m_addSelectedRTSLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selectedLayer : JV := (JR.arg jargs 0)
    JR.setField this "paintSelectedRTSLayersList" (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[])
    if JR.truth (<- JR.eq l_selectedLayer (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) then
        let _ := (<- JR.call this "deselectAll_0" #[])
        let _ := (<- JR.call (<- JR.getField this "selectedRTSLayersList") "clear_0" #[])
        pure ()
    else
        if JR.truth (JR.not (<- JR.call (<- JR.getField this "selectedRTSLayersList") "contains_1" #[l_selectedLayer])) then
            let _ := (<- JR.call (<- JR.getField this "selectedRTSLayersList") "add_1" #[l_selectedLayer])
            pure ()
        pure ()
    JR.setField this "paintSelectedRTSLayersList" (<- JR.getField this "selectedRTSLayersList")
    pure JV.null


def m_setSelectedRTSLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selectedLayer : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Selected Layer: ")])
    if JR.truth (<- JR.ne l_selectedLayer JV.null) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_selectedLayer "getName_0" #[])])
        pure ()
    let _ := (<- JR.call (<- JR.getInherited this "SelectedRTSLayersPlayerGameInput" "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "setSelectedRTSLayer")])
    JR.setField this "paintSelectedRTSLayersList" (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[])
    let _ := (<- JR.call (<- JR.getField this "selectRTSLayerVisitorInterface") "visit_1" #[l_selectedLayer])
    let _ := (<- JR.call this "deselectAll_0" #[])
    if JR.truth (<- JR.gt (<- JR.call (<- JR.getField this "selectedRTSLayersList") "size_0" #[]) (JV.int 0)) then
        let _ := (<- JR.call (<- JR.call this "getPreSelectedRTSLayersList_0" #[]) "clear_0" #[])
        let mut l_tempList : JV := (<- JR.call this "getPreSelectedRTSLayersList_0" #[])
        JR.setField this "preSelectedRTSLayersList" (<- JR.getField this "selectedRTSLayersList")
        JR.setField this "selectedRTSLayersList" l_tempList
        let _ := (<- JR.call (<- JR.getInherited this "SelectedRTSLayersPlayerGameInput" "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Preselected: ")]) "append_1" #[(<- JR.call (<- JR.getField this "preSelectedRTSLayersList") "toString_0" #[])]) "toString_0" #[]), this, (JV.str "setSelectedRTSLayer")])
        pure ()
    if JR.truth (<- JR.ne l_selectedLayer (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) then
        let _ := (<- JR.call (<- JR.getField this "selectedRTSLayersList") "add_1" #[l_selectedLayer])
        pure ()
    JR.setField this "paintSelectedRTSLayersList" (<- JR.getField this "selectedRTSLayersList")
    pure JV.null


def m_getLastSelectedRtsLayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call this "isAnyRTSLayerSelected_0" #[]) then
        return (<- JR.call (<- JR.getField this "selectedRTSLayersList") "get_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "selectedRTSLayersList") "size_0" #[]) (JV.int 1))])
    else
        return (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])
    pure JV.null


def m_selectAllPreselected_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Select all Preselected: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "preSelectedRTSLayersList") "toString_0" #[])])
    let _ := (<- JR.call (<- JR.getInherited this "SelectedRTSLayersPlayerGameInput" "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selectAllPreselected")])
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "preSelectedRTSLayersList") "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_rtsLayer : JV := (<- JR.call (<- JR.getField this "preSelectedRTSLayersList") "get_1" #[l_index])
            let _ := (<- JR.call l_rtsLayer "select_0" #[])
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    pure JV.null


def m_deselectAllPreselected_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Deselect all Preselected: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "preSelectedRTSLayersList") "toString_0" #[])])
    let _ := (<- JR.call (<- JR.getInherited this "SelectedRTSLayersPlayerGameInput" "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "deselectAllPreselected")])
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "preSelectedRTSLayersList") "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_rtsLayer : JV := (<- JR.call (<- JR.getField this "preSelectedRTSLayersList") "get_1" #[l_index])
            let _ := (<- JR.call l_rtsLayer "deselect_0" #[])
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "preSelectedRTSLayersList") "clear_0" #[])
    pure JV.null


def m_deselectAll_0 (this : JV) (jargs : Array JV) : JM JV := do
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "selectedRTSLayersList") "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_rtsLayer : JV := (<- JR.call (<- JR.getField this "selectedRTSLayersList") "get_1" #[l_index])
            let _ := (<- JR.call l_rtsLayer "deselect_0" #[])
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    pure JV.null


def m_isAnyRTSLayerSelected_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "selectedRTSLayersList") "size_0" #[]) (JV.int 0)) then
        return (JV.bool false)
    return (JV.bool true)


def m_getPaintSelectedRTSLayersList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "paintSelectedRTSLayersList")


def m_getPreSelectedRTSLayersList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "preSelectedRTSLayersList")


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_towerInfoPaintable : JV := (JR.arg jargs 0)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 1)
    let mut l_list : JV := (JR.arg jargs 2)
    let mut l_playerInputId : JV := (JR.asI (JR.arg jargs 3))
    let mut l_selectRTSLayerVisitorFactoryInterface : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "PlayerGameInput" this #[l_list, (<- JR.new "BasicArrayListD" #[]), l_playerInputId]
    let _ <- jfields this
    let _ := (<- JR.call this "initInputProcessors_0" #[])
    JR.setField this "rtsPlayerLayerInterface" l_rtsPlayerLayerInterface
    JR.setField this "list" l_list
    JR.setField this "selectRTSLayerVisitorInterface" (<- JR.call l_selectRTSLayerVisitorFactoryInterface "create_1" #[this])
    let mut l_smallIntegerSingletonFactory : JV := (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    let mut l_basicColorFactory : JV := (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[])
    JR.setField this "upgradeGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "UPGRADE"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "PINK"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    JR.setField this "noMoneyGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "NO_MONEY"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "PINK"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    JR.setField this "downgradeGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "DOWNGRADE"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "PINK"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    pure this

initialize JR.registerClass {
    name := "SelectedRTSLayersPlayerGameInput",
    javaName := "org.allbinary.game.input.SelectedRTSLayersPlayerGameInput",
    super := "PlayerGameInput",
    interfaces := #[],
    isInterface := false,
    fields := #[("inputProcessorArray", JV.null), ("list", JV.null), ("isSingleKeyProcessing", (JV.bool false)), ("selectedRTSLayersList", JV.null), ("preSelectedRTSLayersList", JV.null), ("paintSelectedRTSLayersList", JV.null), ("rtsPlayerLayerInterface", JV.null), ("selectRTSLayerVisitorInterface", JV.null), ("upgradeGameNotificationEvent", JV.null), ("noMoneyGameNotificationEvent", JV.null), ("downgradeGameNotificationEvent", JV.null)],
    statics := #[],
    methods := #[
        ("setAllBinaryGameLayerManager_1", #["AllBinaryGameLayerManager"], false, m_setAllBinaryGameLayerManager_1), 
        ("isSelected_1", #["RTSLayer"], false, m_isSelected_1), 
        ("upgrade_0", #[], false, m_upgrade_0), 
        ("downgrade_0", #[], false, m_downgrade_0), 
        ("initInputProcessors_0", #[], false, m_initInputProcessors_0), 
        ("processInputKey_1", #["int"], false, m_processInputKey_1), 
        ("processInput_1", #["AllBinaryLayerManager"], false, m_processInput_1), 
        ("getSelectedBasicArrayList_0", #[], false, m_getSelectedBasicArrayList_0), 
        ("addSelectedRTSLayer_1", #["RTSLayer"], false, m_addSelectedRTSLayer_1), 
        ("setSelectedRTSLayer_1", #["CollidableDestroyableDamageableLayer"], false, m_setSelectedRTSLayer_1), 
        ("getLastSelectedRtsLayer_0", #[], false, m_getLastSelectedRtsLayer_0), 
        ("selectAllPreselected_0", #[], false, m_selectAllPreselected_0), 
        ("deselectAllPreselected_0", #[], false, m_deselectAllPreselected_0), 
        ("deselectAll_0", #[], false, m_deselectAll_0), 
        ("isAnyRTSLayerSelected_0", #[], false, m_isAnyRTSLayerSelected_0), 
        ("getPaintSelectedRTSLayersList_0", #[], false, m_getPaintSelectedRTSLayersList_0), 
        ("getPreSelectedRTSLayersList_0", #[], false, m_getPreSelectedRTSLayersList_0), 
        ("jinit_5", #["RTSLayerInfoPaintable", "RTSPlayerLayerInterface", "BasicArrayList", "int", "SelectRTSLayerVisitorFactoryInterface"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SelectedRTSLayersPlayerGameInput


