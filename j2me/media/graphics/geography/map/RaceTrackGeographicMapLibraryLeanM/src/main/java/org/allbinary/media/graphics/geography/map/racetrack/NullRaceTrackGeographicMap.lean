-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NullRaceTrackGeographicMap

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "NullRaceTrackGeographicMap" "NULL_RACE_TRACK_GEOGRAPHIC_MAP" (<- JR.new "NullRaceTrackGeographicMap" #[])
    pure JV.null


def m_getId_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getAllBinaryTiledLayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getCellPositionsAt_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_currentCellPositionArray : JV := (JR.arg jargs 1)
    let mut l_cellPositionArray : JV := (JR.arg jargs 2)
    throw (<- JR.new "RuntimeException" #[])


def m_getCellPositionAtXY_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    throw (<- JR.new "RuntimeException" #[])


def m_getCellPositionAtXYNoThrow_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    throw (<- JR.new "RuntimeException" #[])


def m_getCellTypeFromMapCellTypeInt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellTypeId : JV := (JR.asI (JR.arg jargs 0))
    throw (<- JR.new "RuntimeException" #[])


def m_getCellTypeAtXY_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    throw (<- JR.new "RuntimeException" #[])


def m_getCellTypeAt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_getGeographicMapCellPositionFactory_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getGeographicMapCellPositionFactoryInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getForegroundBasicColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getBackgroundBasicColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getRaceTrackInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_setRaceTrackInfo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_aRaceTrackInfo : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_getRaceTrackData_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_setRaceTrackData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raceTrackData : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NullRaceTrackGeographicMap",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap",
    super := "Object",
    interfaces := #["RaceTrackGeographicMapInterface"],
    isInterface := false,
    fields := #[],
    statics := #[("NULL_RACE_TRACK_GEOGRAPHIC_MAP", JV.null)],
    methods := #[
        ("getId_0", #[], false, m_getId_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("getAllBinaryTiledLayer_0", #[], false, m_getAllBinaryTiledLayer_0), 
        ("getCellPositionsAt_3", #["Layer", "GeographicMapCellPositionArrArr", "GeographicMapCellPositionArrArr"], false, m_getCellPositionsAt_3), 
        ("getCellPositionAtXY_2", #["int", "int"], false, m_getCellPositionAtXY_2), 
        ("getCellPositionAtXYNoThrow_2", #["int", "int"], false, m_getCellPositionAtXYNoThrow_2), 
        ("getCellTypeFromMapCellTypeInt_1", #["int"], false, m_getCellTypeFromMapCellTypeInt_1), 
        ("getCellTypeAtXY_2", #["int", "int"], false, m_getCellTypeAtXY_2), 
        ("getCellTypeAt_1", #["GeographicMapCellPosition"], false, m_getCellTypeAt_1), 
        ("getGeographicMapCellPositionFactory_0", #[], false, m_getGeographicMapCellPositionFactory_0), 
        ("getGeographicMapCellPositionFactoryInterface_0", #[], false, m_getGeographicMapCellPositionFactoryInterface_0), 
        ("getForegroundBasicColor_0", #[], false, m_getForegroundBasicColor_0), 
        ("getBackgroundBasicColor_0", #[], false, m_getBackgroundBasicColor_0), 
        ("getRaceTrackInfo_0", #[], false, m_getRaceTrackInfo_0), 
        ("setRaceTrackInfo_1", #["RaceTrackInfo"], false, m_setRaceTrackInfo_1), 
        ("getRaceTrackData_0", #[], false, m_getRaceTrackData_0), 
        ("setRaceTrackData_1", #["RaceTrackData"], false, m_setRaceTrackData_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NullRaceTrackGeographicMap


