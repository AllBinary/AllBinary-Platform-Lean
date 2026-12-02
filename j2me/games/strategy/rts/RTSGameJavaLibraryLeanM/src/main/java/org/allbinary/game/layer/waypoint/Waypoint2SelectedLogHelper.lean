-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Waypoint2SelectedLogHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "positionStrings" (<- JR.callStatic "PositionStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "ENEMY_POSSIBLE_TARGET" (JV.str " Enemy Possible Target: ")
    JR.setField this "CLOSE_RANGE" (JV.str "closeRange: ")
    JR.setField this "SENSOR_RANGE" (JV.str " sensorRange: ")
    JR.setField this "ONLY_TARGETS" (JV.str " Only Targets: ")
    JR.setField this "SHORTER_THAN_CURRENT_TARGET_DISTANCE" (JV.str " isShorterThanCurrentTargetDistance: ")
    JR.setField this "CURRENT_TARGET_DESTROYED" (JV.str " isCurrentTargetDestroyed: ")
    JR.setField this "CURRENT_TARGET_NOT_AVAILABLE" (JV.str " isCurrentTargetNotAvailable: ")
    JR.setField this "PROCESS_POSSIBLE_TARGET" (JV.str "selected: processPossibleTarget1")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "Waypoint2SelectedLogHelper" "instanceC" (<- JR.new "Waypoint2SelectedLogHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "Waypoint2SelectedLogHelper" "instanceC")


def m_initRange_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_closeRange : JV := (JR.asI (JR.arg jargs 1))
    let mut l_sensorRange : JV := (JR.asI (JR.arg jargs 2))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "CLOSE_RANGE")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_closeRange])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "SENSOR_RANGE")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_sensorRange])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: initRange")])
    pure JV.null


def m_processPossibleTarget_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_waypointBehaviorBase : JV := (JR.arg jargs 1)
    let mut l_layerInterface : JV := (JR.arg jargs 2)
    let mut l_anotherTargetDistance : JV := (JR.asI (JR.arg jargs 3))
    let mut l_isShorterThanCurrentTargetDistance : JV := (JR.arg jargs 4)
    let mut l_isCurrentTargetDestroyed : JV := (JR.arg jargs 5)
    if JR.truth (<- JR.cand (<- JR.call l_waypointBehaviorBase "isWaypointListEmptyOrOnlyTargets_0" #[]) (do pure (<- JR.call l_waypointBehaviorBase "isInSensorRange_2" #[l_layerInterface, l_anotherTargetDistance]))) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "ONLY_TARGETS")])
        let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call l_waypointBehaviorBase "isWaypointListEmptyOrOnlyTargets_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "SHORTER_THAN_CURRENT_TARGET_DISTANCE")])
        let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[l_isShorterThanCurrentTargetDistance])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "CURRENT_TARGET_DESTROYED")])
        let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[l_isCurrentTargetDestroyed])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "CURRENT_TARGET_NOT_AVAILABLE")])
        let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[((<- JR.eq (<- JR.call l_waypointBehaviorBase "getCurrentTargetLayerInterface_0" #[]) JV.null))])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField this "PROCESS_POSSIBLE_TARGET")])
        pure ()
    pure JV.null


def m_processSetTarget_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_waypointBehaviorBase : JV := (JR.arg jargs 1)
    let mut l_layerInterface : JV := (JR.arg jargs 2)
    let mut l_anotherTargetDistance : JV := (JR.asI (JR.arg jargs 3))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_waypointBehaviorBase "getCurrentTargetingStateString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "ENEMY_POSSIBLE_TARGET")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_layerInterface "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " anotherTargetDistance: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_anotherTargetDistance])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: processPossibleTarget2")])
    pure JV.null


def m_processPossibleTargetCloser_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_waypointBehaviorBase : JV := (JR.arg jargs 1)
    let mut l_layerInterface : JV := (JR.arg jargs 2)
    let mut l_anotherTargetDistance : JV := (JR.asI (JR.arg jargs 3))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_waypointBehaviorBase "getCurrentTargetingStateString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "ENEMY_POSSIBLE_TARGET")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_layerInterface "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " anotherTargetDistance: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_anotherTargetDistance])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: processPossibleTarget3")])
    pure JV.null


def m_setTarget_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_waypointBehaviorBase : JV := (JR.arg jargs 1)
    let mut l_layerInterface : JV := (JR.arg jargs 2)
    let mut l_anotherTargetDistance : JV := (JR.asI (JR.arg jargs 3))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_waypointBehaviorBase "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " targeting: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_layerInterface "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " at: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_anotherTargetDistance])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " instead of: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_waypointBehaviorBase "getCurrentTargetingStateString_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: setTarget")])
    pure JV.null


def m_setTargetPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Target Destroyed"), this, (JV.str "selected: setTargetPath")])
    pure JV.null


def m_setTargetPathIgnoreNewPath_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_waypointBehaviorBase : JV := (JR.arg jargs 1)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Set Path To Target: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call l_waypointBehaviorBase "getCurrentTargetLayerInterface_0" #[]) "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "stringUtil") "toString_1" #[(<- JR.call l_waypointBehaviorBase "getCurrentTargetLayerInterface_0" #[])])])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: setTargetPath")])
    pure JV.null


def m_processWaypoint_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_waypointBehaviorBase : JV := (JR.arg jargs 1)
    let mut l_targetLayer : JV := (JR.arg jargs 2)
    let mut l_size : JV := (JR.asI (JR.arg jargs 3))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Size: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_size])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Waypoint: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_targetLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Target: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "stringUtil") "toString_1" #[(<- JR.call l_waypointBehaviorBase "getCurrentTargetLayerInterface_0" #[])])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " isTrackingWaypoint: ")])
    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call l_waypointBehaviorBase "isTrackingWaypoint_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " WaypointOverridesAttacking: ")])
    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call l_waypointBehaviorBase "isWaypointOverridesAttacking_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: processWaypoint")])
    pure JV.null


def m_processWaypointTracked_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_waypointBehaviorBase : JV := (JR.arg jargs 1)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " currentPathGeographicMapCellPosition: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "stringUtil") "toString_1" #[(<- JR.call l_waypointBehaviorBase "getCurrentPathGeographicMapCellPosition_0" #[])])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " nextUnvisitedPathGeographicMapCellPosition: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "stringUtil") "toString_1" #[(<- JR.call l_waypointBehaviorBase "getNextUnvisitedPathGeographicMapCellPosition_0" #[])])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Tracked: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "stringUtil") "toString_1" #[(<- JR.call (<- JR.call l_waypointBehaviorBase "getCurrentGeographicMapCellHistory_0" #[]) "getTracked_0" #[])])])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: processWaypoint")])
    pure JV.null


def m_processWaypointTrackedVisit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Visited: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "stringUtil") "toString_1" #[l_geographicMapCellPosition])])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: processWaypoint")])
    pure JV.null


def m_processWaypointTrackedWithoutProgress_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_reason : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[l_reason]) "toString_0" #[]), this, (JV.str "turnTo")])
    pure JV.null


def m_wander_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[]), this, (JV.str "wander")])
    pure JV.null


def m_targetDestroyed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " Target Destroyed")]) "toString_0" #[]), this, (JV.str "selected: processTargeting")])
    pure JV.null


def m_processTargeting_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_dx : JV := (JR.asI (JR.arg jargs 1))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 2))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "positionStrings") "DX_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_dx])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "positionStrings") "DY_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_dy])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: processTargeting")])
    pure JV.null


def m_processTargetingNonWayPoint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_dx : JV := (JR.asI (JR.arg jargs 1))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 2))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Targeting Non Waypoint ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "positionStrings") "DX_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_dx])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "positionStrings") "DY_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_dy])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: processTargeting")])
    pure JV.null


def m_removeWaypoint_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_unitWaypointBehavior2 : JV := (JR.arg jargs 1)
    let mut l_waypointLayer : JV := (JR.arg jargs 2)
    let mut l_reason : JV := (JR.arg jargs 3)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_unitWaypointBehavior2 "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " remove: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_waypointLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " because: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_reason])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: removeWaypoint")])
    pure JV.null


def m_removeWaypointList_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_unitWaypointBehavior2 : JV := (JR.arg jargs 1)
    let mut l_list : JV := (JR.arg jargs 2)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_unitWaypointBehavior2 "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Waypoints: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "stringUtil") "toString_1" #[l_list])])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: removeWaypoint")])
    pure JV.null


def m_removeWaypointClear_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " Clearing removed waypoint")]) "toString_0" #[]), this, (JV.str "selected: removeWaypoint")])
    pure JV.null


def m_clearTarget_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " Cleared Target")]) "toString_0" #[]), this, (JV.str "selected: clearTarget")])
    pure JV.null


def m_addWaypointFromUser_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_advancedRTSGameLayer : JV := (JR.arg jargs 1)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Adding Waypoint to Selected: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_advancedRTSGameLayer "getName_0" #[])])
    if JR.truth (<- JR.ne (<- JR.call l_advancedRTSGameLayer "getParentLayer_0" #[]) JV.null) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " With Parent: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call l_advancedRTSGameLayer "getParentLayer_0" #[]) "getName_0" #[])])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: onWaypointEvent")])
    pure JV.null


def m_targetMovedSoRetarget_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " - target moved so retargeting")]) "toString_0" #[]), this, (JV.str "turnTo")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Waypoint2LogHelper" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "Waypoint2SelectedLogHelper",
    javaName := "org.allbinary.game.layer.waypoint.Waypoint2SelectedLogHelper",
    super := "Waypoint2LogHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonSeps", JV.null), ("positionStrings", JV.null), ("stringUtil", JV.null), ("ENEMY_POSSIBLE_TARGET", JV.null), ("CLOSE_RANGE", JV.null), ("SENSOR_RANGE", JV.null), ("ONLY_TARGETS", JV.null), ("SHORTER_THAN_CURRENT_TARGET_DISTANCE", JV.null), ("CURRENT_TARGET_DESTROYED", JV.null), ("CURRENT_TARGET_NOT_AVAILABLE", JV.null), ("PROCESS_POSSIBLE_TARGET", JV.null)],
    statics := #[("instanceC", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("initRange_3", #["PathFindingLayerInterface", "int", "int"], false, m_initRange_3), 
        ("processPossibleTarget_6", #["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int", "boolean", "boolean"], false, m_processPossibleTarget_6), 
        ("processSetTarget_4", #["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int"], false, m_processSetTarget_4), 
        ("processPossibleTargetCloser_4", #["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int"], false, m_processPossibleTargetCloser_4), 
        ("setTarget_4", #["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int"], false, m_setTarget_4), 
        ("setTargetPath_1", #["PathFindingLayerInterface"], false, m_setTargetPath_1), 
        ("setTargetPathIgnoreNewPath_2", #["PathFindingLayerInterface", "WaypointBehaviorBase"], false, m_setTargetPathIgnoreNewPath_2), 
        ("processWaypoint_4", #["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int"], false, m_processWaypoint_4), 
        ("processWaypointTracked_2", #["PathFindingLayerInterface", "WaypointBehaviorBase"], false, m_processWaypointTracked_2), 
        ("processWaypointTrackedVisit_2", #["PathFindingLayerInterface", "GeographicMapCellPosition"], false, m_processWaypointTrackedVisit_2), 
        ("processWaypointTrackedWithoutProgress_2", #["PathFindingLayerInterface", "String"], false, m_processWaypointTrackedWithoutProgress_2), 
        ("wander_1", #["PathFindingLayerInterface"], false, m_wander_1), 
        ("targetDestroyed_1", #["PathFindingLayerInterface"], false, m_targetDestroyed_1), 
        ("processTargeting_3", #["PathFindingLayerInterface", "int", "int"], false, m_processTargeting_3), 
        ("processTargetingNonWayPoint_3", #["PathFindingLayerInterface", "int", "int"], false, m_processTargetingNonWayPoint_3), 
        ("removeWaypoint_4", #["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "String"], false, m_removeWaypoint_4), 
        ("removeWaypointList_3", #["PathFindingLayerInterface", "WaypointBehaviorBase", "BasicArrayList"], false, m_removeWaypointList_3), 
        ("removeWaypointClear_1", #["PathFindingLayerInterface"], false, m_removeWaypointClear_1), 
        ("clearTarget_1", #["PathFindingLayerInterface"], false, m_clearTarget_1), 
        ("addWaypointFromUser_2", #["PathFindingLayerInterface", "PathFindingLayerInterface"], false, m_addWaypointFromUser_2), 
        ("targetMovedSoRetarget_1", #["PathFindingLayerInterface"], false, m_targetMovedSoRetarget_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Waypoint2SelectedLogHelper


