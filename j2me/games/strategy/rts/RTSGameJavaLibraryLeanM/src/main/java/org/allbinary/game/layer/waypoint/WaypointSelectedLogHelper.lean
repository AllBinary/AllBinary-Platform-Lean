-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WaypointSelectedLogHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "stringUtil" (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "WaypointSelectedLogHelper" "instanceC" (<- JR.new "WaypointSelectedLogHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "WaypointSelectedLogHelper" "instanceC")


def m_onWaypointEvent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_advancedRTSGameLayer : JV := (JR.arg jargs 1)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " onWaypointEvent: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_advancedRTSGameLayer "getName_0" #[])])
    if JR.truth (<- JR.ne (<- JR.call l_advancedRTSGameLayer "getParentLayer_0" #[]) JV.null) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " With Parent: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call l_advancedRTSGameLayer "getParentLayer_0" #[]) "getName_0" #[])])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "onWaypointEvent")])
    pure JV.null


def m_addWaypointFromBuilding_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_advancedRTSGameLayer : JV := (JR.arg jargs 1)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Adding Waypoint: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_advancedRTSGameLayer "getName_0" #[])])
    if JR.truth (<- JR.ne (<- JR.call l_advancedRTSGameLayer "getParentLayer_0" #[]) JV.null) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " With Parent: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call l_advancedRTSGameLayer "getParentLayer_0" #[]) "getName_0" #[])])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: onWaypointEvent")])
    pure JV.null


def m_addWaypointFromBuildingList_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_advancedRTSGameLayer : JV := (JR.arg jargs 1)
    let mut l_list : JV := (JR.arg jargs 2)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Waypoints: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "stringUtil") "toString_1" #[l_list])])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: onWaypointEvent")])
    pure JV.null


def m_insertWaypoint_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_rtsLayer : JV := (JR.arg jargs 2)
    let mut l_waypointName : JV := (JR.arg jargs 3)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_waypointName])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Insert: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_rtsLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " for Waypoint: ")])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: insertWaypoint")])
    pure JV.null


def m_insertWaypointList_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_rtsLayer : JV := (JR.arg jargs 2)
    let mut l_waypointName : JV := (JR.arg jargs 3)
    let mut l_list : JV := (JR.arg jargs 4)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_waypointName])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Insert: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_rtsLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Waypoints: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "stringUtil") "toString_1" #[l_list])])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: insertWaypoint")])
    pure JV.null


def m_setRandomGeographicMapCellHistoryList_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_pathsList : JV := (JR.arg jargs 1)
    let mut l_size : JV := (JR.asI (<- JR.call l_pathsList "size_0" #[]))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_size])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " -> ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "stringUtil") "toString_1" #[l_pathsList])])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: setRandomGeographicMapCellHistory")])
    pure JV.null


def m_moveAwayFromBuilding_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " Trying to move away from building")]) "toString_0" #[]), this, (JV.str "selected: moveAwayFromBuilding")])
    pure JV.null


def m_needToMove_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_unitWaypointBehavior : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(<- JR.call l_unitWaypointBehavior "getMovementLogicAsString_0" #[])]) "toString_0" #[]), this, (JV.str "needToMove")])
    pure JV.null


def m_setRandomGeographicMapCellHistory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " pathsList is null")]) "toString_0" #[]), this, (JV.str "setRandomGeographicMapCellHistory")])
    pure JV.null


def m_setCurrentPathGeographicMapCellPosition_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_existingCurrentPathGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_currentPathGeographicMapCellPosition : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.eq l_existingCurrentPathGeographicMapCellPosition JV.null) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " currentPathGeographicMapCellPosition: ")]) "append_1" #[(<- JR.call (<- JR.getField this "stringUtil") "toString_1" #[l_currentPathGeographicMapCellPosition])]) "toString_0" #[]), this, (JV.str "setCurrentPathGeographicMapCellPosition")])
        pure ()
    pure JV.null


def m_setNextUnvisitedPathGeographicMapCellPosition_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_existingNextUnvisitedPathGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_nextUnvisitedPathGeographicMapCellPosition : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.ne l_existingNextUnvisitedPathGeographicMapCellPosition l_nextUnvisitedPathGeographicMapCellPosition) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " nextUnvisitedPathGeographicMapCellPosition: ")]) "append_1" #[(<- JR.call (<- JR.getField this "stringUtil") "toString_1" #[l_nextUnvisitedPathGeographicMapCellPosition])]) "toString_0" #[]), this, (JV.str "setNextUnvisitedPathGeographicMapCellPosition")])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "WaypointLogHelper" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WaypointSelectedLogHelper",
    javaName := "org.allbinary.game.layer.waypoint.WaypointSelectedLogHelper",
    super := "WaypointLogHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonSeps", JV.null), ("stringUtil", JV.null)],
    statics := #[("instanceC", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("onWaypointEvent_2", #["PathFindingLayerInterface", "PathFindingLayerInterface"], false, m_onWaypointEvent_2), 
        ("addWaypointFromBuilding_2", #["PathFindingLayerInterface", "PathFindingLayerInterface"], false, m_addWaypointFromBuilding_2), 
        ("addWaypointFromBuildingList_3", #["PathFindingLayerInterface", "PathFindingLayerInterface", "BasicArrayList"], false, m_addWaypointFromBuildingList_3), 
        ("insertWaypoint_4", #["PathFindingLayerInterface", "int", "CollidableDestroyableDamageableLayer", "String"], false, m_insertWaypoint_4), 
        ("insertWaypointList_5", #["PathFindingLayerInterface", "int", "CollidableDestroyableDamageableLayer", "String", "BasicArrayList"], false, m_insertWaypointList_5), 
        ("setRandomGeographicMapCellHistoryList_2", #["PathFindingLayerInterface", "BasicArrayList"], false, m_setRandomGeographicMapCellHistoryList_2), 
        ("moveAwayFromBuilding_1", #["PathFindingLayerInterface"], false, m_moveAwayFromBuilding_1), 
        ("needToMove_2", #["PathFindingLayerInterface", "WaypointBehaviorBase"], false, m_needToMove_2), 
        ("setRandomGeographicMapCellHistory_1", #["PathFindingLayerInterface"], false, m_setRandomGeographicMapCellHistory_1), 
        ("setCurrentPathGeographicMapCellPosition_3", #["PathFindingLayerInterface", "GeographicMapCellPosition", "GeographicMapCellPosition"], false, m_setCurrentPathGeographicMapCellPosition_3), 
        ("setNextUnvisitedPathGeographicMapCellPosition_3", #["PathFindingLayerInterface", "GeographicMapCellPosition", "GeographicMapCellPosition"], false, m_setNextUnvisitedPathGeographicMapCellPosition_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WaypointSelectedLogHelper


