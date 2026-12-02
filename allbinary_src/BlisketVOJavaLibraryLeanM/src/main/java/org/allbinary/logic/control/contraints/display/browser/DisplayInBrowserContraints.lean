-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.contraints.display.browser
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DisplayInBrowserContraints

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isMountable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "mountable")


def m_setMountable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mountable : JV := (JR.arg jargs 0)
    JR.setField this "mountable" l_mountable
    pure JV.null


def m_isFrameable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "frameable")


def m_setFrameable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frameable : JV := (JR.arg jargs 0)
    JR.setField this "frameable" l_frameable
    pure JV.null


def m_isQuickFrameable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "quickFrameable")


def m_setQuickFrameable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_quickFrameable : JV := (JR.arg jargs 0)
    JR.setField this "quickFrameable" l_quickFrameable
    pure JV.null


def m_getMountedLink_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "mountedLink")


def m_setMountedLink_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mountedLink : JV := (JR.arg jargs 0)
    JR.setField this "mountedLink" l_mountedLink
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DisplayInBrowserContraints",
    javaName := "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraints",
    super := "Object",
    interfaces := #["DisplayInBrowserContraintsInterface"],
    isInterface := false,
    fields := #[("frameable", (JV.bool false)), ("mountable", (JV.bool false)), ("quickFrameable", (JV.bool false)), ("mountedLink", JV.null)],
    statics := #[],
    methods := #[
        ("isMountable_0", #[], false, m_isMountable_0), 
        ("setMountable_1", #["boolean"], false, m_setMountable_1), 
        ("isFrameable_0", #[], false, m_isFrameable_0), 
        ("setFrameable_1", #["boolean"], false, m_setFrameable_1), 
        ("isQuickFrameable_0", #[], false, m_isQuickFrameable_0), 
        ("setQuickFrameable_1", #["boolean"], false, m_setQuickFrameable_1), 
        ("getMountedLink_0", #[], false, m_getMountedLink_0), 
        ("setMountedLink_1", #["String"], false, m_setMountedLink_1), 
        ("jinit_1", #["Node"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DisplayInBrowserContraints


