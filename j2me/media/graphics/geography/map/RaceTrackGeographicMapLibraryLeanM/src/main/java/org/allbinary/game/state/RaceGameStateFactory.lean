-- Generated Code Do Not Modify
-- package org.allbinary.game.state
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RaceGameStateFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "START_GAME_STATE" (<- JR.call (<- JR.callStatic "GameStateFactory" "getInstance_0" #[]) "createGameState_1" #[(JV.str "START_GAME_STATE")])
    JR.setField this "YELLOW_LIGHT_GAME_STATE" (<- JR.call (<- JR.callStatic "GameStateFactory" "getInstance_0" #[]) "createGameState_1" #[(JV.str "YELLOW_LIGHT_GAME_STATE")])
    JR.setField this "RED_LIGHT_GAME_STATE" (<- JR.call (<- JR.callStatic "GameStateFactory" "getInstance_0" #[]) "createGameState_1" #[(JV.str "RED_LIGHT_GAME_STATE")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RaceGameStateFactory" "instance" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getStatic "RaceGameStateFactory" "instance") (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "RaceGameStateFactory" "instance" (<- JR.new "RaceGameStateFactory" #[])
        pure ()
    return (<- JR.getStatic "RaceGameStateFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RaceGameStateFactory",
    javaName := "org.allbinary.game.state.RaceGameStateFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("START_GAME_STATE", JV.null), ("YELLOW_LIGHT_GAME_STATE", JV.null), ("RED_LIGHT_GAME_STATE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RaceGameStateFactory


