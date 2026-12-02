-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.configuration.user.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserEmailEventConfigurationMapping

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "UserEmailEventConfigurationData" "NAME"), (<- JR.call (<- JR.getField this "userEmailEventConfigurationInterface") "getName_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "UserEmailEventConfigurationData" "LISTENER_CLASSPATH"), (<- JR.call (<- JR.getField this "userEmailEventConfigurationInterface") "getEventListenerClassPath_0" #[])])
    return l_hashMap


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "UserEmailEventConfigurationData" "NAME")


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.getField this "userEmailEventConfigurationInterface") "getName_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.getField this "userEmailEventConfigurationInterface") "getEventListenerClassPath_0" #[])])
    return l_vector


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userEmailEventConfigurationInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "userEmailEventConfigurationInterface" l_userEmailEventConfigurationInterface
    pure this

initialize JR.registerClass {
    name := "UserEmailEventConfigurationMapping",
    javaName := "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationMapping",
    super := "Object",
    interfaces := #["TableMappingInterface"],
    isInterface := false,
    fields := #[("userEmailEventConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("jinit_1", #["UserEmailEventConfigurationInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserEmailEventConfigurationMapping


