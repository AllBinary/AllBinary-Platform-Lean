-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.request.session
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WeblisketSessionData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WeblisketSessionData",
    javaName := "org.allbinary.logic.communication.http.request.session.WeblisketSessionData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("INVALIDATESESSION", (JV.str "SESSION_INVALIDATE_SESSION")), ("ATTEMPTS", (JV.str "SESSION_ATTEMPTS")), ("TIMEOUT", (JV.str "SESSION_TIMEOUT")), ("REMOVABLEUSERNAME", (JV.str "SESSION_REMOVABLE_USER_NAME")), ("REMOVABLEPASSWORD", (JV.str "SESSION_REMOVABLE_PASSWORD")), ("REMOVABLENEWPASSWORD", (JV.str "SESSION_REMOVABLE_NEW_PASSWORD")), ("REMOVABLEREENTERNEWPASSWORD", (JV.str "SESSION_REMOVABLE_REENTER_NEW_PASSWORD")), ("AUTHENTICATED", (JV.str "SESSION_AUTHENTICATED"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WeblisketSessionData


