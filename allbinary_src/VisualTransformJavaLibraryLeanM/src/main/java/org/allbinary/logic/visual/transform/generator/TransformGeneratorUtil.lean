-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.generator
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformGeneratorUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TransformGeneratorUtil" "instance" (<- JR.new "TransformGeneratorUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TransformGeneratorUtil" "instance")


def m_generate_3_AbeClientInformationInterface_TransformInfoInterface_TransformInfoInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let mut l_ownerTransformInfoInterface : JV := (JR.arg jargs 2)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Generating View: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (JV.str "generate()")])
            pure ()
        let mut l_componentInterface : JV := (<- JR.call (<- JR.callStatic "TransformFactory" "getInstance_0" #[]) "getInstance_3" #[l_abeClientInformation, (<- JR.call l_transformInfoInterface "getName_0" #[]), l_ownerTransformInfoInterface])
        let mut l_result : JV := (<- JR.call l_componentInterface "view_0" #[])
        let mut l_httpTransformInfoInterface : JV := (<- JR.call l_componentInterface "getTransformInfoInterface_0" #[])
        let mut l_inputOutputTypeData : JV := (<- JR.callStatic "InputOutputTypeData" "getInstance_0" #[])
        if JR.truth (<- JR.ge (<- JR.call l_result "indexOf_1" #[(JV.str "<HTML>")]) (JV.int 0)) then
            let _ := (<- JR.call (<- JR.call l_httpTransformInfoInterface "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField l_inputOutputTypeData "NAME"), (<- JR.getField l_inputOutputTypeData "DEFAULT")])
            pure ()
        else
            let _ := (<- JR.call (<- JR.call l_httpTransformInfoInterface "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField l_inputOutputTypeData "NAME"), (<- JR.getField l_inputOutputTypeData "DEFAULT_FRAGMENT")])
            pure ()
        let _ := (<- JR.call (<- JR.new "StoreFileGenerator" #[(<- JR.call l_componentInterface "getTransformInfoInterface_0" #[])]) "process_1" #[l_result])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to generate a view"), this, (JV.str "generate()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_generate_3_AbeClientInformationInterface_TransformInfoDomNode_TransformInfoInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoDomNode : JV := (JR.arg jargs 1)
    let mut l_ownerTransformInfoInterface : JV := (JR.arg jargs 2)
    let _ := (<- JR.call this "generate_3" #[l_abeClientInformation, (<- JR.call l_transformInfoDomNode "getTransformInfoInterface_0" #[]), l_ownerTransformInfoInterface])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformGeneratorUtil",
    javaName := "org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("generate_3", #["AbeClientInformationInterface", "TransformInfoInterface", "TransformInfoInterface"], false, m_generate_3_AbeClientInformationInterface_TransformInfoInterface_TransformInfoInterface), 
        ("generate_3", #["AbeClientInformationInterface", "TransformInfoDomNode", "TransformInfoInterface"], false, m_generate_3_AbeClientInformationInterface_TransformInfoDomNode_TransformInfoInterface), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformGeneratorUtil


