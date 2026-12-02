-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.robot.osgi
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationRobotInterfaceWrapper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInputRobotInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inputRobotInterface")


def m_setInputRobotInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputRobotInterface : JV := (JR.arg jargs 0)
    JR.setField this "inputRobotInterface" l_inputRobotInterface
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputRobotInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setInputRobotInterface_1" #[l_inputRobotInterface])
    pure this

initialize JR.registerClass {
    name := "InputAutomationRobotInterfaceWrapper",
    javaName := "org.allbinary.input.automation.robot.osgi.InputAutomationRobotInterfaceWrapper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("inputRobotInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getInputRobotInterface_0", #[], false, m_getInputRobotInterface_0), 
        ("setInputRobotInterface_1", #["InputRobotInterface"], false, m_setInputRobotInterface_1), 
        ("jinit_1", #["InputRobotInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationRobotInterfaceWrapper


