-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WaypointRunnableSelectedLogHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "WaypointRunnableSelectedLogHelper" "instanceC" (<- JR.new "WaypointRunnableSelectedLogHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "WaypointRunnableSelectedLogHelper" "instanceC")


def m_start_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_pathFindingLayerInterface "getName_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getField this "commonStrings") "START_RUNNABLE")]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
    pure JV.null


def m_end_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_pathFindingLayerInterface "getName_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getField this "commonStrings") "END_RUNNABLE")]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "WaypointRunnableLogHelper" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WaypointRunnableSelectedLogHelper",
    javaName := "org.allbinary.game.layer.waypoint.WaypointRunnableSelectedLogHelper",
    super := "WaypointRunnableLogHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null)],
    statics := #[("instanceC", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("start_1", #["PathFindingLayerInterface"], false, m_start_1), 
        ("end_1", #["PathFindingLayerInterface"], false, m_end_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WaypointRunnableSelectedLogHelper


