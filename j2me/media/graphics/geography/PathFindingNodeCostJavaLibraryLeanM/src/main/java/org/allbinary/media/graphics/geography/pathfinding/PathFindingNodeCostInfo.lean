-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathFindingNodeCostInfo

def jfields (this : JV) : JM JV := do
    JR.setField this "pathFindingNodeCostInfoData" (<- JR.callStatic "PathFindingNodeCostInfoData" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setCostToEnd_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_costToEnd : JV := (JR.asJ (JR.arg jargs 0))
    JR.setField this "costToEndP" (JR.asJ l_costToEnd)
    pure JV.null


def m_setTotalCost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_totalCost : JV := (JR.asJ (JR.arg jargs 0))
    JR.setField this "totalCostP" (JR.asJ l_totalCost)
    pure JV.null


def m_setCalculatedTotalCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "totalCostP" (JR.asJ (<- JR.add (<- JR.getField this "costFromStartP") (<- JR.getField this "costToEndP")))
    if JR.truth (<- JR.gt (<- JR.getField this "totalCostP") (JR.toJ (<- JR.getField (<- JR.getField this "pathFindingNodeCostInfoData") "MAX_NODE_COST"))) then
        throw (<- JR.new "Exception" #[(JV.str "Max Cost Exceeded")])
    pure JV.null


def m_setCostFromStart_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cost : JV := (JR.asJ (JR.arg jargs 0))
    JR.setField this "costFromStartP" (JR.asJ l_cost)
    pure JV.null


def m_addCostFromStart_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cost : JV := (JR.asJ (JR.arg jargs 0))
    JR.setField this "costFromStartP" (JR.castLike (<- JR.getField this "costFromStartP") (<- JR.add (<- JR.getField this "costFromStartP") l_cost))
    pure JV.null


def m_compareTo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingNodeCostInfo : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.lt (<- JR.getField this "totalCostP") (<- JR.getField l_pathFindingNodeCostInfo "totalCostP")) then
        return (JR.asI (JV.int (-1)))
    else
        if JR.truth (<- JR.gt (<- JR.getField this "totalCostP") (<- JR.getField l_pathFindingNodeCostInfo "totalCostP")) then
            return (JR.asI (JV.int 1))
    return (JR.asI (JV.int 0))


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callInherited this "PathFindingNodeCostInfo" "getClass_0" #[]) "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "COLON_SEP")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "CostFromStart: ")])
    let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(<- JR.getField this "costFromStartP")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " CostToEnd: ")])
    let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(<- JR.getField this "costToEndP")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " TotalCost: ")])
    let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(<- JR.getField this "totalCostP")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_costFromStart : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_costToGoal : JV := (JR.asJ (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "costFromStartP" (JR.asJ l_costFromStart)
    JR.setField this "costToEndP" (JR.asJ l_costToGoal)
    let _ := (<- JR.call this "setCalculatedTotalCost_0" #[])
    pure this

initialize JR.registerClass {
    name := "PathFindingNodeCostInfo",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo",
    super := "Object",
    interfaces := #["Comparable"],
    isInterface := false,
    fields := #[("pathFindingNodeCostInfoData", JV.null), ("costFromStartP", (JV.long 0)), ("costToEndP", (JV.long 0)), ("totalCostP", (JV.long 0))],
    statics := #[],
    methods := #[
        ("setCostToEnd_1", #["long"], false, m_setCostToEnd_1), 
        ("setTotalCost_1", #["long"], false, m_setTotalCost_1), 
        ("setCalculatedTotalCost_0", #[], false, m_setCalculatedTotalCost_0), 
        ("setCostFromStart_1", #["long"], false, m_setCostFromStart_1), 
        ("addCostFromStart_1", #["long"], false, m_addCostFromStart_1), 
        ("compareTo_1", #["PathFindingNodeCostInfo"], false, m_compareTo_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_2", #["long", "long"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathFindingNodeCostInfo


