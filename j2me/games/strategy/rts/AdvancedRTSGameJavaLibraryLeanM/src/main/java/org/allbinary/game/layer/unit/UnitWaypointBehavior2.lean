-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.unit
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UnitWaypointBehavior2

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "unitWaypointStrings_UnitWaypointBehavior2" (<- JR.callStatic "UnitWaypointStrings" "getInstance_0" #[])
    JR.setField this "basicColorFactory" (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[])
    JR.setField this "layerDistanceUtil" (<- JR.callStatic "LayerDistanceUtil" "getInstance_0" #[])
    JR.setField this "pathFindingThreadPool" (<- JR.callStatic "PathFindingThreadPool" "getInstance_0" #[])
    JR.setField this "sensorRange" (JR.asI (JV.int 0))
    JR.setField this "closeRange" (JR.asI (JV.int 0))
    JR.setField this "nextUnvisitedPathGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    JR.setField this "afterNextUnvisitedPathGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    JR.setField this "targetWithoutCachedPathLayerInterface" (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])
    JR.setField this "buildingSteeringVisitor" (<- JR.newWith "UnitWaypointBehavior2_BuildingSteeringVisitor" this #[] #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "UnitWaypointBehavior2" "runningWaypointPathList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null


def m_initRange_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_weaponRange : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.callSuper "UnitWaypointBehavior" this "initRange_1" #[l_weaponRange])
    JR.setField this "closeRange" (JR.asI l_weaponRange)
    JR.setField this "sensorRange" (JR.asI (<- JR.mul l_weaponRange (JV.int 4)))
    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "initRange_3" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer"), (<- JR.getField this "closeRange"), (<- JR.getField this "sensorRange")])
    pure JV.null


def m_getNextUnvisitedPathGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "nextUnvisitedPathGeographicMapCellPosition")


def m_isRunning_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getField this "waypointPathRunnable") "isRunning_0" #[]) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_processTick_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryLayerManager : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getField this "waypointPathRunnable") "isRunning_0" #[]) then
        if JR.truth (<- JR.ne (<- JR.getInherited this "UnitWaypointBehavior2" "waypointPathsListP") (<- JR.getStatic "UnitWaypointBehavior2" "runningWaypointPathList")) then
            let _ := (<- JR.call (<- JR.getField this "waypointPathRunnable") "setRunning_1" #[(JV.bool false)])
            if JR.truth (<- JR.getField this "waitingOnTargetPath") then
                let _ := (<- JR.call this "setTargetPath_0" #[])
                pure ()
            else
                if JR.truth (<- JR.getField this "waitingOnWaypointPath") then
                    let _ := (<- JR.call this "setWaypointPath_1" #[(<- JR.call (<- JR.getField this "waypointPathRunnable") "getTargetLayer_0" #[])])
                    pure ()
                else
                    throw (<- JR.new "Exception" #[(JV.str "Should not happen")])
            pure ()
        else
            return JV.null
        pure ()
    let _ := (<- JR.call this "processTargetList_0" #[])
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "waypointPathRunnable") "isRunning_0" #[])) then
        let _ := (<- JR.call this "processWaypoint_0" #[])
        pure ()
    else
        return JV.null
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "waypointPathRunnable") "isRunning_0" #[])) then
        let _ := (<- JR.call this "processTargeting_0" #[])
        pure ()
    else
        return JV.null
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "waypointPathRunnable") "isRunning_0" #[])) then
        let _ := (<- JR.call this "teleportIfNoProgress_0" #[])
        pure ()
    else
        return JV.null
    pure JV.null


def m_onEnemyMovement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    let mut l_anotherTargetDistance : JV := (JR.asI (<- JR.call (<- JR.getField this "layerDistanceUtil") "getDistance_2" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer"), l_layerInterface]))
    if JR.truth (<- JR.eq l_layerInterface (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP")) then
        let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setCurrentTargetDistance_1" #[l_anotherTargetDistance])
        pure ()
    else
        let _ := (<- JR.call this "processPossibleTarget_2" #[l_layerInterface, l_anotherTargetDistance])
        pure ()
    pure JV.null


def m_processPossibleTarget_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    let mut l_anotherTargetDistance : JV := (JR.asI (JR.arg jargs 1))
    let mut l_isShorterThanCurrentTargetDistance : JV := (<- JR.gt (<- JR.callInherited this "UnitWaypointBehavior2" "getCurrentTargetDistance_0" #[]) l_anotherTargetDistance)
    let mut l_isCurrentTargetDestroyed : JV := (<- JR.cand (<- JR.ne (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP") (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) (do pure (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP") "isDestroyed_0" #[])))
    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "processPossibleTarget_6" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer"), this, l_layerInterface, l_anotherTargetDistance, l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed])
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.call this "isWaypointListEmptyOrOnlyTargets_0" #[]) (do pure (<- JR.call this "isInSensorRange_2" #[l_layerInterface, l_anotherTargetDistance]))) (do pure ((<- JR.cor l_isShorterThanCurrentTargetDistance (do pure l_isCurrentTargetDestroyed))))) then
        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "processSetTarget_4" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer"), this, l_layerInterface, l_anotherTargetDistance])
        let _ := (<- JR.call this "setTarget_2" #[l_layerInterface, l_anotherTargetDistance])
        pure ()
    else
        if JR.truth (<- JR.cand (<- JR.call this "isCloseRange_2" #[l_layerInterface, l_anotherTargetDistance]) (do pure ((<- JR.cor l_isShorterThanCurrentTargetDistance (do pure l_isCurrentTargetDestroyed))))) then
            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "processPossibleTargetCloser_4" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer"), this, l_layerInterface, l_anotherTargetDistance])
            let _ := (<- JR.call this "setTarget_2" #[l_layerInterface, l_anotherTargetDistance])
            pure ()
    pure JV.null


def m_teleportIfNoProgress_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cor (<- JR.callInherited this "UnitWaypointBehavior2" "isTrackingWaypoint_0" #[]) (do pure (<- JR.call (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getParentLayer_0" #[]) "isDestroyed_0" #[]))) then
        if JR.truth (<- JR.cand (<- JR.call (<- JR.getField this "progressTimeDelayHelper") "isTimeTNT_0" #[]) (do pure (<- JR.ne (<- JR.getField this "nextUnvisitedPathGeographicMapCellPosition") (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")))) then
            let _ := (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "teleportTo_1" #[(<- JR.getField this "nextUnvisitedPathGeographicMapCellPosition")])
            pure ()
        if JR.truth (<- JR.call (<- JR.callInherited this "UnitWaypointBehavior2" "getCompleteTimeDelayHelper_0" #[]) "isTimeTNT_0" #[]) then
            let mut l_geographicMapCellPosition : JV := (<- JR.call (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "currentGeographicMapCellHistoryP") "getTracked_0" #[]) "get_1" #[(<- JR.sub (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "currentGeographicMapCellHistoryP") "getSize_0" #[]) (JV.int 1))])
            let _ := (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "teleportTo_1" #[l_geographicMapCellPosition])
            pure ()
        pure ()
    pure JV.null


def m_setTarget_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    let mut l_anotherTargetDistance : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "setTarget_4" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer"), this, l_layerInterface, l_anotherTargetDistance])
    let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getCaptionAnimationHelper_0" #[]) "update_2" #[(<- JR.getField (<- JR.getField this "unitWaypointStrings_UnitWaypointBehavior2") "TARGET"), (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "GREEN")])
    let _ := (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "setLoad_1" #[(JV.int 0)])
    let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setCurrentTargetDistance_1" #[l_anotherTargetDistance])
    let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setCurrentTargetLayerInterface_1" #[l_layerInterface])
    let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setTrackingWaypoint_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "targetList") "clear_0" #[])
    if JR.truth (<- JR.cand (JR.not (<- JR.call this "isCloseRange_2" #[l_layerInterface, l_anotherTargetDistance])) (do pure (<- JR.callInherited this "UnitWaypointBehavior2" "canInsertWaypoint_2" #[(JV.int 0), (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP")]))) then
        let mut l_geographicMapCellPosition : JV := (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getCurrentGeographicMapCellPosition_0" #[])
        let mut l_pathFindingLayerInterface : JV := ((<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP"))
        let mut l_waypoint : JV := (<- JR.call (<- JR.call l_pathFindingLayerInterface "getWaypointBehavior_0" #[]) "getWaypoint_0" #[])
        let mut l_list : JV := (<- JR.call l_waypoint "getPathsListFromCacheOnly_1" #[l_geographicMapCellPosition])
        let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setWaypointPathsList_1" #[l_list])
        if JR.truth (<- JR.eq (<- JR.getInherited this "UnitWaypointBehavior2" "waypointPathsListP") JV.null) then
            JR.setField this "targetWithoutCachedPathLayerInterface" (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP")
            pure ()
        else
            if JR.truth (<- JR.ne (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "waypointPathsListP") "size_0" #[]) (JV.int 0)) then
                let _ := (<- JR.call this "setTargetPath_0" #[])
                pure ()
        pure ()
    pure JV.null


def m_setTargetPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP") (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) then
        if JR.truth (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP") "isDestroyed_0" #[]) then
            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "setTargetPath_1" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer")])
            let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getCaptionAnimationHelper_0" #[]) "update_2" #[(<- JR.getField (<- JR.getField this "unitWaypointStrings_UnitWaypointBehavior2") "KILL"), (<- JR.getField (<- JR.getField this "basicColorFactory") "ORANGE")])
            let _ := (<- JR.call this "clearTarget_0" #[])
            return JV.null
        if JR.truth (<- JR.eq (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP") (<- JR.call (<- JR.getField this "waypointPathRunnable") "getTargetLayer_0" #[])) then
            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "setTargetPathIgnoreNewPath_2" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer"), this])
            let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "insertWaypoint_2" #[(JV.int 0), (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP")])
            let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setRandomGeographicMapCellHistory_1" #[(<- JR.getInherited this "UnitWaypointBehavior2" "waypointPathsListP")])
            pure ()
        pure ()
    pure JV.null


def m_setGeographicMapCellHistoryPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPositionBasicArrayList : JV := (JR.arg jargs 0)
    let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setCurrentPathGeographicMapCellPosition_1" #[(<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")])
    JR.setField this "nextUnvisitedPathGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    let _ := (<- JR.callSuper "UnitWaypointBehavior" this "setGeographicMapCellHistoryPath_1" #[l_geographicMapCellPositionBasicArrayList])
    pure JV.null


def m_processWaypoint_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "targetList") "size_0" #[]))
    if JR.truth (<- JR.gt l_size (JV.int 0)) then
        let mut l_targetLayer : JV := (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "targetList") "get_1" #[(JV.int 0)])
        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "processWaypoint_4" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer"), this, l_targetLayer, l_size])
        if JR.truth (<- JR.call l_targetLayer "isDestroyed_0" #[]) then
            let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getCaptionAnimationHelper_0" #[]) "update_2" #[(<- JR.getField (<- JR.getField this "unitWaypointStrings_UnitWaypointBehavior2") "WAYPOINT_DESTROYED_SHORT"), (<- JR.getField (<- JR.getField this "basicColorFactory") "YELLOW")])
            let _ := (<- JR.call this "removeWaypoint_2" #[l_targetLayer, (<- JR.getField (<- JR.getField this "unitWaypointStrings_UnitWaypointBehavior2") "WAYPOINT_DESTROYED")])
            pure ()
        else
            let mut l_geographicMapCellPosition : JV := (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getCurrentGeographicMapCellPosition_0" #[])
            if JR.truth (<- JR.callInherited this "UnitWaypointBehavior2" "isTrackingWaypoint_0" #[]) then
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "processWaypointTracked_2" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer"), this])
                if JR.truth (<- JR.call this "visitIfAtMidPoint_1" #[l_geographicMapCellPosition]) then
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "processWaypointTrackedVisit_2" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer"), l_geographicMapCellPosition])
                    pure ()
                if JR.truth (<- JR.cand (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "currentGeographicMapCellHistoryP") "isAllVisited2_0" #[]) (do pure (<- JR.ne (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP") (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])))) then
                    let mut l_oldWaypointLayer : JV := (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP")
                    let _ := (<- JR.call (<- JR.call (<- JR.call l_oldWaypointLayer "getWaypointBehavior_0" #[]) "getWaypoint_0" #[]) "visit_1" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer")])
                    let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getCaptionAnimationHelper_0" #[]) "update_2" #[(<- JR.getField (<- JR.getField this "unitWaypointStrings_UnitWaypointBehavior2") "ALL_VISITED_SHORT"), (<- JR.getField (<- JR.getField this "basicColorFactory") "GREEN")])
                    let _ := (<- JR.call this "removeWaypoint_2" #[(<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP"), (<- JR.getField (<- JR.getField this "unitWaypointStrings_UnitWaypointBehavior2") "ALL_VISITED")])
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.cor (<- JR.eq (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP") JV.null) (do pure (<- JR.getInherited this "UnitWaypointBehavior2" "waypointOverridesAttacking"))) then
                    let mut l_list : JV := (<- JR.call (<- JR.call (<- JR.call l_targetLayer "getWaypointBehavior_0" #[]) "getWaypoint_0" #[]) "getPathsListFromCacheOnly_1" #[l_geographicMapCellPosition])
                    let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setWaypointPathsList_1" #[l_list])
                    if JR.truth (<- JR.eq (<- JR.getInherited this "UnitWaypointBehavior2" "waypointPathsListP") JV.null) then
                        JR.setField this "waitingOnWaypointPath" (JV.bool true)
                        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getCaptionAnimationHelper_0" #[]) "update_2" #[(<- JR.getField (<- JR.getField this "unitWaypointStrings_UnitWaypointBehavior2") "THINKING"), (<- JR.getField (<- JR.getField this "basicColorFactory") "GREEN")])
                        let _ := (<- JR.call this "runWaypointPathTask_1" #[l_targetLayer])
                        return JV.null
                    let _ := (<- JR.call this "setWaypointPath_1" #[l_targetLayer])
                    pure ()
            pure ()
        pure ()
    pure JV.null


def m_wander_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "currentGeographicMapCellHistoryP") "isAllVisited2_0" #[]) then
        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "wander_1" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer")])
        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getCaptionAnimationHelper_0" #[]) "update_2" #[(<- JR.getField (<- JR.getField this "unitWaypointStrings_UnitWaypointBehavior2") "WANDERING"), (<- JR.getField (<- JR.getField this "basicColorFactory") "RED")])
        let _ := (<- JR.call (<- JR.getField this "wanderPathsList") "clear_0" #[])
        let _ := (<- JR.call (<- JR.getField this "wanderPathsList") "add_1" #[(<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getSurroundingGeographicMapCellPositionList_0" #[])])
        let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setRandomGeographicMapCellHistory_1" #[(<- JR.getField this "wanderPathsList")])
        pure ()
    let _ := (<- JR.call this "visitIfAtMidPoint_1" #[(<- JR.callInherited this "UnitWaypointBehavior2" "getCurrentPathGeographicMapCellPosition_0" #[])])
    let _ := (<- JR.call this "updateCurrentPathGeographicMapCellPosition_0" #[])
    let _ := (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "trackTo_1" #[(<- JR.getField (<- JR.getField this "unitWaypointStrings_UnitWaypointBehavior2") "NEXT_PATH_NODE")])
    pure JV.null


def m_visitIfAtMidPoint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_unitLayer : JV := (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer")
    if JR.truth (<- JR.cand (<- JR.ne l_geographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) (do pure (<- JR.eq (<- JR.getField this "nextUnvisitedPathGeographicMapCellPosition") l_geographicMapCellPosition))) then
        let mut l_point : JV := (<- JR.call l_geographicMapCellPosition "getMidPoint_0" #[])
        let mut l_afterNextPoint : JV := (<- JR.call (<- JR.getField this "afterNextUnvisitedPathGeographicMapCellPosition") "getMidPoint_0" #[])
        let mut l_beyondMidPoint : JV := (JV.bool true)
        if JR.truth (<- JR.eq (<- JR.call l_geographicMapCellPosition "getColumn_0" #[]) (<- JR.call (<- JR.getField this "afterNextUnvisitedPathGeographicMapCellPosition") "getColumn_0" #[])) then
            pure ()
        else
            if JR.truth (<- JR.lt (<- JR.call l_point "getX_0" #[]) (<- JR.call l_afterNextPoint "getX_0" #[])) then
                if JR.truth (<- JR.lt (<- JR.add (<- JR.call l_unitLayer "getXP_0" #[]) (<- JR.call l_unitLayer "getHalfWidth_0" #[])) (<- JR.call l_point "getX_0" #[])) then
                    l_beyondMidPoint := (JV.bool false)
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.gt (<- JR.add (<- JR.call l_unitLayer "getXP_0" #[]) (<- JR.call l_unitLayer "getHalfWidth_0" #[])) (<- JR.call l_point "getX_0" #[])) then
                    l_beyondMidPoint := (JV.bool false)
                    pure ()
                pure ()
        if JR.truth (<- JR.eq (<- JR.call l_geographicMapCellPosition "getRow_0" #[]) (<- JR.call (<- JR.getField this "afterNextUnvisitedPathGeographicMapCellPosition") "getRow_0" #[])) then
            pure ()
        else
            if JR.truth (<- JR.lt (<- JR.call l_point "getY_0" #[]) (<- JR.call l_afterNextPoint "getY_0" #[])) then
                if JR.truth (<- JR.lt (<- JR.add (<- JR.call l_unitLayer "getYP_0" #[]) (<- JR.call l_unitLayer "getHalfHeight_0" #[])) (<- JR.call l_point "getY_0" #[])) then
                    l_beyondMidPoint := (JV.bool false)
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.gt (<- JR.add (<- JR.call l_unitLayer "getYP_0" #[]) (<- JR.call l_unitLayer "getHalfHeight_0" #[])) (<- JR.call l_point "getY_0" #[])) then
                    l_beyondMidPoint := (JV.bool false)
                    pure ()
                pure ()
        if JR.truth l_beyondMidPoint then
            return (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "currentGeographicMapCellHistoryP") "visit_1" #[l_geographicMapCellPosition])
        pure ()
    return (JV.bool false)


def m_processTargetList_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "targetWithoutCachedPathLayerInterface" (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.callInherited this "UnitWaypointBehavior2" "getPossibleTargetList_0" #[]) "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_layerInterface : JV := (<- JR.call (<- JR.callInherited this "UnitWaypointBehavior2" "getPossibleTargetList_0" #[]) "get_1" #[l_index])
            if JR.truth (<- JR.call l_layerInterface "isDestroyed_0" #[]) then
                let _ := (<- JR.call (<- JR.callInherited this "UnitWaypointBehavior2" "getPossibleTargetList_0" #[]) "remove_1" #[l_layerInterface])
                pure ()
            else
                let _ := (<- JR.call this "onEnemyMovement_1" #[l_layerInterface])
                pure ()
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.ne (<- JR.getField this "targetWithoutCachedPathLayerInterface") (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) then
        JR.setField this "waitingOnTargetPath" (JV.bool true)
        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getCaptionAnimationHelper_0" #[]) "update_2" #[(<- JR.getField (<- JR.getField this "unitWaypointStrings_UnitWaypointBehavior2") "THINKING_ABOUT_TARGET"), (<- JR.getField (<- JR.getField this "basicColorFactory") "GREEN")])
        let _ := (<- JR.call this "runWaypointPathTask_1" #[(<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP")])
        pure ()
    let _ := (<- JR.call (<- JR.callInherited this "UnitWaypointBehavior2" "getPossibleTargetList_0" #[]) "clear_0" #[])
    pure JV.null


def m_processTargeting_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP") (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) (do pure ((<- JR.cor (<- JR.call this "isInSensorRange_2" #[(<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP"), (<- JR.callInherited this "UnitWaypointBehavior2" "getCurrentTargetDistance_0" #[])]) (do pure (<- JR.callInherited this "UnitWaypointBehavior2" "isTrackingWaypoint_0" #[])))))) then
        if JR.truth (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP") "isDestroyed_0" #[]) then
            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "targetDestroyed_1" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer")])
            let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getCaptionAnimationHelper_0" #[]) "update_2" #[(<- JR.getField (<- JR.getField this "unitWaypointStrings_UnitWaypointBehavior2") "KILL"), (<- JR.getField (<- JR.getField this "basicColorFactory") "ORANGE")])
            let _ := (<- JR.call this "clearTarget_0" #[])
            return JV.null
        let mut l_dx : JV := (JR.asI (JV.int 0))
        let mut l_dy : JV := (JR.asI (JV.int 0))
        if JR.truth (<- JR.callInherited this "UnitWaypointBehavior2" "isTrackingWaypoint_0" #[]) then
            let _ := (<- JR.call this "updateCurrentPathGeographicMapCellPosition_0" #[])
            let mut l_point : JV := (<- JR.call (<- JR.getField this "nextUnvisitedPathGeographicMapCellPosition") "getMidPoint_0" #[])
            l_dx := (JR.asI (<- JR.sub (<- JR.add (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getXP_0" #[]) (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getHalfWidth_0" #[])) (<- JR.call l_point "getX_0" #[])))
            l_dy := (JR.asI (<- JR.sub (<- JR.add (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getYP_0" #[]) (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getHalfHeight_0" #[])) (<- JR.call l_point "getY_0" #[])))
            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "processTargeting_3" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer"), l_dx, l_dy])
            pure ()
        else
            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "processTargetingNonWayPoint_3" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer"), l_dx, l_dy])
            l_dx := (JR.asI (<- JR.sub ((<- JR.add (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getXP_0" #[]) (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getHalfWidth_0" #[]))) ((<- JR.add (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP") "getXP_0" #[]) (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP") "getHalfWidth_0" #[])))))
            l_dy := (JR.asI (<- JR.sub ((<- JR.add (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getYP_0" #[]) (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getHalfHeight_0" #[]))) ((<- JR.add (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP") "getYP_0" #[]) (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP") "getHalfHeight_0" #[])))))
            pure ()
        let _ := (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "trackToDXY_2" #[l_dx, l_dy])
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getParentLayer_0" #[]) "isDestroyed_0" #[]) then
            let _ := (<- JR.call this "wander_0" #[])
            pure ()
        else
            if JR.truth (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "showMoreCaptionStates") then
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getCaptionAnimationHelper_0" #[]) "update_2" #[(<- JR.getField (<- JR.getField this "unitWaypointStrings_UnitWaypointBehavior2") "STOP"), (<- JR.getField (<- JR.getField this "basicColorFactory") "YELLOW")])
                pure ()
            let _ := (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "allStop_0" #[])
            pure ()
        pure ()
    pure JV.null


def m_updateCurrentPathGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setLastPathGeographicMapCellPosition_1" #[(<- JR.callInherited this "UnitWaypointBehavior2" "getCurrentPathGeographicMapCellPosition_0" #[])])
    let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setCurrentPathGeographicMapCellPosition_1" #[(<- JR.getField this "nextUnvisitedPathGeographicMapCellPosition")])
    JR.setField this "nextUnvisitedPathGeographicMapCellPosition" (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "currentGeographicMapCellHistoryP") "getFirstUnvisited_0" #[])
    JR.setField this "afterNextUnvisitedPathGeographicMapCellPosition" (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "currentGeographicMapCellHistoryP") "getAfterIfNotLast_1" #[(<- JR.getField this "nextUnvisitedPathGeographicMapCellPosition")])
    if JR.truth (<- JR.ne (<- JR.callInherited this "UnitWaypointBehavior2" "getCurrentPathGeographicMapCellPosition_0" #[]) (<- JR.getField this "nextUnvisitedPathGeographicMapCellPosition")) then
        let _ := (<- JR.call (<- JR.getField this "progressTimeDelayHelper") "setStartTimeTNT_0" #[])
        pure ()
    pure JV.null


def m_setWaypointPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_waypointLayer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "waypointPathsListP") "size_0" #[]) (JV.int 0)) then
        let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setCurrentTargetLayerInterface_1" #[l_waypointLayer])
        let mut l_MAX : JV := (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
        let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setCurrentTargetDistance_1" #[l_MAX])
        let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setRandomGeographicMapCellHistory_1" #[(<- JR.getInherited this "UnitWaypointBehavior2" "waypointPathsListP")])
        pure ()
    else
        let _ := (<- JR.call (<- JR.call (<- JR.call l_waypointLayer "getWaypointBehavior_0" #[]) "getWaypoint_0" #[]) "visit_1" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer")])
        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getCaptionAnimationHelper_0" #[]) "update_2" #[(<- JR.getField (<- JR.getField this "unitWaypointStrings_UnitWaypointBehavior2") "ALREADY_THERE_SHORT"), (<- JR.getField (<- JR.getField this "basicColorFactory") "YELLOW")])
        let _ := (<- JR.call this "removeWaypoint_2" #[l_waypointLayer, (<- JR.getField (<- JR.getField this "unitWaypointStrings_UnitWaypointBehavior2") "ALREADY_THERE")])
        pure ()
    pure JV.null


def m_runWaypointPathTask_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_waypointLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setWaypointPathsList_1" #[(<- JR.getStatic "UnitWaypointBehavior2" "runningWaypointPathList")])
    if JR.truth (<- JR.call (<- JR.getField this "waypointPathRunnable") "isRunning_0" #[]) then
        throw (<- JR.new "Exception" #[(JV.str "Should never be running here")])
    let _ := (<- JR.call (<- JR.getField this "waypointPathRunnable") "setRunning_1" #[(JV.bool true)])
    let _ := (<- JR.call (<- JR.getField this "waypointPathRunnable") "setUnitLayer_1" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer")])
    let _ := (<- JR.call (<- JR.getField this "waypointPathRunnable") "setTargetLayer_1" #[l_waypointLayer])
    let _ := (<- JR.call (<- JR.getField this "pathFindingThreadPool") "runTask_1" #[(<- JR.getField this "waypointPathRunnable")])
    pure JV.null


def m_removeWaypoint_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_waypointLayer : JV := (JR.arg jargs 0)
    let mut l_reason : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "removeWaypoint_4" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer"), this, l_waypointLayer, l_reason])
    let _ := (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "targetList") "remove_1" #[l_waypointLayer])
    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "removeWaypointList_3" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer"), this, (<- JR.getInherited this "UnitWaypointBehavior2" "targetList")])
    if JR.truth (<- JR.eq (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP") l_waypointLayer) then
        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "removeWaypointClear_1" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer")])
        let _ := (<- JR.call this "clearTarget_0" #[])
        pure ()
    pure JV.null


def m_clearTarget_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "clearTarget_1" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer")])
    let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setCurrentTargetLayerInterface_1" #[(<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])])
    let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setTrackingWaypoint_1" #[(JV.bool false)])
    let mut l_MAX : JV := (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
    let _ := (<- JR.callInherited this "UnitWaypointBehavior2" "setCurrentTargetDistance_1" #[l_MAX])
    let _ := (<- JR.call (<- JR.callStatic "TrackingEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "getTrackingEvent_0" #[])])
    pure JV.null


def m_isWaypointListEmptyOrOnlyTargets_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (<- JR.getInherited this "UnitWaypointBehavior2" "targetList")
    if JR.truth (<- JR.eq (<- JR.call l_list "size_0" #[]) (JV.int 0)) then
        return (JV.bool true)
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_list "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_layerInterface : JV := (<- JR.call l_list "get_1" #[l_index])
            if JR.truth (<- JR.call l_layerInterface "isWaypointListEmptyOrOnlyTargets_0" #[]) then
                return (JV.bool false)
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    return (JV.bool true)


def m_isCloseRange_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    let mut l_targetDistance : JV := (JR.asI (JR.arg jargs 1))
    return (<- JR.lt l_targetDistance (<- JR.add (<- JR.getField this "closeRange") (<- JR.call l_layerInterface "getHalfHeight_0" #[])))


def m_isInSensorRange_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    let mut l_targetDistance : JV := (JR.asI (JR.arg jargs 1))
    return (<- JR.lt l_targetDistance (<- JR.add (<- JR.getField this "sensorRange") (<- JR.call l_layerInterface "getHalfHeight_0" #[])))


def m_getCurrentTargetingStateString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    if JR.truth (<- JR.ne (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP") (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "UnitWaypointBehavior2" "TARGET_LAYER")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "commonSeps") "SPACE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "currentTargetLayerInterfaceP") "getName_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " with ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "UnitWaypointBehavior2" "TARGET_DISTANCE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "commonSeps") "SPACE")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.callInherited this "UnitWaypointBehavior2" "getCurrentTargetDistance_0" #[])])
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_addWaypointFromUser_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_advancedRTSGameLayer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call l_advancedRTSGameLayer "isDestroyed_0" #[]) then
        throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Trying to add a dead: ") l_advancedRTSGameLayer)])
    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "waypoint2LogHelperP") "addWaypointFromUser_2" #[(<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer"), l_advancedRTSGameLayer])
    let _ := (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "targetList") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "targetList") "add_1" #[l_advancedRTSGameLayer])
    let _ := (<- JR.call this "clearTarget_0" #[])
    pure JV.null


def m_addBuildingChase_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayer : JV := (JR.arg jargs 0)
    let mut l_cellPosition : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call (<- JR.call (<- JR.getField this "buildingSteeringVisitor") "getList_0" #[]) "contains_1" #[l_allbinaryLayer])) then
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "buildingSteeringVisitor") "getList_0" #[]) "add_1" #[l_allbinaryLayer])
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "buildingSteeringVisitor") "getPositionList_0" #[]) "add_1" #[l_cellPosition])
        pure ()
    if JR.truth (JR.not (<- JR.call (<- JR.callInherited this "UnitWaypointBehavior2" "getSteeringVisitorList_0" #[]) "contains_1" #[(<- JR.getField this "buildingSteeringVisitor")])) then
        let _ := (<- JR.call (<- JR.callInherited this "UnitWaypointBehavior2" "getSteeringVisitorList_0" #[]) "add_1" #[(<- JR.getField this "buildingSteeringVisitor")])
        pure ()
    pure JV.null


def m_buildingChase_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayer : JV := (JR.arg jargs 0)
    let mut l_cellPosition : JV := (JR.arg jargs 1)
    return (<- JR.call (<- JR.getInherited this "UnitWaypointBehavior2" "associatedAdvancedRTSGameLayer") "buildingChase_2" #[l_allbinaryLayer, l_cellPosition])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_fakeWaypoint : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "UnitWaypointBehavior" this #[l_ownerAdvancedRTSGameLayer, l_fakeWaypoint]
    let _ <- jfields this
    JR.setField this "progressTimeDelayHelper" (<- JR.new "TimeDelayHelper" #[(JV.int 5000)])
    JR.setField this "wanderPathsList" (<- JR.new "BasicArrayListD" #[])
    let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
    JR.setField this "waypointPathRunnable" (<- JR.cond (<- JR.callStatic "J2MEUtil" "isHTML_0" #[]) (do pure (<- JR.new "MultipassWaypointPathRunnable" #[])) (do pure (<- JR.new "WaypointPathRunnable" #[])))
    pure this

initialize JR.registerClass {
    name := "UnitWaypointBehavior2",
    javaName := "org.allbinary.game.layer.unit.UnitWaypointBehavior2",
    super := "UnitWaypointBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("unitWaypointStrings_UnitWaypointBehavior2", JV.null), ("basicColorFactory", JV.null), ("layerDistanceUtil", JV.null), ("pathFindingThreadPool", JV.null), ("progressTimeDelayHelper", JV.null), ("wanderPathsList", JV.null), ("waypointPathRunnable", JV.null), ("sensorRange", (JV.int 0)), ("closeRange", (JV.int 0)), ("nextUnvisitedPathGeographicMapCellPosition", JV.null), ("afterNextUnvisitedPathGeographicMapCellPosition", JV.null), ("waitingOnTargetPath", (JV.bool false)), ("waitingOnWaypointPath", (JV.bool false)), ("targetWithoutCachedPathLayerInterface", JV.null), ("buildingSteeringVisitor", JV.null)],
    statics := #[("runningWaypointPathList", JV.null), ("TARGET_DISTANCE", (JV.str "Target Distance")), ("TARGET_LAYER", (JV.str "Target Layer"))],
    methods := #[
        ("initRange_1", #["int"], false, m_initRange_1), 
        ("getNextUnvisitedPathGeographicMapCellPosition_0", #[], false, m_getNextUnvisitedPathGeographicMapCellPosition_0), 
        ("isRunning_0", #[], false, m_isRunning_0), 
        ("processTick_1", #["AllBinaryLayerManager"], false, m_processTick_1), 
        ("onEnemyMovement_1", #["AdvancedRTSGameLayer"], false, m_onEnemyMovement_1), 
        ("processPossibleTarget_2", #["AdvancedRTSGameLayer", "int"], false, m_processPossibleTarget_2), 
        ("teleportIfNoProgress_0", #[], false, m_teleportIfNoProgress_0), 
        ("setTarget_2", #["AdvancedRTSGameLayer", "int"], false, m_setTarget_2), 
        ("setTargetPath_0", #[], false, m_setTargetPath_0), 
        ("setGeographicMapCellHistoryPath_1", #["BasicArrayList"], false, m_setGeographicMapCellHistoryPath_1), 
        ("processWaypoint_0", #[], false, m_processWaypoint_0), 
        ("wander_0", #[], false, m_wander_0), 
        ("visitIfAtMidPoint_1", #["GeographicMapCellPosition"], false, m_visitIfAtMidPoint_1), 
        ("processTargetList_0", #[], false, m_processTargetList_0), 
        ("processTargeting_0", #[], false, m_processTargeting_0), 
        ("updateCurrentPathGeographicMapCellPosition_0", #[], false, m_updateCurrentPathGeographicMapCellPosition_0), 
        ("setWaypointPath_1", #["AdvancedRTSGameLayer"], false, m_setWaypointPath_1), 
        ("runWaypointPathTask_1", #["AdvancedRTSGameLayer"], false, m_runWaypointPathTask_1), 
        ("removeWaypoint_2", #["RTSLayer", "String"], false, m_removeWaypoint_2), 
        ("clearTarget_0", #[], false, m_clearTarget_0), 
        ("isWaypointListEmptyOrOnlyTargets_0", #[], false, m_isWaypointListEmptyOrOnlyTargets_0), 
        ("isCloseRange_2", #["AdvancedRTSGameLayer", "int"], false, m_isCloseRange_2), 
        ("isInSensorRange_2", #["CollidableDestroyableDamageableLayer", "int"], false, m_isInSensorRange_2), 
        ("getCurrentTargetingStateString_0", #[], false, m_getCurrentTargetingStateString_0), 
        ("addWaypointFromUser_1", #["AdvancedRTSGameLayer"], false, m_addWaypointFromUser_1), 
        ("addBuildingChase_2", #["AllBinaryLayer", "GeographicMapCellPosition"], false, m_addBuildingChase_2), 
        ("buildingChase_2", #["AllBinaryLayer", "GeographicMapCellPosition"], false, m_buildingChase_2), 
        ("jinit_2", #["UnitLayer", "AdvancedRTSGameLayer"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UnitWaypointBehavior2


namespace jclass_UnitWaypointBehavior2_BuildingSteeringVisitor

def jfields (this : JV) : JM JV := do
    JR.setField this "positionList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_visit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        if JR.truth (<- JR.gt (<- JR.call (<- JR.callInherited this "UnitWaypointBehavior2_BuildingSteeringVisitor" "getList_0" #[]) "size_0" #[]) (JV.int 0)) then
            let mut l_allbinaryLayer : JV := (<- JR.call (<- JR.callInherited this "UnitWaypointBehavior2_BuildingSteeringVisitor" "getList_0" #[]) "get_1" #[(JV.int 0)])
            let mut l_cellPosition : JV := (<- JR.call (<- JR.call this "getPositionList_0" #[]) "get_1" #[(JV.int 0)])
            let mut l_clear : JV := (<- JR.call (<- JR.outer this 1) "buildingChase_2" #[l_allbinaryLayer, l_cellPosition])
            if JR.truth l_clear then
                let _ := (<- JR.call (<- JR.callInherited this "UnitWaypointBehavior2_BuildingSteeringVisitor" "getList_0" #[]) "clear_0" #[])
                let _ := (<- JR.call (<- JR.getField this "positionList") "clear_0" #[])
                return (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
            return (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")
        return (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "visit"), l_e])
            return (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
        else
            throw jex0
    pure JV.null


def m_getPositionList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "positionList")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "SteeringVisitor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UnitWaypointBehavior2_BuildingSteeringVisitor",
    javaName := "org.allbinary.game.layer.unit.UnitWaypointBehavior2$BuildingSteeringVisitor",
    super := "SteeringVisitor",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("positionList", JV.null)],
    statics := #[],
    methods := #[
        ("visit_1", #["Any"], false, m_visit_1), 
        ("getPositionList_0", #[], false, m_getPositionList_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UnitWaypointBehavior2_BuildingSteeringVisitor


