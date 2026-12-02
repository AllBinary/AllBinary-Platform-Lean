-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlInputData

def jfields (this : JV) : JM JV := do
    JR.setField this "TEXT" (JV.str "text")
    JR.setField this "RADIO" (JV.str "radio")
    JR.setField this "CHECKBOX" (JV.str "checkbox")
    JR.setField this "HIDDEN" (JV.str "hidden")
    JR.setField this "IMAGE" (JV.str "image")
    JR.setField this "PASSWORD" (JV.str "password")
    JR.setField this "RESET" (JV.str "reset")
    JR.setField this "SUBMIT" (JV.str "submit")
    JR.setField this "TYPES" (<- JR.arrayOf "L" #[(<- JR.getField this "TEXT"), (<- JR.getField this "RADIO"), (<- JR.getField this "CHECKBOX"), (<- JR.getField this "HIDDEN"), (<- JR.getField this "IMAGE"), (<- JR.getField this "PASSWORD"), (<- JR.getField this "RADIO"), (<- JR.getField this "RESET"), (<- JR.getField this "SUBMIT")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "HtmlInputData" "instance" (<- JR.new "HtmlInputData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "HtmlInputData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "HtmlInputData",
    javaName := "org.allbinary.logic.visual.dhtml.html.input.HtmlInputData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("TEXT", JV.null), ("RADIO", JV.null), ("CHECKBOX", JV.null), ("HIDDEN", JV.null), ("IMAGE", JV.null), ("PASSWORD", JV.null), ("RESET", JV.null), ("SUBMIT", JV.null), ("TYPES", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlInputData


