-- Generated Code Do Not Modify
-- package org.allbinary.media.image.analysis
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageAnalysis

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageAnalysis" "instance" (<- JR.new "ImageAnalysis" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageAnalysis" "instance")


def m_process_2_BufferedImageArr_ColorRangeInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImageArray : JV := (JR.arg jargs 0)
    let mut l_colorRangeInterface : JV := (JR.arg jargs 1)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START") (<- JR.call l_colorRangeInterface "toString_0" #[])), this, (<- JR.getField l_commonStrings "PROCESS")])
    let mut l_imageAnalysisResultsArray : JV := (<- JR.newArray "L" 1 #[(<- JR.alen l_bufferedImageArray)])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_bufferedImageArray))) then break
            JR.aset l_imageAnalysisResultsArray l_index (<- JR.callStatic "ImageAnalysis" "process_2" #[(<- JR.aget l_bufferedImageArray l_index), l_colorRangeInterface])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_imageAnalysisResultsArray


def m_process_2_BufferedImage_ColorRangeInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_colorRangeInterface : JV := (JR.arg jargs 1)
    let mut l_imageAnalysisResults : JV := (<- JR.new "ImageAnalysisResults" #[])
    let mut l_redTotal : JV := (JR.asJ (JV.long 0))
    let mut l_greenTotal : JV := (JR.asJ (JV.long 0))
    let mut l_blueTotal : JV := (JR.asJ (JV.long 0))
    if true then
        let mut l_indexY : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_indexY (<- JR.call l_bufferedImage "getHeight_0" #[]))) then break
            if true then
                let mut l_indexX : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_indexX (<- JR.call l_bufferedImage "getWidth_0" #[]))) then break
                    let mut l_keyInteger : JV := (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call l_bufferedImage "getRGB_2" #[l_indexX, l_indexY])])
                    let mut l_colorCacheable : JV := (<- JR.call (<- JR.callStatic "ColorCacheFactory" "getInstance_0" #[]) "get_1" #[l_keyInteger])
                    let mut l_color : JV := (<- JR.call l_colorCacheable "getColor_0" #[])
                    let _ := (<- JR.callStatic "ImageAnalysis" "processColorRangeResults_3" #[l_imageAnalysisResults, l_colorRangeInterface, l_color])
                    let _ := (<- JR.callStatic "ImageAnalysis" "processImageColorResults_3" #[(<- JR.call l_imageAnalysisResults "getImageColorResults_0" #[]), l_colorRangeInterface, l_color])
                    l_redTotal := (JR.castLike l_redTotal (<- JR.add l_redTotal (JR.toJ (<- JR.call l_color "getRed_0" #[]))))
                    l_greenTotal := (JR.castLike l_greenTotal (<- JR.add l_greenTotal (JR.toJ (<- JR.call l_color "getGreen_0" #[]))))
                    l_blueTotal := (JR.castLike l_blueTotal (<- JR.add l_blueTotal (JR.toJ (<- JR.call l_color "getBlue_0" #[]))))
                    l_indexX := (JR.inc l_indexX)
                    pure ()
                pure ()
            l_indexY := (JR.inc l_indexY)
            pure ()
        pure ()
    let mut l_totalPixels : JV := (JR.asJ (<- JR.call (<- JR.call l_imageAnalysisResults "getImageColorRangeResults_0" #[]) "getTotalPixelsChecked_0" #[]))
    let mut l_colorAverage : JV := (<- JR.call (<- JR.call l_imageAnalysisResults "getImageColorResults_0" #[]) "getColorAverage_0" #[])
    let _ := (<- JR.call l_colorAverage "setAvgRed_1" #[(<- JR.div (JR.toF l_redTotal) (JR.toF l_totalPixels))])
    let _ := (<- JR.call l_colorAverage "setAvgGreen_1" #[(<- JR.div (JR.toF l_greenTotal) (JR.toF l_totalPixels))])
    let _ := (<- JR.call l_colorAverage "setAvgBlue_1" #[(<- JR.div (JR.toF l_blueTotal) (JR.toF l_totalPixels))])
    return l_imageAnalysisResults


def m_processColorRangeResults_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageAnalysisResults : JV := (JR.arg jargs 0)
    let mut l_colorRangeInterface : JV := (JR.arg jargs 1)
    let mut l_color : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.call l_colorRangeInterface "isInRange_1" #[l_color]) then
        let _ := (<- JR.call (<- JR.call l_imageAnalysisResults "getImageColorRangeResults_0" #[]) "addMatchingPixelsChecked_0" #[])
        pure ()
    else
        pure ()
    let _ := (<- JR.call (<- JR.call l_imageAnalysisResults "getImageColorRangeResults_0" #[]) "addTotalPixelsChecked_0" #[])
    pure JV.null


def m_processImageColorResults_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageColorResults : JV := (JR.arg jargs 0)
    let mut l_colorRangeInterface : JV := (JR.arg jargs 1)
    let mut l_color : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.lt (<- JR.call l_color "getRed_0" #[]) (<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "getMinRed_0" #[])) then
        let _ := (<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "setMinRed_1" #[(<- JR.call l_color "getRed_0" #[])])
        pure ()
    if JR.truth (<- JR.lt (<- JR.call l_color "getGreen_0" #[]) (<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "getMinGreen_0" #[])) then
        let _ := (<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "setMinGreen_1" #[(<- JR.call l_color "getGreen_0" #[])])
        pure ()
    if JR.truth (<- JR.lt (<- JR.call l_color "getBlue_0" #[]) (<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "getMinBlue_0" #[])) then
        let _ := (<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "setMinBlue_1" #[(<- JR.call l_color "getBlue_0" #[])])
        pure ()
    if JR.truth (<- JR.gt (<- JR.call l_color "getRed_0" #[]) (<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "getMaxRed_0" #[])) then
        let _ := (<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "setMaxRed_1" #[(<- JR.call l_color "getRed_0" #[])])
        pure ()
    if JR.truth (<- JR.gt (<- JR.call l_color "getGreen_0" #[]) (<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "getMaxGreen_0" #[])) then
        let _ := (<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "setMaxGreen_1" #[(<- JR.call l_color "getGreen_0" #[])])
        pure ()
    if JR.truth (<- JR.gt (<- JR.call l_color "getBlue_0" #[]) (<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "getMaxBlue_0" #[])) then
        let _ := (<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "setMaxBlue_1" #[(<- JR.call l_color "getBlue_0" #[])])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageAnalysis",
    javaName := "org.allbinary.media.image.analysis.ImageAnalysis",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("process_2", #["BufferedImageArr", "ColorRangeInterface"], false, m_process_2_BufferedImageArr_ColorRangeInterface), 
        ("process_2", #["BufferedImage", "ColorRangeInterface"], true, m_process_2_BufferedImage_ColorRangeInterface), 
        ("processColorRangeResults_3", #["ImageAnalysisResults", "ColorRangeInterface", "Color"], true, m_processColorRangeResults_3), 
        ("processImageColorResults_3", #["ImageColorResults", "ColorRangeInterface", "Color"], true, m_processImageColorResults_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageAnalysis


