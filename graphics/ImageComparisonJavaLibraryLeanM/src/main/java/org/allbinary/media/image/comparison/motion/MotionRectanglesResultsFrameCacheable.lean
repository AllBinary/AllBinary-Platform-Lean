-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison.motion
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MotionRectanglesResultsFrameCacheable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "frame")


def m_getMotionRectangles_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "motionRectangles")


def m_setMotionRectangles_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionRectangles : JV := (JR.arg jargs 0)
    JR.setField this "motionRectangles" l_motionRectangles
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callInherited this "MotionRectanglesResultsFrameCacheable" "getClass_0" #[]) "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Frame: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call this "getKey_0" #[]) "toString_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionRectangles : JV := (JR.arg jargs 0)
    let mut l_frame : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "frame" l_frame
    let _ := (<- JR.call this "setMotionRectangles_1" #[l_motionRectangles])
    pure this

initialize JR.registerClass {
    name := "MotionRectanglesResultsFrameCacheable",
    javaName := "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable",
    super := "Object",
    interfaces := #["CacheableInterface"],
    isInterface := false,
    fields := #[("motionRectangles", JV.null), ("frame", JV.null)],
    statics := #[],
    methods := #[
        ("getKey_0", #[], false, m_getKey_0), 
        ("getMotionRectangles_0", #[], false, m_getMotionRectangles_0), 
        ("setMotionRectangles_1", #["MotionRectangles"], false, m_setMotionRectangles_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_2", #["MotionRectangles", "Long"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MotionRectanglesResultsFrameCacheable


