-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathFindingNodeCost

def jfields (this : JV) : JM JV := do
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PathFindingNodeCost" "NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY" (<- JR.newArray "L" 2 #[(JV.int 0), (JV.int 0)])
    pure JV.null


def m_getPathFindingNodeCostInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "pathFindingNodeCostInfoP")


def m_setPathFindingNodeCostInfo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingNodeCostInfo : JV := (JR.arg jargs 0)
    JR.setField this "pathFindingNodeCostInfoP" l_pathFindingNodeCostInfo
    pure JV.null


def m_compareTo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingNodeCost : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.call (<- JR.getField this "pathFindingNodeCostInfoP") "compareTo_1" #[(<- JR.getField l_pathFindingNodeCost "pathFindingNodeCostInfoP")]))


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callInherited this "PathFindingNodeCost" "getClass_0" #[]) "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "COLON_SEP")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call this "getPathFindingNodeCostInfo_0" #[]) "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Path: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getInherited this "PathFindingNodeCost" "geographicMapCellPosition") "toString_0" #[])])
    let mut l_pathFindingNode : JV := (<- JR.getInherited this "PathFindingNodeCost" "parent")
    repeat
        if !(JR.truth (<- JR.ne l_pathFindingNode JV.null)) then break
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField l_pathFindingNode "geographicMapCellPosition") "toString_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
        l_pathFindingNode := (<- JR.getField l_pathFindingNode "parent")
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parent : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_pathFindingNodeCostInfo : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "PathFindingNode" this #[l_parent, l_geographicMapCellPosition]
    let _ <- jfields this
    JR.setField this "pathFindingNodeCostInfoP" l_pathFindingNodeCostInfo
    if JR.truth (<- JR.eq (<- JR.getInherited this "PathFindingNodeCost" "geographicMapCellPosition") JV.null) then
        throw (<- JR.new "Exception" #[(JV.str "No GeographicMapCellPosition")])
    if JR.truth (<- JR.eq (<- JR.call this "getPathFindingNodeCostInfo_0" #[]) JV.null) then
        throw (<- JR.new "Exception" #[(JV.str "No PathFindingNodeCostInfo")])
    pure this

initialize JR.registerClass {
    name := "PathFindingNodeCost",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCost",
    super := "PathFindingNode",
    interfaces := #["Comparable"],
    isInterface := false,
    fields := #[("commonSeps", JV.null), ("pathFindingNodeCostInfoP", JV.null)],
    statics := #[("NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY", JV.null)],
    methods := #[
        ("getPathFindingNodeCostInfo_0", #[], false, m_getPathFindingNodeCostInfo_0), 
        ("setPathFindingNodeCostInfo_1", #["PathFindingNodeCostInfo"], false, m_setPathFindingNodeCostInfo_1), 
        ("compareTo_1", #["PathFindingNodeCost"], false, m_compareTo_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_3", #["Any", "GeographicMapCellPosition", "PathFindingNodeCostInfo"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathFindingNodeCost


