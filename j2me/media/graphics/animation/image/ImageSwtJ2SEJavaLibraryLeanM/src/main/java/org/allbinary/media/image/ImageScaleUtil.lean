-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageScaleUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "imageCopyUtil" (<- JR.callStatic "ImageCopyUtil" "getInstance_0" #[])
    JR.setField this "gameFeatureFactory" (<- JR.callStatic "GameFeatureFactory" "getInstance_0" #[])
    JR.setField this "features" (<- JR.callStatic "Features" "getInstance_0" #[])
    JR.setField this "NO_COPY" (JV.str "SWT should not copy images after initial loading as the alpha is not honored")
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
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "features") "isFeature_1" #[(<- JR.getField (<- JR.getField this "gameFeatureFactory") "POST_IMAGE_LOADING_MODIFICATION")])) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField this "NO_COPY"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        return l_originalImage
    let mut l_width : JV := (JR.asI (<- JR.call l_originalImage "getWidth_0" #[]))
    let mut l_height : JV := (JR.asI (<- JR.call l_originalImage "getHeight_0" #[]))
    let mut l_scaleX : JV := (JR.asF (<- JR.div l_scaleNominatorX l_scaleDenominatorX))
    let mut l_scaleY : JV := (JR.asF (<- JR.div l_scaleNominatorY l_scaleDenominatorY))
    let mut l_scaledImage : JV := (<- JR.call (<- JR.getField this "imageCopyUtil") "createImageWH_4" #[l_originalImage, (JR.toI ((<- JR.mul l_scaleX (JR.toF l_width)))), (JR.toI ((<- JR.mul l_scaleY (JR.toF l_height)))), l_mutable])
    return l_scaledImage


def m_scale2_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_originalImageArray : JV := (JR.arg jargs 1)
    let mut l_ximageToShowArray : JV := (JR.arg jargs 2)
    let mut l_unused : JV := (JR.asI (JR.arg jargs 3))
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 4))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 5))
    let mut l_maxScaleX : JV := (JR.asF (JR.arg jargs 6))
    let mut l_maxScaleY : JV := (JR.asF (JR.arg jargs 7))
    let _ := (<- JR.call this "scale_9" #[l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY, (JV.bool true)])
    pure JV.null


def m_scale_9 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_originalImageArray : JV := (JR.arg jargs 1)
    let mut l_ximageToShowArray : JV := (JR.arg jargs 2)
    let mut l_unused : JV := (JR.asI (JR.arg jargs 3))
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 4))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 5))
    let mut l_maxScaleX : JV := (JR.asF (JR.arg jargs 6))
    let mut l_maxScaleY : JV := (JR.asF (JR.arg jargs 7))
    let mut l_mutable : JV := (JR.arg jargs 8)
    let mut l_width : JV := (JR.asI (<- JR.call l_originalImage "getWidth_0" #[]))
    let mut l_height : JV := (JR.asI (<- JR.call l_originalImage "getHeight_0" #[]))
    let mut l_scaledImage : JV := (<- JR.call (<- JR.getField this "imageCopyUtil") "createImageWH_4" #[l_originalImage, (JR.toI ((<- JR.mul l_scaleX (JR.toF l_width)))), (JR.toI ((<- JR.mul l_scaleY (JR.toF l_height)))), l_mutable])
    JR.aset l_originalImageArray (JV.int 0) l_scaledImage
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
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("imageCopyUtil", JV.null), ("gameFeatureFactory", JV.null), ("features", JV.null), ("NO_COPY", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("createImage2_7", #["ImageCache", "J_javax_microedition_lcdui_Image", "float", "float", "float", "float", "boolean"], false, m_createImage2_7), 
        ("createImage3_8", #["ImageCache", "J_javax_microedition_lcdui_Image", "float", "float", "float", "float", "boolean", "boolean"], false, m_createImage3_8), 
        ("scale2_8", #["J_javax_microedition_lcdui_Image", "ImageArr", "ImageArr", "int", "float", "float", "float", "float"], false, m_scale2_8), 
        ("scale_9", #["J_javax_microedition_lcdui_Image", "ImageArr", "ImageArr", "int", "float", "float", "float", "float", "boolean"], false, m_scale_9), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageScaleUtil


