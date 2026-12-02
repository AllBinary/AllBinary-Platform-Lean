-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LazyImageRotationAnimationFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "scaleProperties" (<- JR.getStatic "ScaleProperties" "instance")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_instanceId : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.call (<- JR.call (<- JR.getField this "animationInterfaceFactoryInterface") "getImage_0" #[]) "isReady_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "animationInterfaceFactoryInterface") "setInitialScale_1" #[(<- JR.getField this "scaleProperties")])
        return (<- JR.call (<- JR.getField this "animationInterfaceFactoryInterface") "getInstance_1" #[l_instanceId])
    else
        return (<- JR.new "LazyImageRotationAnimation" #[(<- JR.getField this "layoutIndex"), l_instanceId, (<- JR.getField this "scaleProperties"), (<- JR.getField this "animationInterfaceFactoryInterface"), (<- JR.call (<- JR.getField (<- JR.getField this "animationInterfaceFactoryInterface") "animationBehaviorFactory") "getOrCreateInstance_0" #[])])
    pure JV.null


def m_setInitialScale_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scaleProperties : JV := (JR.arg jargs 0)
    JR.setField this "scaleProperties" l_scaleProperties
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layoutIndex : JV := (JR.asI (JR.arg jargs 0))
    let mut l_associatedLazyAnimationId : JV := (JR.asI (JR.arg jargs 1))
    let mut l_animationInterfaceFactoryInterface : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "layoutIndex" (JR.asI l_layoutIndex)
    JR.setField this "animationInterfaceFactoryInterface" l_animationInterfaceFactoryInterface
    JR.setField (<- JR.callStatic "ImageCacheFactory" "getInstance_0" #[]) "hasAnyLazyAnimationFactories" (JV.bool true)
    if JR.truth (<- JR.eq (<- JR.getField (<- JR.getField this "animationInterfaceFactoryInterface") "animationBehaviorFactory") (<- JR.callStatic "AnimationBehaviorFactory" "getInstance_0" #[])) then
        let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(JV.str "Using default AnimationBehaviorFactory with IndexedAnimationFactory"), this])
        pure ()
    pure this

initialize JR.registerClass {
    name := "LazyImageRotationAnimationFactory",
    javaName := "org.allbinary.animation.image.LazyImageRotationAnimationFactory",
    super := "Object",
    interfaces := #["AnimationInterfaceFactoryInterface"],
    isInterface := false,
    fields := #[("layoutIndex", (JV.int 0)), ("animationInterfaceFactoryInterface", JV.null), ("scaleProperties", JV.null)],
    statics := #[],
    methods := #[
        ("getInstance_1", #["int"], false, m_getInstance_1), 
        ("setInitialScale_1", #["ScaleProperties"], false, m_setInitialScale_1), 
        ("jinit_3", #["int", "int", "BaseImageAnimationFactory"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LazyImageRotationAnimationFactory


