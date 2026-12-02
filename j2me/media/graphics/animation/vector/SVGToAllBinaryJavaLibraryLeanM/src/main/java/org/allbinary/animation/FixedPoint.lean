-- Generated Code Do Not Modify
-- package org.allbinary.animation
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FixedPoint

def jfields (this : JV) : JM JV := do
    JR.setField this "ONE" (JR.asI (<- JR.shl (JV.int 1) (JV.int 16)))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "FixedPoint" "instance" (<- JR.new "FixedPoint" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "FixedPoint" "instance")


def m_toFixed_1_double (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_val : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asI (JR.toI ((<- JR.mul l_val (JV.double 65536.0)))))


def m_toFixed_1_float (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_val : JV := (JR.asF (JR.arg jargs 0))
    return (JR.asI (JR.toI ((<- JR.mul l_val (JV.float 65536.0)))))


def m_mul_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_a : JV := (JR.asI (JR.arg jargs 0))
    let mut l_b : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (JR.toI ((<- JR.shr ((<- JR.mul (JR.toJ l_a) (JR.toJ l_b))) (JV.int 16)))))


def m_div_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_a : JV := (JR.asI (JR.arg jargs 0))
    let mut l_b : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (JR.toI ((<- JR.div ((<- JR.shl ((JR.toJ l_a)) (JV.int 16))) (JR.toJ l_b)))))


def m_toInt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fixed : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.shr l_fixed (JV.int 16)))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FixedPoint",
    javaName := "org.allbinary.animation.FixedPoint",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("ONE", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("toFixed_1", #["double"], false, m_toFixed_1_double), 
        ("toFixed_1", #["float"], false, m_toFixed_1_float), 
        ("mul_2", #["int", "int"], false, m_mul_2), 
        ("div_2", #["int", "int"], false, m_div_2), 
        ("toInt_1", #["int"], false, m_toInt_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FixedPoint


