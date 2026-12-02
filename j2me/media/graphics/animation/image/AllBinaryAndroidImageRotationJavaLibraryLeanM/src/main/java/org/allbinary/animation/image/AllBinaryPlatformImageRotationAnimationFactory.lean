-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryPlatformImageRotationAnimationFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_angleIncrement : JV := (JR.asS (JR.arg jargs 3))
    let mut l_animationBehaviorFactory : JV := (JR.arg jargs 4)
    let mut l_resizeCanvasForRotation : JV := (JR.arg jargs 5)
    let _ <- JR.superInit "AllBinaryAndroidImageRotationAnimationFactory" this #[l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AllBinaryPlatformImageRotationAnimationFactory",
    javaName := "org.allbinary.animation.image.AllBinaryPlatformImageRotationAnimationFactory",
    super := "AllBinaryAndroidImageRotationAnimationFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_6", #["Image", "int", "int", "short", "AnimationBehaviorFactory", "boolean"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllBinaryPlatformImageRotationAnimationFactory


