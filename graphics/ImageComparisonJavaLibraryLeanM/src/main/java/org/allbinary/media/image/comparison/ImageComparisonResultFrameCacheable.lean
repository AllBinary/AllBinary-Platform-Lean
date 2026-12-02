-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageComparisonResultFrameCacheable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "frame")


def m_getFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "frame")


def m_setFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    JR.setField this "frame" l_frame
    pure JV.null


def m_getImageComparisonResult_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageComparisonResult")


def m_setImageComparisonResult_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageComparisonResult : JV := (JR.arg jargs 0)
    JR.setField this "imageComparisonResult" l_imageComparisonResult
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callInherited this "ImageComparisonResultFrameCacheable" "getClass_0" #[]) "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Frame: ")])
    let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(<- JR.call this "getFrame_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageComparisonResult : JV := (JR.arg jargs 0)
    let mut l_frame : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setImageComparisonResult_1" #[l_imageComparisonResult])
    JR.setField this "frame" l_frame
    pure this

initialize JR.registerClass {
    name := "ImageComparisonResultFrameCacheable",
    javaName := "org.allbinary.media.image.comparison.ImageComparisonResultFrameCacheable",
    super := "Object",
    interfaces := #["CacheableInterface"],
    isInterface := false,
    fields := #[("frame", JV.null), ("imageComparisonResult", JV.null)],
    statics := #[],
    methods := #[
        ("getKey_0", #[], false, m_getKey_0), 
        ("getFrame_0", #[], false, m_getFrame_0), 
        ("setFrame_1", #["Long"], false, m_setFrame_1), 
        ("getImageComparisonResult_0", #[], false, m_getImageComparisonResult_0), 
        ("setImageComparisonResult_1", #["ImageComparisonResult"], false, m_setImageComparisonResult_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_2", #["ImageComparisonResult", "Long"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageComparisonResultFrameCacheable


