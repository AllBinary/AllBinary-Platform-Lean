-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericProfileActionScriptConditionData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericProfileActionScriptConditionData",
    javaName := "org.allbinary.input.automation.actions.script.condition.GenericProfileActionScriptConditionData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NAME", (JV.str "GENERIC_CONFIGURATION_PROFILE_ACTION_IF_NAME"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericProfileActionScriptConditionData


