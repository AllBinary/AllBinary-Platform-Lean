-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CanvasTreeLabel

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "label")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_str : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "label" l_str
    pure this

initialize JR.registerClass {
    name := "CanvasTreeLabel",
    javaName := "org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("label", JV.null)],
    statics := #[],
    methods := #[
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CanvasTreeLabel


