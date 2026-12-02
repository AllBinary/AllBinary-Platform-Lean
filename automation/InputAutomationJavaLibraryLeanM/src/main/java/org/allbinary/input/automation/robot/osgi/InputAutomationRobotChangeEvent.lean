-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.robot.osgi
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationRobotChangeEvent

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInputAutomationRobotInterfaceWrapper_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inputAutomationRobotInterfaceWrapper")


def m_setInputAutomationRobotInterfaceWrapper_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationRobotInterfaceWrapper : JV := (JR.arg jargs 0)
    JR.setField this "inputAutomationRobotInterfaceWrapper" l_inputAutomationRobotInterfaceWrapper
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationRobotInterfaceWrapper : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setInputAutomationRobotInterfaceWrapper_1" #[l_inputAutomationRobotInterfaceWrapper])
    pure this

initialize JR.registerClass {
    name := "InputAutomationRobotChangeEvent",
    javaName := "org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("inputAutomationRobotInterfaceWrapper", JV.null)],
    statics := #[],
    methods := #[
        ("getInputAutomationRobotInterfaceWrapper_0", #[], false, m_getInputAutomationRobotInterfaceWrapper_0), 
        ("setInputAutomationRobotInterfaceWrapper_1", #["InputAutomationRobotInterfaceWrapper"], false, m_setInputAutomationRobotInterfaceWrapper_1), 
        ("jinit_1", #["InputAutomationRobotInterfaceWrapper"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationRobotChangeEvent


