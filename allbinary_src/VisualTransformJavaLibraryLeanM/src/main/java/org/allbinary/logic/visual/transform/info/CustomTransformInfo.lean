-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CustomTransformInfo

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_outputTypeName : JV := (JR.arg jargs 0)
    let mut l_inputOutputTypeName : JV := (JR.arg jargs 1)
    let mut l_inputOutputTypeFile : JV := (JR.arg jargs 2)
    let mut l_name : JV := (JR.arg jargs 3)
    let mut l_objectFileName : JV := (JR.arg jargs 4)
    let mut l_objectConfigFileName : JV := (JR.arg jargs 5)
    let mut l_templateFileName : JV := (JR.arg jargs 6)
    let mut l_dataFileName : JV := (JR.arg jargs 7)
    let _ <- JR.superInit "TransformInfo" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CustomTransformInfo",
    javaName := "org.allbinary.logic.visual.transform.info.CustomTransformInfo",
    super := "TransformInfo",
    interfaces := #["TransformInfoInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_8", #["String", "String", "String", "String", "String", "String", "String", "String"], false, jinit_8)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CustomTransformInfo


