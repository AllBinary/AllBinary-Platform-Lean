-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TimeIntervalActionScriptConditionData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TimeIntervalActionScriptConditionData",
    javaName := "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NAME", (JV.str "TIME_INTERVAL_ACTION_CONDITION_NAME")), ("TIME", (JV.str "TIME_INTERVAL_ACTION_CONDITION_TIME"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TimeIntervalActionScriptConditionData


