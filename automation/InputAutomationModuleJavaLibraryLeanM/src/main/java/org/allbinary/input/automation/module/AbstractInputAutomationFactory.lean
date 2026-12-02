-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbstractInputAutomationFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_getConfigurationJPanel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "jPanel")


def m_getHelpSet_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "helpSet")


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_jPanel : JV := (JR.arg jargs 1)
    let mut l_helpSet : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "InputAutomationModuleFactoryInterface" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    JR.setField this "jPanel" l_jPanel
    JR.setField this "helpSet" l_helpSet
    pure this


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_jPanel : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "InputAutomationModuleFactoryInterface" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    JR.setField this "jPanel" l_jPanel
    let mut l_url : JV := (<- JR.call (<- JR.callInherited this "AbstractInputAutomationFactory" "getClass_0" #[]) "getResource_1" #[(JV.str "/help/Help.hs")])
    JR.setField this "helpSet" (<- JR.call (<- JR.callStatic "JavaHelpUtil" "getInstance_0" #[]) "getHelpSet_1" #[l_url])
    pure this

initialize JR.registerClass {
    name := "AbstractInputAutomationFactory",
    javaName := "org.allbinary.input.automation.module.AbstractInputAutomationFactory",
    super := "InputAutomationModuleFactoryInterface",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("jPanel", JV.null), ("helpSet", JV.null)],
    statics := #[],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("getConfigurationJPanel_0", #[], false, m_getConfigurationJPanel_0), 
        ("getHelpSet_0", #[], false, m_getHelpSet_0), 
        ("jinit_3", #["String", "JPanel", "HelpSet"], false, jinit_3), 
        ("jinit_2", #["String", "JPanel"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbstractInputAutomationFactory


