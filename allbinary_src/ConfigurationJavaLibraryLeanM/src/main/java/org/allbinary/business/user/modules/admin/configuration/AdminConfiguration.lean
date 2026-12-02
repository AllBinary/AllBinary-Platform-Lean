-- Generated Code Do Not Modify
-- package org.allbinary.business.user.modules.admin.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdminConfiguration

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeHashMap : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "getFormData")])
    let _ := (<- JR.call this "setContextConfigurationInterface_1" #[(<- JR.new "ContextConfiguration" #[l_storeHashMap])])
    pure JV.null


def m_write_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_contextConfigurationDomDocumentMapping : JV := (<- JR.new "ContextConfigurationDomDocumentMapping" #[(<- JR.call this "getContextConfigurationInterface_0" #[])])
    let mut l_cryptFileWriter : JV := (<- JR.new "CryptFileWriter" #[(<- JR.getField (<- JR.callStatic "ContextConfigurationData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"), (<- JR.getField (<- JR.callStatic "ContextConfigurationData" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")])
    let _ := (<- JR.call l_cryptFileWriter "write_2" #[(<- JR.callStatic "ContextConfigurationPathUtil" "getAbPath_1" #[(<- JR.getStatic "AdminConfigurationData" "CONTEXTNAME")]), (<- JR.call l_contextConfigurationDomDocumentMapping "toXmlDoc_0" #[])])
    pure JV.null


def m_getContextConfigurationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "contextConfigurationInterface")


def m_setContextConfigurationInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_contextConfigurationInterface : JV := (JR.arg jargs 0)
    JR.setField this "contextConfigurationInterface" l_contextConfigurationInterface
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    JR.setField this "contextConfigurationInterface" (<- JR.call (<- JR.callStatic "ContextConfigurationInterfaceFactory" "getInstance_0" #[]) "getInstance_1" #[(<- JR.getStatic "AdminConfigurationData" "CONTEXTNAME")])
    pure this


def jinit_1_HttpServletRequest (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    let _ := (<- JR.call this "getFormData_1" #[(<- JR.call (<- JR.new "RequestParams" #[l_request]) "toHashMap_0" #[])])
    pure this


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeHashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    let _ := (<- JR.call this "getFormData_1" #[l_storeHashMap])
    pure this

initialize JR.registerClass {
    name := "AdminConfiguration",
    javaName := "org.allbinary.business.user.modules.admin.configuration.AdminConfiguration",
    super := "Object",
    interfaces := #["AdminConfigurationInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("contextConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_1", #["HashMap"], false, m_getFormData_1), 
        ("write_0", #[], false, m_write_0), 
        ("getContextConfigurationInterface_0", #[], false, m_getContextConfigurationInterface_0), 
        ("setContextConfigurationInterface_1", #["ContextConfigurationInterface"], false, m_setContextConfigurationInterface_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["HttpServletRequest"], false, jinit_1_HttpServletRequest), 
        ("jinit_1", #["HashMap"], false, jinit_1_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdminConfiguration


