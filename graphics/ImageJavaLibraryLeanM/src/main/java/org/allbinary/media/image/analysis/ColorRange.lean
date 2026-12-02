-- Generated Code Do Not Modify
-- package org.allbinary.media.image.analysis
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ColorRange

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getMinRed_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "minRed"))


def m_setMinRed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_minRed : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "minRed" (JR.asI l_minRed)
    pure JV.null


def m_getMaxRed_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "maxRed"))


def m_setMaxRed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxRed : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "maxRed" (JR.asI l_maxRed)
    pure JV.null


def m_getMinGreen_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "minGreen"))


def m_setMinGreen_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_minGreen : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "minGreen" (JR.asI l_minGreen)
    pure JV.null


def m_getMaxGreen_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "maxGreen"))


def m_setMaxGreen_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxGreen : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "maxGreen" (JR.asI l_maxGreen)
    pure JV.null


def m_getMinBlue_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "minBlue"))


def m_setMinBlue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_minBlue : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "minBlue" (JR.asI l_minBlue)
    pure JV.null


def m_getMaxBlue_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "maxBlue"))


def m_setMaxBlue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxBlue : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "maxBlue" (JR.asI l_maxBlue)
    pure JV.null


def m_isInRange_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_color : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge (<- JR.call l_color "getRed_0" #[]) (<- JR.call this "getMinRed_0" #[])) (do pure (<- JR.le (<- JR.call l_color "getRed_0" #[]) (<- JR.call this "getMaxRed_0" #[])))) (do pure (<- JR.ge (<- JR.call l_color "getGreen_0" #[]) (<- JR.call this "getMinGreen_0" #[])))) (do pure (<- JR.le (<- JR.call l_color "getGreen_0" #[]) (<- JR.call this "getMaxGreen_0" #[])))) (do pure (<- JR.ge (<- JR.call l_color "getBlue_0" #[]) (<- JR.call this "getMinBlue_0" #[])))) (do pure (<- JR.le (<- JR.call l_color "getBlue_0" #[]) (<- JR.call this "getMaxBlue_0" #[])))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "getMinRed(): ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call this "getMinRed_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "getMaxRed(): ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call this "getMaxRed_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "getMinGreen(): ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call this "getMinGreen_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "getMaxGreen(): ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call this "getMaxGreen_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "getMinBlue(): ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call this "getMinGreen_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "getMaxBlue(): ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call this "getMaxBlue_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "minRed" (JR.asI (JV.int 0))
    JR.setField this "maxRed" (JR.asI (JV.int 0))
    JR.setField this "minGreen" (JR.asI (JV.int 0))
    JR.setField this "maxGreen" (JR.asI (JV.int 0))
    JR.setField this "minBlue" (JR.asI (JV.int 0))
    JR.setField this "maxBlue" (JR.asI (JV.int 0))
    pure this

initialize JR.registerClass {
    name := "ColorRange",
    javaName := "org.allbinary.media.image.analysis.ColorRange",
    super := "Object",
    interfaces := #["ColorRangeInterface"],
    isInterface := false,
    fields := #[("minRed", (JV.int 0)), ("maxRed", (JV.int 0)), ("minGreen", (JV.int 0)), ("maxGreen", (JV.int 0)), ("minBlue", (JV.int 0)), ("maxBlue", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getMinRed_0", #[], false, m_getMinRed_0), 
        ("setMinRed_1", #["int"], false, m_setMinRed_1), 
        ("getMaxRed_0", #[], false, m_getMaxRed_0), 
        ("setMaxRed_1", #["int"], false, m_setMaxRed_1), 
        ("getMinGreen_0", #[], false, m_getMinGreen_0), 
        ("setMinGreen_1", #["int"], false, m_setMinGreen_1), 
        ("getMaxGreen_0", #[], false, m_getMaxGreen_0), 
        ("setMaxGreen_1", #["int"], false, m_setMaxGreen_1), 
        ("getMinBlue_0", #[], false, m_getMinBlue_0), 
        ("setMinBlue_1", #["int"], false, m_setMinBlue_1), 
        ("getMaxBlue_0", #[], false, m_getMaxBlue_0), 
        ("setMaxBlue_1", #["int"], false, m_setMaxBlue_1), 
        ("isInRange_1", #["Color"], false, m_isInRange_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ColorRange


