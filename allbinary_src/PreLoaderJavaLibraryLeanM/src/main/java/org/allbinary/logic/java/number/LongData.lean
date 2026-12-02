-- Generated Code Do Not Modify
-- package org.allbinary.logic.java.number
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LongData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "LongData" "MAX_LONG_LENGTH" (JR.asI (<- JR.call (<- JR.call (<- JR.new "Long" #[(<- JR.getStatic "Long" "MAX_VALUE")]) "toString_0" #[]) "length_0" #[]))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LongData",
    javaName := "org.allbinary.logic.java.number.LongData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("MAX_LONG_LENGTH", (JV.int 0))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LongData


