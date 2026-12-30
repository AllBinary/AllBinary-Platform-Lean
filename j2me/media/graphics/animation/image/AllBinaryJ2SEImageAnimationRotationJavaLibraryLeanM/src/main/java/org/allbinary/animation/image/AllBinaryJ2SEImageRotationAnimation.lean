-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryJ2SEImageRotationAnimation

def jfields (this : JV) : JM JV := do
    JR.setField this "imageRotationUtil" (<- JR.callStatic "ImageRotationUtil" "getInstance_0" #[])
    JR.setField this "imageModifierUtil" (<- JR.callStatic "ImageModifierUtil" "getInstanceOrCreate_0" #[])
    JR.setField this "originalImageArray" (<- JR.newArray "L" 1 #[(JV.int 1)])
    JR.setField this "twoImages" (<- JR.newArray "L" 1 #[(JV.int 2)])
    JR.setField this "lastScaleX" (JR.asF (JV.float 1.0))
    JR.setField this "lastScaleY" (JR.asF (JV.float 1.0))
    JR.setField this "scaleX" (JR.asF (JV.float 1.0))
    JR.setField this "scaleY" (JR.asF (JV.float 1.0))
    JR.setField this "alphaProcessor" (<- JR.callStatic "ModifierBaseProcessor" "getInstance_0" #[])
    JR.setField this "setColorProcessor" (<- JR.callStatic "ModifierBaseProcessor" "getInstance_0" #[])
    JR.setField this "changeColorProcessor" (<- JR.callStatic "ModifierBaseProcessor" "getInstance_0" #[])
    JR.setField this "scaleProcessor" (<- JR.callStatic "ScaleProcessor" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setBasicColorP_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicColor : JV := (JR.arg jargs 0)
    let mut l_changed : JV := (JV.bool false)
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.callInherited this "AllBinaryJ2SEImageRotationAnimation" "getBasicColorP_0" #[]) JV.null) (do pure (<- JR.ne (<- JR.call (<- JR.callInherited this "AllBinaryJ2SEImageRotationAnimation" "getBasicColorP_0" #[]) "intValue_0" #[]) (<- JR.call l_basicColor "intValue_0" #[])))) then
        l_changed := (JV.bool true)
        pure ()
    let _ := (<- JR.callSuper "ImageBaseRotationAnimation" this "setBasicColorP_1" #[l_basicColor])
    if JR.truth l_changed then
        JR.setField this "setColorProcessor" (<- JR.callStatic "SetColorProcessor" "getInstance_0" #[])
        let _ := (<- JR.call this "updateImage_0" #[])
        pure ()
    pure JV.null


def m_changeBasicColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicColor : JV := (JR.arg jargs 0)
    let mut l_changed : JV := (JV.bool false)
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.callInherited this "AllBinaryJ2SEImageRotationAnimation" "getChangeBasicColor_0" #[]) JV.null) (do pure (<- JR.ne (<- JR.call (<- JR.callInherited this "AllBinaryJ2SEImageRotationAnimation" "getChangeBasicColor_0" #[]) "intValue_0" #[]) (<- JR.call l_basicColor "intValue_0" #[])))) then
        l_changed := (JV.bool true)
        pure ()
    let _ := (<- JR.callSuper "ImageBaseRotationAnimation" this "changeBasicColor_1" #[l_basicColor])
    if JR.truth l_changed then
        JR.setField this "changeColorProcessor" (<- JR.callStatic "ChangeColorProcessor" "getInstance_0" #[])
        let _ := (<- JR.call this "updateImage_0" #[])
        pure ()
    pure JV.null


def m_setAlpha_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_alpha : JV := (JR.asI (JR.arg jargs 0))
    let mut l_changed : JV := (JV.bool false)
    if JR.truth (<- JR.ne (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimation" "alphaP") l_alpha) then
        l_changed := (JV.bool true)
        pure ()
    let _ := (<- JR.callSuper "ImageBaseRotationAnimation" this "setAlpha_1" #[l_alpha])
    if JR.truth l_changed then
        JR.setField this "alphaProcessor" (<- JR.callStatic "AlphaProcessor" "getInstance_0" #[])
        let _ := (<- JR.call this "updateImage_0" #[])
        pure ()
    pure JV.null


def m_setScale_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 0))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 1))
    JR.setField this "scaleX" (JR.asF l_scaleX)
    JR.setField this "scaleY" (JR.asF l_scaleY)
    if JR.truth (<- JR.cor (<- JR.ne (<- JR.getField this "scaleX") (<- JR.getField this "lastScaleX")) (do pure (<- JR.ne (<- JR.getField this "scaleY") (<- JR.getField this "lastScaleY")))) then
        let _ := (<- JR.call (<- JR.getField this "scaleProcessor") "update_8" #[(<- JR.getField this "realOriginalImage"), (<- JR.getField this "originalImageArray"), (<- JR.getField this "twoImages"), (<- JR.getField this "bufferedImageIndex"), (<- JR.getField this "scaleX"), (<- JR.getField this "scaleY"), (<- JR.getField this "maxScaleX"), (<- JR.getField this "maxScaleY")])
        let _ := (<- JR.call this "updateImage_0" #[])
        pure ()
    JR.setField this "lastScaleX" (JR.asF (<- JR.getField this "scaleX"))
    JR.setField this "lastScaleY" (JR.asF (<- JR.getField this "scaleY"))
    pure JV.null


def m_setMaxScale_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxScaleX : JV := (JR.asF (JR.arg jargs 0))
    let mut l_maxScaleY : JV := (JR.asF (JR.arg jargs 1))
    JR.setField this "maxScaleX" (JR.asF l_maxScaleX)
    JR.setField this "maxScaleY" (JR.asF l_maxScaleY)
    let _ := (<- JR.call (<- JR.getField this "scaleProcessor") "update_8" #[(<- JR.getField this "realOriginalImage"), (<- JR.getField this "originalImageArray"), (<- JR.getField this "twoImages"), (<- JR.getField this "bufferedImageIndex"), (<- JR.getField this "scaleX"), (<- JR.getField this "scaleY"), (<- JR.getField this "maxScaleX"), (<- JR.getField this "maxScaleY")])
    let _ := (<- JR.call this "updateImage_0" #[])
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
    let _ := (<- JR.call (<- JR.getField this "imageRotationUtil") "rotateImage_3" #[(<- JR.aget (<- JR.getField this "originalImageArray") (JV.int 0)), (<- JR.aget (<- JR.getField this "twoImages") (<- JR.getField this "bufferedImageIndex")), (<- JR.add (JR.toI (<- JR.call (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimation" "angleInfo") "getAngle_0" #[])) (JV.int 90))])
    let _ := (<- JR.call (<- JR.getField this "alphaProcessor") "updateAlpha_5" #[(<- JR.getField this "imageModifierUtil"), (<- JR.getStatic "NullImage" "NULL_IMAGE"), (<- JR.aget (<- JR.getField this "twoImages") (<- JR.getField this "bufferedImageIndex")), (JV.int 0), (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimation" "alphaP")])
    let _ := (<- JR.call (<- JR.getField this "setColorProcessor") "updateColor_5" #[(<- JR.getField this "imageModifierUtil"), (<- JR.getStatic "NullImage" "NULL_IMAGE"), (<- JR.aget (<- JR.getField this "twoImages") (<- JR.getField this "bufferedImageIndex")), (JV.int 0), (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimation" "basicColor")])
    let _ := (<- JR.call (<- JR.getField this "changeColorProcessor") "updateColor_5" #[(<- JR.getField this "imageModifierUtil"), (<- JR.getStatic "NullImage" "NULL_IMAGE"), (<- JR.aget (<- JR.getField this "twoImages") (<- JR.getField this "bufferedImageIndex")), (JV.int 0), (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimation" "changeBasicColorP")])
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
    let _ := (<- JR.call l_graphics "drawImage_4" #[(<- JR.getField this "imageToShow"), l_x, l_y, (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimation" "anchor")])
    pure JV.null


def m_close_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "ImageBaseRotationAnimation" this "close_0" #[])
    let mut l_disposalUtil : JV := (<- JR.callStatic "DisposalUtil" "getInstance_0" #[])
    let mut l_size2 : JV := (JR.asI (<- JR.alen (<- JR.getField this "twoImages")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size2)) then break
            let _ := (<- JR.call l_disposalUtil "disposeImage_1" #[(<- JR.aget (<- JR.getField this "twoImages") l_index)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "originalImageArray")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call l_disposalUtil "disposeImage_1" #[(<- JR.aget (<- JR.getField this "originalImageArray") l_index)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_disposalUtil "disposeImage_1" #[(<- JR.getField this "realOriginalImage")])
    let _ := (<- JR.call l_disposalUtil "disposeImage_1" #[(<- JR.getField this "imageToShow")])
    pure JV.null


def m_finalize_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "ImageBaseRotationAnimation" this "finalize_0" #[])
    let mut l_disposalUtil : JV := (<- JR.callStatic "DisposalUtil" "getInstance_0" #[])
    let mut l_size2 : JV := (JR.asI (<- JR.alen (<- JR.getField this "twoImages")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size2)) then break
            let _ := (<- JR.call l_disposalUtil "disposeImage_1" #[(<- JR.aget (<- JR.getField this "twoImages") l_index)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "originalImageArray")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call l_disposalUtil "disposeImage_1" #[(<- JR.aget (<- JR.getField this "originalImageArray") l_index)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_disposalUtil "disposeImage_1" #[(<- JR.getField this "realOriginalImage")])
    let _ := (<- JR.call l_disposalUtil "disposeImage_1" #[(<- JR.getField this "imageToShow")])
    pure JV.null


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_angleInfo : JV := (JR.arg jargs 2)
    let mut l_totalAngle : JV := (JR.asS (JR.arg jargs 3))
    let mut l_animationBehavior : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "ImageBaseRotationAnimation" this #[l_image, l_angleInfo, l_totalAngle, l_animationBehavior]
    let _ <- jfields this
    JR.setField this "realOriginalImage" l_originalImage
    JR.aset (<- JR.getField this "originalImageArray") (JV.int 0) l_originalImage
    JR.setField this "imageToShow" l_image
    JR.aset (<- JR.getField this "twoImages") (JV.int 0) l_image
    JR.aset (<- JR.getField this "twoImages") (JV.int 1) (<- JR.call (<- JR.callStatic "ImageCopyUtil" "getInstance_0" #[]) "createImageForRotation_1" #[l_image])
    pure this

initialize JR.registerClass {
    name := "AllBinaryJ2SEImageRotationAnimation",
    javaName := "org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimation",
    super := "ImageBaseRotationAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageRotationUtil", JV.null), ("imageModifierUtil", JV.null), ("realOriginalImage", JV.null), ("originalImageArray", JV.null), ("twoImages", JV.null), ("imageToShow", JV.null), ("bufferedImageIndex", (JV.int 0)), ("lastScaleX", (JV.float 0.0)), ("lastScaleY", (JV.float 0.0)), ("scaleX", (JV.float 0.0)), ("scaleY", (JV.float 0.0)), ("maxScaleX", (JV.float 0.0)), ("maxScaleY", (JV.float 0.0)), ("alphaProcessor", JV.null), ("setColorProcessor", JV.null), ("changeColorProcessor", JV.null), ("scaleProcessor", JV.null)],
    statics := #[],
    methods := #[
        ("setBasicColorP_1", #["BasicColor"], false, m_setBasicColorP_1), 
        ("changeBasicColor_1", #["BasicColor"], false, m_changeBasicColor_1), 
        ("setAlpha_1", #["int"], false, m_setAlpha_1), 
        ("setScale_2", #["float", "float"], false, m_setScale_2), 
        ("setMaxScale_2", #["float", "float"], false, m_setMaxScale_2), 
        ("nextRotation_0", #[], false, m_nextRotation_0), 
        ("previousRotation_0", #[], false, m_previousRotation_0), 
        ("updateImage_0", #[], false, m_updateImage_0), 
        ("setFrame_1", #["int"], false, m_setFrame_1), 
        ("swap_0", #[], false, m_swap_0), 
        ("paintXY_3", #["Graphics", "int", "int"], false, m_paintXY_3), 
        ("close_0", #[], false, m_close_0), 
        ("finalize_0", #[], false, m_finalize_0), 
        ("jinit_5", #["J_javax_microedition_lcdui_Image", "J_javax_microedition_lcdui_Image", "AngleInfo", "short", "AnimationBehavior"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllBinaryJ2SEImageRotationAnimation


