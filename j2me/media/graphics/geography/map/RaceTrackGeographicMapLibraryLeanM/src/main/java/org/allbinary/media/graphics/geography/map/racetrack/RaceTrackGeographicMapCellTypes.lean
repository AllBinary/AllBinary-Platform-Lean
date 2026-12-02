-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RaceTrackGeographicMapCellTypes

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RaceTrackGeographicMapCellTypes" "instance" (<- JR.new "RaceTrackGeographicMapCellTypes" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "RaceTrackGeographicMapCellTypes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "BOTTOM_LEFT_TURN_ROAD_CELL_TYPE" (<- JR.new "RaceTrackGeographicMapCellType" #[(JV.str "Bottom Left Turn"), (JV.int 1), (JV.int 1), (JV.int 0)])
    JR.setField this "BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE" (<- JR.new "RaceTrackGeographicMapCellType" #[(JV.str "Bottom Right Turn"), (JV.int 2), (JV.int 1), (JV.int 0)])
    JR.setField this "TOP_LEFT_TURN_ROAD_CELL_TYPE" (<- JR.new "RaceTrackGeographicMapCellType" #[(JV.str "Top Left Turn"), (JV.int 3), (JV.int 1), (JV.int 0)])
    JR.setField this "TOP_RIGHT_TURN_ROAD_CELL_TYPE" (<- JR.new "RaceTrackGeographicMapCellType" #[(JV.str "Top Right Turne"), (JV.int 4), (JV.int 1), (JV.int 0)])
    JR.setField this "HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE" (<- JR.new "RaceTrackGeographicMapCellType" #[(JV.str "Horizontal Straight"), (JV.int 5), (JV.int 1), (JV.int 0)])
    JR.setField this "VERTICAL_STRAIGHT_ROAD_CELL_TYPE" (<- JR.new "RaceTrackGeographicMapCellType" #[(JV.str "Vertical Straight"), (JV.int 6), (JV.int 1), (JV.int 0)])
    JR.setField this "START_LINE_ROAD_CELL_TYPE" (<- JR.new "RaceTrackGeographicMapCellType" #[(JV.str "Start Line"), (JV.int 7), (JV.int 1), (JV.int 0)])
    JR.setField this "DEFAULT_FINISH_LINE_ROAD_CELL_TYPE" (<- JR.new "RaceTrackGeographicMapCellType" #[(JV.str "Finish Line"), (JV.int 8), (JV.int 1), (JV.int 0)])
    pure this

initialize JR.registerClass {
    name := "RaceTrackGeographicMapCellTypes",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypes",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("BOTTOM_LEFT_TURN_ROAD_CELL_TYPE", JV.null), ("BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE", JV.null), ("TOP_LEFT_TURN_ROAD_CELL_TYPE", JV.null), ("TOP_RIGHT_TURN_ROAD_CELL_TYPE", JV.null), ("HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE", JV.null), ("VERTICAL_STRAIGHT_ROAD_CELL_TYPE", JV.null), ("START_LINE_ROAD_CELL_TYPE", JV.null), ("DEFAULT_FINISH_LINE_ROAD_CELL_TYPE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RaceTrackGeographicMapCellTypes


