-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationConfigurationUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getChangeEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationModuleInterface : JV := (JR.arg jargs 0)
    let mut l_inputAutomationModuleConfiguration : JV := (<- JR.new "InputAutomationModuleConfiguration" #[l_inputAutomationModuleInterface])
    let mut l_inputAutomationConfigurationModuleChangeEvent : JV := (<- JR.new "InputAutomationConfigurationModuleChangeEvent" #[l_inputAutomationModuleConfiguration])
    return l_inputAutomationConfigurationModuleChangeEvent


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationConfigurationUtil",
    javaName := "org.allbinary.input.automation.configuration.InputAutomationConfigurationUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getChangeEvent_1", #["InputAutomationModuleFactoryInterface"], true, m_getChangeEvent_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationConfigurationUtil


