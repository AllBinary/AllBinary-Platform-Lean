-- Generated Code Do Not Modify
-- package org.allbinary.media.image.analysis
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageAnalysisResults

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getImageColorRangeResults_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageColorRangeResults")


def m_setImageColorRangeResults_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageColorRangeResults : JV := (JR.arg jargs 0)
    JR.setField this "imageColorRangeResults" l_imageColorRangeResults
    pure JV.null


def m_getAverageAmbientLevel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asF (<- JR.getField this "averageAmbientLevel"))


def m_setAverageAmbientLevel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_averageAmbientLevel : JV := (JR.asF (JR.arg jargs 0))
    JR.setField this "averageAmbientLevel" (JR.asF l_averageAmbientLevel)
    pure JV.null


def m_getImageColorResults_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageColorResults")


def m_setImageColorResults_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageColorResults : JV := (JR.arg jargs 0)
    JR.setField this "imageColorResults" l_imageColorResults
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "imageColorRangeResults" (<- JR.new "ImageColorRangeResults" #[])
    JR.setField this "imageColorResults" (<- JR.new "ImageColorResults" #[])
    pure this

initialize JR.registerClass {
    name := "ImageAnalysisResults",
    javaName := "org.allbinary.media.image.analysis.ImageAnalysisResults",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageColorRangeResults", JV.null), ("imageColorResults", JV.null), ("averageAmbientLevel", (JV.float 0.0))],
    statics := #[],
    methods := #[
        ("getImageColorRangeResults_0", #[], false, m_getImageColorRangeResults_0), 
        ("setImageColorRangeResults_1", #["ImageColorRangeResults"], false, m_setImageColorRangeResults_1), 
        ("getAverageAmbientLevel_0", #[], false, m_getAverageAmbientLevel_0), 
        ("setAverageAmbientLevel_1", #["float"], false, m_setAverageAmbientLevel_1), 
        ("getImageColorResults_0", #[], false, m_getImageColorResults_0), 
        ("setImageColorResults_1", #["ImageColorResults"], false, m_setImageColorResults_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageAnalysisResults


