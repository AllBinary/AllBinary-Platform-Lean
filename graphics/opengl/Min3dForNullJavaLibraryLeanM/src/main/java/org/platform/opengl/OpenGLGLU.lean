-- Generated Code Do Not Modify
-- package org.platform.opengl
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLGLU

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OpenGLGLU" "instance" (<- JR.new "OpenGLGLU" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "OpenGLGLU" "instance")


def m_gluLookAt_10 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_eyeX : JV := (JR.asF (JR.arg jargs 1))
    let mut l_eyeY : JV := (JR.asF (JR.arg jargs 2))
    let mut l_eyeZ : JV := (JR.asF (JR.arg jargs 3))
    let mut l_centerX : JV := (JR.asF (JR.arg jargs 4))
    let mut l_centerY : JV := (JR.asF (JR.arg jargs 5))
    let mut l_centerZ : JV := (JR.asF (JR.arg jargs 6))
    let mut l_upX : JV := (JR.asF (JR.arg jargs 7))
    let mut l_upY : JV := (JR.asF (JR.arg jargs 8))
    let mut l_upZ : JV := (JR.asF (JR.arg jargs 9))
    throw (<- JR.new "RuntimeException" #[])


def m_gluProject_12 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_objX : JV := (JR.asF (JR.arg jargs 1))
    let mut l_objY : JV := (JR.asF (JR.arg jargs 2))
    let mut l_objZ : JV := (JR.asF (JR.arg jargs 3))
    let mut l_model : JV := (JR.arg jargs 4)
    let mut l_modelOffset : JV := (JR.asI (JR.arg jargs 5))
    let mut l_project : JV := (JR.arg jargs 6)
    let mut l_projectOffset : JV := (JR.asI (JR.arg jargs 7))
    let mut l_view : JV := (JR.arg jargs 8)
    let mut l_viewOffset : JV := (JR.asI (JR.arg jargs 9))
    let mut l_win : JV := (JR.arg jargs 10)
    let mut l_winOffset : JV := (JR.asI (JR.arg jargs 11))
    throw (<- JR.new "RuntimeException" #[])


def m_gluUnProject_12 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_winX : JV := (JR.asF (JR.arg jargs 1))
    let mut l_winY : JV := (JR.asF (JR.arg jargs 2))
    let mut l_winZ : JV := (JR.asF (JR.arg jargs 3))
    let mut l_model : JV := (JR.arg jargs 4)
    let mut l_modelOffset : JV := (JR.asI (JR.arg jargs 5))
    let mut l_project : JV := (JR.arg jargs 6)
    let mut l_projectOffset : JV := (JR.asI (JR.arg jargs 7))
    let mut l_view : JV := (JR.arg jargs 8)
    let mut l_viewOffset : JV := (JR.asI (JR.arg jargs 9))
    let mut l_obj : JV := (JR.arg jargs 10)
    let mut l_objOffset : JV := (JR.asI (JR.arg jargs 11))
    throw (<- JR.new "RuntimeException" #[])


def m_glFrustumf_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_lt : JV := (JR.asF (JR.arg jargs 1))
    let mut l_rt : JV := (JR.asF (JR.arg jargs 2))
    let mut l_btm : JV := (JR.asF (JR.arg jargs 3))
    let mut l_top : JV := (JR.asF (JR.arg jargs 4))
    let mut l_zNear : JV := (JR.asF (JR.arg jargs 5))
    let mut l_zFar : JV := (JR.asF (JR.arg jargs 6))
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OpenGLGLU",
    javaName := "org.platform.opengl.OpenGLGLU",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("gluLookAt_10", #["GL10", "float", "float", "float", "float", "float", "float", "float", "float", "float"], false, m_gluLookAt_10), 
        ("gluProject_12", #["GL10", "float", "float", "float", "floatArr", "int", "floatArr", "int", "intArr", "int", "floatArr", "int"], false, m_gluProject_12), 
        ("gluUnProject_12", #["GL10", "float", "float", "float", "floatArr", "int", "floatArr", "int", "intArr", "int", "floatArr", "int"], false, m_gluUnProject_12), 
        ("glFrustumf_7", #["GL10", "float", "float", "float", "float", "float", "float"], false, m_glFrustumf_7), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLGLU


