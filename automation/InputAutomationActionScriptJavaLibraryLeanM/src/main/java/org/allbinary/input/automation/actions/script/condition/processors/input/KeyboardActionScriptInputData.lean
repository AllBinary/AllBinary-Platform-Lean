-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition.processors.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_KeyboardActionScriptInputData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "KeyboardActionScriptInputData",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NAME", (JV.str "KEY_ACTION_INPUT_NAME")), ("KEY", (JV.str "KEY_ACTION_INPUT_KEY")), ("DELAY_BETWEEN_KEYS", (JV.str "KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS")), ("PRESS", (JV.str "KEY_ACTION_INPUT_PRESS")), ("RELEASE", (JV.str "KEY_ACTION_INPUT_RELEASE"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_KeyboardActionScriptInputData


