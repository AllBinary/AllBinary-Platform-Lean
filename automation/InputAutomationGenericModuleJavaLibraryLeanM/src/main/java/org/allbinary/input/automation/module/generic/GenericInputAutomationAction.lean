-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericInputAutomationAction

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_test_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_getInputRobotInterfaceArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericInputAutomationAction",
    javaName := "org.allbinary.input.automation.module.generic.GenericInputAutomationAction",
    super := "Object",
    interfaces := #["InputAutomationActionInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("test_0", #[], false, m_test_0), 
        ("getInputRobotInterfaceArray_0", #[], false, m_getInputRobotInterfaceArray_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericInputAutomationAction


