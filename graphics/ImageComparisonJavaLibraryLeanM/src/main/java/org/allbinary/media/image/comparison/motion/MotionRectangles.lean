-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison.motion
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MotionRectangles

def jfields (this : JV) : JM JV := do
    JR.setField this "MAX_PIXEL_DISTANCE_THRESHOLD" (JR.asI (JV.int 2))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "rectangleVector")


def m_setVector_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangleVector : JV := (JR.arg jargs 0)
    JR.setField this "rectangleVector" l_rectangleVector
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_getImageComparisonResult_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageComparisonResult")


def m_setImageComparisonResult_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageComparisonResult : JV := (JR.arg jargs 0)
    JR.setField this "imageComparisonResult" l_imageComparisonResult
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_imageComparisonResult : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    let _ := (<- JR.call this "setImageComparisonResult_1" #[l_imageComparisonResult])
    let _ := (<- JR.call this "setVector_1" #[(<- JR.new "BasicArrayListD" #[])])
    pure this

initialize JR.registerClass {
    name := "MotionRectangles",
    javaName := "org.allbinary.media.image.comparison.motion.MotionRectangles",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("rectangleVector", JV.null), ("imageComparisonResult", JV.null), ("MAX_PIXEL_DISTANCE_THRESHOLD", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getVector_0", #[], false, m_getVector_0), 
        ("setVector_1", #["BasicArrayList"], false, m_setVector_1), 
        ("getName_0", #[], false, m_getName_0), 
        ("getImageComparisonResult_0", #[], false, m_getImageComparisonResult_0), 
        ("setImageComparisonResult_1", #["ImageComparisonResult"], false, m_setImageComparisonResult_1), 
        ("jinit_2", #["String", "ImageComparisonResult"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MotionRectangles


