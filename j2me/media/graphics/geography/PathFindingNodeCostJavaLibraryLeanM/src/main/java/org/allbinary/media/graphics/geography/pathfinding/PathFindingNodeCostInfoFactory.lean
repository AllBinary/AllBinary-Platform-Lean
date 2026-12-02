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
    let _ := (<- JR.call this "getInstance_4" #[l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd])
    pure JV.null


def m_getInstance_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_goingToGeographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_costFromStart : JV := (JR.asJ (JR.arg jargs 2))
    let mut l_costToEnd : JV := (JR.asJ (JR.arg jargs 3))
    let mut l_pathFindingNodeCostInfo : JV := (<- JR.call this "getInstance_2" #[l_goingToGeographicMapCellPosition, l_geographicMapCellPosition])
    if JR.truth (<- JR.eq l_pathFindingNodeCostInfo JV.null) then
        l_pathFindingNodeCostInfo := (<- JR.new "PathFindingNodeCostInfo" #[l_costFromStart, l_costToEnd])
        let _ := (<- JR.call l_pathFindingNodeCostInfo "setCalculatedTotalCost_0" #[])
        JR.aset (<- JR.aget (<- JR.getField this "pathFindingNodeCostInfoAdjacencyList") (<- JR.call l_geographicMapCellPosition "getId_0" #[])) (<- JR.call l_goingToGeographicMapCellPosition "getId_0" #[]) l_pathFindingNodeCostInfo
        pure ()
    else
        let _ := (<- JR.call l_pathFindingNodeCostInfo "setCostFromStart_1" #[l_costFromStart])
        let _ := (<- JR.call l_pathFindingNodeCostInfo "setCostToEnd_1" #[l_costToEnd])
        let _ := (<- JR.call l_pathFindingNodeCostInfo "setCalculatedTotalCost_0" #[])
        pure ()
    return l_pathFindingNodeCostInfo


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_goingToFromGeographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 1)
    return (<- JR.aget (<- JR.aget (<- JR.getField this "pathFindingNodeCostInfoAdjacencyList") (<- JR.call l_geographicMapCellPosition "getId_0" #[])) (<- JR.call l_goingToFromGeographicMapCellPosition "getId_0" #[]))


def m_getTotalCost_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_comingFromGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 2)
    return (JR.asJ (<- JR.getField (<- JR.call this "getInstance_2" #[l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition]) "totalCostP"))


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_max : JV := (JR.asI (JR.arg jargs 0))
    let _ <- JR.superInit "PathFindingNodeCostInfoFactoryBase" this #[]
    let _ <- jfields this
    JR.setField this "pathFindingNodeCostInfoAdjacencyList" (<- JR.newArray "L" 2 #[l_max, l_max])
    pure this

initialize JR.registerClass {
    name := "PathFindingNodeCostInfoFactory",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory",
    super := "PathFindingNodeCostInfoFactoryBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("pathFindingNodeCostInfoAdjacencyList", JV.null)],
    statics := #[],
    methods := #[
        ("create_5", #["BasicGeographicMap", "GeographicMapCellPosition", "GeographicMapCellPosition", "long", "long"], false, m_create_5), 
        ("getInstance_4", #["GeographicMapCellPosition", "GeographicMapCellPosition", "long", "long"], false, m_getInstance_4), 
        ("getInstance_2", #["GeographicMapCellPosition", "GeographicMapCellPosition"], false, m_getInstance_2), 
        ("getTotalCost_3", #["BasicGeographicMap", "GeographicMapCellPosition", "GeographicMapCellPosition"], false, m_getTotalCost_3), 
        ("jinit_1", #["int"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathFindingNodeCostInfoFactory


