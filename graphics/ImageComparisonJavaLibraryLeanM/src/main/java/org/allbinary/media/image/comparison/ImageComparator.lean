-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageComparator

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageComparisonInfo : JV := (JR.arg jargs 0)
    let mut l_point : JV := (JR.arg jargs 1)
    let mut l_isCollsionWithAvoidRectangles : JV := (<- JR.call (<- JR.getField this "imageComparatorConstraintsInterface") "isCollisionWithAvoidRectangles_1" #[l_point])
    if JR.truth (JR.not l_isCollsionWithAvoidRectangles) then
        let mut l_rgb1 : JV := (JR.asI (<- JR.call (<- JR.aget (<- JR.call l_imageComparisonInfo "getBufferedImages_0" #[]) (JV.int 0)) "getRGB_2" #[(<- JR.call l_point "getX_0" #[]), (<- JR.call l_point "getY_0" #[])]))
        let mut l_rgb2 : JV := (JR.asI (<- JR.call (<- JR.aget (<- JR.call l_imageComparisonInfo "getBufferedImages_0" #[]) (JV.int 1)) "getRGB_2" #[(<- JR.call l_point "getX_0" #[]), (<- JR.call l_point "getY_0" #[])]))
        let mut l_automaticCacheInterface : JV := (<- JR.callStatic "ColorCacheFactory" "getInstance_0" #[])
        let mut l_colorInteger : JV := (<- JR.callStatic "Integer" "valueOf_1" #[l_rgb1])
        let mut l_colorCacheable : JV := (<- JR.call l_automaticCacheInterface "get_1" #[l_colorInteger])
        let mut l_color : JV := (<- JR.call l_colorCacheable "getColor_0" #[])
        let mut l_colorInteger2 : JV := (<- JR.callStatic "Integer" "valueOf_1" #[l_rgb2])
        let mut l_colorCacheable2 : JV := (<- JR.call l_automaticCacheInterface "get_1" #[l_colorInteger])
        let mut l_color2 : JV := (<- JR.call l_colorCacheable "getColor_0" #[])
        if JR.truth (<- JR.cor (<- JR.call (<- JR.getField this "imageComparatorConstraintsInterface") "isColorAllowed_3" #[(JV.int 0), l_point, l_color]) (do pure (<- JR.call (<- JR.getField this "imageComparatorConstraintsInterface") "isColorAllowed_3" #[(JV.int 1), l_point, l_color2]))) then
            if JR.truth (<- JR.le (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub l_rgb1 l_rgb2)]) (<- JR.call l_imageComparisonInfo "getTolerance_0" #[])) then
                JR.setField l_imageComparisonInfo "pixelsThatMatch" (JR.inc (<- JR.getField l_imageComparisonInfo "pixelsThatMatch"))
                pure ()
            else
                let _ := (<- JR.call l_imageComparisonInfo "add_1" #[(<- JR.callStatic "PixelDeltaFactory" "getInstance_4" #[(<- JR.call l_point "getX_0" #[]), (<- JR.call l_point "getY_0" #[]), l_rgb1, l_rgb2])])
                pure ()
            pure ()
        pure ()
    else
        JR.setField l_imageComparisonInfo "pixelsIgnored" (JR.inc (<- JR.getField l_imageComparisonInfo "pixelsIgnored"))
        pure ()
    pure JV.null


def m_compare_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage1 : JV := (JR.arg jargs 0)
    let mut l_bufferedImage2 : JV := (JR.arg jargs 1)
    let mut l_frameOne : JV := (JR.arg jargs 2)
    let mut l_frameTwo : JV := (JR.arg jargs 3)
    let mut l_tolerance : JV := (JR.asI (JR.arg jargs 4))
    return (<- JR.call this "compare_6" #[l_bufferedImage1, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])


def m_compare_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage1 : JV := (JR.arg jargs 0)
    let mut l_bufferedImage2 : JV := (JR.arg jargs 1)
    let mut l_frameOne : JV := (JR.arg jargs 2)
    let mut l_frameTwo : JV := (JR.arg jargs 3)
    let mut l_tolerance : JV := (JR.asI (JR.arg jargs 4))
    let mut l_name : JV := (JR.arg jargs 5)
    if JR.truth (<- JR.cor (<- JR.eq l_bufferedImage1 JV.null) (do pure (<- JR.eq l_bufferedImage2 JV.null))) then
        throw (<- JR.new "Exception" #[(JV.str "Input images must not be null.")])
    let mut l_imageComparisonInfo : JV := (<- JR.new "ImageComparisonResult" #[l_name, l_bufferedImage1, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance])
    if true then
        let mut l_indexY : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_indexY (<- JR.getField l_imageComparisonInfo "imageHeight"))) then break
            if true then
                let mut l_indexX : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_indexX (<- JR.getField l_imageComparisonInfo "imageWidth"))) then break
                    let _ := (<- JR.call this "process_2" #[l_imageComparisonInfo, (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[l_indexX, l_indexY])])
                    if JR.truth (<- JR.gt (<- JR.call (<- JR.call l_imageComparisonInfo "getNonMatchingPixelVector_0" #[]) "size_0" #[]) (<- JR.call (<- JR.getField this "imageComparatorConstraintsInterface") "getMaxNonMatchingPixelDeltas_0" #[])) then
                        break
                    l_indexX := (JR.inc l_indexX)
                    pure ()
                pure ()
            l_indexY := (JR.inc l_indexY)
            pure ()
        pure ()
    return l_imageComparisonInfo


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageComparatorConstraintsInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "imageComparatorConstraintsInterface" l_imageComparatorConstraintsInterface
    pure this

initialize JR.registerClass {
    name := "ImageComparator",
    javaName := "org.allbinary.media.image.comparison.ImageComparator",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageComparatorConstraintsInterface", JV.null)],
    statics := #[],
    methods := #[
        ("process_2", #["ImageComparisonResult", "GPoint"], false, m_process_2), 
        ("compare_5", #["BufferedImage", "BufferedImage", "Long", "Long", "int"], false, m_compare_5), 
        ("compare_6", #["BufferedImage", "BufferedImage", "Long", "Long", "int", "String"], false, m_compare_6), 
        ("jinit_1", #["ImageComparatorConstraintsInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageComparator


