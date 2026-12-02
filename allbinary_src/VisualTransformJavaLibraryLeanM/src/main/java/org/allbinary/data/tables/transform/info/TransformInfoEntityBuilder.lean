-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoEntityBuilder

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "TransformInfoEntityFactory" "getInstance_3" #[(<- JR.callStatic "TransformInfoObjectConfigGeneratorFactory" "getInstance_0" #[]), (<- JR.callStatic "TransformInfoObjectConfigAndManipulatorFactory" "getInstance_0" #[]), (<- JR.callStatic "TransformInfoHttpStoreFactory" "getInstance_0" #[])])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformInfoEntityBuilder",
    javaName := "org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoEntityBuilder


