-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.game.skill
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GameSkill

def jfields (this : JV) : JM JV := do
    JR.setField this "GAME_SKILL_LABEL" (JV.str "GameSkill: ")
    JR.setField this "EXTRA_LABEL" (JV.str "Extra: ")
    JR.setField this "TIME_LABEL" (JV.str "Time: ")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GameSkill" "hashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    pure JV.null


def m_getGameSkillType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "gameSkillType")


def m_setGameSkillType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameSkillType : JV := (JR.arg jargs 0)
    JR.setField this "gameSkillType" l_gameSkillType
    pure JV.null


def m_getExtra_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "extra")


def m_setExtra_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_extra : JV := (JR.arg jargs 0)
    JR.setField this "extra" l_extra
    pure JV.null


def m_getTime_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "time"))


def m_setTime_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_time : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "time" (JR.asI l_time)
    pure JV.null


def m_addProperty_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameSkillPropertyInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "vector") "add_1" #[l_gameSkillPropertyInterface])
    pure JV.null


def m_getProperties_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "vector")


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameSkillType : JV := (JR.arg jargs 0)
    let mut l_extra : JV := (JR.arg jargs 1)
    return (<- JR.call (<- JR.getStatic "GameSkill" "hashMap") "get_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_gameSkillType "getName_0" #[])]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[l_extra]) "toString_0" #[])])


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "GAME_SKILL_LABEL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call this "getGameSkillType_0" #[]) "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "EXTRA_LABEL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getExtra_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "TIME_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(JR.toJ (<- JR.call this "getTime_0" #[]))])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameSkillType : JV := (JR.arg jargs 0)
    let mut l_extra : JV := (JR.arg jargs 1)
    let mut l_time : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setGameSkillType_1" #[l_gameSkillType])
    let _ := (<- JR.call this "setExtra_1" #[l_extra])
    let _ := (<- JR.call this "setTime_1" #[l_time])
    JR.setField this "vector" (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call (<- JR.getStatic "GameSkill" "hashMap") "put_2" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call (<- JR.call this "getGameSkillType_0" #[]) "getName_0" #[])]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[l_extra]) "toString_0" #[]), this])
    pure this

initialize JR.registerClass {
    name := "GameSkill",
    javaName := "org.allbinary.input.automation.module.game.skill.GameSkill",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("gameSkillType", JV.null), ("extra", JV.null), ("time", (JV.int 0)), ("vector", JV.null), ("GAME_SKILL_LABEL", JV.null), ("EXTRA_LABEL", JV.null), ("TIME_LABEL", JV.null)],
    statics := #[("hashMap", JV.null)],
    methods := #[
        ("getGameSkillType_0", #[], false, m_getGameSkillType_0), 
        ("setGameSkillType_1", #["GameSkillType"], false, m_setGameSkillType_1), 
        ("getExtra_0", #[], false, m_getExtra_0), 
        ("setExtra_1", #["String"], false, m_setExtra_1), 
        ("getTime_0", #[], false, m_getTime_0), 
        ("setTime_1", #["int"], false, m_setTime_1), 
        ("addProperty_1", #["GameSkillPropertyInterface"], false, m_addProperty_1), 
        ("getProperties_0", #[], false, m_getProperties_0), 
        ("getInstance_2", #["GameSkillType", "String"], true, m_getInstance_2), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_3", #["GameSkillType", "String", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GameSkill


