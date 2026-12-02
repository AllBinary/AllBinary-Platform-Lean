-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.name
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlNameMathData

def jfields (this : JV) : JM JV := do
    JR.setField this "EQUALS" (JV.str "_EQUALS_")
    JR.setField this "PLUS" (JV.str "_PLUS_")
    JR.setField this "MINUS" (JV.str "_MINUS_")
    JR.setField this "DIVIDE" (JV.str "_DIVIDE_")
    JR.setField this "MULTIPLY" (JV.str "_MULTIPLY_")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "HtmlNameMathData" "instance" (<- JR.new "HtmlNameMathData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "HtmlNameMathData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "HtmlNameMathData",
    javaName := "org.allbinary.logic.visual.dhtml.html.name.HtmlNameMathData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("EQUALS", JV.null), ("PLUS", JV.null), ("MINUS", JV.null), ("DIVIDE", JV.null), ("MULTIPLY", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlNameMathData


