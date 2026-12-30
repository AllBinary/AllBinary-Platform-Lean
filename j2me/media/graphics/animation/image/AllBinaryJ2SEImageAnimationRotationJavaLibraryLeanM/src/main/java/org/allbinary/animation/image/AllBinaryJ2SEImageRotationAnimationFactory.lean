-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryJ2SEImageRotationAnimationFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createDXY_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_dx : JV := (JR.asI (JR.arg jargs 3))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 4))
    let mut l_angleIncrement : JV := (JR.asS (JR.arg jargs 5))
    let mut l_animationBehaviorFactory : JV := (JR.arg jargs 6)
    let mut l_resizeCanvasForRotation : JV := (JR.arg jargs 7)
    let mut l_imageRotationAnimationFactory : JV := (<- JR.new "AllBinaryJ2SEImageRotationAnimationFactory" #[l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation])
    JR.setField (<- JR.getField l_imageRotationAnimationFactory "animationFactoryInitializationVisitor") "dx" (JR.asI l_dx)
    JR.setField (<- JR.getField l_imageRotationAnimationFactory "animationFactoryInitializationVisitor") "dy" (JR.asI l_dy)
    JR.setField (<- JR.getField l_imageRotationAnimationFactory "animationFactoryInitializationVisitor") "originalDx" (JR.asI l_dx)
    JR.setField (<- JR.getField l_imageRotationAnimationFactory "animationFactoryInitializationVisitor") "originalDy" (JR.asI l_dy)
    return l_imageRotationAnimationFactory


def m_getCanvasImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
    if JR.truth (<- JR.cand (<- JR.getField this "resizeCanvasForRotation") (do pure (JR.not (<- JR.call l_features "isDefault_1" #[(<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")])))) then
        return (<- JR.call (<- JR.callStatic "ImageCopyUtil" "getInstance_0" #[]) "createImageScale_3" #[(<- JR.callInherited this "AllBinaryJ2SEImageRotationAnimationFactory" "getImage_0" #[]), (JV.float 1.44), (JV.bool false)])
    else
        return (<- JR.callInherited this "AllBinaryJ2SEImageRotationAnimationFactory" "getImage_0" #[])
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_instanceId : JV := (JR.asI (JR.arg jargs 0))
    let mut l_imageCopyUtil : JV := (<- JR.callStatic "ImageCopyUtil" "getInstance_0" #[])
    let mut l_canvasImage : JV := (<- JR.call this "getCanvasImage_0" #[])
    let mut l_scaledImage : JV := (<- JR.call (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimationFactory" "animationFactoryImageScaleUtil") "createImage_5" #[l_canvasImage, (<- JR.getField (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "width"), (<- JR.getField (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "height"), (<- JR.getField (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimationFactory" "scaleProperties") "scaleWidth"), (<- JR.getField (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimationFactory" "scaleProperties") "scaleHeight")])
    let mut l_openGLUtil : JV := (<- JR.callStatic "OpenGLUtil" "getInstance_0" #[])
    l_scaledImage := (<- JR.call l_openGLUtil "addImage_1" #[l_scaledImage])
    let mut l_copyOfScaledImage : JV := (<- JR.call l_imageCopyUtil "createImageForRotation_1" #[l_scaledImage])
    if JR.truth (<- JR.cor (<- JR.ne (<- JR.getField (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "dx") (JV.int 0)) (do pure (<- JR.ne (<- JR.getField (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "dy") (JV.int 0)))) then
        let _ := (<- JR.call (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimationFactory" "animationFactoryImageScaleUtil") "processAdjust_1" #[this])
        return (<- JR.new "AllBinaryAdjustedJ2SEImageRotationAnimation" #[l_scaledImage, l_copyOfScaledImage, (<- JR.callStatic "AngleInfo" "getInstance_1" #[(<- JR.getField this "angleIncrementP")]), (<- JR.getField (<- JR.callStatic "AngleFactory" "getInstance_0" #[]) "TOTAL_ANGLE"), (<- JR.getField (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "dx"), (<- JR.getField (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "dy"), (<- JR.call (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimationFactory" "animationBehaviorFactory") "getOrCreateInstance_0" #[])])
    else
        return (<- JR.new "AllBinaryJ2SEImageRotationAnimation" #[l_scaledImage, l_copyOfScaledImage, (<- JR.callStatic "AngleInfo" "getInstance_1" #[(<- JR.getField this "angleIncrementP")]), (<- JR.getField (<- JR.callStatic "AngleFactory" "getInstance_0" #[]) "TOTAL_ANGLE"), (<- JR.call (<- JR.getInherited this "AllBinaryJ2SEImageRotationAnimationFactory" "animationBehaviorFactory") "getOrCreateInstance_0" #[])])
    pure JV.null


def m_getAngleIncrement_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asS (<- JR.getField this "angleIncrementP"))


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_angleIncrement : JV := (JR.asS (JR.arg jargs 3))
    let mut l_animationBehaviorFactory : JV := (JR.arg jargs 4)
    let mut l_resizeCanvasForRotation : JV := (JR.arg jargs 5)
    let _ <- JR.superInit "BaseImageAnimationFactory" this #[l_image, (<- JR.callStatic "PrimitiveIntUtil" "getArrayInstance_0" #[]), l_width, l_height, (JV.int 0), (JV.int 0), l_animationBehaviorFactory]
    let _ <- jfields this
    JR.setField this "angleIncrementP" (JR.asS l_angleIncrement)
    JR.setField this "resizeCanvasForRotation" l_resizeCanvasForRotation
    pure this

initialize JR.registerClass {
    name := "AllBinaryJ2SEImageRotationAnimationFactory",
    javaName := "org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory",
    super := "BaseImageAnimationFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("angleIncrementP", (JV.short 0)), ("resizeCanvasForRotation", (JV.bool false))],
    statics := #[],
    methods := #[
        ("createDXY_8", #["J_javax_microedition_lcdui_Image", "int", "int", "int", "int", "short", "AnimationBehaviorFactory", "boolean"], true, m_createDXY_8), 
        ("getCanvasImage_0", #[], false, m_getCanvasImage_0), 
        ("getInstance_1", #["int"], false, m_getInstance_1), 
        ("getAngleIncrement_0", #[], false, m_getAngleIncrement_0), 
        ("jinit_6", #["J_javax_microedition_lcdui_Image", "int", "int", "short", "AnimationBehaviorFactory", "boolean"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllBinaryJ2SEImageRotationAnimationFactory


