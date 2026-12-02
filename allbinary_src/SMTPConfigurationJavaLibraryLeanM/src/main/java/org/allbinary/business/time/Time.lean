-- Generated Code Do Not Modify
-- package org.allbinary.business.time
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Time

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getLong_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "timeLong")


def m_getlong_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.call (<- JR.getField this "timeLong") "longValue_0" #[]))


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call this "getLong_0" #[]) "toString_0" #[])


def jinit_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_time : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "timeLong" (<- JR.new "Long" #[l_time])
    pure this


def jinit_1_long (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_time : JV := (JR.asJ (JR.arg jargs 0))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "timeLong" (<- JR.new "Long" #[l_time])
    pure this

initialize JR.registerClass {
    name := "Time",
    javaName := "org.allbinary.business.time.Time",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("timeLong", JV.null)],
    statics := #[],
    methods := #[
        ("getLong_0", #[], false, m_getLong_0), 
        ("getlong_0", #[], false, m_getlong_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["String"], false, jinit_1_String), 
        ("jinit_1", #["long"], false, jinit_1_long)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Time


