-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathFindingNodeCostInfoFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_create_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_goingToGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 2)
    let mut l_costFromStart : JV := (JR.asJ (JR.arg jargs 3))
    let mut l_costToEnd : JV := (JR.asJ (JR.arg jargs 4))
    pure JV.null


def m_getTotalCost_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_comingFromGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 2)
    let mut l_geographicMapCellType : JV := (<- JR.call l_geographicMapInterface "getCellTypeAt_1" #[l_comingFromGeographicMapCellPosition])
    let mut l_geographicMapCellType2 : JV := (<- JR.call l_geographicMapInterface "getCellTypeAt_1" #[l_geographicMapCellPosition])
    let mut l_raceTrackGeographicMapCellType : JV := l_geographicMapCellType
    let mut l_raceTrackGeographicMapCellType2 : JV := l_geographicMapCellType2
    return (JR.asJ (<- JR.add (JR.toJ (<- JR.call l_raceTrackGeographicMapCellType "getTravelCost_0" #[])) (JR.toJ (<- JR.call l_raceTrackGeographicMapCellType2 "getTravelCost_0" #[]))))


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_max : JV := (JR.asI (JR.arg jargs 0))
    let _ <- JR.superInit "PathFindingNodeCostInfoFactoryBase" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PathFindingNodeCostInfoFactory",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory",
    super := "PathFindingNodeCostInfoFactoryBase",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("create_5", #["BasicGeographicMap", "GeographicMapCellPosition", "GeographicMapCellPosition", "long", "long"], false, m_create_5), 
        ("getTotalCost_3", #["BasicGeographicMap", "GeographicMapCellPosition", "GeographicMapCellPosition"], false, m_getTotalCost_3), 
        ("jinit_1", #["int"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathFindingNodeCostInfoFactory


