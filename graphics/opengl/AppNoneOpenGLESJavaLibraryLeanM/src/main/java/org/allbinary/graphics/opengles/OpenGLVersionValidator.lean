-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLVersionValidator

def jfields (this : JV) : JM JV := do
    JR.setField this "EGL_CONTEXT_CLIENT_VERSION_VALUE" (JR.asI (JV.int (-1)))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OpenGLVersionValidator" "instance" (<- JR.new "OpenGLVersionValidator" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "OpenGLVersionValidator" "instance")


def m_isGL31OrHigher_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_isAvailable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_glVersionRequired : JV := (JR.arg jargs 0)
    return (JV.bool false)


def m_setShaderComposite_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_shaderComposite : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (JR.arg jargs 1)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OpenGLVersionValidator",
    javaName := "org.allbinary.graphics.opengles.OpenGLVersionValidator",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("EGL_CONTEXT_CLIENT_VERSION_VALUE", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("isGL31OrHigher_0", #[], false, m_isGL31OrHigher_0), 
        ("isAvailable_1", #["String"], false, m_isAvailable_1), 
        ("setShaderComposite_2", #["ShaderComposite", "Any"], false, m_setShaderComposite_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLVersionValidator


