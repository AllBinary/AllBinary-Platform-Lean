-- Generated Code Do Not Modify
-- package org.allbinary.animation
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PGUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PGUtil" "instance" (<- JR.new "PGUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PGUtil" "instance")


def m_flattenCubicBezier_12 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x0 : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y0 : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x1 : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y1 : JV := (JR.asI (JR.arg jargs 3))
    let mut l_x2 : JV := (JR.asI (JR.arg jargs 4))
    let mut l_y2 : JV := (JR.asI (JR.arg jargs 5))
    let mut l_x3 : JV := (JR.asI (JR.arg jargs 6))
    let mut l_y3 : JV := (JR.asI (JR.arg jargs 7))
    let mut l_outX : JV := (JR.arg jargs 8)
    let mut l_outY : JV := (JR.arg jargs 9)
    let mut l_count : JV := (JR.arg jargs 10)
    let mut l_maxPoints : JV := (JR.asI (JR.arg jargs 11))
    let mut l_fixedPoint : JV := (<- JR.callStatic "FixedPoint" "getInstance_0" #[])
    let mut l_steps : JV := (JR.asI (JV.int 10))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 1))
        repeat
            if !(JR.truth (<- JR.le l_i l_steps)) then break
            let mut l_t : JV := (JR.asI (<- JR.call l_fixedPoint "div_2" #[(<- JR.call l_fixedPoint "toFixed_1" #[(JR.toD l_i)]), (<- JR.call l_fixedPoint "toFixed_1" #[l_steps])]))
            let mut l_mt : JV := (JR.asI (<- JR.sub (<- JR.getField l_fixedPoint "ONE") l_t))
            let mut l_mt3 : JV := (JR.asI (<- JR.call l_fixedPoint "mul_2" #[(<- JR.call l_fixedPoint "mul_2" #[l_mt, l_mt]), l_mt]))
            let mut l_mt2t3 : JV := (JR.asI (<- JR.mul (JV.int 3) (<- JR.call l_fixedPoint "mul_2" #[(<- JR.call l_fixedPoint "mul_2" #[l_mt, l_mt]), l_t])))
            let mut l_mtt23 : JV := (JR.asI (<- JR.mul (JV.int 3) (<- JR.call l_fixedPoint "mul_2" #[(<- JR.call l_fixedPoint "mul_2" #[l_mt, l_t]), l_t])))
            let mut l_t3 : JV := (JR.asI (<- JR.call l_fixedPoint "mul_2" #[(<- JR.call l_fixedPoint "mul_2" #[l_t, l_t]), l_t]))
            let mut l_x : JV := (JR.asI (<- JR.add (<- JR.add (<- JR.add (<- JR.call l_fixedPoint "mul_2" #[l_mt3, l_x0]) (<- JR.call l_fixedPoint "mul_2" #[l_mt2t3, l_x1])) (<- JR.call l_fixedPoint "mul_2" #[l_mtt23, l_x2])) (<- JR.call l_fixedPoint "mul_2" #[l_t3, l_x3])))
            let mut l_y : JV := (JR.asI (<- JR.add (<- JR.add (<- JR.add (<- JR.call l_fixedPoint "mul_2" #[l_mt3, l_y0]) (<- JR.call l_fixedPoint "mul_2" #[l_mt2t3, l_y1])) (<- JR.call l_fixedPoint "mul_2" #[l_mtt23, l_y2])) (<- JR.call l_fixedPoint "mul_2" #[l_t3, l_y3])))
            if JR.truth (<- JR.lt (<- JR.aget l_count (JV.int 0)) l_maxPoints) then
                JR.aset l_outX (<- JR.aget l_count (JV.int 0)) (JR.asI l_x)
                JR.aset l_outY (<- JR.aget l_count (JV.int 0)) (JR.asI l_y)
                JR.aset l_count (JV.int 0) (JR.inc (<- JR.aget l_count (JV.int 0)))
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PGUtil",
    javaName := "org.allbinary.animation.PGUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("flattenCubicBezier_12", #["int", "int", "int", "int", "int", "int", "int", "int", "intArr", "intArr", "intArr", "int"], false, m_flattenCubicBezier_12), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PGUtil


