-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WaypointRunnableLogHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "WaypointRunnableLogHelper" "instance" (<- JR.new "WaypointRunnableLogHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "WaypointRunnableLogHelper" "instance")


def m_start_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    pure JV.null


def m_end_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WaypointRunnableLogHelper",
    javaName := "org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("start_1", #["PathFindingLayerInterface"], false, m_start_1), 
        ("end_1", #["PathFindingLayerInterface"], false, m_end_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WaypointRunnableLogHelper


