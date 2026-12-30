-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageSwtRotationUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "imageUtil" (<- JR.callStatic "ImageUtil" "getInstance_0" #[])
    JR.setField this "gameFeatureFactory" (<- JR.callStatic "GameFeatureFactory" "getInstance_0" #[])
    JR.setField this "features" (<- JR.callStatic "Features" "getInstance_0" #[])
    JR.setField this "NO_COPY" (JV.str "SWT should not copy images after initial loading as the alpha is not honored")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageSwtRotationUtil" "instance" (<- JR.new "ImageSwtRotationUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageSwtRotationUtil" "instance")


def m_getRotatedImage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_totalAngle : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "features") "isFeature_1" #[(<- JR.getField (<- JR.getField this "gameFeatureFactory") "POST_IMAGE_LOADING_MODIFICATION")])) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField this "NO_COPY"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        return l_bufferedImage
    return l_bufferedImage


def m_getRotatedImage2_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_newBufferedImage : JV := (JR.arg jargs 1)
    let mut l_gc : JV := (JR.arg jargs 2)
    let mut l_angle : JV := (JR.asF (JR.arg jargs 3))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "features") "isFeature_1" #[(<- JR.getField (<- JR.getField this "gameFeatureFactory") "POST_IMAGE_LOADING_MODIFICATION")])) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField this "NO_COPY"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        return l_bufferedImage
    return l_bufferedImage


def m_rotateImage_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalSwtImage : JV := (JR.arg jargs 0)
    let mut l_newSwtImage : JV := (JR.arg jargs 1)
    let mut l_gc : JV := (JR.arg jargs 2)
    let mut l_totalAngle : JV := (JR.asI (JR.arg jargs 3))
    return (<- JR.call this "getRotatedImage2_4" #[l_originalSwtImage, l_newSwtImage, l_gc, l_totalAngle])


def m_getRotatedImageSWT_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_newSwtImage : JV := (JR.arg jargs 1)
    let mut l_gc : JV := (JR.arg jargs 2)
    let mut l_totalAngle : JV := (JR.asI (JR.arg jargs 3))
    return (<- JR.call this "getRotatedImage2_4" #[l_bufferedImage, l_newSwtImage, l_gc, l_totalAngle])


def m_getRotatedImages_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_numberOfFrames : JV := (JR.asI (JR.arg jargs 1))
    let mut l_totalAngle : JV := (JR.asI (JR.arg jargs 2))
    let mut l_bufferedImageArray : JV := (<- JR.newArray "L" 1 #[l_numberOfFrames])
    let mut l_angle : JV := (JR.asI (JV.int 0))
    let mut l_size : JV := (JR.asI (<- JR.alen l_bufferedImageArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_angle := (JR.asI (<- JR.mul ((<- JR.div l_totalAngle l_size)) l_index))
            JR.aset l_bufferedImageArray l_index (<- JR.call this "getRotatedImage_2" #[l_bufferedImage, l_angle])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_bufferedImageArray


def m_createSpriteImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImageArray : JV := (JR.arg jargs 0)
    let mut l_columns : JV := (JR.asI (JV.int 9))
    let mut l_rows : JV := (JR.asI (JV.int 0))
    let mut l_size : JV := (JR.asI (<- JR.alen l_bufferedImageArray))
    if JR.truth (<- JR.lt l_size l_columns) then
        l_columns := (JR.asI l_size)
        pure ()
    l_rows := (JR.asI ((<- JR.div l_size l_columns)))
    if JR.truth (<- JR.ne (<- JR.rem l_size l_columns) (JV.int 0)) then
        l_rows := (JR.inc l_rows)
        pure ()
    let mut l_firstBufferedImage : JV := (<- JR.aget l_bufferedImageArray (JV.int 0))
    let mut l_imageData : JV := (<- JR.call l_firstBufferedImage "getImageData_0" #[])
    let mut l_bufferedImage : JV := (<- JR.call (<- JR.getField this "imageUtil") "create_2" #[(<- JR.mul (<- JR.getField l_imageData "width") l_columns), (<- JR.mul (<- JR.getField l_imageData "height") l_rows)])
    let mut l_gc : JV := (<- JR.new "GC" #[l_bufferedImage])
    let _ := (<- JR.call l_gc "setAntialias_1" #[(<- JR.getStatic "SWT" "ON")])
    let _ := (<- JR.call l_gc "setInterpolation_1" #[(<- JR.getStatic "SWT" "HIGH")])
    let mut l_columnIndex : JV := (JR.asI (JV.int 0))
    let mut l_rowIndex : JV := (JR.asI (JV.int 0))
    let mut l_nextBufferedImage : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            if JR.truth (<- JR.cand (<- JR.ne (<- JR.div l_index (JV.int 9)) (JV.int 0)) (do pure (<- JR.eq (<- JR.rem l_index (JV.int 9)) (JV.int 0)))) then
                l_rowIndex := (JR.inc l_rowIndex)
                l_columnIndex := (JR.asI (JV.int 0))
                pure ()
            l_nextBufferedImage := (<- JR.aget l_bufferedImageArray l_index)
            l_imageData := (<- JR.call l_nextBufferedImage "getImageData_0" #[])
            let _ := (<- JR.call l_gc "drawImage_9" #[l_bufferedImage, (JV.int 0), (JV.int 0), (<- JR.getField (<- JR.call l_bufferedImage "getBounds_0" #[]) "width"), (<- JR.getField (<- JR.call l_bufferedImage "getBounds_0" #[]) "height"), (<- JR.mul (<- JR.getField l_imageData "width") l_columnIndex), (<- JR.mul (<- JR.getField l_imageData "height") l_rowIndex), (<- JR.getField l_imageData "width"), (<- JR.getField l_imageData "height")])
            l_columnIndex := (JR.inc l_columnIndex)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_gc "dispose_0" #[])
    return l_bufferedImage


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageSwtRotationUtil",
    javaName := "org.allbinary.media.image.ImageSwtRotationUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("imageUtil", JV.null), ("gameFeatureFactory", JV.null), ("features", JV.null), ("NO_COPY", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getRotatedImage_2", #["J_org_eclipse_swt_graphics_Image", "int"], false, m_getRotatedImage_2), 
        ("getRotatedImage2_4", #["J_org_eclipse_swt_graphics_Image", "J_org_eclipse_swt_graphics_Image", "GC", "float"], false, m_getRotatedImage2_4), 
        ("rotateImage_4", #["J_org_eclipse_swt_graphics_Image", "J_org_eclipse_swt_graphics_Image", "GC", "int"], false, m_rotateImage_4), 
        ("getRotatedImageSWT_4", #["J_org_eclipse_swt_graphics_Image", "J_org_eclipse_swt_graphics_Image", "GC", "int"], false, m_getRotatedImageSWT_4), 
        ("getRotatedImages_3", #["J_org_eclipse_swt_graphics_Image", "int", "int"], false, m_getRotatedImages_3), 
        ("createSpriteImage_1", #["ImageArr"], false, m_createSpriteImage_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageSwtRotationUtil


