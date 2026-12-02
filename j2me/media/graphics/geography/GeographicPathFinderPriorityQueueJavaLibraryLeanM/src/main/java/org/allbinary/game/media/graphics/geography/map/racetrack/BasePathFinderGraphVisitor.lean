-- Generated Code Do Not Modify
-- package org.allbinary.game.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasePathFinderGraphVisitor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_visit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graph : JV := (JR.arg jargs 0)
    let mut l_startPathFindingNodeList : JV := (JR.arg jargs 1)
    let mut l_endPathFindingNodeList : JV := (JR.arg jargs 2)
    pure JV.null


def m_fixPath_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startPathFindingNodeList : JV := (JR.arg jargs 0)
    let mut l_endPathFindingNodeList : JV := (JR.arg jargs 1)
    let mut l_pathList : JV := (JR.arg jargs 2)
    let mut l_startPathFindingNode : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_startPathFindingNodeList "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            l_startPathFindingNode := (<- JR.call l_startPathFindingNodeList "get_1" #[l_index])
            let _ := (<- JR.call l_pathList "remove_1" #[(<- JR.getField l_startPathFindingNode "geographicMapCellPosition")])
            let _ := (<- JR.call l_pathList "addAt_2" #[(JV.int 0), (<- JR.getField l_startPathFindingNode "geographicMapCellPosition")])
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    pure JV.null


def m_isValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphPath : JV := (JR.arg jargs 0)
    return (JV.bool false)


def m_getInvalidReason_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphPath : JV := (JR.arg jargs 0)
    return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_edgeMinimum : JV := (JR.asI (JR.arg jargs 1))
    let mut l_minPathWeight : JV := (JR.asI (JR.arg jargs 2))
    let mut l_maxPathWeight : JV := (JR.asI (JR.arg jargs 3))
    let _ <- JR.superInit "PathFinderGraphVisitorBase" this #[]
    let _ <- jfields this
    JR.setField this "geographicMapInterface" l_geographicMapInterface
    JR.setField this "edgeMinimum" (JR.asI l_edgeMinimum)
    JR.setField this "minPathWeight" (JR.asI l_minPathWeight)
    JR.setField this "maxPathWeight" (JR.asI l_maxPathWeight)
    pure this

initialize JR.registerClass {
    name := "BasePathFinderGraphVisitor",
    javaName := "org.allbinary.game.media.graphics.geography.map.racetrack.BasePathFinderGraphVisitor",
    super := "PathFinderGraphVisitorBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("geographicMapInterface", JV.null), ("edgeMinimum", (JV.int 0)), ("minPathWeight", (JV.int 0)), ("maxPathWeight", (JV.int 0))],
    statics := #[],
    methods := #[
        ("visit_3", #["Any", "BasicArrayList", "BasicArrayList"], false, m_visit_3), 
        ("fixPath_3", #["BasicArrayList", "BasicArrayList", "BasicArrayList"], false, m_fixPath_3), 
        ("isValid_1", #["Any"], false, m_isValid_1), 
        ("getInvalidReason_1", #["Any"], false, m_getInvalidReason_1), 
        ("jinit_4", #["BasicGeographicMap", "int", "int", "int"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasePathFinderGraphVisitor


