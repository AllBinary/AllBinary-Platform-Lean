-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles.shader
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AppRendererShaderUpdaterFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "NULL_SHADER_COMPOSITE_ARRAY" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setField this "shaderCompositeArray" (<- JR.getField this "NULL_SHADER_COMPOSITE_ARRAY")
    JR.setField this "shaderOpenGLProcessorArray" (<- JR.newArray "L" 1 #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AppRendererShaderUpdaterFactory" "instanceC" (<- JR.new "AppRendererShaderUpdaterFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AppRendererShaderUpdaterFactory" "instanceC")


def m_getTestShaders_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "shaderOpenGLProcessorArray")


def m_setShaderComposite_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_object3d : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ShaderUpdater" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AppRendererShaderUpdaterFactory",
    javaName := "org.allbinary.graphics.opengles.shader.AppRendererShaderUpdaterFactory",
    super := "ShaderUpdater",
    interfaces := #[],
    isInterface := false,
    fields := #[("NULL_SHADER_COMPOSITE_ARRAY", JV.null), ("shaderCompositeArray", JV.null), ("shaderOpenGLProcessorArray", JV.null)],
    statics := #[("instanceC", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getTestShaders_0", #[], false, m_getTestShaders_0), 
        ("setShaderComposite_1", #["Any"], false, m_setShaderComposite_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AppRendererShaderUpdaterFactory


