-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdvancedRTSLayerUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AdvancedRTSLayerUtil" "instance" (<- JR.new "AdvancedRTSLayerUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AdvancedRTSLayerUtil" "instance")


def m_createFakeRTSLayerHashtable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_baseRaceTrackGeographicMap : JV := (JR.arg jargs 0)
    let mut l_hashtable : JV := (<- JR.call (<- JR.callStatic "RTSLayerUtil" "getInstance_0" #[]) "createFakeRTSLayerHashtable_1" #[l_baseRaceTrackGeographicMap])
    let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getStatic "WorkWaypoint" "ID"), (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 50)])])
    return l_hashtable


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AdvancedRTSLayerUtil",
    javaName := "org.allbinary.game.layer.AdvancedRTSLayerUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("createFakeRTSLayerHashtable_1", #["BaseRaceTrackGeographicMap"], false, m_createFakeRTSLayerHashtable_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdvancedRTSLayerUtil


