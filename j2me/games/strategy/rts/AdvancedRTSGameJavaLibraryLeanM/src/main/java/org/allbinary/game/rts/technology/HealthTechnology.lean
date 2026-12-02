-- Generated Code Do Not Modify
-- package org.allbinary.game.rts.technology
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HealthTechnology

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isCompleted_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_getPercentComplete_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def m_getLevel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "level"))


def m_getMaxLevel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "maxLevel"))


def m_getCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def m_downgrade_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_getDowngradeCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def m_isDowngradeable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_getUpgradeCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.mul ((<- JR.mul (<- JR.call this "getLevel_0" #[]) (<- JR.call this "getLevel_0" #[]))) (JV.int 1000)))


def m_isUpgradeable_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.lt (<- JR.call this "getLevel_0" #[]) (<- JR.call this "getMaxLevel_0" #[])) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_upgrade_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "level" (JR.inc (<- JR.getField this "level"))
    let mut l_unitTechnologySingletonFactory : JV := (<- JR.callStatic "UnitTechnologySingletonFactory" "getInstance_0" #[])
    let _ := (<- JR.call l_unitTechnologySingletonFactory "setHealth_1" #[(<- JR.add (<- JR.call l_unitTechnologySingletonFactory "getHealth_0" #[]) ((<- JR.mul (<- JR.call this "getLevel_0" #[]) (JV.int 100))))])
    pure JV.null


def m_isSelfUpgradeable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxLevel : JV := (JR.asI (JR.arg jargs 0))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "maxLevel" (JR.asI l_maxLevel)
    pure this

initialize JR.registerClass {
    name := "HealthTechnology",
    javaName := "org.allbinary.game.rts.technology.HealthTechnology",
    super := "Object",
    interfaces := #["RTSInterface"],
    isInterface := false,
    fields := #[("level", (JV.int 0)), ("maxLevel", (JV.int 0))],
    statics := #[],
    methods := #[
        ("isCompleted_0", #[], false, m_isCompleted_0), 
        ("getPercentComplete_0", #[], false, m_getPercentComplete_0), 
        ("getLevel_0", #[], false, m_getLevel_0), 
        ("getMaxLevel_0", #[], false, m_getMaxLevel_0), 
        ("getCost_0", #[], false, m_getCost_0), 
        ("downgrade_0", #[], false, m_downgrade_0), 
        ("getDowngradeCost_0", #[], false, m_getDowngradeCost_0), 
        ("isDowngradeable_0", #[], false, m_isDowngradeable_0), 
        ("getUpgradeCost_0", #[], false, m_getUpgradeCost_0), 
        ("isUpgradeable_0", #[], false, m_isUpgradeable_0), 
        ("upgrade_0", #[], false, m_upgrade_0), 
        ("isSelfUpgradeable_0", #[], false, m_isSelfUpgradeable_0), 
        ("jinit_1", #["int"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HealthTechnology


