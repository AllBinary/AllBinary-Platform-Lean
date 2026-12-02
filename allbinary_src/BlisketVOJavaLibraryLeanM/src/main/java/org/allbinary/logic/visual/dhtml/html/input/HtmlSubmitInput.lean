-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlSubmitInput

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_before : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.arg jargs 2)
    let mut l_after : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "HtmlValueInput" this #[l_before, (<- JR.getField (<- JR.callStatic "HtmlInputData" "getInstance_0" #[]) "SUBMIT"), l_name, l_value, l_after]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "HtmlSubmitInput",
    javaName := "org.allbinary.logic.visual.dhtml.html.input.HtmlSubmitInput",
    super := "HtmlValueInput",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_4", #["String", "String", "String", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlSubmitInput


