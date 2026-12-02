-- Generated Code Do Not Modify
-- package org.allbinary.game.rts.technology
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UnitTechnologySingletonFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "UnitTechnologySingletonFactory" "instance" (<- JR.new "UnitTechnologySingletonFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "UnitTechnologySingletonFactory" "instance")


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "setDamage_1" #[(JV.int 0)])
    let _ := (<- JR.call this "setHealth_1" #[(JV.int 0)])
    let _ := (<- JR.call this "setReload_1" #[(JV.int 0)])
    let _ := (<- JR.call this "setRepair_1" #[(JV.int 0)])
    let _ := (<- JR.call this "setSpeed_1" #[(JV.int 0)])
    pure JV.null


def m_getDamage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "damage"))


def m_setDamage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_damage : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "damage" (JR.asI l_damage)
    pure JV.null


def m_getHealth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "health"))


def m_setHealth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_health : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "health" (JR.asI l_health)
    pure JV.null


def m_getReload_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "reload"))


def m_setReload_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_reload : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "reload" (JR.asI l_reload)
    pure JV.null


def m_getRepair_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "repair"))


def m_setRepair_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_repair : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "repair" (JR.asI l_repair)
    pure JV.null


def m_getSpeed_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "speed"))


def m_setSpeed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_speed : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "speed" (JR.asI l_speed)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UnitTechnologySingletonFactory",
    javaName := "org.allbinary.game.rts.technology.UnitTechnologySingletonFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("damage", (JV.int 0)), ("health", (JV.int 0)), ("reload", (JV.int 0)), ("repair", (JV.int 0)), ("speed", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_0", #[], false, m_init_0), 
        ("getDamage_0", #[], false, m_getDamage_0), 
        ("setDamage_1", #["int"], false, m_setDamage_1), 
        ("getHealth_0", #[], false, m_getHealth_0), 
        ("setHealth_1", #["int"], false, m_setHealth_1), 
        ("getReload_0", #[], false, m_getReload_0), 
        ("setReload_1", #["int"], false, m_setReload_1), 
        ("getRepair_0", #[], false, m_getRepair_0), 
        ("setRepair_1", #["int"], false, m_setRepair_1), 
        ("getSpeed_0", #[], false, m_getSpeed_0), 
        ("setSpeed_1", #["int"], false, m_setSpeed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UnitTechnologySingletonFactory


