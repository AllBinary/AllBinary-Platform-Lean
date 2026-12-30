-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSLayer

def jfields (this : JV) : JM JV := do
    JR.setField this "debug" (JV.bool true)
    JR.setField this "showMoreCaptionStates" (<- JR.getField this "debug")
    JR.setField this "inputProcessorArray" (<- JR.newArray "L" 1 #[(<- JR.getField (<- JR.callStatic "InputFactory" "getInstance_0" #[]) "MAX")])
    JR.setField this "rtsLayer2LogHelper" (<- JR.callStatic "RTSLayer2LogHelper" "getInstance_0" #[])
    JR.setField this "waypointLogHelperP" (<- JR.callStatic "WaypointLogHelper" "getInstance_0" #[])
    JR.setField this "waypoint2LogHelperP" (<- JR.callStatic "Waypoint2LogHelper" "getInstance_0" #[])
    JR.setField this "waypointRunnableLogHelperP" (<- JR.callStatic "WaypointRunnableLogHelper" "getInstance_0" #[])
    JR.setField this "buildFrameTimeHelper" (<- JR.new "TimeDelayHelper" #[(JV.int 50)])
    JR.setField this "fireTimeHelper" (<- JR.new "TimeDelayHelper" #[(JV.int 700)])
    JR.setField this "hashtable" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])
    JR.setField this "BUILD_VALUE" (JR.asI (JV.int 63))
    JR.setField this "healthInterface" (<- JR.getStatic "Health" "NULL_HEALTH")
    JR.setField this "level" (JR.asI (JV.int 1))
    JR.setField this "maxLevel" (JR.asI (JV.int 1))
    JR.setField this "hackVerticleBuild" (JR.asI (<- JR.getField this "BUILD_VALUE"))
    JR.setField this "slightAngle" (JR.asI (JV.int 0))
    JR.setField this "destroyed" (JV.bool false)
    JR.setField this "selected" (JV.bool false)
    JR.setField this "rtsLayerUtil" (<- JR.callStatic "RTSLayerUtil" "getInstance_0" #[])
    JR.setField this "layerDistanceUtil" (<- JR.callStatic "LayerDistanceUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createSimulatedInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_remoteInfo : JV := (JR.arg jargs 0)
    let mut l_nullAnimationInterfaceFactoryInterface : JV := (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[])
    let mut l_nullIndexedAnimationInterfaceFactoryInterface : JV := (<- JR.callStatic "NullIndexedAnimationFactory" "getFactoryInstance_0" #[])
    return (<- JR.new "RTSLayer" #[(<- JR.getStatic "RemoteInfo" "REMOTE_INFO"), (<- JR.getField (<- JR.callStatic "GroupFactory" "getInstance_0" #[]) "NULL_GROUP_ARRAY"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getStatic "Health" "NULL_HEALTH"), (<- JR.callStatic "NullRTSFormInputFactory" "getInstance_0" #[]), l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, (<- JR.callStatic "NullIndexedAnimationFactory" "getFactoryInstance_0" #[]), (<- JR.getStatic "RectangleFactory" "SINGLETON"), (JV.int 0), (JV.int 0), (<- JR.new "TileLayerPositionIntoViewPosition" #[])])


def m_setAllBinaryGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "MultiPlayerGameLayer" this "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
    let mut l_geographicMapCompositeInterface : JV := (<- JR.getInherited this "RTSLayer" "allBinaryGameLayerManagerP")
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let mut l_tiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
    let mut l_viewPosition2 : JV := (<- JR.callInherited this "RTSLayer" "getViewPosition_0" #[])
    let _ := (<- JR.call l_viewPosition2 "setTiledLayer_1" #[l_tiledLayer])
    let _ := (<- JR.call this "updateWaypointBehavior_1" #[l_geographicMapInterface])
    pure JV.null


def m_updateWaypointBehavior_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "geographicMapCellPositionAreaBase") "update_1" #[l_geographicMapInterface])
    pure JV.null


def m_construct_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "ViewPositionEventHandler" "getInstance_0" #[]) "addListener_1" #[this])
    JR.setField this "animationInterface" (<- JR.getField this "buildAnimationInterface")
    JR.setField this "hackVerticleBuild" (JR.asI (JV.int 0))
    pure JV.null


def m_select_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "rangeAnimation" (<- JR.getField this "initRangeAnimation")
    JR.setField this "sensorRangeAnimation" (<- JR.getField this "initSensorRangeAnimation")
    let _ := (<- JR.call this "setSelected_1" #[(JV.bool true)])
    pure JV.null


def m_deselect_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animation : JV := (<- JR.call (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)])
    JR.setField this "rangeAnimation" l_animation
    JR.setField this "sensorRangeAnimation" l_animation
    let _ := (<- JR.call this "setSelected_1" #[(JV.bool false)])
    pure JV.null


def m_setSelected_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selected : JV := (JR.arg jargs 0)
    JR.setField this "selected" l_selected
    pure JV.null


def m_isSelected_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "selected")


def m_getPercentComplete_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "percentCompleteP"))


def m_getScrollSelectionForm_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "ScrollSelectionForm" "getNullScrollSelectionForm_0" #[])


def m_initInputProcessors_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callStatic "GameInputProcessorUtil" "init_1" #[(<- JR.getField this "inputProcessorArray")])
    pure JV.null


def m_processBuiltTick_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryLayerManager : JV := (JR.arg jargs 0)
    JR.setField this "animationInterface" (<- JR.getField this "indexedButShouldBeRotationAnimationInterface")
    pure JV.null


def m_processTick_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryLayerManager : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.call this "isCompleted_0" #[]) then
            let _ := (<- JR.call this "processBuiltTick_1" #[l_allBinaryLayerManager])
            pure ()
        else
            let _ := (<- JR.call this "build_0" #[])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getInherited this "RTSLayer" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "RTSLayer" "commonStrings") "EXCEPTION"), this, (JV.str "processTick"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_processInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    pure JV.null


def m_reload_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_onMovement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_trackingEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_onMovementFound_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_trackingEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "MultiPlayerGameLayer" this "paintFirst_1" #[l_graphics])
    let mut l_viewPosition : JV := (<- JR.callInherited this "RTSLayer" "getViewPosition_0" #[])
    let mut l_viewX : JV := (JR.asI (<- JR.call l_viewPosition "getX_0" #[]))
    let mut l_viewY : JV := (JR.asI (<- JR.call l_viewPosition "getY_0" #[]))
    let _ := (<- JR.call (<- JR.call this "getAnimationInterface_0" #[]) "paintXY_3" #[l_graphics, l_viewX, l_viewY])
    pure JV.null


def m_damage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_damage : JV := (JR.asI (JR.arg jargs 0))
    let mut l_damageType : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def m_getSourceId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getStatic "RTSLayer" "id"))


def m_downgrade_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "rtsLayerUtil") "downgrade_1" #[this])
    pure JV.null


def m_upgrade_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "rtsLayerUtil") "upgrade_1" #[this])
    pure JV.null


def m_isCompleted_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.lt (<- JR.getField this "hackVerticleBuild") (<- JR.getField this "BUILD_VALUE")) then
        return (JV.bool false)
    else
        return (JV.bool true)
    pure JV.null


def m_build_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getField this "buildFrameTimeHelper") "isTimeTNT_0" #[]) then
        JR.setField this "animationInterface" (<- JR.getField this "buildAnimationInterface")
        let _ := (<- JR.call (<- JR.getField this "verticleBuildAnimationInterface") "nextFrame_0" #[])
        JR.setField this "hackVerticleBuild" (JR.inc (<- JR.getField this "hackVerticleBuild"))
        pure ()
    JR.setField this "percentCompleteP" (JR.asI (<- JR.div (<- JR.mul (JV.int 100) (<- JR.getField this "hackVerticleBuild")) (<- JR.getField this "BUILD_VALUE")))
    let _ := (<- JR.call (<- JR.call this "getHudPaintable_0" #[]) "updateInfo_0" #[])
    pure JV.null


def m_isSelfUpgradeable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_getCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "rtsLayerUtil") "getCost_1" #[this]))


def m_getDowngradeCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "rtsLayerUtil") "getDowngradeCost_1" #[this]))


def m_getUpgradeCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "rtsLayerUtil") "getUpgradeCost_1" #[this]))


def m_isUpgradeable_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.lt (<- JR.call this "getLevel_0" #[]) (<- JR.call this "getMaxLevel_0" #[])) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_isDowngradeable_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.gt (<- JR.call this "getLevel_0" #[]) (JV.int 1)) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_getLevel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "level"))


def m_setLevel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_level : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "level" (JR.asI l_level)
    pure JV.null


def m_getVerticleBuildAnimationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "verticleBuildAnimationInterface")


def m_getAnimationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "animationInterface")


def m_setAnimationInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationInterface : JV := (JR.arg jargs 0)
    JR.setField this "animationInterface" l_animationInterface
    pure JV.null


def m_setTarget_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_targetGameLayer : JV := (JR.arg jargs 0)
    let mut l_anotherTargetDistance : JV := (JR.asI (<- JR.call (<- JR.getField this "layerDistanceUtil") "getDistance_2" #[this, l_targetGameLayer]))
    let mut l_waypointBehaviorBase : JV := (<- JR.call this "getWaypointBehavior_0" #[])
    let _ := (<- JR.call l_waypointBehaviorBase "setTargetWithDistance_2" #[l_targetGameLayer, l_anotherTargetDistance])
    pure JV.null


def m_createHudPaintable_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getHudPaintable_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getMaxLevel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "maxLevel"))


def m_setMaxLevel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxLevel : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "maxLevel" (JR.asI l_maxLevel)
    pure JV.null


def m_getHealthInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "healthInterface")


def m_setHealthInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_healthInterface : JV := (JR.arg jargs 0)
    JR.setField this "healthInterface" l_healthInterface
    pure JV.null


def m_getRTSFormInput_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "rtsFormInput")


def m_isDestroyed_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "destroyed")


def m_setDestroyed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_destroyed : JV := (JR.arg jargs 0)
    JR.setField this "destroyed" l_destroyed
    if JR.truth (<- JR.call this "isDestroyed_0" #[]) then
        let _ := (<- JR.call (<- JR.callStatic "DestroyedLayerProcessor" "getInstance_0" #[]) "add_1" #[this])
        let _ := (<- JR.call (<- JR.callStatic "ViewPositionEventHandler" "getInstance_0" #[]) "removeListener_1" #[this])
        pure ()
    pure JV.null


def m_getEndGeographicMapCellPositionList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "geographicMapCellPositionAreaBase") "getOccupyingGeographicMapCellPositionList_0" #[])


def m_getGeographicMapCellPositionArea_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "geographicMapCellPositionAreaBase")


def m_shouldHandleStartSameAsEnd_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_handleCost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_getWaypointBehavior_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getParentLayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getRTSLayer2LogHelper_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "rtsLayer2LogHelper")


def m_getWaypointLogHelper_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "waypointLogHelperP")


def m_getWaypoint2LogHelper_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "waypoint2LogHelperP")


def m_getWaypointRunnableLogHelper_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "waypointRunnableLogHelperP")


def m_shouldAddWaypointFromBuilding_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_getCaptionAnimationHelper_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_isShowMoreCaptionStates_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "showMoreCaptionStates")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellHistory : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPositionBasicArrayList : JV := (JR.arg jargs 1)
    pure JV.null


def m_getCurrentGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getTopLeftGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getMoveOutOfBuildAreaPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_setClosestGeographicMapCellHistory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathsList : JV := (JR.arg jargs 0)
    pure JV.null


def m_teleportTo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    pure JV.null


def m_setLoad_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.asI (JR.arg jargs 0))
    pure JV.null


def m_getSurroundingGeographicMapCellPositionList_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_trackTo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_reason : JV := (JR.arg jargs 0)
    pure JV.null


def m_trackToDXY_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dx : JV := (JR.asI (JR.arg jargs 0))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def m_isWaypointListEmptyOrOnlyTargets_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_getTrackingEvent_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_buildingChase_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayer : JV := (JR.arg jargs 0)
    let mut l_cellPosition : JV := (JR.arg jargs 1)
    return (JV.bool false)


def m_allStop_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_getMinStaticType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 1))


def m_getMaxStaticType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 4))


def m_isRTSLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.ge (<- JR.call l_layerInterface "getType_0" #[]) (<- JR.callStatic "RTSLayer" "getMinStaticType_0" #[])) (do pure (<- JR.le (<- JR.call l_layerInterface "getType_0" #[]) (<- JR.callStatic "RTSLayer" "getMaxStaticType_0" #[])))) then
        return (JV.bool true)
    return (JV.bool false)


def m_implmentsTickableInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_implmentsGameInputInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_getRootName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "rootName")


def m_getRotationAnimationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "indexedButShouldBeRotationAnimationInterface")


def m_setFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.call this "getRotationAnimationInterface_0" #[]) "setFrame_1" #[l_index])
    pure JV.null


def m_setRotationAnimationInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rotationAnimationInterface : JV := (JR.arg jargs 0)
    JR.setField this "indexedButShouldBeRotationAnimationInterface" l_rotationAnimationInterface
    pure JV.null


def jinit_16 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_remoteInfo : JV := (JR.arg jargs 0)
    let mut l_groupInterface : JV := (JR.arg jargs 1)
    let mut l_rootName : JV := (JR.arg jargs 2)
    let mut l_name : JV := (JR.arg jargs 3)
    let mut l_healthInterface : JV := (JR.arg jargs 4)
    let mut l_rtsFormInput : JV := (JR.arg jargs 5)
    let mut l_animationInterfaceFactoryInterface : JV := (JR.arg jargs 6)
    let mut l_emptyAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 7)
    let mut l_baseAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 8)
    let mut l_buildAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 9)
    let mut l_verticleBuildAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 10)
    let mut l_proceduralAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 11)
    let mut l_rectangle : JV := (JR.arg jargs 12)
    let mut l_x : JV := (JR.asI (JR.arg jargs 13))
    let mut l_y : JV := (JR.asI (JR.arg jargs 14))
    let mut l_viewPosition : JV := (JR.arg jargs 15)
    let _ <- JR.superInit "MultiPlayerGameLayer" this #[l_remoteInfo, l_groupInterface, l_name, l_rectangle, l_viewPosition]
    let _ <- jfields this
    let _ := (<- JR.call this "initInputProcessors_0" #[])
    JR.setField this "rootName" l_rootName
    JR.setField this "healthInterface" l_healthInterface
    JR.setField this "rtsFormInput" l_rtsFormInput
    let _ := (<- JR.callInherited this "RTSLayer" "setPosition_3" #[l_x, l_y, (<- JR.getInherited this "RTSLayer" "z")])
    JR.setField this "verticleBuildAnimationInterface" (<- JR.call l_verticleBuildAnimationInterfaceFactoryInterface "getInstance_1" #[(JV.int 0)])
    JR.setField this "buildAnimationInterface" (<- JR.call l_buildAnimationInterfaceFactoryInterface "getInstance_1" #[(JV.int 0)])
    JR.setField this "baseAnimationInterface" (<- JR.call l_baseAnimationInterfaceFactoryInterface "getInstance_1" #[(JV.int 0)])
    JR.setField this "emptyAnimationInterface" (<- JR.call l_emptyAnimationInterfaceFactoryInterface "getInstance_1" #[(JV.int 0)])
    JR.setField this "indexedButShouldBeRotationAnimationInterface" (<- JR.call l_animationInterfaceFactoryInterface "getInstance_1" #[(JV.int 0)])
    JR.setField this "initAnimationInterface" (<- JR.getField this "indexedButShouldBeRotationAnimationInterface")
    JR.setField this "destroyAnimationInterface" (<- JR.call l_proceduralAnimationInterfaceFactoryInterface "getInstanceAnimation_1" #[(<- JR.getField this "indexedButShouldBeRotationAnimationInterface")])
    let mut l_animation : JV := (<- JR.call (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)])
    JR.setField this "rangeAnimation" l_animation
    JR.setField this "initRangeAnimation" l_animation
    JR.setField this "sensorRangeAnimation" l_animation
    JR.setField this "initSensorRangeAnimation" l_animation
    JR.setField this "animationInterface" (<- JR.getField this "initAnimationInterface")
    JR.setField this "geographicMapCellPositionAreaBase" (<- JR.new "GeographicMapCellPositionArea" #[this])
    pure this

initialize JR.registerClass {
    name := "RTSLayer",
    javaName := "org.allbinary.game.layer.RTSLayer",
    super := "MultiPlayerGameLayer",
    interfaces := #["TickableInterface", "GameInputInterface", "GameKeyEventSourceInterface", "RTSInterface", "PathFindingLayerInterface"],
    isInterface := false,
    fields := #[("debug", (JV.bool false)), ("showMoreCaptionStates", (JV.bool false)), ("inputProcessorArray", JV.null), ("rtsLayer2LogHelper", JV.null), ("waypointLogHelperP", JV.null), ("waypoint2LogHelperP", JV.null), ("waypointRunnableLogHelperP", JV.null), ("rtsFormInput", JV.null), ("verticleBuildAnimationInterface", JV.null), ("rangeAnimation", JV.null), ("initRangeAnimation", JV.null), ("sensorRangeAnimation", JV.null), ("initSensorRangeAnimation", JV.null), ("baseAnimationInterface", JV.null), ("buildFrameTimeHelper", JV.null), ("buildAnimationInterface", JV.null), ("animationInterface", JV.null), ("initAnimationInterface", JV.null), ("indexedButShouldBeRotationAnimationInterface", JV.null), ("emptyAnimationInterface", JV.null), ("destroyAnimationInterface", JV.null), ("fireTimeHelper", JV.null), ("rootName", JV.null), ("hashtable", JV.null), ("BUILD_VALUE", (JV.int 0)), ("geographicMapCellPositionAreaBase", JV.null), ("healthInterface", JV.null), ("level", (JV.int 0)), ("maxLevel", (JV.int 0)), ("hackVerticleBuild", (JV.int 0)), ("slightAngle", (JV.int 0)), ("percentCompleteP", (JV.int 0)), ("destroyed", (JV.bool false)), ("selected", (JV.bool false)), ("rtsLayerUtil", JV.null), ("layerDistanceUtil", JV.null)],
    statics := #[("id", (JR.asI (JV.int 0))), ("MAIN_INDEX", (JR.asI (JV.int 0))), ("SECONDARY_INDEX", (JR.asI (JV.int 1)))],
    methods := #[
        ("createSimulatedInstance_1", #["RemoteInfo"], true, m_createSimulatedInstance_1), 
        ("setAllBinaryGameLayerManager_1", #["AllBinaryGameLayerManager"], false, m_setAllBinaryGameLayerManager_1), 
        ("updateWaypointBehavior_1", #["BasicGeographicMap"], false, m_updateWaypointBehavior_1), 
        ("construct_1", #["RTSPlayerLayerInterface"], false, m_construct_1), 
        ("select_0", #[], false, m_select_0), 
        ("deselect_0", #[], false, m_deselect_0), 
        ("setSelected_1", #["boolean"], false, m_setSelected_1), 
        ("isSelected_0", #[], false, m_isSelected_0), 
        ("getPercentComplete_0", #[], false, m_getPercentComplete_0), 
        ("getScrollSelectionForm_0", #[], false, m_getScrollSelectionForm_0), 
        ("initInputProcessors_0", #[], false, m_initInputProcessors_0), 
        ("processBuiltTick_1", #["AllBinaryLayerManager"], false, m_processBuiltTick_1), 
        ("processTick_1", #["AllBinaryLayerManager"], false, m_processTick_1), 
        ("processInput_1", #["AllBinaryLayerManager"], false, m_processInput_1), 
        ("reload_0", #[], false, m_reload_0), 
        ("onMovement_1", #["TrackingEvent"], false, m_onMovement_1), 
        ("onMovementFound_1", #["TrackingEvent"], false, m_onMovementFound_1), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("damage_2", #["int", "int"], false, m_damage_2), 
        ("getSourceId_0", #[], false, m_getSourceId_0), 
        ("downgrade_0", #[], false, m_downgrade_0), 
        ("upgrade_0", #[], false, m_upgrade_0), 
        ("isCompleted_0", #[], false, m_isCompleted_0), 
        ("build_0", #[], false, m_build_0), 
        ("isSelfUpgradeable_0", #[], false, m_isSelfUpgradeable_0), 
        ("getCost_0", #[], false, m_getCost_0), 
        ("getDowngradeCost_0", #[], false, m_getDowngradeCost_0), 
        ("getUpgradeCost_0", #[], false, m_getUpgradeCost_0), 
        ("isUpgradeable_0", #[], false, m_isUpgradeable_0), 
        ("isDowngradeable_0", #[], false, m_isDowngradeable_0), 
        ("getLevel_0", #[], false, m_getLevel_0), 
        ("setLevel_1", #["int"], false, m_setLevel_1), 
        ("getVerticleBuildAnimationInterface_0", #[], false, m_getVerticleBuildAnimationInterface_0), 
        ("getAnimationInterface_0", #[], false, m_getAnimationInterface_0), 
        ("setAnimationInterface_1", #["Animation"], false, m_setAnimationInterface_1), 
        ("setTarget_1", #["PathFindingLayerInterface"], false, m_setTarget_1), 
        ("createHudPaintable_0", #[], false, m_createHudPaintable_0), 
        ("getHudPaintable_0", #[], false, m_getHudPaintable_0), 
        ("getMaxLevel_0", #[], false, m_getMaxLevel_0), 
        ("setMaxLevel_1", #["int"], false, m_setMaxLevel_1), 
        ("getHealthInterface_0", #[], false, m_getHealthInterface_0), 
        ("setHealthInterface_1", #["Health"], false, m_setHealthInterface_1), 
        ("getRTSFormInput_0", #[], false, m_getRTSFormInput_0), 
        ("isDestroyed_0", #[], false, m_isDestroyed_0), 
        ("setDestroyed_1", #["boolean"], false, m_setDestroyed_1), 
        ("getEndGeographicMapCellPositionList_0", #[], false, m_getEndGeographicMapCellPositionList_0), 
        ("getGeographicMapCellPositionArea_0", #[], false, m_getGeographicMapCellPositionArea_0), 
        ("shouldHandleStartSameAsEnd_0", #[], false, m_shouldHandleStartSameAsEnd_0), 
        ("handleCost_1", #["PathFindingLayerInterface"], false, m_handleCost_1), 
        ("getWaypointBehavior_0", #[], false, m_getWaypointBehavior_0), 
        ("getParentLayer_0", #[], false, m_getParentLayer_0), 
        ("getRTSLayer2LogHelper_0", #[], false, m_getRTSLayer2LogHelper_0), 
        ("getWaypointLogHelper_0", #[], false, m_getWaypointLogHelper_0), 
        ("getWaypoint2LogHelper_0", #[], false, m_getWaypoint2LogHelper_0), 
        ("getWaypointRunnableLogHelper_0", #[], false, m_getWaypointRunnableLogHelper_0), 
        ("shouldAddWaypointFromBuilding_0", #[], false, m_shouldAddWaypointFromBuilding_0), 
        ("getCaptionAnimationHelper_0", #[], false, m_getCaptionAnimationHelper_0), 
        ("isShowMoreCaptionStates_0", #[], false, m_isShowMoreCaptionStates_0), 
        ("init_2", #["GeographicMapCellHistory", "BasicArrayList"], false, m_init_2), 
        ("getCurrentGeographicMapCellPosition_0", #[], false, m_getCurrentGeographicMapCellPosition_0), 
        ("getTopLeftGeographicMapCellPosition_0", #[], false, m_getTopLeftGeographicMapCellPosition_0), 
        ("getMoveOutOfBuildAreaPath_1", #["GeographicMapCellPosition"], false, m_getMoveOutOfBuildAreaPath_1), 
        ("setClosestGeographicMapCellHistory_1", #["BasicArrayList"], false, m_setClosestGeographicMapCellHistory_1), 
        ("teleportTo_1", #["GeographicMapCellPosition"], false, m_teleportTo_1), 
        ("setLoad_1", #["int"], false, m_setLoad_1), 
        ("getSurroundingGeographicMapCellPositionList_0", #[], false, m_getSurroundingGeographicMapCellPositionList_0), 
        ("trackTo_1", #["String"], false, m_trackTo_1), 
        ("trackToDXY_2", #["int", "int"], false, m_trackToDXY_2), 
        ("isWaypointListEmptyOrOnlyTargets_0", #[], false, m_isWaypointListEmptyOrOnlyTargets_0), 
        ("getTrackingEvent_0", #[], false, m_getTrackingEvent_0), 
        ("buildingChase_2", #["AllBinaryLayer", "GeographicMapCellPosition"], false, m_buildingChase_2), 
        ("allStop_0", #[], false, m_allStop_0), 
        ("getMinStaticType_0", #[], true, m_getMinStaticType_0), 
        ("getMaxStaticType_0", #[], true, m_getMaxStaticType_0), 
        ("isRTSLayer_1", #["AllBinaryLayer"], true, m_isRTSLayer_1), 
        ("implmentsTickableInterface_0", #[], false, m_implmentsTickableInterface_0), 
        ("implmentsGameInputInterface_0", #[], false, m_implmentsGameInputInterface_0), 
        ("getRootName_0", #[], false, m_getRootName_0), 
        ("getRotationAnimationInterface_0", #[], false, m_getRotationAnimationInterface_0), 
        ("setFrame_1", #["int"], false, m_setFrame_1), 
        ("setRotationAnimationInterface_1", #["RotationAnimation"], false, m_setRotationAnimationInterface_1), 
        ("jinit_16", #["RemoteInfo", "GroupArr", "String", "String", "Health", "RTSFormInput", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "ProceduralAnimationInterfaceFactoryInterface", "J_org_allbinary_graphics_Rectangle", "int", "int", "ViewPositionBase"], false, jinit_16)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSLayer


