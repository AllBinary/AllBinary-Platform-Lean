-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.event.modules.event.user
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserEmailEventListenerModule

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onEmailSendFailure_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_emailEvent : JV := (JR.arg jargs 0)
    let mut l_to : JV := (<- JR.call (<- JR.getField this "userInterface") "getSecondaryEmail_0" #[])
    let mut l_email : JV := (<- JR.new "BasicEmail" #[(<- JR.call l_emailEvent "getEmailInfo_0" #[]), l_to])
    let _ := (<- JR.call (<- JR.callStatic "EmailQueueFactory" "getInstance_0" #[]) "offer_1" #[(<- JR.call l_email "getEmail_0" #[])])
    pure JV.null


def m_onEmailSendRequest_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_emailEvent : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Add Email To Que For Sending: ") (<- JR.call l_emailEvent "toString_0" #[])), this, (JV.str "onEmailSendRequest")])
        pure ()
    let mut l_to : JV := (<- JR.call (<- JR.getField this "userInterface") "getMainEmail_0" #[])
    let mut l_email : JV := (<- JR.new "BasicEmail" #[(<- JR.call l_emailEvent "getEmailInfo_0" #[]), l_to])
    let _ := (<- JR.call (<- JR.callStatic "EmailQueueFactory" "getInstance_0" #[]) "offer_1" #[(<- JR.call l_email "getEmail_0" #[])])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "userInterface" l_userInterface
    pure this

initialize JR.registerClass {
    name := "UserEmailEventListenerModule",
    javaName := "org.allbinary.logic.communication.smtp.event.modules.event.user.UserEmailEventListenerModule",
    super := "Object",
    interfaces := #["UserEmailEventListenerInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("userInterface", JV.null)],
    statics := #[],
    methods := #[
        ("onEmailSendFailure_1", #["EmailEvent"], false, m_onEmailSendFailure_1), 
        ("onEmailSendRequest_1", #["EmailEvent"], false, m_onEmailSendRequest_1), 
        ("jinit_1", #["UserInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserEmailEventListenerModule


