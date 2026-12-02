-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ColorAtActionScriptConditionData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ColorAtActionScriptConditionData",
    javaName := "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NAME", (JV.str "COLOR_AT_ACTION_CONDITION_NAME")), ("LOCATION_X", (JV.str "COLOR_AT_ACTION_CONDITION_LOCATION_X")), ("LOCATION_Y", (JV.str "COLOR_AT_ACTION_CONDITION_LOCATION_Y")), ("MIN_RED", (JV.str "COLOR_AT_ACTION_CONDITION_MIN_RED")), ("MAX_RED", (JV.str "COLOR_AT_ACTION_CONDITION_MAX_RED")), ("MIN_GREEN", (JV.str "COLOR_AT_ACTION_CONDITION_MIN_GREEN")), ("MAX_GREEN", (JV.str "COLOR_AT_ACTION_CONDITION_MAX_GREEN")), ("MIN_BLUE", (JV.str "COLOR_AT_ACTION_CONDITION_MIN_BLUE")), ("MAX_BLUE", (JV.str "COLOR_AT_ACTION_CONDITION_MAX_BLUE"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ColorAtActionScriptConditionData


