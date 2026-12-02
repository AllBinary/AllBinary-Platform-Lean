-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison.motion
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MotionRectanglesResultsEvent

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getMotionRectangles_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "motionRectangles")


def m_setMotionRectangles_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionRectangles : JV := (JR.arg jargs 0)
    JR.setField this "motionRectangles" l_motionRectangles
    pure JV.null


def m_getFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "frame")


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_frame : JV := (JR.arg jargs 1)
    let mut l_motionRectangles : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "AllBinaryEventObject" this #[l_anyType]
    let _ <- jfields this
    JR.setField this "frame" l_frame
    let _ := (<- JR.call this "setMotionRectangles_1" #[l_motionRectangles])
    pure this

initialize JR.registerClass {
    name := "MotionRectanglesResultsEvent",
    javaName := "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsEvent",
    super := "AllBinaryEventObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("frame", JV.null), ("motionRectangles", JV.null)],
    statics := #[],
    methods := #[
        ("getMotionRectangles_0", #[], false, m_getMotionRectangles_0), 
        ("setMotionRectangles_1", #["MotionRectangles"], false, m_setMotionRectangles_1), 
        ("getFrame_0", #[], false, m_getFrame_0), 
        ("jinit_3", #["Any", "Long", "MotionRectangles"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MotionRectanglesResultsEvent


