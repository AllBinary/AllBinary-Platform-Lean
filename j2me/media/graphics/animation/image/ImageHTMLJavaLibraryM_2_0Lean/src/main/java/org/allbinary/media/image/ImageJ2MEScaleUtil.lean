-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageJ2MEScaleUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageJ2MEScaleUtil" "instance" (<- JR.new "ImageJ2MEScaleUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageJ2MEScaleUtil" "instance")


def m_scaleArray_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_images : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_scaledImages : JV := (<- JR.newArray "L" 1 #[(<- JR.alen l_images)])
    if true then
        let mut l_index : JV := (JR.asI (<- JR.alen l_images))
        repeat
            let jtemp1 : JV := (JR.dec l_index)
            l_index := jtemp1
            
            if !(JR.truth (<- JR.ge jtemp1 (JV.int 0))) then break
            JR.aset l_scaledImages l_index (<- JR.call this "scale_3" #[(<- JR.aget l_images l_index), l_width, l_height])
            pure ()
        pure ()
    return l_scaledImages


def m_scale_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_originalPlayNImage : JV := JV.null
    if JR.truth (<- JR.call l_image "isMutable_0" #[]) then
        let mut l_originalHTMLImage : JV := l_image
        l_originalPlayNImage := (<- JR.call l_originalHTMLImage "getImage_0" #[])
        pure ()
    else
        let mut l_originalHTMLImage : JV := l_image
        l_originalPlayNImage := (<- JR.call l_originalHTMLImage "getImage_0" #[])
        pure ()
    let mut l_scaledImage : JV := (<- JR.callStatic "Image" "createImageWH_2" #[l_width, l_height])
    let mut l_htmlImage : JV := l_scaledImage
    let mut l_scaledPlayNImage : JV := (<- JR.call l_htmlImage "getImage_0" #[])
    let mut l_canvas : JV := (<- JR.call ((<- JR.call (<- JR.callStatic "PlayN" "getInstance_0" #[]) "graphics_0" #[])) "get_1" #[l_scaledPlayNImage])
    let _ := (<- JR.call l_canvas "drawScale_9" #[l_originalPlayNImage, (JV.int 0), (JV.int 0), (<- JR.call l_scaledImage "getWidth_0" #[]), (<- JR.call l_scaledImage "getHeight_0" #[]), (JV.int 0), (JV.int 0), (<- JR.call l_image "getWidth_0" #[]), (<- JR.call l_image "getHeight_0" #[])])
    return l_scaledImage


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageJ2MEScaleUtil",
    javaName := "org.allbinary.media.image.ImageJ2MEScaleUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("scaleArray_3", #["ImageArr", "int", "int"], false, m_scaleArray_3), 
        ("scale_3", #["Image", "int", "int"], false, m_scale_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageJ2MEScaleUtil


