-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.hardware.components.linux
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HardDriveController

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_compareTo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_componentInterface : JV := (JR.arg jargs 0)
    return (JV.bool true)


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "data")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "data" l_data
    pure this

initialize JR.registerClass {
    name := "HardDriveController",
    javaName := "org.allbinary.logic.system.hardware.components.linux.HardDriveController",
    super := "Object",
    interfaces := #["HardwareComponentInterface", "HardDriveControllerInterface"],
    isInterface := false,
    fields := #[("data", JV.null)],
    statics := #[],
    methods := #[
        ("compareTo_1", #["HardwareComponentInterface"], false, m_compareTo_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HardDriveController


