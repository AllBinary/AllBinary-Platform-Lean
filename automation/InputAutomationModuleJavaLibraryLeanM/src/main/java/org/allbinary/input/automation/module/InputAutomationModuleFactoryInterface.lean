-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationModuleFactoryInterface

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getConfigurationJPanel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getHelpSet_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationModuleFactoryInterface",
    javaName := "org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("getConfigurationJPanel_0", #[], false, m_getConfigurationJPanel_0), 
        ("getHelpSet_0", #[], false, m_getHelpSet_0), 
        ("getInstance_0", #[], false, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationModuleFactoryInterface


