-- Generated Code Do Not Modify
-- package org.allbinary.business.user.modules.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserConfigurationInterfaceFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1_Document (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_configurationNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "UserConfigurationData" "NAME"), (<- JR.call l_document "getChildNodes_0" #[])])
    return (<- JR.call (<- JR.new "UserConfigurationView" #[l_configurationNode]) "getUserConfigurationInterface_0" #[])


def m_getInstance_1_UserRole (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userRole : JV := (JR.arg jargs 0)
    let mut l_abPath : JV := (<- JR.new "AbPath" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[]) (<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "USERCONFIGURATIONPATH")), (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.getStatic "UserConfigurationInterfaceFactory" "configurationName") (<- JR.call l_userRole "toString_0" #[])) (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")) (<- JR.getStatic "UserConfigurationData" "UNCRYPTED_EXTENSION"))])
    let mut l_documentString : JV := (<- JR.call (<- JR.new "CryptFileReader" #[(<- JR.getStatic "UserConfigurationData" "UNCRYPTED_EXTENSION"), (<- JR.getStatic "UserConfigurationData" "ENCRYPTED_EXTENSION")]) "get_1" #[l_abPath])
    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[l_documentString])
    return (<- JR.callStatic "UserConfigurationInterfaceFactory" "getInstance_1" #[l_document])


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "UserConfiguration" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UserConfigurationInterfaceFactory",
    javaName := "org.allbinary.business.user.modules.configuration.UserConfigurationInterfaceFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("configurationName", (JV.str "DefaultUserConfiguration"))],
    methods := #[
        ("getInstance_1", #["Document"], true, m_getInstance_1_Document), 
        ("getInstance_1", #["UserRole"], true, m_getInstance_1_UserRole), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserConfigurationInterfaceFactory


