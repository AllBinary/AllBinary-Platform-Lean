-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathFinder

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicArrayListUtil" (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[])
    JR.setField this "mathUtil" (<- JR.callStatic "MathUtil" "getInstance_0" #[])
    JR.setField this "openPriorityQueue" (<- JR.new "ABPriorityQueue" #[])
    JR.setField this "closedSet" (<- JR.new "ABHashSet" #[])
    JR.setField this "geographicMapInterface" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    JR.setField this "costArray" (<- JR.getStatic "PathFindingNodeCost" "NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    JR.setField this "geographicMapInterface" l_geographicMapInterface
    let mut l_tiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
    JR.setField this "costArray" (<- JR.newArray "L" 2 #[(<- JR.call l_tiledLayer "getColumns_0" #[]), (<- JR.call l_tiledLayer "getRows_0" #[])])
    let mut l_basicGeographicMapCellPositionFactory : JV := (<- JR.call l_geographicMapInterface "getGeographicMapCellPositionFactory_0" #[])
    let mut l_node : JV := JV.null
    let mut l_sizeX : JV := (JR.asI (<- JR.alen (<- JR.getField this "costArray")))
    let mut l_sizeY : JV := (JR.asI (<- JR.alen (<- JR.aget (<- JR.getField this "costArray") (JV.int 0))))
    if true then
        let mut l_column : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_column l_sizeX)) then break
            if true then
                let mut l_row : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_row l_sizeY)) then break
                    let mut l_geographicMapCellType : JV := (<- JR.call l_geographicMapInterface "getCellTypeAt_1" #[(<- JR.call l_basicGeographicMapCellPositionFactory "getAt_2" #[l_column, l_row])])
                    let mut l_raceTrackGeographicMapCellType : JV := l_geographicMapCellType
                    l_node := (<- JR.new "PathFindingNodeCost" #[(<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT"), (<- JR.call l_basicGeographicMapCellPositionFactory "getAt_2" #[l_column, l_row]), (<- JR.new "PathFindingNodeCostInfo" #[(JR.toJ (<- JR.call l_raceTrackGeographicMapCellType "getTravelCost_0" #[])), (JR.toJ (JV.int (-1)))])])
                    JR.aset (<- JR.aget (<- JR.getField this "costArray") l_column) l_row l_node
                    l_row := (JR.inc l_row)
                    pure ()
                pure ()
            l_column := (JR.inc l_column)
            pure ()
        pure ()
    pure JV.null


def m_searchTotalPath_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startPathFindingNodeList : JV := (JR.arg jargs 0)
    let mut l_endPathFindingNodeList : JV := (JR.arg jargs 1)
    let mut l_totalPaths : JV := (JR.asI (JR.arg jargs 2))
    try
        return (<- JR.call this "search_2" #[(<- JR.call l_startPathFindingNodeList "get_1" #[(JV.int 0)]), (<- JR.call l_endPathFindingNodeList "get_1" #[(JV.int 0)])])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "search"), l_e])
            return (<- JR.call (<- JR.getField this "basicArrayListUtil") "getImmutableInstance_0" #[])
        else
            throw jex0
    pure JV.null


def m_searchTotalPathN_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startPathFindingNodeList : JV := (JR.arg jargs 0)
    let mut l_endPathFindingNodeList : JV := (JR.arg jargs 1)
    let mut l_totalPaths : JV := (JR.asI (JR.arg jargs 2))
    let mut l_multipassState : JV := (JR.arg jargs 3)
    if JR.truth (<- JR.eq (<- JR.getField l_multipassState "step") (JV.int 0)) then
        JR.setField l_multipassState "step" (JR.inc (<- JR.getField l_multipassState "step"))
        pure ()
    else
        if JR.truth (<- JR.eq (<- JR.getField l_multipassState "step") (JV.int 1)) then
            let _ := (<- JR.call this "searchStart_3" #[(<- JR.call l_startPathFindingNodeList "get_1" #[(JV.int 0)]), (<- JR.call l_endPathFindingNodeList "get_1" #[(JV.int 0)]), l_multipassState])
            pure ()
        else
            if JR.truth (<- JR.eq (<- JR.getField l_multipassState "step") (JV.int 2)) then
                return (<- JR.call this "searchN_3" #[(<- JR.call l_startPathFindingNodeList "get_1" #[(JV.int 0)]), (<- JR.call l_endPathFindingNodeList "get_1" #[(JV.int 0)]), l_multipassState])
    return (<- JR.call (<- JR.getField this "basicArrayListUtil") "getImmutableInstance_0" #[])


def m_search_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startPathFindingNode : JV := (JR.arg jargs 0)
    let mut l_endPathFindingNode : JV := (JR.arg jargs 1)
    let mut l_list : JV := (<- JR.call this "findPath_2" #[(<- JR.getField l_startPathFindingNode "geographicMapCellPosition"), (<- JR.getField l_endPathFindingNode "geographicMapCellPosition")])
    let mut l_pathList : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_pathList "add_1" #[l_list])
    return l_pathList


def m_searchStart_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startPathFindingNode : JV := (JR.arg jargs 0)
    let mut l_endPathFindingNode : JV := (JR.arg jargs 1)
    let mut l_multipassState : JV := (JR.arg jargs 2)
    let _ := (<- JR.call this "findPathStart_3" #[(<- JR.getField l_startPathFindingNode "geographicMapCellPosition"), (<- JR.getField l_endPathFindingNode "geographicMapCellPosition"), l_multipassState])
    pure JV.null


def m_searchN_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startPathFindingNode : JV := (JR.arg jargs 0)
    let mut l_endPathFindingNode : JV := (JR.arg jargs 1)
    let mut l_multipassState : JV := (JR.arg jargs 2)
    let mut l_list : JV := (<- JR.call this "findPathEnd_3" #[(<- JR.getField l_startPathFindingNode "geographicMapCellPosition"), (<- JR.getField l_endPathFindingNode "geographicMapCellPosition"), l_multipassState])
    if JR.truth (<- JR.eq l_list JV.null) then
        return (<- JR.call (<- JR.getField this "basicArrayListUtil") "getImmutableInstance_0" #[])
    let mut l_pathList : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_pathList "add_1" #[l_list])
    JR.setField l_multipassState "iteration" (JR.asI (JV.int 0))
    JR.setField l_multipassState "step" (JR.asI (JV.int 0))
    return l_pathList


def m_findPath_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_start : JV := (JR.arg jargs 0)
    let mut l_target : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "openPriorityQueue") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "closedSet") "clear_0" #[])
    let mut l_discoveryCalculation : JV := (JR.asJ (JV.long 0))
    let mut l_node : JV := JV.null
    let mut l_targetColumn : JV := (JR.asI (<- JR.call l_target "getColumn_0" #[]))
    let mut l_targetRow : JV := (JR.asI (<- JR.call l_target "getRow_0" #[]))
    let mut l_sizeX : JV := (JR.asI (<- JR.alen (<- JR.getField this "costArray")))
    let mut l_sizeY : JV := (JR.asI (<- JR.alen (<- JR.aget (<- JR.getField this "costArray") (JV.int 0))))
    if true then
        let mut l_column : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_column l_sizeX)) then break
            if true then
                let mut l_row : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_row l_sizeY)) then break
                    l_discoveryCalculation := (JR.asJ (<- JR.add (JR.toJ (<- JR.call (<- JR.getField this "mathUtil") "abs_1" #[(<- JR.sub l_column l_targetColumn)])) (JR.toJ (<- JR.call (<- JR.getField this "mathUtil") "abs_1" #[(<- JR.sub l_row l_targetRow)]))))
                    l_node := (<- JR.aget (<- JR.aget (<- JR.getField this "costArray") l_column) l_row)
                    JR.setField (<- JR.getField l_node "pathFindingNodeCostInfoP") "totalCostP" (JR.asJ (JV.long 0))
                    JR.setField (<- JR.getField l_node "pathFindingNodeCostInfoP") "costToEndP" (JR.asJ l_discoveryCalculation)
                    l_row := (JR.inc l_row)
                    pure ()
                pure ()
            l_column := (JR.inc l_column)
            pure ()
        pure ()
    let mut l_startNode : JV := (<- JR.aget (<- JR.aget (<- JR.getField this "costArray") (<- JR.call l_start "getColumn_0" #[])) (<- JR.call l_start "getRow_0" #[]))
    let _ := (<- JR.call (<- JR.getField this "openPriorityQueue") "add_1" #[l_startNode])
    let mut l_geographicMapInterface : JV := (<- JR.getField this "geographicMapInterface")
    let mut l_basicGeographicMapCellPositionFactory : JV := (<- JR.call l_geographicMapInterface "getGeographicMapCellPositionFactory_0" #[])
    let mut l_allBinaryTiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
    let mut l_targetNode : JV := (<- JR.aget (<- JR.aget (<- JR.getField this "costArray") (<- JR.call l_target "getColumn_0" #[])) (<- JR.call l_target "getRow_0" #[]))
    let mut l_current : JV := JV.null
    let mut jdo0 := true
    repeat
        if !jdo0 then
            if !(JR.truth (JR.not (<- JR.call (<- JR.getField this "openPriorityQueue") "isEmpty_0" #[]))) then break
        jdo0 := false
        l_current := (<- JR.call (<- JR.getField this "openPriorityQueue") "poll_0" #[])
        let _ := (<- JR.call (<- JR.getField this "closedSet") "add_1" #[l_current])
        if JR.truth (<- JR.call l_current "equals_1" #[l_targetNode]) then
            return (<- JR.call this "extractPath_2" #[l_start, l_current])
        let mut l_neighbor : JV := JV.null
        let mut l_neighborInfo : JV := JV.null
        let mut l_calculatedCost : JV := (JR.asJ (JV.long 0))
        if true then
            let mut l_column : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField l_current "geographicMapCellPosition") "getColumn_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.lt l_column (<- JR.add (<- JR.call (<- JR.getField l_current "geographicMapCellPosition") "getColumn_0" #[]) (JV.int 2)))) then break
                if true then
                    let mut l_row : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField l_current "geographicMapCellPosition") "getRow_0" #[]) (JV.int 1)))
                    let mut jfor5 := true
                    repeat
                        if !jfor5 then
                            l_row := (JR.inc l_row)
                            pure ()
                        jfor5 := false
                        if !(JR.truth (<- JR.lt l_row (<- JR.add (<- JR.call (<- JR.getField l_current "geographicMapCellPosition") "getRow_0" #[]) (JV.int 2)))) then break
                        if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt l_column (JV.int 0)) (do pure (<- JR.gt l_row (JV.int 0)))) (do pure (<- JR.lt l_column (<- JR.call l_allBinaryTiledLayer "getColumns_0" #[])))) (do pure (<- JR.lt l_row (<- JR.call l_allBinaryTiledLayer "getRows_0" #[])))) (do pure (<- JR.call l_geographicMapInterface "isOnMap_1" #[(<- JR.call l_basicGeographicMapCellPositionFactory "getAt_2" #[l_column, l_row])]))) then
                            l_neighbor := (<- JR.aget (<- JR.aget (<- JR.getField this "costArray") l_column) l_row)
                            if JR.truth (<- JR.call (<- JR.getField this "closedSet") "contains_1" #[l_neighbor]) then
                                continue
                            l_neighborInfo := (<- JR.getField l_neighbor "pathFindingNodeCostInfoP")
                            l_calculatedCost := (JR.asJ (<- JR.add (<- JR.add (<- JR.getField l_neighborInfo "costToEndP") (<- JR.getField l_neighborInfo "costFromStartP")) (<- JR.getField (<- JR.getField l_current "pathFindingNodeCostInfoP") "totalCostP")))
                            if JR.truth (<- JR.cor (<- JR.lt l_calculatedCost (<- JR.getField l_neighborInfo "totalCostP")) (do pure (JR.not (<- JR.call (<- JR.getField this "openPriorityQueue") "contains_1" #[l_neighbor])))) then
                                JR.setField l_neighborInfo "totalCostP" (JR.asJ l_calculatedCost)
                                JR.setField l_neighbor "parent" l_current
                                if JR.truth (JR.not (<- JR.call (<- JR.getField this "openPriorityQueue") "contains_1" #[l_neighbor])) then
                                    if JR.truth (<- JR.call l_geographicMapInterface "isOfFourDirections_2" #[(<- JR.getField l_current "geographicMapCellPosition"), (<- JR.getField l_neighbor "geographicMapCellPosition")]) then
                                        let _ := (<- JR.call (<- JR.getField this "openPriorityQueue") "add_1" #[l_neighbor])
                                        pure ()
                                    pure ()
                                pure ()
                            pure ()
                        pure ()
                    pure ()
                l_column := (JR.inc l_column)
                pure ()
            pure ()
        pure ()
    throw (<- JR.new "RuntimeException" #[])


def m_findPathStart_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_start : JV := (JR.arg jargs 0)
    let mut l_target : JV := (JR.arg jargs 1)
    let mut l_multipassState : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "openPriorityQueue") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "closedSet") "clear_0" #[])
    let mut l_discoveryCalculation : JV := (JR.asJ (JV.long 0))
    let mut l_node : JV := JV.null
    let mut l_targetColumn : JV := (JR.asI (<- JR.call l_target "getColumn_0" #[]))
    let mut l_targetRow : JV := (JR.asI (<- JR.call l_target "getRow_0" #[]))
    let mut l_sizeX : JV := (JR.asI (<- JR.alen (<- JR.getField this "costArray")))
    let mut l_sizeY : JV := (JR.asI (<- JR.alen (<- JR.aget (<- JR.getField this "costArray") (JV.int 0))))
    if true then
        let mut l_column : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_column l_sizeX)) then break
            if true then
                let mut l_row : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_row l_sizeY)) then break
                    l_discoveryCalculation := (JR.asJ (<- JR.add (JR.toJ (<- JR.call (<- JR.getField this "mathUtil") "abs_1" #[(<- JR.sub l_column l_targetColumn)])) (JR.toJ (<- JR.call (<- JR.getField this "mathUtil") "abs_1" #[(<- JR.sub l_row l_targetRow)]))))
                    l_node := (<- JR.aget (<- JR.aget (<- JR.getField this "costArray") l_column) l_row)
                    JR.setField (<- JR.getField l_node "pathFindingNodeCostInfoP") "totalCostP" (JR.asJ (JV.long 0))
                    JR.setField (<- JR.getField l_node "pathFindingNodeCostInfoP") "costToEndP" (JR.asJ l_discoveryCalculation)
                    l_row := (JR.inc l_row)
                    pure ()
                pure ()
            l_column := (JR.inc l_column)
            pure ()
        pure ()
    let mut l_startNode : JV := (<- JR.aget (<- JR.aget (<- JR.getField this "costArray") (<- JR.call l_start "getColumn_0" #[])) (<- JR.call l_start "getRow_0" #[]))
    let _ := (<- JR.call (<- JR.getField this "openPriorityQueue") "add_1" #[l_startNode])
    JR.setField l_multipassState "step" (JR.inc (<- JR.getField l_multipassState "step"))
    pure JV.null


def m_findPathEnd_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_start : JV := (JR.arg jargs 0)
    let mut l_target : JV := (JR.arg jargs 1)
    let mut l_multipassState : JV := (JR.arg jargs 2)
    let mut l_geographicMapInterface : JV := (<- JR.getField this "geographicMapInterface")
    let mut l_basicGeographicMapCellPositionFactory : JV := (<- JR.call l_geographicMapInterface "getGeographicMapCellPositionFactory_0" #[])
    let mut l_allBinaryTiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
    let mut l_targetNode : JV := (<- JR.aget (<- JR.aget (<- JR.getField this "costArray") (<- JR.call l_target "getColumn_0" #[])) (<- JR.call l_target "getRow_0" #[]))
    let mut l_current : JV := JV.null
    let mut l_total : JV := (JR.asI (JV.int 0))
    let mut jdo1 := true
    repeat
        if !jdo1 then
            if !(JR.truth (JR.not (<- JR.call (<- JR.getField this "openPriorityQueue") "isEmpty_0" #[]))) then break
        jdo1 := false
        l_current := (<- JR.call (<- JR.getField this "openPriorityQueue") "poll_0" #[])
        let _ := (<- JR.call (<- JR.getField this "closedSet") "add_1" #[l_current])
        if JR.truth (<- JR.call l_current "equals_1" #[l_targetNode]) then
            return (<- JR.call this "extractPath_2" #[l_start, l_current])
        let mut l_neighbor : JV := JV.null
        let mut l_neighborInfo : JV := JV.null
        let mut l_calculatedCost : JV := (JR.asJ (JV.long 0))
        if true then
            let mut l_column : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField l_current "geographicMapCellPosition") "getColumn_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.lt l_column (<- JR.add (<- JR.call (<- JR.getField l_current "geographicMapCellPosition") "getColumn_0" #[]) (JV.int 2)))) then break
                if true then
                    let mut l_row : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField l_current "geographicMapCellPosition") "getRow_0" #[]) (JV.int 1)))
                    let mut jfor9 := true
                    repeat
                        if !jfor9 then
                            l_row := (JR.inc l_row)
                            pure ()
                        jfor9 := false
                        if !(JR.truth (<- JR.lt l_row (<- JR.add (<- JR.call (<- JR.getField l_current "geographicMapCellPosition") "getRow_0" #[]) (JV.int 2)))) then break
                        if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt l_column (JV.int 0)) (do pure (<- JR.gt l_row (JV.int 0)))) (do pure (<- JR.lt l_column (<- JR.call l_allBinaryTiledLayer "getColumns_0" #[])))) (do pure (<- JR.lt l_row (<- JR.call l_allBinaryTiledLayer "getRows_0" #[])))) (do pure (<- JR.call l_geographicMapInterface "isOnMap_1" #[(<- JR.call l_basicGeographicMapCellPositionFactory "getAt_2" #[l_column, l_row])]))) then
                            l_neighbor := (<- JR.aget (<- JR.aget (<- JR.getField this "costArray") l_column) l_row)
                            if JR.truth (<- JR.call (<- JR.getField this "closedSet") "contains_1" #[l_neighbor]) then
                                continue
                            l_neighborInfo := (<- JR.getField l_neighbor "pathFindingNodeCostInfoP")
                            l_calculatedCost := (JR.asJ (<- JR.add (<- JR.add (<- JR.getField l_neighborInfo "costToEndP") (<- JR.getField l_neighborInfo "costFromStartP")) (<- JR.getField (<- JR.getField l_current "pathFindingNodeCostInfoP") "totalCostP")))
                            if JR.truth (<- JR.cor (<- JR.lt l_calculatedCost (<- JR.getField l_neighborInfo "totalCostP")) (do pure (JR.not (<- JR.call (<- JR.getField this "openPriorityQueue") "contains_1" #[l_neighbor])))) then
                                JR.setField l_neighborInfo "totalCostP" (JR.asJ l_calculatedCost)
                                JR.setField l_neighbor "parent" l_current
                                if JR.truth (JR.not (<- JR.call (<- JR.getField this "openPriorityQueue") "contains_1" #[l_neighbor])) then
                                    if JR.truth (<- JR.call l_geographicMapInterface "isOfFourDirections_2" #[(<- JR.getField l_current "geographicMapCellPosition"), (<- JR.getField l_neighbor "geographicMapCellPosition")]) then
                                        let _ := (<- JR.call (<- JR.getField this "openPriorityQueue") "add_1" #[l_neighbor])
                                        pure ()
                                    pure ()
                                pure ()
                            pure ()
                        pure ()
                    pure ()
                l_column := (JR.inc l_column)
                pure ()
            pure ()
        l_total := (JR.inc l_total)
        if JR.truth (<- JR.gt l_total (JV.int 10)) then
            return (<- JR.call (<- JR.getField this "basicArrayListUtil") "getImmutableInstance_0" #[])
        pure ()
    throw (<- JR.new "RuntimeException" #[])


def m_extractPath_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_start : JV := (JR.arg jargs 0)
    let mut l_current : JV := (JR.arg jargs 1)
    let mut l_path : JV := (<- JR.new "BasicArrayListD" #[])
    repeat
        if !(JR.truth (<- JR.ne (<- JR.getField l_current "parent") (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT"))) then break
        let _ := (<- JR.call l_path "add_1" #[(<- JR.getField l_current "geographicMapCellPosition")])
        l_current := (<- JR.getField l_current "parent")
        pure ()
    let _ := (<- JR.call l_path "add_1" #[l_start])
    let _ := (<- JR.call (<- JR.getField this "basicArrayListUtil") "reverse_1" #[l_path])
    return l_path


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GeographicPathFinderBase" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PathFinder",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.PathFinder",
    super := "GeographicPathFinderBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("basicArrayListUtil", JV.null), ("mathUtil", JV.null), ("openPriorityQueue", JV.null), ("closedSet", JV.null), ("geographicMapInterface", JV.null), ("costArray", JV.null)],
    statics := #[],
    methods := #[
        ("init_1", #["BasicGeographicMap"], false, m_init_1), 
        ("searchTotalPath_3", #["BasicArrayList", "BasicArrayList", "int"], false, m_searchTotalPath_3), 
        ("searchTotalPathN_4", #["BasicArrayList", "BasicArrayList", "int", "MultipassState"], false, m_searchTotalPathN_4), 
        ("search_2", #["PathFindingNode", "PathFindingNode"], false, m_search_2), 
        ("searchStart_3", #["PathFindingNode", "PathFindingNode", "MultipassState"], false, m_searchStart_3), 
        ("searchN_3", #["PathFindingNode", "PathFindingNode", "MultipassState"], false, m_searchN_3), 
        ("findPath_2", #["GeographicMapCellPosition", "GeographicMapCellPosition"], false, m_findPath_2), 
        ("findPathStart_3", #["GeographicMapCellPosition", "GeographicMapCellPosition", "MultipassState"], false, m_findPathStart_3), 
        ("findPathEnd_3", #["GeographicMapCellPosition", "GeographicMapCellPosition", "MultipassState"], false, m_findPathEnd_3), 
        ("extractPath_2", #["GeographicMapCellPosition", "PathFindingNodeCost"], false, m_extractPath_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathFinder


