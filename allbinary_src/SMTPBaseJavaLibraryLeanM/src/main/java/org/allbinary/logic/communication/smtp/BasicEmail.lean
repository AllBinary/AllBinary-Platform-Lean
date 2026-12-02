-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicEmail

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getEmail_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "email") "getEmail_0" #[])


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


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "email") "toXmlDoc_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_emailInfo : JV := (JR.arg jargs 0)
    let mut l_to : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_basicEmailInfo : JV := (<- JR.call l_emailInfo "getBasicEmailInfo_0" #[])
    JR.setField this "email" (<- JR.new "AbEmail" #[(<- JR.call (<- JR.call l_basicEmailInfo "getEmailServerConfigurationInterface_0" #[]) "getSmtpServer_0" #[]), (<- JR.call (<- JR.call l_basicEmailInfo "getEmailServerConfigurationInterface_0" #[]) "getAccountName_0" #[]), l_to, (<- JR.call l_basicEmailInfo "getSubject_0" #[]), (<- JR.call l_basicEmailInfo "getTextBody_0" #[]), (<- JR.call l_emailInfo "getHtmlAttachment_0" #[]), (<- JR.call l_emailInfo "getContentBase_0" #[])])
    pure this

initialize JR.registerClass {
    name := "BasicEmail",
    javaName := "org.allbinary.logic.communication.smtp.BasicEmail",
    super := "Object",
    interfaces := #["EmailInterface"],
    isInterface := false,
    fields := #[("email", JV.null)],
    statics := #[],
    methods := #[
        ("getEmail_0", #[], false, m_getEmail_0), 
        ("getMimeMessage_0", #[], false, m_getMimeMessage_0), 
        ("getDebugInfo_0", #[], false, m_getDebugInfo_0), 
        ("log_0", #[], false, m_log_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("jinit_2", #["EmailInfo", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicEmail


