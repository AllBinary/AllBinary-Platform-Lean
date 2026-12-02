-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RaceTrackGeographicMapCellTypeFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "EMPTY_CELL_TYPE" (<- JR.new "GeographicMapCellType" #[(JV.int 0), (JV.int (-1))])
    JR.setField this "EASY_CELL_TYPE" (<- JR.getField this "EMPTY_CELL_TYPE")
    JR.setField this "FINISH_LINE_ROAD_CELL_TYPE" (<- JR.getStatic "GeographicMapCellType" "NULL_GEOGRAPHIC_MAP_CELL_TYPE")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RaceTrackGeographicMapCellTypeFactory" "instanceC" (<- JR.new "RaceTrackGeographicMapCellTypeFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "RaceTrackGeographicMapCellTypeFactory" "instanceC")


def m_getStartType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "START_LINE_ROAD_CELL_TYPE") "getType_0" #[]))


def m_getEndType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "FINISH_LINE_ROAD_CELL_TYPE") "getType_0" #[]))


def m_getEmptyType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "EMPTY_CELL_TYPE") "getType_0" #[]))


def m_isPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellType : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.ne l_cellType (<- JR.getField this "EMPTY_CELL_TYPE")) (do pure (<- JR.ne l_cellType (<- JR.getField this "EASY_CELL_TYPE")))) then
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GeographicMapCellTypeFactory" this #[]
    let _ <- jfields this
    let mut l_raceTrackGeographicMapCellTypes : JV := (<- JR.callStatic "RaceTrackGeographicMapCellTypes" "getInstance_0" #[])
    JR.setField this "BOTTOM_LEFT_TURN_ROAD_CELL_TYPE" (<- JR.getField l_raceTrackGeographicMapCellTypes "BOTTOM_LEFT_TURN_ROAD_CELL_TYPE")
    JR.setField this "BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE" (<- JR.getField l_raceTrackGeographicMapCellTypes "BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE")
    JR.setField this "TOP_LEFT_TURN_ROAD_CELL_TYPE" (<- JR.getField l_raceTrackGeographicMapCellTypes "TOP_LEFT_TURN_ROAD_CELL_TYPE")
    JR.setField this "TOP_RIGHT_TURN_ROAD_CELL_TYPE" (<- JR.getField l_raceTrackGeographicMapCellTypes "TOP_RIGHT_TURN_ROAD_CELL_TYPE")
    JR.setField this "HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE" (<- JR.getField l_raceTrackGeographicMapCellTypes "HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE")
    JR.setField this "VERTICAL_STRAIGHT_ROAD_CELL_TYPE" (<- JR.getField l_raceTrackGeographicMapCellTypes "VERTICAL_STRAIGHT_ROAD_CELL_TYPE")
    JR.setField this "START_LINE_ROAD_CELL_TYPE" (<- JR.getField l_raceTrackGeographicMapCellTypes "START_LINE_ROAD_CELL_TYPE")
    JR.setField this "DEFAULT_FINISH_LINE_ROAD_CELL_TYPE" (<- JR.getField l_raceTrackGeographicMapCellTypes "DEFAULT_FINISH_LINE_ROAD_CELL_TYPE")
    pure this

initialize JR.registerClass {
    name := "RaceTrackGeographicMapCellTypeFactory",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory",
    super := "GeographicMapCellTypeFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("EMPTY_CELL_TYPE", JV.null), ("EASY_CELL_TYPE", JV.null), ("BOTTOM_LEFT_TURN_ROAD_CELL_TYPE", JV.null), ("BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE", JV.null), ("TOP_LEFT_TURN_ROAD_CELL_TYPE", JV.null), ("TOP_RIGHT_TURN_ROAD_CELL_TYPE", JV.null), ("HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE", JV.null), ("VERTICAL_STRAIGHT_ROAD_CELL_TYPE", JV.null), ("START_LINE_ROAD_CELL_TYPE", JV.null), ("DEFAULT_FINISH_LINE_ROAD_CELL_TYPE", JV.null), ("FINISH_LINE_ROAD_CELL_TYPE", JV.null)],
    statics := #[("instanceC", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getStartType_0", #[], false, m_getStartType_0), 
        ("getEndType_0", #[], false, m_getEndType_0), 
        ("getEmptyType_0", #[], false, m_getEmptyType_0), 
        ("isPath_1", #["GeographicMapCellType"], false, m_isPath_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RaceTrackGeographicMapCellTypeFactory


