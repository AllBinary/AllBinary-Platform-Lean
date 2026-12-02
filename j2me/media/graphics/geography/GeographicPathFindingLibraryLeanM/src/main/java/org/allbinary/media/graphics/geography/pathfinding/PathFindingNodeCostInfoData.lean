-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathFindingNodeCostInfoData

def jfields (this : JV) : JM JV := do
    JR.setField this "MAX_TOTAL_COST" (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
    JR.setField this "MAX_NODE_COST" (JR.asI (<- JR.div (<- JR.getStatic "Integer" "MAX_VALUE") (JV.int 10000)))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PathFindingNodeCostInfoData" "instance" (<- JR.new "PathFindingNodeCostInfoData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PathFindingNodeCostInfoData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PathFindingNodeCostInfoData",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("MAX_TOTAL_COST", (JV.int 0)), ("MAX_NODE_COST", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathFindingNodeCostInfoData


