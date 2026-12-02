-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OrthogonalLightingOpenGLProcessorFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "sceneLightingOrthogonalModeOpenGLProcessor" (<- JR.callStatic "NullOpenGLProcessorFactory" "getInstance_0" #[])
    JR.setField this "sceneLightsOrthogonalModeOpenGLProcessor" (<- JR.callStatic "NullOpenGLProcessorFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OrthogonalLightingOpenGLProcessorFactory" "instance" (<- JR.new "OrthogonalLightingOpenGLProcessorFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "OrthogonalLightingOpenGLProcessorFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OrthogonalLightingOpenGLProcessorFactory",
    javaName := "org.allbinary.graphics.opengles.OrthogonalLightingOpenGLProcessorFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("sceneLightingOrthogonalModeOpenGLProcessor", JV.null), ("sceneLightsOrthogonalModeOpenGLProcessor", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OrthogonalLightingOpenGLProcessorFactory


