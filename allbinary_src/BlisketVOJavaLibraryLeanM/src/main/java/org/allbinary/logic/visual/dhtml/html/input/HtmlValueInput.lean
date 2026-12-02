-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlValueInput

def jfields (this : JV) : JM JV := do
    JR.setField this "VALUE" (JV.str "VALUE")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_before : JV := (JR.arg jargs 0)
    let mut l_type : JV := (JR.arg jargs 1)
    let mut l_name : JV := (JR.arg jargs 2)
    let mut l_value : JV := (JR.arg jargs 3)
    let mut l_after : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "HtmlInput" this #[l_before, l_type, l_name, l_after]
    let _ <- jfields this
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "value" (<- JR.getField l_stringUtil "EMPTY_STRING")
    let _ := (<- JR.callInherited this "HtmlValueInput" "addAttribute_2" #[(<- JR.getField this "VALUE"), l_value])
    pure this

initialize JR.registerClass {
    name := "HtmlValueInput",
    javaName := "org.allbinary.logic.visual.dhtml.html.input.HtmlValueInput",
    super := "HtmlInput",
    interfaces := #[],
    isInterface := false,
    fields := #[("value", JV.null), ("VALUE", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_5", #["String", "String", "String", "String", "String"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlValueInput


