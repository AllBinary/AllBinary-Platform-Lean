-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericModuleFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GenericModuleFactory" "NAME" (<- JR.concat (JV.str "Generic") (<- JR.getStatic "InputAutomationModuleData" "MODULE_NAME_END"))
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfile : JV := (<- JR.call ((<- JR.callInherited this "GenericModuleFactory" "getConfigurationJPanel_0" #[])) "getSelectedGenericProfile_0" #[])
    let mut l_inputAutomationActionInterface : JV := (<- JR.new "GenericInputAutomationAction" #[])
    return (<- JR.new "GenericInputAutomationWorker" #[l_inputAutomationActionInterface, l_genericProfile, (<- JR.new "NoMotionRectangleConstraints" #[]), (<- JR.new "NoImageComparatorConstraints" #[])])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbstractInputAutomationFactory" this #[(<- JR.getStatic "GenericModuleFactory" "NAME"), (<- JR.new "GenericModuleConfigurationJPanel" #[])]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericModuleFactory",
    javaName := "org.allbinary.input.automation.module.generic.GenericModuleFactory",
    super := "AbstractInputAutomationFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NAME", JV.null)],
    methods := #[
        ("getInstance_0", #[], false, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericModuleFactory


