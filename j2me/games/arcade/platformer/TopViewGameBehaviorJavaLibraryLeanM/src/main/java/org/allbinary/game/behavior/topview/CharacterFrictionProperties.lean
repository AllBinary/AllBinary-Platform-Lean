-- Generated Code Do Not Modify
-- package org.allbinary.game.behavior.topview
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CharacterFrictionProperties

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getWATER_FRICTION_NOMINATOR_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "WATER_FRICTION_NOMINATOR"))


def m_getAIR_FRICTION_NOMINATOR_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "AIR_FRICTION_NOMINATOR"))


def m_getCOLLISION_FRICTION_NOMINATOR_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "COLLISION_FRICTION_NOMINATOR"))


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_airFriction : JV := (JR.asI (JR.arg jargs 0))
    let mut l_waterFriction : JV := (JR.asI (JR.arg jargs 1))
    let mut l_collisionFriction : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "FrictionProperties" this #[]
    let _ <- jfields this
    JR.setField this "AIR_FRICTION_NOMINATOR" (JR.asI (<- JR.sub (<- JR.callStatic "FrictionData" "getFrictionDenominator_0" #[]) l_airFriction))
    JR.setField this "COLLISION_FRICTION_NOMINATOR" (JR.asI (<- JR.sub (<- JR.callStatic "FrictionData" "getFrictionDenominator_0" #[]) l_collisionFriction))
    JR.setField this "WATER_FRICTION_NOMINATOR" (JR.asI (<- JR.sub (<- JR.callStatic "FrictionData" "getFrictionDenominator_0" #[]) l_waterFriction))
    pure this

initialize JR.registerClass {
    name := "CharacterFrictionProperties",
    javaName := "org.allbinary.game.behavior.topview.CharacterFrictionProperties",
    super := "FrictionProperties",
    interfaces := #[],
    isInterface := false,
    fields := #[("WATER_FRICTION_NOMINATOR", (JV.int 0)), ("AIR_FRICTION_NOMINATOR", (JV.int 0)), ("COLLISION_FRICTION_NOMINATOR", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getWATER_FRICTION_NOMINATOR_0", #[], false, m_getWATER_FRICTION_NOMINATOR_0), 
        ("getAIR_FRICTION_NOMINATOR_0", #[], false, m_getAIR_FRICTION_NOMINATOR_0), 
        ("getCOLLISION_FRICTION_NOMINATOR_0", #[], false, m_getCOLLISION_FRICTION_NOMINATOR_0), 
        ("jinit_3", #["int", "int", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CharacterFrictionProperties


