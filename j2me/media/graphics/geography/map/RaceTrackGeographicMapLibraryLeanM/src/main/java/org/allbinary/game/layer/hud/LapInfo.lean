-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.hud
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LapInfo

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "LapInfo" "NULL_LAP_INFO" (<- JR.new "LapInfo" #[(JV.int (-1))])
    pure JV.null


def m_add_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "numberOfLaps" (JR.inc (<- JR.getField this "numberOfLaps"))
    pure JV.null


def m_getCurrentLap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "numberOfLaps"))


def m_getTotalLaps_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "totalLaps"))


def m_isDone_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ge (<- JR.getField this "numberOfLaps") (<- JR.getField this "totalLaps")) then
        return (JV.bool true)
    return (JV.bool false)


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "isDone: ")])
    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call this "isDone_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " CurrentLap: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call this "getCurrentLap_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Total Laps: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call this "getTotalLaps_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_totalLaps : JV := (JR.asI (JR.arg jargs 0))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "totalLaps" (JR.asI l_totalLaps)
    JR.setField this "numberOfLaps" (JR.asI (JV.int 1))
    pure this

initialize JR.registerClass {
    name := "LapInfo",
    javaName := "org.allbinary.game.layer.hud.LapInfo",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("numberOfLaps", (JV.int 0)), ("totalLaps", (JV.int 0))],
    statics := #[("NULL_LAP_INFO", JV.null)],
    methods := #[
        ("add_0", #[], false, m_add_0), 
        ("getCurrentLap_0", #[], false, m_getCurrentLap_0), 
        ("getTotalLaps_0", #[], false, m_getTotalLaps_0), 
        ("isDone_0", #[], false, m_isDone_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["int"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LapInfo


