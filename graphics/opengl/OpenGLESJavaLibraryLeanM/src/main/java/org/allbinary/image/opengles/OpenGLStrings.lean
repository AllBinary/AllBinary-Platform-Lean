-- Generated Code Do Not Modify
-- package org.allbinary.image.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "GL_ERROR_LABEL" (JV.str "GLError: ")
    JR.setField this "SET" (JV.str "set(GL10)")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OpenGLStrings" "instance" (<- JR.new "OpenGLStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "OpenGLStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OpenGLStrings",
    javaName := "org.allbinary.image.opengles.OpenGLStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("GL_ERROR_LABEL", JV.null), ("SET", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLStrings


