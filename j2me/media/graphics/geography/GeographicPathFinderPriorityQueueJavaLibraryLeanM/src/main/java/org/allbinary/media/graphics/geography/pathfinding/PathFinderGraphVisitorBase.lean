-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathFinderGraphVisitorBase

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_visit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graph : JV := (JR.arg jargs 0)
    let mut l_startPathFindingNodeList : JV := (JR.arg jargs 1)
    let mut l_endPathFindingNodeList : JV := (JR.arg jargs 2)
    throw (<- JR.new "RuntimeException" #[])


def m_fixPath_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startPathFindingNodeList : JV := (JR.arg jargs 0)
    let mut l_endPathFindingNodeList : JV := (JR.arg jargs 1)
    let mut l_pathList : JV := (JR.arg jargs 2)
    throw (<- JR.new "RuntimeException" #[])


def m_isValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphPath : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_getInvalidReason_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphPath : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PathFinderGraphVisitorBase",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorBase",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("visit_3", #["Any", "BasicArrayList", "BasicArrayList"], false, m_visit_3), 
        ("fixPath_3", #["BasicArrayList", "BasicArrayList", "BasicArrayList"], false, m_fixPath_3), 
        ("isValid_1", #["Any"], false, m_isValid_1), 
        ("getInvalidReason_1", #["Any"], false, m_getInvalidReason_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathFinderGraphVisitorBase


