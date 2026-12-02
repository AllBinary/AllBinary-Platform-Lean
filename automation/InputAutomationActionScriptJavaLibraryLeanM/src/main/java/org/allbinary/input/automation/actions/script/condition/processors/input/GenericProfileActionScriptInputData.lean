-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition.processors.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericProfileActionScriptInputData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericProfileActionScriptInputData",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NAME", (JV.str "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_NAME")), ("TYPE", (JV.str "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_TYPE")), ("DELAY", (JV.str "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_DELAY"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericProfileActionScriptInputData


