-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.log.config.type
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LogConfigTypeFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "NO_DESCRIPTION" (JV.str "No Description")
    JR.setField this "INIT_SERVER" (<- JR.new "LogConfigType" #[(JV.str "Init Server"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "LOBBY_SERVER" (<- JR.new "LogConfigType" #[(JV.str "Lobby Server"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "GAME_SERVER" (<- JR.new "LogConfigType" #[(JV.str "Game Server"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "GAME_SIMULATOR" (<- JR.new "LogConfigType" #[(JV.str "Game Simulator"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "CUSTOM_TYPES" (<- JR.new "LogConfigType" #[(JV.str "Custom Types"), (<- JR.getField this "NO_DESCRIPTION")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "LogConfigTypeFactory" "instance" (<- JR.new "LogConfigTypeFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "LogConfigTypeFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "add_1" #[(<- JR.getField this "INIT_SERVER")])
    pure this

initialize JR.registerClass {
    name := "LogConfigTypeFactory",
    javaName := "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NO_DESCRIPTION", JV.null), ("INIT_SERVER", JV.null), ("LOBBY_SERVER", JV.null), ("GAME_SERVER", JV.null), ("GAME_SIMULATOR", JV.null), ("CUSTOM_TYPES", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LogConfigTypeFactory


