-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LazyImageRotationAnimation

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_LazyImageRotationAnimation" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "scaleProperties" (<- JR.getStatic "ScaleProperties" "instance")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setRealAnimation_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_animation : JV := (<- JR.getField this "animation")
        let _ := (<- JR.call (<- JR.getField this "animationInterfaceFactoryInterface") "setInitialScale_1" #[(<- JR.getField this "scaleProperties")])
        JR.setField this "animation" (<- JR.call (<- JR.getField this "animationInterfaceFactoryInterface") "getInstance_1" #[(<- JR.getField this "instanceId")])
        let _ := (<- JR.call (<- JR.getField this "animation") "setState_1" #[l_animation])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil_LazyImageRotationAnimation") "put_4" #[(<- JR.getField (<- JR.getInherited this "LazyImageRotationAnimation" "commonStrings") "EXCEPTION"), this, (<- JR.getStatic "LazyImageRotationAnimation" "SET_REAL_ANIMATION"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def m_setScale_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 0))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "animation") "setScale_2" #[l_scaleX, l_scaleY])
    pure JV.null


def m_getAnimationBehavior_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "animation") "getAnimationBehavior_0" #[])


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "animation") "set_1" #[l_gl])
    pure JV.null


def m_setAlpha_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_alpha : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "animation") "setAlpha_1" #[l_alpha])
    pure JV.null


def m_setDx_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dx : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "animation") "setDx_1" #[l_dx])
    pure JV.null


def m_setDy_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dy : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "animation") "setDy_1" #[l_dy])
    pure JV.null


def m_setMaxScale_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxScaleX : JV := (JR.asF (JR.arg jargs 0))
    let mut l_maxScaleY : JV := (JR.asF (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "animation") "setMaxScale_2" #[l_maxScaleX, l_maxScaleY])
    pure JV.null


def m_nextRotation_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rotationAnimation : JV := ((<- JR.getField this "animation"))
    let _ := (<- JR.call l_rotationAnimation "nextRotation_0" #[])
    pure JV.null


def m_previousRotation_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rotationAnimation : JV := ((<- JR.getField this "animation"))
    let _ := (<- JR.call l_rotationAnimation "previousRotation_0" #[])
    pure JV.null


def m_nextRotationX_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rotationAnimation : JV := ((<- JR.getField this "animation"))
    let _ := (<- JR.call l_rotationAnimation "nextRotationX_0" #[])
    pure JV.null


def m_previousRotationX_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rotationAnimation : JV := ((<- JR.getField this "animation"))
    let _ := (<- JR.call l_rotationAnimation "previousRotationX_0" #[])
    pure JV.null


def m_nextRotationZ_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rotationAnimation : JV := ((<- JR.getField this "animation"))
    let _ := (<- JR.call l_rotationAnimation "nextRotationZ_0" #[])
    pure JV.null


def m_previousRotationZ_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rotationAnimation : JV := ((<- JR.getField this "animation"))
    let _ := (<- JR.call l_rotationAnimation "previousRotationZ_0" #[])
    pure JV.null


def m_changeBasicColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicColor : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "animation") "changeBasicColor_1" #[l_basicColor])
    pure JV.null


def m_getBasicColorP_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "animation") "getBasicColorP_0" #[])


def m_getChangeBasicColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "animation") "getChangeBasicColor_0" #[])


def m_getChangeColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "animation") "getChangeColor_0" #[]))


def m_getColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "animation") "getColor_0" #[]))


def m_getDx_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "animation") "getDx_0" #[]))


def m_getDy_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "animation") "getDy_0" #[]))


def m_isThreed_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "animation") "isThreed_0" #[])


def m_nextFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "animation") "nextFrame_0" #[])
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "animation") "reset_0" #[])
    pure JV.null


def m_setFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "animation") "setFrame_1" #[l_index])
    pure JV.null


def m_getFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "animation") "getFrame_0" #[]))


def m_getAnimationSize_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "animation") "getAnimationSize_0" #[]))


def m_getSize_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "animation") "getSize_0" #[]))


def m_previousFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "animation") "previousFrame_0" #[])
    pure JV.null


def m_isLastFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "animation") "isLastFrame_0" #[])


def m_setSequence_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_sequence : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "animation") "setSequence_1" #[l_sequence])
    pure JV.null


def m_getSequence_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "animation") "getSequence_0" #[])


def m_getWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "animation") "getWidth_0" #[]))


def m_paintXY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    try
        let _ := (<- JR.call (<- JR.getField this "animation") "paintXY_3" #[l_graphics, l_x, l_y])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call (<- JR.getField this "logUtil_LazyImageRotationAnimation") "put_4" #[(<- JR.getField (<- JR.getInherited this "LazyImageRotationAnimation" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "LazyImageRotationAnimation" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def m_paintThreedXYZ_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_z : JV := (JR.asI (JR.arg jargs 3))
    try
        let _ := (<- JR.call (<- JR.getField this "animation") "paintThreedXYZ_4" #[l_graphics, l_x, l_y, l_z])
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.call (<- JR.getField this "logUtil_LazyImageRotationAnimation") "put_4" #[(<- JR.getField (<- JR.getInherited this "LazyImageRotationAnimation" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "LazyImageRotationAnimation" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex4
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let mut l_image : JV := (<- JR.call (<- JR.getField this "animationInterfaceFactoryInterface") "getImage_0" #[])
    return (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.callSuper "RotationAnimation" this "toString_0" #[])]) "append_1" #[(<- JR.getField l_commonSeps "SPACE")]) "append_1" #[(<- JR.call l_image "getName_0" #[])]) "append_1" #[(<- JR.getField l_commonSeps "SPACE")]) "appendint_1" #[(JR.toI (<- JR.call l_image "getWidth_0" #[]))]) "append_1" #[(<- JR.getField l_commonSeps "SPACE")]) "appendint_1" #[(<- JR.call l_image "getHeight_0" #[])]) "toString_0" #[])


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layoutIndex : JV := (JR.asI (JR.arg jargs 0))
    let mut l_instanceId : JV := (JR.asI (JR.arg jargs 1))
    let mut l_scaleProperties : JV := (JR.arg jargs 2)
    let mut l_animationInterfaceFactoryInterface : JV := (JR.arg jargs 3)
    let mut l_animationBehavior : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "RotationAnimation" this #[(<- JR.callStatic "AngleInfo" "getInstance_1" #[(<- JR.getField (<- JR.callStatic "AngleFactory" "getInstance_0" #[]) "QUARTER_TOTAL_ANGLE")]), (<- JR.callStatic "CircularIndexUtil" "createInstance_1" #[(JV.int 4)]), l_animationBehavior]
    let _ <- jfields this
    JR.setField this "layoutIndex" (JR.asI l_layoutIndex)
    JR.setField this "instanceId" (JR.asI l_instanceId)
    JR.setField this "animationInterfaceFactoryInterface" l_animationInterfaceFactoryInterface
    let mut l_imageCache : JV := (<- JR.callStatic "ImageCacheFactory" "getInstance_0" #[])
    let _ := (<- JR.call l_imageCache "add_1" #[this])
    JR.setField this "scaleProperties" l_scaleProperties
    JR.setField this "NULL_INDEX_ANIMATION" (<- JR.call (<- JR.callStatic "NullRotationAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)])
    pure ()
    JR.setField this "animation" (<- JR.newWith "LazyImageRotationAnimation_ActualRotationAnimation" this #[("jc_animationBehavior", l_animationBehavior)] #[this])
    pure this

initialize JR.registerClass {
    name := "LazyImageRotationAnimation",
    javaName := "org.allbinary.animation.image.LazyImageRotationAnimation",
    super := "RotationAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_LazyImageRotationAnimation", JV.null), ("layoutIndex", (JV.int 0)), ("instanceId", (JV.int 0)), ("animationInterfaceFactoryInterface", JV.null), ("NULL_INDEX_ANIMATION", JV.null), ("animation", JV.null), ("scaleProperties", JV.null)],
    statics := #[("SET_REAL_ANIMATION", (JV.str "setRealAnimation"))],
    methods := #[
        ("setRealAnimation_0", #[], false, m_setRealAnimation_0), 
        ("setScale_2", #["float", "float"], false, m_setScale_2), 
        ("getAnimationBehavior_0", #[], false, m_getAnimationBehavior_0), 
        ("set_1", #["GL"], false, m_set_1), 
        ("setAlpha_1", #["int"], false, m_setAlpha_1), 
        ("setDx_1", #["int"], false, m_setDx_1), 
        ("setDy_1", #["int"], false, m_setDy_1), 
        ("setMaxScale_2", #["float", "float"], false, m_setMaxScale_2), 
        ("nextRotation_0", #[], false, m_nextRotation_0), 
        ("previousRotation_0", #[], false, m_previousRotation_0), 
        ("nextRotationX_0", #[], false, m_nextRotationX_0), 
        ("previousRotationX_0", #[], false, m_previousRotationX_0), 
        ("nextRotationZ_0", #[], false, m_nextRotationZ_0), 
        ("previousRotationZ_0", #[], false, m_previousRotationZ_0), 
        ("changeBasicColor_1", #["BasicColor"], false, m_changeBasicColor_1), 
        ("getBasicColorP_0", #[], false, m_getBasicColorP_0), 
        ("getChangeBasicColor_0", #[], false, m_getChangeBasicColor_0), 
        ("getChangeColor_0", #[], false, m_getChangeColor_0), 
        ("getColor_0", #[], false, m_getColor_0), 
        ("getDx_0", #[], false, m_getDx_0), 
        ("getDy_0", #[], false, m_getDy_0), 
        ("isThreed_0", #[], false, m_isThreed_0), 
        ("nextFrame_0", #[], false, m_nextFrame_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("setFrame_1", #["int"], false, m_setFrame_1), 
        ("getFrame_0", #[], false, m_getFrame_0), 
        ("getAnimationSize_0", #[], false, m_getAnimationSize_0), 
        ("getSize_0", #[], false, m_getSize_0), 
        ("previousFrame_0", #[], false, m_previousFrame_0), 
        ("isLastFrame_0", #[], false, m_isLastFrame_0), 
        ("setSequence_1", #["intArr"], false, m_setSequence_1), 
        ("getSequence_0", #[], false, m_getSequence_0), 
        ("getWidth_0", #[], false, m_getWidth_0), 
        ("paintXY_3", #["Graphics", "int", "int"], false, m_paintXY_3), 
        ("paintThreedXYZ_4", #["Graphics", "int", "int", "int"], false, m_paintThreedXYZ_4), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_5", #["int", "int", "ScaleProperties", "BaseImageAnimationFactory", "AnimationBehavior"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LazyImageRotationAnimation


namespace jclass_LazyImageRotationAnimation_ActualRotationAnimation

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "index" (JR.asI l_index)
    pure JV.null


def m_getFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "index"))


def m_paintXY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    try
        let _ := (<- JR.call (<- JR.callStatic "ImageCacheFactory" "getInstance_0" #[]) "insertFirst_1" #[(<- JR.outer this 1)])
        JR.setField (<- JR.getField this "lazyImageRotationAnimation") "animation" (<- JR.getField (<- JR.getField this "lazyImageRotationAnimation") "NULL_INDEX_ANIMATION")
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField (<- JR.getInherited this "LazyImageRotationAnimation_ActualRotationAnimation" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "LazyImageRotationAnimation_ActualRotationAnimation" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_paintThreedXYZ_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_z : JV := (JR.asI (JR.arg jargs 3))
    try
        let _ := (<- JR.call (<- JR.callStatic "ImageCacheFactory" "getInstance_0" #[]) "insertFirst_1" #[(<- JR.outer this 1)])
        JR.setField (<- JR.getField this "lazyImageRotationAnimation") "animation" (<- JR.getField (<- JR.getField this "lazyImageRotationAnimation") "NULL_INDEX_ANIMATION")
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField (<- JR.getInherited this "LazyImageRotationAnimation_ActualRotationAnimation" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "LazyImageRotationAnimation_ActualRotationAnimation" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_lazyImageRotationAnimation : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "RotationAnimation" this #[(<- JR.callStatic "AngleInfo" "getInstance_1" #[(<- JR.getField (<- JR.callStatic "AngleFactory" "getInstance_0" #[]) "QUARTER_TOTAL_ANGLE")]), (<- JR.callStatic "CircularIndexUtil" "createInstance_1" #[(JV.int 4)]), (<- JR.getField this "jc_animationBehavior")]
    let _ <- jfields this
    JR.setField this "lazyImageRotationAnimation" l_lazyImageRotationAnimation
    pure this

initialize JR.registerClass {
    name := "LazyImageRotationAnimation_ActualRotationAnimation",
    javaName := "org.allbinary.animation.image.LazyImageRotationAnimation$1ActualRotationAnimation",
    super := "RotationAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_animationBehavior", JV.null), ("lazyImageRotationAnimation", JV.null), ("index", (JV.int 0))],
    statics := #[],
    methods := #[
        ("setFrame_1", #["int"], false, m_setFrame_1), 
        ("getFrame_0", #[], false, m_getFrame_0), 
        ("paintXY_3", #["Graphics", "int", "int"], false, m_paintXY_3), 
        ("paintThreedXYZ_4", #["Graphics", "int", "int", "int"], false, m_paintThreedXYZ_4), 
        ("jinit_1", #["LazyImageRotationAnimation"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LazyImageRotationAnimation_ActualRotationAnimation


