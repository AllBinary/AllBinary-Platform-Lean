-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.event.modules.log
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LogUserEmailEventListenerModule

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onEmailSendRequest_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userEmailInfoEvent : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let mut l_message : JV := (<- JR.concat (JV.str "Logging EmailEvent - Temporary Listener for debugging.\n\n") (<- JR.call l_userEmailInfoEvent "toString_0" #[]))
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_message, this, (JV.str "onEmailSendRequest")])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LogUserEmailEventListenerModule",
    javaName := "org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule",
    super := "Object",
    interfaces := #["UserEmailEventListenerInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("onEmailSendRequest_1", #["EmailEvent"], false, m_onEmailSendRequest_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LogUserEmailEventListenerModule


