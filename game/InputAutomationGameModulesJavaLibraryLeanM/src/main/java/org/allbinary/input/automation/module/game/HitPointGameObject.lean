-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.game
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HitPointGameObject

def jfields (this : JV) : JM JV := do
    JR.setField this "damaged" (JV.bool false)
    JR.setField this "closeDeath" (JV.bool false)
    JR.setField this "HP_LABEL" (JV.str "HP: ")
    JR.setField this "IS_DAMAGED_LABEL" (JV.str "isDamaged: ")
    JR.setField this "IS_CLOSE_DEATH_LABEL" (JV.str "isCloseDeath: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isMoreThan_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_aFloat : JV := (JR.asF (JR.arg jargs 0))
    if JR.truth (<- JR.gt (<- JR.call (<- JR.aget (<- JR.callInherited this "HitPointGameObject" "getRatios_0" #[]) (<- JR.sub (<- JR.alen (<- JR.callInherited this "HitPointGameObject" "getRatios_0" #[])) (JV.int 1))) "doubleValue_0" #[]) (JR.toD l_aFloat)) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_isCloseDeath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "closeDeath")


def m_setCloseDeath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_closeDeath : JV := (JR.arg jargs 0)
    JR.setField this "closeDeath" l_closeDeath
    pure JV.null


def m_isDamaged_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "damaged")


def m_setDamaged_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_damaged : JV := (JR.arg jargs 0)
    JR.setField this "damaged" l_damaged
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "HP_LABEL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callSuper "MeteredGameObject" this "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "IS_DAMAGED_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call this "isDamaged_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "IS_CLOSE_DEATH_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call this "isCloseDeath_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_minX : JV := (JR.arg jargs 1)
    let mut l_maxX : JV := (JR.arg jargs 2)
    let mut l_y : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "MeteredGameObject" this #[l_bufferedImage, l_minX, l_maxX, l_y]
    let _ <- jfields this
    if JR.truth (<- JR.lt (<- JR.call (<- JR.aget (<- JR.callInherited this "HitPointGameObject" "getRatios_0" #[]) (<- JR.sub (<- JR.alen l_bufferedImage) (JV.int 1))) "doubleValue_0" #[]) (JR.toD (JV.float 1.0))) then
        let _ := (<- JR.call this "setDamaged_1" #[(JV.bool true)])
        pure ()
    else
        let _ := (<- JR.call this "setDamaged_1" #[(JV.bool false)])
        pure ()
    if JR.truth (<- JR.gt (<- JR.call (<- JR.aget (<- JR.callInherited this "HitPointGameObject" "getRatios_0" #[]) (<- JR.sub (<- JR.alen l_bufferedImage) (JV.int 1))) "doubleValue_0" #[]) (JR.toD (JV.float 0.25))) then
        JR.setField this "closeDeath" (JV.bool false)
        pure ()
    else
        JR.setField this "closeDeath" (JV.bool true)
        pure ()
    pure this

initialize JR.registerClass {
    name := "HitPointGameObject",
    javaName := "org.allbinary.input.automation.module.game.HitPointGameObject",
    super := "MeteredGameObject",
    interfaces := #["HitPointGameObjectInterface"],
    isInterface := false,
    fields := #[("damaged", (JV.bool false)), ("closeDeath", (JV.bool false)), ("HP_LABEL", JV.null), ("IS_DAMAGED_LABEL", JV.null), ("IS_CLOSE_DEATH_LABEL", JV.null)],
    statics := #[],
    methods := #[
        ("isMoreThan_1", #["float"], false, m_isMoreThan_1), 
        ("isCloseDeath_0", #[], false, m_isCloseDeath_0), 
        ("setCloseDeath_1", #["boolean"], false, m_setCloseDeath_1), 
        ("isDamaged_0", #[], false, m_isDamaged_0), 
        ("setDamaged_1", #["boolean"], false, m_setDamaged_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_4", #["BufferedImageArr", "Integer", "Integer", "Integer"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HitPointGameObject


