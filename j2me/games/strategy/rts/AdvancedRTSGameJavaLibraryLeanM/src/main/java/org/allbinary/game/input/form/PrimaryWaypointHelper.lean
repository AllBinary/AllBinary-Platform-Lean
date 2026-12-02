-- Generated Code Do Not Modify
-- package org.allbinary.game.input.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PrimaryWaypointHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "waypointLayer" (<- JR.getStatic "NullPathFindingLayer" "NULL_PATH_FINDING_LAYER")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PrimaryWaypointHelper" "instance" (<- JR.new "PrimaryWaypointHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PrimaryWaypointHelper" "instance")


def m_getWaypointLayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "waypointLayer")


def m_setWaypointLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_waypointLayer : JV := (JR.arg jargs 0)
    JR.setField this "waypointLayer" l_waypointLayer
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PrimaryWaypointHelper",
    javaName := "org.allbinary.game.input.form.PrimaryWaypointHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("waypointLayer", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getWaypointLayer_0", #[], false, m_getWaypointLayer_0), 
        ("setWaypointLayer_1", #["WaypointLayer"], false, m_setWaypointLayer_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PrimaryWaypointHelper


