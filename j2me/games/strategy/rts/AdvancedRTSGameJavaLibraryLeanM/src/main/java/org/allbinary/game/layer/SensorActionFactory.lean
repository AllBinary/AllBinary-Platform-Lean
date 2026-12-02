-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SensorActionFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "ATTACK" (<- JR.new "SensorAction" #[(JV.str "Attack")])
    JR.setField this "EVADE" (<- JR.new "SensorAction" #[(JV.str "Evade")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "SensorActionFactory" "instance" (<- JR.new "SensorActionFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "SensorActionFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SensorActionFactory",
    javaName := "org.allbinary.game.layer.SensorActionFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("ATTACK", JV.null), ("EVADE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SensorActionFactory


