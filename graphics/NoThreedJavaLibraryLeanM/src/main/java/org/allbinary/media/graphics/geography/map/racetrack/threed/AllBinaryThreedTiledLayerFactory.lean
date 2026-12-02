-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack.threed
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryThreedTiledLayerFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AllBinaryThreedTiledLayerFactory" "instance" (<- JR.new "AllBinaryThreedTiledLayerFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AllBinaryThreedTiledLayerFactory" "instance")


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raceTrackInfo : JV := (JR.arg jargs 0)
    let mut l_raceTrackData : JV := (JR.arg jargs 1)
    throw (<- JR.new "Exception" #[(JV.str "No Threed")])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AllBinaryThreedTiledLayerFactory",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.threed.AllBinaryThreedTiledLayerFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_2", #["RaceTrackInfo", "RaceTrackData"], false, m_getInstance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllBinaryThreedTiledLayerFactory


