-- Generated Code Do Not Modify
-- package org.allbinary.graphics.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CommandFormColors

def jfields (this : JV) : JM JV := do
    JR.setField this "textBasicColor" (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "NULL_COLOR")
    JR.setField this "buttonBasicColor" (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "NULL_COLOR")
    JR.setField this "selectedButtonBasicColor" (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "NULL_COLOR")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "CommandFormColors" "instance" (<- JR.new "CommandFormColors" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "CommandFormColors" "instance")


def m_set_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_textBasicColor : JV := (JR.arg jargs 0)
    let mut l_buttonBasicColor : JV := (JR.arg jargs 1)
    let mut l_selectedButtonBasicColor : JV := (JR.arg jargs 2)
    JR.setField this "textBasicColor" l_textBasicColor
    JR.setField this "buttonBasicColor" l_buttonBasicColor
    JR.setField this "selectedButtonBasicColor" l_selectedButtonBasicColor
    pure JV.null


def m_isSet_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.ne (<- JR.getField this "textBasicColor") (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "NULL_COLOR"))


def m_getTextBasicColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "textBasicColor")


def m_getButtonBasicColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "buttonBasicColor")


def m_getSelectedButtonBasicColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "selectedButtonBasicColor")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CommandFormColors",
    javaName := "org.allbinary.graphics.form.CommandFormColors",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("textBasicColor", JV.null), ("buttonBasicColor", JV.null), ("selectedButtonBasicColor", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("set_3", #["BasicColor", "BasicColor", "BasicColor"], false, m_set_3), 
        ("isSet_0", #[], false, m_isSet_0), 
        ("getTextBasicColor_0", #[], false, m_getTextBasicColor_0), 
        ("getButtonBasicColor_0", #[], false, m_getButtonBasicColor_0), 
        ("getSelectedButtonBasicColor_0", #[], false, m_getSelectedButtonBasicColor_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CommandFormColors


