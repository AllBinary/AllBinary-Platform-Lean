-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.tools.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MyGraphicItemEvent

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getSource_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "EventObject" this "getSource_0" #[])


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "EventObject" this "toString_0" #[])


def m_getCommand_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_myEventSource : JV := (<- JR.call this "getSource_0" #[])
    return (<- JR.call l_myEventSource "getCommand_0" #[])


def m_getTreeNode_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_myEventSource : JV := (<- JR.call this "getSource_0" #[])
    return (<- JR.call l_myEventSource "getTreeNode_0" #[])


def m_getAngle_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_myEventSource : JV := (<- JR.call this "getSource_0" #[])
    return (JR.asD (<- JR.call l_myEventSource "getAngle_0" #[]))


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "EventObject" this #[l_source]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyGraphicItemEvent",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent",
    super := "EventObject",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getSource_0", #[], false, m_getSource_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("getCommand_0", #[], false, m_getCommand_0), 
        ("getTreeNode_0", #[], false, m_getTreeNode_0), 
        ("getAngle_0", #[], false, m_getAngle_0), 
        ("jinit_1", #["Any"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MyGraphicItemEvent


