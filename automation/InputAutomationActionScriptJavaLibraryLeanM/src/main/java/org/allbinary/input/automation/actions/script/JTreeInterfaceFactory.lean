-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_JTreeInterfaceFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "JTreeInterfaceFactory" "instance" (<- JR.new "JTreeInterfaceFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "JTreeInterfaceFactory" "instance")


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jTreeInterface : JV := (JR.arg jargs 0)
    JR.setField this "jTreeInterface" l_jTreeInterface
    pure JV.null


def m_getJTreeInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "jTreeInterface")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "JTreeInterfaceFactory",
    javaName := "org.allbinary.input.automation.actions.script.JTreeInterfaceFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("jTreeInterface", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("set_1", #["JTreeInterface"], false, m_set_1), 
        ("getJTreeInterface_0", #[], false, m_getJTreeInterface_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_JTreeInterfaceFactory


