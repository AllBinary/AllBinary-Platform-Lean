-- Generated Code Do Not Modify
-- package bundle.input.automation.module.generic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationGenericModuleBundleActivator

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationGenericModuleServiceFactory : JV := (<- JR.callStatic "InputAutomationGenericModuleServiceFactory" "getInstance_0" #[])
    let _ := (<- JR.callInherited this "InputAutomationGenericModuleBundleActivator" "setInputAutomationModuleInterface_1" #[(<- JR.call l_inputAutomationGenericModuleServiceFactory "getInputAutomationModuleInterfaceArray_0" #[])])
    let _ := (<- JR.callInherited this "InputAutomationGenericModuleBundleActivator" "setServiceFactory_1" #[l_inputAutomationGenericModuleServiceFactory])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "InputAutomationModuleBundleActivator" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationGenericModuleBundleActivator",
    javaName := "bundle.input.automation.module.generic.InputAutomationGenericModuleBundleActivator",
    super := "InputAutomationModuleBundleActivator",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationGenericModuleBundleActivator


