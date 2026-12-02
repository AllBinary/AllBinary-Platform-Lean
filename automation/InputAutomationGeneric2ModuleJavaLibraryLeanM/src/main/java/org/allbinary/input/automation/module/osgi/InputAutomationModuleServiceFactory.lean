-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.osgi
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationModuleServiceFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getService_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bundle : JV := (JR.arg jargs 0)
    let mut l_registration : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "getService")])
    return (<- JR.new "InputAutomationModuleService" #[(<- JR.call this "getInputAutomationModuleInterfaceArray_0" #[])])


def m_ungetService_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bundle : JV := (JR.arg jargs 0)
    let mut l_registration : JV := (JR.arg jargs 1)
    let mut l_service : JV := (JR.arg jargs 2)
    pure JV.null


def m_getInputAutomationModuleInterfaceArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inputAutomationModuleInterfaceArray")


def m_setInputAutomationModuleInterfaceArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationModuleInterfaceArray : JV := (JR.arg jargs 0)
    JR.setField this "inputAutomationModuleInterfaceArray" l_inputAutomationModuleInterfaceArray
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationModuleServiceFactory",
    javaName := "org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceFactory",
    super := "Object",
    interfaces := #["ServiceFactory"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("inputAutomationModuleInterfaceArray", JV.null)],
    statics := #[],
    methods := #[
        ("getService_2", #["Bundle", "ServiceRegistration"], false, m_getService_2), 
        ("ungetService_3", #["Bundle", "ServiceRegistration", "Any"], false, m_ungetService_3), 
        ("getInputAutomationModuleInterfaceArray_0", #[], false, m_getInputAutomationModuleInterfaceArray_0), 
        ("setInputAutomationModuleInterfaceArray_1", #["InputAutomationModuleFactoryInterfaceArr"], false, m_setInputAutomationModuleInterfaceArray_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationModuleServiceFactory


