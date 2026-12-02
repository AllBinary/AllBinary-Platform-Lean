-- Generated Code Do Not Modify
-- package org.allbinary.logic.math.vector
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MathVector

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getMagnitude_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "magnitudeBasicDecimal")


def m_getDirection_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "direction"))


def m_getResult_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "resultBasicDecimal")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_magnitudeBasicDecimal : JV := (JR.arg jargs 0)
    let mut l_direction : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "magnitudeBasicDecimal" l_magnitudeBasicDecimal
    JR.setField this "direction" (JR.asI l_direction)
    pure this

initialize JR.registerClass {
    name := "MathVector",
    javaName := "org.allbinary.logic.math.vector.MathVector",
    super := "Object",
    interfaces := #["MathVectorInterface"],
    isInterface := false,
    fields := #[("magnitudeBasicDecimal", JV.null), ("direction", (JV.int 0)), ("resultBasicDecimal", JV.null)],
    statics := #[],
    methods := #[
        ("getMagnitude_0", #[], false, m_getMagnitude_0), 
        ("getDirection_0", #[], false, m_getDirection_0), 
        ("getResult_0", #[], false, m_getResult_0), 
        ("jinit_2", #["BasicDecimal", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MathVector


