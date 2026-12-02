-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.building
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BuildingLayer

def jfields (this : JV) : JM JV := do
    JR.setField this "timeDelayHelper" (<- JR.new "TimeDelayHelper" #[(JV.int 3000)])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createSimulated_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nullAnimationInterfaceFactoryInterface : JV := (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[])
    let mut l_nullIndexedAnimationInterfaceFactoryInterface : JV := (<- JR.callStatic "NullIndexedAnimationFactory" "getFactoryInstance_0" #[])
    return (<- JR.new "BuildingLayer" #[(<- JR.getStatic "RemoteInfo" "REMOTE_INFO"), (<- JR.callStatic "SimulatedBuildingPropertiesFactory" "getInstance_0" #[]), (<- JR.callStatic "AdvancedRTSProperties" "createPropertiesSimulated_0" #[]), (<- JR.getField (<- JR.callStatic "GroupFactory" "getInstance_0" #[]) "NULL_GROUP_ARRAY"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getStatic "Health" "NULL_HEALTH"), (<- JR.callStatic "NullRTSFormInputFactory" "getInstance_0" #[]), l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, (<- JR.callStatic "NullIndexedAnimationFactory" "getFactoryInstance_0" #[]), (<- JR.getStatic "RectangleFactory" "SINGLETON"), (JV.int 0), (JV.int 0)])


def m_initVisibility_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    let mut l_advancedRTSPlayerLayerInterface : JV := l_rtsPlayerLayerInterface
    if JR.truth (<- JR.call l_advancedRTSPlayerLayerInterface "isLocalPlayer_0" #[]) then
        JR.setField this "local" (JV.bool true)
        let _ := (<- JR.call this "addVisibility_0" #[])
        pure ()
    else
        JR.setField this "local" (JV.bool false)
        pure ()
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "initVisibility_1" #[l_rtsPlayerLayerInterface])
    pure JV.null


def m_construct_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "construct_1" #[l_rtsPlayerLayerInterface])
    let _ := (<- JR.call (<- JR.callStatic "TrackingEventHandler" "getInstance_0" #[]) "addListenerInterface_1" #[this])
    pure JV.null


def m_onMovement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_trackingEvent : JV := (JR.arg jargs 0)
    try
        let mut l_layerInterface : JV := (<- JR.call l_trackingEvent "getLayerInterface_0" #[])
        if JR.truth (<- JR.ne (<- JR.aget (<- JR.call l_layerInterface "getGroupInterface_0" #[]) (JV.int 0)) (<- JR.aget (<- JR.callInherited this "BuildingLayer" "getGroupInterface_0" #[]) (JV.int 0))) then
            let _ := (<- JR.call l_layerInterface "onMovementFound_1" #[(<- JR.getField this "trackingEvent")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getInherited this "BuildingLayer" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BuildingLayer" "commonStrings") "EXCEPTION"), this, (JV.str "onMovement"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_processBuiltTick_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryLayerManager : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.callInherited this "BuildingLayer" "getHealthInterface_0" #[]) "isDamaged_0" #[]) then
        let _ := (<- JR.callInherited this "BuildingLayer" "setAnimationInterface_1" #[(<- JR.getInherited this "BuildingLayer" "destroyAnimationInterface")])
        pure ()
    if JR.truth (JR.not (<- JR.call (<- JR.callInherited this "BuildingLayer" "getHealthInterface_0" #[]) "isAlive_0" #[])) then
        if JR.truth (<- JR.callInherited this "BuildingLayer" "isReadyForExplosion_0" #[]) then
            let mut l_currentFrame : JV := (JR.asI (<- JR.call (<- JR.getInherited this "BuildingLayer" "destroyAnimationInterface") "getFrame_0" #[]))
            let mut l_size : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getInherited this "BuildingLayer" "destroyAnimationInterface") "getSize_0" #[]) (JV.int 1)))
            if JR.truth (<- JR.cand (<- JR.eq l_currentFrame l_size) (do pure (JR.not (<- JR.call (<- JR.getField this "timeDelayHelper") "isTimeTNT_0" #[])))) then
                if JR.truth (JR.not (<- JR.call (<- JR.callInherited this "BuildingLayer" "getHealthInterface_0" #[]) "isAlive_0" #[])) then
                    let _ := (<- JR.call this "setDestroyed_1" #[(JV.bool true)])
                    pure ()
                pure ()
            else
                let _ := (<- JR.call (<- JR.getInherited this "BuildingLayer" "destroyAnimationInterface") "nextFrame_0" #[])
                pure ()
            pure ()
        else
            let _ := (<- JR.callInherited this "BuildingLayer" "setAnimationInterface_1" #[(<- JR.getInherited this "BuildingLayer" "destroyAnimationInterface")])
            let _ := (<- JR.call (<- JR.callStatic "SecondaryPlayerQueueFactory" "getInstance_0" #[]) "add_1" #[(<- JR.callStatic "ExplosionBasicSound" "getInstance_0" #[])])
            let _ := (<- JR.call (<- JR.getInherited this "BuildingLayer" "shakeListener") "onSmallShakeEvent_0" #[])
            let _ := (<- JR.call (<- JR.getInherited this "BuildingLayer" "vibration") "vibrate_3" #[(<- JR.getInherited this "BuildingLayer" "duration"), (JV.int 0), (JV.int 0)])
            let _ := (<- JR.call (<- JR.getField this "timeDelayHelper") "setStartTimeTNT_0" #[])
            let _ := (<- JR.callInherited this "BuildingLayer" "setReadyForExplosion_1" #[(JV.bool true)])
            pure ()
        pure ()
    else
        let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "processBuiltTick_1" #[l_allBinaryLayerManager])
        pure ()
    let _ := (<- JR.call (<- JR.getInherited this "BuildingLayer" "indexedButShouldBeRotationAnimationInterface") "nextFrame_0" #[])
    pure JV.null


def m_calculateEfficiency_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "efficiencyPerLevel"))


def m_getCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_total : JV := (JR.asJ (<- JR.call (<- JR.callStatic "RTSLayerUtil" "getInstance_0" #[]) "getCostExponential_1" #[(JR.toJ ((<- JR.mul (<- JR.callInherited this "BuildingLayer" "getLevel_0" #[]) (<- JR.call this "getBuildingLevelCost_0" #[]))))]))
    return (JR.asI (JR.toI l_total))


def m_getDowngradeCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_downgradeCost : JV := (JR.asJ (<- JR.call (<- JR.callStatic "RTSLayerUtil" "getInstance_0" #[]) "getCostExponential_1" #[(JR.toJ ((<- JR.mul ((<- JR.sub (<- JR.callInherited this "BuildingLayer" "getLevel_0" #[]) (JV.int 1))) (<- JR.call this "getBuildingLevelCost_0" #[]))))]))
    let _ := (<- JR.call (<- JR.getInherited this "BuildingLayer" "logUtil") "putF_3" #[(<- JR.concat (JV.str "Cost: ") l_downgradeCost), this, (JV.str "getDowngradeCost")])
    return (JR.asI (<- JR.div (<- JR.mul (JR.toI l_downgradeCost) (JV.int 9)) (JV.int 10)))


def m_getUpgradeCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_upgradeCost : JV := (JR.asJ (<- JR.call (<- JR.callStatic "RTSLayerUtil" "getInstance_0" #[]) "getCostExponential_1" #[(JR.toJ ((<- JR.mul ((<- JR.add (<- JR.callInherited this "BuildingLayer" "getLevel_0" #[]) (JV.int 1))) (<- JR.call this "getBuildingLevelCost_0" #[]))))]))
    return (JR.asI (JR.toI l_upgradeCost))


def m_downgrade_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "downgrade_0" #[])
    let _ := (<- JR.call this "setProductivity_1" #[(<- JR.sub (<- JR.call this "getProductivity_0" #[]) (JV.int 1))])
    let _ := (<- JR.call this "setEfficiency_1" #[(<- JR.sub (<- JR.call this "getEfficiency_0" #[]) (<- JR.call this "calculateEfficiency_0" #[]))])
    let _ := (<- JR.call (<- JR.callInherited this "BuildingLayer" "getHealthInterface_0" #[]) "setMaxHealth_1" #[(<- JR.sub (<- JR.call (<- JR.callInherited this "BuildingLayer" "getHealthInterface_0" #[]) "getMaxHealth_0" #[]) ((<- JR.mul ((<- JR.add (<- JR.callInherited this "BuildingLayer" "getLevel_0" #[]) (JV.int 1))) (JV.int 100))))])
    pure JV.null


def m_upgrade_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "upgrade_0" #[])
    let _ := (<- JR.call this "setProductivity_1" #[(<- JR.add (<- JR.call this "getProductivity_0" #[]) (JV.int 1))])
    let _ := (<- JR.call this "setEfficiency_1" #[(<- JR.add (<- JR.call this "getEfficiency_0" #[]) (<- JR.call this "calculateEfficiency_0" #[]))])
    let _ := (<- JR.call (<- JR.callInherited this "BuildingLayer" "getHealthInterface_0" #[]) "setMaxHealth_1" #[(<- JR.add (<- JR.call (<- JR.callInherited this "BuildingLayer" "getHealthInterface_0" #[]) "getMaxHealth_0" #[]) ((<- JR.mul (<- JR.callInherited this "BuildingLayer" "getLevel_0" #[]) (JV.int 100))))])
    pure JV.null


def m_getBuildingLevelCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "buildingLevelCost"))


def m_setBuildingLevelCost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buildingLevelCost : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "buildingLevelCost" (JR.asI l_buildingLevelCost)
    pure JV.null


def m_getProductivity_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "productivity"))


def m_setProductivity_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_productivity : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "productivity" (JR.asI l_productivity)
    pure JV.null


def m_getEfficiency_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "efficiency"))


def m_setEfficiency_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_efficiency : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "efficiency" (JR.asI l_efficiency)
    pure JV.null


def m_generateMoveOutOfBuildAreaPaths_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_occupyList : JV := (<- JR.call (<- JR.getInherited this "BuildingLayer" "geographicMapCellPositionAreaBase") "getOccupyingGeographicMapCellPositionList_0" #[])
    let mut l_surroundList : JV := (<- JR.call (<- JR.getInherited this "BuildingLayer" "geographicMapCellPositionAreaBase") "getSurroundingGeographicMapCellPositionList_0" #[])
    let mut l_NO_DIRECTION : JV := (<- JR.getField (<- JR.callStatic "DirectionFactory" "getInstance_0" #[]) "NO_DIRECTION")
    let mut l_geographicMapDirectionUtil : JV := (<- JR.callStatic "GeographicMapDirectionUtil" "getInstance_0" #[])
    let mut l_pathsList : JV := JV.null
    let mut l_occupyGeographicMapCellPosition : JV := JV.null
    let mut l_surroundGeographicMapCellPosition : JV := JV.null
    let mut l_list : JV := JV.null
    if true then
        let mut l_index2 : JV := (JR.asI (<- JR.sub (<- JR.call l_occupyList "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index2 (JV.int 0))) then break
            l_pathsList := (<- JR.new "BasicArrayListD" #[])
            l_occupyGeographicMapCellPosition := (<- JR.call l_occupyList "get_1" #[l_index2])
            if true then
                let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_surroundList "size_0" #[]) (JV.int 1)))
                repeat
                    if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                    l_surroundGeographicMapCellPosition := (<- JR.call l_surroundList "get_1" #[l_index])
                    if JR.truth (<- JR.ne (<- JR.call l_geographicMapDirectionUtil "getEightDirectionFromCellPositionToAdjacentCellPosition_2" #[l_surroundGeographicMapCellPosition, l_occupyGeographicMapCellPosition]) l_NO_DIRECTION) then
                        l_list := (<- JR.new "BasicArrayListS" #[(JV.int 1)])
                        let _ := (<- JR.call l_list "add_1" #[l_surroundGeographicMapCellPosition])
                        let _ := (<- JR.call l_pathsList "add_1" #[l_list])
                        pure ()
                    l_index := (JR.dec l_index)
                    pure ()
                pure ()
            let _ := (<- JR.call (<- JR.getField this "pathsHashtable") "put_2" #[l_occupyGeographicMapCellPosition, l_pathsList])
            l_index2 := (JR.dec l_index2)
            pure ()
        pure ()
    pure JV.null


def m_getMoveOutOfBuildAreaPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_pathsList : JV := (<- JR.call (<- JR.getField this "pathsHashtable") "get_1" #[l_geographicMapCellPosition])
    return l_pathsList


def m_getEndGeographicMapCellPositionList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getInherited this "BuildingLayer" "geographicMapCellPositionAreaBase") "getSurroundingGeographicMapCellPositionList_0" #[])


def m_shouldHandleStartSameAsEnd_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.callInherited this "BuildingLayer" "isVisible_0" #[]) then
        let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "paint_1" #[l_graphics])
        let _ := (<- JR.call (<- JR.getField this "damageFloatersPaintableInterface") "paint_1" #[l_graphics])
        let _ := (<- JR.call (<- JR.getField this "healthBar") "paint_1" #[l_graphics])
        pure ()
    pure JV.null


def m_damage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_damage : JV := (JR.asI (JR.arg jargs 0))
    let mut l_damageType : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "damage_2" #[l_damage, l_damageType])
    let _ := (<- JR.call (<- JR.getField this "damageFloaters") "add_1" #[l_damage])
    if JR.truth (<- JR.gt l_damage (JV.int 0)) then
        let _ := (<- JR.call (<- JR.callInherited this "BuildingLayer" "getHealthInterface_0" #[]) "damage_1" #[l_damage])
        pure ()
    pure JV.null


def m_getDamage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_damageType : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (JV.int 0))


def m_addVisibility_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPositionArea : JV := (<- JR.getInherited this "BuildingLayer" "geographicMapCellPositionAreaBase")
    let mut l_occupyList : JV := (<- JR.call l_geographicMapCellPositionArea "getOccupyingGeographicMapCellPositionList_0" #[])
    let _ := (<- JR.call (<- JR.callStatic "VisibleCellPositionsSingleton" "getInstance_0" #[]) "addStationaryCellPositions_1" #[l_occupyList])
    let mut l_surroundList : JV := (<- JR.call l_geographicMapCellPositionArea "getSurroundingGeographicMapCellPositionList_0" #[])
    let _ := (<- JR.call (<- JR.callStatic "VisibleCellPositionsSingleton" "getInstance_0" #[]) "addStationaryCellPositions_1" #[l_surroundList])
    pure JV.null


def m_removeVisibility_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_occupyList : JV := (<- JR.call (<- JR.getInherited this "BuildingLayer" "geographicMapCellPositionAreaBase") "getOccupyingGeographicMapCellPositionList_0" #[])
    let _ := (<- JR.call (<- JR.callStatic "VisibleCellPositionsSingleton" "getInstance_0" #[]) "removeStationaryCellPositions_1" #[l_occupyList])
    let mut l_surroundList : JV := (<- JR.call (<- JR.getInherited this "BuildingLayer" "geographicMapCellPositionAreaBase") "getSurroundingGeographicMapCellPositionList_0" #[])
    let _ := (<- JR.call (<- JR.callStatic "VisibleCellPositionsSingleton" "getInstance_0" #[]) "removeStationaryCellPositions_1" #[l_surroundList])
    pure JV.null


def m_setDestroyed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_destroyed : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "setDestroyed_1" #[l_destroyed])
    if JR.truth (<- JR.callInherited this "BuildingLayer" "isDestroyed_0" #[]) then
        let _ := (<- JR.call (<- JR.callStatic "DropCellPositionHistory" "getInstance_0" #[]) "removeAll_1" #[this])
        let _ := (<- JR.call (<- JR.callStatic "TrackingEventHandler" "getInstance_0" #[]) "removeListener_1" #[this])
        if JR.truth (<- JR.getField this "local") then
            let _ := (<- JR.call this "removeVisibility_0" #[])
            pure ()
        if JR.truth (JR.not (<- JR.call (<- JR.callInherited this "BuildingLayer" "getHealthInterface_0" #[]) "isAlive_0" #[])) then
            let mut l_damage : JV := (JR.asI (<- JR.call (<- JR.callInherited this "BuildingLayer" "getHealthInterface_0" #[]) "getMaxHealth_0" #[]))
            if JR.truth (<- JR.gt l_damage (JV.int 10)) then
                let _ := (<- JR.call (<- JR.callStatic "SecondaryPlayerQueueFactory" "getInstance_0" #[]) "add_1" #[(<- JR.callStatic "ExplosionBasicSound" "getInstance_0" #[])])
                if JR.truth (<- JR.lt l_damage (JV.int 100)) then
                    let _ := (<- JR.call (<- JR.getInherited this "BuildingLayer" "shakeListener") "onSmallShakeEvent_0" #[])
                    let _ := (<- JR.call (<- JR.getInherited this "BuildingLayer" "vibration") "vibrate_3" #[(<- JR.getInherited this "BuildingLayer" "duration"), (JV.int 0), (JV.int 0)])
                    pure ()
                else
                    if JR.truth (<- JR.lt l_damage (JV.int 1000)) then
                        let _ := (<- JR.call (<- JR.getInherited this "BuildingLayer" "shakeListener") "onMediumShakeEvent_0" #[])
                        let _ := (<- JR.call (<- JR.getInherited this "BuildingLayer" "vibration") "vibrate_3" #[(<- JR.mul (<- JR.getInherited this "BuildingLayer" "duration") (JV.int 2)), (JV.int 0), (JV.int 0)])
                        pure ()
                    else
                        if JR.truth (<- JR.lt l_damage (JV.int 3000)) then
                            let _ := (<- JR.call (<- JR.getInherited this "BuildingLayer" "shakeListener") "onLargeShakeEvent_0" #[])
                            let _ := (<- JR.call (<- JR.getInherited this "BuildingLayer" "vibration") "vibrate_3" #[(<- JR.mul (<- JR.getInherited this "BuildingLayer" "duration") (JV.int 4)), (JV.int 0), (JV.int 0)])
                            pure ()
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_createHudPaintable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buildingInfoHudPaintable : JV := (<- JR.callStatic "BuildingInfoHudPaintable" "getInstance_0" #[])
    let _ := (<- JR.call l_buildingInfoHudPaintable "setBasicColorP_1" #[(<- JR.call (<- JR.getInherited this "BuildingLayer" "allBinaryGameLayerManagerP") "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call l_buildingInfoHudPaintable "setRtsLayer_1" #[this])
    return l_buildingInfoHudPaintable


def m_getHudPaintable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buildingInfoHudPaintable : JV := (<- JR.callStatic "BuildingInfoHudPaintable" "getInstance_0" #[])
    return l_buildingInfoHudPaintable


def m_getType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.callStatic "BuildingLayer" "getStaticType_0" #[]))


def m_getStaticType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 2))


def m_getRotationAnimationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AdvancedRTSGameLayer" this "getRotationAnimationInterface_0" #[])


def m_setFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "setFrame_1" #[l_index])
    pure JV.null


def jinit_17 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_remoteInfo : JV := (JR.arg jargs 0)
    let mut l_buildingPropertiesFactory : JV := (JR.arg jargs 1)
    let mut l_advancedRTSProperties : JV := (JR.arg jargs 2)
    let mut l_groupInterface : JV := (JR.arg jargs 3)
    let mut l_rootName : JV := (JR.arg jargs 4)
    let mut l_name : JV := (JR.arg jargs 5)
    let mut l_healthInterface : JV := (JR.arg jargs 6)
    let mut l_rtsFormInput : JV := (JR.arg jargs 7)
    let mut l_animationInterfaceFactoryInterface : JV := (JR.arg jargs 8)
    let mut l_emptyAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 9)
    let mut l_baseAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 10)
    let mut l_buildAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 11)
    let mut l_verticleBuildAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 12)
    let mut l_proceduralAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 13)
    let mut l_rectangle : JV := (JR.arg jargs 14)
    let mut l_x : JV := (JR.asI (JR.arg jargs 15))
    let mut l_y : JV := (JR.asI (JR.arg jargs 16))
    let _ <- JR.superInit "AdvancedRTSGameLayer" this #[l_remoteInfo, (<- JR.getStatic "NullPathFindingLayer" "NULL_PATH_FINDING_LAYER"), l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, (<- JR.new "TileLayerPositionIntoViewPosition" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "BuildingLayer" "setCollidableInferface_1" #[(<- JR.new "CollidableRTSBehavior" #[(JV.bool true)])])
    let _ := (<- JR.call (<- JR.callInherited this "BuildingLayer" "getWaypointBehavior_0" #[]) "setWaypoint_1" #[(<- JR.new "Waypoint" #[this, (<- JR.callStatic "SelectSound" "getInstance_0" #[])])])
    JR.setField this "damageFloaters" (<- JR.call l_buildingPropertiesFactory "getDamageFloaters_1" #[this])
    JR.setField this "damageFloatersPaintableInterface" (<- JR.getField l_buildingPropertiesFactory "damageFloatersPaintableInterface")
    JR.setField this "healthBar" (<- JR.call l_buildingPropertiesFactory "getHealthBar_1" #[this])
    JR.setField this "pathsHashtable" (<- JR.call l_buildingPropertiesFactory "getHashtable_0" #[])
    let _ := (<- JR.callInherited this "BuildingLayer" "setMaxLevel_1" #[(JV.int 30)])
    let _ := (<- JR.call this "setProductivity_1" #[(JV.int 1)])
    let _ := (<- JR.call this "setEfficiency_1" #[(<- JR.call this "calculateEfficiency_0" #[])])
    JR.setField this "efficiencyPerLevel" (JR.asI (<- JR.call l_buildingPropertiesFactory "getEfficiencyPerLevel_1" #[this]))
    JR.setField this "efficiency" (JR.asI (<- JR.getField this "efficiencyPerLevel"))
    let _ := (<- JR.call this "generateMoveOutOfBuildAreaPaths_0" #[])
    JR.setField this "trackingEvent" (<- JR.call l_buildingPropertiesFactory "getTrackingEvent_1" #[this])
    pure this

initialize JR.registerClass {
    name := "BuildingLayer",
    javaName := "org.allbinary.game.layer.building.BuildingLayer",
    super := "AdvancedRTSGameLayer",
    interfaces := #["RotationAnimationInterfaceCompositeInterface", "TrackingEventListenerInterface"],
    isInterface := false,
    fields := #[("buildingLevelCost", (JV.int 0)), ("productivity", (JV.int 0)), ("efficiency", (JV.int 0)), ("efficiencyPerLevel", (JV.int 0)), ("trackingEvent", JV.null), ("damageFloaters", JV.null), ("damageFloatersPaintableInterface", JV.null), ("healthBar", JV.null), ("pathsHashtable", JV.null), ("local", (JV.bool false)), ("timeDelayHelper", JV.null)],
    statics := #[],
    methods := #[
        ("createSimulated_0", #[], true, m_createSimulated_0), 
        ("initVisibility_1", #["RTSPlayerLayerInterface"], false, m_initVisibility_1), 
        ("construct_1", #["RTSPlayerLayerInterface"], false, m_construct_1), 
        ("onMovement_1", #["TrackingEvent"], false, m_onMovement_1), 
        ("processBuiltTick_1", #["AllBinaryLayerManager"], false, m_processBuiltTick_1), 
        ("calculateEfficiency_0", #[], false, m_calculateEfficiency_0), 
        ("getCost_0", #[], false, m_getCost_0), 
        ("getDowngradeCost_0", #[], false, m_getDowngradeCost_0), 
        ("getUpgradeCost_0", #[], false, m_getUpgradeCost_0), 
        ("downgrade_0", #[], false, m_downgrade_0), 
        ("upgrade_0", #[], false, m_upgrade_0), 
        ("getBuildingLevelCost_0", #[], false, m_getBuildingLevelCost_0), 
        ("setBuildingLevelCost_1", #["int"], false, m_setBuildingLevelCost_1), 
        ("getProductivity_0", #[], false, m_getProductivity_0), 
        ("setProductivity_1", #["int"], false, m_setProductivity_1), 
        ("getEfficiency_0", #[], false, m_getEfficiency_0), 
        ("setEfficiency_1", #["int"], false, m_setEfficiency_1), 
        ("generateMoveOutOfBuildAreaPaths_0", #[], false, m_generateMoveOutOfBuildAreaPaths_0), 
        ("getMoveOutOfBuildAreaPath_1", #["GeographicMapCellPosition"], false, m_getMoveOutOfBuildAreaPath_1), 
        ("getEndGeographicMapCellPositionList_0", #[], false, m_getEndGeographicMapCellPositionList_0), 
        ("shouldHandleStartSameAsEnd_0", #[], false, m_shouldHandleStartSameAsEnd_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("damage_2", #["int", "int"], false, m_damage_2), 
        ("getDamage_1", #["int"], false, m_getDamage_1), 
        ("addVisibility_0", #[], false, m_addVisibility_0), 
        ("removeVisibility_0", #[], false, m_removeVisibility_0), 
        ("setDestroyed_1", #["boolean"], false, m_setDestroyed_1), 
        ("createHudPaintable_0", #[], false, m_createHudPaintable_0), 
        ("getHudPaintable_0", #[], false, m_getHudPaintable_0), 
        ("getType_0", #[], false, m_getType_0), 
        ("getStaticType_0", #[], true, m_getStaticType_0), 
        ("getRotationAnimationInterface_0", #[], false, m_getRotationAnimationInterface_0), 
        ("setFrame_1", #["int"], false, m_setFrame_1), 
        ("jinit_17", #["RemoteInfo", "BuildingPropertiesFactory", "AdvancedRTSProperties", "GroupArr", "String", "String", "Health", "RTSFormInput", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "ProceduralAnimationInterfaceFactoryInterface", "Rectangle", "int", "int"], false, jinit_17)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BuildingLayer


