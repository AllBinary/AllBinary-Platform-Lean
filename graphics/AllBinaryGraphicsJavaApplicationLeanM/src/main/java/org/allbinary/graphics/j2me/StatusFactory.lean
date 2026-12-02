-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StatusFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "SETSTATUS" (JV.str "setStatus")
    JR.setField this "STATUS_LABEL" (JV.str "Status: ")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "StatusFactory" "instance" (<- JR.new "StatusFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "StatusFactory" "instance")


def m_setStatusNoLog_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_status : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getStatic "MyFrame" "statusJLabel") "setText_1" #[l_status])
    pure JV.null


def m_setStatus_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_status : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "setStatusNoLog_1" #[l_status])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField this "STATUS_LABEL") l_status), this, (<- JR.getField this "SETSTATUS")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StatusFactory",
    javaName := "org.allbinary.graphics.j2me.StatusFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("SETSTATUS", JV.null), ("STATUS_LABEL", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("setStatusNoLog_1", #["String"], false, m_setStatusNoLog_1), 
        ("setStatus_1", #["String"], false, m_setStatus_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StatusFactory


