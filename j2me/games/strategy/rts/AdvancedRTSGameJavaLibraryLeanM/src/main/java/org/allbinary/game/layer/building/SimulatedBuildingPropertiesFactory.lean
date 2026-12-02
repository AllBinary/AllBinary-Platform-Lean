-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.building
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SimulatedBuildingPropertiesFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "SimulatedBuildingPropertiesFactory" "instanceC" (<- JR.new "SimulatedBuildingPropertiesFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "SimulatedBuildingPropertiesFactory" "instanceC")


def m_getEfficiencyPerLevel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buildingLayer : JV := (JR.arg jargs 0)
    return (JR.asI (JV.int 0))


def m_getDamageFloaters_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buildingLayer : JV := (JR.arg jargs 0)
    let mut l_damageFloaters : JV := (<- JR.callStatic "DamageFloaters" "getInstance_0" #[])
    JR.setInherited this "SimulatedBuildingPropertiesFactory" "damageFloatersPaintableInterface" l_damageFloaters
    return l_damageFloaters


def m_getHealthBar_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buildingLayer : JV := (JR.arg jargs 0)
    return (<- JR.callStatic "NullPaintable" "getInstance_0" #[])


def m_getHashtable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "NULL_TABLE")


def m_getTrackingEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buildingLayer : JV := (JR.arg jargs 0)
    return (<- JR.new "TrackingEvent" #[(<- JR.callStatic "TrackingEventHandler" "getInstance_0" #[])])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BuildingPropertiesFactory" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SimulatedBuildingPropertiesFactory",
    javaName := "org.allbinary.game.layer.building.SimulatedBuildingPropertiesFactory",
    super := "BuildingPropertiesFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instanceC", JV.null)],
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

end jclass_SimulatedBuildingPropertiesFactory


