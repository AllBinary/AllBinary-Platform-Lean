-- Generated Code Do Not Modify
-- package org.allbinary.image.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ModifierOpenGLESImageProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ModifierOpenGLESImageProcessor" "instanceC" (<- JR.new "ModifierOpenGLESImageProcessor" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ModifierOpenGLESImageProcessor" "instanceC")


def m_colorMask_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_red : JV := (JR.asF (JR.arg jargs 1))
    let mut l_green : JV := (JR.asF (JR.arg jargs 2))
    let mut l_blue : JV := (JR.asF (JR.arg jargs 3))
    let mut l_alpha : JV := (JR.asF (JR.arg jargs 4))
    let _ := (<- JR.call l_gl "glColor4f_4" #[l_red, l_green, l_blue, l_alpha])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "OpenGLESImageProcessor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ModifierOpenGLESImageProcessor",
    javaName := "org.allbinary.image.opengles.ModifierOpenGLESImageProcessor",
    super := "OpenGLESImageProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instanceC", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("colorMask_5", #["GL10", "float", "float", "float", "float"], false, m_colorMask_5), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ModifierOpenGLESImageProcessor


