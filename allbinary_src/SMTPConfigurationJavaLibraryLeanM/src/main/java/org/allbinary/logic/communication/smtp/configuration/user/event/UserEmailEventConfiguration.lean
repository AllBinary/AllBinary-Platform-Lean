-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.configuration.user.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserEmailEventConfiguration

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    JR.setField this "name" l_name
    pure JV.null


def m_getEventListenerClassPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "eventListenerClassPath")


def m_setEventListenerClassPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventListenerClassPath : JV := (JR.arg jargs 0)
    JR.setField this "eventListenerClassPath" l_eventListenerClassPath
    pure JV.null


def m_log_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "\nUser Email Event Log Info:") (JV.str "\nName: ")) (<- JR.call this "getName_0" #[])) (JV.str "\nEventListenerClassPath: ")) (<- JR.call this "getEventListenerClassPath_0" #[]))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setName_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let _ := (<- JR.call this "setEventListenerClassPath_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "New"), this, (JV.str " Constructor")])
        pure ()
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setName_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "UserEmailEventConfigurationData" "NAME")])])
    let _ := (<- JR.call this "setEventListenerClassPath_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "UserEmailEventConfigurationData" "LISTENER_CLASSPATH")])])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Log: ") (<- JR.call this "log_0" #[])), this, (JV.str " Constructor")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "UserEmailEventConfiguration",
    javaName := "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfiguration",
    super := "Object",
    interfaces := #["UserEmailEventConfigurationInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("name", JV.null), ("eventListenerClassPath", JV.null)],
    statics := #[],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("getEventListenerClassPath_0", #[], false, m_getEventListenerClassPath_0), 
        ("setEventListenerClassPath_1", #["String"], false, m_setEventListenerClassPath_1), 
        ("log_0", #[], false, m_log_0), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["HashMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserEmailEventConfiguration


