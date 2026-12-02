-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EmailEvent

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getEmailInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "emailInfo")


def m_getAttempts_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "attempts"))


def m_setAttempts_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_attempts : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "attempts" (JR.asI l_attempts)
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "EmailEvent Log: \n")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Event Name: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "userEmailEventNameData") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call this "getEmailInfo_0" #[]) "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nNumber of Attempts: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call this "getAttempts_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_emailEventHandler : JV := (JR.arg jargs 0)
    let mut l_userEmailEventNameData : JV := (JR.arg jargs 1)
    let mut l_emailInfo : JV := (JR.arg jargs 2)
    let mut l_attempts : JV := (JR.asI (JR.arg jargs 3))
    let _ <- JR.superInit "EventObject" this #[l_emailEventHandler]
    let _ <- jfields this
    JR.setField this "userEmailEventNameData" l_userEmailEventNameData
    JR.setField this "emailInfo" l_emailInfo
    pure this

initialize JR.registerClass {
    name := "EmailEvent",
    javaName := "org.allbinary.logic.communication.smtp.event.EmailEvent",
    super := "EventObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("emailInfo", JV.null), ("userEmailEventNameData", JV.null), ("attempts", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getEmailInfo_0", #[], false, m_getEmailInfo_0), 
        ("getAttempts_0", #[], false, m_getAttempts_0), 
        ("setAttempts_1", #["int"], false, m_setAttempts_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_4", #["Any", "UserEmailEventNameData", "EmailInfo", "int"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_EmailEvent


