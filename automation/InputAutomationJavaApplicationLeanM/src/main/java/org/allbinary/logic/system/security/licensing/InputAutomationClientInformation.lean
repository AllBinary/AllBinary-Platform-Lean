-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationClientInformation

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbeClientInformation" this #[(JV.str "InputAutomationTool"), (JV.str "0.0.1"), (JV.str "InputAutomationTool 0.0.1"), (JV.str "IA")]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationClientInformation",
    javaName := "org.allbinary.logic.system.security.licensing.InputAutomationClientInformation",
    super := "AbeClientInformation",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationClientInformation


