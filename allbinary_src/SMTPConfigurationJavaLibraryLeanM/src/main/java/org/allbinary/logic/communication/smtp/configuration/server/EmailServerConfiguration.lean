-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.configuration.server
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EmailServerConfiguration

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setSmtpServer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "smtpServer" l_value
    pure JV.null


def m_getSmtpServer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "smtpServer")


def m_getAccountName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "accountName")


def m_setAccountName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_accountName : JV := (JR.arg jargs 0)
    JR.setField this "accountName" l_accountName
    pure JV.null


def m_getPassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "password")


def m_setPassword_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_password : JV := (JR.arg jargs 0)
    JR.setField this "password" l_password
    pure JV.null


def m_log_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call this "toString_0" #[]), this, (JV.str "EmailServerConfiguration")])
        pure ()
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Email Server Configuration:\n") (JV.str "Smtp Server: \n")) (<- JR.call this "getSmtpServer_0" #[])) (JV.str "\nAccount Name: ")) (<- JR.call this "getAccountName_0" #[])) (JV.str "\nPassword: ")) (<- JR.call this "getPassword_0" #[]))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField l_commonStrings "START"), this, (<- JR.getField l_commonStrings "CONSTRUCTOR")])
        pure ()
    let _ := (<- JR.call this "setSmtpServer_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField l_commonStrings "START"), this, (JV.str "EmailServerConfiguration(HashMap)")])
        pure ()
    let _ := (<- JR.call this "setAccountName_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "EmailServerConfigurationData" "ACCOUNT")])])
    let _ := (<- JR.call this "setPassword_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "EmailServerConfigurationData" "PASSWORD")])])
    let _ := (<- JR.call this "setSmtpServer_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "EmailServerConfigurationData" "SERVER")])])
    let _ := (<- JR.call this "log_0" #[])
    pure this


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_account : JV := (JR.arg jargs 0)
    let mut l_password : JV := (JR.arg jargs 1)
    let mut l_server : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField l_commonStrings "START"), this, (JV.str "EmailServerConfiguration(HashMap)")])
        pure ()
    let _ := (<- JR.call this "setAccountName_1" #[l_account])
    let _ := (<- JR.call this "setPassword_1" #[l_password])
    let _ := (<- JR.call this "setSmtpServer_1" #[l_server])
    let _ := (<- JR.call this "log_0" #[])
    pure this

initialize JR.registerClass {
    name := "EmailServerConfiguration",
    javaName := "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration",
    super := "Object",
    interfaces := #["EmailServerConfigurationInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("accountName", JV.null), ("password", JV.null), ("smtpServer", JV.null)],
    statics := #[],
    methods := #[
        ("setSmtpServer_1", #["String"], false, m_setSmtpServer_1), 
        ("getSmtpServer_0", #[], false, m_getSmtpServer_0), 
        ("getAccountName_0", #[], false, m_getAccountName_0), 
        ("setAccountName_1", #["String"], false, m_setAccountName_1), 
        ("getPassword_0", #[], false, m_getPassword_0), 
        ("setPassword_1", #["String"], false, m_setPassword_1), 
        ("log_0", #[], false, m_log_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["HashMap"], false, jinit_1), 
        ("jinit_3", #["String", "String", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_EmailServerConfiguration


