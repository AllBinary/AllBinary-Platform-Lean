-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.event.handler
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EmailEventHandlerUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "EmailEventHandlerUtil" "instance" (<- JR.new "EmailEventHandlerUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "EmailEventHandlerUtil" "instance")


def m_getEventHandler_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_userEmailEventNameData : JV := (JR.arg jargs 1)
    let mut l_userVector : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Returning UserEmailEventHandler for ")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_userVector "size_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " users.")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "getEventHandler")])
        pure ()
    let mut l_userEmailEventHandler : JV := (<- JR.new "UserEmailEventHandler" #[])
    let _ := (<- JR.call l_userEmailEventHandler "addListener_1" #[(<- JR.new "LogUserEmailEventListenerModule" #[])])
    let mut l_size : JV := (JR.asI (<- JR.call l_userVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_userInterface : JV := (<- JR.call l_userVector "get_1" #[l_index])
            let mut l_vector : JV := (<- JR.callStatic "EmailEventHandlerUtil" "getUserEmailEventListenerVector_3" #[l_abeClientInformation, l_userEmailEventNameData, l_userInterface])
            let _ := (<- JR.call l_userEmailEventHandler "addListener_1" #[l_vector])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_userEmailEventHandler


def m_getUserEmailEventListenerVector_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_userEmailEventNameData : JV := (JR.arg jargs 1)
    let mut l_userInterface : JV := (JR.arg jargs 2)
    let mut l_userConfigurationInterface : JV := (<- JR.call l_userInterface "getUserConfigurationInterface_0" #[])
    let mut l_userEmailConfigurationInterface : JV := (<- JR.call l_userConfigurationInterface "getUserEmailConfigurationInterface_0" #[])
    let mut l_userEmailEventsConfigurationInterface : JV := (<- JR.call l_userEmailConfigurationInterface "getUserEmailEventsConfigurationInterface_0" #[])
    let mut l_userEmailEventListenerInterface : JV := (<- JR.call l_userEmailEventsConfigurationInterface "getEventListener_3" #[l_abeClientInformation, l_userEmailEventNameData, l_userInterface])
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_vector "add_1" #[l_userEmailEventListenerInterface])
    return l_vector


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "EmailEventHandlerUtil",
    javaName := "org.allbinary.logic.communication.smtp.event.handler.EmailEventHandlerUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getEventHandler_3", #["AbeClientInformationInterface", "UserEmailEventNameData", "BasicArrayList"], false, m_getEventHandler_3), 
        ("getUserEmailEventListenerVector_3", #["AbeClientInformationInterface", "UserEmailEventNameData", "UserInterface"], true, m_getUserEmailEventListenerVector_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_EmailEventHandlerUtil


