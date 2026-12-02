-- Generated Code Do Not Modify
-- package org.allbinary.debug
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidDebug

def jfields (this : JV) : JM JV := do
    JR.setField this "startTime" (JR.asJ (<- JR.getStatic "Long" "MAX_VALUE"))
    JR.setField this "running" (JV.bool false)
    JR.setField this "bufferSize" (JR.asI (<- JR.mul (<- JR.mul (JV.int 32) (JV.int 1024)) (JV.int 1024)))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_start_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "setStartTime_1" #[(<- JR.callStatic "System" "currentTimeMillis_0" #[])])
    let _ := (<- JR.callStatic "Debug" "startMethodTracing_2" #[(JV.str "trace"), (<- JR.getField this "bufferSize")])
    let _ := (<- JR.call this "setRunning_1" #[(JV.bool true)])
    pure JV.null


def m_stop_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "startTime" (JR.asJ (<- JR.getStatic "Long" "MAX_VALUE"))
    let _ := (<- JR.callStatic "Debug" "stopMethodTracing_0" #[])
    let _ := (<- JR.call this "setRunning_1" #[(JV.bool false)])
    pure JV.null


def m_getMaxTime_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (JV.long 120000))


def m_setStartTime_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startTime : JV := (JR.asJ (JR.arg jargs 0))
    JR.setField this "startTime" (JR.asJ l_startTime)
    pure JV.null


def m_getStartTime_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.getField this "startTime"))


def m_setRunning_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_running : JV := (JR.arg jargs 0)
    JR.setField this "running" l_running
    pure JV.null


def m_isRunning_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "running")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AndroidDebug",
    javaName := "org.allbinary.debug.AndroidDebug",
    super := "Object",
    interfaces := #["DebugInterface"],
    isInterface := false,
    fields := #[("startTime", (JV.long 0)), ("running", (JV.bool false)), ("bufferSize", (JV.int 0))],
    statics := #[],
    methods := #[
        ("start_0", #[], false, m_start_0), 
        ("stop_0", #[], false, m_stop_0), 
        ("getMaxTime_0", #[], false, m_getMaxTime_0), 
        ("setStartTime_1", #["long"], false, m_setStartTime_1), 
        ("getStartTime_0", #[], false, m_getStartTime_0), 
        ("setRunning_1", #["boolean"], false, m_setRunning_1), 
        ("isRunning_0", #[], false, m_isRunning_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidDebug


