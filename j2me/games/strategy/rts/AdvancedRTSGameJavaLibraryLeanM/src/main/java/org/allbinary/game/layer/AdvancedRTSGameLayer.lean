-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdvancedRTSGameLayer

def jfields (this : JV) : JM JV := do
    JR.setField this "parentLayer" (<- JR.getStatic "NullPathFindingLayer" "NULL_PATH_FINDING_LAYER")
    JR.setField this "waypointBehaviorBase" (<- JR.callStatic "NullTickable" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createSimulated_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nullAnimationInterfaceFactoryInterface : JV := (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[])
    let mut l_nullIndexedAnimationInterfaceFactoryInterface : JV := (<- JR.callStatic "NullIndexedAnimationFactory" "getFactoryInstance_0" #[])
    return (<- JR.new "AdvancedRTSGameLayer" #[(<- JR.getStatic "RemoteInfo" "REMOTE_INFO"), (<- JR.getStatic "NullPathFindingLayer" "NULL_PATH_FINDING_LAYER"), (<- JR.callStatic "AdvancedRTSProperties" "createPropertiesSimulated_0" #[]), (<- JR.getField (<- JR.callStatic "GroupFactory" "getInstance_0" #[]) "NULL_GROUP_ARRAY"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getStatic "Health" "NULL_HEALTH"), (<- JR.callStatic "NullRTSFormInputFactory" "getInstance_0" #[]), l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, (<- JR.callStatic "NullIndexedAnimationFactory" "getFactoryInstance_0" #[]), (<- JR.getStatic "RectangleFactory" "SINGLETON"), (JV.int 0), (JV.int 0), (<- JR.new "TileLayerPositionIntoViewPosition" #[])])


def m_updateWaypointBehavior_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "RTSLayer" this "updateWaypointBehavior_1" #[l_geographicMapInterface])
    let _ := (<- JR.call (<- JR.call (<- JR.call this "getWaypointBehavior_0" #[]) "getWaypoint_0" #[]) "setAllBinaryGameLayerManager_1" #[(<- JR.getInherited this "AdvancedRTSGameLayer" "allBinaryGameLayerManagerP")])
    pure JV.null


def m_initVisibility_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    let mut l_advancedRTSPlayerLayerInterface : JV := l_rtsPlayerLayerInterface
    if JR.truth (<- JR.cor (<- JR.call l_advancedRTSPlayerLayerInterface "isLocalPlayer_0" #[]) (do pure (<- JR.eq (<- JR.call l_advancedRTSPlayerLayerInterface "getGameType_0" #[]) (<- JR.getField (<- JR.callStatic "GameTypeFactory" "getInstance_0" #[]) "BOT")))) then
        let _ := (<- JR.callInherited this "AdvancedRTSGameLayer" "setVisible_1" #[(JV.bool true)])
        pure ()
    else
        let _ := (<- JR.callInherited this "AdvancedRTSGameLayer" "setVisible_1" #[(JV.bool false)])
        pure ()
    pure JV.null


def m_construct_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "RTSLayer" this "construct_1" #[l_rtsPlayerLayerInterface])
    let _ := (<- JR.call this "initVisibility_1" #[l_rtsPlayerLayerInterface])
    let _ := (<- JR.call (<- JR.callStatic "BuildingEventHandler" "getInstance_0" #[]) "addListenerInterface_1" #[(<- JR.call (<- JR.call this "getWaypointBehavior_0" #[]) "getWaypoint_0" #[])])
    pure JV.null


def m_setDestroyed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_destroyed : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "RTSLayer" this "setDestroyed_1" #[l_destroyed])
    if JR.truth (<- JR.callInherited this "AdvancedRTSGameLayer" "isDestroyed_0" #[]) then
        let _ := (<- JR.call (<- JR.callStatic "BuildingEventHandler" "getInstance_0" #[]) "removeListener_1" #[(<- JR.call (<- JR.call this "getWaypointBehavior_0" #[]) "getWaypoint_0" #[])])
        let _ := (<- JR.call (<- JR.callStatic "BuildingEventHandler" "getInstance_0" #[]) "removeListener_1" #[this])
        let _ := (<- JR.call (<- JR.callStatic "DestroyedEventHandler" "getInstance_0" #[]) "addListener_1" #[this])
        let _ := (<- JR.call (<- JR.callStatic "RTSLayerUtil" "getInstance_0" #[]) "destroyAndClear_1" #[(<- JR.call (<- JR.call this "getWaypointBehavior_0" #[]) "getOwnedWaypointList_0" #[])])
        pure ()
    pure JV.null


def m_getParentLayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "parentLayer")


def m_setParentLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parentLayer : JV := (JR.arg jargs 0)
    JR.setField this "parentLayer" l_parentLayer
    pure JV.null


def m_getWaypointBehavior_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "waypointBehaviorBase")


def m_setWaypointBehavior_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unitWaypointHelper : JV := (JR.arg jargs 0)
    JR.setField this "waypointBehaviorBase" l_unitWaypointHelper
    pure JV.null


def m_getWaypointLogHelper_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getInherited this "AdvancedRTSGameLayer" "waypointLogHelperP")


def m_getWaypoint2LogHelper_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getInherited this "AdvancedRTSGameLayer" "waypoint2LogHelperP")


def m_getWaypointRunnableLogHelper_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getInherited this "AdvancedRTSGameLayer" "waypointRunnableLogHelperP")


def m_shouldAddWaypointFromBuilding_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.getField this "parentLayer") (<- JR.getStatic "NullPathFindingLayer" "NULL_PATH_FINDING_LAYER")) then
        let mut l_parentAdvancedRTSGameLayer : JV := (<- JR.getField this "parentLayer")
        if JR.truth (<- JR.ne (<- JR.call l_parentAdvancedRTSGameLayer "getType_0" #[]) (JV.int 1)) then
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def m_isWaypointListEmptyOrOnlyTargets_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.callInherited this "AdvancedRTSGameLayer" "getType_0" #[]) (JV.int 1)) then
        return (JV.bool true)
    return (JV.bool false)


def m_buildingChase_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayer : JV := (JR.arg jargs 0)
    let mut l_cellPosition : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPosition : JV := (<- JR.callInherited this "AdvancedRTSGameLayer" "getCurrentGeographicMapCellPosition_0" #[])
    let mut l_buildingDirection : JV := (<- JR.call (<- JR.callStatic "GeographicMapDirectionUtil" "getInstance_0" #[]) "getDirectionFromCellPositionToAdjacentCellPosition_2" #[l_geographicMapCellPosition, l_cellPosition])
    let mut l_angleInfo : JV := (<- JR.call (<- JR.callInherited this "AdvancedRTSGameLayer" "getRotationAnimationInterface_0" #[]) "getAngleInfoP_0" #[])
    let mut l_angle : JV := (JR.asI (<- JR.call (<- JR.callStatic "FrameUtil" "getInstance_0" #[]) "adjustAngleToFrameAngle_1" #[(<- JR.add (JR.toI (<- JR.call l_angleInfo "getAngle_0" #[])) (JV.int 90))]))
    let mut l_gameKeyEventFactory : JV := (<- JR.callStatic "GameKeyEventFactory" "getInstance_0" #[])
    if JR.truth (<- JR.eq l_buildingDirection (<- JR.getField (<- JR.callStatic "DirectionFactory" "getInstance_0" #[]) "UP")) then
        let _ := (<- JR.call (<- JR.getInherited this "AdvancedRTSGameLayer" "rtsLayer2LogHelper") "buildingAbove_1" #[this])
        if JR.truth (<- JR.cand (<- JR.gt l_angle (JV.int 180)) (do pure (<- JR.lt l_angle (JV.int 360)))) then
            let _ := (<- JR.call (<- JR.getInherited this "AdvancedRTSGameLayer" "rtsLayer2LogHelper") "buildingChaseLeft_2" #[this, l_angle])
            let _ := (<- JR.call (<- JR.callInherited this "AdvancedRTSGameLayer" "getGameKeyEventList_0" #[]) "add_1" #[(<- JR.call l_gameKeyEventFactory "getInstanceForKey_2" #[this, (<- JR.getStatic "Canvas" "LEFT")])])
            if JR.truth (<- JR.le l_angle (JV.int 190)) then
                return (JV.bool true)
            pure ()
        else
            let _ := (<- JR.call (<- JR.getInherited this "AdvancedRTSGameLayer" "rtsLayer2LogHelper") "buildingChaseRight_2" #[this, l_angle])
            let _ := (<- JR.call (<- JR.callInherited this "AdvancedRTSGameLayer" "getGameKeyEventList_0" #[]) "add_1" #[(<- JR.call l_gameKeyEventFactory "getInstanceForKey_2" #[this, (<- JR.getStatic "Canvas" "RIGHT")])])
            if JR.truth (<- JR.ge l_angle (JV.int 170)) then
                return (JV.bool true)
            pure ()
        pure ()
    else
        if JR.truth (<- JR.eq l_buildingDirection (<- JR.getField (<- JR.callStatic "DirectionFactory" "getInstance_0" #[]) "DOWN")) then
            let _ := (<- JR.call (<- JR.getInherited this "AdvancedRTSGameLayer" "rtsLayer2LogHelper") "buildingDown_1" #[this])
            if JR.truth (<- JR.cand (<- JR.gt l_angle (JV.int 180)) (do pure (<- JR.lt l_angle (JV.int 360)))) then
                let _ := (<- JR.call (<- JR.getInherited this "AdvancedRTSGameLayer" "rtsLayer2LogHelper") "buildingChaseLeft_2" #[this, l_angle])
                let _ := (<- JR.call (<- JR.callInherited this "AdvancedRTSGameLayer" "getGameKeyEventList_0" #[]) "add_1" #[(<- JR.call l_gameKeyEventFactory "getInstanceForKey_2" #[this, (<- JR.getStatic "Canvas" "RIGHT")])])
                if JR.truth (<- JR.gt l_angle (JV.int 315)) then
                    return (JV.bool true)
                pure ()
            else
                let _ := (<- JR.call (<- JR.getInherited this "AdvancedRTSGameLayer" "rtsLayer2LogHelper") "buildingChaseRight_2" #[this, l_angle])
                let _ := (<- JR.call (<- JR.callInherited this "AdvancedRTSGameLayer" "getGameKeyEventList_0" #[]) "add_1" #[(<- JR.call l_gameKeyEventFactory "getInstanceForKey_2" #[this, (<- JR.getStatic "Canvas" "LEFT")])])
                if JR.truth (<- JR.lt l_angle (JV.int 45)) then
                    return (JV.bool true)
                pure ()
            pure ()
        else
            if JR.truth (<- JR.eq l_buildingDirection (<- JR.getField (<- JR.callStatic "DirectionFactory" "getInstance_0" #[]) "LEFT")) then
                let _ := (<- JR.call (<- JR.getInherited this "AdvancedRTSGameLayer" "rtsLayer2LogHelper") "buildingLeft_0" #[])
                if JR.truth (<- JR.cand (<- JR.gt l_angle (JV.int 90)) (do pure (<- JR.lt l_angle (JV.int 270)))) then
                    let _ := (<- JR.call (<- JR.getInherited this "AdvancedRTSGameLayer" "rtsLayer2LogHelper") "buildingChaseDown_2" #[this, l_angle])
                    let _ := (<- JR.call (<- JR.callInherited this "AdvancedRTSGameLayer" "getGameKeyEventList_0" #[]) "add_1" #[(<- JR.call l_gameKeyEventFactory "getInstanceForKey_2" #[this, (<- JR.getStatic "Canvas" "LEFT")])])
                    if JR.truth (<- JR.lt l_angle (JV.int 135)) then
                        return (JV.bool true)
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getInherited this "AdvancedRTSGameLayer" "rtsLayer2LogHelper") "buildingChaseUp_2" #[this, l_angle])
                    let _ := (<- JR.call (<- JR.callInherited this "AdvancedRTSGameLayer" "getGameKeyEventList_0" #[]) "add_1" #[(<- JR.call l_gameKeyEventFactory "getInstanceForKey_2" #[this, (<- JR.getStatic "Canvas" "RIGHT")])])
                    if JR.truth (<- JR.gt l_angle (JV.int 45)) then
                        return (JV.bool true)
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.eq l_buildingDirection (<- JR.getField (<- JR.callStatic "DirectionFactory" "getInstance_0" #[]) "RIGHT")) then
                    let _ := (<- JR.call (<- JR.getInherited this "AdvancedRTSGameLayer" "rtsLayer2LogHelper") "buildingRight_0" #[])
                    if JR.truth (<- JR.cand (<- JR.gt l_angle (JV.int 90)) (do pure (<- JR.lt l_angle (JV.int 270)))) then
                        let _ := (<- JR.call (<- JR.getInherited this "AdvancedRTSGameLayer" "rtsLayer2LogHelper") "buildingChaseDown_2" #[this, l_angle])
                        let _ := (<- JR.call (<- JR.callInherited this "AdvancedRTSGameLayer" "getGameKeyEventList_0" #[]) "add_1" #[(<- JR.call l_gameKeyEventFactory "getInstanceForKey_2" #[this, (<- JR.getStatic "Canvas" "RIGHT")])])
                        if JR.truth (<- JR.gt l_angle (JV.int 225)) then
                            return (JV.bool true)
                        pure ()
                    else
                        let _ := (<- JR.call (<- JR.getInherited this "AdvancedRTSGameLayer" "rtsLayer2LogHelper") "buildingChaseUp_2" #[this, l_angle])
                        let _ := (<- JR.call (<- JR.callInherited this "AdvancedRTSGameLayer" "getGameKeyEventList_0" #[]) "add_1" #[(<- JR.call l_gameKeyEventFactory "getInstanceForKey_2" #[this, (<- JR.getStatic "Canvas" "LEFT")])])
                        if JR.truth (<- JR.cand (<- JR.lt l_angle (JV.int 315)) (do pure (<- JR.gt l_angle (JV.int 180)))) then
                            return (JV.bool true)
                        pure ()
                    pure ()
                else
                    return (JV.bool true)
    return (JV.bool false)


def m_getSurroundingGeographicMapCellPositionList_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCompositeInterface : JV := (<- JR.getInherited this "AdvancedRTSGameLayer" "allBinaryGameLayerManagerP")
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let _ := (<- JR.call (<- JR.getInherited this "AdvancedRTSGameLayer" "geographicMapCellPositionAreaBase") "update_1" #[l_geographicMapInterface])
    return (<- JR.call (<- JR.getInherited this "AdvancedRTSGameLayer" "geographicMapCellPositionAreaBase") "getSurroundingGeographicMapCellPositionList_0" #[])


def m_setSelected_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selected : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "RTSLayer" this "setSelected_1" #[l_selected])
    if JR.truth (<- JR.getInherited this "AdvancedRTSGameLayer" "debug") then
        if JR.truth l_selected then
            JR.setInherited this "AdvancedRTSGameLayer" "waypointLogHelperP" (<- JR.callStatic "WaypointSelectedLogHelper" "getInstance_0" #[])
            JR.setInherited this "AdvancedRTSGameLayer" "waypoint2LogHelperP" (<- JR.callStatic "Waypoint2SelectedLogHelper" "getInstance_0" #[])
            JR.setInherited this "AdvancedRTSGameLayer" "waypointRunnableLogHelperP" (<- JR.callStatic "WaypointRunnableSelectedLogHelper" "getInstance_0" #[])
            pure ()
        else
            JR.setInherited this "AdvancedRTSGameLayer" "waypointLogHelperP" (<- JR.callStatic "WaypointLogHelper" "getInstance_0" #[])
            JR.setInherited this "AdvancedRTSGameLayer" "waypoint2LogHelperP" (<- JR.callStatic "Waypoint2LogHelper" "getInstance_0" #[])
            JR.setInherited this "AdvancedRTSGameLayer" "waypointRunnableLogHelperP" (<- JR.callStatic "WaypointRunnableLogHelper" "getInstance_0" #[])
            pure ()
        pure ()
    pure JV.null


def m_onDestroyed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_destroyedEvent : JV := (JR.arg jargs 0)
    try
        let mut l_layerInterface : JV := (<- JR.call l_destroyedEvent "getLayerInterface_0" #[])
        if JR.truth (<- JR.eq l_layerInterface this) then
            let _ := (<- JR.call (<- JR.callStatic "DestroyedEventHandler" "getInstance_0" #[]) "removeListener_1" #[this])
            let mut l_waypoint : JV := (<- JR.call (<- JR.call this "getWaypointBehavior_0" #[]) "getWaypoint_0" #[])
            let _ := (<- JR.call l_waypoint "reset_0" #[])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getInherited this "AdvancedRTSGameLayer" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AdvancedRTSGameLayer" "commonStrings") "EXCEPTION"), this, (JV.str "onDestroyed"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_18 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_remoteInfo : JV := (JR.arg jargs 0)
    let mut l_parentLayer : JV := (JR.arg jargs 1)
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
    let mut l_viewPosition : JV := (JR.arg jargs 17)
    let _ <- JR.superInit "RTSLayer" this #[l_remoteInfo, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, l_viewPosition]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "AdvancedRTSGameLayer" "setVisible_1" #[(JV.bool false)])
    let _ := (<- JR.call this "setWaypointBehavior_1" #[(<- JR.new "WaypointBehaviorBase" #[])])
    JR.setField this "shakeListener" (<- JR.getField l_advancedRTSProperties "shakeListener")
    JR.setField this "vibration" (<- JR.getField l_advancedRTSProperties "vibration")
    JR.setField this "duration" (JR.asI (<- JR.getField l_advancedRTSProperties "duration"))
    let _ := (<- JR.call this "setParentLayer_1" #[l_parentLayer])
    pure this

initialize JR.registerClass {
    name := "AdvancedRTSGameLayer",
    javaName := "org.allbinary.game.layer.AdvancedRTSGameLayer",
    super := "RTSLayer",
    interfaces := #["DestroyedEventListenerInterface"],
    isInterface := false,
    fields := #[("shakeListener", JV.null), ("vibration", JV.null), ("duration", (JV.int 0)), ("parentLayer", JV.null), ("waypointBehaviorBase", JV.null)],
    statics := #[],
    methods := #[
        ("createSimulated_0", #[], true, m_createSimulated_0), 
        ("updateWaypointBehavior_1", #["BasicGeographicMap"], false, m_updateWaypointBehavior_1), 
        ("initVisibility_1", #["RTSPlayerLayerInterface"], false, m_initVisibility_1), 
        ("construct_1", #["RTSPlayerLayerInterface"], false, m_construct_1), 
        ("setDestroyed_1", #["boolean"], false, m_setDestroyed_1), 
        ("getParentLayer_0", #[], false, m_getParentLayer_0), 
        ("setParentLayer_1", #["PathFindingLayerInterface"], false, m_setParentLayer_1), 
        ("getWaypointBehavior_0", #[], false, m_getWaypointBehavior_0), 
        ("setWaypointBehavior_1", #["WaypointBehaviorBase"], false, m_setWaypointBehavior_1), 
        ("getWaypointLogHelper_0", #[], false, m_getWaypointLogHelper_0), 
        ("getWaypoint2LogHelper_0", #[], false, m_getWaypoint2LogHelper_0), 
        ("getWaypointRunnableLogHelper_0", #[], false, m_getWaypointRunnableLogHelper_0), 
        ("shouldAddWaypointFromBuilding_0", #[], false, m_shouldAddWaypointFromBuilding_0), 
        ("isWaypointListEmptyOrOnlyTargets_0", #[], false, m_isWaypointListEmptyOrOnlyTargets_0), 
        ("buildingChase_2", #["AllBinaryLayer", "GeographicMapCellPosition"], false, m_buildingChase_2), 
        ("getSurroundingGeographicMapCellPositionList_0", #[], false, m_getSurroundingGeographicMapCellPositionList_0), 
        ("setSelected_1", #["boolean"], false, m_setSelected_1), 
        ("onDestroyed_1", #["DestroyedEvent"], false, m_onDestroyed_1), 
        ("jinit_18", #["RemoteInfo", "PathFindingLayerInterface", "AdvancedRTSProperties", "GroupArr", "String", "String", "Health", "RTSFormInput", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "ProceduralAnimationInterfaceFactoryInterface", "Rectangle", "int", "int", "ViewPositionBase"], false, jinit_18)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdvancedRTSGameLayer


