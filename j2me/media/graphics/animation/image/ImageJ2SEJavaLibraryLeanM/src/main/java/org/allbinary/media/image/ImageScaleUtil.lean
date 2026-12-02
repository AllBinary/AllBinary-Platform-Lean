-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageScaleUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "imageUtil" (<- JR.callStatic "ImageUtil" "getInstance_0" #[])
    JR.setField this "imageJ2SEUtil" (<- JR.callStatic "ImageJ2SEUtil" "getInstance_0" #[])
    JR.setField this "imageCreationUtil" (<- JR.callStatic "ImageCreationUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageScaleUtil" "instance" (<- JR.new "ImageScaleUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageScaleUtil" "instance")


def m_createImage2_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_originalImage : JV := (JR.arg jargs 1)
    let mut l_scaleNominatorX : JV := (JR.asF (JR.arg jargs 2))
    let mut l_scaleDenominatorX : JV := (JR.asF (JR.arg jargs 3))
    let mut l_scaleNominatorY : JV := (JR.asF (JR.arg jargs 4))
    let mut l_scaleDenominatorY : JV := (JR.asF (JR.arg jargs 5))
    let mut l_cached : JV := (JR.arg jargs 6)
    return (<- JR.call this "createImage3_8" #[l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, (JV.bool true)])


def m_createImage3_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_originalImage : JV := (JR.arg jargs 1)
    let mut l_scaleNominatorX : JV := (JR.asF (JR.arg jargs 2))
    let mut l_scaleDenominatorX : JV := (JR.asF (JR.arg jargs 3))
    let mut l_scaleNominatorY : JV := (JR.asF (JR.arg jargs 4))
    let mut l_scaleDenominatorY : JV := (JR.asF (JR.arg jargs 5))
    let mut l_cached : JV := (JR.arg jargs 6)
    let mut l_mutable : JV := (JR.arg jargs 7)
    let mut l_width : JV := (JR.asI (<- JR.call l_originalImage "getWidth_0" #[]))
    let mut l_height : JV := (JR.asI (<- JR.call l_originalImage "getHeight_0" #[]))
    let mut l_scaleX : JV := (JR.asF (<- JR.div l_scaleNominatorX l_scaleDenominatorX))
    let mut l_scaleY : JV := (JR.asF (<- JR.div l_scaleNominatorY l_scaleDenominatorY))
    let mut l_image : JV := JV.null
    if JR.truth l_cached then
        l_image := (<- JR.call l_imageCache "get_3" #[(<- JR.call (<- JR.callInherited this "ImageScaleUtil" "getClass_0" #[]) "getName_0" #[]), (JR.toI ((<- JR.mul (JR.toF l_width) l_scaleX))), (JR.toI ((<- JR.mul (JR.toF l_height) l_scaleY)))])
        pure ()
    else
        l_image := (<- JR.call l_imageCache "get_3" #[(JV.str "createImage"), (JR.toI ((<- JR.mul (JR.toF l_width) l_scaleX))), (JR.toI ((<- JR.mul (JR.toF l_height) l_scaleY)))])
        pure ()
    let _ := (<- JR.call this "scale_5" #[l_originalImage, l_image, l_scaleX, l_scaleY, (JV.bool true)])
    return l_image


def m_scale2_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_originalImageArray : JV := (JR.arg jargs 1)
    let mut l_ximageToShowArray : JV := (JR.arg jargs 2)
    let mut l_unused : JV := (JR.asI (JR.arg jargs 3))
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 4))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 5))
    let mut l_maxScaleX : JV := (JR.asF (JR.arg jargs 6))
    let mut l_maxScaleY : JV := (JR.asF (JR.arg jargs 7))
    if JR.truth (<- JR.cor (<- JR.gt (<- JR.mul l_maxScaleX (JR.toF (<- JR.call l_originalImage "getWidth_0" #[]))) (JR.toF (<- JR.call (<- JR.aget l_originalImageArray (JV.int 0)) "getWidth_0" #[]))) (do pure (<- JR.gt (<- JR.mul l_maxScaleY (JR.toF (<- JR.call l_originalImage "getHeight_0" #[]))) (JR.toF (<- JR.call (<- JR.aget l_originalImageArray (JV.int 0)) "getHeight_0" #[]))))) then
        JR.aset l_originalImageArray (JV.int 0) (<- JR.call (<- JR.getField this "imageCreationUtil") "createImage_4" #[(<- JR.call l_originalImage "getWidth_0" #[]), (<- JR.call l_originalImage "getHeight_0" #[]), l_maxScaleX, l_maxScaleY])
        pure ()
    let _ := (<- JR.call this "scale_5" #[l_originalImage, (<- JR.aget l_originalImageArray (JV.int 0)), l_scaleX, l_scaleY, (JV.bool false)])
    pure JV.null


def m_scale_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_newMaxSizeImage : JV := (JR.arg jargs 1)
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 2))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 3))
    let mut l_clear : JV := (JR.arg jargs 4)
    let mut l_bufferedImage : JV := (<- JR.call (<- JR.getField this "imageUtil") "getBufferedImage_1" #[l_originalImage])
    let mut l_newBufferedImage : JV := (<- JR.call (<- JR.getField this "imageUtil") "getBufferedImage_1" #[l_newMaxSizeImage])
    let mut l_at : JV := (<- JR.callStatic "AffineTransform" "getScaleInstance_2" #[l_scaleX, l_scaleY])
    let mut l_g : JV := (<- JR.call l_newBufferedImage "createGraphics_0" #[])
    if JR.truth l_clear then
        let _ := (<- JR.call l_g "setBackground_1" #[(<- JR.getField (<- JR.getField this "imageJ2SEUtil") "TRANSPARENT_COLOR")])
        let _ := (<- JR.call l_g "clearRect_4" #[(JV.int 0), (JV.int 0), (<- JR.call l_newBufferedImage "getWidth_0" #[]), (<- JR.call l_newBufferedImage "getHeight_0" #[])])
        pure ()
    let _ := (<- JR.call l_g "drawRenderedImage_2" #[l_bufferedImage, l_at])
    let _ := (<- JR.call l_g "dispose_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageScaleUtil",
    javaName := "org.allbinary.media.image.ImageScaleUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageUtil", JV.null), ("imageJ2SEUtil", JV.null), ("imageCreationUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("createImage2_7", #["ImageCache", "Image", "float", "float", "float", "float", "boolean"], false, m_createImage2_7), 
        ("createImage3_8", #["ImageCache", "Image", "float", "float", "float", "float", "boolean", "boolean"], false, m_createImage3_8), 
        ("scale2_8", #["Image", "ImageArr", "ImageArr", "int", "float", "float", "float", "float"], false, m_scale2_8), 
        ("scale_5", #["Image", "Image", "float", "float", "boolean"], false, m_scale_5), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageScaleUtil


