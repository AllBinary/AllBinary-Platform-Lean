-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WaypointBehaviorBase

def jfields (this : JV) : JM JV := do
    JR.setField this "waypointOverridesAttacking" (JV.bool true)
    JR.setField this "waypoint" (<- JR.getStatic "WaypointBase" "NULL_WAYPOINT_BASE")
    JR.setField this "steeringVisitorList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.callInherited this "WaypointBehaviorBase" "getClass_0" #[]) "getName_0" #[])


def m_isRunning_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_processTick_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryLayerManager : JV := (JR.arg jargs 0)
    pure JV.null


def m_getOwnedWaypointList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "ownedWaypointList")


def m_getWaypoint_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "waypoint")


def m_setWaypoint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_waypoint : JV := (JR.arg jargs 0)
    JR.setField this "waypoint" l_waypoint
    pure JV.null


def m_getSteeringVisitorList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "steeringVisitorList")


def m_getMovementLogicAsString_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_isWaypointListEmptyOrOnlyTargets_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_isInSensorRange_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    let mut l_targetDistance : JV := (JR.asI (JR.arg jargs 1))
    throw (<- JR.new "RuntimeException" #[])


def m_getCurrentTargetLayerInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getCurrentTargetingStateString_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_isTrackingWaypoint_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getCurrentPathGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getCurrentGeographicMapCellHistory_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_isWaypointOverridesAttacking_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "waypointOverridesAttacking")


def m_getNextUnvisitedPathGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_needToMove_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_setWaypointPathsList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_waypointPathsList : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_getWaypointPathsList_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_setTarget_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_setTargetWithDistance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    let mut l_anotherTargetDistance : JV := (JR.asI (JR.arg jargs 1))
    throw (<- JR.new "RuntimeException" #[])


def m_clearTarget_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_updatePathOnTargetMove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_reason : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "ownedWaypointList" (<- JR.new "BasicArrayListS" #[(JV.int 1)])
    pure this

initialize JR.registerClass {
    name := "WaypointBehaviorBase",
    javaName := "org.allbinary.game.layer.WaypointBehaviorBase",
    super := "Object",
    interfaces := #["TickableInterface"],
    isInterface := false,
    fields := #[("ownedWaypointList", JV.null), ("waypointOverridesAttacking", (JV.bool false)), ("waypoint", JV.null), ("steeringVisitorList", JV.null)],
    statics := #[],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("isRunning_0", #[], false, m_isRunning_0), 
        ("processTick_1", #["AllBinaryLayerManager"], false, m_processTick_1), 
        ("getOwnedWaypointList_0", #[], false, m_getOwnedWaypointList_0), 
        ("getWaypoint_0", #[], false, m_getWaypoint_0), 
        ("setWaypoint_1", #["WaypointBase"], false, m_setWaypoint_1), 
        ("getSteeringVisitorList_0", #[], false, m_getSteeringVisitorList_0), 
        ("getMovementLogicAsString_0", #[], false, m_getMovementLogicAsString_0), 
        ("isWaypointListEmptyOrOnlyTargets_0", #[], false, m_isWaypointListEmptyOrOnlyTargets_0), 
        ("isInSensorRange_2", #["CollidableDestroyableDamageableLayer", "int"], false, m_isInSensorRange_2), 
        ("getCurrentTargetLayerInterface_0", #[], false, m_getCurrentTargetLayerInterface_0), 
        ("getCurrentTargetingStateString_0", #[], false, m_getCurrentTargetingStateString_0), 
        ("isTrackingWaypoint_0", #[], false, m_isTrackingWaypoint_0), 
        ("getCurrentPathGeographicMapCellPosition_0", #[], false, m_getCurrentPathGeographicMapCellPosition_0), 
        ("getCurrentGeographicMapCellHistory_0", #[], false, m_getCurrentGeographicMapCellHistory_0), 
        ("isWaypointOverridesAttacking_0", #[], false, m_isWaypointOverridesAttacking_0), 
        ("getNextUnvisitedPathGeographicMapCellPosition_0", #[], false, m_getNextUnvisitedPathGeographicMapCellPosition_0), 
        ("needToMove_0", #[], false, m_needToMove_0), 
        ("setWaypointPathsList_1", #["BasicArrayList"], false, m_setWaypointPathsList_1), 
        ("getWaypointPathsList_0", #[], false, m_getWaypointPathsList_0), 
        ("setTarget_1", #["PathFindingLayerInterface"], false, m_setTarget_1), 
        ("setTargetWithDistance_2", #["PathFindingLayerInterface", "int"], false, m_setTargetWithDistance_2), 
        ("clearTarget_0", #[], false, m_clearTarget_0), 
        ("updatePathOnTargetMove_1", #["String"], false, m_updatePathOnTargetMove_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WaypointBehaviorBase


