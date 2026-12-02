-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoHttpComposite

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "transformInfoInterface")


def m_getWeblisketSession_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "WeblisketSession" #[(<- JR.call this "getPropertiesHashMap_0" #[]), (<- JR.call this "getPageContext_0" #[])])


def m_getPageContext_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "transformInfoInterface") "getPageContext_0" #[])


def m_getPropertiesHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "transformInfoInterface") "getPropertiesHashMap_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    pure this

initialize JR.registerClass {
    name := "TransformInfoHttpComposite",
    javaName := "org.allbinary.logic.visual.transform.info.TransformInfoHttpComposite",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("transformInfoInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("getWeblisketSession_0", #[], false, m_getWeblisketSession_0), 
        ("getPageContext_0", #[], false, m_getPageContext_0), 
        ("getPropertiesHashMap_0", #[], false, m_getPropertiesHashMap_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoHttpComposite


