-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WithNormalAttributePointerOpenGLProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "WithNormalAttributePointerOpenGLProcessor" "instance" (<- JR.new "WithNormalAttributePointerOpenGLProcessor" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "WithNormalAttributePointerOpenGLProcessor" "instance")


def m_process_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_aObject3d : JV := (JR.arg jargs 1)
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ObjectThreedOpenGLProcessor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WithNormalAttributePointerOpenGLProcessor",
    javaName := "org.allbinary.graphics.opengles.WithNormalAttributePointerOpenGLProcessor",
    super := "ObjectThreedOpenGLProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("process_2", #["GL10", "Any"], false, m_process_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WithNormalAttributePointerOpenGLProcessor


