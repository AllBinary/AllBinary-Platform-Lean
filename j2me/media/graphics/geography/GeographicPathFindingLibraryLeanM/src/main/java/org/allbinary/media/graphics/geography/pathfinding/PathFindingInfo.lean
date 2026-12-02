-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathFindingInfo

def jfields (this : JV) : JM JV := do
    JR.setField this "pathFinder" (<- JR.getStatic "GeographicPathFinderBase" "NULL_GEOGRAPHIC_PATH_FINDER_BASE")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PathFindingInfo" "NULL_PATH_FINDING_INFO" (<- JR.new "PathFindingInfo" #[(<- JR.getStatic "PathFindingNodeCostInfoFactoryBase" "NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE"), (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[]), (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[])])
    pure JV.null


def m_getStartPathFindingNodeList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "startPathFindingNodeList")


def m_getEndPathFindingNodeList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "endPathFindingNodeList")


def m_getPathFinder_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "pathFinder")


def m_addStartPathFindingNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startPathFindingNode : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "startPathFindingNodeList") "add_1" #[l_startPathFindingNode])
    pure JV.null


def m_addEndPathFindingNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_endPathFindingNode : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "endPathFindingNodeList") "add_1" #[l_endPathFindingNode])
    pure JV.null


def m_setPathFinder_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFinder : JV := (JR.arg jargs 0)
    JR.setField this "pathFinder" l_pathFinder
    pure JV.null


def m_getPathFindingNodeCostInfoFactoryInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "pathFindingNodeCostInfoFactoryInterface")


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingNodeCostInfoFactoryInterface : JV := (JR.arg jargs 0)
    let mut l_startPathFindingNodeList : JV := (JR.arg jargs 1)
    let mut l_endPathFindingNodeList : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "pathFindingNodeCostInfoFactoryInterface" l_pathFindingNodeCostInfoFactoryInterface
    JR.setField this "startPathFindingNodeList" l_startPathFindingNodeList
    JR.setField this "endPathFindingNodeList" l_endPathFindingNodeList
    pure this

initialize JR.registerClass {
    name := "PathFindingInfo",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo",
    super := "Object",
    interfaces := #["PathFindingInfoInterface"],
    isInterface := false,
    fields := #[("pathFinder", JV.null), ("startPathFindingNodeList", JV.null), ("endPathFindingNodeList", JV.null), ("pathFindingNodeCostInfoFactoryInterface", JV.null)],
    statics := #[("NULL_PATH_FINDING_INFO", JV.null)],
    methods := #[
        ("getStartPathFindingNodeList_0", #[], false, m_getStartPathFindingNodeList_0), 
        ("getEndPathFindingNodeList_0", #[], false, m_getEndPathFindingNodeList_0), 
        ("getPathFinder_0", #[], false, m_getPathFinder_0), 
        ("addStartPathFindingNode_1", #["PathFindingNode"], false, m_addStartPathFindingNode_1), 
        ("addEndPathFindingNode_1", #["PathFindingNode"], false, m_addEndPathFindingNode_1), 
        ("setPathFinder_1", #["GeographicPathFinderBase"], false, m_setPathFinder_1), 
        ("getPathFindingNodeCostInfoFactoryInterface_0", #[], false, m_getPathFindingNodeCostInfoFactoryInterface_0), 
        ("jinit_3", #["PathFindingNodeCostInfoFactoryBase", "BasicArrayList", "BasicArrayList"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathFindingInfo


