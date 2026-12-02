-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryAndroidImageRotationAnimationFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createFactory_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_animationBehaviorFactory : JV := (JR.arg jargs 3)
    return (<- JR.new "AllBinaryAndroidImageRotationAnimationFactory" #[l_image, l_width, l_height, (JR.toS ((<- JR.div (JR.toI (<- JR.getField (<- JR.callStatic "AngleFactory" "getInstance_0" #[]) "TOTAL_ANGLE")) (<- JR.call (<- JR.callStatic "GameConfigurationCentral" "getInstance_0" #[]) "getGameControlFidelity_0" #[])))), l_animationBehaviorFactory, (JV.bool false)])


def m_createFactoryA_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_angleIncrement : JV := (JR.asS (JR.arg jargs 3))
    let mut l_animationBehaviorFactory : JV := (JR.arg jargs 4)
    return (<- JR.new "AllBinaryAndroidImageRotationAnimationFactory" #[l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, (JV.bool false)])


def m_createFactoryU_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_animationBehaviorFactory : JV := (JR.arg jargs 1)
    let mut l_androidImageRotationAnimationFactory : JV := (<- JR.new "AllBinaryAndroidImageRotationAnimationFactory" #[l_image, (<- JR.call l_image "getWidth_0" #[]), (<- JR.call l_image "getHeight_0" #[]), (JR.toS ((<- JR.div (JR.toI (<- JR.getField (<- JR.callStatic "AngleFactory" "getInstance_0" #[]) "TOTAL_ANGLE")) (<- JR.call (<- JR.callStatic "GameConfigurationCentral" "getInstance_0" #[]) "getGameControlFidelity_0" #[])))), l_animationBehaviorFactory, (JV.bool false)])
    let _ := (<- JR.call l_androidImageRotationAnimationFactory "init_2" #[(JR.neg ((<- JR.shr (<- JR.call l_image "getWidth_0" #[]) (JV.int 2)))), (JR.neg ((<- JR.shr (<- JR.call l_image "getHeight_0" #[]) (JV.int 2))))])
    return l_androidImageRotationAnimationFactory


def m_createFactoryDXYU_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_dx : JV := (JR.asI (JR.arg jargs 1))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 2))
    let mut l_animationBehaviorFactory : JV := (JR.arg jargs 3)
    let mut l_androidImageRotationAnimationFactory : JV := (<- JR.new "AllBinaryAndroidImageRotationAnimationFactory" #[l_image, (<- JR.call l_image "getWidth_0" #[]), (<- JR.call l_image "getHeight_0" #[]), (JR.toS ((<- JR.div (JR.toI (<- JR.getField (<- JR.callStatic "AngleFactory" "getInstance_0" #[]) "TOTAL_ANGLE")) (<- JR.call (<- JR.callStatic "GameConfigurationCentral" "getInstance_0" #[]) "getGameControlFidelity_0" #[])))), l_animationBehaviorFactory, (JV.bool false)])
    let _ := (<- JR.call l_androidImageRotationAnimationFactory "init_2" #[l_dx, l_dy])
    return l_androidImageRotationAnimationFactory


def m_createFactoryADXY_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_dx : JV := (JR.asI (JR.arg jargs 3))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 4))
    let mut l_angleIncrement : JV := (JR.asS (JR.arg jargs 5))
    let mut l_animationBehaviorFactory : JV := (JR.arg jargs 6)
    let mut l_resizeCanvasForRotation : JV := (JR.arg jargs 7)
    let mut l_androidImageRotationAnimationFactory : JV := (<- JR.new "AllBinaryAndroidImageRotationAnimationFactory" #[l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation])
    let _ := (<- JR.call l_androidImageRotationAnimationFactory "init_2" #[l_dx, l_dy])
    return l_androidImageRotationAnimationFactory


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dx : JV := (JR.asI (JR.arg jargs 0))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 1))
    JR.setField (<- JR.getInherited this "AllBinaryAndroidImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "dx" (JR.asI l_dx)
    JR.setField (<- JR.getInherited this "AllBinaryAndroidImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "dy" (JR.asI l_dy)
    JR.setField (<- JR.getInherited this "AllBinaryAndroidImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "originalDx" (JR.asI l_dx)
    JR.setField (<- JR.getInherited this "AllBinaryAndroidImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "originalDy" (JR.asI l_dy)
    pure JV.null


def m_getCanvasImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
    if JR.truth (<- JR.cand (<- JR.getField this "resizeCanvasForRotation") (do pure (JR.not (<- JR.call l_features "isDefault_1" #[(<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")])))) then
        return (<- JR.call (<- JR.callStatic "ImageCopyUtil" "getInstance_0" #[]) "createImageScale_3" #[(<- JR.callInherited this "AllBinaryAndroidImageRotationAnimationFactory" "getImage_0" #[]), (JV.float 1.44), (JV.bool false)])
    else
        return (<- JR.callInherited this "AllBinaryAndroidImageRotationAnimationFactory" "getImage_0" #[])
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_instanceId : JV := (JR.asI (JR.arg jargs 0))
    let mut l_canvasImage : JV := (<- JR.call this "getCanvasImage_0" #[])
    let mut l_scaledImage : JV := (<- JR.call (<- JR.getInherited this "AllBinaryAndroidImageRotationAnimationFactory" "animationFactoryImageScaleUtil") "createImage_5" #[l_canvasImage, (<- JR.getField (<- JR.getInherited this "AllBinaryAndroidImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "width"), (<- JR.getField (<- JR.getInherited this "AllBinaryAndroidImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "height"), (<- JR.getField (<- JR.getInherited this "AllBinaryAndroidImageRotationAnimationFactory" "scaleProperties") "scaleWidth"), (<- JR.getField (<- JR.getInherited this "AllBinaryAndroidImageRotationAnimationFactory" "scaleProperties") "scaleHeight")])
    let mut l_copyOfScaledImage : JV := (<- JR.call (<- JR.callStatic "ImageCopyUtil" "getInstance_0" #[]) "createImage_1" #[l_scaledImage])
    if JR.truth (<- JR.cor (<- JR.ne (<- JR.getField (<- JR.getInherited this "AllBinaryAndroidImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "dx") (JV.int 0)) (do pure (<- JR.ne (<- JR.getField (<- JR.getInherited this "AllBinaryAndroidImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "dy") (JV.int 0)))) then
        let _ := (<- JR.call (<- JR.getInherited this "AllBinaryAndroidImageRotationAnimationFactory" "animationFactoryImageScaleUtil") "processAdjust_1" #[this])
        return (<- JR.new "AllBinaryAdjustedAndroidImageRotationAnimation" #[l_scaledImage, l_copyOfScaledImage, (<- JR.callStatic "AngleInfo" "getInstance_1" #[(<- JR.getField this "angleIncrement")]), (<- JR.getField (<- JR.callStatic "AngleFactory" "getInstance_0" #[]) "TOTAL_ANGLE"), (<- JR.getField (<- JR.getInherited this "AllBinaryAndroidImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "dx"), (<- JR.getField (<- JR.getInherited this "AllBinaryAndroidImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "dy"), (<- JR.call (<- JR.getInherited this "AllBinaryAndroidImageRotationAnimationFactory" "animationBehaviorFactory") "getOrCreateInstance_0" #[])])
    else
        return (<- JR.new "AllBinaryFlickerAndroidImageRotationAnimation" #[l_scaledImage, l_copyOfScaledImage, (<- JR.callStatic "AngleInfo" "getInstance_1" #[(<- JR.getField this "angleIncrement")]), (<- JR.getField (<- JR.callStatic "AngleFactory" "getInstance_0" #[]) "TOTAL_ANGLE"), (<- JR.call (<- JR.getInherited this "AllBinaryAndroidImageRotationAnimationFactory" "animationBehaviorFactory") "getOrCreateInstance_0" #[])])
    pure JV.null


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_angleIncrement : JV := (JR.asS (JR.arg jargs 3))
    let mut l_animationBehaviorFactory : JV := (JR.arg jargs 4)
    let mut l_resizeCanvasForRotation : JV := (JR.arg jargs 5)
    let _ <- JR.superInit "BaseImageAnimationFactory" this #[l_image, (<- JR.callStatic "PrimitiveIntUtil" "getArrayInstance_0" #[]), l_width, l_height, (JV.int 0), (JV.int 0), l_animationBehaviorFactory]
    let _ <- jfields this
    JR.setField this "angleIncrement" (JR.asS l_angleIncrement)
    JR.setField this "resizeCanvasForRotation" l_resizeCanvasForRotation
    pure this

initialize JR.registerClass {
    name := "AllBinaryAndroidImageRotationAnimationFactory",
    javaName := "org.allbinary.animation.image.AllBinaryAndroidImageRotationAnimationFactory",
    super := "BaseImageAnimationFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("angleIncrement", (JV.short 0)), ("resizeCanvasForRotation", (JV.bool false))],
    statics := #[],
    methods := #[
        ("createFactory_4", #["Image", "int", "int", "AnimationBehaviorFactory"], true, m_createFactory_4), 
        ("createFactoryA_5", #["Image", "int", "int", "short", "AnimationBehaviorFactory"], true, m_createFactoryA_5), 
        ("createFactoryU_2", #["Image", "AnimationBehaviorFactory"], true, m_createFactoryU_2), 
        ("createFactoryDXYU_4", #["Image", "int", "int", "AnimationBehaviorFactory"], true, m_createFactoryDXYU_4), 
        ("createFactoryADXY_8", #["Image", "int", "int", "int", "int", "short", "AnimationBehaviorFactory", "boolean"], true, m_createFactoryADXY_8), 
        ("init_2", #["int", "int"], false, m_init_2), 
        ("getCanvasImage_0", #[], false, m_getCanvasImage_0), 
        ("getInstance_1", #["int"], false, m_getInstance_1), 
        ("jinit_6", #["Image", "int", "int", "short", "AnimationBehaviorFactory", "boolean"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllBinaryAndroidImageRotationAnimationFactory


