-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.game.test
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TestModuleFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TestModuleFactory" "NAME" (<- JR.concat (JV.str "Test New Game") (<- JR.getStatic "InputAutomationModuleData" "MODULE_NAME_END"))
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TestModuleFactory" "NAME")


def m_getConfigurationJPanel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "blankModuleConfigurationJPanel")


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbstractInputAutomationFactory" this #[(<- JR.getStatic "TestModuleFactory" "NAME"), (<- JR.new "BlankModuleConfigurationJPanel" #[])]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TestModuleFactory",
    javaName := "org.allbinary.input.automation.module.game.test.TestModuleFactory",
    super := "AbstractInputAutomationFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("blankModuleConfigurationJPanel", JV.null)],
    statics := #[("NAME", JV.null)],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("getConfigurationJPanel_0", #[], false, m_getConfigurationJPanel_0), 
        ("getInstance_0", #[], false, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TestModuleFactory


