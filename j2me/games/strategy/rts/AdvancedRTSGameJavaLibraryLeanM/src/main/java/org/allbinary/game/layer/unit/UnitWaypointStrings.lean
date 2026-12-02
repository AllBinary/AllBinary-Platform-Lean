-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.unit
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UnitWaypointStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "PATHING" (JV.str "Pathing")
    JR.setField this "WANDERING" (JV.str "Order?")
    JR.setField this "THINKING" (JV.str "Thinking")
    JR.setField this "THINKING_ABOUT_TARGET" (JV.str "Hmmm")
    JR.setField this "TARGET" (JV.str "Target")
    JR.setField this "KILL" (JV.str "Kill!")
    JR.setField this "STOP" (JV.str "Stop")
    JR.setField this "WAYPOINT_DESTROYED_SHORT" (JV.str "Uh Oh")
    JR.setField this "WAYPOINT_DESTROYED" (JV.str "Waypoint Destroyed")
    JR.setField this "ALL_VISITED_SHORT" (JV.str "Arrived")
    JR.setField this "ALL_VISITED" (JV.str "All Visited")
    JR.setField this "ALREADY_THERE_SHORT" (JV.str "Again?")
    JR.setField this "ALREADY_THERE" (JV.str "Already There")
    JR.setField this "NEXT_PATH_NODE" (<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "NEXT") (JV.str " Path Node"))
    JR.setField this "_ALL_VISITED_SHORT" (JV.str " Arrived")
    JR.setField this "_ALREADY_THERE_SHORT" (JV.str " Again?")
    JR.setField this "VISITED_MOST_OF_THE_PATH" (JV.str " visited most of the path")
    JR.setField this "RETURNING_AS_WAYPOINT_PATH_LIST" (JV.str " returning as waypointPathsList was runningWaypointPathList")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "UnitWaypointStrings" "instance" (<- JR.new "UnitWaypointStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "UnitWaypointStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UnitWaypointStrings",
    javaName := "org.allbinary.game.layer.unit.UnitWaypointStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("PATHING", JV.null), ("WANDERING", JV.null), ("THINKING", JV.null), ("THINKING_ABOUT_TARGET", JV.null), ("TARGET", JV.null), ("KILL", JV.null), ("STOP", JV.null), ("WAYPOINT_DESTROYED_SHORT", JV.null), ("WAYPOINT_DESTROYED", JV.null), ("ALL_VISITED_SHORT", JV.null), ("ALL_VISITED", JV.null), ("ALREADY_THERE_SHORT", JV.null), ("ALREADY_THERE", JV.null), ("NEXT_PATH_NODE", JV.null), ("_ALL_VISITED_SHORT", JV.null), ("_ALREADY_THERE_SHORT", JV.null), ("VISITED_MOST_OF_THE_PATH", JV.null), ("RETURNING_AS_WAYPOINT_PATH_LIST", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UnitWaypointStrings


