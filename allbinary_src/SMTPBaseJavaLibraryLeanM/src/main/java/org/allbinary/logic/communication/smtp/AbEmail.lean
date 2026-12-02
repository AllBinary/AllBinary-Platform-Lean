-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbEmail

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getMimeMessage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "email") "getMimeMessage_0" #[])


def m_getDebugInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "email") "getDebugInfo_0" #[])


def m_log_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "email") "log_0" #[])


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "email") "toHashMap_0" #[])


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "email") "toXmlNode_1" #[l_document])


def m_getEmail_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "email")


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "email") "toXmlDoc_0" #[])


def jinit_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_server : JV := (JR.arg jargs 0)
    let mut l_from : JV := (JR.arg jargs 1)
    let mut l_to : JV := (JR.arg jargs 2)
    let mut l_subject : JV := (JR.arg jargs 3)
    let mut l_textBody : JV := (JR.arg jargs 4)
    let mut l_htmlAttachment : JV := (JR.arg jargs 5)
    let mut l_contentBase : JV := (JR.arg jargs 6)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGINGERROR")]) then
        JR.setField this "email" (<- JR.new "Email" #[l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase, (JV.bool true)])
        pure ()
    else
        JR.setField this "email" (<- JR.new "Email" #[l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase])
        pure ()
    pure this

initialize JR.registerClass {
    name := "AbEmail",
    javaName := "org.allbinary.logic.communication.smtp.AbEmail",
    super := "Object",
    interfaces := #["EmailInterface"],
    isInterface := false,
    fields := #[("email", JV.null)],
    statics := #[],
    methods := #[
        ("getMimeMessage_0", #[], false, m_getMimeMessage_0), 
        ("getDebugInfo_0", #[], false, m_getDebugInfo_0), 
        ("log_0", #[], false, m_log_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("getEmail_0", #[], false, m_getEmail_0), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("jinit_7", #["String", "String", "String", "String", "String", "String", "String"], false, jinit_7)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbEmail


