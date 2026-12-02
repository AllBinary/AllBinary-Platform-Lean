-- Generated Code Do Not Modify
-- package org.allbinary.media.image.search
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageComparisonSearch

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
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
    return (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "ImageComparisonInfo: ") (JV.str " Number Of Matching Pixels: ")) (<- JR.getField this "pixelsThatMatch")) (JV.str "\nNumber Of Non-Matching Pixels: ")) (<- JR.call (<- JR.call this "getNonMatchingPixelVector_0" #[]) "size_0" #[])) (JV.str "\nNumber Of Pixels Ignored: ")) (<- JR.getField this "pixelsIgnored")) (JV.str "\nMatching Percentage: ")) (<- JR.call this "getMatchingPercent_0" #[]))


def m_getBufferedImages_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "bufferedImages")


def m_setBufferedImages_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImages : JV := (JR.arg jargs 0)
    JR.setField this "bufferedImages" l_bufferedImages
    pure JV.null


def m_getTolerance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "tolerance"))


def m_setTolerance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tolerance : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "tolerance" (JR.asI l_tolerance)
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_bufferedImage2 : JV := (JR.arg jargs 1)
    let mut l_tolerance : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "nonMatchingPixelVector" (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call this "setBufferedImages_1" #[(<- JR.newArray "L" 1 #[(JV.int 2)])])
    JR.aset (<- JR.call this "getBufferedImages_0" #[]) (JV.int 0) l_bufferedImage
    JR.aset (<- JR.call this "getBufferedImages_0" #[]) (JV.int 1) l_bufferedImage2
    JR.setField this "imageHeight" (JR.asI (<- JR.call l_bufferedImage "getHeight_0" #[]))
    JR.setField this "imageWidth" (JR.asI (<- JR.call l_bufferedImage "getWidth_0" #[]))
    if JR.truth (<- JR.ne (<- JR.call l_bufferedImage "getHeight_0" #[]) (<- JR.call l_bufferedImage2 "getHeight_0" #[])) then
        JR.setField this "isSameHeight" (JV.bool false)
        if JR.truth (<- JR.gt (<- JR.getField this "imageHeight") (<- JR.call l_bufferedImage2 "getHeight_0" #[])) then
            JR.setField this "imageHeight" (JR.asI (<- JR.call l_bufferedImage2 "getHeight_0" #[]))
            pure ()
        pure ()
    else
        JR.setField this "isSameHeight" (JV.bool true)
        pure ()
    if JR.truth (<- JR.ne (<- JR.call l_bufferedImage "getWidth_0" #[]) (<- JR.call l_bufferedImage2 "getWidth_0" #[])) then
        JR.setField this "isSameWidth" (JV.bool false)
        if JR.truth (<- JR.gt (<- JR.getField this "imageWidth") (<- JR.call l_bufferedImage2 "getWidth_0" #[])) then
            JR.setField this "imageWidth" (JR.asI (<- JR.call l_bufferedImage2 "getWidth_0" #[]))
            pure ()
        pure ()
    else
        JR.setField this "isSameWidth" (JV.bool true)
        pure ()
    if JR.truth (<- JR.cor (JR.not (<- JR.getField this "isSameWidth")) (do pure (JR.not (<- JR.getField this "isSameHeight")))) then
        let mut l_imageUtil : JV := (<- JR.callStatic "ImageUtil" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Images were not the same size? Most likely a resolution change."), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "1: ") (<- JR.call l_imageUtil "toString_1" #[l_bufferedImage])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "2: ") (<- JR.call l_imageUtil "toString_1" #[l_bufferedImage2])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "ImageComparisonSearch",
    javaName := "org.allbinary.media.image.search.ImageComparisonSearch",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("isSameHeight", (JV.bool false)), ("isSameWidth", (JV.bool false)), ("pixelsThatMatch", (JV.int 0)), ("pixelsIgnored", (JV.int 0)), ("imageHeight", (JV.int 0)), ("imageWidth", (JV.int 0)), ("tolerance", (JV.int 0)), ("nonMatchingPixelVector", JV.null), ("bufferedImages", JV.null), ("matchingPercent", (JV.float 0.0))],
    statics := #[],
    methods := #[
        ("getMatchingPercent_0", #[], false, m_getMatchingPercent_0), 
        ("add_1", #["PixelDelta"], false, m_add_1), 
        ("getNonMatchingPixelVector_0", #[], false, m_getNonMatchingPixelVector_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("getBufferedImages_0", #[], false, m_getBufferedImages_0), 
        ("setBufferedImages_1", #["BufferedImageArr"], false, m_setBufferedImages_1), 
        ("getTolerance_0", #[], false, m_getTolerance_0), 
        ("setTolerance_1", #["int"], false, m_setTolerance_1), 
        ("jinit_3", #["BufferedImage", "BufferedImage", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageComparisonSearch


