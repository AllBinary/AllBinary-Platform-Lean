-- Generated Code Do Not Modify
-- package org.allbinary.game.input.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UnitRTSFormInput

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "UnitRTSFormInput" "DECAL_ID" (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 23)])
    pure JV.null


def m_setAllBinaryGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "RTSFormInput" this "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
    let mut l_geographicMapCompositeInterface : JV := l_allBinaryGameLayerManager
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let _ := (<- JR.call (<- JR.getField this "noMoneyGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "newUnitGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    pure JV.null


def m_processGameSpecific_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedRtsLayer : JV := (JR.arg jargs 0)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 1)
    let mut l_layerManager : JV := (JR.arg jargs 2)
    let mut l_item : JV := (JR.arg jargs 3)
    let mut l_itemIndex : JV := (JR.asI (JR.arg jargs 4))
    let _ := (<- JR.callSuper "RTSFormInput" this "process_1" #[l_layerManager])
    let mut l_associatedRtsLayer2 : JV := l_associatedRtsLayer
    let mut l_geographicMapCellPositionArea : JV := (<- JR.getField l_associatedRtsLayer2 "geographicMapCellPositionAreaBase")
    let mut l_geographicMapCellPosition : JV := (<- JR.call l_geographicMapCellPositionArea "getNextSurroundingGeographicMapCellPosition_0" #[])
    let _ := (<- JR.call (<- JR.callInherited this "UnitRTSFormInput" "getHashtable_0" #[]) "put_2" #[(<- JR.getStatic "Layer" "ID"), l_associatedRtsLayer])
    let _ := (<- JR.call (<- JR.callInherited this "UnitRTSFormInput" "getHashtable_0" #[]) "put_2" #[(<- JR.getStatic "UnitRTSFormInput" "DECAL_ID"), (<- JR.call (l_rtsPlayerLayerInterface) "getDecalBasicColor_0" #[])])
    if JR.truth (<- JR.eq (<- JR.aget (<- JR.getInherited this "UnitRTSFormInput" "newUnconstructedRTSLayerInterfaceArray") l_itemIndex) (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) then
        JR.aset (<- JR.getInherited this "UnitRTSFormInput" "newUnconstructedRTSLayerInterfaceArray") l_itemIndex (<- JR.callInherited this "UnitRTSFormInput" "getInstance_3" #[l_layerManager, l_item, l_geographicMapCellPosition])
        pure ()
    else
        let mut l_selectedCellPoint : JV := (<- JR.call l_geographicMapCellPosition "getPoint_0" #[])
        let mut l_positionedLayer : JV := (<- JR.aget (<- JR.getInherited this "UnitRTSFormInput" "newUnconstructedRTSLayerInterfaceArray") l_itemIndex)
        let _ := (<- JR.call l_positionedLayer "setPosition_3" #[(<- JR.call l_selectedCellPoint "getX_0" #[]), (<- JR.call l_selectedCellPoint "getY_0" #[]), (<- JR.call l_positionedLayer "getZP_0" #[])])
        let mut l_geographicMapCompositeInterface : JV := (<- JR.getField l_positionedLayer "allBinaryGameLayerManagerP")
        let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
        let _ := (<- JR.call (<- JR.getField l_positionedLayer "geographicMapCellPositionAreaBase") "update_1" #[l_geographicMapInterface])
        pure ()
    let mut l_cellPoint : JV := (<- JR.call l_geographicMapCellPosition "getMidPoint_0" #[])
    let mut l_rtsLayer : JV := (<- JR.aget (<- JR.getInherited this "UnitRTSFormInput" "newUnconstructedRTSLayerInterfaceArray") l_itemIndex)
    let _ := (<- JR.call l_rtsLayer "setPosition_3" #[(<- JR.sub (<- JR.call l_cellPoint "getX_0" #[]) (<- JR.call l_rtsLayer "getHalfWidth_0" #[])), (<- JR.sub (<- JR.call l_cellPoint "getY_0" #[]) (<- JR.call l_rtsLayer "getHalfHeight_0" #[])), (<- JR.call l_rtsLayer "getZP_0" #[])])
    let _ := (<- JR.call this "attemptBuild_5" #[l_associatedRtsLayer2, l_rtsPlayerLayerInterface, l_layerManager, l_rtsLayer, l_itemIndex])
    pure JV.null


def m_attemptBuild_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedRtsLayer : JV := (JR.arg jargs 0)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 1)
    let mut l_layerManager : JV := (JR.arg jargs 2)
    let mut l_layerInterface : JV := (JR.arg jargs 3)
    let mut l_itemIndex : JV := (JR.asI (JR.arg jargs 4))
    let mut l_cost : JV := (JR.asI (<- JR.call l_layerInterface "getCost_0" #[]))
    let mut l_capital : JV := (<- JR.call l_rtsPlayerLayerInterface "getCapital_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Trying to Build: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_layerInterface "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " for: $")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_cost])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " with ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_capital "getTotalMoney_0" #[])])
    let _ := (<- JR.call (<- JR.getInherited this "UnitRTSFormInput" "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "attemptBuild")])
    if JR.truth (<- JR.le l_cost (<- JR.call l_capital "getTotalMoney_0" #[])) then
        let _ := (<- JR.call l_layerInterface "construct_1" #[l_rtsPlayerLayerInterface])
        JR.aset (<- JR.getInherited this "UnitRTSFormInput" "newUnconstructedRTSLayerInterfaceArray") l_itemIndex (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])
        let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "BuildingSound" "getInstance_0" #[])])
        let _ := (<- JR.call l_capital "removeMoney_1" #[l_cost])
        let _ := (<- JR.call (<- JR.callStatic "AssignWaypointsUtil" "getInstance_0" #[]) "set_2" #[l_layerInterface, l_associatedRtsLayer])
        let _ := (<- JR.call l_layerManager "appendAt_2" #[l_layerInterface, (<- JR.getStatic "PlayersSingletonFactory" "total")])
        let mut l_advancedRTSPlayerLayerInterface : JV := l_rtsPlayerLayerInterface
        let mut l_advancedPlayerOwnedRTSLayers : JV := (<- JR.call l_advancedRTSPlayerLayerInterface "getAdvancedPlayerOwnedRTSLayers_0" #[])
        let _ := (<- JR.call l_advancedPlayerOwnedRTSLayers "addUnit_1" #[l_layerInterface])
        if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
            let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "newUnitGameNotificationEvent")])
            pure ()
        pure ()
    else
        let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
        if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
            let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "noMoneyGameNotificationEvent")])
            pure ()
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_groupInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "RTSFormInput" this #[l_groupInterface]
    let _ <- jfields this
    let mut l_smallIntegerSingletonFactory : JV := (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    let mut l_basicColorFactory : JV := (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[])
    JR.setField this "noMoneyGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "NO_MONEY"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "WHITE"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    JR.setField this "newUnitGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "NEW_UNIT"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "WHITE"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    let _ := (<- JR.call (<- JR.callInherited this "UnitRTSFormInput" "getHashtable_0" #[]) "put_2" #[(<- JR.getStatic "WorkWaypoint" "ID"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 50)])])
    pure this

initialize JR.registerClass {
    name := "UnitRTSFormInput",
    javaName := "org.allbinary.game.input.form.UnitRTSFormInput",
    super := "RTSFormInput",
    interfaces := #[],
    isInterface := false,
    fields := #[("noMoneyGameNotificationEvent", JV.null), ("newUnitGameNotificationEvent", JV.null)],
    statics := #[("DECAL_ID", JV.null)],
    methods := #[
        ("setAllBinaryGameLayerManager_1", #["AllBinaryGameLayerManager"], false, m_setAllBinaryGameLayerManager_1), 
        ("processGameSpecific_5", #["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], false, m_processGameSpecific_5), 
        ("attemptBuild_5", #["RTSLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "RTSLayer", "int"], false, m_attemptBuild_5), 
        ("jinit_1", #["GroupArr"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UnitRTSFormInput


