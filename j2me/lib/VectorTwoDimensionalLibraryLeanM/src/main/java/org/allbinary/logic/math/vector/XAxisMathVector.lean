-- Generated Code Do Not Modify
-- package org.allbinary.logic.math.vector
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_XAxisMathVector

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_calculate_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_result : JV := (JR.asJ (<- JR.callStatic "YAxisMathVectorUtil" "calculate_2" #[(<- JR.call (<- JR.callInherited this "XAxisMathVector" "getMagnitude_0" #[]) "getUnscaled_0" #[]), (<- JR.callInherited this "XAxisMathVector" "getDirection_0" #[])]))
    JR.setInherited this "XAxisMathVector" "resultBasicDecimal" (<- JR.new "BasicDecimal" #[l_result])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_magnitudeBasicDecimal : JV := (JR.arg jargs 0)
    let mut l_direction : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "MathVector" this #[l_magnitudeBasicDecimal, l_direction]
    let _ <- jfields this
    let _ := (<- JR.call this "calculate_0" #[])
    pure this

initialize JR.registerClass {
    name := "XAxisMathVector",
    javaName := "org.allbinary.logic.math.vector.XAxisMathVector",
    super := "MathVector",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("calculate_0", #[], false, m_calculate_0), 
        ("jinit_2", #["BasicDecimal", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_XAxisMathVector


