-- Generated Code Do Not Modify
-- package org.allbinary.game.input.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BuildingAdvancedRTSFormInput

def jfields (this : JV) : JM JV := do
    JR.setField this "BUILD_BUILDING_RTS_LAYER_EVENT" (<- JR.new "RTSLayerEvent" #[(<- JR.getStatic "NullPathFindingLayer" "NULL_PATH_FINDING_LAYER")])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setAllBinaryGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "BuildingRTSFormInput" this "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
    let mut l_geographicMapCompositeInterface : JV := l_allBinaryGameLayerManager
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let _ := (<- JR.call (<- JR.getField this "atLeastOneHouseGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    pure JV.null


def m_isPositionBlocked_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cor (<- JR.call (<- JR.callStatic "DropCellPositionHistory" "getInstance_0" #[]) "isCellPositionWithDrop_1" #[(<- JR.callInherited this "BuildingAdvancedRTSFormInput" "getSelectedGeographicCellPosition_0" #[])]) (do pure (<- JR.call (<- JR.callStatic "WaypointCellPositionHistory" "getInstance_0" #[]) "isCellPositionWithDrop_1" #[(<- JR.callInherited this "BuildingAdvancedRTSFormInput" "getSelectedGeographicCellPosition_0" #[])]))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_isBuildAttemptValid_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    let mut l_layerInterface : JV := (JR.arg jargs 1)
    let mut l_advancedRTSPlayerLayerInterface : JV := l_rtsPlayerLayerInterface
    let mut l_advancedPlayerOwnedRTSLayers : JV := (<- JR.call l_advancedRTSPlayerLayerInterface "getAdvancedPlayerOwnedRTSLayers_0" #[])
    let mut l_totalHouses : JV := (JR.asI (<- JR.call (<- JR.call l_advancedPlayerOwnedRTSLayers "getHouseList_0" #[]) "size_0" #[]))
    if JR.truth (<- JR.cand (<- JR.lt l_totalHouses (JV.int 1)) (do pure (<- JR.lt (<- JR.call (<- JR.call l_layerInterface "getName_0" #[]) "indexOf_1" #[(JV.str " House")]) (JV.int 0)))) then
        let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
        if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
            let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "atLeastOneHouseGameNotificationEvent")])
            pure ()
        return (JV.bool false)
    return (<- JR.callSuper "BuildingRTSFormInput" this "isBuildAttemptValid_2" #[l_rtsPlayerLayerInterface, l_layerInterface])


def m_add_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    let mut l_layerManager : JV := (JR.arg jargs 1)
    let mut l_layerInterface : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "BUILD_BUILDING_RTS_LAYER_EVENT") "setRtsLayer_1" #[l_layerInterface])
    let _ := (<- JR.call (<- JR.callStatic "BuildingEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "BUILD_BUILDING_RTS_LAYER_EVENT")])
    if JR.truth (<- JR.call (l_rtsPlayerLayerInterface) "isLocalPlayer_0" #[]) then
        let _ := (<- JR.call (<- JR.callStatic "LocalPlayerBuildingEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "BUILD_BUILDING_RTS_LAYER_EVENT")])
        pure ()
    let _ := (<- JR.callSuper "BuildingRTSFormInput" this "add_3" #[l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_groupInterface : JV := (JR.arg jargs 0)
    let mut l_isUnitProducer : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "BuildingRTSFormInput" this #[l_groupInterface, l_isUnitProducer]
    let _ <- jfields this
    let mut l_basicColorFactory : JV := (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[])
    JR.setField this "atLeastOneHouseGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (JV.str "Build At Least One House First"), (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "WHITE"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    pure this

initialize JR.registerClass {
    name := "BuildingAdvancedRTSFormInput",
    javaName := "org.allbinary.game.input.form.BuildingAdvancedRTSFormInput",
    super := "BuildingRTSFormInput",
    interfaces := #[],
    isInterface := false,
    fields := #[("atLeastOneHouseGameNotificationEvent", JV.null), ("BUILD_BUILDING_RTS_LAYER_EVENT", JV.null)],
    statics := #[],
    methods := #[
        ("setAllBinaryGameLayerManager_1", #["AllBinaryGameLayerManager"], false, m_setAllBinaryGameLayerManager_1), 
        ("isPositionBlocked_0", #[], false, m_isPositionBlocked_0), 
        ("isBuildAttemptValid_2", #["RTSPlayerLayerInterface", "RTSLayer"], false, m_isBuildAttemptValid_2), 
        ("add_3", #["RTSPlayerLayerInterface", "AllBinaryLayerManager", "RTSLayer"], false, m_add_3), 
        ("jinit_2", #["GroupArr", "boolean"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BuildingAdvancedRTSFormInput


