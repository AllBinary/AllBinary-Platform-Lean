-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info.viewObject
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoObjectData

def jfields (this : JV) : JM JV := do
    JR.setField this "UNCRYPTED_EXTENSION" (JV.str "class")
    JR.setField this "ENCRYPTED_EXTENSION" (JV.str "abw")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TransformInfoObjectData" "instance" (<- JR.new "TransformInfoObjectData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TransformInfoObjectData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformInfoObjectData",
    javaName := "org.allbinary.logic.visual.transform.info.viewObject.TransformInfoObjectData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("UNCRYPTED_EXTENSION", JV.null), ("ENCRYPTED_EXTENSION", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoObjectData


