-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlRadioInput

def jfields (this : JV) : JM JV := do
    JR.setField this "CHECKED" (JV.str "checked")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setSelected_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "HtmlValueInput" this "addAttribute_2" #[(<- JR.getField this "CHECKED"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "TRUE_STRING")])
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_before : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.arg jargs 2)
    let mut l_after : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "HtmlValueInput" this #[l_before, (<- JR.getField (<- JR.callStatic "HtmlInputData" "getInstance_0" #[]) "RADIO"), l_name, l_value, l_after]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "HtmlRadioInput",
    javaName := "org.allbinary.logic.visual.dhtml.html.input.HtmlRadioInput",
    super := "HtmlValueInput",
    interfaces := #[],
    isInterface := false,
    fields := #[("CHECKED", JV.null)],
    statics := #[],
    methods := #[
        ("setSelected_0", #[], false, m_setSelected_0), 
        ("jinit_4", #["String", "String", "String", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlRadioInput


