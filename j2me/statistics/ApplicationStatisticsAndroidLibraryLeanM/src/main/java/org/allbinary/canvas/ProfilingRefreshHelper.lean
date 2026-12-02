-- Generated Code Do Not Modify
-- package org.allbinary.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ProfilingRefreshHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "firstTime" (JV.bool true)
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ProfilingRefreshHelper" "instance" (<- JR.new "ProfilingRefreshHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ProfilingRefreshHelper" "instance")


def m_initView_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_view : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AndroidGameStatistics" this "initView_1" #[l_view])
    JR.setField this "frameProcessingTimeElapsed" (JR.asJ (<- JR.call (<- JR.callInherited this "ProfilingRefreshHelper" "getTimeDelayHelper_0" #[]) "getStartTime_0" #[]))
    JR.setField this "bestFrameProcessingTime" (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
    JR.setField this "worstFrameProcessingTime" (JR.asI (JV.int 0))
    pure JV.null


def m_nextFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "frameProcessingTimeElapsed" (JR.asJ (<- JR.sub (<- JR.callStatic "System" "currentTimeMillis_0" #[]) (<- JR.getField this "frameProcessingTimeElapsed")))
    if JR.truth (<- JR.ne (<- JR.getField this "firstTime") (JV.bool true)) then
        if JR.truth (<- JR.gt (<- JR.getField this "frameProcessingTimeElapsed") (JR.toJ (<- JR.getField this "worstFrameProcessingTime"))) then
            JR.setField this "worstFrameProcessingTime" (JR.asI (JR.toI (<- JR.getField this "frameProcessingTimeElapsed")))
            pure ()
        if JR.truth (<- JR.lt (<- JR.getField this "frameProcessingTimeElapsed") (JR.toJ (<- JR.getField this "bestFrameProcessingTime"))) then
            JR.setField this "bestFrameProcessingTime" (JR.asI (JR.toI (<- JR.getField this "frameProcessingTimeElapsed")))
            pure ()
        pure ()
    else
        JR.setField this "firstTime" (JV.bool false)
        pure ()
    let _ := (<- JR.callSuper "AndroidGameStatistics" this "nextFrame_0" #[])
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.callSuper "AndroidGameStatistics" this "toString_0" #[])]) "append_1" #[(JV.str " Worst: ")]) "appendint_1" #[(<- JR.getField this "worstFrameProcessingTime")]) "append_1" #[(JV.str " Best: ")]) "appendint_1" #[(<- JR.getField this "bestFrameProcessingTime")]) "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AndroidGameStatistics" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ProfilingRefreshHelper",
    javaName := "org.allbinary.canvas.ProfilingRefreshHelper",
    super := "AndroidGameStatistics",
    interfaces := #[],
    isInterface := false,
    fields := #[("firstTime", (JV.bool false)), ("bestFrameProcessingTime", (JV.int 0)), ("worstFrameProcessingTime", (JV.int 0)), ("frameProcessingTimeElapsed", (JV.long 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("initView_1", #["View"], false, m_initView_1), 
        ("nextFrame_0", #[], false, m_nextFrame_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ProfilingRefreshHelper


