-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_XslData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "XSL_NAME")
    JR.setField this "ROOT_IMPORT_URI" (JV.str "ROOT_IMPORT_URI")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "XslData" "instance" (<- JR.new "XslData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "XslData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "XslData",
    javaName := "org.allbinary.logic.visual.transform.template.XslData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("ROOT_IMPORT_URI", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_XslData


