-- Generated Code Do Not Modify
-- package org.allbinary.graphics.color
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ColorUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ColorUtil" "instance" (<- JR.new "ColorUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ColorUtil" "instance")


def m_isGreyishOrWhiteLike_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_color : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.gt (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.call l_color "getRed_0" #[]) (<- JR.call l_color "getGreen_0" #[]))]) (JV.int 20)) (do pure (<- JR.gt (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.call l_color "getRed_0" #[]) (<- JR.call l_color "getBlue_0" #[]))]) (JV.int 20)))) (do pure (<- JR.gt (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.call l_color "getGreen_0" #[]) (<- JR.call l_color "getBlue_0" #[]))]) (JV.int 20)))) then
        return (JV.bool false)
    return (JV.bool true)


def m_isDark_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_color : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.lt (<- JR.call l_color "getRed_0" #[]) (JV.int (JR.wrapI 0x77))) (do pure (<- JR.lt (<- JR.call l_color "getRed_0" #[]) (JV.int (JR.wrapI 0x77))))) (do pure (<- JR.lt (<- JR.call l_color "getRed_0" #[]) (JV.int (JR.wrapI 0x77))))) then
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ColorUtil",
    javaName := "org.allbinary.graphics.color.ColorUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("isGreyishOrWhiteLike_1", #["Color"], false, m_isGreyishOrWhiteLike_1), 
        ("isDark_1", #["Color"], false, m_isDark_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ColorUtil


