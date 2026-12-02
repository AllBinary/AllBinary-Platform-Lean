-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.tools.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MyGraphicItemEventSource

def jfields (this : JV) : JM JV := do
    JR.setField this "angle" (JR.asD (JV.double 0.0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getCommand_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "command")


def m_getTreeNode_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "treeNode")


def m_getAngle_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "angle"))


def m_setAngle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asD (JR.arg jargs 0))
    JR.setField this "angle" (JR.asD l_angle)
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_command : JV := (JR.arg jargs 0)
    let mut l_treeNode : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "command" l_command
    JR.setField this "treeNode" l_treeNode
    pure this


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_command : JV := (JR.arg jargs 0)
    let mut l_angle : JV := (JR.asD (JR.arg jargs 1))
    let mut l_treeNode : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "command" l_command
    JR.setField this "treeNode" l_treeNode
    let _ := (<- JR.call this "setAngle_1" #[l_angle])
    pure this

initialize JR.registerClass {
    name := "MyGraphicItemEventSource",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventSource",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("command", JV.null), ("treeNode", JV.null), ("angle", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("getCommand_0", #[], false, m_getCommand_0), 
        ("getTreeNode_0", #[], false, m_getTreeNode_0), 
        ("getAngle_0", #[], false, m_getAngle_0), 
        ("setAngle_1", #["double"], false, m_setAngle_1), 
        ("jinit_2", #["String", "MutableTreeNode"], false, jinit_2), 
        ("jinit_3", #["String", "double", "MutableTreeNode"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MyGraphicItemEventSource


