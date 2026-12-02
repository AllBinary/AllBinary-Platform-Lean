-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.unit
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DecalAnimationInterfaceFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "DecalAnimationInterfaceFactory" "instance" (<- JR.new "DecalAnimationInterfaceFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "DecalAnimationInterfaceFactory" "instance")


def m_getAnimationFactory_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicGameResources : JV := (JR.arg jargs 0)
    let mut l_basicColor : JV := (JR.arg jargs 1)
    let mut l_animationInterfaceFactoryInterface : JV := JV.null
    if JR.truth (<- JR.eq l_basicColor (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED")) then
        l_animationInterfaceFactoryInterface := (<- JR.call (<- JR.callStatic "FeaturedAnimationInterfaceFactoryInterfaceFactory" "getInstance_0" #[]) "get_1" #[(<- JR.getField l_basicGameResources "RESOURCE")])
        pure ()
    else
        l_animationInterfaceFactoryInterface := (<- JR.callStatic "NullRotationAnimationFactory" "getFactoryInstance_0" #[])
        pure ()
    return l_animationInterfaceFactoryInterface


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DecalAnimationInterfaceFactory",
    javaName := "org.allbinary.game.layer.unit.DecalAnimationInterfaceFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getAnimationFactory_2", #["BasicGameResources", "BasicColor"], false, m_getAnimationFactory_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DecalAnimationInterfaceFactory


