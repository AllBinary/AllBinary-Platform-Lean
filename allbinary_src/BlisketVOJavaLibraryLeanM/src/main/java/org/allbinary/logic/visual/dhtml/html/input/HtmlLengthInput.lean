-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlLengthInput

def jfields (this : JV) : JM JV := do
    JR.setField this "MAXLENGTH" (JV.str "MAXLENGTH")
    JR.setField this "SIZE" (JV.str "SIZE")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setMaxLength_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_length : JV := (JR.arg jargs 0)
    let _ := (JR.asI (<- JR.new "String" #[(<- JR.call l_length "toString_0" #[])]))
    let _ := (<- JR.callInherited this "HtmlLengthInput" "addAttribute_2" #[(<- JR.getField this "MAXLENGTH"), (<- JR.alen this)])
    pure JV.null


def m_setSize_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.arg jargs 0)
    JR.setField this "size" (<- JR.new "String" #[(<- JR.call l_size "toString_0" #[])])
    let _ := (<- JR.callInherited this "HtmlLengthInput" "addAttribute_2" #[(<- JR.getField this "MAXLENGTH"), (<- JR.getField this "size")])
    pure JV.null


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_before : JV := (JR.arg jargs 0)
    let mut l_type : JV := (JR.arg jargs 1)
    let mut l_name : JV := (JR.arg jargs 2)
    let mut l_value : JV := (JR.arg jargs 3)
    let mut l_after : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "HtmlValueInput" this #[l_before, l_type, l_name, l_value, l_after]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "HtmlLengthInput",
    javaName := "org.allbinary.logic.visual.dhtml.html.input.HtmlLengthInput",
    super := "HtmlValueInput",
    interfaces := #[],
    isInterface := false,
    fields := #[("MAXLENGTH", JV.null), ("SIZE", JV.null), ("length", JV.null), ("size", JV.null)],
    statics := #[],
    methods := #[
        ("setMaxLength_1", #["Integer"], false, m_setMaxLength_1), 
        ("setSize_1", #["Integer"], false, m_setSize_1), 
        ("jinit_5", #["String", "String", "String", "String", "String"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlLengthInput


