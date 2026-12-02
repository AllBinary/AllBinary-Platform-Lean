-- Generated Code Do Not Modify
-- package org.allbinary.game.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathFindingInfoFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PathFindingInfoFactory" "instance" (<- JR.new "PathFindingInfoFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PathFindingInfoFactory" "instance")


def m_initMax_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_max : JV := (JR.asI (JR.arg jargs 0))
    JR.setStatic "PathFindingInfoFactory" "MAX" (JR.asI l_max)
    pure JV.null


def m_getInstancePathFindingInfo_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_mapArray : JV := (JR.arg jargs 1)
    let mut l_pathFindingInfo : JV := (<- JR.new "PathFindingInfo" #[(<- JR.call (<- JR.getField this "pathFindingInfo") "getPathFindingNodeCostInfoFactoryInterface_0" #[]), (<- JR.new "BasicArrayListS" #[(JV.int 1)]), (<- JR.new "BasicArrayListS" #[(JV.int 1)])])
    let _ := (<- JR.call (<- JR.callStatic "RaceTrackRoadsGeographicMapCellHistoryFactory" "getInstance_0" #[]) "init_0" #[])
    let _ := (<- JR.call this "init_3" #[l_geographicMapInterface, l_pathFindingInfo, l_mapArray])
    let _ := (<- JR.call (<- JR.getField this "pathFinder") "init_1" #[l_geographicMapInterface])
    let _ := (<- JR.call l_pathFindingInfo "setPathFinder_1" #[(<- JR.getField this "pathFinder")])
    return l_pathFindingInfo


def m_init_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_pathFindingInfo : JV := (JR.arg jargs 1)
    let mut l_mapArray : JV := (JR.arg jargs 2)
    let _ := (<- JR.callSuper "BasePathFindingInfoFactory" this "init_3" #[l_geographicMapInterface, l_pathFindingInfo, l_mapArray])
    let _ := (<- JR.call this "buildPathFindingNodes_3" #[l_geographicMapInterface, l_pathFindingInfo, l_mapArray])
    pure JV.null


def m_buildPathFindingNodesForCellPosition_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_pathFindingInfo : JV := (JR.arg jargs 1)
    let mut l_mapArray : JV := (JR.arg jargs 2)
    let mut l_cellPosition : JV := (JR.arg jargs 3)
    pure JV.null


def m_buildPathFindingNodes_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_pathFindingInfo : JV := (JR.arg jargs 1)
    let mut l_mapArray : JV := (JR.arg jargs 2)
    let mut l_geographicMapCellPositionFactory : JV := (<- JR.call l_geographicMapInterface "getGeographicMapCellPositionFactory_0" #[])
    let mut l_allBinaryTiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
    let mut l_totalColumns : JV := (JR.asI (<- JR.call l_allBinaryTiledLayer "getColumns_0" #[]))
    let mut l_totalRows : JV := (JR.asI (<- JR.call l_allBinaryTiledLayer "getRows_0" #[]))
    if true then
        let mut l_column : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_column l_totalColumns)) then break
            if true then
                let mut l_row : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_row l_totalRows)) then break
                    let _ := (<- JR.call this "buildPathFindingNodesForCellPosition_4" #[l_geographicMapInterface, l_pathFindingInfo, l_mapArray, (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[l_column, l_row])])
                    l_row := (JR.inc l_row)
                    pure ()
                pure ()
            l_column := (JR.inc l_column)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BasePathFindingInfoFactory" this #[]
    let _ <- jfields this
    JR.setField this "pathFindingInfo" (<- JR.new "PathFindingInfo" #[(<- JR.new "PathFindingNodeCostInfoFactory" #[(<- JR.getStatic "PathFindingInfoFactory" "MAX")]), (<- JR.new "BasicArrayListS" #[(JV.int 1)]), (<- JR.new "BasicArrayListS" #[(JV.int 1)])])
    JR.setField this "pathFinder" (<- JR.new "PathFinder" #[])
    pure this

initialize JR.registerClass {
    name := "PathFindingInfoFactory",
    javaName := "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory",
    super := "BasePathFindingInfoFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("pathFindingInfo", JV.null), ("pathFinder", JV.null)],
    statics := #[("instance", JV.null), ("MAX", (JR.asI (JV.int 32768)))],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("initMax_1", #["int"], true, m_initMax_1), 
        ("getInstancePathFindingInfo_2", #["BasicGeographicMap", "intArrArr"], false, m_getInstancePathFindingInfo_2), 
        ("init_3", #["BasicGeographicMap", "PathFindingInfo", "intArrArr"], false, m_init_3), 
        ("buildPathFindingNodesForCellPosition_4", #["BasicGeographicMap", "PathFindingInfo", "intArrArr", "GeographicMapCellPosition"], false, m_buildPathFindingNodesForCellPosition_4), 
        ("buildPathFindingNodes_3", #["BasicGeographicMap", "PathFindingInfo", "intArrArr"], false, m_buildPathFindingNodes_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathFindingInfoFactory


