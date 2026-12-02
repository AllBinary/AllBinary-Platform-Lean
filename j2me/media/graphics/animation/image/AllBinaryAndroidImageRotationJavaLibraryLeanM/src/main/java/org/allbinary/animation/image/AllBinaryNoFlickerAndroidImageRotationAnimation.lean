-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryNoFlickerAndroidImageRotationAnimation

def jfields (this : JV) : JM JV := do
    JR.setField this "imageModifierUtil" (<- JR.callStatic "ImageModifierUtil" "getInstanceOrCreate_0" #[])
    JR.setField this "androidImageUtil" (<- JR.callStatic "AndroidImageUtil" "getInstance_0" #[])
    JR.setField this "matrix" (<- JR.new "Matrix" #[])
    JR.setField this "twoImages" (<- JR.newArray "L" 1 #[(JV.int 2)])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setBasicColorP_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicColor : JV := (JR.arg jargs 0)
    let mut l_changed : JV := (JV.bool false)
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.callInherited this "AllBinaryNoFlickerAndroidImageRotationAnimation" "getBasicColorP_0" #[]) JV.null) (do pure (<- JR.ne (<- JR.call (<- JR.callInherited this "AllBinaryNoFlickerAndroidImageRotationAnimation" "getBasicColorP_0" #[]) "intValue_0" #[]) (<- JR.call l_basicColor "intValue_0" #[])))) then
        let _ := (<- JR.call (<- JR.getField this "imageModifierUtil") "setColor_4" #[(<- JR.getField this "originalImage"), (<- JR.getField this "imageToShow"), (JV.int 0), l_basicColor])
        l_changed := (JV.bool true)
        pure ()
    let _ := (<- JR.callSuper "ImageBaseRotationAnimation" this "setBasicColorP_1" #[l_basicColor])
    if JR.truth l_changed then
        let _ := (<- JR.call (<- JR.getField this "matrix") "setRotate_3" #[(JV.float 0.0), (JR.toF (<- JR.getField this "halfWidth")), (JR.toF (<- JR.getField this "halfHeight"))])
        let _ := (<- JR.call this "updateImage_0" #[])
        pure ()
    pure JV.null


def m_changeBasicColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicColor : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "setBasicColorP_1" #[l_basicColor])
    pure JV.null


def m_setAlpha_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_alpha : JV := (JR.asI (JR.arg jargs 0))
    let mut l_changed : JV := (JV.bool false)
    if JR.truth (<- JR.ne (<- JR.getInherited this "AllBinaryNoFlickerAndroidImageRotationAnimation" "alphaP") l_alpha) then
        l_changed := (JV.bool true)
        pure ()
    let _ := (<- JR.callSuper "ImageBaseRotationAnimation" this "setAlpha_1" #[l_alpha])
    let _ := (<- JR.call (<- JR.getField this "imageModifierUtil") "setAlpha_4" #[(<- JR.getField this "originalImage"), (<- JR.getField this "imageToShow"), (JV.int 0), (<- JR.getInherited this "AllBinaryNoFlickerAndroidImageRotationAnimation" "alphaP")])
    if JR.truth l_changed then
        let _ := (<- JR.call (<- JR.getField this "matrix") "setRotate_3" #[(JV.float 0.0), (JR.toF (<- JR.getField this "halfWidth")), (JR.toF (<- JR.getField this "halfHeight"))])
        let _ := (<- JR.call this "updateImage_0" #[])
        pure ()
    pure JV.null


def m_nextRotation_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "ImageBaseRotationAnimation" this "nextRotation_0" #[])
    let _ := (<- JR.call (<- JR.getField this "matrix") "setRotate_3" #[(JR.toF (<- JR.getField this "increment")), (JR.toF (<- JR.getField this "halfWidth")), (JR.toF (<- JR.getField this "halfHeight"))])
    let _ := (<- JR.call this "updateImage_0" #[])
    pure JV.null


def m_previousRotation_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "ImageBaseRotationAnimation" this "previousRotation_0" #[])
    let _ := (<- JR.call (<- JR.getField this "matrix") "setRotate_3" #[(JR.toF (JR.neg (<- JR.getField this "increment"))), (JR.toF (<- JR.getField this "halfWidth")), (JR.toF (<- JR.getField this "halfHeight"))])
    let _ := (<- JR.call this "updateImage_0" #[])
    pure JV.null


def m_updateImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "androidImageUtil") "rotate_4" #[(<- JR.aget (<- JR.getField this "twoImages") (<- JR.getField this "bufferedImageIndex")), (<- JR.getField this "originalImage"), (<- JR.getField this "matrix"), (<- JR.getField (<- JR.getField this "imageModifierUtil") "paint")])
    let _ := (<- JR.call this "swap_0" #[])
    pure JV.null


def m_setFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_currentFrame : JV := (JR.asI (<- JR.call (<- JR.getInherited this "AllBinaryNoFlickerAndroidImageRotationAnimation" "circularIndexUtil") "getIndex_0" #[]))
    let _ := (<- JR.call (<- JR.getInherited this "AllBinaryNoFlickerAndroidImageRotationAnimation" "circularIndexUtil") "setIndex_1" #[l_index])
    let mut l_newFrame : JV := (JR.asI (<- JR.call (<- JR.getInherited this "AllBinaryNoFlickerAndroidImageRotationAnimation" "circularIndexUtil") "getIndex_0" #[]))
    let _ := (<- JR.call (<- JR.getInherited this "AllBinaryNoFlickerAndroidImageRotationAnimation" "angleInfo") "adjustAngle_1" #[l_newFrame])
    let _ := (<- JR.call (<- JR.getField this "matrix") "setRotate_3" #[(<- JR.mul (JR.toF ((<- JR.sub l_newFrame l_currentFrame))) (JR.toF (<- JR.getField this "increment"))), (JR.toF (<- JR.getField this "halfWidth")), (JR.toF (<- JR.getField this "halfHeight"))])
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
    let _ := (<- JR.call l_graphics "drawImage_4" #[(<- JR.getField this "imageToShow"), l_x, l_y, (<- JR.getInherited this "AllBinaryNoFlickerAndroidImageRotationAnimation" "anchor")])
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
    JR.setField this "halfWidth" (JR.asI ((<- JR.shr (<- JR.call l_image "getWidth_0" #[]) (JV.int 1))))
    JR.setField this "halfHeight" (JR.asI ((<- JR.shr (<- JR.call l_image "getHeight_0" #[]) (JV.int 1))))
    JR.setField this "increment" (JR.asS ((<- JR.call (<- JR.call (<- JR.getInherited this "AllBinaryNoFlickerAndroidImageRotationAnimation" "angleInfo") "getAngleIncrementInfo_0" #[]) "getAngleIncrement_0" #[])))
    JR.setField this "imageToShow" l_image
    JR.aset (<- JR.getField this "twoImages") (JV.int 0) l_image
    JR.aset (<- JR.getField this "twoImages") (JV.int 1) (<- JR.call (<- JR.callStatic "ImageCopyUtil" "getInstance_0" #[]) "createImage_1" #[l_image])
    pure this

initialize JR.registerClass {
    name := "AllBinaryNoFlickerAndroidImageRotationAnimation",
    javaName := "org.allbinary.animation.image.AllBinaryNoFlickerAndroidImageRotationAnimation",
    super := "ImageBaseRotationAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageModifierUtil", JV.null), ("androidImageUtil", JV.null), ("matrix", JV.null), ("halfWidth", (JV.int 0)), ("halfHeight", (JV.int 0)), ("increment", (JV.short 0)), ("originalImage", JV.null), ("twoImages", JV.null), ("imageToShow", JV.null), ("bufferedImageIndex", (JV.int 0))],
    statics := #[],
    methods := #[
        ("setBasicColorP_1", #["BasicColor"], false, m_setBasicColorP_1), 
        ("changeBasicColor_1", #["BasicColor"], false, m_changeBasicColor_1), 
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

end jclass_AllBinaryNoFlickerAndroidImageRotationAnimation


