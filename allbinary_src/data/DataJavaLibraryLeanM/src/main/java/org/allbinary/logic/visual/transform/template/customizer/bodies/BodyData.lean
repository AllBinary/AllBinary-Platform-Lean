-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template.customizer.bodies
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BodyData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "BODY_NAME")
    JR.setField this "VIEWNAMEKEY" (JV.str "Body")
    JR.setField this "MIN" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BodyData" "instance" (<- JR.new "BodyData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "BodyData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BodyData",
    javaName := "org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("VIEWNAMEKEY", JV.null), ("MIN", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BodyData


