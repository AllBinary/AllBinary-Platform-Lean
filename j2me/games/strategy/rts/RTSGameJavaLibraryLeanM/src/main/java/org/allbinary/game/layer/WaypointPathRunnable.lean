-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WaypointPathRunnable

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "WaypointPathRunnable" "pathFindingLayer") "getWaypointRunnableLogHelper_0" #[]) "start_1" #[(<- JR.getInherited this "WaypointPathRunnable" "pathFindingLayer")])
        let mut l_waypointBehavior : JV := (<- JR.call (<- JR.getInherited this "WaypointPathRunnable" "pathFindingLayer") "getWaypointBehavior_0" #[])
        let mut l_geographicMapCellPosition : JV := (<- JR.call (<- JR.getInherited this "WaypointPathRunnable" "pathFindingLayer") "getCurrentGeographicMapCellPosition_0" #[])
        if JR.truth (<- JR.eq l_geographicMapCellPosition JV.null) then
            throw (<- JR.new "Exception" #[(JV.str "Should never be running here")])
        let _ := (<- JR.call l_waypointBehavior "setWaypointPathsList_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.getInherited this "WaypointPathRunnable" "targetPathFindingLayer") "getWaypointBehavior_0" #[]) "getWaypoint_0" #[]) "getPathsListRunnable_1" #[l_geographicMapCellPosition])])
        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "WaypointPathRunnable" "pathFindingLayer") "getWaypointRunnableLogHelper_0" #[]) "end_1" #[(<- JR.getInherited this "WaypointPathRunnable" "pathFindingLayer")])
        let _ := (<- JR.callStatic "Thread" "sleep_1" #[(<- JR.add (JV.long 15) ((<- JR.mul (<- JR.getInherited this "WaypointPathRunnable" "priorityP") (JV.int 2))))])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "RUN"), l_e])
            let _ := (<- JR.callInherited this "WaypointPathRunnable" "setRunning_1" #[(JV.bool false)])
            pure ()
        else
            throw jex0
    pure JV.null


def m_isDone_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "WaypointPathRunnableBase" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WaypointPathRunnable",
    javaName := "org.allbinary.game.layer.WaypointPathRunnable",
    super := "WaypointPathRunnableBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("isDone_0", #[], false, m_isDone_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WaypointPathRunnable


