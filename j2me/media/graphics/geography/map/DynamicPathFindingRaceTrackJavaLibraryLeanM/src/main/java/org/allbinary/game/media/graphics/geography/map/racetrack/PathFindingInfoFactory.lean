-- Generated Code Do Not Modify
-- package org.allbinary.game.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathFindingInfoFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "MAX_DIRECTIONS" (JR.asI (JV.int 4))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PathFindingInfoFactory" "instance")


def m_initMax_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_max : JV := (JR.asI (JR.arg jargs 0))
    JR.setStatic "PathFindingInfoFactory" "instance" (<- JR.new "PathFindingInfoFactory" #[(<- JR.new "SimplePathFinderGraphVisitorFactory" #[(JV.int 1), (JV.int 1), (<- JR.getStatic "Integer" "MAX_VALUE")]), l_max])
    pure JV.null


def m_getInstancePathFindingInfo_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_mapArray : JV := (JR.arg jargs 1)
    let mut l_pathFindingInfo : JV := (<- JR.new "PathFindingInfo" #[(<- JR.call (<- JR.getField this "pathFindingInfo") "getPathFindingNodeCostInfoFactoryInterface_0" #[]), (<- JR.new "BasicArrayListS" #[(JV.int 1)]), (<- JR.new "BasicArrayListS" #[(JV.int 1)])])
    let _ := (<- JR.call (<- JR.callStatic "RaceTrackRoadsGeographicMapCellHistoryFactory" "getInstance_0" #[]) "init_0" #[])
    let _ := (<- JR.call this "init_3" #[l_geographicMapInterface, l_pathFindingInfo, l_mapArray])
    let _ := (<- JR.call (<- JR.getField this "basicGeographicMapPathFinder") "init_3" #[l_geographicMapInterface, (<- JR.getField this "basicGeographicMapGraph"), (<- JR.call (<- JR.getField this "pathFinderGraphVisitorFactoryInterface") "getInstance_1" #[l_geographicMapInterface])])
    let _ := (<- JR.call l_pathFindingInfo "setPathFinder_1" #[(<- JR.getField this "basicGeographicMapPathFinder")])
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
    let mut l_geographicMapCellPositionFactory : JV := (<- JR.call l_geographicMapInterface "getGeographicMapCellPositionFactory_0" #[])
    let mut l_cellTypeId : JV := (JR.asI (<- JR.aget (<- JR.aget l_mapArray (<- JR.call l_cellPosition "getRow_0" #[])) (<- JR.call l_cellPosition "getColumn_0" #[])))
    let mut l_geographicMapCellType : JV := (<- JR.call (<- JR.callStatic "GeographicMapCellTypeFactory" "getInstance_0" #[]) "get_1" #[(<- JR.call l_geographicMapInterface "getCellTypeFromMapCellTypeInt_1" #[l_cellTypeId])])
    let mut l_raceTrackGeographicMapCellType : JV := l_geographicMapCellType
    let mut l_allBinaryTiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
    let mut l_pathFindingNodeCostInfoFactoryInterface : JV := (<- JR.call l_pathFindingInfo "getPathFindingNodeCostInfoFactoryInterface_0" #[])
    let mut l_basicGeographicMapUtil : JV := (<- JR.callStatic "BasicGeographicMapUtil" "getInstance_0" #[])
    let mut l_row : JV := (JR.asI (JV.int 0))
    let mut l_column : JV := (JR.asI (JV.int 0))
    let mut l_goingToGeographicMapCellPosition : JV := JV.null
    let mut l_costFromStart : JV := (JR.asI (JV.int 0))
    let mut l_costToEnd : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.getField this "MAX_DIRECTIONS"))) then break
            l_row := (JR.asI (<- JR.call l_basicGeographicMapUtil "getBorderingRow_2" #[l_index, l_cellPosition]))
            l_column := (JR.asI (<- JR.call l_basicGeographicMapUtil "getBorderingColumn_2" #[l_index, l_cellPosition]))
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.lt l_row (<- JR.call l_allBinaryTiledLayer "getRows_0" #[])) (do pure (<- JR.lt l_column (<- JR.call l_allBinaryTiledLayer "getColumns_0" #[])))) (do pure (<- JR.ge l_row (JV.int 0)))) (do pure (<- JR.ge l_column (JV.int 0)))) then
                l_goingToGeographicMapCellPosition := (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[l_column, l_row])
                l_costFromStart := (JR.asI (<- JR.call l_raceTrackGeographicMapCellType "getTravelCost_0" #[]))
                l_costToEnd := (JR.asI l_costFromStart)
                let _ := (<- JR.call l_pathFindingNodeCostInfoFactoryInterface "create_5" #[l_geographicMapInterface, l_goingToGeographicMapCellPosition, l_cellPosition, l_costFromStart, l_costToEnd])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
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


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFinderGraphVisitorFactoryInterface : JV := (JR.arg jargs 0)
    let mut l_max : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "BasePathFindingInfoFactory" this #[]
    let _ <- jfields this
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(JV.str "Using Dynamic Path Finding"), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
    JR.setField this "basicGeographicMapPathFinder" (<- JR.new "BasicGeographicMapPathFinder" #[l_max])
    JR.setField this "pathFindingInfo" (<- JR.new "PathFindingInfo" #[(<- JR.new "PathFindingNodeCostInfoFactory" #[l_max]), (<- JR.new "BasicArrayListS" #[(JV.int 1)]), (<- JR.new "BasicArrayListS" #[(JV.int 1)])])
    JR.setField this "basicGeographicMapGraph" (<- JR.new "BasicGeographicMapGraph" #[(<- JR.call (<- JR.getField this "pathFindingInfo") "getPathFindingNodeCostInfoFactoryInterface_0" #[])])
    JR.setField this "pathFinderGraphVisitorFactoryInterface" l_pathFinderGraphVisitorFactoryInterface
    pure this

initialize JR.registerClass {
    name := "PathFindingInfoFactory",
    javaName := "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory",
    super := "BasePathFindingInfoFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("MAX_DIRECTIONS", (JV.int 0)), ("pathFindingInfo", JV.null), ("basicGeographicMapGraph", JV.null), ("basicGeographicMapPathFinder", JV.null), ("pathFinderGraphVisitorFactoryInterface", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("initMax_1", #["int"], true, m_initMax_1), 
        ("getInstancePathFindingInfo_2", #["BasicGeographicMap", "intArrArr"], false, m_getInstancePathFindingInfo_2), 
        ("init_3", #["BasicGeographicMap", "PathFindingInfo", "intArrArr"], false, m_init_3), 
        ("buildPathFindingNodesForCellPosition_4", #["BasicGeographicMap", "PathFindingInfo", "intArrArr", "GeographicMapCellPosition"], false, m_buildPathFindingNodesForCellPosition_4), 
        ("buildPathFindingNodes_3", #["BasicGeographicMap", "PathFindingInfo", "intArrArr"], false, m_buildPathFindingNodes_3), 
        ("jinit_2", #["PathFinderGraphVisitorFactoryBase", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathFindingInfoFactory


