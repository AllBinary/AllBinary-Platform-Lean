-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_IntegerDimension

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "width"))


def m_setWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "width" (JR.asI l_width)
    pure JV.null


def m_getHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "height"))


def m_setHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_height : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "height" (JR.asI l_height)
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setWidth_1" #[l_width])
    let _ := (<- JR.call this "setHeight_1" #[l_height])
    pure this

initialize JR.registerClass {
    name := "IntegerDimension",
    javaName := "org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("width", (JV.int 0)), ("height", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getWidth_0", #[], false, m_getWidth_0), 
        ("setWidth_1", #["int"], false, m_setWidth_1), 
        ("getHeight_0", #[], false, m_getHeight_0), 
        ("setHeight_1", #["int"], false, m_setHeight_1), 
        ("jinit_2", #["int", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_IntegerDimension


