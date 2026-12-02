-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.building
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BuildingPropertiesFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "damageFloatersPaintableInterface" (<- JR.callStatic "NullPaintable" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BuildingPropertiesFactory" "instance" (<- JR.new "BuildingPropertiesFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "BuildingPropertiesFactory" "instance")


def m_getEfficiencyPerLevel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buildingLayer : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.add (<- JR.div (JV.int 10000) (<- JR.call l_buildingLayer "getMaxLevel_0" #[])) (<- JR.rem (JV.int 10000) (<- JR.call l_buildingLayer "getMaxLevel_0" #[]))))


def m_getDamageFloaters_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buildingLayer : JV := (JR.arg jargs 0)
    let mut l_damageFloaters : JV := (<- JR.callStatic "DamageFloaters" "getInstance_0" #[])
    if JR.truth (<- JR.call (<- JR.callStatic "Features" "getInstance_0" #[]) "isFeature_1" #[(<- JR.getField (<- JR.callStatic "GameFeatureFactory" "getInstance_0" #[]) "DAMAGE_FLOATERS")]) then
        l_damageFloaters := (<- JR.new "PtsDamageFloaters" #[l_buildingLayer])
        JR.setField this "damageFloatersPaintableInterface" l_damageFloaters
        pure ()
    else
        l_damageFloaters := (<- JR.new "DamageFloaters" #[])
        pure ()
    return l_damageFloaters


def m_getHealthBar_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buildingLayer : JV := (JR.arg jargs 0)
    let mut l_healthBar : JV := (<- JR.callStatic "NullPaintable" "getInstance_0" #[])
    if JR.truth (<- JR.call (<- JR.callStatic "Features" "getInstance_0" #[]) "isFeature_1" #[(<- JR.getField (<- JR.callStatic "GameFeatureFactory" "getInstance_0" #[]) "HEALTH_BARS")]) then
        l_healthBar := (<- JR.new "HealthBar" #[l_buildingLayer, (<- JR.call l_buildingLayer "getHealthInterface_0" #[]), (<- JR.new "HealthBarTwodAnimation" #[l_buildingLayer, (<- JR.getField (<- JR.callStatic "BasicHudFactory" "getInstance_0" #[]) "BOTTOMLEFT")]), (JV.int (-1))])
        pure ()
    return l_healthBar


def m_getHashtable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])


def m_getTrackingEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buildingLayer : JV := (JR.arg jargs 0)
    return (<- JR.new "TrackingEvent" #[l_buildingLayer])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BuildingPropertiesFactory",
    javaName := "org.allbinary.game.layer.building.BuildingPropertiesFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("damageFloatersPaintableInterface", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getEfficiencyPerLevel_1", #["BuildingLayer"], false, m_getEfficiencyPerLevel_1), 
        ("getDamageFloaters_1", #["BuildingLayer"], false, m_getDamageFloaters_1), 
        ("getHealthBar_1", #["BuildingLayer"], false, m_getHealthBar_1), 
        ("getHashtable_0", #[], false, m_getHashtable_0), 
        ("getTrackingEvent_1", #["BuildingLayer"], false, m_getTrackingEvent_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BuildingPropertiesFactory


