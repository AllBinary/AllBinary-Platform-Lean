-- Generated Code Do Not Modify
-- package org.allbinary.business.context.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ContextConfigurationInterfaceFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ContextConfigurationInterfaceFactory" "instance" (<- JR.new "ContextConfigurationInterfaceFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ContextConfigurationInterfaceFactory" "instance")


def m_getInstance_1_Document (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_contextConfigurationData : JV := (<- JR.callStatic "ContextConfigurationData" "getInstance_0" #[])
    let mut l_contextConfigurationNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField l_contextConfigurationData "NAME"), (<- JR.call l_document "getChildNodes_0" #[])])
    return (<- JR.call (<- JR.new "ContextConfigurationView" #[l_contextConfigurationNode]) "getContextConfigurationInterface_0" #[])


def m_getInstance_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_contextName : JV := (JR.arg jargs 0)
    let mut l_abPath : JV := (<- JR.callStatic "ContextConfigurationPathUtil" "getAbPath_1" #[l_contextName])
    let mut l_contextConfigurationData : JV := (<- JR.callStatic "ContextConfigurationData" "getInstance_0" #[])
    let mut l_documentString : JV := (<- JR.call (<- JR.new "CryptFileReader" #[(<- JR.getField l_contextConfigurationData "UNCRYPTED_EXTENSION"), (<- JR.getField l_contextConfigurationData "ENCRYPTED_EXTENSION")]) "get_1" #[l_abPath])
    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[l_documentString])
    return (<- JR.call this "getInstance_1" #[l_document])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ContextConfigurationInterfaceFactory",
    javaName := "org.allbinary.business.context.configuration.ContextConfigurationInterfaceFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_1", #["Document"], false, m_getInstance_1_Document), 
        ("getInstance_1", #["String"], false, m_getInstance_1_String), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ContextConfigurationInterfaceFactory


