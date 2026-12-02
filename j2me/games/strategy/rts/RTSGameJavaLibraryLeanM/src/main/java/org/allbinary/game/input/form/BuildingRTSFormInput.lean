-- Generated Code Do Not Modify
-- package org.allbinary.game.input.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BuildingRTSFormInput

def jfields (this : JV) : JM JV := do
    JR.setField this "dropCellPositionHistory" (<- JR.callStatic "DropCellPositionHistory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setAllBinaryGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "RTSFormInput" this "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
    let mut l_geographicMapCompositeInterface : JV := l_allBinaryGameLayerManager
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let _ := (<- JR.call (<- JR.getField this "buildOnPathGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "spotTakenGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "selectBuildSpotGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "roadCollisionGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "noMoneyGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "buildingCollisionGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "structureToCloseCollisionGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "buildingGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "mapEdgeGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    pure JV.null


def m_processGameSpecific_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedRtsLayer : JV := (JR.arg jargs 0)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 1)
    let mut l_layerManager : JV := (JR.arg jargs 2)
    let mut l_item : JV := (JR.arg jargs 3)
    let mut l_itemIndex : JV := (JR.asI (JR.arg jargs 4))
    let _ := (<- JR.callSuper "RTSFormInput" this "process_1" #[l_layerManager])
    let _ := (<- JR.call this "buildFromMotionInput_4" #[l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex])
    pure JV.null


def m_isPositionBlocked_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "dropCellPositionHistory") "isCellPositionWithDrop_1" #[(<- JR.callInherited this "BuildingRTSFormInput" "getSelectedGeographicCellPosition_0" #[])])


def m_isDemoLocked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_item : JV := (JR.arg jargs 0)
    let mut l_factoryItem : JV := l_item
    let mut l_layerInterfaceFactoryInterface : JV := (<- JR.call l_factoryItem "getLayerInterfaceFactoryInterface_0" #[])
    if JR.truth (<- JR.cand (<- JR.call (<- JR.callStatic "LockedUtil" "getInstance_0" #[]) "isLocked_0" #[]) (do pure (<- JR.call l_layerInterfaceFactoryInterface "isDemoLocked_0" #[]))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_buildFromMotionInput_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    let mut l_layerManager : JV := (JR.arg jargs 1)
    let mut l_item : JV := (JR.arg jargs 2)
    let mut l_itemIndex : JV := (JR.asI (JR.arg jargs 3))
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call (<- JR.getInherited this "BuildingRTSFormInput" "logUtil") "putF_3" #[(<- JR.getField l_commonStrings "START"), this, (JV.str "buildFromMotionInput")])
    if JR.truth (<- JR.eq l_layerManager JV.null) then
        throw (<- JR.new "RuntimeException" #[])
    let mut l_geographicMapCompositeInterface : JV := l_layerManager
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    if JR.truth (<- JR.call this "isDemoLocked_1" #[l_item]) then
        let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
        let _ := (<- JR.call (<- JR.callStatic "LockedFeatureNotificationUtil" "getInstance_0" #[]) "fireWithColor_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
        return JV.null
    let mut l_geographicMapCellPosition : JV := (<- JR.callInherited this "BuildingRTSFormInput" "getSelectedGeographicCellPosition_0" #[])
    if JR.truth (<- JR.ne l_geographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) then
        if JR.truth (JR.not (<- JR.call this "isPositionBlocked_0" #[])) then
            let mut l_geographicMapCellType : JV := (<- JR.call l_geographicMapInterface "getCellTypeAt_1" #[l_geographicMapCellPosition])
            let mut l_raceTrackGeographicMapCellTypeFactory : JV := (<- JR.call l_geographicMapInterface "getGeographicMapCellTypeFactory_0" #[])
            if JR.truth (JR.not (<- JR.call l_raceTrackGeographicMapCellTypeFactory "isPath_1" #[l_geographicMapCellType])) then
                if JR.truth (<- JR.eq (<- JR.aget (<- JR.getInherited this "BuildingRTSFormInput" "newUnconstructedRTSLayerInterfaceArray") l_itemIndex) (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) then
                    JR.aset (<- JR.getInherited this "BuildingRTSFormInput" "newUnconstructedRTSLayerInterfaceArray") l_itemIndex (<- JR.callInherited this "BuildingRTSFormInput" "getInstance_3" #[l_layerManager, l_item, l_geographicMapCellPosition])
                    pure ()
                else
                    let mut l_positionedLayer : JV := (<- JR.aget (<- JR.getInherited this "BuildingRTSFormInput" "newUnconstructedRTSLayerInterfaceArray") l_itemIndex)
                    let mut l_cellPoint : JV := (<- JR.call l_geographicMapCellPosition "getPoint_0" #[])
                    let _ := (<- JR.call l_positionedLayer "setPosition_3" #[(<- JR.call l_cellPoint "getX_0" #[]), (<- JR.call l_cellPoint "getY_0" #[]), (<- JR.call l_cellPoint "getZ_0" #[])])
                    let _ := (<- JR.call (<- JR.getField l_positionedLayer "geographicMapCellPositionAreaBase") "update_1" #[l_geographicMapInterface])
                    pure ()
                let mut l_rtsLayer : JV := (<- JR.aget (<- JR.getInherited this "BuildingRTSFormInput" "newUnconstructedRTSLayerInterfaceArray") l_itemIndex)
                let _ := (<- JR.call this "attemptBuild_4" #[l_rtsPlayerLayerInterface, l_layerManager, l_rtsLayer, l_itemIndex])
                pure ()
            else
                let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
                if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
                    let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "buildOnPathGameNotificationEvent")])
                    pure ()
                pure ()
            pure ()
        else
            let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
            if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
                let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "spotTakenGameNotificationEvent")])
                pure ()
            pure ()
        pure ()
    else
        let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
        if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
            let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "selectBuildSpotGameNotificationEvent")])
            pure ()
        pure ()
    pure JV.null


def m_attemptBuild_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    let mut l_layerManager : JV := (JR.arg jargs 1)
    let mut l_layerInterface : JV := (JR.arg jargs 2)
    let mut l_itemIndex : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getInherited this "BuildingRTSFormInput" "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Layer: ")]) "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[l_layerInterface])]) "toString_0" #[]), this, (JV.str "attemptBuild")])
    let mut l_geographicMapCellPositionArea : JV := (<- JR.getField l_layerInterface "geographicMapCellPositionAreaBase")
    let mut l_occupyList : JV := (<- JR.call l_geographicMapCellPositionArea "getOccupyingGeographicMapCellPositionList_0" #[])
    if JR.truth (JR.not (<- JR.call this "isBuildAttemptValid_2" #[l_rtsPlayerLayerInterface, l_layerInterface])) then
        return (JV.bool false)
    let mut l_geographicMapCellType : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_occupyList "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_geographicMapCompositeInterface : JV := l_layerManager
            let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
            l_geographicMapCellType := (<- JR.call l_geographicMapInterface "getCellTypeAt_1" #[(<- JR.call l_occupyList "get_1" #[l_index])])
            let mut l_raceTrackGeographicMapCellTypeFactory : JV := (<- JR.call l_geographicMapInterface "getGeographicMapCellTypeFactory_0" #[])
            if JR.truth (<- JR.call l_raceTrackGeographicMapCellTypeFactory "isPath_1" #[l_geographicMapCellType]) then
                let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
                if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
                    let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "roadCollisionGameNotificationEvent")])
                    pure ()
                return (JV.bool false)
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    let mut l_cost : JV := (JR.asI (<- JR.call l_layerInterface "getCost_0" #[]))
    let mut l_capital : JV := (<- JR.call l_rtsPlayerLayerInterface "getCapital_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Trying to Build: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_layerInterface "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " for: $")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_cost])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " with ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_capital "getTotalMoney_0" #[])])
    let _ := (<- JR.call (<- JR.getInherited this "BuildingRTSFormInput" "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "attemptBuild")])
    if JR.truth (<- JR.le l_cost (<- JR.call l_capital "getTotalMoney_0" #[])) then
        let _ := (<- JR.call l_layerInterface "construct_1" #[l_rtsPlayerLayerInterface])
        JR.aset (<- JR.getInherited this "BuildingRTSFormInput" "newUnconstructedRTSLayerInterfaceArray") l_itemIndex (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])
        let _ := (<- JR.call l_capital "removeMoney_1" #[l_cost])
        let _ := (<- JR.call this "add_3" #[l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface])
        return (JV.bool true)
    else
        let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
        if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
            let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "noMoneyGameNotificationEvent")])
            pure ()
        return (JV.bool false)
    pure JV.null


def m_isBuildAttemptValid_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    let mut l_layerInterface : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPositionArea : JV := (<- JR.getField l_layerInterface "geographicMapCellPositionAreaBase")
    let mut l_occupyList : JV := (<- JR.call l_geographicMapCellPositionArea "getOccupyingGeographicMapCellPositionList_0" #[])
    if JR.truth (<- JR.call (<- JR.getField this "dropCellPositionHistory") "anyCellPositionWithDrop_1" #[l_occupyList]) then
        let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
        if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
            let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "buildingCollisionGameNotificationEvent")])
            pure ()
        return (JV.bool false)
    if JR.truth (<- JR.cand (<- JR.getField this "isUnitProducer") (do pure (<- JR.call (<- JR.getField this "dropCellPositionHistory") "anyCellPositionWithDrop_1" #[(<- JR.call l_geographicMapCellPositionArea "getSurroundingGeographicMapCellPositionList_0" #[])]))) then
        let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
        if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
            let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "structureToCloseCollisionGameNotificationEvent")])
            pure ()
        return (JV.bool false)
    else
        if JR.truth (<- JR.call this "isSurroundingCellsOffMap_1" #[l_layerInterface]) then
            let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
            if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
                let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "mapEdgeGameNotificationEvent")])
                pure ()
            return (JV.bool false)
        pure ()
    return (JV.bool true)


def m_add_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    let mut l_layerManager : JV := (JR.arg jargs 1)
    let mut l_layerInterface : JV := (JR.arg jargs 2)
    let mut l_geographicMapCellPositionArea : JV := (<- JR.getField l_layerInterface "geographicMapCellPositionAreaBase")
    let mut l_occupyList : JV := (<- JR.call l_geographicMapCellPositionArea "getOccupyingGeographicMapCellPositionList_0" #[])
    let _ := (<- JR.call (<- JR.getField this "dropCellPositionHistory") "addAll_2" #[l_occupyList, l_layerInterface])
    let mut l_rtsPlayerGameInput : JV := (<- JR.call l_rtsPlayerLayerInterface "getPlayerGameInput_0" #[])
    let _ := (<- JR.call l_rtsPlayerGameInput "setSelectedRTSLayer_2" #[l_layerInterface, (<- JR.callInherited this "BuildingRTSFormInput" "getSelectedGeographicCellPosition_0" #[])])
    let _ := (<- JR.call l_layerManager "append_1" #[l_layerInterface])
    let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "BuildingSound" "getInstance_0" #[])])
    if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
        let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "buildingGameNotificationEvent")])
        pure ()
    pure JV.null


def m_isSurroundingCellsOffMap_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPositionArea : JV := (<- JR.getField l_layerInterface "geographicMapCellPositionAreaBase")
    let mut l_occupyList : JV := (<- JR.call l_geographicMapCellPositionArea "getOccupyingGeographicMapCellPositionList_0" #[])
    let mut l_surroundList : JV := (<- JR.call l_geographicMapCellPositionArea "getSurroundingGeographicMapCellPositionList_0" #[])
    let mut l_occupySize : JV := (JR.asI (<- JR.call l_occupyList "size_0" #[]))
    let mut l_surroundSize : JV := (JR.asI (<- JR.call l_surroundList "size_0" #[]))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "occupySize: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_occupySize])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " surroundSize: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_surroundSize])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " surroundList: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[l_surroundList])])
    let _ := (<- JR.call (<- JR.getInherited this "BuildingRTSFormInput" "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "isSurroundingCellsOffMap")])
    let mut l_isSurroundOffMap : JV := (JV.bool false)
    if JR.truth (<- JR.cand (<- JR.eq l_occupySize (JV.int 1)) (do pure (<- JR.ne l_surroundSize (JV.int 8)))) then
        l_isSurroundOffMap := (JV.bool true)
        pure ()
    else
        if JR.truth (<- JR.cand (<- JR.eq l_occupySize (JV.int 4)) (do pure (<- JR.ne l_surroundSize (JV.int 12)))) then
            l_isSurroundOffMap := (JV.bool true)
            pure ()
    if JR.truth (<- JR.cor (<- JR.eq l_occupySize (JV.int 0)) (do pure l_isSurroundOffMap)) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_groupInterface : JV := (JR.arg jargs 0)
    let mut l_isUnitProducer : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "RTSFormInput" this #[l_groupInterface]
    let _ <- jfields this
    JR.setField this "isUnitProducer" l_isUnitProducer
    let mut l_smallIntegerSingletonFactory : JV := (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    let mut l_basicColorFactory : JV := (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[])
    JR.setField this "buildOnPathGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "BUILD_ON_PATH"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "PINK"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    JR.setField this "spotTakenGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "SPOT_TAKEN"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "PINK"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    JR.setField this "selectBuildSpotGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "SELECT_BUILD_SPOT"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "PINK"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    JR.setField this "roadCollisionGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "ROAD_COLLISION"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "PINK"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    JR.setField this "noMoneyGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "NO_MONEY"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "PINK"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    JR.setField this "buildingCollisionGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "BUILDING_COLLISION"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "PINK"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    JR.setField this "structureToCloseCollisionGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "STRUCTURE_TO_CLOSE"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "PINK"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    JR.setField this "buildingGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "BUILDING"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "PINK"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    JR.setField this "mapEdgeGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "MAP_EDGE"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "PINK"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    pure this

initialize JR.registerClass {
    name := "BuildingRTSFormInput",
    javaName := "org.allbinary.game.input.form.BuildingRTSFormInput",
    super := "RTSFormInput",
    interfaces := #[],
    isInterface := false,
    fields := #[("isUnitProducer", (JV.bool false)), ("buildOnPathGameNotificationEvent", JV.null), ("spotTakenGameNotificationEvent", JV.null), ("selectBuildSpotGameNotificationEvent", JV.null), ("roadCollisionGameNotificationEvent", JV.null), ("noMoneyGameNotificationEvent", JV.null), ("buildingCollisionGameNotificationEvent", JV.null), ("structureToCloseCollisionGameNotificationEvent", JV.null), ("buildingGameNotificationEvent", JV.null), ("mapEdgeGameNotificationEvent", JV.null), ("dropCellPositionHistory", JV.null)],
    statics := #[],
    methods := #[
        ("setAllBinaryGameLayerManager_1", #["AllBinaryGameLayerManager"], false, m_setAllBinaryGameLayerManager_1), 
        ("processGameSpecific_5", #["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], false, m_processGameSpecific_5), 
        ("isPositionBlocked_0", #[], false, m_isPositionBlocked_0), 
        ("isDemoLocked_1", #["ABCustomItem"], false, m_isDemoLocked_1), 
        ("buildFromMotionInput_4", #["RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], false, m_buildFromMotionInput_4), 
        ("attemptBuild_4", #["RTSPlayerLayerInterface", "AllBinaryLayerManager", "RTSLayer", "int"], false, m_attemptBuild_4), 
        ("isBuildAttemptValid_2", #["RTSPlayerLayerInterface", "RTSLayer"], false, m_isBuildAttemptValid_2), 
        ("add_3", #["RTSPlayerLayerInterface", "AllBinaryLayerManager", "RTSLayer"], false, m_add_3), 
        ("isSurroundingCellsOffMap_1", #["RTSLayer"], false, m_isSurroundingCellsOffMap_1), 
        ("jinit_2", #["GroupArr", "boolean"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BuildingRTSFormInput


