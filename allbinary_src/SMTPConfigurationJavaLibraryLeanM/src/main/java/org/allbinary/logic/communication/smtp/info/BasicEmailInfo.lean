-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicEmailInfo

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getSubject_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "subject")


def m_getTextBody_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "textBody")


def m_getEmailServerConfigurationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "emailServerConfigurationInterface")


def m_setEmailServerConfigurationInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_emailServerConfigurationInterface : JV := (JR.arg jargs 0)
    JR.setField this "emailServerConfigurationInterface" l_emailServerConfigurationInterface
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call this "getEmailServerConfigurationInterface_0" #[]) "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Subject: \n")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getSubject_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nText Body: \n")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getTextBody_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_subject : JV := (JR.arg jargs 0)
    let mut l_textBody : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField l_commonStrings "START"), this, (<- JR.getField l_commonStrings "CONSTRUCTOR")])
        pure ()
    JR.setField this "subject" l_subject
    JR.setField this "textBody" l_textBody
    pure this

initialize JR.registerClass {
    name := "BasicEmailInfo",
    javaName := "org.allbinary.logic.communication.smtp.info.BasicEmailInfo",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("subject", JV.null), ("textBody", JV.null), ("emailServerConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getSubject_0", #[], false, m_getSubject_0), 
        ("getTextBody_0", #[], false, m_getTextBody_0), 
        ("getEmailServerConfigurationInterface_0", #[], false, m_getEmailServerConfigurationInterface_0), 
        ("setEmailServerConfigurationInterface_1", #["EmailServerConfigurationInterface"], false, m_setEmailServerConfigurationInterface_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("init_0", #[], false, m_init_0), 
        ("jinit_2", #["String", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicEmailInfo


