-- Generated Code Do Not Modify
-- package org.allbinary.input.magnetic.field
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryMagneticFieldSensor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AllBinarySensor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AllBinaryMagneticFieldSensor",
    javaName := "org.allbinary.input.magnetic.field.AllBinaryMagneticFieldSensor",
    super := "AllBinarySensor",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllBinaryMagneticFieldSensor


