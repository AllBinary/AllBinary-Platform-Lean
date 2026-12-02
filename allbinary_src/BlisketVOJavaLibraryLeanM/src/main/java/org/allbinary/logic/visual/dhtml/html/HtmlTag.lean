-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlTag

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addAttribute_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "otherAttributes") "put_2" #[l_key, l_value])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "otherAttributes" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    pure this

initialize JR.registerClass {
    name := "HtmlTag",
    javaName := "org.allbinary.logic.visual.dhtml.html.HtmlTag",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("otherAttributes", JV.null)],
    statics := #[],
    methods := #[
        ("addAttribute_2", #["String", "String"], false, m_addAttribute_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlTag


