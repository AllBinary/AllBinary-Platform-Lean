-- Generated Code Do Not Modify
-- package org.allbinary.game.health
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HealthBarFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    let mut l_healthInterface : JV := (JR.arg jargs 1)
    let mut l_location : JV := (JR.asI (JR.arg jargs 2))
    let mut l_direction : JV := (JR.asI (JR.arg jargs 3))
    if JR.truth (<- JR.call (<- JR.callStatic "OpenGLFeatureUtil" "getInstance_0" #[]) "isAnyThreed_0" #[]) then
        let mut l_featuredAnimationInterfaceFactoryInterfaceFactory : JV := (<- JR.callStatic "FeaturedAnimationInterfaceFactoryInterfaceFactory" "getInstance_0" #[])
        let mut l_healthBarAnimationInterfaceFactory : JV := (<- JR.call l_featuredAnimationInterfaceFactoryInterfaceFactory "get_1" #[(<- JR.getStatic "Health" "NAME")])
        return (<- JR.new "HealthBar" #[l_layerInterface, l_healthInterface, (<- JR.call l_healthBarAnimationInterfaceFactory "getInstanceByLocation_2" #[l_layerInterface, l_location]), l_direction])
    else
        return (<- JR.new "HealthBar" #[l_layerInterface, l_healthInterface, (<- JR.new "HealthBarTwodAnimation" #[l_layerInterface, l_location]), l_direction])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "HealthBarFactory",
    javaName := "org.allbinary.game.health.HealthBarFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_4", #["AllBinaryLayer", "Health", "int", "int"], false, m_getInstance_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HealthBarFactory


