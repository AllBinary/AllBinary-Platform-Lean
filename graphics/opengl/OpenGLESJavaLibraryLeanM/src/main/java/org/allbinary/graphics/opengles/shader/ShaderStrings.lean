-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles.shader
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ShaderStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "NO_PROGRAM_HANDLE" (JV.str "No program handle")
    JR.setField this "UNIFORM_BLOCK_HANDLE" (JV.str "Uniform Block Handle: ")
    JR.setField this "UNIFORM_HANDLE" (JV.str "Uniform Handle: ")
    JR.setField this "UNIFORM_ATTRIBUTE_HANDLE" (JV.str "Uniform Attribute Handle: ")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ShaderStrings" "instance" (<- JR.new "ShaderStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ShaderStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ShaderStrings",
    javaName := "org.allbinary.graphics.opengles.shader.ShaderStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NO_PROGRAM_HANDLE", JV.null), ("UNIFORM_BLOCK_HANDLE", JV.null), ("UNIFORM_HANDLE", JV.null), ("UNIFORM_ATTRIBUTE_HANDLE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ShaderStrings


