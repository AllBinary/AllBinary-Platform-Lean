-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoCustomUriTransformer

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "BasicTransformer" this #[l_abeClientInformation, l_transformInfoInterface]
    let _ <- jfields this
    let mut l_transformInfoObjectConfigInterface : JV := (<- JR.call (<- JR.callStatic "TransformInfoObjectConfigAndManipulatorFactory" "getInstance_0" #[]) "getInstance_2" #[l_abeClientInformation, l_transformInfoInterface])
    let _ := (<- JR.callInherited this "TransformInfoCustomUriTransformer" "setURIResolver_1" #[(<- JR.new "CustomUriResolver" #[(<- JR.call l_transformInfoObjectConfigInterface "getImportUriPath_0" #[]), (<- JR.callInherited this "TransformInfoCustomUriTransformer" "getURIResolver_0" #[])])])
    pure this

initialize JR.registerClass {
    name := "TransformInfoCustomUriTransformer",
    javaName := "org.allbinary.logic.visual.transform.TransformInfoCustomUriTransformer",
    super := "BasicTransformer",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_2", #["AbeClientInformationInterface", "TransformInfoInterface"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoCustomUriTransformer


