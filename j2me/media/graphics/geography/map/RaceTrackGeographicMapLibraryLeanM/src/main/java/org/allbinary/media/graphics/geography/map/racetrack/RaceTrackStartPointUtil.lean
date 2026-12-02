-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RaceTrackStartPointUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_pathFindingInfo : JV := (JR.arg jargs 1)
    let mut l_index : JV := (JR.asI (JR.arg jargs 2))
    let mut l_list : JV := (<- JR.call l_pathFindingInfo "getStartPathFindingNodeList_0" #[])
    let mut l_startPathFindingNode : JV := (<- JR.call l_list "get_1" #[l_index])
    let mut l_geographicMapCellPosition : JV := (<- JR.getField l_startPathFindingNode "geographicMapCellPosition")
    let mut l_point : JV := (<- JR.call l_geographicMapCellPosition "getPoint_0" #[])
    return (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(<- JR.call l_point "getX_0" #[]), (<- JR.add (<- JR.call l_point "getY_0" #[]) (<- JR.call (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[]) "getHalfCellHeight_0" #[]))])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RaceTrackStartPointUtil",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackStartPointUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("get_3", #["BasicGeographicMap", "PathFindingInfo", "int"], true, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RaceTrackStartPointUtil


