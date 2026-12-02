-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.game.skill
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GameSkillType

def jfields (this : JV) : JM JV := do
    JR.setField this "SPELL_GAME_SKILL_TYPE" (JV.str "SpellGameSkillType: ")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GameSkillType" "MANA" (<- JR.new "GameSkillType" #[(JV.str "Mana")])
    JR.setStatic "GameSkillType" "REPLENISH" (<- JR.new "GameSkillType" #[(JV.str "Replenish")])
    JR.setStatic "GameSkillType" "TIMED" (<- JR.new "GameSkillType" #[(JV.str "Timed")])
    JR.setStatic "GameSkillType" "ATTACK" (<- JR.new "GameSkillType" #[(JV.str "Attack")])
    JR.setStatic "GameSkillType" "TRANSPORT" (<- JR.new "GameSkillType" #[(JV.str "Transport")])
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    JR.setField this "name" l_name
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.concat (<- JR.getField this "SPELL_GAME_SKILL_TYPE") (<- JR.call this "getName_0" #[]))


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setName_1" #[l_name])
    pure this

initialize JR.registerClass {
    name := "GameSkillType",
    javaName := "org.allbinary.input.automation.module.game.skill.GameSkillType",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("SPELL_GAME_SKILL_TYPE", JV.null), ("name", JV.null)],
    statics := #[("MANA", JV.null), ("REPLENISH", JV.null), ("TIMED", JV.null), ("ATTACK", JV.null), ("TRANSPORT", JV.null)],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GameSkillType


