-- Generated Code Do Not Modify
-- package org.allbinary.business.installer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Portion

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getCurrent_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "current")


def m_getTotal_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "total")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "current" (<- JR.call l_hashMap "get_1" #[(JV.str "current")])
    JR.setField this "total" (<- JR.call l_hashMap "get_1" #[(JV.str "total")])
    pure this

initialize JR.registerClass {
    name := "Portion",
    javaName := "org.allbinary.business.installer.Portion",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("current", JV.null), ("total", JV.null)],
    statics := #[],
    methods := #[
        ("getCurrent_0", #[], false, m_getCurrent_0), 
        ("getTotal_0", #[], false, m_getTotal_0), 
        ("jinit_1", #["HashMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Portion


