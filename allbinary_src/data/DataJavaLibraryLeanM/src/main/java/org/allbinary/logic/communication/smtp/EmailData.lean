-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EmailData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "EmailData",
    javaName := "org.allbinary.logic.communication.smtp.EmailData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("SERVER", (JV.str "EMAIL_SERVER")), ("NAME", (JV.str "EMAIL_NAME")), ("FROM", (JV.str "EMAIL_FROM")), ("TO", (JV.str "EMAIL_TO")), ("CC", (JV.str "EMAIL_CC")), ("BCC", (JV.str "EMAIL_BCC")), ("SUBJECT", (JV.str "EMAIL_SUBJECT")), ("CONTENT", (JV.str "EMAIL_CONTENT"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_EmailData


