-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathGenerator

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PathGenerator" "SINGLETON" (<- JR.new "PathGenerator" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PathGenerator" "SINGLETON")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_totalPaths : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def m_getInstanceNoCache_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_pathFindingInfo : JV := (JR.arg jargs 1)
    let mut l_totalPaths : JV := (JR.asI (JR.arg jargs 2))
    let mut l_geographicMapCellPositionBasicArrayList : JV := (<- JR.call this "create_3" #[l_geographicMapInterface, l_pathFindingInfo, l_totalPaths])
    return l_geographicMapCellPositionBasicArrayList


def m_createList_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellHistory : JV := (JR.arg jargs 1)
    let mut l_pathFindingInfo : JV := (JR.arg jargs 2)
    let mut l_totalPaths : JV := (JR.asI (JR.arg jargs 3))
    throw (<- JR.new "RuntimeException" #[])


def m_create_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_pathFindingInfo : JV := (JR.arg jargs 1)
    let mut l_totalPaths : JV := (JR.asI (JR.arg jargs 2))
    let mut l_startPathFindingNodeList : JV := (<- JR.call l_pathFindingInfo "getStartPathFindingNodeList_0" #[])
    let mut l_endPathFindingNodeList : JV := (<- JR.call l_pathFindingInfo "getEndPathFindingNodeList_0" #[])
    let mut l_geographicPathFinderInterface : JV := (<- JR.call l_pathFindingInfo "getPathFinder_0" #[])
    let mut l_geographicMapCellPositionBasicArrayList : JV := (<- JR.call l_geographicPathFinderInterface "searchTotalPath_3" #[l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths])
    return l_geographicMapCellPositionBasicArrayList


def m_createN_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_pathFindingInfo : JV := (JR.arg jargs 1)
    let mut l_totalPaths : JV := (JR.asI (JR.arg jargs 2))
    let mut l_multipassState : JV := (JR.arg jargs 3)
    let mut l_startPathFindingNodeList : JV := (<- JR.call l_pathFindingInfo "getStartPathFindingNodeList_0" #[])
    let mut l_endPathFindingNodeList : JV := (<- JR.call l_pathFindingInfo "getEndPathFindingNodeList_0" #[])
    let mut l_geographicPathFinderInterface : JV := (<- JR.call l_pathFindingInfo "getPathFinder_0" #[])
    let mut l_geographicMapCellPositionBasicArrayList : JV := (<- JR.call l_geographicPathFinderInterface "searchTotalPathN_4" #[l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths, l_multipassState])
    return l_geographicMapCellPositionBasicArrayList


def m_isValid_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathList : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellHistory : JV := (JR.arg jargs 1)
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PathGenerator",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.PathGenerator",
    super := "Object",
    interfaces := #["PathGeneratorInterface"],
    isInterface := false,
    fields := #[],
    statics := #[("SINGLETON", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["Any", "int"], false, m_init_2), 
        ("getInstanceNoCache_3", #["BasicGeographicMap", "PathFindingInfo", "int"], false, m_getInstanceNoCache_3), 
        ("createList_4", #["BasicGeographicMap", "GeographicMapCellHistory", "PathFindingInfo", "int"], false, m_createList_4), 
        ("create_3", #["BasicGeographicMap", "PathFindingInfo", "int"], false, m_create_3), 
        ("createN_4", #["BasicGeographicMap", "PathFindingInfo", "int", "MultipassState"], false, m_createN_4), 
        ("isValid_2", #["BasicArrayList", "GeographicMapCellHistory"], false, m_isValid_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathGenerator


