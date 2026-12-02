-- Generated Code Do Not Modify
-- package org.allbinary.animation
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ShapeTypeFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "KEY_LINE" (JV.str "line")
    JR.setField this "KEY_CIRCLE" (JV.str "circle")
    JR.setField this "KEY_RECTANGLE" (JV.str "rectangle")
    JR.setField this "KEY_RECT" (JV.str "rect")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ShapeTypeFactory" "instance" (<- JR.new "ShapeTypeFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ShapeTypeFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "LINE" (<- JR.new "ShapeType" #[(<- JR.getField this "KEY_LINE")])
    JR.setField this "CIRCLE" (<- JR.new "ShapeType" #[(<- JR.getField this "KEY_CIRCLE")])
    JR.setField this "RECTANGLE" (<- JR.new "ShapeType" #[(<- JR.getField this "KEY_RECTANGLE")])
    pure this

initialize JR.registerClass {
    name := "ShapeTypeFactory",
    javaName := "org.allbinary.animation.ShapeTypeFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("KEY_LINE", JV.null), ("KEY_CIRCLE", JV.null), ("KEY_RECTANGLE", JV.null), ("KEY_RECT", JV.null), ("LINE", JV.null), ("CIRCLE", JV.null), ("RECTANGLE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ShapeTypeFactory


