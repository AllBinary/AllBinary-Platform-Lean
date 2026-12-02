-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition.processors
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ProfileActionScriptProcessorInterface

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null

initialize JR.registerClass {
    name := "ProfileActionScriptProcessorInterface",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface",
    super := "Object",
    interfaces := #["CustomTreeNodeInterface", "DomNodeInterface", "MutableTreeNode", "ProfileActionScriptItemInterface"],
    isInterface := true,
    fields := #[],
    statics := #[],
    methods := #[],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ProfileActionScriptProcessorInterface


