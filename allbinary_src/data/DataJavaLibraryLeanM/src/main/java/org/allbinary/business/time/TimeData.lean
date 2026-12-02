-- Generated Code Do Not Modify
-- package org.allbinary.business.time
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TimeData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "TIME_NAME")
    JR.setField this "START" (JV.str "TIME_START")
    JR.setField this "END" (JV.str "TIME_END")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TimeData" "instance" (<- JR.new "TimeData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TimeData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TimeData",
    javaName := "org.allbinary.business.time.TimeData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("START", JV.null), ("END", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TimeData


