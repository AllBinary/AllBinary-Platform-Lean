-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryHTMLImageRotationAnimationFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createFactoryADXY_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_dx : JV := (JR.asI (JR.arg jargs 3))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 4))
    let mut l_angleIncrement : JV := (JR.asS (JR.arg jargs 5))
    let mut l_animationBehaviorFactory : JV := (JR.arg jargs 6)
    let mut l_htmlImageRotationAnimationFactory : JV := (<- JR.new "AllBinaryHTMLImageRotationAnimationFactory" #[l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory])
    let _ := (<- JR.call l_htmlImageRotationAnimationFactory "init_2" #[l_dx, l_dy])
    return l_htmlImageRotationAnimationFactory


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dx : JV := (JR.asI (JR.arg jargs 0))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 1))
    JR.setField (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "dx" (JR.asI l_dx)
    JR.setField (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "dy" (JR.asI l_dy)
    JR.setField (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "originalDx" (JR.asI l_dx)
    JR.setField (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "originalDy" (JR.asI l_dy)
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_instanceId : JV := (JR.asI (JR.arg jargs 0))
    let mut l_scaledImage : JV := (<- JR.call (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimationFactory" "animationFactoryImageScaleUtil") "createImage_5" #[(<- JR.callInherited this "AllBinaryHTMLImageRotationAnimationFactory" "getImage_0" #[]), (<- JR.getField (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "width"), (<- JR.getField (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "height"), (<- JR.getField (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimationFactory" "scaleProperties") "scaleWidth"), (<- JR.getField (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimationFactory" "scaleProperties") "scaleHeight")])
    let mut l_copyOfScaledImage : JV := (<- JR.call (<- JR.callStatic "ImageCopyUtil" "getInstance_0" #[]) "createImage_1" #[l_scaledImage])
    if JR.truth (<- JR.cor (<- JR.ne (<- JR.getField (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "dx") (JV.int 0)) (do pure (<- JR.ne (<- JR.getField (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "dy") (JV.int 0)))) then
        let _ := (<- JR.call (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimationFactory" "animationFactoryImageScaleUtil") "processAdjust_1" #[this])
        return (<- JR.new "AllBinaryAdjustedHTMLImageRotationAnimation" #[l_scaledImage, l_copyOfScaledImage, (<- JR.callStatic "AngleInfo" "getInstance_1" #[(<- JR.call this "getAngleIncrement_0" #[])]), (<- JR.getField (<- JR.callStatic "AngleFactory" "getInstance_0" #[]) "TOTAL_ANGLE"), (<- JR.getField (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "dx"), (<- JR.getField (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimationFactory" "animationFactoryInitializationVisitor") "dy"), (<- JR.call (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimationFactory" "animationBehaviorFactory") "getOrCreateInstance_0" #[])])
    else
        return (<- JR.new "AllBinaryHTMLImageRotationAnimation" #[l_scaledImage, l_copyOfScaledImage, (<- JR.callStatic "AngleInfo" "getInstance_1" #[(<- JR.getField this "angleIncrement")]), (<- JR.getField (<- JR.callStatic "AngleFactory" "getInstance_0" #[]) "TOTAL_ANGLE"), (<- JR.call (<- JR.getInherited this "AllBinaryHTMLImageRotationAnimationFactory" "animationBehaviorFactory") "getOrCreateInstance_0" #[])])
    pure JV.null


def m_getAngleIncrement_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asS (<- JR.getField this "angleIncrement"))


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_angleIncrement : JV := (JR.asS (JR.arg jargs 3))
    let mut l_animationBehaviorFactory : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "BaseImageAnimationFactory" this #[l_image, (<- JR.callStatic "PrimitiveIntUtil" "getArrayInstance_0" #[]), l_width, l_height, (JV.int 0), (JV.int 0), l_animationBehaviorFactory]
    let _ <- jfields this
    JR.setField this "angleIncrement" (JR.asS l_angleIncrement)
    pure this

initialize JR.registerClass {
    name := "AllBinaryHTMLImageRotationAnimationFactory",
    javaName := "org.allbinary.animation.image.AllBinaryHTMLImageRotationAnimationFactory",
    super := "BaseImageAnimationFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("angleIncrement", (JV.short 0))],
    statics := #[],
    methods := #[
        ("createFactoryADXY_7", #["Image", "int", "int", "int", "int", "short", "AnimationBehaviorFactory"], true, m_createFactoryADXY_7), 
        ("init_2", #["int", "int"], false, m_init_2), 
        ("getInstance_1", #["int"], false, m_getInstance_1), 
        ("getAngleIncrement_0", #[], false, m_getAngleIncrement_0), 
        ("jinit_5", #["Image", "int", "int", "short", "AnimationBehaviorFactory"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllBinaryHTMLImageRotationAnimationFactory


