-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_VehicleFrictionProperties

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTireFrictionNominator_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "TIRE_FRICTION_NOMINATOR"))


def m_getBrakeFrictionNominator_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "BRAKE_FRICTION_NOMINATOR"))


def m_getAirFrictionNominator_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "AIR_FRICTION_NOMINATOR"))


def m_getCrashFrictionNominator_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "CRASH_FRICTION_NOMINATOR"))


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tireFriction : JV := (JR.asI (JR.arg jargs 0))
    let mut l_brakeFriction : JV := (JR.asI (JR.arg jargs 1))
    let mut l_airFriction : JV := (JR.asI (JR.arg jargs 2))
    let mut l_crashFriction : JV := (JR.asI (JR.arg jargs 3))
    let _ <- JR.superInit "FrictionProperties" this #[]
    let _ <- jfields this
    JR.setField this "TIRE_FRICTION_NOMINATOR" (JR.asI (<- JR.sub (<- JR.callStatic "FrictionData" "getFrictionDenominator_0" #[]) l_tireFriction))
    JR.setField this "BRAKE_FRICTION_NOMINATOR" (JR.asI (<- JR.sub (<- JR.callStatic "FrictionData" "getFrictionDenominator_0" #[]) l_brakeFriction))
    JR.setField this "AIR_FRICTION_NOMINATOR" (JR.asI (<- JR.sub (<- JR.callStatic "FrictionData" "getFrictionDenominator_0" #[]) l_airFriction))
    JR.setField this "CRASH_FRICTION_NOMINATOR" (JR.asI (<- JR.sub (<- JR.callStatic "FrictionData" "getFrictionDenominator_0" #[]) l_crashFriction))
    pure this

initialize JR.registerClass {
    name := "VehicleFrictionProperties",
    javaName := "org.allbinary.game.layer.VehicleFrictionProperties",
    super := "FrictionProperties",
    interfaces := #[],
    isInterface := false,
    fields := #[("TIRE_FRICTION_NOMINATOR", (JV.int 0)), ("BRAKE_FRICTION_NOMINATOR", (JV.int 0)), ("AIR_FRICTION_NOMINATOR", (JV.int 0)), ("CRASH_FRICTION_NOMINATOR", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getTireFrictionNominator_0", #[], false, m_getTireFrictionNominator_0), 
        ("getBrakeFrictionNominator_0", #[], false, m_getBrakeFrictionNominator_0), 
        ("getAirFrictionNominator_0", #[], false, m_getAirFrictionNominator_0), 
        ("getCrashFrictionNominator_0", #[], false, m_getCrashFrictionNominator_0), 
        ("jinit_4", #["int", "int", "int", "int"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_VehicleFrictionProperties


