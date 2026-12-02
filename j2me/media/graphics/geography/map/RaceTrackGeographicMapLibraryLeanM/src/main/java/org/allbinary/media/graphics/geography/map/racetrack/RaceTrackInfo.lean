-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RaceTrackInfo

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "id")


def m_setId_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    JR.setField this "id" l_id
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    JR.setField this "name" l_name
    pure JV.null


def m_getQualifyTime_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "qualifyTime"))


def m_setQualifyTime_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_qualifyTime : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "qualifyTime" (JR.asI l_qualifyTime)
    pure JV.null


def m_getWorstContinuePosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "worstContinuePosition"))


def m_setWorstContinuePosition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_worstContinuePosition : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "worstContinuePosition" (JR.asI l_worstContinuePosition)
    pure JV.null


def m_getTotalLaps_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "totalLaps"))


def m_setTotalLaps_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_totalLaps : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "totalLaps" (JR.asI l_totalLaps)
    pure JV.null


def m_getForegroundBasicColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "foregroundBasicColor")


def m_setForegroundBasicColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_foregroundBasicColor : JV := (JR.arg jargs 0)
    JR.setField this "foregroundBasicColor" l_foregroundBasicColor
    pure JV.null


def m_getBackgroundBasicColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "backgroundBasicColor")


def m_setBackgroundBasicColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_backgroundBasicColor : JV := (JR.arg jargs 0)
    JR.setField this "backgroundBasicColor" l_backgroundBasicColor
    pure JV.null


def m_getRaceTrackFrictionProperties_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "raceTrackFrictionProperties")


def m_setRaceTrackFrictionProperties_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raceTrackFrictionProperties : JV := (JR.arg jargs 0)
    JR.setField this "raceTrackFrictionProperties" l_raceTrackFrictionProperties
    pure JV.null


def jinit_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_raceTrackFrictionProperties : JV := (JR.arg jargs 2)
    let mut l_foregroundBasicColor : JV := (JR.arg jargs 3)
    let mut l_backgroundBasicColor : JV := (JR.arg jargs 4)
    let mut l_qualifyTime : JV := (JR.asI (JR.arg jargs 5))
    let mut l_worstContinuePosition : JV := (JR.asI (JR.arg jargs 6))
    let mut l_totalLaps : JV := (JR.asI (JR.arg jargs 7))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "id" l_id
    JR.setField this "name" l_name
    JR.setField this "raceTrackFrictionProperties" l_raceTrackFrictionProperties
    JR.setField this "backgroundBasicColor" l_backgroundBasicColor
    JR.setField this "foregroundBasicColor" l_foregroundBasicColor
    JR.setField this "qualifyTime" (JR.asI l_qualifyTime)
    JR.setField this "worstContinuePosition" (JR.asI l_worstContinuePosition)
    JR.setField this "totalLaps" (JR.asI l_totalLaps)
    pure this

initialize JR.registerClass {
    name := "RaceTrackInfo",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("id", JV.null), ("name", JV.null), ("raceTrackFrictionProperties", JV.null), ("foregroundBasicColor", JV.null), ("backgroundBasicColor", JV.null), ("qualifyTime", (JV.int 0)), ("worstContinuePosition", (JV.int 0)), ("totalLaps", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getId_0", #[], false, m_getId_0), 
        ("setId_1", #["Integer"], false, m_setId_1), 
        ("getName_0", #[], false, m_getName_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("getQualifyTime_0", #[], false, m_getQualifyTime_0), 
        ("setQualifyTime_1", #["int"], false, m_setQualifyTime_1), 
        ("getWorstContinuePosition_0", #[], false, m_getWorstContinuePosition_0), 
        ("setWorstContinuePosition_1", #["int"], false, m_setWorstContinuePosition_1), 
        ("getTotalLaps_0", #[], false, m_getTotalLaps_0), 
        ("setTotalLaps_1", #["int"], false, m_setTotalLaps_1), 
        ("getForegroundBasicColor_0", #[], false, m_getForegroundBasicColor_0), 
        ("setForegroundBasicColor_1", #["BasicColor"], false, m_setForegroundBasicColor_1), 
        ("getBackgroundBasicColor_0", #[], false, m_getBackgroundBasicColor_0), 
        ("setBackgroundBasicColor_1", #["BasicColor"], false, m_setBackgroundBasicColor_1), 
        ("getRaceTrackFrictionProperties_0", #[], false, m_getRaceTrackFrictionProperties_0), 
        ("setRaceTrackFrictionProperties_1", #["RaceTrackFrictionProperties"], false, m_setRaceTrackFrictionProperties_1), 
        ("jinit_8", #["Integer", "String", "RaceTrackFrictionProperties", "BasicColor", "BasicColor", "int", "int", "int"], false, jinit_8)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RaceTrackInfo


