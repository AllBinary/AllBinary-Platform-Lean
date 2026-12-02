-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryFlickerAndroidImageRotationAnimationFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "image" (<- JR.getStatic "NullImage" "NULL_IMAGE")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_instanceId : JV := (JR.asI (JR.arg jargs 0))
    let mut l_image : JV := (<- JR.call (<- JR.callStatic "ImageCopyUtil" "getInstance_0" #[]) "createImage_1" #[(<- JR.call this "getImage_0" #[])])
    return (<- JR.new "AllBinaryFlickerAndroidImageRotationAnimation" #[(<- JR.call this "getImage_0" #[]), l_image, (<- JR.callStatic "AngleInfo" "getInstance_1" #[(<- JR.getField this "angleIncrement")]), (<- JR.getField (<- JR.callStatic "AngleFactory" "getInstance_0" #[]) "TOTAL_ANGLE"), (<- JR.call (<- JR.getField this "animationBehaviorFactory") "getOrCreateInstance_0" #[])])


def m_getAngleIncrement_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asS (<- JR.getField this "angleIncrement"))


def m_setImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    JR.setField this "image" l_image
    pure JV.null


def m_getImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "image")


def m_setInitialScale_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scaleProperties : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_angleIncrement : JV := (JR.asS (JR.arg jargs 3))
    let mut l_animationBehaviorFactory : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setImage_1" #[l_image])
    JR.setField this "angleIncrement" (JR.asS l_angleIncrement)
    JR.setField this "animationBehaviorFactory" l_animationBehaviorFactory
    pure this

initialize JR.registerClass {
    name := "AllBinaryFlickerAndroidImageRotationAnimationFactory",
    javaName := "org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimationFactory",
    super := "Object",
    interfaces := #["AnimationInterfaceFactoryInterface"],
    isInterface := false,
    fields := #[("image", JV.null), ("angleIncrement", (JV.short 0)), ("animationBehaviorFactory", JV.null)],
    statics := #[],
    methods := #[
        ("getInstance_1", #["int"], false, m_getInstance_1), 
        ("getAngleIncrement_0", #[], false, m_getAngleIncrement_0), 
        ("setImage_1", #["Image"], false, m_setImage_1), 
        ("getImage_0", #[], false, m_getImage_0), 
        ("setInitialScale_1", #["ScaleProperties"], false, m_setInitialScale_1), 
        ("jinit_5", #["Image", "int", "int", "short", "AnimationBehaviorFactory"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllBinaryFlickerAndroidImageRotationAnimationFactory


