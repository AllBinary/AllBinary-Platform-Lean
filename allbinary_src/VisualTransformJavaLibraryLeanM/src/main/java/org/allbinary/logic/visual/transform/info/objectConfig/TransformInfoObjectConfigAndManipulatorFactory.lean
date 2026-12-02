-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info.objectConfig
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoObjectConfigAndManipulatorFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TransformInfoObjectConfigAndManipulatorFactory" "instance" (<- JR.new "TransformInfoObjectConfigAndManipulatorFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TransformInfoObjectConfigAndManipulatorFactory" "instance")


def m_getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let mut l_objectConfigFileAbPath : JV := (JR.arg jargs 2)
    try
        let mut l_data : JV := (<- JR.call (<- JR.new "CryptFileReader" #[(<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"), (<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")]) "get_1" #[l_objectConfigFileAbPath])
        return (<- JR.call this "getInstance_3" #[l_abeClientInformation, l_transformInfoInterface, (<- JR.callStatic "DomDocumentHelper" "create_1" #[l_data])])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Could Not Load Object Config"), (<- JR.callStatic "TransformInfoObjectConfigAndManipulatorFactory" "getInstance_0" #[]), (<- JR.getField (<- JR.getInherited this "TransformInfoObjectConfigAndManipulatorFactory" "commonStrings") "GET_INSTANCE"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    try
        let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
        if JR.truth (<- JR.cand (<- JR.ne l_transformInfoInterface JV.null) (do pure (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[(<- JR.call l_transformInfoInterface "getStoreName_0" #[])])))) then
            return (<- JR.new "GenericStoreTransformInfoObjectConfig" #[l_abeClientInformation, l_transformInfoInterface])
        else
            return (<- JR.new "TransformInfoObjectConfig" #[l_transformInfoInterface])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed To Get Instance: ")
            if JR.truth (<- JR.ne l_transformInfoInterface JV.null) then
                l_error := (<- JR.concat l_error (<- JR.call l_transformInfoInterface "getName_0" #[]))
                pure ()
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "TransformInfoObjectConfigAndManipulatorFactory" "commonStrings") "EXCEPTION"), (<- JR.callStatic "TransformInfoObjectConfigAndManipulatorFactory" "getInstance_0" #[]), (<- JR.getField (<- JR.getInherited this "TransformInfoObjectConfigAndManipulatorFactory" "commonStrings") "GET_INSTANCE"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def m_getInstance_3_AbeClientInformationInterface_TransformInfoInterface_Document (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let mut l_document : JV := (JR.arg jargs 2)
    try
        let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
        if JR.truth (<- JR.cand (<- JR.ne l_transformInfoInterface JV.null) (do pure (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[(<- JR.call l_transformInfoInterface "getStoreName_0" #[])])))) then
            return (<- JR.new "GenericStoreTransformInfoObjectConfig" #[l_abeClientInformation, l_transformInfoInterface, l_document])
        else
            return (<- JR.new "TransformInfoObjectConfig" #[l_transformInfoInterface, l_document])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed To Get Instance: ")
            if JR.truth (<- JR.ne l_transformInfoInterface JV.null) then
                l_error := (<- JR.concat l_error (<- JR.call l_transformInfoInterface "getName_0" #[]))
                pure ()
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "TransformInfoObjectConfigAndManipulatorFactory" "commonStrings") "EXCEPTION"), (<- JR.callStatic "TransformInfoObjectConfigAndManipulatorFactory" "getInstance_0" #[]), (JV.str "getInstance(document)"), l_e])
                pure ()
            throw l_e
        else
            throw jex2
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TransformInfoObjectConfigAndManipulatorFactoryBase" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformInfoObjectConfigAndManipulatorFactory",
    javaName := "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory",
    super := "TransformInfoObjectConfigAndManipulatorFactoryBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_3", #["AbeClientInformationInterface", "TransformInfoInterface", "AbPath"], false, m_getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath), 
        ("getInstance_2", #["AbeClientInformationInterface", "TransformInfoInterface"], false, m_getInstance_2), 
        ("getInstance_3", #["AbeClientInformationInterface", "TransformInfoInterface", "Document"], false, m_getInstance_3_AbeClientInformationInterface_TransformInfoInterface_Document), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoObjectConfigAndManipulatorFactory


