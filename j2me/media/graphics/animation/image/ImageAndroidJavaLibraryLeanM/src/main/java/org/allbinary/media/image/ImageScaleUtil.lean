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
    JR.setField this "anchor" (JR.asI (<- JR.getStatic "Anchor" "TOP_LEFT"))
    JR.setField this "imageBasicArrayList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "scaledImageBasicArrayList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "scaleXBasicArrayList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "scaleYBasicArrayList" (<- JR.new "BasicArrayListD" #[])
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
    let mut l_scaleX : JV := (JR.asF (<- JR.div l_scaleNominatorX l_scaleDenominatorX))
    let mut l_scaleY : JV := (JR.asF (<- JR.div l_scaleNominatorY l_scaleDenominatorY))
    return (<- JR.call this "createImage_5" #[l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_cached])


def m_createImage_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_originalImage : JV := (JR.arg jargs 1)
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 2))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 3))
    let mut l_cached : JV := (JR.arg jargs 4)
    let mut l_originalAndroidImage : JV := l_originalImage
    let mut l_originalBitmap : JV := (<- JR.call l_originalAndroidImage "getBitmap_0" #[])
    let mut l_width : JV := (JR.asI (JR.toI ((<- JR.mul (JR.toF (<- JR.call l_originalBitmap "getWidth_0" #[])) l_scaleX))))
    let mut l_height : JV := (JR.asI (JR.toI ((<- JR.mul (JR.toF (<- JR.call l_originalBitmap "getHeight_0" #[])) l_scaleY))))
    let mut l_index : JV := (JR.asI (<- JR.call (<- JR.getField this "imageBasicArrayList") "indexOf_1" #[l_originalImage]))
    let mut l_alreadyAvailable : JV := (JV.bool false)
    if JR.truth (<- JR.ge l_index (JV.int 0)) then
        let mut l_scaleX2Float : JV := (<- JR.call (<- JR.getField this "scaleXBasicArrayList") "get_1" #[l_index])
        let mut l_scaleX2 : JV := (JR.asF (<- JR.call l_scaleX2Float "floatValue_0" #[]))
        let mut l_scaleY2Float : JV := (<- JR.call (<- JR.getField this "scaleYBasicArrayList") "get_1" #[l_index])
        let mut l_scaleY2 : JV := (JR.asF (<- JR.call l_scaleY2Float "floatValue_0" #[]))
        if JR.truth (<- JR.cand (<- JR.eq l_scaleX2 l_scaleX) (do pure (<- JR.eq l_scaleY2 l_scaleY))) then
            l_alreadyAvailable := (JV.bool true)
            pure ()
        pure ()
    if JR.truth l_alreadyAvailable then
        return (<- JR.call (<- JR.getField this "scaledImageBasicArrayList") "get_1" #[l_index])
    else
        let mut l_scaledImage : JV := (<- JR.call this "getScaledImage_7" #[l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_width, l_height, l_cached])
        let _ := (<- JR.call (<- JR.getField this "imageBasicArrayList") "add_1" #[l_originalImage])
        let _ := (<- JR.call (<- JR.getField this "scaledImageBasicArrayList") "add_1" #[l_scaledImage])
        let _ := (<- JR.call (<- JR.getField this "scaleXBasicArrayList") "add_1" #[l_scaleX])
        let _ := (<- JR.call (<- JR.getField this "scaleYBasicArrayList") "add_1" #[l_scaleY])
        return l_scaledImage
    pure JV.null


def m_getScaledImage_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_originalImage : JV := (JR.arg jargs 1)
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 2))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 3))
    let mut l_width : JV := (JR.asI (JR.arg jargs 4))
    let mut l_height : JV := (JR.asI (JR.arg jargs 5))
    let mut l_cached : JV := (JR.arg jargs 6)
    let mut l_image : JV := (<- JR.getStatic "NullImage" "NULL_IMAGE")
    if JR.truth l_cached then
        l_image := (<- JR.call l_imageCache "get_3" #[(<- JR.call (<- JR.callInherited this "ImageScaleUtil" "getClass_0" #[]) "getName_0" #[]), l_width, l_height])
        pure ()
    else
        l_image := (<- JR.call l_imageCache "get_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "CREATE_IMAGE"), l_width, l_height])
        pure ()
    if JR.truth (<- JR.call l_image "isMutable_0" #[]) then
        let mut l_matrix : JV := (<- JR.new "Matrix" #[])
        let _ := (<- JR.call this "scale_4" #[l_image, l_matrix, l_scaleX, l_scaleY])
        let _ := (<- JR.call (<- JR.call l_image "getGraphics_0" #[]) "drawImage_4" #[l_originalImage, (JV.int 0), (JV.int 0), (<- JR.getField this "anchor")])
        return l_image
    else
        throw (<- JR.new "Exception" #[(JV.str "Not Mutable")])
    pure JV.null


def m_scale_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_matrix : JV := (JR.arg jargs 1)
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 2))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 3))
    let _ := (<- JR.call l_matrix "setScale_2" #[l_scaleX, l_scaleY])
    let mut l_canvas : JV := (<- JR.call (l_image) "getCanvas_0" #[])
    let _ := (<- JR.call l_canvas "concat_1" #[l_matrix])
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
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("anchor", (JV.int 0)), ("imageBasicArrayList", JV.null), ("scaledImageBasicArrayList", JV.null), ("scaleXBasicArrayList", JV.null), ("scaleYBasicArrayList", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("createImage2_7", #["ImageCache", "Image", "float", "float", "float", "float", "boolean"], false, m_createImage2_7), 
        ("createImage3_8", #["ImageCache", "Image", "float", "float", "float", "float", "boolean", "boolean"], false, m_createImage3_8), 
        ("createImage_5", #["ImageCache", "Image", "float", "float", "boolean"], false, m_createImage_5), 
        ("getScaledImage_7", #["ImageCache", "Image", "float", "float", "int", "int", "boolean"], false, m_getScaledImage_7), 
        ("scale_4", #["Image", "Matrix", "float", "float"], false, m_scale_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageScaleUtil


