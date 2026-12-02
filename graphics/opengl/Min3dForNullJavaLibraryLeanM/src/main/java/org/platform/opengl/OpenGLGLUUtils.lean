-- Generated Code Do Not Modify
-- package org.platform.opengl
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLGLUUtils

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OpenGLGLUUtils" "instance" (<- JR.new "OpenGLGLUUtils" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "OpenGLGLUUtils" "instance")


def m_makeByteBuffer_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bmp : JV := (JR.arg jargs 0)
    let mut l_flip : JV := (JR.arg jargs 1)
    throw (<- JR.new "RuntimeException" #[])


def m_texImage2D_8_GL10_String_int_int_boolean_OpenGLESImage_int_boolean (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_glVersion : JV := (JR.arg jargs 1)
    let mut l_target : JV := (JR.asI (JR.arg jargs 2))
    let mut l_level : JV := (JR.asI (JR.arg jargs 3))
    let mut l_generateMipMap : JV := (JR.arg jargs 4)
    let mut l_openGLESImage : JV := (JR.arg jargs 5)
    let mut l_border : JV := (JR.asI (JR.arg jargs 6))
    let mut l_flip : JV := (JR.arg jargs 7)
    throw (<- JR.new "RuntimeException" #[])


def m_texImage2D_8_GL10_String_int_int_boolean_OpenGLBitmap_int_boolean (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_glVersion : JV := (JR.arg jargs 1)
    let mut l_target : JV := (JR.asI (JR.arg jargs 2))
    let mut l_level : JV := (JR.asI (JR.arg jargs 3))
    let mut l_generateMipMap : JV := (JR.arg jargs 4)
    let mut l_bitmap : JV := (JR.arg jargs 5)
    let mut l_border : JV := (JR.asI (JR.arg jargs 6))
    let mut l_flip : JV := (JR.arg jargs 7)
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OpenGLGLUUtils",
    javaName := "org.platform.opengl.OpenGLGLUUtils",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("makeByteBuffer_2", #["OpenGLBitmap", "boolean"], false, m_makeByteBuffer_2), 
        ("texImage2D_8", #["GL10", "String", "int", "int", "boolean", "OpenGLESImage", "int", "boolean"], false, m_texImage2D_8_GL10_String_int_int_boolean_OpenGLESImage_int_boolean), 
        ("texImage2D_8", #["GL10", "String", "int", "int", "boolean", "OpenGLBitmap", "int", "boolean"], false, m_texImage2D_8_GL10_String_int_int_boolean_OpenGLBitmap_int_boolean), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLGLUUtils


