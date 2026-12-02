-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MultipassWaypointPathRunnable

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicArrayListUtil" (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[])
    JR.setField this "multipassState" (<- JR.new "MultipassState" #[])
    JR.setField this "done" (JV.bool false)
    JR.setField this "list" (<- JR.call (<- JR.getField this "basicArrayListUtil") "getImmutableInstance_0" #[])
    JR.setField this "pathFindingInfo" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    JR.setField this "FIRST_RUNNABLE" (<- JR.newWith "MultipassWaypointPathRunnable_FirstRunnable" this #[] #[this])
    JR.setField this "SECOND_RUNNABLE" (<- JR.newWith "MultipassWaypointPathRunnable_SecondRunnable" this #[] #[this])
    JR.setField this "END_RUNNABLE" (<- JR.newWith "MultipassWaypointPathRunnable_EndRunnable" this #[] #[this])
    JR.setField this "ALREADY_ENDED_RUNNABLE" (<- JR.newWith "MultipassWaypointPathRunnable_jAnon1" this #[] #[])
    JR.setField this "currentPassRunnable" (<- JR.getField this "FIRST_RUNNABLE")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setRunning_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_isRunning : JV := (JR.arg jargs 0)
    JR.setInherited this "MultipassWaypointPathRunnable" "runningP" l_isRunning
    if JR.truth (<- JR.getInherited this "MultipassWaypointPathRunnable" "runningP") then
        let _ := (<- JR.call this "reset_0" #[])
        JR.setField this "done" (JV.bool false)
        pure ()
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let _ := (<- JR.call (<- JR.getField this "currentPassRunnable") "run_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "RUN"), l_e])
            let _ := (<- JR.call this "setRunning_1" #[(JV.bool false)])
            pure ()
        else
            throw jex0
    pure JV.null


def m_reset2_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField (<- JR.getField this "multipassState") "step" (JR.asI (JV.int 0))
    JR.setField (<- JR.getField this "multipassState") "iteration" (JR.asI (JV.int 0))
    JR.setField (<- JR.getField this "multipassState") "iteration2" (JR.asI (JV.int 0))
    JR.setField this "pathFindingInfo" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_finish_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "reset2_0" #[])
    JR.setField this "currentPassRunnable" (<- JR.getField this "ALREADY_ENDED_RUNNABLE")
    JR.setField this "done" (JV.bool true)
    pure JV.null


def m_isDone_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "done")


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "reset2_0" #[])
    JR.setField this "currentPassRunnable" (<- JR.getField this "FIRST_RUNNABLE")
    JR.setField this "done" (JV.bool false)
    pure JV.null


def m_processFirstRunnable_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "MultipassWaypointPathRunnable" "pathFindingLayer") "getWaypointRunnableLogHelper_0" #[]) "start_1" #[(<- JR.getInherited this "MultipassWaypointPathRunnable" "pathFindingLayer")])
        let _ := (<- JR.call this "reset2_0" #[])
        let mut l_geographicMapCellPosition : JV := (<- JR.call (<- JR.getInherited this "MultipassWaypointPathRunnable" "pathFindingLayer") "getCurrentGeographicMapCellPosition_0" #[])
        if JR.truth (<- JR.eq l_geographicMapCellPosition JV.null) then
            throw (<- JR.new "Exception" #[(JV.str "Should never be running here")])
        JR.setField this "pathFindingInfo" (<- JR.call (<- JR.call (<- JR.call (<- JR.getInherited this "MultipassWaypointPathRunnable" "targetPathFindingLayer") "getWaypointBehavior_0" #[]) "getWaypoint_0" #[]) "getPathFindingInfo_1" #[l_geographicMapCellPosition])
        let mut l_localPathFindingInfo : JV := (<- JR.getField this "pathFindingInfo")
        JR.setField this "list" (<- JR.call (<- JR.call (<- JR.call (<- JR.getInherited this "MultipassWaypointPathRunnable" "targetPathFindingLayer") "getWaypointBehavior_0" #[]) "getWaypoint_0" #[]) "getPathsList_3" #[l_geographicMapCellPosition, l_localPathFindingInfo, (<- JR.getField this "multipassState")])
        if JR.truth (<- JR.ne (<- JR.getField this "list") (<- JR.call (<- JR.getField this "basicArrayListUtil") "getImmutableInstance_0" #[])) then
            let _ := (<- JR.call (<- JR.getField this "END_RUNNABLE") "run_0" #[])
            pure ()
        else
            JR.setField this "currentPassRunnable" (<- JR.getField this "SECOND_RUNNABLE")
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "RUN"), l_e])
            let _ := (<- JR.call this "setRunning_1" #[(JV.bool false)])
            let _ := (<- JR.call this "finish_0" #[])
            pure ()
        else
            throw jex1
    pure JV.null


def m_processSecondRunnable_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_geographicMapCellPosition : JV := (<- JR.call (<- JR.getInherited this "MultipassWaypointPathRunnable" "pathFindingLayer") "getCurrentGeographicMapCellPosition_0" #[])
        let mut l_localPathFindingInfo : JV := (<- JR.getField this "pathFindingInfo")
        JR.setField this "list" (<- JR.call (<- JR.call (<- JR.call (<- JR.getInherited this "MultipassWaypointPathRunnable" "targetPathFindingLayer") "getWaypointBehavior_0" #[]) "getWaypoint_0" #[]) "getPathsList_3" #[l_geographicMapCellPosition, l_localPathFindingInfo, (<- JR.getField this "multipassState")])
        if JR.truth (<- JR.ne (<- JR.getField this "list") (<- JR.call (<- JR.getField this "basicArrayListUtil") "getImmutableInstance_0" #[])) then
            let _ := (<- JR.call (<- JR.getField this "END_RUNNABLE") "run_0" #[])
            pure ()
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "RUN"), l_e])
            let _ := (<- JR.call this "setRunning_1" #[(JV.bool false)])
            let _ := (<- JR.call this "finish_0" #[])
            pure ()
        else
            throw jex2
    pure JV.null


def m_processEndRunnable_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_waypointBehavior : JV := (<- JR.call (<- JR.getInherited this "MultipassWaypointPathRunnable" "pathFindingLayer") "getWaypointBehavior_0" #[])
        let _ := (<- JR.call l_waypointBehavior "setWaypointPathsList_1" #[(<- JR.getField this "list")])
        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "MultipassWaypointPathRunnable" "pathFindingLayer") "getWaypointRunnableLogHelper_0" #[]) "end_1" #[(<- JR.getInherited this "MultipassWaypointPathRunnable" "pathFindingLayer")])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "RUN"), l_e])
            let _ := (<- JR.call this "setRunning_1" #[(JV.bool false)])
            pure ()
        else
            throw jex3
    let _ := (<- JR.call this "finish_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "WaypointPathRunnableBase" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MultipassWaypointPathRunnable",
    javaName := "org.allbinary.game.layer.MultipassWaypointPathRunnable",
    super := "WaypointPathRunnableBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("basicArrayListUtil", JV.null), ("multipassState", JV.null), ("done", (JV.bool false)), ("list", JV.null), ("pathFindingInfo", JV.null), ("FIRST_RUNNABLE", JV.null), ("SECOND_RUNNABLE", JV.null), ("END_RUNNABLE", JV.null), ("ALREADY_ENDED_RUNNABLE", JV.null), ("currentPassRunnable", JV.null)],
    statics := #[],
    methods := #[
        ("setRunning_1", #["boolean"], false, m_setRunning_1), 
        ("run_0", #[], false, m_run_0), 
        ("reset2_0", #[], false, m_reset2_0), 
        ("finish_0", #[], false, m_finish_0), 
        ("isDone_0", #[], false, m_isDone_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("processFirstRunnable_0", #[], false, m_processFirstRunnable_0), 
        ("processSecondRunnable_0", #[], false, m_processSecondRunnable_0), 
        ("processEndRunnable_0", #[], false, m_processEndRunnable_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MultipassWaypointPathRunnable


namespace jclass_MultipassWaypointPathRunnable_FirstRunnable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "multipassWaypointPathRunnable") "processFirstRunnable_0" #[])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_multipassWaypointPathRunnable : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "ARunnable" this #[]
    let _ <- jfields this
    JR.setField this "multipassWaypointPathRunnable" l_multipassWaypointPathRunnable
    pure this

initialize JR.registerClass {
    name := "MultipassWaypointPathRunnable_FirstRunnable",
    javaName := "org.allbinary.game.layer.MultipassWaypointPathRunnable$FirstRunnable",
    super := "ARunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("multipassWaypointPathRunnable", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_1", #["MultipassWaypointPathRunnable"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MultipassWaypointPathRunnable_FirstRunnable


namespace jclass_MultipassWaypointPathRunnable_SecondRunnable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "multipassWaypointPathRunnable") "processSecondRunnable_0" #[])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_multipassWaypointPathRunnable : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "ARunnable" this #[]
    let _ <- jfields this
    JR.setField this "multipassWaypointPathRunnable" l_multipassWaypointPathRunnable
    pure this

initialize JR.registerClass {
    name := "MultipassWaypointPathRunnable_SecondRunnable",
    javaName := "org.allbinary.game.layer.MultipassWaypointPathRunnable$SecondRunnable",
    super := "ARunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("multipassWaypointPathRunnable", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_1", #["MultipassWaypointPathRunnable"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MultipassWaypointPathRunnable_SecondRunnable


namespace jclass_MultipassWaypointPathRunnable_EndRunnable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "multipassWaypointPathRunnable") "processEndRunnable_0" #[])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_multipassWaypointPathRunnable : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "ARunnable" this #[]
    let _ <- jfields this
    JR.setField this "multipassWaypointPathRunnable" l_multipassWaypointPathRunnable
    pure this

initialize JR.registerClass {
    name := "MultipassWaypointPathRunnable_EndRunnable",
    javaName := "org.allbinary.game.layer.MultipassWaypointPathRunnable$EndRunnable",
    super := "ARunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("multipassWaypointPathRunnable", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_1", #["MultipassWaypointPathRunnable"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MultipassWaypointPathRunnable_EndRunnable


namespace jclass_MultipassWaypointPathRunnable_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ARunnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MultipassWaypointPathRunnable_jAnon1",
    javaName := "org.allbinary.game.layer.MultipassWaypointPathRunnable$1",
    super := "ARunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MultipassWaypointPathRunnable_jAnon1


