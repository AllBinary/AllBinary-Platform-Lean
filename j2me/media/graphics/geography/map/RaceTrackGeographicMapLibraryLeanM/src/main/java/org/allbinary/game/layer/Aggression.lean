-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Aggression

def jfields (this : JV) : JM JV := do
    JR.setField this "ram" (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 0)])
    JR.setField this "projectile" (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 0)])
    JR.setField this "drops" (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getRam_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "ram")


def m_setRam_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ram : JV := (JR.arg jargs 0)
    JR.setField this "ram" l_ram
    pure JV.null


def m_getProjectile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "projectile")


def m_setProjectile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_projectile : JV := (JR.arg jargs 0)
    JR.setField this "projectile" l_projectile
    pure JV.null


def m_getDrops_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "drops")


def m_setDrops_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_drops : JV := (JR.arg jargs 0)
    JR.setField this "drops" l_drops
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ram : JV := (JR.arg jargs 0)
    let mut l_projectile : JV := (JR.arg jargs 1)
    let mut l_drops : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setRam_1" #[l_ram])
    let _ := (<- JR.call this "setProjectile_1" #[l_projectile])
    let _ := (<- JR.call this "setDrops_1" #[l_drops])
    pure this

initialize JR.registerClass {
    name := "Aggression",
    javaName := "org.allbinary.game.layer.Aggression",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("ram", JV.null), ("projectile", JV.null), ("drops", JV.null)],
    statics := #[],
    methods := #[
        ("getRam_0", #[], false, m_getRam_0), 
        ("setRam_1", #["Integer"], false, m_setRam_1), 
        ("getProjectile_0", #[], false, m_getProjectile_0), 
        ("setProjectile_1", #["Integer"], false, m_setProjectile_1), 
        ("getDrops_0", #[], false, m_getDrops_0), 
        ("setDrops_1", #["Integer"], false, m_setDrops_1), 
        ("jinit_3", #["Integer", "Integer", "Integer"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Aggression


