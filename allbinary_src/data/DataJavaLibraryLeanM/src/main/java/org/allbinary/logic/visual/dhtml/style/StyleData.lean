-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.style
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StyleData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "STYLE_NAME")
    JR.setField this "NAMEMAXLEN" (JR.asI (JV.int 255))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "StyleData" "instance" (<- JR.new "StyleData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "StyleData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StyleData",
    javaName := "org.allbinary.logic.visual.dhtml.style.StyleData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("NAMEMAXLEN", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StyleData


