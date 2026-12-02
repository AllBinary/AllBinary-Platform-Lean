-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.actions.script.condition.processors.output
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageActionScriptOutputData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageActionScriptOutputData",
    javaName := "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NAME", (JV.str "IMAGE_ACTION_OUTPUT_NAME")), ("SAVE", (JV.str "SAVE_IMAGE_ACTION_OUTPUT_NAME")), ("DISPLAY", (JV.str "DISPLAY_IMAGE_ACTION_OUTPUT_NAME")), ("TYPE", (JV.str "TYPE_IMAGE_ACTION_OUTPUT_NAME")), ("TYPES", (JV.str "TYPES_IMAGE_ACTION_OUTPUT_NAME"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageActionScriptOutputData


