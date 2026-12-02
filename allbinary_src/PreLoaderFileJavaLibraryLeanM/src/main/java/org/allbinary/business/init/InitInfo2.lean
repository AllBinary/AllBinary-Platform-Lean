-- Generated Code Do Not Modify
-- package org.allbinary.business.init
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InitInfo2

def jfields (this : JV) : JM JV := do
    JR.setField this "directory" (<- JR.callStatic "Directory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "InitInfo2" "instance" (<- JR.new "InitInfo2" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "InitInfo2" "instance")


def m_isTestHtmlPathValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "directory") "create_1" #[l_value])


def m_isMainPathValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "directory") "create_1" #[l_value])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InitInfo2",
    javaName := "org.allbinary.business.init.InitInfo2",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("directory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("isTestHtmlPathValid_1", #["AbPath"], false, m_isTestHtmlPathValid_1), 
        ("isMainPathValid_1", #["AbPath"], false, m_isMainPathValid_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InitInfo2


