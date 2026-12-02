-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageComparisonResultsEvent

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getImageComparisonResult_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageComparisonResult")


def m_setImageComparisonResult_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageComparisonResult : JV := (JR.arg jargs 0)
    JR.setField this "imageComparisonResult" l_imageComparisonResult
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_imageComparisonInfo : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "AllBinaryEventObject" this #[l_anyType]
    let _ <- jfields this
    let _ := (<- JR.call this "setImageComparisonResult_1" #[l_imageComparisonInfo])
    pure this

initialize JR.registerClass {
    name := "ImageComparisonResultsEvent",
    javaName := "org.allbinary.media.image.comparison.ImageComparisonResultsEvent",
    super := "AllBinaryEventObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageComparisonResult", JV.null)],
    statics := #[],
    methods := #[
        ("getImageComparisonResult_0", #[], false, m_getImageComparisonResult_0), 
        ("setImageComparisonResult_1", #["ImageComparisonResult"], false, m_setImageComparisonResult_1), 
        ("jinit_2", #["Any", "ImageComparisonResult"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageComparisonResultsEvent


