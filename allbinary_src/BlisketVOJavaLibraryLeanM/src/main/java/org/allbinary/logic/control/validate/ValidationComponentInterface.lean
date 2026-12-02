-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.validate
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ValidationComponentInterface

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null

initialize JR.registerClass {
    name := "ValidationComponentInterface",
    javaName := "org.allbinary.logic.control.validate.ValidationComponentInterface",
    super := "Object",
    interfaces := #["TransformInterface", "ValidationInterface"],
    isInterface := true,
    fields := #[],
    statics := #[],
    methods := #[],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ValidationComponentInterface


