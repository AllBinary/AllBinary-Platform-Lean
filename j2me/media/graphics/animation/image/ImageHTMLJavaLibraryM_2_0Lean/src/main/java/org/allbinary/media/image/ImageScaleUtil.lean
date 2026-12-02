-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageScaleUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "playnUtil" (<- JR.callStatic "HTMLPlaynUtil" "getInstance_0" #[])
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
    return (<- JR.call this "createImageInternal_3" #[l_originalImage, l_scaleX, l_scaleY])


def m_createImageInternal_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 1))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 2))
    let mut l_image : JV := (<- JR.call (<- JR.callStatic "ImageCreationUtil" "getInstance_0" #[]) "createImageWH_2" #[(JR.toI ((<- JR.mul (JR.toF (<- JR.call l_originalImage "getWidth_0" #[])) l_scaleX))), (JR.toI ((<- JR.mul (JR.toF (<- JR.call l_originalImage "getHeight_0" #[])) l_scaleY)))])
    if JR.truth (<- JR.call l_image "isMutable_0" #[]) then
        let mut l_originalPlayNImage : JV := JV.null
        if JR.truth (<- JR.call l_originalImage "isMutable_0" #[]) then
            let mut l_originalHTMLImage : JV := l_originalImage
            l_originalPlayNImage := (<- JR.call l_originalHTMLImage "getImage_0" #[])
            pure ()
        else
            let mut l_originalHTMLImage : JV := l_originalImage
            l_originalPlayNImage := (<- JR.call l_originalHTMLImage "getImage_0" #[])
            pure ()
        let mut l_htmlImage : JV := l_image
        let mut l_canvasImage : JV := (<- JR.call l_htmlImage "getImage_0" #[])
        let mut l_canvas : JV := (<- JR.call (<- JR.getField this "playnUtil") "getCanvas_1" #[l_canvasImage])
        let _ := (<- JR.call l_canvas "drawScale_9" #[l_originalPlayNImage, (JV.int 0), (JV.int 0), (<- JR.call l_image "getWidth_0" #[]), (<- JR.call l_image "getHeight_0" #[]), (JV.int 0), (JV.int 0), (<- JR.call l_originalImage "getWidth_0" #[]), (<- JR.call l_originalImage "getHeight_0" #[])])
        return l_image
    else
        throw (<- JR.new "Exception" #[(JV.str "Not Mutable")])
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
    fields := #[("playnUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("createImage2_7", #["ImageCache", "Image", "float", "float", "float", "float", "boolean"], false, m_createImage2_7), 
        ("createImage3_8", #["ImageCache", "Image", "float", "float", "float", "float", "boolean", "boolean"], false, m_createImage3_8), 
        ("createImage_5", #["ImageCache", "Image", "float", "float", "boolean"], false, m_createImage_5), 
        ("createImageInternal_3", #["Image", "float", "float"], false, m_createImageInternal_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageScaleUtil


