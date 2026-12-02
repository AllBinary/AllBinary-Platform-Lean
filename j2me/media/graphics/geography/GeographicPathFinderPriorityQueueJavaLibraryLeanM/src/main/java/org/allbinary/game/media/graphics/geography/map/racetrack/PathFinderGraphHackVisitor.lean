-- Generated Code Do Not Modify
-- package org.allbinary.game.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathFinderGraphHackVisitor

def jfields (this : JV) : JM JV := do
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
    pure JV.null


def m_fixEnd_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graph : JV := (JR.arg jargs 0)
    let mut l_endPathFindingNodeList : JV := (JR.arg jargs 1)
    pure JV.null


def m_fixOverPassEdges_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graph : JV := (JR.arg jargs 0)
    pure JV.null


def m_fixPath_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startPathFindingNodeList : JV := (JR.arg jargs 0)
    let mut l_endPathFindingNodeList : JV := (JR.arg jargs 1)
    let mut l_pathList : JV := (JR.arg jargs 2)
    pure JV.null


def m_removeOverPassEdges_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathList : JV := (JR.arg jargs 0)
    pure JV.null


def m_isValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphPath : JV := (JR.arg jargs 0)
    return (JV.bool false)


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
    fields := #[],
    statics := #[],
    methods := #[
        ("visit_3", #["Any", "BasicArrayList", "BasicArrayList"], false, m_visit_3), 
        ("fixStart_2", #["Any", "BasicArrayList"], false, m_fixStart_2), 
        ("fixEnd_2", #["Any", "BasicArrayList"], false, m_fixEnd_2), 
        ("fixOverPassEdges_1", #["Any"], false, m_fixOverPassEdges_1), 
        ("fixPath_3", #["BasicArrayList", "BasicArrayList", "BasicArrayList"], false, m_fixPath_3), 
        ("removeOverPassEdges_1", #["BasicArrayList"], false, m_removeOverPassEdges_1), 
        ("isValid_1", #["Any"], false, m_isValid_1), 
        ("jinit_4", #["BasicGeographicMap", "int", "int", "int"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathFinderGraphHackVisitor


