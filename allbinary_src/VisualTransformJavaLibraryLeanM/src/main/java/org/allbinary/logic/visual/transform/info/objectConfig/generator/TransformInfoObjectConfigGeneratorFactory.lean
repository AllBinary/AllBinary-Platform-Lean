-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info.objectConfig.generator
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoObjectConfigGeneratorFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TransformInfoObjectConfigGeneratorFactory" "instance" (<- JR.new "TransformInfoObjectConfigGeneratorFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TransformInfoObjectConfigGeneratorFactory" "instance")


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_type : JV := (<- JR.call (<- JR.call l_transformInfoInterface "getObjectConfigInterface_0" #[]) "getOutputTypeName_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Generating Instance for type: ") l_type), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
        pure ()
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq l_type JV.null) (do pure (<- JR.eq (<- JR.call l_type "compareTo_1" #[(<- JR.getField (<- JR.callStatic "InputOutputTypeData" "getInstance_0" #[]) "RESPONSE")]) (JV.int 0)))) (do pure (<- JR.call l_transformInfoInterface "isChild_0" #[]))) then
        return (<- JR.new "BasicGenerator" #[])
    else
        if JR.truth (<- JR.eq (<- JR.call l_type "compareTo_1" #[(<- JR.getField (<- JR.callStatic "InputOutputTypeData" "getInstance_0" #[]) "FILE")]) (JV.int 0)) then
            return (<- JR.new "StoreFileGenerator" #[l_transformInfoInterface])
        else
            throw (<- JR.new "Exception" #[(JV.str "No Such TransformInfoObjectConfigGenerator Type")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformInfoObjectConfigGeneratorFactory",
    javaName := "org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactory",
    super := "Object",
    interfaces := #["TransformInfoObjectConfigGeneratorFactoryInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_1", #["TransformInfoInterface"], false, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoObjectConfigGeneratorFactory


