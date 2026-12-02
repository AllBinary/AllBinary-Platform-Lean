-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.configuration.user.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserEmailEventsConfiguration

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "emailEventHashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR"), this, (JV.str " Constructor")])
        pure ()
    pure JV.null


def m_getEventConfigurationHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "emailEventHashMap")


def m_addUserEmailEventConfiguration_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userEmailEventConfigurationInterface : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Adding: ") (<- JR.call l_userEmailEventConfigurationInterface "log_0" #[])), this, (JV.str "addUserEmailEventConfiguration")])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "emailEventHashMap") "put_2" #[(<- JR.call l_userEmailEventConfigurationInterface "getName_0" #[]), l_userEmailEventConfigurationInterface])
    pure JV.null


def m_getEventListener_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_userEmailEventNameData : JV := (JR.arg jargs 1)
    let mut l_userInterface : JV := (JR.arg jargs 2)
    let mut l_userEmailEventConfigurationInterface : JV := (<- JR.call (<- JR.getField this "emailEventHashMap") "get_1" #[(<- JR.call l_userEmailEventNameData "toString_0" #[])])
    return (<- JR.callStatic "UserEmailEventListenerFactory" "getInstance_3" #[l_abeClientInformation, l_userEmailEventConfigurationInterface, l_userInterface])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "init_0" #[])
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "init_0" #[])
    pure this

initialize JR.registerClass {
    name := "UserEmailEventsConfiguration",
    javaName := "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfiguration",
    super := "Object",
    interfaces := #["UserEmailEventsConfigurationInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("emailEventHashMap", JV.null)],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("getEventConfigurationHashMap_0", #[], false, m_getEventConfigurationHashMap_0), 
        ("addUserEmailEventConfiguration_1", #["UserEmailEventConfigurationInterface"], false, m_addUserEmailEventConfiguration_1), 
        ("getEventListener_3", #["AbeClientInformationInterface", "UserEmailEventNameData", "UserInterface"], false, m_getEventListener_3), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["HashMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserEmailEventsConfiguration


