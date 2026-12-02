-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageComparisonResult

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "bufferedImages" (<- JR.newArray "L" 1 #[(JV.int 2)])
    JR.setField this "matchingPercent" (JR.asF (JR.toF (JV.int (-1))))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getMatchingPercent_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "matchingPercent") (JR.toF (JV.int (-1)))) then
        JR.setField this "matchingPercent" (JR.asF (<- JR.div (JR.toF (<- JR.getField this "pixelsThatMatch")) (JR.toF ((<- JR.mul (<- JR.getField this "imageWidth") (<- JR.getField this "imageHeight"))))))
        pure ()
    return (JR.asF (<- JR.getField this "matchingPercent"))


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pixel : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "nonMatchingPixelVector") "add_1" #[l_pixel])
    pure JV.null


def m_getNonMatchingPixelVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "nonMatchingPixelVector")


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "ImageComparisonInfo: ")]) "append_1" #[(<- JR.getField this "name")]) "append_1" #[(JV.str " Number Of Matching Pixels: ")]) "appendint_1" #[(<- JR.getField this "pixelsThatMatch")]) "append_1" #[(JV.str "\nNumber Of Non-Matching Pixels: ")]) "appendint_1" #[(<- JR.call (<- JR.call this "getNonMatchingPixelVector_0" #[]) "size_0" #[])]) "append_1" #[(JV.str "\nNumber Of Pixels Ignored: ")]) "appendint_1" #[(<- JR.getField this "pixelsIgnored")]) "append_1" #[(JV.str "\nMatching Percentage: ")]) "appendfloat_1" #[(<- JR.call this "getMatchingPercent_0" #[])]) "toString_0" #[])


def m_getBufferedImages_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "bufferedImages")


def m_getTolerance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "tolerance"))


def m_setTolerance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tolerance : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "tolerance" (JR.asI l_tolerance)
    pure JV.null


def m_getFrameOne_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "frameOne")


def m_getFrameTwo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "frameTwo")


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_bufferedImage : JV := (JR.arg jargs 1)
    let mut l_bufferedImage2 : JV := (JR.arg jargs 2)
    let mut l_frameOne : JV := (JR.arg jargs 3)
    let mut l_frameTwo : JV := (JR.arg jargs 4)
    let mut l_tolerance : JV := (JR.asI (JR.arg jargs 5))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    JR.setField this "nonMatchingPixelVector" (<- JR.new "BasicArrayListD" #[])
    JR.aset (<- JR.getField this "bufferedImages") (JV.int 0) l_bufferedImage
    JR.aset (<- JR.getField this "bufferedImages") (JV.int 1) l_bufferedImage2
    JR.setField this "frameOne" l_frameOne
    JR.setField this "frameTwo" l_frameTwo
    let _ := (<- JR.call this "setTolerance_1" #[(JV.int 0)])
    let mut l_imageHeight : JV := (JR.asI (<- JR.call l_bufferedImage "getHeight_0" #[]))
    let mut l_imageWidth : JV := (JR.asI (<- JR.call l_bufferedImage "getWidth_0" #[]))
    if JR.truth (<- JR.ne (<- JR.call l_bufferedImage "getHeight_0" #[]) (<- JR.call l_bufferedImage2 "getHeight_0" #[])) then
        JR.setField this "isSameHeight" (JV.bool false)
        if JR.truth (<- JR.gt l_imageHeight (<- JR.call l_bufferedImage2 "getHeight_0" #[])) then
            l_imageHeight := (JR.asI (<- JR.call l_bufferedImage2 "getHeight_0" #[]))
            pure ()
        pure ()
    else
        JR.setField this "isSameHeight" (JV.bool true)
        pure ()
    if JR.truth (<- JR.ne (<- JR.call l_bufferedImage "getWidth_0" #[]) (<- JR.call l_bufferedImage2 "getWidth_0" #[])) then
        JR.setField this "isSameWidth" (JV.bool false)
        if JR.truth (<- JR.gt l_imageWidth (<- JR.call l_bufferedImage2 "getWidth_0" #[])) then
            l_imageWidth := (JR.asI (<- JR.call l_bufferedImage2 "getWidth_0" #[]))
            pure ()
        pure ()
    else
        JR.setField this "isSameWidth" (JV.bool true)
        pure ()
    JR.setField this "imageWidth" (JR.asI l_imageWidth)
    JR.setField this "imageHeight" (JR.asI l_imageHeight)
    if JR.truth (<- JR.cor (JR.not (<- JR.getField this "isSameWidth")) (do pure (JR.not (<- JR.getField this "isSameHeight")))) then
        let mut l_imageUtil : JV := (<- JR.callStatic "ImageUtil" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Images were not the same size? Most likely a resolution change."), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "1: ") (<- JR.call l_imageUtil "toString_1" #[l_bufferedImage])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "2: ") (<- JR.call l_imageUtil "toString_1" #[l_bufferedImage2])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "ImageComparisonResult",
    javaName := "org.allbinary.media.image.comparison.ImageComparisonResult",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("bufferedImages", JV.null), ("name", JV.null), ("isSameHeight", (JV.bool false)), ("isSameWidth", (JV.bool false)), ("imageHeight", (JV.int 0)), ("imageWidth", (JV.int 0)), ("nonMatchingPixelVector", JV.null), ("frameOne", JV.null), ("frameTwo", JV.null), ("pixelsThatMatch", (JV.int 0)), ("pixelsIgnored", (JV.int 0)), ("tolerance", (JV.int 0)), ("matchingPercent", (JV.float 0.0))],
    statics := #[],
    methods := #[
        ("getMatchingPercent_0", #[], false, m_getMatchingPercent_0), 
        ("add_1", #["PixelDelta"], false, m_add_1), 
        ("getNonMatchingPixelVector_0", #[], false, m_getNonMatchingPixelVector_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("getBufferedImages_0", #[], false, m_getBufferedImages_0), 
        ("getTolerance_0", #[], false, m_getTolerance_0), 
        ("setTolerance_1", #["int"], false, m_setTolerance_1), 
        ("getFrameOne_0", #[], false, m_getFrameOne_0), 
        ("getFrameTwo_0", #[], false, m_getFrameTwo_0), 
        ("jinit_6", #["String", "BufferedImage", "BufferedImage", "Long", "Long", "int"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageComparisonResult


