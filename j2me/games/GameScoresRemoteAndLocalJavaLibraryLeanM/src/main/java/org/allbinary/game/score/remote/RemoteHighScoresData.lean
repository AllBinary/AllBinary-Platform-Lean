-- Generated Code Do Not Modify
-- package org.allbinary.game.score.remote
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RemoteHighScoresData

def jfields (this : JV) : JM JV := do
    JR.setField this "HIGH_SCORES" (JV.str "HIGH_SCORES")
    JR.setField this "CUSTOMER_USER_NAME" (JV.str "CUSTOMER_USER_NAME")
    JR.setField this "DISPLAY_NAME" (JV.str "DISPLAY_NAME")
    JR.setField this "SCORE" (JV.str "SCORE")
    JR.setField this "GAME_INFO" (JV.str "GAME_INFO")
    JR.setField this "GAME_CONFIGURATION" (JV.str "GAME_CONFIGURATION")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RemoteHighScoresData" "SINGLETON" (<- JR.new "RemoteHighScoresData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "RemoteHighScoresData" "SINGLETON")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RemoteHighScoresData",
    javaName := "org.allbinary.game.score.remote.RemoteHighScoresData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("HIGH_SCORES", JV.null), ("CUSTOMER_USER_NAME", JV.null), ("DISPLAY_NAME", JV.null), ("SCORE", JV.null), ("GAME_INFO", JV.null), ("GAME_CONFIGURATION", JV.null)],
    statics := #[("SINGLETON", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RemoteHighScoresData


