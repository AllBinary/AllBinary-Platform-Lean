-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ChangedPixelsUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ChangedPixelsUtil" "CLEAR_INT_ARRAY" (<- JR.newArray "I" 1 #[(<- JR.mul (JV.int 1800) (JV.int 1600))])
    pure JV.null


def m_generateBufferedImageChacheables_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageComparisonInfo : JV := (JR.arg jargs 0)
    let mut l_bufferedImageCacheables : JV := JV.null
    let mut l_originalBufferedImage : JV := (<- JR.aget (<- JR.call l_imageComparisonInfo "getBufferedImages_0" #[]) (JV.int 0))
    l_bufferedImageCacheables := (<- JR.newArray "L" 1 #[(JV.int 2)])
    let mut l_bufferedImageInfo : JV := (<- JR.callStatic "BufferedImageInfoFactory" "getInstance_3" #[(<- JR.getField l_imageComparisonInfo "imageWidth"), (<- JR.getField l_imageComparisonInfo "imageHeight"), (<- JR.call l_originalBufferedImage "getType_0" #[])])
    let mut l_poolInterface : JV := (<- JR.callStatic "BufferedImagePoolSingleton" "getInstance_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_bufferedImageCacheables))) then break
            let mut l_bufferedImageCacheable : JV := (<- JR.call l_poolInterface "remove_1" #[l_bufferedImageInfo])
            JR.aset l_bufferedImageCacheables l_index l_bufferedImageCacheable
            let _ := (<- JR.call (<- JR.call (<- JR.aget l_bufferedImageCacheables l_index) "getBufferedImage_0" #[]) "setRGB_7" #[(<- JR.getStatic "ChangedPixelsUtil" "START_X"), (<- JR.getStatic "ChangedPixelsUtil" "START_Y"), (<- JR.call l_bufferedImageInfo "getWidth_0" #[]), (<- JR.call l_bufferedImageInfo "getHeight_0" #[]), (<- JR.getStatic "ChangedPixelsUtil" "CLEAR_INT_ARRAY"), (<- JR.getStatic "ChangedPixelsUtil" "OFFSET"), (<- JR.getStatic "ChangedPixelsUtil" "SCAN_SIZE")])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_vector : JV := (<- JR.call l_imageComparisonInfo "getNonMatchingPixelVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_pixelDelta : JV := (<- JR.call l_vector "get_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call l_pixelDelta "getColorDelta_0" #[]) JV.null) then
                let _ := (<- JR.call (<- JR.getStatic "System" "out") "print_1" #[(JV.str "ColorDelta")])
                let _ := (<- JR.callStatic "System" "exit_1" #[(JV.int 0)])
                pure ()
            let _ := (<- JR.call (<- JR.call (<- JR.aget l_bufferedImageCacheables (JV.int 0)) "getBufferedImage_0" #[]) "setRGB_3" #[(<- JR.call (<- JR.call l_pixelDelta "getPoint_0" #[]) "getX_0" #[]), (<- JR.call (<- JR.call l_pixelDelta "getPoint_0" #[]) "getY_0" #[]), (<- JR.call (<- JR.call l_pixelDelta "getColorDelta_0" #[]) "getRgb1_0" #[])])
            let _ := (<- JR.call (<- JR.call (<- JR.aget l_bufferedImageCacheables (JV.int 1)) "getBufferedImage_0" #[]) "setRGB_3" #[(<- JR.call (<- JR.call l_pixelDelta "getPoint_0" #[]) "getX_0" #[]), (<- JR.call (<- JR.call l_pixelDelta "getPoint_0" #[]) "getY_0" #[]), (<- JR.call (<- JR.call l_pixelDelta "getColorDelta_0" #[]) "getRgb2_0" #[])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_bufferedImageCacheables


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ChangedPixelsUtil",
    javaName := "org.allbinary.media.image.comparison.ChangedPixelsUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("START_X", (JR.asI (JV.int 0))), ("START_Y", (JR.asI (JV.int 0))), ("OFFSET", (JR.asI (JV.int 0))), ("SCAN_SIZE", (JR.asI (JV.int 0))), ("CLEAR_INT_ARRAY", JV.null)],
    methods := #[
        ("generateBufferedImageChacheables_1", #["ImageComparisonResult"], true, m_generateBufferedImageChacheables_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ChangedPixelsUtil


