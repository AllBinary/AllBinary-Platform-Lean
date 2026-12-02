-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_VehicleProperties

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getVehicleFrictionProperties_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "vehicleFrictionProperties")


def m_setVehicleFrictionProperties_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vehicleFrictionProperties : JV := (JR.arg jargs 0)
    JR.setField this "vehicleFrictionProperties" l_vehicleFrictionProperties
    pure JV.null


def m_getVelocityProperties_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "velocityProperties")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_velocityProperties : JV := (JR.arg jargs 0)
    let mut l_vehicleFrictionProperties : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "velocityProperties" l_velocityProperties
    JR.setField this "vehicleFrictionProperties" l_vehicleFrictionProperties
    pure this

initialize JR.registerClass {
    name := "VehicleProperties",
    javaName := "org.allbinary.game.layer.VehicleProperties",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("velocityProperties", JV.null), ("vehicleFrictionProperties", JV.null)],
    statics := #[],
    methods := #[
        ("getVehicleFrictionProperties_0", #[], false, m_getVehicleFrictionProperties_0), 
        ("setVehicleFrictionProperties_1", #["VehicleFrictionProperties"], false, m_setVehicleFrictionProperties_1), 
        ("getVelocityProperties_0", #[], false, m_getVelocityProperties_0), 
        ("jinit_2", #["VelocityProperties", "VehicleFrictionProperties"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_VehicleProperties


