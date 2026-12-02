-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info.objectConfig
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoObjectConfigNoManipulationFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TransformInfoObjectConfigNoManipulationFactory" "instance" (<- JR.new "TransformInfoObjectConfigNoManipulationFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TransformInfoObjectConfigNoManipulationFactory" "instance")


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_objectConfigFileAbPath : JV := (JR.arg jargs 1)
    try
        let mut l_transformInfoObjectConfigData : JV := (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[])
        let mut l_data : JV := (<- JR.call (<- JR.new "CryptFileReader" #[(<- JR.getField l_transformInfoObjectConfigData "UNCRYPTED_EXTENSION"), (<- JR.getField (<- JR.call l_transformInfoObjectConfigData "getInstance_0" #[]) "ENCRYPTED_EXTENSION")]) "get_1" #[l_objectConfigFileAbPath])
        return (<- JR.new "TransformInfoObjectConfig" #[l_transformInfoInterface, (<- JR.callStatic "DomDocumentHelper" "create_1" #[l_data])])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Could Not Load Object Config"), this, (<- JR.getField l_commonStrings "GET_INSTANCE"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformInfoObjectConfigNoManipulationFactory",
    javaName := "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigNoManipulationFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_2", #["TransformInfoInterface", "AbPath"], false, m_getInstance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoObjectConfigNoManipulationFactory


