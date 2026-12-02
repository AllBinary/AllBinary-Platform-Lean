-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison.motion
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MotionRectangle

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getRectangle_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "rectangle")


def m_setRectangle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangle : JV := (JR.arg jargs 0)
    JR.setField this "rectangle" l_rectangle
    pure JV.null


def m_getPixelDeltaVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "pixelDeltaVector")


def m_setPixelDeltaVector_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pixelDeltaVector : JV := (JR.arg jargs 0)
    JR.setField this "pixelDeltaVector" l_pixelDeltaVector
    pure JV.null


def m_clone_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionRectangle : JV := (<- JR.new "MotionRectangle" #[(<- JR.call (<- JR.call this "getRectangle_0" #[]) "clone_0" #[])])
    let _ := (<- JR.call l_motionRectangle "setPixelDeltaVector_1" #[(<- JR.call (<- JR.call this "getPixelDeltaVector_0" #[]) "clone_0" #[])])
    return l_motionRectangle


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangle : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setRectangle_1" #[l_rectangle])
    let _ := (<- JR.call this "setPixelDeltaVector_1" #[(<- JR.new "BasicArrayListD" #[])])
    pure this

initialize JR.registerClass {
    name := "MotionRectangle",
    javaName := "org.allbinary.media.image.comparison.motion.MotionRectangle",
    super := "Object",
    interfaces := #["Cloneable"],
    isInterface := false,
    fields := #[("rectangle", JV.null), ("pixelDeltaVector", JV.null)],
    statics := #[],
    methods := #[
        ("getRectangle_0", #[], false, m_getRectangle_0), 
        ("setRectangle_1", #["Rectangle"], false, m_setRectangle_1), 
        ("getPixelDeltaVector_0", #[], false, m_getPixelDeltaVector_0), 
        ("setPixelDeltaVector_1", #["BasicArrayList"], false, m_setPixelDeltaVector_1), 
        ("clone_0", #[], false, m_clone_0), 
        ("jinit_1", #["Rectangle"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MotionRectangle


