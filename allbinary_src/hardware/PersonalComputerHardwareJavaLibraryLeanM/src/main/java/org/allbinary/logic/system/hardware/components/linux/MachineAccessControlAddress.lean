-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.hardware.components.linux
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MachineAccessControlAddress

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_compareTo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_componentInterface : JV := (JR.arg jargs 0)
    return (JV.bool true)


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MachineAccessControlAddress",
    javaName := "org.allbinary.logic.system.hardware.components.linux.MachineAccessControlAddress",
    super := "Object",
    interfaces := #["HardwareComponentInterface", "MachineAccessControlAddressInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("compareTo_1", #["HardwareComponentInterface"], false, m_compareTo_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MachineAccessControlAddress


