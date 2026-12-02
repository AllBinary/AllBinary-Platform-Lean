-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathFindingNodeCostInfoFactoryBase

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PathFindingNodeCostInfoFactoryBase" "NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE" (<- JR.new "PathFindingNodeCostInfoFactoryBase" #[])
    pure JV.null


def m_create_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_comingFromGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 2)
    let mut l_costFromStart : JV := (JR.asJ (JR.arg jargs 3))
    let mut l_costToEnd : JV := (JR.asJ (JR.arg jargs 4))
    throw (<- JR.new "RuntimeException" #[])


def m_getTotalCost_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_comingFromGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 2)
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PathFindingNodeCostInfoFactoryBase",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase",
    super := "Object",
    interfaces := #["PathFindingNodeCostInfoFactoryBaseInterface"],
    isInterface := false,
    fields := #[],
    statics := #[("NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE", JV.null)],
    methods := #[
        ("create_5", #["BasicGeographicMap", "GeographicMapCellPosition", "GeographicMapCellPosition", "long", "long"], false, m_create_5), 
        ("getTotalCost_3", #["BasicGeographicMap", "GeographicMapCellPosition", "GeographicMapCellPosition"], false, m_getTotalCost_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathFindingNodeCostInfoFactoryBase


