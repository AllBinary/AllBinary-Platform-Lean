-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageRotationUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "playnUtil" (<- JR.callStatic "HTMLPlaynUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageRotationUtil" "instance" (<- JR.new "ImageRotationUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageRotationUtil" "instance")


def m_rotateImage_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_totalAngle : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.call l_image "isMutable_0" #[]) then
        let mut l_htmlImage : JV := l_image
        let mut l_canvasImage : JV := (<- JR.call l_htmlImage "getImage_0" #[])
        let mut l_canvas : JV := (<- JR.call (<- JR.getField this "playnUtil") "getCanvas_1" #[l_canvasImage])
        let _ := (<- JR.call l_canvas "save_0" #[])
        let _ := (<- JR.call l_canvas "clear_0" #[])
        let _ := (<- JR.call l_canvas "translate_2" #[(<- JR.div (<- JR.call l_originalImage "getWidth_0" #[]) (JV.int 2)), (<- JR.div (<- JR.call l_originalImage "getHeight_0" #[]) (JV.int 2))])
        let mut l_image2 : JV := (<- JR.call this "rotateImageCanvasSurface_4" #[l_originalImage, l_image, l_canvas, l_totalAngle])
        let _ := (<- JR.call this "drawImage_3" #[l_originalImage, l_image, l_canvas])
        let _ := (<- JR.call l_canvas "restore_0" #[])
        return l_image2
    else
        return JV.null
    pure JV.null


def m_rotateImageCanvasSurfaceClear_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_canvasSurface : JV := (JR.arg jargs 2)
    let mut l_totalAngle : JV := (JR.asI (JR.arg jargs 3))
    if JR.truth (<- JR.call l_image "isMutable_0" #[]) then
        let _ := (<- JR.call l_canvasSurface "translate_2" #[(<- JR.div (JR.neg (<- JR.call l_originalImage "getWidth_0" #[])) (JV.int 2)), (<- JR.div (JR.neg (<- JR.call l_originalImage "getHeight_0" #[])) (JV.int 2))])
        let _ := (<- JR.call l_canvasSurface "clear_0" #[])
        let _ := (<- JR.call l_canvasSurface "translate_2" #[(<- JR.div (<- JR.call l_originalImage "getWidth_0" #[]) (JV.int 2)), (<- JR.div (<- JR.call l_originalImage "getHeight_0" #[]) (JV.int 2))])
        return (<- JR.call this "rotateImageCanvasSurface_4" #[l_originalImage, l_image, l_canvasSurface, l_totalAngle])
    else
        return JV.null
    pure JV.null


def m_rotateImageCanvasSurface_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_canvasSurface : JV := (JR.arg jargs 2)
    let mut l_totalAngle : JV := (JR.asI (JR.arg jargs 3))
    if JR.truth (<- JR.call l_image "isMutable_0" #[]) then
        let _ := (<- JR.call l_canvasSurface "rotate_1" #[(JR.toF (<- JR.callStatic "Math" "toRadians_1" #[l_totalAngle]))])
        return l_image
    else
        return JV.null
    pure JV.null


def m_drawImage_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_canvasSurface : JV := (JR.arg jargs 2)
    let mut l_originalPlayNImage : JV := JV.null
    if JR.truth (<- JR.call l_originalImage "isMutable_0" #[]) then
        let mut l_originalHTMLImage : JV := l_originalImage
        l_originalPlayNImage := (<- JR.call l_originalHTMLImage "getImage_0" #[])
        pure ()
    else
        let mut l_originalHTMLImage : JV := l_originalImage
        l_originalPlayNImage := (<- JR.call l_originalHTMLImage "getImage_0" #[])
        pure ()
    let _ := (<- JR.call l_canvasSurface "draw_3" #[l_originalPlayNImage, (<- JR.div (JR.neg (<- JR.call l_originalImage "getWidth_0" #[])) (JV.int 2)), (<- JR.div (JR.neg (<- JR.call l_originalImage "getHeight_0" #[])) (JV.int 2))])
    pure JV.null


def m_createRotatedImage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_rotationInDegrees : JV := (JR.asI (JR.arg jargs 1))
    let mut l_image : JV := (<- JR.call (<- JR.callStatic "ImageCreationUtil" "getInstance_0" #[]) "createImageWH_2" #[(<- JR.call l_originalImage "getWidth_0" #[]), (<- JR.call l_originalImage "getHeight_0" #[])])
    let mut l_rotatedImage : JV := (<- JR.call this "rotateImage_3" #[l_originalImage, l_image, l_rotationInDegrees])
    if JR.truth (<- JR.eq l_rotatedImage JV.null) then
        throw (<- JR.new "Exception" #[(JV.str "Not Mutable")])
    return l_rotatedImage


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageRotationUtil",
    javaName := "org.allbinary.media.image.ImageRotationUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("playnUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("rotateImage_3", #["Image", "Image", "int"], false, m_rotateImage_3), 
        ("rotateImageCanvasSurfaceClear_4", #["Image", "Image", "Canvas", "int"], false, m_rotateImageCanvasSurfaceClear_4), 
        ("rotateImageCanvasSurface_4", #["Image", "Image", "Canvas", "int"], false, m_rotateImageCanvasSurface_4), 
        ("drawImage_3", #["Image", "Image", "Canvas"], false, m_drawImage_3), 
        ("createRotatedImage_2", #["Image", "int"], false, m_createRotatedImage_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageRotationUtil


