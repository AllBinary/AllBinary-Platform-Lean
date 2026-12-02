-- Generated Code Do Not Modify
-- package bundle.input.automation.module
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationModuleService

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInputAutomationModuleInterfaceArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inputAutomationModuleInterfaceArray")


def m_setInputAutomationModuleInterfaceArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationModuleInterfaceArray : JV := (JR.arg jargs 0)
    JR.setField this "inputAutomationModuleInterfaceArray" l_inputAutomationModuleInterfaceArray
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationModuleInterfaceArray : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setInputAutomationModuleInterfaceArray_1" #[l_inputAutomationModuleInterfaceArray])
    pure this

initialize JR.registerClass {
    name := "InputAutomationModuleService",
    javaName := "bundle.input.automation.module.InputAutomationModuleService",
    super := "Object",
    interfaces := #["InputAutomationModuleServiceInterface"],
    isInterface := false,
    fields := #[("inputAutomationModuleInterfaceArray", JV.null)],
    statics := #[],
    methods := #[
        ("getInputAutomationModuleInterfaceArray_0", #[], false, m_getInputAutomationModuleInterfaceArray_0), 
        ("setInputAutomationModuleInterfaceArray_1", #["InputAutomationModuleFactoryInterfaceArr"], false, m_setInputAutomationModuleInterfaceArray_1), 
        ("jinit_1", #["InputAutomationModuleFactoryInterfaceArr"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationModuleService


