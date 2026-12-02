-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationConfigurationModuleChangeEvent

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInputAutomationModuleConfiguration_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inputAutomationModuleConfiguration")


def m_setInputAutomationModuleConfiguration_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationModuleConfiguration : JV := (JR.arg jargs 0)
    JR.setField this "inputAutomationModuleConfiguration" l_inputAutomationModuleConfiguration
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationModuleConfiguration : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setInputAutomationModuleConfiguration_1" #[l_inputAutomationModuleConfiguration])
    pure this

initialize JR.registerClass {
    name := "InputAutomationConfigurationModuleChangeEvent",
    javaName := "org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("inputAutomationModuleConfiguration", JV.null)],
    statics := #[],
    methods := #[
        ("getInputAutomationModuleConfiguration_0", #[], false, m_getInputAutomationModuleConfiguration_0), 
        ("setInputAutomationModuleConfiguration_1", #["InputAutomationModuleConfiguration"], false, m_setInputAutomationModuleConfiguration_1), 
        ("jinit_1", #["InputAutomationModuleConfiguration"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationConfigurationModuleChangeEvent


