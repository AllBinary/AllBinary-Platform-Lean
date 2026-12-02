-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryHTMLImageRotationAnimation

def jfields (this : JV) : JM JV := do
    JR.setField this "imageRotationUtil" (<- JR.callStatic "ImageRotationUtil" "getInstance_0" #[])
    JR.setField this "imageModifierUtil" (<- JR.callStatic "ImageModifierUtil" "getInstanceOrCreate_0" #[])
    JR.setField this "twoImages" (<- JR.newArray "L" 1 #[(JV.int 2)])
    JR.setField this "canvasSurfaceArray" (<- JR.newArray "L" 1 #[(JV.int 2)])
    JR.setField this "alphaProcessor" (<- JR.callStatic "AlphaBaseProcessor" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getCanvasSurface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_htmlImage : JV := l_image
    let mut l_canvasImage : JV := (<- JR.call l_htmlImage "getImage_0" #[])
    let mut l_playN : JV := (<- JR.callStatic "PlayN" "getInstance_0" #[])
    let mut l_htmlGraphics : JV := (<- JR.call l_playN "graphics_0" #[])
    let mut l_canvas : JV := (<- JR.call l_htmlGraphics "get_1" #[l_canvasImage])
    let _ := (<- JR.call l_canvas "translate_2" #[(<- JR.div (<- JR.call (<- JR.getField this "originalImage") "getWidth_0" #[]) (JV.int 2)), (<- JR.div (<- JR.call (<- JR.getField this "originalImage") "getHeight_0" #[]) (JV.int 2))])
    return l_canvas


def m_setBasicColorP_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicColor : JV := (JR.arg jargs 0)
    let mut l_changed : JV := (JV.bool false)
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.callInherited this "AllBinaryHTMLImageRotationAnimation" "getBasicColorP_0" #[]) JV.null) (do pure (<- JR.ne (<- JR.call (<- JR.callInherited this "AllBinaryHTMLImageRotationAnimation" "getBasicColorP_0" #[]) "intValue_0" #[]) (<- JR.call l_basicColor "intValue_0" #[])))) then
        l_changed := (JV.bool true)
        pure ()
    let _ := (<- JR.callSuper "ImageBaseRotationAnimation" this "setBasicColorP_1" #[l_basicColor])
    if JR.truth l_changed then
        let _ := (<- JR.call this "updateImage_0" #[])
        pure ()
    pure JV.null


def m_setAlpha_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_alpha : JV := (JR.asI (JR.arg jargs 0))
    let mut l_changed : JV := (JV.bool false)
    if JR.truth (<- JR.ne (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimation" "alphaP") l_alpha) then
        l_changed := (JV.bool true)
        pure ()
    let _ := (<- JR.callSuper "ImageBaseRotationAnimation" this "setAlpha_1" #[l_alpha])
    if JR.truth l_changed then
        JR.setField this "alphaProcessor" (<- JR.callStatic "AlphaProcessor" "getInstance_0" #[])
        let _ := (<- JR.call this "updateImage_0" #[])
        pure ()
    pure JV.null


def m_nextRotation_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "ImageBaseRotationAnimation" this "nextRotation_0" #[])
    let _ := (<- JR.call this "updateImage_0" #[])
    pure JV.null


def m_previousRotation_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "ImageBaseRotationAnimation" this "previousRotation_0" #[])
    let _ := (<- JR.call this "updateImage_0" #[])
    pure JV.null


def m_updateImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_canvasSurface : JV := (<- JR.aget (<- JR.getField this "canvasSurfaceArray") (<- JR.getField this "bufferedImageIndex"))
    let _ := (<- JR.call l_canvasSurface "save_0" #[])
    let _ := (<- JR.call (<- JR.getField this "imageRotationUtil") "rotateImageCanvasSurfaceClear_4" #[(<- JR.getField this "originalImage"), (<- JR.aget (<- JR.getField this "twoImages") (<- JR.getField this "bufferedImageIndex")), l_canvasSurface, (<- JR.add (JR.toI (<- JR.call (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimation" "angleInfo") "getAngle_0" #[])) (JV.int 90))])
    let _ := (<- JR.call (<- JR.getField this "alphaProcessor") "setAlpha_4" #[(<- JR.getField this "imageModifierUtil"), (<- JR.getField this "originalImage"), (<- JR.aget (<- JR.getField this "twoImages") (<- JR.getField this "bufferedImageIndex")), (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimation" "alphaP")])
    let _ := (<- JR.call (<- JR.getField this "imageRotationUtil") "drawImage_3" #[(<- JR.getField this "originalImage"), (<- JR.getField this "imageToShow"), l_canvasSurface])
    let _ := (<- JR.call l_canvasSurface "restore_0" #[])
    let _ := (<- JR.call this "swap_0" #[])
    pure JV.null


def m_setFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.callSuper "ImageBaseRotationAnimation" this "setFrame_1" #[l_index])
    let _ := (<- JR.call this "updateImage_0" #[])
    pure JV.null


def m_swap_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "imageToShow" (<- JR.aget (<- JR.getField this "twoImages") (<- JR.getField this "bufferedImageIndex"))
    if JR.truth (<- JR.eq (<- JR.getField this "bufferedImageIndex") (JV.int 0)) then
        JR.setField this "bufferedImageIndex" (JR.asI (JV.int 1))
        pure ()
    else
        JR.setField this "bufferedImageIndex" (JR.asI (JV.int 0))
        pure ()
    pure JV.null


def m_paintXY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call l_graphics "drawImage_4" #[(<- JR.getField this "imageToShow"), l_x, l_y, (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimation" "anchor")])
    pure JV.null


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_angleInfo : JV := (JR.arg jargs 2)
    let mut l_totalAngle : JV := (JR.asS (JR.arg jargs 3))
    let mut l_animationBehavior : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "ImageBaseRotationAnimation" this #[l_image, l_angleInfo, l_totalAngle, l_animationBehavior]
    let _ <- jfields this
    JR.setField this "originalImage" l_originalImage
    JR.setField this "imageToShow" l_image
    JR.aset (<- JR.getField this "twoImages") (JV.int 0) l_image
    JR.aset (<- JR.getField this "twoImages") (JV.int 1) (<- JR.call (<- JR.callStatic "ImageCopyUtil" "getInstance_0" #[]) "createImage_1" #[l_image])
    JR.aset (<- JR.getField this "canvasSurfaceArray") (JV.int 0) (<- JR.call this "getCanvasSurface_1" #[(<- JR.aget (<- JR.getField this "twoImages") (JV.int 0))])
    JR.aset (<- JR.getField this "canvasSurfaceArray") (JV.int 1) (<- JR.call this "getCanvasSurface_1" #[(<- JR.aget (<- JR.getField this "twoImages") (JV.int 1))])
    pure this

initialize JR.registerClass {
    name := "AllBinaryHTMLImageRotationAnimation",
    javaName := "org.allbinary.animation.image.AllBinaryHTMLImageRotationAnimation",
    super := "ImageBaseRotationAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageRotationUtil", JV.null), ("imageModifierUtil", JV.null), ("originalImage", JV.null), ("twoImages", JV.null), ("canvasSurfaceArray", JV.null), ("imageToShow", JV.null), ("bufferedImageIndex", (JV.int 0)), ("alphaProcessor", JV.null)],
    statics := #[],
    methods := #[
        ("getCanvasSurface_1", #["Image"], false, m_getCanvasSurface_1), 
        ("setBasicColorP_1", #["BasicColor"], false, m_setBasicColorP_1), 
        ("setAlpha_1", #["int"], false, m_setAlpha_1), 
        ("nextRotation_0", #[], false, m_nextRotation_0), 
        ("previousRotation_0", #[], false, m_previousRotation_0), 
        ("updateImage_0", #[], false, m_updateImage_0), 
        ("setFrame_1", #["int"], false, m_setFrame_1), 
        ("swap_0", #[], false, m_swap_0), 
        ("paintXY_3", #["Graphics", "int", "int"], false, m_paintXY_3), 
        ("jinit_5", #["Image", "Image", "AngleInfo", "short", "AnimationBehavior"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllBinaryHTMLImageRotationAnimation


