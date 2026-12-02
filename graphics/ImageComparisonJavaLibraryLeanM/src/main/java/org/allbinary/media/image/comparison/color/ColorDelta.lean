-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison.color
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ColorDelta

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "key")


def m_getKey_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rgb1 : JV := (JR.asI (JR.arg jargs 0))
    let mut l_rgb2 : JV := (JR.asI (JR.arg jargs 1))
    return (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.callStatic "Integer" "toString_1" #[l_rgb1])]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "append_1" #[(<- JR.callStatic "Integer" "toString_1" #[l_rgb2])]) "toString_0" #[])


def m_getRgb1_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "rgb1"))


def m_setRgb1_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rgb1 : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "rgb1" (JR.asI l_rgb1)
    pure JV.null


def m_getRgb2_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "rgb2"))


def m_setRgb2_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rgb2 : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "rgb2" (JR.asI l_rgb2)
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "ColorDelta: ")]) "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[(<- JR.call this "getKey_0" #[])])]) "append_1" #[(JV.str " RGB1: ")]) "appendint_1" #[(<- JR.call this "getRgb1_0" #[])]) "append_1" #[(JV.str " RGB2: ")]) "appendint_1" #[(<- JR.call this "getRgb2_0" #[])]) "toString_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rgb1 : JV := (JR.asI (JR.arg jargs 0))
    let mut l_rgb2 : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setRgb1_1" #[l_rgb1])
    let _ := (<- JR.call this "setRgb2_1" #[l_rgb2])
    JR.setField this "key" (<- JR.callStatic "ColorDelta" "getKey_2" #[l_rgb1, l_rgb2])
    pure this

initialize JR.registerClass {
    name := "ColorDelta",
    javaName := "org.allbinary.media.image.comparison.color.ColorDelta",
    super := "Object",
    interfaces := #["CacheableInterface"],
    isInterface := false,
    fields := #[("rgb1", (JV.int 0)), ("rgb2", (JV.int 0)), ("key", JV.null)],
    statics := #[],
    methods := #[
        ("getKey_0", #[], false, m_getKey_0), 
        ("getKey_2", #["int", "int"], true, m_getKey_2), 
        ("getRgb1_0", #[], false, m_getRgb1_0), 
        ("setRgb1_1", #["int"], false, m_setRgb1_1), 
        ("getRgb2_0", #[], false, m_getRgb2_0), 
        ("setRgb2_1", #["int"], false, m_setRgb2_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_2", #["int", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ColorDelta


