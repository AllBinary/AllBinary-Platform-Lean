-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison.pixel
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PixelDelta

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "key")


def m_getKey_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    let mut l_colorDelta : JV := (JR.arg jargs 1)
    return (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "appendint_1" #[(<- JR.call (<- JR.callStatic "TsUtil" "getInstance_0" #[]) "hashCode_1" #[l_point])]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "append_1" #[(<- JR.call (<- JR.call l_colorDelta "getKey_0" #[]) "toString_0" #[])]) "toString_0" #[])


def m_getPoint_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "point")


def m_setPoint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    JR.setField this "point" l_point
    pure JV.null


def m_getColorDelta_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "colorDelta")


def m_setColorDelta_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_colorDelta : JV := (JR.arg jargs 0)
    JR.setField this "colorDelta" l_colorDelta
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "PixelDelta: Point: ")]) "append_1" #[(<- JR.call (<- JR.getField this "point") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[(<- JR.call (<- JR.getField this "colorDelta") "toString_0" #[])]) "toString_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    let mut l_colorDelta : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setPoint_1" #[l_point])
    let _ := (<- JR.call this "setColorDelta_1" #[l_colorDelta])
    JR.setField this "key" (<- JR.callStatic "PixelDelta" "getKey_2" #[(<- JR.call this "getPoint_0" #[]), (<- JR.call this "getColorDelta_0" #[])])
    pure this

initialize JR.registerClass {
    name := "PixelDelta",
    javaName := "org.allbinary.media.image.comparison.pixel.PixelDelta",
    super := "Object",
    interfaces := #["CacheableInterface"],
    isInterface := false,
    fields := #[("point", JV.null), ("colorDelta", JV.null), ("key", JV.null)],
    statics := #[],
    methods := #[
        ("getKey_0", #[], false, m_getKey_0), 
        ("getKey_2", #["GPoint", "ColorDelta"], true, m_getKey_2), 
        ("getPoint_0", #[], false, m_getPoint_0), 
        ("setPoint_1", #["GPoint"], false, m_setPoint_1), 
        ("getColorDelta_0", #[], false, m_getColorDelta_0), 
        ("setColorDelta_1", #["ColorDelta"], false, m_setColorDelta_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_2", #["GPoint", "ColorDelta"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PixelDelta


