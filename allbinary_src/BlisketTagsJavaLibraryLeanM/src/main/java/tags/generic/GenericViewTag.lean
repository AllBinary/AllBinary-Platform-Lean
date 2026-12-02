-- Generated Code Do Not Modify
-- package tags.generic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericViewTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_GenericViewTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setOutput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "output" l_value
    let _ := (<- JR.call (<- JR.callInherited this "GenericViewTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "InputOutputTypeData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "output")])
    pure JV.null


def m_setFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "file" l_value
    let _ := (<- JR.call (<- JR.callInherited this "GenericViewTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "InputOutputTypeData" "getInstance_0" #[]) "FILE"), (<- JR.getField this "file")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TransformTag" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_GenericViewTag") "putF_3" #[(<- JR.getField (<- JR.getInherited this "GenericViewTag" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "GenericViewTag" "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "GenericViewTag",
    javaName := "tags.generic.GenericViewTag",
    super := "TransformTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_GenericViewTag", JV.null), ("output", JV.null), ("file", JV.null)],
    statics := #[],
    methods := #[
        ("setOutput_1", #["String"], false, m_setOutput_1), 
        ("setFile_1", #["String"], false, m_setFile_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericViewTag


