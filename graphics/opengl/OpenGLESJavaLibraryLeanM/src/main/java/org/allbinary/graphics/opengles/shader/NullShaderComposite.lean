-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles.shader
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NullShaderComposite

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "NullShaderComposite" "instance" (<- JR.newWith "NullShaderComposite_jAnon1" JV.null #[] #[(<- JR.getField (<- JR.callStatic "OpenGLCapabilities" "getInstance_0" #[]) "VERSION_2_0"), (<- JR.arrayOf "L" #[(<- JR.new "Shader" #[]), (<- JR.new "Shader" #[])]), (<- JR.callStatic "CompositeShaderUpdater" "getInstance_0" #[]), (<- JR.callStatic "ShaderInitializer" "getInstance_0" #[]), (<- JR.callStatic "ModelViewProjection" "getInstance_0" #[]), (<- JR.callStatic "NullOpenGLProcessorFactory" "getInstance_0" #[]), (<- JR.callStatic "NullOpenGLProcessorFactory" "getInstance_0" #[]), (<- JR.callStatic "NullOpenGLProcessorFactory" "getInstance_0" #[])])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "NullShaderComposite" "instance")


def jinit_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_requiresOpenGLVersion : JV := (JR.arg jargs 0)
    let mut l_shaderArray : JV := (JR.arg jargs 1)
    let mut l_compositeShaderUpdater : JV := (JR.arg jargs 2)
    let mut l_shaderInitializer : JV := (JR.arg jargs 3)
    let mut l_modelViewProjection : JV := (JR.arg jargs 4)
    let mut l_colorOpenGLProcessor : JV := (JR.arg jargs 5)
    let mut l_vertexOpenGLProcessor : JV := (JR.arg jargs 6)
    let mut l_disableProgramShaderOpenGLProcessor : JV := (JR.arg jargs 7)
    let _ <- JR.superInit "ShaderComposite" this #[l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, l_disableProgramShaderOpenGLProcessor]
    let _ <- jfields this
    JR.setInherited this "NullShaderComposite" "useProgramShaderOpenGLProcessor" (<- JR.callStatic "NullOpenGLProcessorFactory" "getInstance_0" #[])
    pure this

initialize JR.registerClass {
    name := "NullShaderComposite",
    javaName := "org.allbinary.graphics.opengles.shader.NullShaderComposite",
    super := "ShaderComposite",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_8", #["String", "ShaderArr", "CompositeShaderUpdater", "ShaderInitializer", "ModelViewProjection", "OpenGLProcessor", "OpenGLProcessor", "OpenGLProcessor"], false, jinit_8)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NullShaderComposite


namespace jclass_NullShaderComposite_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_8 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "NullShaderComposite" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NullShaderComposite_jAnon1",
    javaName := "org.allbinary.graphics.opengles.shader.NullShaderComposite$1",
    super := "NullShaderComposite",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("init_1", #["GL10"], false, m_init_1), 
        ("jinit_8", #["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], false, jinit_8)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NullShaderComposite_jAnon1


