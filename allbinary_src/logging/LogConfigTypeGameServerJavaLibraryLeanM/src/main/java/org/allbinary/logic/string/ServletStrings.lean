-- Generated Code Do Not Modify
-- package org.allbinary.logic.string
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ServletStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "DOPOST" (JV.str "doPost")
    JR.setField this "DOGET" (JV.str "doGet")
    JR.setField this "REQUEST_EXCEPTION" (JV.str "Request Failed")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ServletStrings" "instance" (<- JR.new "ServletStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ServletStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ServletStrings",
    javaName := "org.allbinary.logic.string.ServletStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("DOPOST", JV.null), ("DOGET", JV.null), ("REQUEST_EXCEPTION", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ServletStrings


