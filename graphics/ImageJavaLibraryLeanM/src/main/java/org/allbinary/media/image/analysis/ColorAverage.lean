-- Generated Code Do Not Modify
-- package org.allbinary.media.image.analysis
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ColorAverage

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "getAvgRed(): ")])
    let _ := (<- JR.call l_stringBuffer "appendfloat_1" #[(<- JR.call this "getAvgRed_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "getAvgRed(): ")])
    let _ := (<- JR.call l_stringBuffer "appendfloat_1" #[(<- JR.call this "getAvgRed_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "getAvgGreen(): ")])
    let _ := (<- JR.call l_stringBuffer "appendfloat_1" #[(<- JR.call this "getAvgGreen_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_getAvgRed_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asF (<- JR.getField this "avgRed"))


def m_setAvgRed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_avgRed : JV := (JR.asF (JR.arg jargs 0))
    JR.setField this "avgRed" (JR.asF l_avgRed)
    pure JV.null


def m_getAvgGreen_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asF (<- JR.getField this "avgGreen"))


def m_setAvgGreen_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_avgGreen : JV := (JR.asF (JR.arg jargs 0))
    JR.setField this "avgGreen" (JR.asF l_avgGreen)
    pure JV.null


def m_getAvgBlue_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asF (<- JR.getField this "avgBlue"))


def m_setAvgBlue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_avgBlue : JV := (JR.asF (JR.arg jargs 0))
    JR.setField this "avgBlue" (JR.asF l_avgBlue)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setAvgRed_1" #[(JV.int 0)])
    let _ := (<- JR.call this "setAvgGreen_1" #[(JV.int 0)])
    let _ := (<- JR.call this "setAvgBlue_1" #[(JV.int 0)])
    pure this

initialize JR.registerClass {
    name := "ColorAverage",
    javaName := "org.allbinary.media.image.analysis.ColorAverage",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("avgRed", (JV.float 0.0)), ("avgGreen", (JV.float 0.0)), ("avgBlue", (JV.float 0.0))],
    statics := #[],
    methods := #[
        ("toString_0", #[], false, m_toString_0), 
        ("getAvgRed_0", #[], false, m_getAvgRed_0), 
        ("setAvgRed_1", #["float"], false, m_setAvgRed_1), 
        ("getAvgGreen_0", #[], false, m_getAvgGreen_0), 
        ("setAvgGreen_1", #["float"], false, m_setAvgGreen_1), 
        ("getAvgBlue_0", #[], false, m_getAvgBlue_0), 
        ("setAvgBlue_1", #["float"], false, m_setAvgBlue_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ColorAverage


