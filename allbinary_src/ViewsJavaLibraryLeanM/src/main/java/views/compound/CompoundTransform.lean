-- Generated Code Do Not Modify
-- package views.compound
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CompoundTransform

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_CompoundTransform" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AbTransformer" this #[l_transformInfoInterface]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "CompoundTransform" "setURIResolver_1" #[(<- JR.new "StoreUriResolver" #[(<- JR.callInherited this "CompoundTransform" "getTransformInfoInterface_0" #[]), (<- JR.callInherited this "CompoundTransform" "getURIResolver_0" #[])])])
    let mut l_objectConfig : JV := (<- JR.new "CompoundContextTransformInfoObjectConfig" #[(<- JR.getField this "abeClientInformation"), (<- JR.callInherited this "CompoundTransform" "getTransformInfoInterface_0" #[]), (<- JR.call (<- JR.call (<- JR.callInherited this "CompoundTransform" "getTransformInfoInterface_0" #[]) "getObjectConfigInterface_0" #[]) "toXmlDoc_0" #[])])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_CompoundTransform") "putF_3" #[(<- JR.concat (JV.str "\nObjectConfig: \n") (<- JR.call l_objectConfig "toString_0" #[])), this, (<- JR.getField (<- JR.getInherited this "CompoundTransform" "commonStrings") "CONSTRUCTOR")])
        pure ()
    let mut l_templateInputStream : JV := (<- JR.call l_objectConfig "createInputStream_0" #[])
    let _ := (<- JR.callInherited this "CompoundTransform" "setInputStream_1" #[l_templateInputStream])
    pure this

initialize JR.registerClass {
    name := "CompoundTransform",
    javaName := "views.compound.CompoundTransform",
    super := "AbTransformer",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_CompoundTransform", JV.null), ("abeClientInformation", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CompoundTransform


