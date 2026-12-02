-- Generated Code Do Not Modify
-- package org.platform.opengl
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLTextureFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "gluUtils" (<- JR.callStatic "OpenGLGLUUtils" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OpenGLTextureFactory" "instance" (<- JR.new "OpenGLTextureFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "OpenGLTextureFactory" "instance")


def m_load_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_target : JV := (JR.asI (JR.arg jargs 1))
    let mut l_level : JV := (JR.asI (JR.arg jargs 2))
    let mut l_image : JV := (JR.arg jargs 3)
    let mut l_border : JV := (JR.asI (JR.arg jargs 4))
    let mut l_flip : JV := (JR.arg jargs 5)
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "PlatformTextureBaseFactory" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OpenGLTextureFactory",
    javaName := "org.platform.opengl.OpenGLTextureFactory",
    super := "PlatformTextureBaseFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("gluUtils", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("load_6", #["GL10", "int", "int", "Image", "int", "boolean"], false, m_load_6), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLTextureFactory


