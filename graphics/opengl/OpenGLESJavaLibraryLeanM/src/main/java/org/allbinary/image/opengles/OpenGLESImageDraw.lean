-- Generated Code Do Not Modify
-- package org.allbinary.image.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLESImageDraw

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OpenGLESImageDraw" "instance" (<- JR.new "OpenGLESImageDraw" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "OpenGLESImageDraw" "instance")


def m_drawRegion_9 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_viewHeight : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x_src : JV := (JR.asF (JR.arg jargs 2))
    let mut l_y_src : JV := (JR.asF (JR.arg jargs 3))
    let mut l_width : JV := (JR.asF (JR.arg jargs 4))
    let mut l_height : JV := (JR.asF (JR.arg jargs 5))
    let mut l_x : JV := (JR.asI (JR.arg jargs 6))
    let mut l_y : JV := (JR.asI (JR.arg jargs 7))
    let mut l_z : JV := (JR.asI (JR.arg jargs 8))
    pure JV.null


def m_draw_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_z : JV := (JR.asI (JR.arg jargs 3))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OpenGLESImageDraw",
    javaName := "org.allbinary.image.opengles.OpenGLESImageDraw",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("drawRegion_9", #["GL10", "int", "float", "float", "float", "float", "int", "int", "int"], false, m_drawRegion_9), 
        ("draw_4", #["GL10", "int", "int", "int"], false, m_draw_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLESImageDraw


