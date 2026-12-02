-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.robot.osgi
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationRobotUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getChangeEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputRobotInterface : JV := (JR.arg jargs 0)
    let mut l_inputAutomationRobotInterfaceWrapper : JV := (<- JR.new "InputAutomationRobotInterfaceWrapper" #[l_inputRobotInterface])
    let mut l_inputAutomationRobotChangeEvent : JV := (<- JR.new "InputAutomationRobotChangeEvent" #[l_inputAutomationRobotInterfaceWrapper])
    return l_inputAutomationRobotChangeEvent


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationRobotUtil",
    javaName := "org.allbinary.input.automation.robot.osgi.InputAutomationRobotUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getChangeEvent_1", #["InputRobotInterface"], true, m_getChangeEvent_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationRobotUtil


