-- Generated Code Do Not Modify
-- package org.allbinary.game.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathFinderGraphHackVisitor

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_visit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graph : JV := (JR.arg jargs 0)
    let mut l_startPathFindingNodeList : JV := (JR.arg jargs 1)
    let mut l_endPathFindingNodeList : JV := (JR.arg jargs 2)
    let _ := (<- JR.call this "fixStart_2" #[l_graph, l_startPathFindingNodeList])
    let _ := (<- JR.call this "fixEnd_2" #[l_graph, l_endPathFindingNodeList])
    let _ := (<- JR.call this "fixOverPassEdges_1" #[l_graph])
    pure JV.null


def m_fixStart_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graph : JV := (JR.arg jargs 0)
    let mut l_startPathFindingNodeList : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPositionFactory : JV := (<- JR.call (<- JR.getInherited this "PathFinderGraphHackVisitor" "geographicMapInterface") "getGeographicMapCellPositionFactory_0" #[])
    let mut l_tiledLayer : JV := (<- JR.call (<- JR.getInherited this "PathFinderGraphHackVisitor" "geographicMapInterface") "getAllBinaryTiledLayer_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_startPathFindingNodeList "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_startPathFindingNode : JV := (<- JR.call l_startPathFindingNodeList "get_1" #[l_index])
            let mut l_geographicMapCellPosition : JV := (<- JR.getField l_startPathFindingNode "geographicMapCellPosition")
            let mut l_column : JV := (JR.asI (<- JR.call l_geographicMapCellPosition "getColumn_0" #[]))
            let mut l_row : JV := (JR.asI (<- JR.call l_geographicMapCellPosition "getRow_0" #[]))
            let mut l_nextRow : JV := (JR.asI (<- JR.add l_row (JV.int 1)))
            if JR.truth (<- JR.call l_tiledLayer "isOnTileLayer_2" #[l_column, l_nextRow]) then
                let mut l_geographicMapCellPositionNeighbor : JV := (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[l_column, l_nextRow])
                let _ := (<- JR.call l_graph "removeEdge_2" #[l_geographicMapCellPosition, l_geographicMapCellPositionNeighbor])
                pure ()
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    pure JV.null


def m_fixEnd_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graph : JV := (JR.arg jargs 0)
    let mut l_endPathFindingNodeList : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPositionFactory : JV := (<- JR.call (<- JR.getInherited this "PathFinderGraphHackVisitor" "geographicMapInterface") "getGeographicMapCellPositionFactory_0" #[])
    let mut l_tiledLayer : JV := (<- JR.call (<- JR.getInherited this "PathFinderGraphHackVisitor" "geographicMapInterface") "getAllBinaryTiledLayer_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_endPathFindingNodeList "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_endPathFindingNode : JV := (<- JR.call l_endPathFindingNodeList "get_1" #[l_index])
            let mut l_geographicMapCellPosition : JV := (<- JR.getField l_endPathFindingNode "geographicMapCellPosition")
            let _ := (<- JR.call l_graph "addVertex_1" #[l_geographicMapCellPosition])
            let mut l_column : JV := (JR.asI (<- JR.call l_geographicMapCellPosition "getColumn_0" #[]))
            let mut l_row : JV := (JR.asI (<- JR.call l_geographicMapCellPosition "getRow_0" #[]))
            let mut l_nextRow : JV := (JR.asI (<- JR.add l_row (JV.int 1)))
            if JR.truth (<- JR.call l_tiledLayer "isOnTileLayer_2" #[l_column, l_nextRow]) then
                let mut l_geographicMapCellPositionNeighbor : JV := (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[l_column, l_nextRow])
                let _ := (<- JR.call l_graph "addEdge_2" #[l_geographicMapCellPosition, l_geographicMapCellPositionNeighbor])
                pure ()
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    pure JV.null


def m_fixOverPassEdges_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graph : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPositionFactory : JV := (<- JR.call (<- JR.getInherited this "PathFinderGraphHackVisitor" "geographicMapInterface") "getGeographicMapCellPositionFactory_0" #[])
    let mut l_raceTrackGeographicMap : JV := (<- JR.getInherited this "PathFinderGraphHackVisitor" "geographicMapInterface")
    let mut l_CellPositionArray : JV := (<- JR.call (<- JR.call l_raceTrackGeographicMap "getRaceTrackData_0" #[]) "getOverPassGeographicMapCellPositionArray_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.alen l_CellPositionArray) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_overPassGeographicMapCellPosition : JV := (<- JR.aget l_CellPositionArray l_index)
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Fixing Over Pass: ") (<- JR.call l_overPassGeographicMapCellPosition "getColumn_0" #[])) (JV.str ", ")) (<- JR.call l_overPassGeographicMapCellPosition "getRow_0" #[])), this, (JV.str "fixOverPassEdges")])
            let mut l_underPassGeographicMapCellPosition : JV := (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[(<- JR.call l_overPassGeographicMapCellPosition "getColumn_0" #[]), (<- JR.call l_overPassGeographicMapCellPosition "getRow_0" #[])])
            let mut l_rightUnderPassGeographicMapCellPosition : JV := (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[(<- JR.add (<- JR.call l_overPassGeographicMapCellPosition "getColumn_0" #[]) (JV.int 1)), (<- JR.call l_overPassGeographicMapCellPosition "getRow_0" #[])])
            let mut l_leftUnderPassGeographicMapCellPosition : JV := (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[(<- JR.sub (<- JR.call l_overPassGeographicMapCellPosition "getColumn_0" #[]) (JV.int 1)), (<- JR.call l_overPassGeographicMapCellPosition "getRow_0" #[])])
            let _ := (<- JR.call l_graph "removeEdge_2" #[l_underPassGeographicMapCellPosition, l_rightUnderPassGeographicMapCellPosition])
            let _ := (<- JR.call l_graph "removeEdge_2" #[l_underPassGeographicMapCellPosition, l_leftUnderPassGeographicMapCellPosition])
            let _ := (<- JR.call l_graph "addVertex_1" #[l_overPassGeographicMapCellPosition])
            let _ := (<- JR.call l_graph "addEdge_2" #[l_overPassGeographicMapCellPosition, l_rightUnderPassGeographicMapCellPosition])
            let _ := (<- JR.call l_graph "addEdge_2" #[l_overPassGeographicMapCellPosition, l_leftUnderPassGeographicMapCellPosition])
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    pure JV.null


def m_fixPath_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startPathFindingNodeList : JV := (JR.arg jargs 0)
    let mut l_endPathFindingNodeList : JV := (JR.arg jargs 1)
    let mut l_pathList : JV := (JR.arg jargs 2)
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_startPathFindingNodeList "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_endPathFindingNode : JV := (<- JR.call l_endPathFindingNodeList "get_1" #[l_index])
            let mut l_startPathFindingNode : JV := (<- JR.call l_startPathFindingNodeList "get_1" #[l_index])
            if JR.truth (<- JR.call (<- JR.callStatic "BasicGeographicMapUtil" "getInstance_0" #[]) "isSameCellPosition_2" #[(<- JR.getField l_startPathFindingNode "geographicMapCellPosition"), (<- JR.getField l_endPathFindingNode "geographicMapCellPosition")]) then
                if JR.truth (<- JR.call l_pathList "remove_1" #[(<- JR.getField l_endPathFindingNode "geographicMapCellPosition")]) then
                    let _ := (<- JR.call l_pathList "remove_1" #[(<- JR.getField l_startPathFindingNode "geographicMapCellPosition")])
                    let _ := (<- JR.call l_pathList "addAt_2" #[(JV.int 0), (<- JR.getField l_startPathFindingNode "geographicMapCellPosition")])
                    pure ()
                pure ()
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    let _ := (<- JR.call this "removeOverPassEdges_1" #[l_pathList])
    pure JV.null


def m_removeOverPassEdges_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathList : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPositionFactory : JV := (<- JR.call (<- JR.getInherited this "PathFinderGraphHackVisitor" "geographicMapInterface") "getGeographicMapCellPositionFactory_0" #[])
    let mut l_raceTrackGeographicMap : JV := (<- JR.getInherited this "PathFinderGraphHackVisitor" "geographicMapInterface")
    let mut l_CellPositionArray : JV := (<- JR.call (<- JR.call l_raceTrackGeographicMap "getRaceTrackData_0" #[]) "getOverPassGeographicMapCellPositionArray_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.alen l_CellPositionArray) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_overPassGeographicMapCellPosition : JV := (<- JR.aget l_CellPositionArray l_index)
            let mut l_underPassGeographicMapCellPosition : JV := (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[(<- JR.call l_overPassGeographicMapCellPosition "getColumn_0" #[]), (<- JR.call l_overPassGeographicMapCellPosition "getRow_0" #[])])
            let mut l_indexOf : JV := (JR.asI (<- JR.call l_pathList "indexOf_1" #[l_overPassGeographicMapCellPosition]))
            if JR.truth (<- JR.ne l_indexOf (JV.int (-1))) then
                let _ := (<- JR.call l_pathList "set_2" #[l_indexOf, l_underPassGeographicMapCellPosition])
                pure ()
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    pure JV.null


def m_isValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphPath : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.gt (<- JR.call (<- JR.call l_graphPath "getEdgeList_0" #[]) "size_0" #[]) (<- JR.getInherited this "PathFinderGraphHackVisitor" "edgeMinimum")) (do pure (<- JR.lt (<- JR.call l_graphPath "getWeight_0" #[]) (<- JR.getInherited this "PathFinderGraphHackVisitor" "maxPathWeight")))) (do pure (<- JR.gt (<- JR.call l_graphPath "getWeight_0" #[]) (<- JR.getInherited this "PathFinderGraphHackVisitor" "minPathWeight")))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_edgeMinimum : JV := (JR.asI (JR.arg jargs 1))
    let mut l_minPathWeight : JV := (JR.asI (JR.arg jargs 2))
    let mut l_maxPathWeight : JV := (JR.asI (JR.arg jargs 3))
    let _ <- JR.superInit "BasePathFinderGraphVisitor" this #[l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PathFinderGraphHackVisitor",
    javaName := "org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitor",
    super := "BasePathFinderGraphVisitor",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("visit_3", #["SimpleWeightedGraph", "BasicArrayList", "BasicArrayList"], false, m_visit_3), 
        ("fixStart_2", #["SimpleWeightedGraph", "BasicArrayList"], false, m_fixStart_2), 
        ("fixEnd_2", #["SimpleWeightedGraph", "BasicArrayList"], false, m_fixEnd_2), 
        ("fixOverPassEdges_1", #["SimpleWeightedGraph"], false, m_fixOverPassEdges_1), 
        ("fixPath_3", #["BasicArrayList", "BasicArrayList", "BasicArrayList"], false, m_fixPath_3), 
        ("removeOverPassEdges_1", #["BasicArrayList"], false, m_removeOverPassEdges_1), 
        ("isValid_1", #["GraphPath"], false, m_isValid_1), 
        ("jinit_4", #["BasicGeographicMap", "int", "int", "int"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathFinderGraphHackVisitor


