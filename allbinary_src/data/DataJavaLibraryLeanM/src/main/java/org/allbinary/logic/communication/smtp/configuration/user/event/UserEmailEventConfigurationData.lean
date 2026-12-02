-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.configuration.user.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserEmailEventConfigurationData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UserEmailEventConfigurationData",
    javaName := "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NAME", (JV.str "EMAIL_EVENT_CONFIGURATION_NAME")), ("LISTENER_CLASSPATH", (JV.str "EMAIL_EVENT_CONFIGURATION_LISTENER_CLASSPATH"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserEmailEventConfigurationData


