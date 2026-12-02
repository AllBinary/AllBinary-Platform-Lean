-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.contraints.size
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SizeConstraintInterface

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null

initialize JR.registerClass {
    name := "SizeConstraintInterface",
    javaName := "org.allbinary.logic.control.contraints.size.SizeConstraintInterface",
    super := "Object",
    interfaces := #["MinMaxIntConstraintInterface"],
    isInterface := true,
    fields := #[],
    statics := #[],
    methods := #[],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SizeConstraintInterface


