-- Generated Code Do Not Modify
-- package bundle.input.automation.robot
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationRobotService

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInputRobotInterfaceArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inputRobotInterfaceArray")


def m_setInputRobotInterfaceArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputRobotInterfaceArray : JV := (JR.arg jargs 0)
    JR.setField this "inputRobotInterfaceArray" l_inputRobotInterfaceArray
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputRobotInterfaceArray : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setInputRobotInterfaceArray_1" #[l_inputRobotInterfaceArray])
    pure this

initialize JR.registerClass {
    name := "InputAutomationRobotService",
    javaName := "bundle.input.automation.robot.InputAutomationRobotService",
    super := "Object",
    interfaces := #["InputAutomationRobotServiceInterface"],
    isInterface := false,
    fields := #[("inputRobotInterfaceArray", JV.null)],
    statics := #[],
    methods := #[
        ("getInputRobotInterfaceArray_0", #[], false, m_getInputRobotInterfaceArray_0), 
        ("setInputRobotInterfaceArray_1", #["InputRobotInterfaceArr"], false, m_setInputRobotInterfaceArray_1), 
        ("jinit_1", #["InputRobotInterfaceArr"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationRobotService


