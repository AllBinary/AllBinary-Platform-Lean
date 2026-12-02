-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryScreenRelationalImageAnimationInterfaceFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "lastImage" (<- JR.getStatic "NullImage" "NULL_IMAGE")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_instanceId : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.new "ImageAnimation" #[(<- JR.getField this "lastImage"), (<- JR.call (<- JR.getInherited this "AllBinaryScreenRelationalImageAnimationInterfaceFactory" "animationBehaviorFactory") "getOrCreateInstance_0" #[])])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_animationBehaviorFactory : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "BaseImageAnimationFactory" this #[l_image, (<- JR.callStatic "PrimitiveIntUtil" "getArrayInstance_0" #[]), (JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0), l_animationBehaviorFactory]
    let _ <- jfields this
    if JR.truth (<- JR.ne (<- JR.getField this "lastImage") (<- JR.getStatic "NullImage" "NULL_IMAGE")) then
        let mut l_androidImageInterface : JV := (<- JR.getField this "lastImage")
        let _ := (<- JR.call (<- JR.call l_androidImageInterface "getBitmap_0" #[]) "recycle_0" #[])
        pure ()
    let mut l_scale : JV := (JR.asF (<- JR.call (<- JR.callStatic "ScreenRelationalUtil" "getInstance_0" #[]) "getScaleImage_1" #[l_image]))
    JR.setField this "lastImage" (<- JR.call (<- JR.callStatic "ImageScaleUtil" "getInstance_0" #[]) "createImage_5" #[(<- JR.callStatic "GameFeatureImageCacheFactory" "getInstance_0" #[]), (<- JR.callInherited this "AllBinaryScreenRelationalImageAnimationInterfaceFactory" "getImage_0" #[]), l_scale, l_scale, (JV.bool false)])
    pure this

initialize JR.registerClass {
    name := "AllBinaryScreenRelationalImageAnimationInterfaceFactory",
    javaName := "org.allbinary.animation.image.AllBinaryScreenRelationalImageAnimationInterfaceFactory",
    super := "BaseImageAnimationFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("lastImage", JV.null)],
    statics := #[],
    methods := #[
        ("getInstance_1", #["int"], false, m_getInstance_1), 
        ("jinit_2", #["Image", "AnimationBehaviorFactory"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllBinaryScreenRelationalImageAnimationInterfaceFactory


